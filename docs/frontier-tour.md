# Sampling the topology frontier

A question is a list of distinct property IDs, with `~` marking false values.
For example, `go-space open-components ~locally-connected` asks whether
a generalized ordered space can have open components and fail to be locally
connected. One can answer it by exhibiting such a space or by proving that
the two hypotheses imply local connectedness.

## Take a sample

Run from the repository root. Keep the snapshot in the ignored work directory.
It records the evidence available **before** adding any answers. Record the
starting commit alongside it when reporting results. Building the snapshot
takes much longer than drawing a sample.

```sh
mkdir -p work/tour
git rev-parse HEAD >work/tour/start
uv run python -m topology_by_example.frontier_tour snapshot work/tour/base.json
uv run python -m topology_by_example.frontier_tour draw work/tour/base.json \
  --seed 61172 --width 3 --bias proof --count 20
uv run python -m topology_by_example.frontier_tour draw work/tour/base.json \
  --seed 711 --require go-space --width 4 --bias example --count 10
```

The output is JSON Lines. Each `terms` list passes three tests.

1. All signs hold simultaneously in some Boolean model of the ZFC clauses.
   The SAT call leaves side conditions free except as constrained by the theory.
2. No single screened profile establishes all the requested signs.
3. For **every** deletion, a named unconditional space establishes the remaining
   signs. These witnesses, listed in `faces`, also cover all smaller subsets.

This deliberately strong requirement on the deletions makes minimality easy to
inspect. A face may also give an `undecided` space with neither sign known for
the omitted property. It is a lead for a proof about that space. Missing facts
never count as negative evidence.

The sampler proposes weakenings of existing forbidden assignments by dropping
one sign or replacing one sign by a consequence of a binary law, including
contrapositives. In this case `source` names a theorem motivating the proposal.
It also tries `--draws` uniformly random signed lists (default 20,000). Repeat
`--require` to fix several signs. Deduplicated survivors are sampled without
replacement, with double weight for weakenings. The `example` bias gives a
further factor of eight to lists with an undecided lead, and `proof` gives it
to lists without one. The default `mixed` skips this factor. These are search
heuristics. Neither row counts nor awards enter the weights.

## Compare two near misses

To look for a counterexample, try to combine features of spaces that fail
different parts of a question. For example, given `a b ~c`, compare a
space satisfying `~a b ~c` with one satisfying `a ~b ~c`. What forces the
loss of `b` when the second construction secures `a`?

```sh
uv run python -m topology_by_example.frontier_tour contrast work/tour/base.json \
  --seed 23577 --width 3 --count 20 --min-shared 100 --extra-conflicts 0
```

`contrast` takes the same proposals in the same seeded order as `draw`.
It looks for two named deletion witnesses that each provably fail
their omitted sign. By default the spaces must agree on at least 100
properties and disagree on just those two. The counts use all known
consequences in the snapshot. A property unknown on either side
contributes to neither count. Conditions do not count as properties.
The contrast is a search aid. Agreement on the known values can hide
substantial differences between the spaces.

The `contrast` field gives the spaces, the requested sign each fails,
the number of agreements, and any other properties on which their
values conflict. Raise `--extra-conflicts` to allow such differences.
The first qualifying pair in the search is used, starting with the
deletions with fewest known counterexamples. Each unordered pair is
used at most once per run. The count limits the output after filtering.

## Audit a selection

Store one whitespace-separated list of signs per line. To audit a collection
of proposed impossibility results, run

```sh
uv run python -m topology_by_example.frontier_tour check work/tour/base.json \
  work/tour/questions.txt --independent-exclusions
```

This rejects repeated questions, rechecks all three tests, and verifies for
each assignment that forbidding **all the others together** still permits it.
This last test avoids counting corollaries that the original SAT theory would
deduce from the other exclusions. Omit the flag for a list including examples.
An audit checks the questions. Each answer needs its own Lean verification.

## Scope of the evidence

The sampler uses the [pair audit](../src/topology_by_example/pair_coverage.py)
for named profiles, catalogue claims, supplementary facts and unconditional
rules, including consequences by cases on CH. It also incorporates the ZFC
clauses from the counting theory. Every profile is closed under SAT implication
for the full-match test. Constructions use checked transfers at intermediate
nodes, including when a catalogue existence proof supplies an operand.
The screen includes sparse studies' unconditional witnesses and the recipe
lists for pair completion, property expansion and triple priorities. Batching
bounds the number of simultaneously cached intermediate profiles.

This is a finite screen. Conditional witnesses, unrecorded constructions and
other consequences of the mathematics can still settle a candidate. The
[exhaustive frontier tool](agents/tools.md#enumeration-and-frontier-tooling-exploratory)
can explore operator closure on smaller projections. Check the relevant
literature and catalogue before treating an unsolved lead as an open problem.
