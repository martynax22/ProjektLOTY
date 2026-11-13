library(piggyback)
gitcreds::gitcreds_set()

gh::gh_whoami()

gh::gh(
  "/repos/{owner}/{repo}",
  owner = "martynax22",
  repo = "ProjektLOTY"
)

dane <- read.csv("C:/Users/mbmar/Desktop/klon/ProjektLOTY/LOTY2025.csv")

readr::write_tsv(dane, "LOTY2025.tsv.gz") #pakowanie

# przesył na githuba: 
piggyback::pb_upload(
  file = "LOTY2025.tsv.gz",
  repo = "martynax22/ProjektLOTY",
  tag = "v1.0.2"
)

#jak skorzystac z danych
pb_download("LOTY2025.tsv.gz",
            repo = "martynax22/ProjektLOTY",
            tag = "v1.0.2",
            dest = tempdir())

View(dane)
