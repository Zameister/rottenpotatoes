class Movie < ApplicationRecord
  RATINGS = {
    'G'     => 'Livre',
    'PG'    => 'PG – Recomendado acompanhamento dos pais',
    'PG-13' => 'PG-13 – Não recomendado para menores de 13',
    'R'     => 'R – Restrito (menores só com adultos)',
    'NC-17' => 'NC-17 – Apenas adultos'
  }.freeze

  def rating_label
    RATINGS.fetch(rating, rating)
  end
end
