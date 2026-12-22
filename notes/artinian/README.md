# Artinian spaces on all 312 properties

We ask for a space with each of 312 prescribed truth values, one of
which is the Artinian property. A candidate is a complete Boolean
assignment that passes the stated necessary conditions. Existence
requires a witness. The [original search](#frozen-search) and
[98 additional implications](exclusions.tsv) give a short decision
procedure. Any complete assignment failing an implication is impossible.
For every surviving assignment the designated cardinal condition is
both necessary and sufficient.

| Outcome | Complete assignments |
| --- | ---: |
| Excluded in ZFC from the original search | 142,708,857 |
| Realised in ZFC | 1,113,395 |
| Independent relative to the recorded ZFC consistency results | 2,335,916 |
| Equivalent to existence of a measurable cardinal | 460,243 |
| **Original candidates** | **146,618,411** |

The last three classes account for all 3,909,554 survivors. Among them
are 22,682 finite profiles, all realised in ZFC. The 1,132,635 T₀
profiles include 293,072 realised in ZFC. No topological case is left
open. There is no assertion here of the consistency of a measurable
cardinal relative to ZFC.

## Reading the cardinal condition

Write $k=|X|$, $c=2^{\aleph_0}=\aleph_i$ and $P=2^c$. For a surviving
profile, take the following cases in order. The two exceptional
conditions apply to hereditarily connected Lindelöf Toronto T₀ spaces
in the indicated open intervals. They follow from the
[countable cofinality test](../../content/theorems/toronto-artinian-chain-intervals.md).

| Prescribed size | Necessary and sufficient condition | Profiles |
| --- | --- | ---: |
| $k$ at least some measurable cardinal | A measurable cardinal exists | 460,243 |
| $k\le\aleph_0$ or $k\ge P$ in the remaining cases | None | 1,113,395 |
| $k=\aleph_1=c$ | CH | 575,392 |
| $k=\aleph_1<c$ or $\aleph_1<k=c$ | Failure of CH | 937,836 |
| $\aleph_1<k<c$, exceptional | $\aleph_\omega\le c$ | 1 |
| $\aleph_1<k<c$, ordinary | $\aleph_2<c$ | 362,444 |
| $c<k<P$, exceptional | $\aleph_{i+\omega}<P$ | 1 |
| $c<k<P$, ordinary | $c^+<P$ | 460,242 |

The [partition check](decision.py) counts these cases independently of
the constructions, tests disjointness and verifies the opposing
exclusions. The [recorded consistency contexts](../../content/consistency.yaml)
give both sides of CH. CH rules out the first open interval and
[a sufficiently large continuum](../../content/axioms/continuum-at-least-aleph-omega.md)
supplies both cases there. GCH rules out the second interval. For both
positive cases in it, use the
[joint hypothesis](../../content/theorems/toronto-artinian-chain-power-interval-models.md)
of CH and $\aleph_\omega\le P$. This is one sufficient context for
these constructions. The table gives the exact conditions.

For the first line the negative context is
[absence of measurable cardinals](../../content/axioms/no-measurable-cardinals.md).
Thus the status in the [row terminology](../../docs/rows-query-engine.md)
is `cond_refuted_only` even though a construction exists assuming a
measurable cardinal. The other survivors have status `zfc_witness`
or `independent`.

## Looking up a profile

[The lookup](classify.py) needs Python 3.10 or later, its standard
library and the two small files `baseline.cnf` and `exclusions.tsv`. With no
arguments it counts all the profiles above. Supply property identifiers
to restrict the count, prefixing a negative sign with `~`. The response
includes an example key for each condition that occurs. For instance
the second query isolates the two exceptional Toronto profiles.

```sh
python3 notes/artinian/classify.py finite '~t0'
python3 notes/artinian/classify.py hereditarily-connected lindelof t0 toronto \
    '~countable' '~cardinality-aleph-one' cardinality-less-than-2-to-c
python3 notes/artinian/classify.py --show --key \
    b7f42a8f0c11de34714cf8326926be283f9000e78ab963f02029f3005321d9c4664dc124ff3e8f
```

For an individual key the lookup gives the exact hypothesis, the
first violated theorem in the [list](exclusions.tsv), or a line of
the [starting formula](baseline.cnf) placing the assignment outside
the search. The theorem identifier is the file name under
[`content/theorems`](../../content/theorems) without `.md`. Each clause
is a disjunction of signed properties. Deleting any one of the 98
theorems from this particular list admits additional assignments.
The [tests](../../tests/test_artinian_profiles.py) exhibit a separating
assignment for every deletion.

Use `--show` for the 312 signs of each example. Add
`--witnesses work/artinian-witnesses.txt` after generating the sorted
export below to retrieve the construction by binary search. The
optional archive combines the lookup with all the constructions.
Run it directly with the same arguments, for example
`python3 work/artinian.pyz finite '~t0'`. The archive stores blocks
of up to 4,096 witnesses indexed by their first key. A single lookup
decompresses just one block.

### A shortest list of distinguishing properties

For a surviving assignment, `--brief` gives **49 signs** which suffice
to recover all 312. Pass these signed identifiers to the lookup as
property arguments to get the unique completion. The signs distinguish
the 3,909,554 survivors across all cardinal hypotheses. To test an
arbitrary proposed assignment for contradictions one must still check
all its signs.

The [first column](coordinates.tsv) lists the 49 properties. Projecting
the surviving assignments onto them gives 3,909,554 distinct patterns.
The tests also impose the formula twice with these coordinates shared.
No remaining coordinate can differ between the two copies.

For the lower bound, the second column gives 45 pairs and two triples
of complete surviving assignments. In each group mark every coordinate
on which its members disagree. These marked sets are pairwise disjoint.
Any distinguishing list must include at least one marked coordinate
per pair and at least two per triple, since a single binary test cannot
distinguish three alternatives. Thus at least $45+2\cdot2=49$ properties
are necessary. One triple varies the comparisons with $2^c$, the
other those with $c$. Some profiles serve in several comparisons.
The 96 entries use 67 distinct profiles, of which 60 are realised
in ZFC.

## Reproduction

From a built checkout run

```sh
mkdir -p work
uv run python notes/artinian/replay.py --proofs --export work/artinian-witnesses.txt \
    --chains work/artinian-chains.jsonl --bundle work/artinian.pyz
```

Each output option can be omitted. The optional argument
`--table PATH` compares every finite word with
the Lean export described below. The option `--t0 PATH` also writes
the T₀ inputs used for the fibre constructions.
The export of witnesses has one line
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
run outside Lean. For the shorter check without constructing any
spaces, `uv run python notes/artinian/decision.py` matches all 98
clauses to their unconditional theorem statements and checks by SAT
that the resulting formula is equivalent to the full current theory
under `artinian`. It compares the counts for every cardinal case with
the [row query engine](../../docs/rows-query-engine.md).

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
The replay also checks the SHA-256 digest of the sorted words packed
as four little-endian bytes each.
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

For finite spaces that are not T₀, the [mask table](masks.tsv) gives
principal ideals of the quotient order, the marked subset, a candidate
partition after deleting a point and, where needed, a permutation.
The [replay](masks.py) packs each list in blocks of $n$ bits for an
order of size $n$. The theorem `Masks.from_bits` checks these data
against nine signs on the quotient and eight on the total space, and
certifies the quotient map, finiteness, size at least four and failure
of T₀. Only those conclusions enter the calculation of the remaining
signs.

The [two-pole calculation](poles.py) uses a finite quotient with
prescribed algebraic properties. The connected templates are
contractible (`unit`, with a choice of pointed contractions),
weakly contractible but noncontractible (`weak`), rationally
acyclic with torsion (`torsion`), aspherical with free fundamental
group of rank $n+1$ (`circles n`), or nonaspherical with free
fundamental group of rank $n$ (`higher n z t`). The last template
uses an [equator with prescribed Euler characteristic and torsion](../../content/theorems/finite-prescribed-euler-and-torsion.md)
to attain Euler characteristic $z$ and torsion-freeness sign $t$.

The labels `connectedWord`, `apartWord` and `omittedWord` specify
the [moving marks](../../content/theorems/moving-marked-indiscrete-fibres.md)
on one or two templates. The labels `singleWord` and `extraWord`
instead use a [distinguished closed point](../../content/theorems/double-distinguished-closed-point.md)
with a doubleton fibre. The replay checks all 602 applications
against the requested word and additional signs in `Output` or
`Distinguished`. It leaves the fixed-point property of the quotient
unspecified. In total, 8,175 of the original 30,857 finite assignments
are excluded and each of the remaining 22,682 has a ZFC witness.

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
quotient and applies the conclusions of the construction. When unit
propagation determines all 312 signs, the construction gives existence
and the forced signs give uniqueness. Otherwise the calculation tests for
a completion and checks that blocking it makes the constraints unsatisfiable.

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

In [`frame(X,w,c,p,K,ABHDSG)`](marked_frames.py) replace the rigid
finite quotient $X$ by one with the designated points in the
[marking theorem](../../content/theorems/rigid-quotient-marked-fibres.md).
The replacement preserves the 32-bit word $w$, the cut point sign
$c$, the pointed contraction sign $p$ and rigidity. The replay checks
that these determine a unique complete finite T₀ profile, and
`--proofs` checks each application of `frameWord` to its original
finite input. The first five bits in the final argument are the
choices of the marking theorem. The last records commutativity.
In the finite case take fibre size two for $G=1$ and three for
$G=0$. In the remaining cases use the cardinal in $K$.

The [moving markings](moving.py) use `canopyWord`, `forkWord`,
`linksWord` or `armsWord` with a rigid finite input, its word, eight bits and a size
cell. The bits give pointed contractions on the input and semiregularity
on the new quotient, then isolated points, closed points, collectionwise
Hausdorffness, the D-space condition, cut points and commutativity
on the final space. As for `frame`, the finite fibre size is two or
three according to the last bit. Infinite fibres require the last bit
to be zero. A [symmetry moving every marked point](../../content/theorems/moving-marked-indiscrete-fibres.md)
lifts to a fixed-point-free homeomorphism. The proof check uses the
specific finite word and all eight bits. In the calculation on the
quotient the commutativity, rigidity and homeomorphism fixed-point
coordinates are left free.

For `stripes(M,Y,c,K)` take the [product](marked_motion.py)
of the actual finite marked model $M$ with a space $Y$ beginning
with a sufficiently long chain. The [motion on the
product](../../content/theorems/product-moving-marked-points.md)
combines the marked action with a chosen symmetry of $Y$. The bit
$c$ requests [one further predecessor](../../content/theorems/product-moving-marked-closed-cuts.md)
at every closed point of a connected product. Use the
[infinite marking theorem](../../content/theorems/infinite-moving-marked-indiscrete-fibres.md)
with ordinary fibre size in $K$. For a rigid $Y$ the chosen symmetry
is the identity. There are infinitely many unmarked points, since an
omission in $M$ gives an entire vertical line.

The [second choice](marked_support.py) uses a symmetry with finitely
many fixed points, or one of infinite order. In `stem(Y,mode)` the
tail has the free exchange of paired intervals or of two copies of a
connected rigid end, written `twins`. For `open` use this tail alone,
for `top` add a last point, and for `split` add a separate point.
In the split case first give twins a common predecessor, so that
the infinite connected part cannot be exchanged with the point.
Prepend a finite chain in all three cases. Only the added points are
fixed by the chosen exchange. The infinite-order alternative uses
[rotations](../../content/theorems/artinian-rotating-levels.md)
on the countable levels of an end. For doubletons also check the
[endpoint condition](../../content/theorems/product-unmarked-endpoints.md).

The [extensions of the marking](marked_branches.py) require a marked
closed point in the finite factor and no closed point in the infinite
factor. In `sprout(M,Y,p,K)` attach
[unbounded branches](../../content/theorems/product-moving-unbounded-branches.md)
with pseudonormality prescribed by $p$. In `tips(M,Y,h,m,K)` use
[finite arms](../../content/theorems/product-moving-terminal-arms.md)
with collectionwise Hausdorffness prescribed by $h$ and a cut for
$m=0$. Give every unmarked point a fibre of size $K$.

For an infinite space with finite quotient we also use
[three fibre sizes](../../content/theorems/indiscrete-fibres-three-sizes.md).
In [`varied`](varied.py) reserve a set of sites for fibres of size
$\kappa$, keep the marked singletons and give the rest doubletons.
Over a [rigid frame](../../content/theorems/rigid-frame-three-sizes.md)
reserve a second isolated point. For the moving examples extend the
order by upper leaves over the nonmaximal points, keeping the old
marks and reserving the new leaves. The original motion extends.
Keep the old cuts or eliminate them by taking a product with a
nontrivial rooted marker. The last eight bits record isolated points,
closed points, collectionwise Hausdorffness, the D-space condition,
cuts, fixed points for homeomorphisms, pseudonormality and local
injective paths. For the last two tests one may enlarge all unmarked
closed or all unmarked isolated fibres respectively. The thresholds
are $\kappa>\aleph_0$ and $\kappa\ge\mathfrak c$.

In [`anchor`](anchor.py) start with a disconnected rigid frame $X$
admitting an H-space structure. Split off a contractible component,
writing $X=S\sqcup P$. In $X\sqcup X$ replace the second $P$ by a
point or by a contractible rooted marker, keeping the homotopy type
and doubling the original Euler characteristic. Its root supplies
[one protected closed fibre](../../content/theorems/protected-closed-fibre.md).
The last six bits encode pointed contractions on the source, the
isolated point test and the four prescribed properties of that
construction, in the order stated there. Two copies admit an
exchange without fixed points.

The [explicit orders](large_masks.tsv) used by [`large_masks`](large_masks.py)
carry two masks, for singleton fibres and for fibres of size $\kappa$.
Other fibres have size two. The checks include a permutation or a
forced fixed point, a disconnection after deleting a marked point
when needed, and separate tests at the two thresholds above.
In a partition topology without isolated points, local injective
paths force all parts to have size at least $\mathfrak c$. At total
size at most $\mathfrak c$ this [forces homogeneity](../../content/theorems/partition-local-injective-paths-homogeneous.md).
Above it `two_parts` uses
[unequal parts](../../content/theorems/partition-two-unequal-large-parts.md).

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

In [`layers(X,K,a,b,d)`](../../content/theorems/infinite-endpoint-indiscrete-fibres.md)
the same code $a$ applies to all non-closed isolated points. The bit $b$
retains all closed points and $d$ marks one further point neither
isolated nor closed. In
[`bounded(X,n,a,b,d)`](../../content/theorems/bounded-marked-indiscrete-fibres.md)
the ordinary fibre size is two or three, with two used over a rigid
quotient. Here $a$ is a bit retaining all non-closed isolated points.
The code $b$ is 0 for no closed points, 1 for one of two closed
points with a common generisation, and 2 for all closed points.
The bit $d$ has the same meaning. For $d=0$ we use only invariant
markings over a quotient admitting a fixed-point-free homeomorphism.
The [periodicity test](../../content/theorems/indiscrete-fibres-periodicity.md)
identifies torsion in the bounded construction with torsion on the quotient.

Both [whole layers](marked_layers.py) and [bounded fibres](marked_bounded.py)
can retain a clopen singleton when retaining all closed points. To
exclude this possibility when the isolated points should disappear,
we check [connectedness](../../content/theorems/connected-no-clopen-singleton.md)
or identify a [nontrivial connected factor](../../content/theorems/product-no-clopen-singleton.md)
in a product. Both the infinite ordinal chains and the spaces
beginning with the long initial chains below qualify.

For an infinite quotient with finite homeomorphism group we can also
use [finitely many exceptional fibres](marked_sparse.py), without
changing the cardinality or the finiteness of the group. In
[`sparse(X,n,a,b,d)`](../../content/theorems/sparse-marked-indiscrete-fibres.md)
the choices of $n,a,b$ are as in `bounded`. For $d=1$ a unique singleton
in one orbit forces a fixed point. For $d=0$ we require $b\ne 1$ and a
fixed-point-free homeomorphism on $X$. Two further orbits ensure
nontrivial point stabilizers. Over a rigid quotient
[`double(X,g,b)`](../../content/theorems/single-doubleton-indiscrete-fibres.md)
doubles just the generic point if $g=1$, the focal point if $b=1$ or
a point neither isolated nor closed if both bits are zero.

In [`commuting(X,a,b)`](marked_commuting.py) the quotient has abelian
homeomorphism group. Use [finitely many doubletons](../../content/theorems/commuting-marked-indiscrete-fibres.md)
with $a,b$ as in `bounded`. The marking forces a common fixed point,
preserving commutativity, finiteness and torsion in both directions.
To omit any isolated or closed points we check the required stabilizer
inclusions. For isolated points use a generic point in
[the quotient](../../content/theorems/commuting-generic-fibre.md)
or in [the second factor](../../content/theorems/commuting-isolated-product.md).
For closed points use a [focal point](../../content/theorems/commuting-focal-fibre.md)
or a collectionwise Hausdorff second factor which is
[ultraconnected](../../content/theorems/commuting-closed-product-ultra.md)
or has a [long enough initial chain](../../content/theorems/commuting-closed-product-initial.md).
Alternatively, [control of the entire space](../../content/theorems/artinian-parallel-chains-control.md)
passes to [products with invariant vertical lines](../../content/theorems/product-vertical-lines-control.md).
It also holds on the terminal arms, unbounded arms and two-stage
attachments described below. When choosing representatives, retain
the information about the construction on which the control proof depends.

In [`vertical(F,R)`](marked_vertical.py) the first factor is finite,
rigid, T₀ and nontrivial. The second has a nonidentity homeomorphism
whose fixed points are fixed by its full group. Take
[singleton fibres](../../content/theorems/product-second-coordinate-marks.md)
where the second coordinate moves and doubletons elsewhere.
An isolated or closed second coordinate is fixed in these models.
For a finite group the set of omissions is finite. In the nonperiodic
case the marking still admits a nonperiodic homeomorphism.

## Products with longer initial chains

The expression `product(X,end(K,G,L,H,T))` in the [calculation](ends.py)
uses a finite T₀ space $X$ and the following space $Y$. Use lower
set topologies throughout, with $x\le y$ when $y\in\overline{\{x\}}$.
Write $+$ for the [ordered sum](../../content/theorems/artinian-ordinal-sum-properties.md)
and $\sqcup$ for the topological sum. Take $\kappa$ in the cardinal
cell $K$. The bits $L,H$ prescribe local countability and coherence.

Start with a countably infinite, locally finite ultraconnected space
$Z$ beginning with a chain of $|X|+2$ points. For `R` take $\omega$.
Otherwise the bits of $G$ prescribe commutativity and torsion in
the [infinite group on successive levels](../../content/theorems/artinian-countable-level-actions.md).
The space $Z$ is coherent by local finiteness and noncompact because
its finite principal lower sets cover it.

* For `local` take $Y=Z$. For `local-point` use another chain of
  length $|X|+2$ followed by $Z\sqcup 1$. Both cases are locally finite.
* Otherwise take $P=Z$ when $L=1$ and $P=Z+\kappa$ when $L=0$
  (only for uncountable $\kappa$). For $H=1$ put $B=P+1$.
  For $H=0$ put $B=P+(2\sqcup 1)$, where $2$ denotes a two-point
  chain. In both cases $B$ is compact. It is coherent exactly
  in the former case, since $P$ is coherent and noncompact and the
  two summands of $2\sqcup 1$ have no common lower bound there.
  For `fork` use $H=0$ and $Y=B$, taking $L=1$ exactly when $\kappa$
  is countable. In the remaining cases put $Y=B+T$ with the
  indicated final summand.

| Code | $T$ |
|---|---|
| `point` | $1$ |
| `omega-point` | $\omega\sqcup 1$ |
| `omega1-point` | $\omega_1\sqcup 1$ |
| `grid-point` | $(\omega\times\omega_1)\sqcup 1$ |
| `omega` | $\omega$ |
| `omega1-omega` | $\omega_1\sqcup\omega$ |
| `omega1` | $\omega_1$ |
| `times-omega` | $\omega_1\cdot\omega$ |
| `grid` | $\omega\times\omega_1$ |

The [ordinal calculations](../../content/theorems/ordinal-lower-topology-sizes-and-covers.md),
the [countable sum](../../content/theorems/ordinal-lower-countable-sum.md)
and the [grid](../../content/theorems/artinian-ordinal-grid.md)
give the covering properties. Each $T$ is coherent and rigid.
For rigidity of a topological sum here use the
[smaller rigid summand](../../content/theorems/sum-smaller-rigid-summand.md).
The same argument identifies the group for $Z\sqcup 1$.
Thus the group of $Y$ is always isomorphic to that of $Z$.

For a split final summand, closed points and nonempty countable
closed sets can be tested in each component separately. Both
components are ultraconnected, giving
[dimension at most one](../../content/theorems/artinian-split-end-dimension.md).
One component is countable, so [pseudonormality fails](../../content/theorems/artinian-split-end-pseudonormal.md).
Only `fork` has two closed points, with a common generisation.
The [single closed point](../../content/theorems/artinian-split-end-collectionwise.md)
and no-closed-point cases are collectionwise Hausdorff. In `fork`
the lower summand $P$ has [no closed point](../../content/theorems/fixed-point-property-implies-has-closed-point.md)
and hence admits a
[fixed-point-free map extending to the sum](../../content/theorems/artinian-split-end-fixed-point.md).
For a single upper component
use the [ordinal tails](../../content/theorems/ordinal-lower-closed-tails.md)
or the grid. For the product we apply the
[homeomorphism group calculation](../../content/theorems/product-initial-chain-actions.md)
and the tests for [collectionwise Hausdorffness](../../content/theorems/product-collectionwise-hausdorff-closed-point-test.md)
and [pseudonormality](../../content/theorems/product-nonpseudonormal-factor.md).
The generic point of $Y$ is fixed. An application contributes only
if propagation determines every sign of the product.

The [attachment calculation](attachments.py) uses the factorisation
even if the same product profile already has another witness.
In `attach(product(X,Y),b)` we apply the
[product extension](../../content/theorems/artinian-product-closed-cut-points.md)
with cut point parameter $b$. When $Y$ has a closed point this requires
$b=1$. Otherwise we can take $b=0$ or $1$, obtaining a cut point
exactly when the product is connected and $b=1$. The calculation
records whether $X$ is discrete and whether $Y$ is ultraconnected,
since the resulting extremal disconnectedness and dimension can
depend on those signs.

For a connected product without closed points we also use
[`branch(product(X,Y),b)`](../../content/theorems/artinian-cut-point-pseudonormal-choice.md).
The new space has a cut point and still no closed point. When
$b=0$ the construction requires failure of countable compactness
and gives failure of pseudonormality. When $b=1$ we require that
all nonempty closed sets of $Y$ be uncountable and obtain
pseudonormality. We keep this information with the chosen $Y$
even when several choices give the same product profile.

Three more uses of the fibre constructions depend on the location of
the cut points. The [first](marked_cuts.py) keeps the product and the
choice of $Y$ in the witness. If $Y$ has a closed point, the connected
attachment has [exactly the closed points as cuts](../../content/theorems/artinian-predecessor-cut-tests.md).
Otherwise every cut is [isolated and nonclosed](../../content/theorems/artinian-terminal-cut-tests.md).
The [second](marked_open_cuts.py) keeps the isolated points over spaces
with [cuts but no closed point](../../content/theorems/cuts-without-closed-points.md).
The [third](marked_caps.py) takes `cap(X)` by
[attaching a finite chain below each closed point](../../content/theorems/artinian-chains-below-all-closed-points.md).
It then retains at least one closed point. This last construction only
needs the implication from closed point to cut point.
In `spur(X)` [put an isolated cut beside each closed point](../../content/theorems/artinian-isolated-cut-beside-closed-point.md)
and retain all nonclosed isolated points. This also gives control
of all closed points for the commuting construction.

In [`twice(X,K,h)`](marked_doubled.py) take a connected quotient
failing collectionwise Hausdorffness. Use a quotient without cuts,
a generic point separating two arms or the preceding `spur`.
[Double every closed point](../../content/theorems/indiscrete-fibres-double-closed-endpoints.md)
and retain every nonclosed isolated point. Give the remaining
fibres size $K$, except for a single additional singleton if $h=1$.
For $h=0$ require a fixed-point-free homeomorphism of $X$.

In [`single-terminal(product(F,R),two,cut)`](marked_single.py) the
rigid product has no closed points. Add
[one terminal](../../content/theorems/artinian-rigid-single-terminal.md)
or [two terminals](../../content/theorems/artinian-rigid-single-fork.md)
according to the first bit. Take $m=0$ for a cut and $m=1$ otherwise.
[Double one closed point](../../content/theorems/artinian-double-closed-point.md).
Only the exchange within that pair remains as a nonidentity symmetry.

The [other single-pair constructions](marked_distinguished.py)
use a closed point belonging to every pair of distinct closed
points with a common generisation. For `pole-product` extract it
from the [finite quotient](../../content/theorems/artinian-distinguished-quotient.md)
of a `singleWord` or `extraWord` example. Multiply by a rigid end
with a [unique closed point](../../content/theorems/artinian-generic-unique-closed.md)
and optionally [insert predecessors](../../content/theorems/product-distinguished-closed-cuts.md)
to make all closed points cuts. For `double-generic-pair` use the
[dimension bound](../../content/theorems/artinian-distinguished-generic.md).
In `one-closed-sum` take a rigid connected summand with a unique
closed point and a rigid summand without one. The summands are
[invariant](../../content/theorems/sum-invariant-connected-closed.md),
so doubling the unique closed point again gives a trivial stabilizer.
Over a normal `cap` we may also double a point neither isolated nor
closed, retaining all the closed cuts.

## Paired intervals

The [paired interval products](paired.py) have the form
`product(X,pair(K,a,mode))`. Choose $\kappa$ in $K$. The code $a$ is
an ordinal $\alpha$ given by $\omega$, $\omega_1$, $\kappa+\omega$,
$\kappa\cdot\omega$ or $\kappa+\omega_1$ respectively for `omega`,
`omega1`, `plus-omega`, `times-omega` and `plus-omega1`.
Use the lower set topology on ordinals and the
[paired intervals](../../content/theorems/artinian-paired-intervals.md) $I(\alpha)$.

* For `intervals` start with $I(\alpha)$.
* For `second` start with $I(\omega)\times\alpha$, where
  $\alpha>\omega$. Only the first factor is locally finite.
* For `first` start with $I(\alpha)\times\omega$, where
  $\alpha$ has uncountable cofinality. Only the first factor is
  countably compact.

In the last two cases the action is unchanged by the
[retraction obstruction](../../content/theorems/product-action-chain-retraction.md).
The product is coherent exactly when both factors are, and has a
[nonempty countable closed set](../../content/theorems/product-countable-closed-subsets.md)
exactly when both do. The countable factor gives Lindelöfness whenever
the other is Lindelöf, and the projection to a factor failing countable
compactness rules out countable compactness of the product.

Finally [extend both minima](../../content/theorems/artinian-minimal-chains.md)
to chains of length $|X|+2$, with $X$ finite and T₀. The second
factor in the outer product still has just one nonidentity
homeomorphism, a free involution. Use the
[action on vertical lines](../../content/theorems/product-parallel-chain-actions.md)
and, for disconnected $X$, the
[clopen construction](../../content/theorems/product-disconnected-stabilizers.md)
for stabilizers.

In `levels(pair(K,a,mode),b,t)` replace $I(\omega)$ by
[locally finite levels](../../content/theorems/artinian-rotating-level-actions.md)
and $I(\alpha)$ for $\alpha>\omega$ by
[levels followed by paired intervals](../../content/theorems/artinian-rotating-levels-paired-intervals.md).
The infinite group is abelian exactly for $b=1$ and torsion exactly
for $t=1$. All stabilizers are nontrivial. For a product with an
ordinal, make this replacement before the final lengthening of
the initial chains. The retraction obstruction still applies.

Use `terminal(W,c)` and `unbounded(W,p)` for the
[terminal](../../content/theorems/artinian-terminal-arms-several-minima.md)
and [unbounded](../../content/theorems/artinian-unbounded-arms-several-minima.md)
attachments on these products, with $c$ choosing cuts in a connected
space and $p$ choosing pseudonormality. For a connected product with
an ultraconnected second factor without closed points, `forkarms(W,m)`
uses [two stages](../../content/theorems/artinian-product-two-stage-chains.md)
to make a pair of closed points with a common generalisation. This
works for a single initial chain as well as several. There is a cut
point exactly when $m=0$.

For a [disconnected product](../../content/theorems/artinian-disconnected-two-stage-chains.md)
there are no cuts in either case. A generic second factor with no closed
point also works here. When it fails ultraconnectedness the extension
has dimension greater than one.

The [other changes to initial chains](normal.py) are `prefix(F,Y)`,
placing a [finite order below an infinite well-order](../../content/theorems/artinian-infinite-chain-above-finite-space.md),
and `suppress(W)`, adding one predecessor at each minimum of a
connected space with no closed point to
[remove isolated cuts](../../content/theorems/artinian-removing-isolated-cuts.md).
For `cap(W)` the [closed-point construction](../../content/theorems/artinian-chains-below-all-closed-points.md)
also preserves complete normality.

## Compact incoherent factors and generic points

In [`crown(K,mode)`](crowns.py) use the
[paired extension](../../content/theorems/artinian-paired-endpoints.md)
with two isolated points, then lengthen the initial chains to
$|F|+2$ for the finite first factor $F$. For `free` use
[paired intervals](../../content/theorems/artinian-paired-endpoints-intervals.md)
on a limit ordinal of size $K$. For the other choices use
[a finite prefix](../../content/theorems/artinian-paired-endpoints-finite-prefix.md).
For `unequal` and `equal` put two disjoint chains below the ordinal
itself, of lengths one and two or both of length one respectively.
For `pair,f` put two incomparable points below the paired intervals.
For `levels,a,t,f` replace the interval model by the rotating variant
with the indicated commutativity and torsion signs. In the last two
cases insert a singleton between the prefix and the model if $f=1$.
This supplies a fixed point without altering the group.

In [`thicken(kind,r,crown(K,mode),cut)`](crowns.py) choose an
[equator](../../content/theorems/finite-two-pole-equators.md) $F$.
Its two-pole extension is contractible for `unit`, acyclic but
noncontractible for `weak`, and rationally acyclic with integral
torsion for `torsion`. Choose $F$ rigid if $r=1$ and with nonabelian
group otherwise. Use parameter $|F|+1$ for the paired extension
and [replace each nonclosed point](../../content/theorems/artinian-thickened-pairs.md)
by $F$. The two closed tips remain single points. For `cut` equal
to one [add predecessors](../../content/theorems/artinian-thickened-cuts.md)
at both tips.

The [generic-point construction](generic.py) uses
`arms(product(F,Y),V,c)`. Put $U=F\times Y$ for a nonempty connected
finite T₀ space $F$ without a generic point and an ultraconnected
end $Y$ with a generic point. Require $F$ ultraconnected if $Y$ has
a closed point. The second arm $V$ is rigid with a generic point.
Use a singleton, a finite example failing collectionwise Hausdorffness
with the fixed-point property, or a rigid end. The two arms are
[invariant](../../content/theorems/sum-invariant-generic-point.md).
Place a [finite chain below their sum](../../content/theorems/artinian-generic-arms.md),
of length one for $c=1$ and two otherwise. For compact examples
the fixed-point property follows from
[the arm tests](../../content/theorems/artinian-generic-arms-fixed.md)
when it holds on both arms. It fails when $V$ is the countable
incoherent end with a fixed-point-free map, by
[retraction](../../content/theorems/artinian-generic-arm-retract.md).

## Three closed points and moving branches

The [closed triple construction](triple.py) retains $b,c$ sharing a
generisation and gives a third closed point $d$ a nonsingleton fibre.
This rules out both collectionwise Hausdorffness and the D-space
property, while retaining closed points.

* For `triple(X)` take an infinite compact connected Artinian T₀ space
  with abelian homeomorphism group that is not collectionwise Hausdorff.
  There are already two closed points sharing a generisation. Attach
  [a spur beside each closed point](../../content/theorems/artinian-isolated-cut-beside-closed-point.md)
  to obtain a third one. Insert four predecessors below each isolated
  point, giving five initial points, then take the product with the
  three-point chain. The
  [triple survives](../../content/theorems/closed-triple-product.md).
  Middle points on the vertical lines give
  [control over the action](../../content/theorems/product-rigid-lines-control.md).
  The product has no cut points. Optionally attach the usual cap for
  a closed cut point. We can also use the compact generic models of
  dimension greater than one with abelian group. They
  [have a triple](../../content/theorems/compact-generic-closed-triple.md),
  and any cut point is the generic point.
* In `partial(X,a,n)` enlarge the fibre at $d$ and, if $a=0$, the
  isolated fibres. Enlarge a few more middle fibres so that every
  symmetry preserving these choices fixes the enlarged sites
  individually and fixes some remaining singleton. Use the
  [finite test](../../content/theorems/indiscrete-fibres-finite-closed-triple.md)
  with $n=2$ or $3$. For rigid inputs we also use `omit(X)` to
  [double just the third point](../../content/theorems/indiscrete-fibres-single-closed-triple.md)
  and `part-large(X,k,a,l)` to use [large fibres](../../content/theorems/indiscrete-fibres-large-closed-triple.md).
  Here $a,l$ specify the isolated point and local injective path
  connectedness tests. When a cut is required we retain a cut point
  as a singleton.

The [moving products](marked_motion.py) also use the finite two-pole
models with some closed point marked and others omitted. The ordinary
fixed-point sign of the finite quotient is left unspecified, both in
the input and in the product calculation. The final homeomorphism moves
every point. In [`hidden`](hidden.py) erase the isolated marks while
retaining closed marks. Even for large fibres elsewhere, one may
[use pairs on isolated sites](../../content/theorems/moving-double-isolated-points.md).
In [`branches-at`](branch_sites.py) attach an unbounded well-ordered
branch at every marked closed point. The moving permutation extends
to the branches. The [Sierpiński product](../../content/theorems/product-sierpinski-linear-closures.md)
removes cut points with no change to the group.

In [`exchange(X,T,n,c)`](marked_twins.py) attach two
[interchangeable branches](../../content/theorems/artinian-interchangeable-branches.md)
with rigid tail $T$ at one closed point of a compact space $X$.
Use a finite connected rigid $X$ or its product with a compact
countable end with a sufficiently long initial chain. Combine the
exchange with the identity on a rigid part or a rotation on the
moving levels. Mark the moved points. For $c=0$ apply the construction
[removing cuts](../../content/theorems/artinian-moving-marks-without-cuts.md).
In [`single-motion(X,T,n)`](marked_solo.py) the motion is confined
to [one branch](../../content/theorems/artinian-single-moving-branch.md)
with paired intervals or rotating levels. Give all unmarked points
fibres of the indicated size $n$ in either case.

## Disconnected spaces

The [sum calculation](sums.py) starts from a finite disconnected
rigid T₀ H-space $F$. Write $F=S\sqcup P$ by
[splitting off a contractible component](../../content/theorems/finite-rigid-split-unit.md).
The label `complement(F)` denotes $S$. Deduce nonnormality and
failure of extremal disconnectedness of $S$ from the sum laws
whenever possible, using only the conclusions of the splitting
theorem. A dimension bound of one passes to $S$. To force larger
dimension, `raise(S,M)` uses a
[contractible factor](../../content/theorems/finite-rigid-high-factor.md)
constructed from $M$. Write $S'$ for the resulting finite rigid space.

Take $W=S'\times Y$, where $Y$ is an ultraconnected end with every
nonempty closed set uncountable, beginning with a chain of length
$|S'|+2$. Thus $W$ is pseudonormal and has no closed point.
For `sum(W,B)` take a finite contractible normal T₀ space $B$.
The [replacement theorem](../../content/theorems/artinian-replace-component.md)
retains the algebraic invariants of $F$, since all the extra factors
are contractible. In particular the Euler characteristic comparison
uses the whole original sum. For two contractible pieces one can
instead begin directly with a finite contractible nonnormal $S'$.

The summands are [invariant](../../content/theorems/sum-invariant-closed-point.md)
because $B$ is a D-space. Compute the [action on their
sum](../../content/theorems/sum-invariant-action-tests.md). Finally
`copies(V)` takes the sum of two copies of the result, using the
[exchange](../../content/theorems/sum-double-action-tests.md)
to remove the homeomorphism fixed-point property.
For a [connected input](../../content/theorems/sum-connected-double-action-tests.md)
the same exchange works. The stabilizers in the double are then
nontrivial exactly when the input is nonrigid.

For [mixed doubles](mixed.py) put $V(Y)=(S'\times Y)\sqcup 1$ using
the same $S'$ in both copies. In `mixed(S',Y,Z)` take $V(Y)\sqcup V(Z)$
with $Y$ a paired interval model and $Z$ its version with rotating levels
and infinite abelian group. Use only models with all nonempty closed
sets uncountable. Both are contractible, so
[vanishing of the Euler characteristic](../../content/theorems/sum-euler-replacing-contractible-factor.md)
agrees with $V(Y)$. To compute the action, group the two closed points
together. Their exchange has no fixed point on this pair. In the other
summand, $S'\times Y$ has finite group and the connected vertical lines
in $S'\times Z$ have infinite group. Thus the products
[cannot mix](../../content/theorems/sum-invariant-connected-lines.md).
Both admit a fixed-point-free homeomorphism, and the group of the
whole space is abelian, infinite and torsion exactly when that of $Z$ is torsion.

In the opposite direction, an infinite abelian homeomorphism group of an
Artinian space has an [invariant component](../../content/theorems/artinian-abelian-invariant-component.md).
In the T₀ case this yields fixed points for homeomorphisms under
[extremal disconnectedness](../../content/theorems/artinian-abelian-extremally-disconnected-fixed.md)
or under [countable compactness and coherence with asphericity and finite fundamental groups](../../content/theorems/artinian-abelian-aspherical-invariant-fixed.md).

The [finite summand search](marked_sums.py) also uses spaces with
indistinguishable points. Take an infinite Artinian $X$ and a nonempty
finite $Y$. Require either connectedness of $X$, or absence of closed
points in $X$ and the D-space property in $Y$. This
[distinguishes the summands](../../content/theorems/sum-distinguished-summands.md).
For each ordinary coordinate the script checks a Boolean sum law by SAT.
The group coordinates use the invariant summand calculation. If at least
one Euler characteristic vanishes, the other summand decides vanishing
on the sum. If neither vanishes and the remaining signs do not already
rule out cancellation, `once-or-twice(X,Y)` uses
[one or two copies](../../content/theorems/sum-avoid-euler-cancellation.md)
of $Y$ to avoid it. We use this choice only after checking that both
sums have the same other signs, including the group action.

Two extensions allow $Y$ to be infinite. First take $X$ connected
and uncountable with $Y$ countably infinite. Second, allow $Y$ to
have any infinite size but only finitely many open sets when $X$
is connected and has infinitely many open sets. Apply the
[quotient test](../../content/theorems/sum-invariant-infinite-quotient-lines.md)
in the second case. Here one may again use absence of closed points
in $X$ and the D-space property of $Y$ instead of connectedness.
Compute the cardinal signs by the sum laws on each compatible pair
of input sizes, retaining both hypotheses.

Before choosing fibres we also form T₀ sums of two infinite
spaces with the same cardinal comparison signs and abelian groups,
each admitting a fixed-point-free homeomorphism. One summand is
connected with infinite group, the other has finite group. Use
[the connected line argument](../../content/theorems/sum-invariant-connected-lines.md)
with the connected summand as a single line. In particular each
summand is invariant. We only take a sum when the two Euler
characteristic tests or the other signs determine vanishing.

In [`substitute(F,R,M,B)`](marked_replace.py) take $F=S'$ as in the
replacement construction above. Let $R$ be a collectionwise Hausdorff
end with a generic point and an initial chain of length $|F|+2$.
Use $W=F\times R$ if $M$ is `id`. Otherwise apply the indicated
fibre construction $M$ to this product to obtain $W$. Take $B$
contractible with only finitely many open sets. The
[quotient of the sum](../../content/theorems/sum-kolmogorov-quotients.md)
$W\sqcup B$ is $(F\times R)\sqcup QB$, where $Q$ denotes the
Kolmogorov quotient. Thus the replacement theorem still supplies
the algebraic signs of the original sum, including the Euler test.
The infinite connected copies of $R$ distinguish the summands.

In [`replace-vertical(R,B,F)`](marked_mixed.py) replace $W$ by
`vertical(F,R)` and use a finite contractible $B$ with abelian group
admitting a fixed-point-free homeomorphism. Infinite torsion groups
are allowed on $R$ by the
[finite-group test](../../content/theorems/kolmogorov-quotient-artinian-finite-group.md).
In `vertical-pair(R,P,F)` take
$(W\sqcup(F\times P))\sqcup D_2$ with $D_2$ discrete on two points.
Here $P$ is a paired interval model, possibly with rotating levels.
The products are distinguished by
[isolated generisations](../../content/theorems/sum-invariant-isolated-generisations.md)
and their union has no closed point. Regroup the quotient as
$((F\times R)\sqcup 1)\sqcup((F\times P)\sqcup 1)$ to apply the
replacement theorem twice.

In [`paired-layers(R1,R2,K,one,F)`](marked_lift.py) use the same
two-product calculation with rigid ends. Over $F\times R_2$
use `layers` retaining no closed points. Over $F\times R_1$,
where $R_1$ is compact, countable and coherent, retain all closed
points if `one` is zero and just one via `middle` otherwise. In
the latter case require $R_2$ to have no closed point and use
[invariance on the quotient](../../content/theorems/sum-invariant-quotient.md).
The thickened products have no isolated points, distinguishing their sum
from $D_2$.

[Sums with matching cardinal signs](marked_balanced.py) use two
infinite quotients and a common cardinal hypothesis. In `non-t0-sum`
one summand is T₀ and the other is connected and
[fails T₀](../../content/theorems/sum-invariant-non-t0.md).
In `lipc-sum` both are locally injectively path connected. We check
the action signs by the unconditional clauses. If both summands admit
a fixed-point-free homeomorphism so does the sum. To retain the
homeomorphism fixed-point property use a connected summand with that
property. Distinguish it by a closed point absent on the other side
or by absence of closed points opposite a D-space.

## Completely normal components

In an extremally disconnected, completely normal Artinian T₀
space, the [components are lower ordinals](../../content/theorems/artinian-forest-components-ordinals.md).
In the absence of closed points, local finiteness forces the order
type of each to be $\omega$. Local countability together with
countable compactness forces $\omega_1$. This explains why some
requested actions are impossible. For example, a disconnected
sum of [homeomorphic components](../../content/theorems/equal-components-homeomorphism-fixed.md)
admits a homeomorphism without fixed points.

The [component constructions](forest.py) start with a lower ordinal
$Y$ without a greatest element. Where locality permits, use the
[ordinal sum](../../content/theorems/ordinal-lower-repeated-component.md)
`repeat-order(Y)` of two copies of $Y$ and repeat this operation
once more to get three different rigid connected spaces. A second
choice is to [prepend a finite order](../../content/theorems/artinian-infinite-chain-above-finite-space.md)
without a generic point to $Y$. This destroys extremal disconnectedness
and makes the new component distinguishable from $Y$. Choose a
completely normal prefix, rigid or nonrigid with abelian group.
In either case all homeomorphisms fix the chain above it pointwise.

In the [disjoint sum](../../content/theorems/sum-invariant-disjoint-components.md)
homeomorphisms can permute copies of the same component arbitrarily.
For example, take two copies of each of two distinct rigid types.
Their two exchanges commute, every point has a nonidentity stabiliser
and exchanging both pairs leaves no fixed point. A further single
component of a third rigid type restores the fixed-point property
for homeomorphisms. For uncountable $Y$ the pairs can instead have
types $\omega$ and $\omega+\omega$, with $Y$ the single component.
This last sum fails countable compactness.

## Additional choices of singleton fibres

For an infinite connected Artinian T₀ quotient there are two useful
ways to force a fixed point while varying the isolated fibres.

* With a closed point and either a generic or a focal point,
  [keep one closed point](generic_marks.py)
  as a singleton fibre and no other closed point. The unique closed
  point upstairs must be fixed. It gives a closed discrete kernel for
  every neighbourhood assignment precisely in the focal case.
  `keep-closed` and `focal` use the
  [endpoint tests](../../content/theorems/indiscrete-fibres-retain-one-closed-point.md).
  Alternatively `double-unique-closed` doubles just the
  [sole closed point](../../content/theorems/artinian-generic-unique-closed.md)
  of a rigid collectionwise Hausdorff quotient with a generic point.
* [Keep a single nonisolated point](middle_marks.py) that is not
  closed, retaining either all isolated points or none. This
  [distinguished point](../../content/theorems/indiscrete-fibres-retain-middle.md)
  is fixed and no closed singleton remains. For `unbounded-middle`
  use finite fibres attaining every size from two onwards. This
  preserves local finiteness while permitting a permutation of
  infinite order. For `keep-middle` use an infinite cardinal bound
  attained by a fibre.

For the opposite fixed-point sign, [`equator`](marked_equators.py)
uses 18 checked choices of finite rigid equator. Replace the poles
of the suspension by [two copies of an end](../../content/theorems/artinian-moving-equators.md)
with every nonempty closed set uncountable. Exchanging the ends
moves all marked points and fixes every omitted point. There are
only finitely many omissions. The three choices of isolated and cut
marks allow neither, both, or isolated marks alone.

[`erase`](marked_erase.py) starts with moving marks in a product.
Remove all closed marks, optionally after
[attaching spurs](../../content/theorems/moving-omit-closed-spurs.md)
to keep an isolated cut. With no spur, isolated marks can also be
removed. In the compact case, uncountable fibres at all unmarked
points force pseudonormality since every point
[specialises to an omitted point](../../content/theorems/moving-compact-unmarked-endpoints.md).
The variant `double-closed` instead gives closed points doubletons
when two such points have a common generisation. Their fibres
witness failure of pseudonormality. The same fibre choices apply
to [interchangeable branches](../../content/theorems/moving-twin-omissions.md)
over a finite rigid space, with cuts either kept or suppressed.

## Extending selected closed points

[`upper-tails(F,T,b)`](marked_tails.py) uses disconnected finite
quotients with a motion interchanging the marked poles. The chain
$T$ is an uncountable initial ordinal or ends in $\omega_1$, so
every nonempty [closed tail](../../content/theorems/ordinal-lower-closed-tails.md)
is uncountable. Extend [all closed points](../../content/theorems/artinian-moving-all-closed.md)
for `apartWord` with $b=0$, or
[leave two marked closed points](../../content/theorems/artinian-moving-some-closed.md)
with a common generisation when $b=1$. The
[upper chains](../../content/theorems/artinian-moving-upper-tails.md)
preserve the algebraic and dimension tests. Double the unmarked
points. Only finitely many points are doubled and the group is
finite abelian with a fixed-point-free element.

A third version, `retainedWord`, leaves an entire rigid
noncontractible second component unmarked and extends the poles of
the first. A pair of closed points of the second component have a
common generisation. Doubling unmarked points removes every closed
singleton while retaining this obstruction to pseudonormality.

In [`cancel-two`](marked_cancel.py) choose suspensions of Euler
characteristics $-3$ and $1$ and extend every closed point. The
homotopy equivalences through the extensions and the indiscrete
fibres preserve the sum $-2$. A discrete pair then gives Euler
characteristic zero. The seven finite inputs use `negativeTwoWord`
and the cancellation uses `Poles.cancelTwo`. Absence of closed points
in one summand and the D-space property in the other ensure
[invariance](../../content/theorems/sum-invariant-closed-point.md).

Finally [`sum-partner`](marked_partner.py) adds a connected finite
non-T₀ summand to an infinite T₀ space. Both have abelian group
and a fixed-point-free homeomorphism. The summands are
[invariant](../../content/theorems/sum-invariant-non-t0.md) and
the action in either one fixes the other pointwise. Here the
replay uses only sums whose Euler sign is determined.

## Moving points in ordered sums

In [the lower-summand construction](marked_lower.py) put two
incomparable points below an infinite chain and exchange the pair.
Alternatively put two copies of the chain
[below a single point](../../content/theorems/artinian-single-point-above.md)
and exchange the copies. Both constructions are completely normal.
The first exchange fixes the infinite chain and the second fixes
just the top point.

To prevent complete normality one can take two successive discrete
pairs beneath an ultraconnected space. Move both pairs and, for a nonrigid upper space,
[rotate the moving levels](../../content/theorems/artinian-rotating-levels.md). Another
choice is a singleton or a discrete pair below an ultraconnected
space with a symmetry having a finite nonempty fixed set. Such an
upper space cannot be hereditarily connected, since then it would
be rigid. The [ordered sum test](../../content/theorems/artinian-finite-lower-part.md)
therefore excludes complete normality.

Use these motions with every fixed point fixed by the entire group
and all closed points fixed. [Mark the points moved](../../content/theorems/artinian-moving-lower-marks.md),
optionally [removing the isolated marks](../../content/theorems/moving-unmark-isolated-points.md)
when the other fibres have size at least three. This leaves no marked closed
point or cut. Apply the [moving mark construction](../../content/theorems/infinite-moving-marked-indiscrete-fibres.md).

For the [two-arm construction](marked_root.py) put a single generic
point [below two disjoint arms](../../content/theorems/artinian-generic-arms.md).
One option exchanges two copies of a connected rigid space with no
nonempty countable closed set. For an arm that is not ultraconnected,
[pseudonormality and hyperconnectedness](../../content/theorems/hyperconnected-pseudonormal-closed-sets.md)
ensure this last condition. A second option uses an infinite connected
arm with finite homeomorphism group and a motion fixing finitely many
points. The other arm is a singleton. Their cardinalities distinguish
the two connected components above the generic point. This can be
repeated to make the larger arm fail ultraconnectedness. Both options
give quotients with finite groups and finitely many unmarked points,
so finite fibres give finite groups upstairs. A third option uses
[nonsingleton fibres everywhere](../../content/theorems/indiscrete-fibres-generic-closed-point.md)
with a doubleton over a closed point to prevent pseudonormality.

In [`moving-growth`](isolated_growth.py) exchange the two points
of a discrete pair below $\omega$. Take equal fibres of size one
or two on the pair. On the chain use one fibre of each size $n+2$
for $n<\omega$. Local finiteness survives, and cycles on the
successive fibres give a homeomorphism of infinite order. Moving
both points of the pair and cycling every upper fibre gives a
[fixed-point-free homeomorphism](../../content/theorems/indiscrete-fibres-moving-growth.md)
for either choice of isolated points.

## Moving closed points without isolated points

The [finite fans](../../content/theorems/moving-finite-generic-arms.md)
have two marked closed points with a common generisation. A two-point
chain at the bottom provides a generic point and prevents cut points.
Above it put a discrete pair, two copies of the disjoint sum of a
two-point chain and a singleton exchanged as blocks, or a two-point
chain and two singleton summands. These choices control dimension
and whether every closed point is marked.

[`cone`](cone_marks.py) takes a product of such a fan with an
infinite end having a closed point. A pair of marked closed points
with a common generisation persists in the product. In the compact
case, retaining all closed points gives the D-space property, and
omitting a closed point prevents it. In the noncompact case we
always omit a closed point. All three choices fail pseudonormality.
The isolated fibres can be doubled even
[when every closed point is retained](../../content/theorems/moving-keep-closed-points.md).
The construction also uses finite spaces without a generic point
in place of the fan. In that case use a compact end and optionally
make the closed points into cuts before removing isolated marks.

For a collectionwise Hausdorff example use
[`hidden`](hidden.py) with terminal arms. Here the obstruction to
pseudonormality uses two disjoint closures with a common generisation,
one countable and entirely marked. Start without cuts and with a
marked closed point. The variant `add-tip` puts an isolated predecessor
at each closed point, then removes all isolated marks. Precisely the
[closed points are now cuts](../../content/theorems/moving-closed-cuts-no-isolated.md)
in the quotient. Thus the marked closed point supplies a cut upstairs
while the obstruction to pseudonormality survives.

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
Finally, the Rust SAT projector enumerates the 312-bit assignments
directly in 64 disjoint batches. Each key must occur exactly once and
have a construction. Equality of the totals then excludes extra keys.

An assignment excluded in some axiom context alone has no such
classification. The intersection of all sets of candidates surviving
individual contexts is a separate count. In particular it does not
assume all the hypotheses simultaneously.

---

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
