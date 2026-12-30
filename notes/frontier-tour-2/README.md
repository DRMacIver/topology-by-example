# A second tour of the frontier

The [first tour](../frontier-tour/README.md) ends at
[`21a1f7e79c`](https://github.com/DRMacIver/topology-by-example/commit/21a1f7e79c711929f155edd83140f90a38400fb5).
The numbering continues here, with all the earlier results included in
the starting theory. A tilde means that a property fails. Each numbered
question links to an example realising its signs or to an implication
proving the combination impossible.

## What to look for

What happens if we combine the distinguishing features of two nearly
identical spaces? The [contrast sampler](../../docs/frontier-tour.md#compare-two-near-misses)
pairs two spaces which each miss a different sign, with a proof of its
opposite. At the strictest setting they agree on at least a hundred
properties and differ on just the two signs among properties known on
both sides. We also explored wider comparisons, weakened familiar
theorems and pursued questions suggested by the proofs.

The following four draws give a starting pool. Each takes up to 5,000
questions. The 4,382 distinct combinations include many variants of
one another. Neither table size nor points enter the selection.

| Seed | Signs | Bias | Random proposals | Minimal gaps |
| ---: | ---: | --- | ---: | ---: |
| 23577 | 3 | proof | 30,000 | 1,446 |
| 102100 | 3 | example | 130,000 | 2,017 |
| 501337 | 4 | proof | 175,000 | 2,060 |
| 4522 | 2 | mixed | 100,000 | 131 |

## Checking a question

At the start, the theory has 39,386 clauses. The search includes 9,195
spaces and existence results and replays 118,709 construction recipes.
Each assignment must be satisfiable, with no witness even after closing
the known facts under the theory. Deleting any one sign must give
a witnessed assignment. Finally, for each question the solver must
still find a model when every other selected assignment is forbidden.

Use [the snapshot instructions](../../docs/frontier-tour.md) with the
content at the starting commit. With the answers present, run

```sh
uv run python notes/frontier-tour/audit.py --second work/tour2/base.json
```

The audit checks the numbered questions, reports one witness per
deletion, and compares each answer with the conclusion or space profile
recorded in the library. The Lean build and declaration checker verify
the underlying proofs separately.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
