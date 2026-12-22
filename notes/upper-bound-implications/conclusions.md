# Outcomes of the implication survey

The [initial plan](research.md) used the 312-property theory at
`dc0ec9a8b`. Here are the results on those inputs. The conditional
count tests all the recorded contexts. Two exclusions can both affect
that count even if the hypotheses yielding them are inconsistent together.

| Added results, cumulatively | Unconditional upper bound | Conditional upper bound |
| --- | ---: | ---: |
| Survey base | 6,387,425,325,896,263,323 | 1,551,777,088,351,097,754 |
| Miller selection | 6,387,425,325,896,263,323 | 1,424,491,541,078,297,238 |
| Strongly connected cut points | 6,367,921,889,270,438,234 | 1,420,796,502,691,190,461 |
| Laver amalgamation | 6,367,921,889,270,438,234 | 962,244,962,718,243,565 |

The counts are for complete assignments on the survey base. The score
depends on the separate sequence of exact snapshots on main.

## Which hypotheses matter?

The [Miller implication](../../content/theorems/miller-menger-omega-lindelof-implies-omega-menger.md)
uses ω-Lindelöfness to code countably many
ω-covers. A closed relation gives a metrizable Menger space whose
coordinate covers record the original ones. The coding map itself
need not be continuous.

The [real function from a moved cut](../../content/theorems/real-function-moving-cut-point.md)
rules out moving a cut under strong connectedness. This also gives
nontrivial point stabilizers in the presence of a cut. On the
[reciprocal line](../../content/spaces/reciprocal-line/index.md)
every homeomorphism is a translation and every point is a cut.
It refutes both extensions without strong connectedness.

The [labelled ladder space](../../content/spaces/labelled-ladders/index.md)
under diamond is compactly coherent and even k-Rothberger but has
an ω-cover with no groupable subcover. This also rules out an ordinary
Menger strategy for the second player. Thus neither proposed positive
implication is valid in all models. An example in ZFC without additional
hypotheses or a model satisfying either implication would give further
information.

The [Laver model](../../content/theorems/laver-model.md) supplies one
ω-hitting subfamily small enough for simultaneous eventual domination.
The [topological argument](../../content/theorems/laver-alpha-2-implies-alpha-1.md)
applies to arbitrary spaces, including overlapping convergent sets.
The [CH matrix](../../content/spaces/matrix-alpha-1-5/index.md)
gives the opposite side for both TBE-OP-11572 and TBE-OP-11573.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
