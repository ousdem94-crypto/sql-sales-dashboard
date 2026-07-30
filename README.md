<p align="center">
  <img src="Images/sql-sales-dashboard-banner.png" alt="SQL Sales Dashboard Banner" width="100%">
</p>

# 📊 SQL Sales Dashboard

![Database](https://img.shields.io/badge/Database-MySQL-blue)
![Language](https://img.shields.io/badge/Language-SQL-blue)
![IDE](https://img.shields.io/badge/IDE-DBeaver-green)
![Version Control](https://img.shields.io/badge/Version_Control-Git-orange)
![Repository](https://img.shields.io/badge/Repository-GitHub-black)

### Analyse des ventes réalisée avec SQL à partir de la base de données Chinook

---

## 📑 Sommaire

- [📖 Présentation](#-présentation)
- [🎯 Objectifs du projet](#-objectifs-du-projet)
- [🗄️ Base de données](#️-base-de-données)
- [📂 Structure du projet](#-structure-du-projet)
- [📊 Indicateurs clés (KPIs)](#-indicateurs-clés-kpis)
- [📈 Analyses réalisées](#-analyses-réalisées)
- [🛠️ Technologies utilisées](#️-technologies-utilisées)
- [🧠 Compétences SQL démontrées](#-compétences-sql-démontrées)
- [📑 Vues SQL développées](#-vues-sql-développées)
- [📸 Captures d'écran](#-captures-décran)
- [🚀 Conclusion](#-conclusion)

---

## 📖 Présentation

Les données sont aujourd'hui au cœur de la prise de décision des entreprises. Afin d'améliorer le suivi des performances commerciales, il est essentiel de disposer d'indicateurs fiables et facilement exploitables.

Dans ce projet, un tableau de bord analytique a été conçu à partir de la base de données **Chinook** en utilisant exclusivement SQL.

L'objectif est de transformer des données brutes en informations exploitables grâce à des vues SQL permettant de suivre les indicateurs clés de performance (KPIs), d'identifier les meilleures performances commerciales et d'analyser les ventes sous différents angles.

Ce projet met en pratique les principales compétences d'un Data Analyst, notamment l'exploration des données, l'analyse métier, la création d'indicateurs de performance et la conception de rapports analytiques.

---

## 🎯 Objectifs du projet

Les principaux objectifs de ce projet sont :

- Calculer les principaux indicateurs de performance des ventes.
- Identifier les meilleurs clients, artistes, albums, genres et commerciaux.
- Analyser les ventes par année, par mois, par pays et par employé.
- Étudier le comportement des clients.
- Évaluer les performances des produits.
- Concevoir des vues SQL réutilisables pour faciliter les analyses futures.

---

## 🗄️ Base de données

Le projet utilise la base de données **Chinook**, une base de données relationnelle simulant une plateforme de vente de musique en ligne.

Les principales tables utilisées sont :

- Customer
- Invoice
- InvoiceLine
- Track
- Album
- Artist
- Genre
- Employee

Ces tables permettent d'analyser les ventes, les clients, les produits et les performances commerciales.

La base Chinook constitue un excellent support pédagogique pour développer des compétences en SQL et en analyse de données dans un contexte proche d'une entreprise réelle.

---

## 📂 Structure du projet

Le projet est organisé de manière à faciliter sa compréhension, sa maintenance et sa réutilisation.

```text
sql-sales-dashboard/
│
├── README.md
├── LICENSE
├── .gitignore
│
├── SQL/
│   └── sales_dashboard.sql
│
└── Images/
```

### Description des fichiers

| Élément | Description |
|----------|-------------|
| README.md | Documentation complète du projet. |
| LICENSE | Licence du projet. |
| .gitignore | Liste des fichiers ignorés par Git. |
| SQL/ | Contient le script SQL principal du projet. |
| Images/ | Contiendra les captures d'écran des analyses et des résultats. |

---

## 📊 Indicateurs clés (KPIs)

Le tableau de bord permet de suivre les principaux indicateurs de performance des ventes :

| KPI | Description |
|------|-------------|
| Chiffre d'affaires total | Montant total des ventes réalisées. |
| Nombre de factures | Nombre total de commandes enregistrées. |
| Nombre de clients | Nombre de clients ayant effectué un achat. |
| Quantité vendue | Nombre total de morceaux vendus. |
| Panier moyen | Valeur moyenne d'une commande. |

---

## 📈 Analyses réalisées

Les analyses développées dans ce projet permettent notamment de :

- Identifier le meilleur client.
- Identifier le meilleur pays.
- Identifier le meilleur commercial.
- Identifier le meilleur artiste.
- Identifier le meilleur genre musical.
- Afficher le Top 10 des clients.
- Afficher le Top 10 des artistes.
- Afficher le Top 10 des albums.
- Afficher le Top 10 des genres.
- Analyser les ventes par année.
- Analyser les ventes par mois.
- Analyser les ventes par pays.
- Analyser les performances des commerciaux.
- Étudier les commandes des clients.
- Évaluer les performances des morceaux vendus.

---

## 🛠️ Technologies utilisées

| Technologie | Utilisation |
|--------------|-------------|
| SQL | Analyse et manipulation des données |
| MySQL | Système de gestion de base de données |
| DBeaver | Environnement de développement SQL |
| Git | Gestion des versions |
| GitHub | Hébergement et partage du projet |
| Chinook | Base de données d'exemple utilisée pour les analyses |

---

## 🧠 Compétences SQL démontrées

Au travers de ce projet, les compétences SQL suivantes ont été mises en pratique :

- Création de vues SQL (Views)
- Jointures (INNER JOIN)
- GROUP BY
- ORDER BY
Fonctions d'agrégation
- SUM()
- COUNT()
- AVG()
- ROUND()
Fonctions de date
- DATE_FORMAT()
Fonctions de chaînes de caractères
- CONCAT()
Fonctions de fenêtrage (Window Functions)
- DENSE_RANK()

---

## 📑 Vues SQL développées

Le projet est organisé autour de plusieurs vues SQL réutilisables.

| Vue | Description |
|------|-------------|
| v_global_kpis | Indicateurs globaux des ventes |
| v_best_customer | Meilleur client |
| v_best_country | Pays le plus performant |
| v_best_employee | Meilleur commercial |
| v_best_artist | Artiste le plus rentable |
| v_best_genre | Genre le plus rentable |
| v_top10_customers | Top 10 clients |
| v_top10_artists | Top 10 artistes |
| v_top10_albums | Top 10 albums |
| v_top10_genres | Top 10 genres |
| v_sales_year | Ventes annuelles |
| v_sales_month | Ventes mensuelles |
| v_sales_country | Ventes par pays |
| v_sales_employee | Ventes par commercial |
| v_customer_board | Tableau de bord client |
| v_customer_orders | Première et dernière commande |
| v_sales_track | Performances des morceaux |

---

## 📸 Captures d'écran

### Tableau de bord des KPI

![Global KPI](Images/global_kpis.png)

### Top 10 Clients

![Top Customers](Images/top10_customers.png)

### Ventes par pays

![Sales by Country](Images/sales_country.png)

### Meilleur artiste

![Best artist](Images/best_artist.png)

---

## 📈 Principaux enseignements

Au cours de ce projet, j'ai appris à :

- Structurer un projet SQL de manière professionnelle.
- Concevoir des vues SQL réutilisables.
- Transformer des données brutes en indicateurs de performance.
- Documenter un projet destiné à un portfolio GitHub.
- Présenter les résultats de manière claire et compréhensible.

---

## 🚀 Conclusion

Ce projet m'a permis de consolider mes compétences en SQL en développant un tableau de bord analytique reposant sur des vues réutilisables.

Ce projet constitue une étape importante dans la construction de mon portfolio de Data Analyst. Il servira de base à de futurs projets utilisant progressivement Excel, Power BI et Python pour approfondir l'analyse et la visualisation des données.

---

## 📄 Licence

Ce projet est distribué sous la licence MIT.

---

## 👨‍💻 À propos de l'auteur

Je suis actuellement en formation en Data Analytics avec une spécialisation en SQL, Excel et Power BI.

Je développe progressivement un portfolio de projets orientés analyse de données afin de renforcer mes compétences techniques et de répondre à des problématiques métier concrètes.

📍 Bamako, Mali

🔗 LinkedIn : https://www.linkedin.com/in/ousmane-dembele-16381b290/

🔗 GitHub : https://github.com/ousdem94-crypto/sql-sales-dashboard

---
## 📚 Autres projets

Retrouvez l'ensemble de mes projets d'analyse de données dans mon portfolio GitHub :

🔗 https://github.com/ousdem94-crypto/sql-data-analytics-portfolio
---

> Dernière mise à jour : 30 juillet 2026
