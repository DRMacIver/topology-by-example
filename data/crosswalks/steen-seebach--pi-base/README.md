# Crosswalk: Steen & Seebach ↔ pi-Base

This is our own work, kept separate from the faithful source layers. It connects
the book layers (`data/sources/steen-seebach`, `data/sources/steen-seebach-2e`)
with the pinned pi-Base snapshot (`data/sources/pi-base`).

| File | Contents |
| --- | --- |
| `spaces.yaml` | For each of the book's 143 examples, the pi-Base space(s) and the kind of correspondence (`counterexamples-id`, `alias-or-text`, `family` with every instance, `uncertain`, `none`), any `not_compared` instances, and any `upstream_corrections` we rely on |
| `properties.yaml` | For each book property id (both editions), the pi-Base formula equivalent **by concept**, the relation (`same`, `same-under-different-name`, `conjunction`, `negation`, `different-concept`, `absent`), name-trap `warning`s and the `reading` used for ambiguous book definitions |
| `disagreements.yaml` | GENERATED and pinned: every book cell that disagrees with pi-Base, or where the book's charts conflict, for both editions, with pi-Base's justification and our adjudication `status` |

Schemas are in each file's header comment. `topology_by_example.crosswalk`
loads and validates the crosswalk: ids resolve on both sides, every example and
property is covered, and `counterexamples_id`s are consistent with the snapshot.

Compare and pin:

```sh
uv run python -m topology_by_example.compare_pibase [--book steen-seebach-2e|steen-seebach] [--format text|csv|json] [-o FILE]
uv run python -m topology_by_example.compare_pibase --write-disagreements   # keeps status/note of persisting entries
```

`uncertain` examples are excluded from comparisons by default
(`--include-uncertain` to include them; never in the pinned file).
`tests/test_pibase_data.py` fails if the computed disagreements differ from
`disagreements.yaml`. A pi-Base refresh or a crosswalk edit therefore shows
up as a diff to review.

A disagreement is a work item, not a verdict: both the book and pi-Base can be
wrong, and so can this crosswalk. Record the outcome in `status` (and `note`).
