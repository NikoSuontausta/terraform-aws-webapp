# Terraform AWS WebApp (IaC)

Tämä projekti luo AWS-infrastruktuurin automatisoidusti **Terraformin** avulla ja julkaisee oman Docker-pohjaisen verkkosovelluksen Ubuntu EC2 -palvelimelle `user_data`-skriptin avulla.

## Käytetty Docker-kuva
* **Kuva:** `amknsdocker/terraform-webapp:latest` (Docker Hub)
* **Kuvaus:** Kevyt `nginx:alpine`-pohjainen Docker-kuva, HTML-verkkosivun portissa 80.

## Tiedostorakenne
* `provider.tf` – AWS-providerin määrittely (`hashicorp/aws ~> 6.0`) ja alueen asetus muuttujalla.
* `network.tf` – VPC (`10.0.0.0/16`), Public Subnet (`10.0.1.0/24`), Internet Gateway, Route Table ja sen liitos.
* `security.tf` – Security Group, joka sallii sisääntulevan SSH (22) ja HTTP (80) -liikenteen sekä kaiken ulosmenevän liikenteen.
* `compute.tf` – Hakee uusimman Ubuntu 22.04 LTS AMI-kuvan ja luo EC2-instanssin, joka asentaa Dockerin ja käynnistää sovelluskontin `user_data`-skriptillä.
* `variables.tf` – Projektin muuttujat (`aws_region`, `instance_type`, `key_name`, `app_port`, `docker_image`).
* `outputs.tf` – Tulostaa palvelimen julkisen IP-osoitteen ja URL-osoitteen ajon lopuksi.
* `terraform.tfvars.example` – Esimerkkitiedosto muuttujien arvoista.

## Käyttöohjeet
1. Kopioi esimerkkitiedosto: `cp terraform.tfvars.example terraform.tfvars`
2. Alusta ja tarkista projekti: `terraform init`, `terraform fmt`, `terraform validate`, `terraform plan`
3. Luo infrastruktuuri: `terraform apply`
4. Poista infrastruktuuri: `terraform destroy`

---

## Pohdinta

### 1. Mitä hyötyjä Infrastructure as Code tuo verrattuna käsin tehtäviin asennuksiin?
* **Toistettavuus ja yhdenmukaisuus:** Sama ympäristö voidaan pystyttää aina täsmälleen samanlaisena uudelleen, mikä poistaa inhimilliset virheet ja ympäristöjen erot.
* **Nopeus:** Koko verkko, palomuurisäännöt, palvelin ja sovellus nousevat nopeasti yhdellä komennolla.
* **Versionhallinta ja dokumentaatio:** Infrastruktuuri on koodina Gitissä, joten muutosten historia, tekijät ja syyt ovat aina nähtävissä.

### 2. Mitkä osat ympäristöstä automatisoitiin?
* Verkkoinfrastruktuuri: VPC, Public Subnet, Internet Gateway, Route Table ja reititystaulun liitos.
* Tietoturva: Security Group -palomuurisäännöt (SSH 22, HTTP 80, ulosmenevä liikenne).
* Palvelin: Tuoreimman Ubuntu-kuvan haku ja EC2-instanssin luonti.
* Sovellusympäristö: `user_data`-skriptin avulla automatisoitu pakettilistan päivitys, Dockerin asennus/käynnistys sekä oman Docker-kuvan lataaminen ja käynnistäminen.

### 3. Mitä tapahtuu Terraform State -tiedostossa?
Terraform tallentaa `terraform.tfstate`-tiedostoon ajantasaisen kuvan siitä, mitä resursseja se on luonut ja mikä niiden todellinen tila ja tunnisteet (esim. VPC ID, EC2 ID, julkinen IP) pilvessä ovat. Kun ajetaan `terraform plan` tai `terraform apply`, Terraform vertaa koodin haluttua tilaa state-tiedostoon ja pilveen päättääkseen, mitä täytyy lisätä, muuttaa tai poistaa.

### 4. Millaisia riskejä liittyy Terraform State -tiedoston hallintaan?
* **Tietoturva:** State-tiedosto voi sisältää arkaluonteista tietoa (kuten salasanoja, avaimia tai sisäverkon tietoja) selväkielisenä, joten sitä ei saa koskaan viedä julkiseen Git-repositorioon.
* **Synkronointi ja rikkoutuminen:** Jos tiedosto katoaa, Terraform ei enää tiedä hallinnoivansa olemassa olevia resursseja. Tiimityössä paikallinen state aiheuttaa konflikteja, jos useampi henkilö ajaa Terraformia samaan aikaan. Tuotannossa käytetäänkin etätallennusta (remote backend, esim. AWS S3) ja tilalukitusta.

### 5. Miten tämä harjoitus liittyy DevOps- ja CI/CD-ajatteluun?
Tämä harjoitus rakentaa perustan automatisoidulle julkaisuputkelle. Seuraavassa vaiheessa esimerkiksi GitHub Actions voidaan asettaa rakentamaan ja puskemaan uusi Docker-kuva Docker Hubiin aina koodimuutoksen jälkeen ja ajamaan Terraform-komennot automaattisesti, jolloin koko matka koodista toimivaan pilvipalveluun tapahtuu ilman manuaalista työtä.

---

## Kuvakaappaukset

### Terraform Apply
![Onnistunut Terraform Apply -ajo](terraform-apply.png)

### Toimiva verkkosovellus
![Toimiva verkkosovellus AWS EC2 -palvelimella](webapp-toimii.png)
