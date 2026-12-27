# Reusing constructions across the literature questions

## The Markov group

The central extension in the solution of 0052 answers two further questions. Its parameter group
is a countable power of a countably infinite group. Counting the remaining factors gives cardinality
continuum, settling 3268 in ZFC. Its regular representation gives a subgroup of a full symmetric
group, where the Markov and Zariski topologies agree. The subgroup retains its unconditionally
closed nonalgebraic subset, settling 2012 negatively. The same cardinal calculation gives an
example of size ℵ₁ under CH. For 2395 the [ordered grid](../deferred-proofs/markov.md)
uses ω₁ columns and countably many rows. Tests of bounded initial segments suffice because
every countable subset of ω₁ is bounded. This gives a group of size ℵ₁ in ZFC.

## A countable Hausdorff space without a T₁-complement

Problem 1298 asks whether every Hausdorff topology has a T₁-complement. On the rationals,
refine the usual topology to a crowded Hausdorff topology in which every discrete subset
is closed. In a putative complement, a decreasing sequence of infinite closed sets has infinite
intersection. Countability then gives a minimal infinite closed set. That set must be discrete in
the original topology and hence closed in both. The only infinite common closed set is the whole
space, which contradicts crowdedness. This formalizes the negative result of Tkachenko, Tkachuk,
Wilson and Yaschenko with an explicit countable minimization argument.
[Lean proof](../../lean/TopologyByExample/OpenProblems/Resolved/SetTheoreticFlagship.lean) · [Theorem 3.6](https://doi.org/10.1090/S0002-9939-99-04984-9)

## Simple four-ods

The positive approximation and negative obstruction in the four-od questions have different
proofs. For the positive direction, coordinates of a surjective inverse sequence have nested fibers
and separate points. The pairs of points at least ε apart form a compact set, covered by the
increasing sequence of open sets on which a coordinate distinguishes the pair. One coordinate
therefore distinguishes all such pairs. This gives the small-fiber surjection onto the four-od in
the exact metric used by the catalogue. [Graph-like inverse limits](../../lean/TopologyByExample/OpenProblems/Resolved/Opit1GeneralContinuaAlgCp.lean)

For the negative direction, Lemma 7.4 of Hoehn and Maldonado-Garcia gives a finite obstruction.
At n = 3 the marked graph has a hub and four arms of eight vertices each. Lean rules out every
combinatorial cover into the infinite triod when δ ≤ 1/3. A bound on how far an eight-step walk can
travel reduces the unbounded target to a finite enumeration checked by the kernel.
[Marked four-od obstruction](../../lean/TopologyByExample/Theorems/Consolidated/GeneralLayer020.lean) · [Primary paper, §7](https://arxiv.org/html/2506.11979v1#S7)

The [star-cover theorem](../../content/theorems/marked-graph-star-cover.md)
turns an open star cover of sufficiently small coordinate oscillation on
a marked graph into a combinatorial cover. For the prescribed
[eight-edge expansions](../../content/theorems/marked-graph-expansion.md)
of a connected graph, the assignment to the subdivided triod can be chosen
so that old vertices with the same image have the same original mark.
On the [single marked four-od](../../content/theorems/marked-four-od-triod-collision.md),
every continuous map to the planar triod identifies two points whose
coordinate vectors differ by at least 1/3 in the sup norm. For a fixed
continuous observable on the inverse limit and a compact triod target,
a uniform lower bound of this kind [passes to the limit](../../content/theorems/inverse-limit-fibre-lower-bound.md)
if, at arbitrarily late stages, every continuous map to the triod composed
with the stage projection satisfies the bound.

The [stationary construction](../deferred-proofs/ods.md) now proves 3324,
2035 and the full hierarchy 2048. Each proper nondegenerate subcontinuum
projects injectively to a single arm from some stage onwards. A parity
argument contracts combinatorial covers through every subdivision for
all n ≥ 2, without finite enumeration. Pushing open covers down through
the projections gives a fixed obstruction for maps to the smaller star.
The [three applications](../../lean/TopologyByExample/OpenProblems/Resolved/OdHierarchy.lean)
use the proper-triod and planar-model lemmas below. The equivalence with
3324 also settles 4227.

[Atriodicity](../../lean/TopologyByExample/OpenProblems/Resolved/Opit1GeneralContinuaAlgCpPart02.lean) · [Planar models](../../lean/TopologyByExample/OpenProblems/Resolved/MultiCatLayer055.lean)

## Countable dense homogeneity

[Van Mill's remainder](../../content/spaces/van-mill-remainder/index.md)
is a connected Polish countable dense homogeneous space with a
[dense connected rigid open subspace](../../content/spaces/van-mill-remainder/results/rigid-open-subspace.md).
Controlled Z-set extensions match the removed cubes and the prescribed
countable dense subsets. The rigidity argument distinguishes the points of a dense sequence by the
number of complementary pieces accumulating at them. This gives negative
answers to 1345, 1331 and 3036.
[Construction](../../lean/TopologyByExample/Theorems/UnknotVanMill.lean) · [Rigidity](../../lean/TopologyByExample/Theorems/UnknotRigid.lean) · [Applications](../../lean/TopologyByExample/OpenProblems/Resolved/FitzpatrickZhou.lean) · [Van Mill’s paper](https://doi.org/10.4064/fm201-1-3)

## Pol's light-map question

For 3323, the catalogue asks for one globally nonconstant function. If the base has two distinct
points, composing with a separating function on the base yields singleton images of all fibers.
If the base is a singleton, the whole nondegenerate domain is zero-dimensional and a nonconstant
clopen indicator works. Uspenskij credits Dranishnikov and Uspenskij with the positive answer to
the printed question and reports Pol’s clarification that he intended a comeager set of functions.
The existence argument leaves that genericity question untouched. [Uspenskij, p. 1](https://arxiv.org/pdf/math/0004135)

This note was written by Codex (OpenAI's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
