movies = [
  { title: 'Aladdin',                    rating: 'G',     release_date: '25-Nov-1992',
    description: 'Um jovem ladrão de rua encontra uma lâmpada mágica e se apaixona por uma princesa.' },
  { title: 'When Harry Met Sally',        rating: 'R',     release_date: '21-Jul-1989',
    description: 'Uma comédia romântica clássica sobre amizade e amor que dura anos.' },
  { title: 'The Help',                   rating: 'PG-13', release_date: '10-Aug-2011',
    description: 'Uma aspirante a escritora faz amizade com empregadas domésticas na era dos direitos civis.' },
  { title: 'Raiders of the Lost Ark',    rating: 'PG',    release_date: '12-Jun-1981',
    description: 'O arqueólogo Indiana Jones corre para encontrar a Arca da Aliança antes dos nazistas.' },
  { title: 'Interstellar',               rating: 'PG-13', release_date: '07-Nov-2014',
    description: 'Uma equipe de astronautas viaja através de um buraco de minhoca para salvar a humanidade.' },
  { title: 'The Dark Knight',            rating: 'PG-13', release_date: '18-Jul-2008',
    description: 'Batman enfrenta o Coringa em uma batalha pela alma de Gotham.' },
  { title: 'Forrest Gump',              rating: 'PG-13', release_date: '06-Jul-1994',
    description: 'A vida extraordinária de um homem simples que testemunha décadas de história americana.' },
  { title: 'The Shawshank Redemption',  rating: 'R',     release_date: '14-Oct-1994',
    description: 'Um banqueiro inocente constrói uma amizade improvável dentro de uma prisão brutal.' },
  { title: 'Pulp Fiction',              rating: 'R',     release_date: '14-Oct-1994',
    description: 'Histórias entrelaçadas de gângsteres, um boxeador e um par de ladrões em Los Angeles.' },
  { title: 'The Lion King',             rating: 'G',     release_date: '15-Jun-1994',
    description: 'Um filhote de leão foge após a morte do pai e precisa encarar seu destino como rei.' },
  { title: 'Titanic',                   rating: 'PG-13', release_date: '19-Dec-1997',
    description: 'Uma história de amor improvável entre pessoas de classes sociais opostas no naufrágio do Titanic.' },
  { title: 'The Matrix',                rating: 'R',     release_date: '31-Mar-1999',
    description: 'Um hacker descobre que a realidade que conhece é uma simulação e se junta à resistência.' },
  { title: 'Inception',                 rating: 'PG-13', release_date: '16-Jul-2010',
    description: 'Um ladrão que rouba segredos pelos sonhos recebe a missão de plantar uma ideia na mente de alguém.' },
  { title: 'Parasite',                  rating: 'R',     release_date: '30-May-2019',
    description: 'Uma família pobre se infiltra na vida de uma família rica com consequências imprevisíveis. Vencedor do Oscar.' },
  { title: 'Spirited Away',             rating: 'PG',    release_date: '20-Jul-2001',
    description: 'Uma menina cai em um mundo espiritual e precisa trabalhar para resgatar seus pais transformados em porcos.' },
]

movies.each do |attrs|
  Movie.find_or_create_by!(title: attrs[:title]) do |m|
    m.rating       = attrs[:rating]
    m.release_date = Date.parse(attrs[:release_date])
    m.description  = attrs[:description]
  end
end

puts "#{Movie.count} filmes carregados."
