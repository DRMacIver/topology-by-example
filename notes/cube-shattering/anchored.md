# Largest cubes through sampled assignments

A property assignment $a$ satisfying the full ZFC theory may belong to many
strong cubes. In each clause, mark the coordinates whose literals are true
at $a$. A set $F$ of coordinates fixed to their values in $a$ defines a
strong cube precisely when it meets every marked set. If it misses one,
we can falsify that whole clause by choosing the remaining signs. The theory
has already discarded tautologies.

Finding a largest cube through $a$ is therefore a minimum hitting set
problem. Fix every sole witness to a clause and remove the clauses covered
by these forced coordinates. Each remaining clause gives a hard disjunction
of its marked variables. Each selected variable costs one. Clauses implied
by the others can be omitted during optimisation since they leave exactly
the same cubes. [The implementation](anchors.py) checks each answer against
the original clauses.

## Finding and scoring conjectures

Take two separate samples of complete assignments, aiming to give each
satisfying assignment equal weight. Use the first sample to generate one
largest cube per draw, retaining multiplicities. Look for frequently
co-occurring free coordinates and the positive and negative literals fixed
throughout their supporting family. An obstruction can also rule out a
whole fixed background.

Score a conjecture by the fraction of assignments it rules out in the
second sample. For a batch, count each assignment at most once. Many
large cubes overlap, and choosing a largest cube through an assignment
need not leave that assignment uniformly distributed on the selected
cube. Averaging the fractions cut from individual cubes can therefore
give a biased estimate. Use exact model counts to measure the effect
of the proved implications.

The input files below contain one JSON object per line, with `true` listing
the true property IDs and `free` an empty list. All other properties are
false. An optional `false` list must give this complement. Use samples
from the same version of the theory as the checkout.

```sh
uv run python notes/cube-shattering/anchors.py discovery.jsonl > cubes.jsonl
uv run python notes/cube-shattering/itemsets.py cubes.jsonl --min-support 500 --max-seed 3
uv run python notes/cube-shattering/itemsets.py holdout.jsonl \
  --score 'pseudoradial countable-tightness t1 => pytkeev'
```

On complete assignments the number of cubes cut is simply the number
of violations, zero for the example once the theorem is included.

## First experiment

We used the 312-property ZFC theory at `e0f3df42f` with the implications
from #1281, #1286, #1293 and #1295 included on both sides. The samples
were approximate. We used two separate sets of sequential Monte Carlo
runs on an earlier 305-property theory, resampling runs in proportion to
their estimated model counts. We filtered out obsolete assignments and
enumerated the surviving extensions to the seven added coordinates before
sampling from the extensions. Multiplicities were retained throughout.
The 3,000 discovery draws had median largest dimension 33, with quartiles
31 and 35. Only nine attained the global maximum of 41.

The [Pytkeev implication](../../content/theorems/pseudoradial-countable-tightness-t1-pytkeev.md)
ruled out 85 whole sampled cubes and restricted 432 more. It missed
every global maximum. A
[trivial stabilizer in a non-$T_0$ space](../../content/theorems/trivial-stabilizer-inseparable-pair.md)
determines the entire homeomorphism group. Its finiteness alone cut
755 sampled cubes and 80 global maxima.

The [ten implications](anchored-stabilizers.txt) together removed
13,338 of 60,000 held-out draws. Exact counting gave a reduction from
10,079,828,572,815,374,990 to 7,740,335,498,498,980,500 assignments,
or **23.21% (0.38100 bits)**. The 101,520 surviving maxima have union
7,329,396,050,362,368, down from 7,371,143,132,479,488.

Projecting both theories onto the original 305 coordinates gives the same
set of assignments. To check this, eliminate each of the seven new variables
in turn by resolution. Retain clauses omitting that variable and all
non-tautological resolvents between its two signs. Every additional clause
of the resulting projection is implied by the earlier projection. The
gain measures restrictions on the possible extensions of older profiles.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
