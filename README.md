# cat_fact_ninja.cr
Web-API for [catfact.ninja](https://catfact.ninja) an API for facts about cats

## Example
```cr
require "./cat_fact_ninja"

cat_fact_ninja = CatFactNinja.new
random_fact = cat_fact_ninja.get_random_fact()
puts random_fact
```
