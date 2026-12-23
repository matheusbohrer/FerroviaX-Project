# FerroviaX

A railway management web app. Passengers see service alerts, driver schedules and a map. Administrators manage users, trains, sensors, alerts and support tickets.

A student team built it from April to December 2025 at SESI/SENAI in Brazil, for the technical diploma in Systems Development. The interface is in Portuguese. The ESP32 firmware lives in [FerroviaX-IoT](https://github.com/matheusbohrer/FerroviaX-IoT).

**PHP · MySQL · JavaScript · Leaflet · Bootstrap**

[Matheus Bohrer](https://github.com/matheusbohrer) was the lead developer, with 74 of the 134 commits in 2025. Main work: the [admin panel](interface_admins/geral_admin.php), four of the eleven database tables, and the map with address search. [The whole team](#team) is below.

![Map page with eleven stations across Brazil and one route](docs/map.jpg)

| Admin panel: trains | Passenger: alerts | Passenger: home |
| --- | --- | --- |
| <img src="docs/admin-trains.jpg" alt="Admin page to add, edit and delete trains" width="520"> | <img src="docs/alerts-mobile.jpg" alt="Service alerts on a phone" width="200"> | <img src="docs/home-mobile.jpg" alt="Driver schedule and map on a phone" width="200"> |

## What works

**For passengers**
- Create an account and log in, with hashed passwords and separate roles for passengers, admins and drivers
- Read service alerts by line and type
- See each driver's line and schedule, and the list of trains
- Open a map of the stations and search any address on it (Leaflet, OpenStreetMap and the Nominatim API)
- Send a support ticket, rate the app and change the profile photo

**For administrators**
- Change user roles
- Add, edit and delete trains, sensors and alerts
- Read, edit, close and delete support tickets
- Read app ratings

## Database

Eleven MySQL tables. The part that models the railway:

```mermaid
erDiagram
    rotas ||--o{ rota_estacoes : has
    estacoes ||--o{ rota_estacoes : "is a stop in"
    usuario ||--o{ itinerario : drives
    trem ||--o{ itinerario : runs
    usuario ||--o{ suporte : opens
    usuario ||--o{ avaliacoes : writes
    usuario ||--o{ alertas_recebidos : receives
    alertas ||--o{ alertas_recebidos : "is delivered as"
    rota_estacoes {
        int id_rota FK
        int id_estacao FK
        int ordem "order of the stop on the route"
    }
```

`rota_estacoes` keeps the order of the stations, so one station can belong to several routes at different positions.

The three station and route tables (`estacoes`, `rotas`, `rota_estacoes`) and their sample data come from an example our teacher gave us. The team designed the other eight.

## Run it

You need PHP 8 with `mysqli`, and MySQL or MariaDB. [XAMPP](https://www.apachefriends.org) has both.

```bash
git clone https://github.com/matheusbohrer/FerroviaX-Project.git
cd FerroviaX-Project

mysql -u root < sql/ferroviax.sql
mysql -u root ferroviax < sql/trem.sql
mysql -u root < sql/popular_banco.sql   # demo data

php -S localhost:8000
```

Open <http://localhost:8000/php/telainicial.php>. The database settings are in `php/bd.php`.

| Demo account | Password | Role |
| --- | --- | --- |
| `admin@example.com` | `ferroviax` | Admin |
| `usuario@example.com` | `ferroviax` | Passenger |

## Team

| | Main work, by git history |
| --- | --- |
| [Matheus Bohrer](https://github.com/matheusbohrer), lead developer | Admin panel, the alert, rating and support tables, map page with address search, most of the styling |
| [Guilherme Martins](https://github.com/GuilhermeFCmartins) | Login, registration, sessions, profile photos, user table, first version of the home page |
| [Felipe Reis](https://github.com/felipelucasbdosreis) | Support and alert pages, confirmation page |
| [Cauã Chupel](https://github.com/cauachupel) | About page, parts of the admin home page |
| [Lucas Gandra](https://github.com/Correia-G) | Early styling |

## Known limits

This is a school project and it is not hardened for the public internet.

- Drivers have a role but no page of their own yet.
- The balance, promotions, family, maintenance and report screens are designs with sample content. They do not save anything.
- Some delete buttons in the admin panel are plain links, so they should become forms.
- Forms have no CSRF tokens, and profile photo uploads do not check the file type.
- The map shows routes, but its buttons to create and edit them do nothing yet.
- The ESP32 boards and the web app are not connected yet.

In December 2026 an AI coding agent (Claude Code) fixed the setup scripts, put the admin pages behind the admin login, replaced the last raw SQL with prepared statements and connected the map to the database. Those commits are marked in the history.

## License

[MIT](LICENSE)
