Welcome to gator, a terminal base RSS blog aggregator in Go!

To use this you will need Postgres and Go installed.

Install gator using go install [build flags] [packages].

After installing, you will need to run the up migration from sql/schema like this: goose postgres "postgres://username:password@localhost:5432/gator" up

You will also need a config file at: ~/.gatorconfig.json
It looks somethingk like this: {"db_url":"postgres://username:password@localhost:5432/gator?sslmode=disable","current_user_name":"username"}