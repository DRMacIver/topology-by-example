# Replaying the Artinian search

We ask for a space with each of 312 prescribed truth values, one of
which is the Artinian property. A candidate is a complete Boolean
assignment that passes the stated necessary conditions. Existence
requires a witness.

## Reproduction

From a built checkout run

```sh
uv run python notes/artinian/replay.py --proofs --export work/artinian-witnesses.txt \
    --chains work/artinian-chains.jsonl
```

The optional argument `--table PATH` compares every finite word with
the Lean export described below. The export of witnesses has one line
per distinct complete assignment. The first field is a hexadecimal
integer whose bit $i$, counting from zero at the right, is the truth
value of the $i$th property in lexicographic order of identifiers. The
second field gives the hypothesis, with `zfc` for no hypothesis. The
third gives the witness. In a construction, a name of the form
`finite-w` means the model for the unsigned decimal word $w$ in the
finite catalogue. The final three arguments of a refinement are
the output word and the bits for existence of a cut point and for
all point stabilizers being nontrivial. The preceding arguments are
one or two input words. The exception `unitWord(v,c,s,p)` uses no
input word. Its fourth argument records pointed contractions at
every point.

See [the verification guide](../../docs/verification.md) for the
checks of the input laws and individual spaces. The replay uses the
compiled library for the additional finite refinements when passed
`--proofs`. As with the other searches, the combinatorial calculations
run outside Lean.

## Frozen search

The starting commit is `37b6da041b75f9dd77461b9b5ca03848955ac97c`.
[The formula](baseline.cnf) is the restriction of its unconditional
`extract_theory_cnf` to Artinian spaces. Each line is a disjunction.
A leading `~` negates a literal. There are no auxiliary variables.
To compact the formula we discarded implied clauses, substituted the
forced signs, retained those signs as units, then discarded redundant
clauses again. This does not require trusting the simplifier. Running
the replay with `--at-start` against the original checkout checks both
implications by SAT. Keep the script and its data together and run
them with the package and content of the original checkout for that
test. On the working version the replay checks that every surviving
assignment satisfies every frozen clause.

The frozen count is 146,618,411, including 30,857 finite assignments.
Both the original and surviving counts are checked by a separate
recursive counter using unit propagation and splitting on a frequent
variable. It multiplies by two for each unassigned variable that
disappears from the residual formula. The native counter and the
recursive one agree.

[The original named witnesses](prior.txt) give 19 distinct profiles
after closing their proved signs under the original clauses. Of these,
17 are already complete before the SAT closure. The original finite
table gives 505 uniquely determined extensions, six overlapping the
named witnesses. Thus 518 can be identified already from these two
collections. We retain the entire frozen search in the comparison so
no candidate is lost through a convention about which constructions
were previously known.

## Finite inputs

The proof of the finite lower bound used here is the archived theorem
`TopologyByExample.FinitePoset.Compact.ncard_realisedRows` at
`185ece15fa744afd86085edbaf79ac066016f018`. The optional table in the
current checkout has stale imports after library consolidation.
For reproduction use the indicated revision in a separate directory,
with the same pinned toolchain and Mathlib cache, following the
[finite catalogue instructions](../../docs/finite-t0-catalogue.md).
From its Lean directory the commands are

```sh
lake exe cache get
lake build --wfail TopologyByExample.Wip.FiniteT0Compact
lake env lean --run ../tools/export_finite_t0_catalogue.lean --profiles > /tmp/artinian-table.jsonl
```

The table was rebuilt at that revision. The definitions of
`Property.holds`, `coordinate`, `realisedRows` and `wordRow32`
agree with the definitions in the consolidated finite modules.
The [current dictionary](../../src/topology_by_example/finite_profiles.py)
also checks each coordinate against the corresponding property and
each upper-bound clause against the compiled finite-space theory.
The size-one test means subsingleton and nonempty.

For each of the 2,260 distinct realised words, all its Boolean
completions on the 312 properties are collected. The projection has
exactly 2,260 distinct words and was compared with the exported list.
Only signs common to every completion may be used on an arbitrary
representative of a given word. Even an incomplete profile therefore
gives a legitimate input to a construction.

[The finite refinements](finite.py) propose words from attached
leaves, doubles, marked products, diagonal actions and sums. Their exact conclusions
are checked by the fixed catalogue verifier against the
[construction theorems](../../lean/TopologyByExample/Slices/FiniteT0/).
Where an input word is needed, its realisation is a hypothesis
and the word must occur in the verified finite table. The direct
constructions for pointed contractions have no such hypotheses.
We again intersect all completions, this time with the extra signs
prescribed.

The remaining finite T₀ examples are [explicit orders](orders.tsv).
The expression `order(n,p)` gives the size and the integer formed
by packing the masks of principal ideals into consecutive blocks
of $n$ bits starting with the least significant block. The
[test](../../lean/TopologyByExample/Slices/FiniteT0/ArtinianFiniteUnitCodes.lean)
verifies that the relation is a partial order and checks 36 signs
for its upper topology. These are the 32 coordinates, the existence of a cut
point, nontriviality of all point stabilizers, the door property and
the four-point lower bound. Each of the 96 orders determines a unique
complete profile. The replay checks the finite T₀ count against the
number of distinct unconditional witnesses after combining all methods.
Of 5,623 initial finite T₀ assignments, 245 are excluded and all
5,378 others have unconditional witnesses.

## Hereditarily connected spaces

[The chain calculation](chains.py) gives an existence criterion for
each of the 876 remaining profiles in this class. It checks the list
by blocking every entry and asking for a further model, validates
the links to the construction theorems and verifies that each set of
proved signs determines exactly one complete assignment. The optional
`--chains` output gives the parameters, signs and references for each
assignment. The check of the signs against the mathematical criteria
is a separate step from the Boolean computation.

Write $k$ for the size of the space, $c$ for the continuum and
$P=2^c$. A chain certificate gives the construction, the choice
of $k$, the number $\lambda$ of levels in the infinite case, a
tail, a default fibre size and the exceptional sizes. For a finite
chain the list gives all the fibre sizes in order. For a T₀ space
all fibres are singletons. In the infinite case start with the
initial ordinal of size $\lambda$. The tail is either empty
(`initial`) or an ordinal sum with $1$, $\omega$ or $\omega_1$.
For the latter three choices the cofinality is respectively one,
countable infinite or $\aleph_1$. Prescribe the fibres at levels
$0,1,2$ and the last level if present. The remaining fibres have
the indicated constant size or, for `growing`, every finite size
at least two occurs off the prescribed levels. The
[realisation theorem](../../content/theorems/ordinal-indiscrete-fibres-prescribed-sizes.md)
computes the actions, paths, sizes and covering properties. In the
infinite case the index set and every fibre have size at most $k$,
and one of them has size $k$.

The 303 unconditional examples and 573 equivalences with cardinal
conditions are counted separately. The continuum hypothesis and
its negation account for 104 and 178 of the latter. Ordinary gaps
between $\aleph_1$ and $c$ require $\aleph_2<c$ (74 examples).
Between $c$ and $P$ the test `gap_c_power` means $c^+<P$ (107).
In each case a successor cardinal suffices. The two exceptional
[Toronto cases](../../content/theorems/toronto-artinian-chain-intervals.md)
require a cardinal of countable cofinality. Their conditions are
$\aleph_\omega\le c$ and, writing $c=\aleph_i$,
$\aleph_{i+\omega}<P$ (`singular_gap_c_power`). The remaining
108 examples require and suffice for the existence of a measurable
cardinal. [Above the power of the continuum](../../content/theorems/toronto-artinian-chain-above-power.md)
start at $P$ or at a measurable cardinal $\delta$ as appropriate.
Take the successor for uncountable cofinality, or the supremum
of the finite successors for countable cofinality.
The inequality $\aleph_\omega\le c$ is necessarily strict since
$c$ has uncountable cofinality. These equivalences make no assertion
of consistency.

## Products and indistinguishable points

We take [products](products.py) of finite T₀ spaces with infinite
ordinal chains. The second coordinate rigidly distinguishes the
[vertical lines](../../content/theorems/product-rigid-chain-action.md).
For pseudonormality we also need to know whether the chain contains a
[nonempty countable closed set](../../content/theorems/product-pseudonormal-countable-closed-test.md).
The [ordinary tails](../../content/theorems/ordinal-lower-closed-tails.md)
give one choice. For uncountable $\kappa$ we can replace $\kappa+\omega$
by [a countable sum](../../content/theorems/ordinal-lower-countable-sum.md)
of copies of $\kappa$ to remove all countable nonempty closed sets while
preserving the 312 signs of the chain. The export denotes this by `times_omega`.
All the other signs of the product are consequences of the two profiles
and the checked transfer laws.

We also multiply by nontrivial indiscrete spaces. A different construction
`marked(X,K,A,B)` takes a [finite connected quotient](../../content/theorems/marked-indiscrete-fibres.md)
and retains singleton fibres at an isolated point and a closed point
according to the bits $A,B$. When there is a cut point both bits are
required. The other fibres have size given by the cardinal cell $K$,
using four for the finite cell. The [calculation](marked.py) fixes the
quotient, applies the conclusions of the construction, then accepts an
output only if it has a completion and blocking that completion makes
the constraints unsatisfiable.

The [additional choices](marked_more.py) use the same test. In
[`strict(X,K,A,B)`](../../content/theorems/strict-marked-indiscrete-fibres.md)
the two candidate points are comparable and the quotient may be disconnected.
[`closed(X,K)`](../../content/theorems/closed-marked-indiscrete-fibres.md)
keeps all closed points and one further isolated point.
[`ends(X,K,A)`](../../content/theorems/endpoint-marked-indiscrete-fibres.md)
keeps all isolated points for $A=1$ and all closed points for $A=0$.
When two inputs agree on the hypotheses and on the signs used in all
mixed clauses, it suffices to try one of them. Each test uses the
complete profile of its chosen quotient.

Over an infinite quotient without a cut point,
[`middle(X,K,a,b,d)`](../../content/theorems/infinite-marked-indiscrete-fibres.md)
uses singleton, doubleton or ordinary fibres according as each of
$a,b$ is 1, 2 or 3. These choices concern one isolated point and
one closed point respectively. A choice other than 3 at the closed
point requires failure of collectionwise Hausdorffness. The bit $d$
retains a further point that is neither isolated nor closed.
The [calculation](marked_infinite.py) takes the maximum of the
quotient size and the ordinary fibre size in $K$. When both sizes
are in the same cell we may take them equal. For uncountable
quotients we also try countable fibres to preserve local countability.

## Constructions and hypotheses

The replay applies unconditional transfer rules to the known signs
of witnesses, allowing intermediate partial profiles. It deduplicates
complete results by all 312 signs. It also tries completing a profile
separately under CH and its negation. If both branches supply witnesses
for the **same** assignment, a proof by cases gives unconditional
existence. Otherwise the replay checks the exclusion on the opposite
side before classifying an assignment as decided by CH. The relative
consistency citations for both sides are in the
[CH record](../../content/axioms/ch.md).

In a composition we require the output's necessary cardinal condition
to imply the hypotheses of the inputs, possibly after splitting on CH.
The replay checks the condition against each final profile and tests
every unconditional clause on the exported assignments in batches.

An assignment excluded in some axiom context alone has no such
classification. The intersection of all sets of candidates surviving
individual contexts is a separate count. In particular it does not
assume all the hypotheses simultaneously.

---

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
