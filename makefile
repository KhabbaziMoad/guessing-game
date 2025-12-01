all: README.md

README.md: guessinggame.sh
	echo "# Projet: Guessing Game (Devoir Unix Workbench)" > README.md
	echo "" >> README.md
	echo "## Date et Heure d'exécution :" >> README.md
	date >> README.md
	echo "" >> README.md
	echo "## Nombre de lignes de code dans guessinggame.sh :" >> README.md
	wc -l guessinggame.sh | egrep -o "[0-9]+" >> README.md

clean:
	rm README.md
