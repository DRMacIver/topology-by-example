# Cube shattering

The first maximum cube found on `915699505` has **46 free properties**.
Four implications rule out **68.75%** of its assignments. They remove
**75%** of the union of all 7,680 maximum cubes and lower the maximum
dimension to **44**. A repeat on `c10162590` below illustrates why the
dimension can also stay put after a large reduction.

Both experiments use all 305 properties. Every count is an external
computation on the Lean-verified implications and clauses induced by
characterisations. A surviving assignment still needs a topological witness.

## The first cube

In [the saved assignment](cube.json), 30 properties are true, 46 are free
and the other 229 are false. Every one of the 3,568 unconditional clauses
already has a true literal among those fixed. This is stronger than a
free projection, as investigated in [PR #1017](https://github.com/DRMacIver/topology-by-example/pull/1017).
Here the same 259 choices work for every completion.

Two independent calculations give the surviving fraction.

* The space is weakly locally compact and meta-Lindelöf, but fails to be
  para-Lindelöf. A [σ-locally finite network would make it para-Lindelöf](../../content/theorems/weakly-locally-compact-network-meta-lindelof-implies-para-lindelof.md).
  Indeed, a compact neighbourhood has a countable dense subset that meets
  every open set meeting the neighbourhood. Thus a point-countable open
  refinement is locally countable. The network property must be false,
  leaving **one half**.
* The space is connected and has more than one point. An isolated point
  rules out both [injective path connectedness](../../content/theorems/injectively-path-connected-isolated-implies-subsingleton.md)
  and [its local form](../../content/theorems/connected-locally-injectively-path-connected-isolated-implies-subsingleton.md).
  Its inverse image under an injective path starting there would be the
  non-open singleton $\{0\}$. In the local case every other point has a
  neighbourhood missing the isolated point, making that singleton clopen.
  Of the eight triples, four survive without an isolated point and one
  with an isolated point. This leaves **five eighths**.

Consequently $5/16$ of the cube survives, or **21,990,232,555,520** out
of **70,368,744,177,664**. Fixing both the network and the isolated point
properties false gives a surviving 44-dimensional subcube.

The fourth implication matters on other maxima. A
[$k_1$-space with a σ-locally finite network has countable tightness](../../content/theorems/k1-space-network-implies-countable-tightness.md).
Each compact subspace has a countable network and hence countable tightness.
Testing closedness on compact subspaces transfers the result to the whole
space. On the first cube this gives no further reduction once the network
property is false.

The Lean proofs are in [CompactNetworkTests](../../lean/TopologyByExample/Theorems/CompactNetworkTests.lean)
and [IsolatedInjectivePaths](../../lean/TopologyByExample/Theorems/IsolatedInjectivePaths.lean).
The global path argument uses an existing lemma about nonempty open sets
in a nontrivial injectively path connected space.

## All original maxima

The 7,680 cubes have distinct sets of free coordinates. Exactly 32
coordinates are free throughout. The four implications involve eleven
coordinates whose possible states across the maxima have a short description.

| State | Properties |
| --- | --- |
| True | Connected, $k_1$ |
| False | Para-Lindelöf, at most one point |
| Free | Countable tightness, injectively path connected, locally injectively path connected |
| True or free | Has an isolated point, has a σ-locally finite network, weakly locally compact, meta-Lindelöf |

All 16 patterns in the last line occur. The least restrictive case
leaves all four choices free. The path fraction is then $5/8$. Without
the network the other implications impose no restriction. With the network,
countable tightness is compulsory and at most one of weak local compactness
and the meta-Lindelöf property can hold. The fraction left on these four
coordinates is $1/2 + (1/2)(1/2)(3/4) = 11/16$. Fixing any of the four
optional properties true can only decrease the fraction, since changing
one of them from true to false preserves these restrictions. Thus **every
maximum cube loses at least $73/128$**. In 960 cubes the three hypotheses
of the para-Lindelöf implication are fixed true, eliminating the entire cube.

The union falls from **22,543,424,343,244,800** to **5,635,856,085,811,200**
different assignments. The count takes overlaps into account.

## Repeat after more theorems landed

The theory on `c10162590` already has maximum dimension **44**. The first
optimum found in this run loses 37.5%. Choosing a tied optimum
[with an isolated point](cube-c10162590.json) leaves both path properties
free and forces both false after the proofs. This removes **75%** of the
assignments, leaving $2^{42}$.

All 15,040 maxima here have the network property fixed false. The path
properties remain free in all of them. Of these cubes, 6,560 have an
isolated point fixed true, 6,560 leave it free and 1,920 fix it false.
The last group survives intact, so the maximum is still 44. Counting
overlaps once, the union falls from 9,643,575,969,054,720 to
5,604,545,774,223,360 assignments, a reduction of **41.88%**.
This comparison measures the same four implications against a different
baseline. The reductions cannot be added.

## Effect across all profiles

The following are exact model counts for the full CNFs, before any
reductions by operators. The second row adds all 37 conditional clauses
to the original theory. It tests whether a complete profile survives
each axiom context separately, without asserting joint consistency of
the axioms. There are no hidden property coordinates in this comparison.

| Baseline | Maximum before → after | Profiles before | Profiles after | Removed |
| --- | ---: | ---: | ---: | ---: |
| `915699505`, ZFC | 46 → 44 | 95,721,372,733,945,895,732 | 80,372,940,522,081,924,544 | 16.03% |
| `915699505`, all contexts | 45 → 44 | 39,104,803,159,504,339,589 | 32,760,054,875,645,157,115 | 16.22% |
| `c10162590`, ZFC | 44 → 44 | 43,946,855,888,203,412,361 | 37,757,624,989,422,883,037 | 14.08% |

On the first baseline the union of maximum cubes accounts for only
0.024% of the theory. Nearly all the excluded assignments therefore
lie outside that union. The value of a maximum cube in this experiment
was to expose missing implications that apply much more widely.

## How to repeat the experiment

Run from the repository root.

```sh
uv run python notes/cube-shattering/search.py
uv run python notes/cube-shattering/search.py --replay
uv run python notes/cube-shattering/search.py --census
uv run python notes/cube-shattering/search.py --census --all-contexts
```

The default prints one maximum cube for the current checkout. The replay
removes the four records in memory, recomputes the induced clauses, and
measures the effect of restoring the records. It prints the baseline
fingerprint and checks the corresponding saved cube when it recognises
the input. Use the content at `3fa5d5fbd` for the first comparison and the
content at `c10162590` with the four records added for the second. The
script uses the checkout's own loader.

The solver introduces two selectors per property, fixing it true or
fixing it false. At most one may be selected. Each non-tautological
clause must have a selected literal, since otherwise its free literals
can all be falsified at once. Conversely this condition suffices.
RC2 minimises the number of selected literals. Each reported cube is
checked directly against every input clause.

Replay blocks successive patterns of fixed and free choices on the
eleven relevant properties until the optimum worsens or the search is
exhausted. It counts the remaining assignments by enumerating only the
affected free bits. The census blocks whole cubes instead. To count
their union, start with the literals common to all of them and subtract
the count satisfying the negation of every cube. Repeat with the four
extra clauses imposed in both counts.

For the global counts use the optional exact counter, as in the bounds
workflow. Add `--all-contexts` for the second row.

```sh
PYTHONPATH=src uv run --no-project --python 3.13 --with pyganak --with python-sat \
  --with pyyaml --with jinja2 --with markdown --with latex2mathml \
  python notes/cube-shattering/search.py --global-count
```

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
