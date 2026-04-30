class MoviesController < ApplicationController
  def index
    @sort_by = params[:sort]

    @movies = case @sort_by
              when 'title'        then Movie.order(:title)
              when 'release_date' then Movie.order(:release_date)
              else                     Movie.all
              end
  end

  def show
    @movie = Movie.find(params[:id])
  end

  def new
    @movie = Movie.new
  end

  def create
    @movie = Movie.new(movie_params)
    if @movie.save
      redirect_to movies_path, notice: "#{@movie.title} foi adicionado com sucesso!"
    else
      flash[:alert] = "Não foi possível adicionar o filme: #{@movie.errors.full_messages.join(', ')}"
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @movie = Movie.find(params[:id])
  end

  def update
    @movie = Movie.find(params[:id])
    if @movie.update(movie_params)
      redirect_to movie_path(@movie), notice: "#{@movie.title} foi atualizado com sucesso!"
    else
      flash[:alert] = "Não foi possível atualizar o filme: #{@movie.errors.full_messages.join(', ')}"
      render :edit, status: :unprocessable_entity
    end
  end

  def search_tmdb
    query = params[:search][:query].to_s.strip
    results = TmdbService.search(query)
    if results.empty?
      flash[:alert] = "'#{query}' was not found in TMDb."
    else
      flash[:notice] = "Found #{results.length} movie(s) matching '#{query}'."
    end
    redirect_to movies_path
  end

  def destroy
    @movie = Movie.find(params[:id])
    @movie.destroy
    redirect_to movies_path, notice: "#{@movie.title} foi removido."
  end

  private

  def movie_params
    params.require(:movie).permit(:title, :rating, :description, :release_date)
  end
end
