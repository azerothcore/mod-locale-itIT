# mod-locale-itIT

Adds the Italian locale (`itIT`) to AzerothCore.

The module registers `itIT` as a new client locale, so players using an Italian 3.3.5a client see the
game texts in Italian. It ships the Italian translations of the world database:

- creature names and texts
- items and item sets
- quests and quest greetings
- gossip options, NPC texts and broadcast texts
- game objects, page texts, points of interest and trainer greetings

## Requirements

- AzerothCore updated to commit `0ef64e8` or above.
- A WoW 3.3.5a italian client.

## Installation

1. Clone this repository into the `modules/` directory of AzerothCore.
2. Re-run CMake and rebuild the server.
3. Start the worldserver: the database updater applies the SQL files in `data/sql/db-world/`
   automatically.

## How to Contribute?

If you want to help this module grow, before opening any PR, I recommend that you follow the [Translation Rules](https://mega.nz/file/chF21aoB#C46edG3vYMg2z3O9axbSWbQSSjRJ7jUwscL-P7dyrpA).\
I also created a [Glossary](https://mega.nz/file/JtUCVBiZ#3SIQB0nxfq5KQ-b4ZgG0YQPErBZewAaHEGM4j1UvBec) (Updated: 28/11/26) that contains the vast majority of the localized terms used for this module and the client created by Horrid Gremlin.

## About VerifiedBuild
This module uses VerifiedBuild columns but, unlike the AzerothCore standard, the values are set to 0 or 1. \
This choice was made because, even if some translations come from official sources, it is essentially impossible to understand what their original reference build is. \
When a row has VerifiedBuild set to 1, it means that the entire translation comes from an official source. \
In some cases, there are rows that come from an official source but have VerifiedBuild set to 0. This usually happens when an official localization has been edited by the translator to match the English AC version.

## Current State (81%)
| Table                          | Origin  |Translated| Missing  |    % |
|--------------------------------|--------:|---------:|---------:|-----:|
| broadcast_text                 |  72.948 |   72.328 |      620 |  99% |
| creature_template (Name)       |  27.371 |   26.979 |      392 |  98% |
| creature_template (Title)      |   5.604 |    5.559 |       45 |  99% |
| creature_text                  |  18.847 |   17.882 |      965 |  94% |
| gameobject_template            |  20.658 |    9.078 |   11.580 |  43% |
| gossip_menu_option             |   4.686 |    4.007 |      679 |  85% |
| item_set_names                 |   2.481 |    2.267 |      214 |  91% |
| item_template                  |  46.096 |   36.441 |    9.655 |  79% |
| npc_text                       |   8.339 |    7.734 |      605 |  92% |
| page_text                      |   1.951 |      609 |    1.342 |  31% |
| points_of_interest             |     463 |      457 |        6 |  98% |
| quest_greeting                 |     199 |        8 |      191 |   4% |
| quest_template (Title)         |   9.456 |    6.495 |    2.961 |  68% |
| quest_template (Details)       |   7.989 |    5.406 |    2.583 |  67% |
| quest_template (Objectives)    |   7.980 |    5.451 |    2.529 |  68% |
| quest_template (EndText)       |     485 |      354 |      131 |  72% |
| quest_template (CompletedText) |   6.140 |    4.333 |    1.807 |  70% |
| quest_template (ObjectiveText1)|     934 |      765 |      169 |  81% |
| quest_template (ObjectiveText2)|     265 |      214 |       51 |  80% |
| quest_template (ObjectiveText3)|     164 |      123 |       41 |  75% |
| quest_template (ObjectiveText4)|      67 |       44 |       23 |  65% |
| quest_offer_reward             |   8.652 |    3.629 |    5.023 |  41% |
| quest_request_items            |   6.243 |    2.016 |    4.227 |  32% |
| trainer                        |     125 |      125 |        0 | 100% |
| acore_string                   |   1.364 |      284 |    1.080 |  20% |

## Credits

- [Rorschach91](https://github.com/Rorschach91): author
