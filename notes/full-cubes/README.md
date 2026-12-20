# Constructing full cubes from small ones

A set of properties is **full** if every assignment on it has a ZFC witness.
Other properties of the witnesses may vary freely. At `3dc0c955d`, with
312 properties, we have two reproducible 24-dimensional examples. Each gives
$2^{24}=16{,}777{,}216$ distinct profiles. They may overlap. The second extends informally
to dimension 25 and, after changing the witnesses, to dimension 26.

The certificates are external calculations from the project's unconditional
formal inputs and transfer theorems. The code replays them independently of
the search. Neither optimality nor a new Lean declaration for the whole cube
is claimed. The [SAT experiments](../cube-shattering/README.md) address a
different question. Satisfying every known constraint on a row still leaves
the task of constructing a space.

## Reproduce the search

From the repository root, after `uv sync`, run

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
axes() {
    uv run python -c 'import json, sys; print(*json.load(open(sys.argv[1]))["changes"])' "$1"
}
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

## Where growth stops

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

## An informal 25th coordinate

The strongest immediate lead came from looking for extensions missing just
one supplier. In [ray24.json](ray24.json) the marker and every supplier have
finitely generated fundamental groups at every basepoint, checked by
`preserve`. To switch this property off independently we need a connected
space neutral on the 23 sum coordinates whose fundamental group is
infinitely generated.

Take the [four-block Higman complex](../../content/spaces/higman-four-block-complex/index.md)
$H$. It is a finite, connected, aspherical, acyclic simplicial complex
with nonabelian fundamental group. Attach a copy at each nonnegative
integer on a [ray](../../content/families/attached-rays/index.md), identifying
one chosen vertex of each copy with its integer. Call the space $R$.

* Every finite list of based loops has bounded height. Retraction to a later
  copy kills them all but induces a surjection on fundamental groups, since
  any loop there can be reached along the ray and followed by the return
  path. Thus the list cannot generate.
* Every singular cycle and every sphere map lies in a finite prefix.
  Collapsing the initial interval in that prefix gives a homotopy equivalent
  finite wedge of copies of $H$. Such a wedge is acyclic and aspherical.
  Its universal cover is a tree of copies of the contractible universal
  covers of the summands glued at lifts of the wedge point. Finite subtrees
  are contractible by successively removing leaves, and compact sphere
  images lie in finite subtrees by the CW topology. Hence $R$ is aspherical
  and acyclic, with finitely generated torsion-free homology and trivial
  first homology.
* This is a connected, locally finite, countable simplicial complex of
  bounded dimension. It has contractible neighbourhoods, no isolated
  points and finite covering dimension by the dimension theorem for
  locally finite polyhedra. It is countable-dimensional also directly.
  Split each simplex by the rational or irrational status of each
  barycentric coordinate. The pieces lie in finite products of
  zero-dimensional metric spaces.
* Its locally compact second-countable metric topology gives Baire,
  weak local compactness, compact generation, Lindelöfness, countable
  paracompactness, collectionwise normality and countable $\pi$-character.
  The cardinality and density bounds follow from second countability.
  Hausdorffness gives coherence, quasi-sobriety and $T_0$. Metrizability
  rules out a copy of $\beta\mathbb N$. Every open set is cozero and the
  exterior of its closure is a cozero complement. For $\alpha_3$, intersect
  the $n$th converging set with the $n$th member of a decreasing local base
  at their common limit and take the union. Each intersection is infinite
  and only finitely many can contribute points outside any given
  neighbourhood, each contributing only finitely many.

The changed fundamental group separates $R$ from the marker. Adding it
therefore gives all $2^{25}$ assignments informally. The next formal task
is to specialise the existing [acyclicity](../../content/families/attached-rays/values/acyclic.md)
and [infinite generation](../../content/families/attached-rays/values/finitely-generated-fundamental-group.md)
results, prove asphericity for these rays and fill the required neutral
signs. Then add the resulting carrier to the pool and replay the enlarged
cube. The count below uses none of this proposed extension.

## An informal 26th coordinate

Add local connectedness to the preceding 25 properties. This requires
changing the recipes, including the marker. The [local23 certificate](local23.json)
uses the closed square. It varies 22 sum coordinates and HFPP, keeping three
further sum coordinates neutral. In particular, the closed infinite broom
now supplies failure of local connectedness. The Higman ray is locally
connected, so it still changes only finite generation of the fundamental
group. Here are the other two suppliers, both connected.

### Containing a copy of $\beta\mathbb N$

Take the [closed extension](../../content/operators/closed-extension.md)
of $B=\beta\mathbb N$ by a point $p$, multiply by $I=[0,1]$, then take
the [open extension](../../content/operators/open-extension.md).
The [replay test](../../tests/test_full_cubes.py) checks the required signs
except coherence and compact generation. These two follow directly.

In the product, a compact saturated set intersects $B\times I$ in a compact
set since this subspace is closed. Its section at $p$ equals its projection
onto $I$ by saturation, and so is compact. Intersecting two such sets
preserves compactness on each of the two Hausdorff pieces. The open
extension preserves this argument since its only saturated set containing
the new point is the whole space.

For compact generation, suppose a set pulls back to an open set under
every map from a compact Hausdorff space. It is saturated. Indeed, whenever
every neighbourhood of $x$ contains $y$, the map from $I$ taking zero to
$x$ and every positive point to $y$ is continuous and tests this pair.
The traces on $B\times I$ and $\{p\}\times I$ are open. If $(b,t)$ belongs
to the set, take an open rectangle about it in the first trace. Saturation
adds the corresponding interval at $p$, giving a product neighbourhood.
The second trace is already open in the product. Finally, a set containing
the outer extension point must be the whole space.

### Failure of weak local simple connectivity

Start with the [closed long ray](../../content/spaces/closed-long-ray/index.md)
$L$ with last point $e$. Adjoin one open point $s$. A set is open precisely
when its trace on $L$ is open and it contains $s$ whenever it contains $e$.
Write $D$ for the resulting space and take $X=D\times I$. The added point
gives a countable local $\pi$-base along $\{e\}\times I$, using intervals
at $s$. The interval factor removes isolated points.

* The retraction $r:D\to L$ sends $s$ to $e$. No path in $L$ joins $e$
  to a smaller point, since its separable image would contain an entire
  final interval with uncountably many disjoint open intervals. Every
  neighbourhood of $(e,t)$ includes lower heights, so applying $r$ to
  the first coordinate shows that none is path connected. The two path components
  of $X$ are the products of $I$ with $L\setminus\{e\}$ and with
  $\{e,s\}$. The latter factor contracts to $e$ by sending $s$ to $e$
  at the final instant. In the first component any sphere image or finite
  singular chain lies in the product of $I$ with a bounded closed initial
  interval, hence in a contractible rectangle. This gives asphericity,
  trivial fundamental groups, $H_0=\mathbb Z^2$ and zero higher homology.
* Intervals in $L$ containing $e$ stay connected on adjoining $s$,
  since $e$ belongs to its closure. This gives connectedness and local
  connectedness. The closed piece $L\times I$ and the open piece
  $\{s\}\times I$ are compact Hausdorff. The compact generation argument
  above applies with saturation required only over $e$. For coherence the
  section of a compact saturated set at $s$ is the projection of its
  intersection with the **closed** strip $\{e,s\}\times I$. The section
  is therefore compact. The other piece works as before.
* The space is $T_0$ and quasi-sober. An irreducible closed set projects
  under $r\times\mathrm{id}$ to a singleton in a Hausdorff space. Its
  fibre is a singleton or a Sierpiński pair, where every nonempty
  irreducible closed subset has a generic point. Compactness gives weak
  local compactness, Lindelöfness and countable paracompactness. A discrete
  family of nonempty closed sets is finite by compactness. Each set contains
  its retracted image. These compact images are closed in $L\times I$,
  so disjoint images can be separated there and the separating open
  sets pulled back. This gives collectionwise
  normality. The open dense complement of $\{e\}\times I$ is locally compact
  Hausdorff, giving the Baire property.
* Away from $\{e\}\times I$ there is a countable local base. At $(e,t)$
  every convergent countably infinite set is eventually in
  $\{e,s\}\times I$, since its other heights are bounded below $e$ by
  uncountable cofinality. The decreasing-base argument for $\alpha_3$
  works inside this strip. The space has cardinality $\mathfrak c$, giving
  both size bounds and ruling out a copy of $\beta\mathbb N$.
* The compact ordered space $L$ has covering dimension one, so $L\times I$
  has covering dimension at most two by the product theorem for compact
  Hausdorff spaces. Shrink a cover there and pull back along the retraction.
  The resulting open sets refine the original cover by saturation.
  For countable dimension split $L$ into the ordinal points (including
  $e$) and the disjoint union of the intervening open intervals. The
  ordinal subspace has a clopen base. Split each interval and the factor
  $I$ into rational and irrational parts, and include the extra singleton
  in $D$ separately.
* Every continuous real function on $X$ factors through the retraction
  since it agrees at $(e,t)$ and $(s,t)$. On $L\times I$ it is constant
  in the first variable on some final strip. Indeed, this holds for each
  rational second coordinate by continuity at $e$ and uncountable
  cofinality, hence on a common strip for all second coordinates by density.
  Clamp the first coordinate at a point strictly inside this strip and
  below $e$. On the resulting metrizable compact rectangle the exterior
  of the closure of the cozero set is cozero. Its pullback is disjoint
  from the original cozero set and their union is dense. To see density
  past the clamping point, both sets there are products in the height
  direction, with the same traces as on the last part of the rectangle.
  This also covers the open strip at $s$.

Thus the three added spaces supply the three missing changes individually.
Together with the replayed certificate they give **67,108,864** assignments
informally. A useful first formal step is to prove the two transfer facts
for the $\beta\mathbb N$ supplier. They are independent of the topology of
the modified long ray. The next steps are the Higman attachment and the
modified ray, followed by replay on all 26 coordinates. None of these
informal additions is used for the numerical improvement below.

### What would reaching 31 take?

Running the same frontier on the proposed 26 coordinates rules out 275
of the other 286 by ZFC clauses alone. The eleven survivors include six
homeomorphism group properties with six pair conflicts. The upper bound
through this cube remains 35. To reach 31 without a homeomorphism group
coordinate we would have to add **all five** of the other survivors,
namely the H-space property, vanishing Euler characteristic, pseudoradiality,
semilocal contractibility and semiregularity. This makes the homeomorphism
group refinements a useful direction to test alongside sum constructions.

To reproduce the probe, use the same `content` and `theory` as in the
counting script below. The two new entries give trial neutral signs for
sampling. The probe is independent of the informal existence argument.

```python
import json
from pathlib import Path
from topology_by_example.cube_recipes import replay
from topology_by_example.full_cubes import Frontier, contexts

with OperatorEngine(content, theory) as engine:
    neutral = replay(engine, json.loads(Path("notes/full-cubes/ray24.json").read_text()))
neutral.update({"finitely-generated-fundamental-group": True, "locally-connected": True})
with Frontier(theory, contexts(content, theory)) as sat:
    report = sat.probe(neutral, samples=512, seed=0, pairs=True)
print(report["pending"], report["upper_dimension"])
```

## Counting the union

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
