# Constructing full cubes from small ones

A set of properties is **full** if every assignment on it has a ZFC witness.
There are [twenty choices of 34 coordinates](growth.md#the-h-space-extension-to-34).
Each gives **17,179,869,184** distinct assignments. The
[marked sums split by the H-space property](growth.md#counting-separately-by-the-h-space-property)
give **268,678,153,720** profiles on a fixed set of 102 properties and
at least **372,665,012,104** when different branches may use different
subsets. The global maximum over the 312 properties lies
between **34 and 42**. Dimension 34 is optimal for the indexed constructions.
These counts include properties [since dropped from the bounds](frontier.md).

The [34-cube](orbit-h34.json) adds the H-space property. The
[33-cube with asphericity](aspherical-h33.json) extends the
[32-cube](aspherical32.json) by varying the H-space property as well.
Its [twenty variants](growth.md#varying-asphericity-and-the-h-space-property-together)
each realise all 8,589,934,592 assignments.
The [dyadic 30-cube](dyadic30.json) and [dyadic 28-cube](dyadic28.json)
vary asphericity, the H-space property, finite generation and torsion
freeness of the fundamental group, and the same two homology properties.
The latter also varies pseudoradiality and semilocal contractibility.
A separate
[28-cube](labelled28.json) varies asphericity and torsion-freeness of
the fundamental group together.

Across the twenty 34-cubes, adjoining asphericity to each choice
of four coordinates gives [83,700 distinct five-property faces](growth.md#all-five-property-faces-for-asphericity).
Every assignment on each of these faces has a witness.
At size six, [two obstructions](growth.md#two-obstructions-at-size-six)
exclude asphericity from all twenty extensions. In fact
[no recorded property can be added](maximality.md) to any of them, so these cubes
are maximal. A larger cube would need a different set of properties.
The [frontier note](frontier.md) says where the search stopped and what a cube of size 35 still lacks.
The [finite Euler correction](growth.md#a-five-point-euler-correction)
accounts for 21 of the latest completed triples.

The [33-cube](orbit-euler33.json) extends the [finite-orbit construction](orbit-euler32.json)
by adding finite generation of homology. The
[dyadic chain of suspended circles](../../content/spaces/dyadic-circle-chain/index.md)
supplies the missing sign after adjoining private leaves and multiplying
by an indiscrete pair. Both generation properties, both local homotopy
conditions and the orbit property now vary independently.

Deleting pseudocompactness from the [32-cube](wings32.json) gives
the coordinates of the [31-cube](ray31.json) with both weak
Lindelöfness and meta-Lindelöfness.

The [window cone](../../content/spaces/aronszajn-window-cone/index.md)
gave the [first full 30-cube](window30.json).
The [two cones on a disk of approach directions](../../content/spaces/twin-cones/index.md)
give a [30-cube with countable tightness](twin30.json), keeping
compact generation, pseudoradiality and semilocal contractibility.
Adding countable dimension to this list gives a 31-coordinate
projection with **2,013,265,920** assignments covered, or **15/16**.
The [interval construction](intervals30.json) varies semiregularity,
radiality and compact generation together. Adding the upper bound
$|X|\le 2^{\mathfrak c}$ gives another projection on 31 coordinates
with **2,034,499,584** assignments covered.

The [dyadic telescope](../../content/spaces/dyadic-telescope/index.md)
gives three full 29-cubes, each with **536,870,912** assignments.
The [first](euler29.json) includes pseudoradiality and $\alpha_3$,
the [second](euler-forest29.json) includes pseudoradiality and containing
a copy of $\beta\mathbb N$, and the [third](euler-grown29.json) includes
$\alpha_3$ and containing that copy. All retain semilocal contractibility.
A [fourth](extent29.json) keeps countable extent true, and a
[fifth](star29.json) varies it independently. On the combined 31 coordinates
of the last two together with containing a copy of $\beta\mathbb N$,
the [joint count](growth.md#counting-on-31-coordinates) gives
**1,501,560,832** distinct assignments.
This earlier union is contained in the one obtained using the new cone.

The earlier cubes use different coordinates.
The [27-cube](cube27.json) extends the [26-cube](cube26.json) by the
compact-open group property. [A 28-cube](cube28.json) extends it again
by semilocal contractibility and gives **268,435,456** distinct profiles.
[A second 28-cube](radial28.json) includes both semilocal contractibility
and pseudoradiality by giving up the coordinate for containing
$\beta\mathbb N$. The [tagged ordinal forest](../../content/spaces/tagged-ordinal-forest/index.md)
lets us keep both of these signs when $\alpha_3$ fails. We cover
**469,762,048 of 536,870,912** assignments to the combined 29 coordinates.
See the [bottom-up search](growth.md) for the construction and global bounds.

Keeping the original 26 coordinates and adding only homeomorphism group
properties gives **at most 30** dimensions. This is a mathematical
obstruction independent of the constructions. The exact maximum for the
current SAT constraints through the same 26 coordinates is **35** if
other properties are allowed. Realising 31 this way remains undecided.

Lean proves the inputs and the general theorems turning them into full
cubes. Following the [verification scheme](../../docs/verification.md),
the particular lists of witnesses and the derived signs are checked
externally. There is no generated Lean statement enumerating the rows.
The [SAT experiments](../cube-shattering/README.md) concern the weaker
requirement that every assignment be compatible with the recorded clauses.

See [Bottom-up growth](growth.md) for the search through constructed faces,
the two projections using radial layers, and the scope of the optimality checks.
For a different use of the [21-coordinate construction](../deferred-proofs/core-cube.md),
see [local generic points](local-attachments.md). The note gives the
homeomorphism group of the two-site construction under a sharp recognition
condition and bounds how many profiles arbitrary attachments can add.
The [finite sum calculation](generic-sums.md) allows arbitrary mixtures
of these grids and $T_0$ spaces with generic points, using all 273
properties on each sum.

## Reproduce the certificates

After `uv sync`, run from the repository root

```sh
for name in cube26 cube27 cube28 radial28; do
    uv run python tools/full_cubes.py --replay notes/full-cubes/$name.json \
        --frontier --pairs --samples 256 --exact-bound
done
uv run python tools/full_cubes.py --replay notes/full-cubes/radial28.json \
    --cover 'open-extension(stone-cech-extension-cylinder)' 'open-extension(tagged-ordinal-forest)'
axes() {
    uv run python -c 'import json, sys; print(*json.load(open(sys.argv[1]))["changes"])' "$1"
}
uv run python tools/full_cubes.py --expanded --marked --require $(axes notes/full-cubes/cube27.json) \
    --repeat 'product(discrete-naturals,real-line)' --frontier
```

The first commands verify every obligation in each certificate, then
compute the SAT bound. Omit the frontier options for replay alone.
The cover command counts the union on 29 axes. The last command looks
for additional sum coordinates with the 27 fixed. Substitute `cube28.json`
or `radial28.json` for `cube27.json` there to check the two larger bases.
The helper lists the sum coordinates. The separate `--marked` flag asks
for the homeomorphism fixed point property (HFPP).

### Earlier search at `3dc0c955d`

Both 24-cubes below still replay. The historical search counts and the
union calculation at the end of this note use the earlier catalogue.

```sh
uv run python tools/full_cubes.py --expanded --marked --nodes 2000 --frontier --save work/found.json
uv run python tools/full_cubes.py --replay notes/full-cubes/cube24.json --frontier --samples 512 --pairs
uv run python tools/full_cubes.py --replay notes/full-cubes/ray24.json --frontier --samples 512 --pairs
```

The first command reached dimension 24 on 10,103 distinct eligible input
rows and 224 sum coordinates. It exhausted its node budget. Different
choices of coordinates can tie. For a specific starting cube, the following
commands reproduce the extension search and the second certificate.

```sh
uv run python tools/full_cubes.py --expanded --marked --require $(axes notes/full-cubes/cube24.json) --frontier
uv run python tools/full_cubes.py --expanded --marked --require $(axes notes/full-cubes/ray24.json) \
    --preserve finitely-generated-fundamental-group --save work/ray.json
uv run python tools/full_cubes.py --expanded --marked --require $(axes notes/full-cubes/local23.json) \
    --preserve contains-beta-nat weakly-locally-simply-connected finitely-generated-fundamental-group
```

### What certifies all the faces

For a property that takes conjunction under nonempty finite sums, call true
neutral. For disjunction, call false neutral. Record the set of coordinates
that differ from neutral. A sum takes unions. A full cube from a pool of
nonempty summands therefore needs just the following witnesses.

* Some input is neutral throughout.
* For each coordinate, some input changes exactly that coordinate.

Indeed, any sum realising a singleton must get the change from one of
its summands and every summand must be neutral elsewhere. The empty set
also needs a summand. Conversely, sum a neutral witness and one supplier
for each requested change. Unknown entries in the pool never certify a
sign. This criterion is exact for the finite-sum calculation on the given
partial inputs.

In [cube24.json](cube24.json) and [ray24.json](ray24.json) the two
disjunctive properties are containing a copy of $\beta\mathbb N$ and
having an isolated point. Each certificate has 23 changes. To vary the
homeomorphism fixed point property (HFPP) as well, use the closed infinite
broom as the neutral witness. It is connected, nontrivial and has HFPP.
Each supplier avoids clopen copies of the broom for one of three reasons.

* It is connected and has a different value of an invariant property.
* It is totally disconnected.
* A connected factor in a product has a fixed-point-free homeomorphism.
  Every clopen subset contains whole fibres of this factor and thus
  inherits a fixed-point-free homeomorphism.

The distinguished broom must then be preserved by every homeomorphism
of the sum. For the opposite HFPP sign take two copies and interchange
them. See [FiniteSumMarker](../../lean/TopologyByExample/Theorems/FiniteSumMarker.lean).
Requiring one common neutral marker is sufficient. Other constructions
might use a different marker for each assignment.

The [search](../../src/topology_by_example/full_cubes.py) keeps a bit set of
all possible suppliers for each obligation. Adding a property intersects
the old bit sets with its neutral set and creates a new singleton requirement.
Every successful extension certifies all its immediate subcubes by restriction.
This avoids traversing all $2^k$ subsets. Greedy restarts and replacements
give an incumbent. Branch and bound drops a branch with $k$ selected and
$t$ remaining candidates when $k+t$ cannot improve it. Exhaustion applies
only to the supplied pool, required coordinates and marker convention.
The [replay](../../src/topology_by_example/cube_recipes.py) checks the
named recipes, nonemptiness, invariance, marker evidence, sum laws and
every required sign using exact SAT consequences.

### Screening the earlier cubes

The frontier tests each missing sum obligation and reports a minimal
subprojection still lacking suppliers. All immediate deletions of that
subprojection have suppliers. In the first example 196 of 201 other sum
properties already give obstructions on these tests. No extension has a
complete certificate in this pool. The five remaining properties are
local connectedness, pseudocompactness, semiregularity, pseudoradiality and
the H-space property, with 2, 2, 2, 3 and 17 missing witnesses respectively.

For **all** remaining coordinates, including those without sum laws, test
both signs against the neutral and opposite assignments, their one-bit
changes and a reproducible random sample. At seed 0 with 512 extra samples
there are 562 distinct assignments per sign before stopping early on a
conflict. Each exclusion comes with a signed core, shrunk by deletion.
Hidden properties may take different values in different consistent
contexts. The solver checks ZFC first and separately checks contexts
covered by the project's relative consistency records. For example, under
CH a nonempty Baire $T_D$ space of size less than the continuum cannot
lack isolated points. In the first cube HFPP enforces nonemptiness. This
excludes a uniform ZFC construction with that extra coordinate.

| Starting cube | ZFC exclusions | Additional CH exclusions | Pending | Incompatible pairs found | Upper dimension through this cube |
| --- | ---: | ---: | ---: | ---: | ---: |
| cube24 | 275 | 1 | 12 | 8 | 34 |
| ray24 | 271 | 0 | 17 | 16 | 35 |

For each pair of survivors `--pairs` tries all four signs against the
sample in ZFC. A conflict means at most one member can be added. MaxSAT
finds the largest independent set of the resulting graph. Missing conflicts
can only weaken this upper bound on full ZFC extensions. The first
bound uses relative consistency of CH. It says nothing about a cube that drops
an old coordinate.

The `--defer` option takes a JSON list of sets of properties to park, for
example `[["lindelof", "pseudoradial"]]`. These research decisions are
reported separately and do not tighten the upper bound. A missing input
is a construction task. Before recording an open problem, check the
literature and the precise signed statement. A new mathematical obstruction
should be formalised and added to the theory, then the frontier rerun.

## From 23 to 26

[The core](local23.json) has the closed square as marker and 22
single changes. All 23 inputs have the remaining three neutral signs.
The new [26-cube](cube26.json) keeps these inputs and adds three witnesses.

* **Infinitely generated fundamental group.** Attach copies of the
  [Higman complex](../../content/spaces/higman-four-block-complex/index.md)
  at the nonnegative integers of a [ray](../../content/spaces/higman-ray/index.md).
  Every finite list of loops misses a later copy. Retraction onto that
  copy kills those generators but is surjective on fundamental groups.
  The ray is still acyclic and aspherical. For
  [asphericity](../../content/families/attached-rays/values/aspherical.md)
  lift overlapping strips to the universal cover. The lifted strips have
  contractible components and the overlaps are unions of intervals.
  Mayer–Vietoris on finite prefixes and bounded height of singular cycles
  give the required homology vanishing.
* **Containing a copy of $\beta\mathbb N$.** Take the open extension of
  the product of its closed extension with the unit interval. To check
  [coherence of the product](../../content/theorems/product-coherent-locally-compact-well-filtered.md),
  any two limits of an ultrafilter have a common upper limit in the
  specialization order, coordinate by coordinate. This gives coherence
  and supplies a missing hypothesis for compact generation.
* **Failure of weak local simple connectivity.** Adjoin a separate
  [unit interval at the tip](../../content/spaces/long-ray-interval-tip/index.md)
  of the closed long ray. Make the interval open and require every open
  set containing the endpoint to contain the entire interval. It gives a
  local $\pi$-base at the endpoint without introducing isolated points.
  Collapsing the interval back onto the endpoint shows that no path can
  join it to a lower point. Every neighbourhood there meets both path
  components.

The theorem [`SumCoordinates.ncard_markedProfiles`](../../lean/TopologyByExample/Theorems/FullSumCube.lean)
gives $2^{25+1}=67{,}108{,}864$ profiles from this basis. As before,
the disjunctive properties are containing a copy of $\beta\mathbb N$
and having an isolated point.

## A 27th coordinate

Does the compact-open topology make the homeomorphism group a topological
group? On a sum $A\sqcup B$ the answer is the conjunction of the answers
on $A$ and $B$ when [one summand has finitely many clopens](../../lean/TopologyByExample/Theorems/FiniteClopenSumGroup.lean).
Near the identity a finite list of tests keeps the summands invariant.
In the [27-cube](cube27.json) only $D=\mathbb N\times\mathbb R$, used for
failure of finite generation of homology, needs special treatment.
Since $D\sqcup D\cong D$, the class of spaces with finitely many clopens,
optionally summed with $D$, is closed under sums and the same
[conjunction law](../../lean/TopologyByExample/Theorems/SumGroupAdmissible.lean)
holds. This also covers doubling to turn off HFPP.

The open extension of the countable metric hedgehog gives the negative
sign. The other suppliers and the square must all give the positive sign.

* Replace the points of a countable dense set by [finite chains of distinct
  lengths](../../content/families/dense-finite-chains/index.md). Specialization
  recognises those chains and forces rigidity. Apply this to the metric
  hedgehog for failure of weak local compactness, and to the rational
  grid followed by open extension for failure of Baireness.
* Use the [extended comb product](../../content/spaces/extended-comb-product/index.md)
  for failure of countable paracompactness. For the Stone–Čech change and
  the failure of compact generation, take open extensions of the
  [Stone–Čech](../../content/spaces/stone-cech-extension-cylinder/index.md)
  and [tree layer](../../content/spaces/tree-layer-extension-cylinder/index.md)
  cylinders respectively. Their compact-open group arguments use the
  distinguished layers of the products.

## Semilocal contractibility and pseudoradiality

The [first 28-cube](cube28.json) extends the 27 without dropping anything.
The [second](radial28.json) exchanges the property of containing
$\beta\mathbb N$ for pseudoradiality. It omits the Stone–Čech summand
and keeps every space free of copies of $\beta\mathbb N$. The other
26 sum coordinates and the square marker agree. Both have a free
semilocal contractibility coordinate.

### Separating the local properties

* The [pinched long strip](../../content/spaces/pinched-long-strip/index.md)
  retracts onto the long circle. This prevents semilocal contractibility
  even though the space is weakly contractible. Positive heights give
  room to construct complementary cozero sets. An open copy of the long
  edge supplies small open sets in neighbourhoods of the pinch.
* The [earring torus](../../content/spaces/earring-torus/index.md)
  gives the other separation. Attach the mapping torus of the constant
  map of the Hawaiian earring to a collar on an essential loop in the
  aspherical Higman complex. Translation once around the torus collapses
  each earring onto the rim. Untwisting the collar gives a deformation
  onto the complex and hence semilocal contractibility. A neighbourhood
  at the pinch contains small circles. If it misses a point of the rim,
  one such circle is a retract. If it contains the entire rim, it contains
  a loop projecting to the essential loop. Neither case permits a simply
  connected neighbourhood.
* Replace the long circle as the cozero complementation change by the
  [wedge cylinder](../../content/spaces/wedge-cylinder/index.md). Its
  homeomorphism group and that of the pinched strip use the same
  [two-layer argument](../../lean/TopologyByExample/Theorems/CompactRetractLayers.lean).
  The closed points form a compact Hausdorff retract. Projection determines
  the trace of each compact saturated set on the other layer.

### Separating compact generation and pseudoradiality

Put the countable Scott chain $\mathbb N\cup\{\top\}$ above a space $K$
by making every neighbourhood of each point of $K$ contain the whole chain.
The rays starting at finite points form a countable $\pi$-base and there
are no isolated points. The resulting space is hyperconnected and $K$ is
closed. Finally take the open extension. Three choices of $K$ matter.

| Lower layer | Pseudoradial | Compactly generated | Contains $\beta\mathbb N$ |
| --- | --- | --- | --- |
| [Fortissimo space](../../content/spaces/fortissimo-chain/index.md) | yes | no | no |
| [Splitting compactum](../../content/spaces/split-chain/index.md) | no | yes | no |
| [Sierpiński power](../../content/spaces/scott-power-chain/index.md) | yes | yes | yes |

The [splitting compactum](../../content/spaces/split-compactum/index.md)
uses a well-order of the subsets of the naturals. Split an infinite set
by a subset only if no earlier choice splits it. This prevents convergence
of infinite sets of principal points. In the remainder each later clopen
is either disjoint from or contained in each earlier one. The closure
of every countable subset of the remainder is second countable. This yields $\alpha_1$ and excludes
copies of $\beta\mathbb N$.

### Counting on all 29 coordinates

Write $B$ for containing $\beta\mathbb N$, $P$ for pseudoradiality,
$A$ for $\alpha_3$ and $D$ for countable dimension. Keep the remaining 25
coordinates free, including HFPP, the compact-open property and semilocal
contractibility.

| Disjoint cases | Patterns on $B,P,A,D$ | Witnesses |
| --- | ---: | --- |
| $\neg B$ | 8 | The second 28-cube |
| $B\land\neg P$ | 4 | Add the open extension of the Stone–Čech cylinder |
| $B\land P\land\neg A$ | 2 | Add the open extension of the tagged forest and the supplier for failure of $\alpha_3$ |

The Sierpiński power with the Scott chain previously supplied the case
$B\land P\land\neg A\land\neg D$. The tagged forest is countable-dimensional.
Its open extension supplies $B$ while keeping both $P$ and $D$. Its sign
on $A$ is unnecessary, since the open extension of the countable bouquet
of circles forces failure of $A$ on the sum. Failure of $D$ can be added
independently. Both suppliers of $B$ in the table are connected and
distinguished from the square by $B$. The marker and doubling arguments
still apply.

The general replay option `--cover` checks extra summands that switch the
one preserved property of a certificate. Let $S$ consist of every other
coordinate where the extra lacks a verified neutral sign. Every superset
of $S$ is achievable by including the corresponding single changes.
On a coordinate with an unknown sign the independent supplier forces
the change regardless of the extra's value. Count the union by
splitting on a required coordinate. When it is neutral discard all sets
requiring it. When changed remove it from all requirements. An empty
requirement covers the entire remaining face.

This gives **469,762,048** patterns, or $14\cdot 2^{25}$. This is a lower
bound on the 29-coordinate projection. Adding it to a separate lower bound
would require controlling overlap with that other family. The **67,108,864**
patterns left over have $B\land P\land A$. Their status in ZFC
does not follow from this count.

## Why the group properties alone cannot give 31

The 26 coordinates include $|X|\le 2^{\mathfrak c}$. Fix its negative sign.
Every assignment to any new group axes must still occur on an uncountable
space. The six remaining group candidates contain two disjoint conflicts.

* Finiteness implies torsion.
* A countable group with finitely many orbits acts on a countable set.

At most one member of each pair can occur, even with entirely different
constructions for each assignment. Commutativity and the compact-open
property account for the other two possibilities. Thus the dimension
is at most $26+4=30$ by [`GroupAxis.extension_le_thirty`](../../lean/TopologyByExample/Theorems/HomeomorphismCubeBound.lean).
The frontier below also excludes the other action properties in the
catalogue individually, including rigidity, open orbits and homogeneity.
For a 30-cube formed this way, the four group axes would have to be
countability, torsion, commutativity and the compact-open property.
Indeed finiteness forces countability and the compact-open property,
and the pair of torsion and finitely many orbits has a signed obstruction
on this cube too.

The limit of four on uncountable spaces is **sharp**. [group16](group16.json)
realises these four axes alongside twelve of the original coordinates,
including the cardinal bound. [group14](group14.json) illustrates a
different choice of markers and ten sum coordinates. Neither gives all
four axes alongside all 26 original ones.

Here we need [a different sum argument](../../lean/TopologyByExample/Theorems/GroupSumCube.lean).
Choose one of 16 connected markers according to the four group signs.
Each marker is neutral on the sum coordinates. Each single change is
connected and satisfies all four group properties. Its changed sign
distinguishes it from every other component, so the group is a direct
product. In particular no exchange of isomorphic components can spoil
commutativity. This argument does not use doubling or provide an HFPP switch.

For example, to get a countable abelian group that is neither torsion nor
a topological group in the compact-open topology, sum the open extension
of the [cyclic torsion example](../../content/spaces/t2-cyclic-torsion-non-compact-open-space/index.md)
with the [weak Cayley network of the integers](../../content/spaces/weak-cayley-integers/index.md).
Take a closed extension and then an open extension. Both starting spaces
are [sequential](../../lean/TopologyByExample/Spaces/GroupMarkerSequences.lean),
which lets us retain compact generation throughout.

```sh
uv run python tools/full_cubes.py --group-base notes/full-cubes/group16.json --expanded \
    --nodes 500000 --within $(axes notes/full-cubes/cube26.json)
uv run python tools/full_cubes.py --group-base notes/full-cubes/group16.json --expanded \
    --require cardinality-at-most-2-to-c --nodes 5000000
```

The first search exhausted 546 nodes with these markers, 146 distinct
input rows and 22 eligible sum properties. The second allowed all sum
properties and required the cardinal bound. It also reached dimension
16, exhausting 1,521,724 nodes on 180 rows and 95 eligible properties.

Even **with arbitrary markers**
we cannot retain more than 12 original sum coordinates with the current
pool of connected suppliers satisfying all four group properties.
To check this relaxation on the current catalogue, run the counting
script below with the following code inside the `with OperatorEngine`
block in place of the count.

```python
import json
from pathlib import Path
from topology_by_example.cube_recipes import matrix, replay
from topology_by_example.finite_sums import HFPP
from topology_by_example.full_cubes import Pool

directory = Path("notes/full-cubes")
axes = json.loads((directory / "group16.json").read_text())["group_axes"]
laws = replay(engine, json.loads((directory / "cube26.json").read_text()))
del laws[HFPP]
rows, _ = matrix(engine, laws, marked=False, expanded=True, groups=axes)
cube, nodes, done = Pool(tuple(laws), rows).search(nodes=500000)
print(len(rows), len(laws), len(cube.properties), nodes, done)
```

Here the matrix includes a neutral row for free and admits all 25 sum
coordinates. It has 177 distinct rows. The search exhausts 1,142 nodes
and returns 12 changes. A larger cube through this route needs other
suppliers or a way to use summands that need not preserve all four signs.

## A sharp SAT bound and the next construction problems

With the 312-property catalogue the initial probes give the following
results. Every exclusion and pair conflict in this table uses only ZFC.

| Starting cube | Excluded singly | Pending | Pair conflicts | Exact maximum in the SAT projection |
| --- | ---: | ---: | ---: | ---: |
| cube26 | 275 | 11 | 6 | 35 |
| cube27 | 276 | 9 | 2 | 35 |
| cube28 | 276 | 8 | 2 | 35 |
| radial28 | 273 | 11 | 11 | 35 |

The same 35 axes work in each of the 13 distinct clause sets checked by
`contexts`. Take the 26 axes, the four group axes above, and the H-space
property, vanishing Euler characteristic, pseudoradiality, semilocal
contractibility and semiregularity. For **every** assignment, each clause
set has a satisfying completion on the hidden properties, which may depend
on the context. The current clauses therefore cannot rule out even a
31-cube through these 26, once other coordinates are allowed.

The [exact check](../../src/topology_by_example/full_cubes.py) alternates
between a maximum set of axes avoiding known obstructions and a test of
every assignment on those axes. For the latter replace the two polarities
of each selected variable by independent positive selectors. On fixed
coordinates disable the false polarity. On free coordinates disable both.
If the result is satisfiable, one choice of hidden variables works
throughout this subcube. Otherwise split on a free coordinate in the
unsatisfiable core. If none occurs, the fixed signs alone give an
obstruction. Recheck it on the original clauses, shrink it and forbid
including all its new coordinates together. This procedure can take
exponential time. Here the first maximum after the pair test passed,
with 235 solver calls per context. Deferrals do not enter the bound.

### Which pairs could take the proposed 29 to 31?

Keep the original 27, semilocal contractibility and pseudoradiality.
There are seven further coordinates to consider after the single
exclusions. Four concern the homeomorphism group (abelian, countable,
torsion, finitely many orbits). The others are the H-space property,
vanishing Euler characteristic and semiregularity.

**19 of the 21 pairs** pass the exact projection test in all 13 contexts.
Both excluded pairs involve finitely many orbits, once with countability
and once with torsion. There is one further minimal exclusion among
the seven. Finitely many orbits, commutativity and semiregularity cannot
all be required as axes. The forbidden signs make all three true, with
countable $\pi$-character, density at most $\mathfrak c$ and cardinality
greater than $2^{\mathfrak c}$.

Thus there are three maximal choices in this SAT problem. Omitting the
orbit property permits all six others (dimension 35). Keeping it permits
the H-space and Euler properties and either commutativity or semiregularity
(dimension 33). These are necessary tests for a construction. Even the
common set of 29 coordinates still needs witnesses.

To check all 128 subsets, use the following inside the `OperatorEngine`
block of the counting script below in place of the count. The numbers
of passing sets in order of increasing size are 1, 7, 19, 25, 17, 6, 1, 0.

```python
import json
from itertools import combinations
from pathlib import Path
from topology_by_example.cube_recipes import replay
from topology_by_example.full_cubes import Frontier, contexts

base = replay(engine, json.loads(Path("notes/full-cubes/cube28.json").read_text()))
base["pseudoradial"] = True
raw = extract_theory_cnf(content)
with Frontier(raw, contexts(content, raw)) as sat:
    probe = sat.probe(base, samples=256, seed=0, pairs=True)
    extra = probe["pending"]
    assert len(extra) == 7
    for pair in probe["conflicts"]:
        print(pair["forbidden"])
    counts = []
    for size in range(8):
        count = 0
        for subset in combinations(extra, size):
            result = sat.exact_bound(base, subset)
            if result["dimension"] == 29 + size:
                count += 1
                if size == 6 or (size == 4 and "finitely-many-orbits" in subset):
                    print(subset)
            elif size == 3 and not any(set(c["pair"]) <= set(subset)
                                        for c in probe["conflicts"]):
                print(result["learned"])
        counts.append(count)
    print(counts)
```

### How robust is 28 under exchanges?

Keep HFPP, the compact-open group property and any 20 of the 25 original
sum coordinates. All $\binom{25}{5}=53{,}130$ such searches exhaust the
expanded pool with maximum dimension 28 in 5,298,972 nodes altogether. This
includes changes of fewer than five coordinates. Each search is free
to replace all the witnesses, including the marker. This is a bound on
the specified method and inputs. There is no claim of exhaustion over
ZFC spaces.

To reproduce the calculation inside the `OperatorEngine` block of the
counting script below, substitute the following for the count.

```python
from itertools import combinations
import json
from pathlib import Path
from topology_by_example.cube_recipes import COMPACT_OPEN, matrix
from topology_by_example.finite_sums import HFPP, sum_laws
from topology_by_example.full_cubes import Pool

original = json.loads(Path("notes/full-cubes/cube26.json").read_text())["changes"]
laws = sum_laws(engine, theory.all_props) | {COMPACT_OPEN: True}
laws = {p: v for p, v in laws.items() if p != HFPP and content.properties[p].lean_invariant}
rows, _ = matrix(engine, laws, marked=True, expanded=True,
                 repeat="product(discrete-naturals,real-line)")
pool = Pool(tuple(laws), rows, marked=True)
for dropped in combinations(original, 5):
    fixed = [COMPACT_OPEN, *(p for p in original if p not in dropped)]
    best, _, done = pool.search(required=fixed, restarts=1, swaps=0, nodes=200000)
    assert done and len(best.properties) + 1 == 28
```

### Where to look next

The expanded search through 27 now validates semilocal contractibility.
Through either 28-cube it uses 9,290 distinct eligible rows on 225 sum
coordinates, including the repeatable product $\mathbb N\times\mathbb R$.
The search through [cube28](cube28.json) excludes 195 further sum
coordinates by signed obstructions. Three remain.

* **Pseudoradiality** lacks just one change, the positive $B,P,A,D$ case
  with the other sum signs neutral. The tagged forest supplies $B,P,D$.
  The first unresolved face has $B,P,A$ positive, with the sign of $D$
  unrestricted. A supplier for that face with the other signs neutral
  would settle at least another $2^{25}$ assignments.
* **Semiregularity** needs 11 suppliers with this method. The two local
  replacements add work here. The pinched strip itself has an extra
  interval whose points specialize onto the long edge.
* **The H-space property** needs 21 suppliers. Investigate a change of
  method before undertaking this many individual constructions.

For the next $B,P$ construction, start with a host $K$ and add the
[Scott chain](../../lean/TopologyByExample/Spaces/UpperChain/Preservation.lean)
and then the open extension. The chain supplies countable $\pi$-weight
and removes isolated points. Coherence, compact generation and
pseudoradiality pass through this step, and the
[compact-open argument](../../lean/TopologyByExample/Spaces/UpperChain/Local.lean)
needs the lower layer to be invariant and its own group to be topological.
Check $T_0$, quasi-sobriety and size as well. For $D$ avoid uncountable
specialization chains, since a clopen-based subspace of a $T_0$ space
meets each chain at most once. For $A$ test the
[diagonal obstruction](../../content/spaces/sierpinski-continuum-power/alpha-4.md)
before pursuing the other signs.

There is a stronger obstruction for $D$. A quasi-sober $T_0$ host is
[well-filtered](../../content/theorems/quasi-sober-implies-well-filtered.md)
and hence a [$d$-space](../../content/theorems/well-filtered-t0-implies-d-space.md).
If it is countable-dimensional, it cannot carry its Scott topology.
Otherwise it has [countable tightness](../../content/theorems/countable-dimensional-scott-d-space-implies-countable-tightness.md),
which [excludes $\beta\mathbb N$](../../content/theorems/contains-beta-nat-implies-not-countable-tightness.md).
In particular this rules out a [$C$-space](../../content/theorems/c-space-d-space-implies-scott.md)
as the missing host. The proof uses Zorn's lemma on the points in closures
of countable subsets of a directed set.

A further necessary test is that in a pseudoradial space every copy $Y$
of $\beta\mathbb N$ has a [discrete set of size continuum](../../content/theorems/pseudoradial-beta-nat-exterior.md)
in $\overline Y\setminus Y$. In particular putting extra layers around a
closed copy will not suffice. In the ordinal forest, look first at a
vertex with an infinite family of clopen tests. A sequence of original
points converges there exactly when it is eventually in each test,
by the open lifts and the finite intersection argument. The question
for $\alpha_3$ is whether one can diagonalize all such families of
convergent sets. Sequences of vertices also have to be considered.

Dropping $B$ gives another direction. Through [radial28](radial28.json)
the search finds four missing changes for countable tightness and five
for each of the two countable fan tightness properties. For countable
tightness the four changes concern countable $\pi$-character, compact
generation, pseudoradiality and semilocal contractibility. This would
give a different 29-cube.

### Further group axes

First try to keep countability on the
homology change. Permuting the countably many real lines already gives
an uncountable group, and permutations also prevent torsion and
commutativity. A candidate replacement is a sum of countably many
pairwise nonhomeomorphic rigid connected contractible components.
Different dense chain lengths can distinguish them. This would give
infinitely generated degree-zero homology and trivial group. Check
the remaining signs and extend the compact-open sum proof to its
double before using it. The other challenge is to switch HFPP without
doubling a nonrigid marker when commutativity is required.

## Counting the union at `3dc0c955d`

A cube of dimension $k$ contributes at least $\max(0,2^k-b)$ new
profiles if at most $b$ old profiles can match its witnesses. Here the
sum certificates largely reuse the existing construction. We instead
apply unary operators to **all** doubled sums, keeping the properties
whose two signs transfer unchanged. This places every new output in the
connected part of the profile space. The [implementation](../../src/topology_by_example/connected_images.py)
checks the transfers with the operator's own clauses, projects before
compacting the inputs and uses the existing adaptive counter.

| Image of a doubled sum | HFPP | Separating property | Copied coordinates | Certified profiles |
| --- | --- | --- | ---: | ---: |
| Open extension | Yes | Hyperconnected false | 51 | 768,932 |
| Closed extension | Yes | Hyperconnected true | 60 | 299,251 |
| Two-pole extension | No | Trivial first homology false | 14 | 1,036 |
| Two successive two-pole extensions | No | Trivial first homology true | 14 | 1,036 |

These four classes are pairwise disjoint. The old unmarked witnesses,
including Euler corrections, are disconnected doubles. A connected old
marked witness can consist only of its marker. Fix one representative
per ternary marker signature before compaction in the basic matrix and
each finer group matrix. This suffices for all uses of that signature,
since the suppliers for a missing change avoid the chosen marker. Thus
there are at most $20{,}224+3{,}267+3{,}492=26{,}983$ possible collisions,
all on the positive HFPP side. Charge this allowance once across both
positive images. The net gain is **1,043,272**.

On identical inputs the unconditional finite-sum lower bound rose from
**155,481,470,513** to **155,482,513,785**. The guarded count may use
additional markers, so it competes separately. This comparison uses the
same revision throughout and leaves historical snapshots unchanged.

To repeat that calculation with the native counter, run from the root

```sh
uv run python - <<'PY'
from dataclasses import replace
from topology_by_example.content import load_content
from topology_by_example.profile_clauses import irredundant_prefix
from topology_by_example.profile_dag import (
    OperatorEngine, exact_sum_semilattice_count, extract_theory_cnf, precompute_space_rows,
)

content = load_content(study_manifests=False)
assert not content.problems
theory = extract_theory_cnf(content)
theory = replace(theory, zfc_clauses=irredundant_prefix(theory.zfc_clauses))
with OperatorEngine(content, theory) as engine:
    total, info = exact_sum_semilattice_count(engine, theory.all_props, precompute_space_rows(content))
print(total - info["connected_gain"], total, info["connected_images"], info["marker_cap"])
PY
```

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
