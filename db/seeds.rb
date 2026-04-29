movies = [
  { title: 'Aladdin',               rating: 'G',     release_date: '25-Nov-1992',
    description: 'A street rat finds a magic lamp and falls in love with a princess.' },
  { title: 'When Harry Met Sally',  rating: 'R',     release_date: '21-Jul-1989',
    description: 'A classic romantic comedy about friendship and love.' },
  { title: 'The Help',              rating: 'PG-13', release_date: '10-Aug-2011',
    description: 'An aspiring author befriends maids during the Civil Rights era.' },
  { title: 'Raiders of the Lost Ark', rating: 'PG', release_date: '12-Jun-1981',
    description: 'Archaeologist Indiana Jones races to find the Ark of the Covenant.' },
  { title: 'Interstellar',          rating: 'PG-13', release_date: '07-Nov-2014',
    description: 'A team of astronauts travels through a wormhole to save humanity.' },
  { title: 'The Dark Knight',       rating: 'PG-13', release_date: '18-Jul-2008',
    description: 'Batman faces the Joker in a battle for Gotham\'s soul.' }
]

movies.each do |attrs|
  Movie.find_or_create_by!(title: attrs[:title]) do |m|
    m.rating       = attrs[:rating]
    m.release_date = Date.parse(attrs[:release_date])
    m.description  = attrs[:description]
  end
end

puts "#{Movie.count} filmes carregados."
