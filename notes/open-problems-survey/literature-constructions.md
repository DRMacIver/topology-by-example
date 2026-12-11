# Reusing constructions across the literature questions

## The Markov group

The central extension in the solution of 0052 answers two further questions. Its parameter group
is a countable power of a countably infinite group. Counting the remaining factors gives cardinality
continuum, settling 3268 in ZFC. Its regular representation gives a subgroup of a full symmetric
group, where the Markov and Zariski topologies agree. The subgroup retains its unconditionally
closed nonalgebraic subset, settling 2012 negatively. The same cardinal calculation gives an
example of size ℵ₁ under CH. Problem 2395 asks for one in ZFC.

## A countable Hausdorff space without a T₁-complement

Problem 1298 asks whether every Hausdorff topology has a T₁-complement. On the rationals,
refine the usual topology to a crowded Hausdorff topology in which every discrete subset
is closed. In a putative complement, a decreasing sequence of infinite closed sets has infinite
intersection. Countability then gives a minimal infinite closed set. That set must be discrete in
the original topology and hence closed in both. The only infinite common closed set is the whole
space, which contradicts crowdedness. This formalizes the negative result of Tkachenko, Tkachuk,
Wilson and Yaschenko with an explicit countable minimization argument.
[Lean proof](../../lean/TopologyByExample/OpenProblems/Solutions/TbeOp1298.lean) · [Theorem 3.6](https://doi.org/10.1090/S0002-9939-99-04984-9)

## Simple four-ods

The positive approximation and negative obstruction in the four-od questions have different
proofs. For the positive direction, coordinates of a surjective inverse sequence have nested fibers
and separate points. The pairs of points at least ε apart form a compact set, covered by the
increasing sequence of open sets on which a coordinate distinguishes the pair. One coordinate
therefore distinguishes all such pairs. This gives the small-fiber surjection onto the four-od in
the exact metric used by the catalogue. [Graph-like inverse limits](../../lean/TopologyByExample/OpenProblems/Solutions/GraphLikeLimits.lean)

For the negative direction, Lemma 7.4 of Hoehn and Maldonado-Garcia gives a finite obstruction.
At n = 3 the marked graph has a hub and four arms of eight vertices each. Lean rules out every
combinatorial cover into the infinite triod when δ ≤ 1/3. A bound on how far an eight-step walk can
travel reduces the unbounded target to a finite enumeration checked by the kernel.
[Marked four-od obstruction](../../lean/TopologyByExample/OpenProblems/Solutions/IngramWordThree.lean) · [Primary paper, §7](https://arxiv.org/html/2506.11979v1#S7)

For a connected family of correctly marked eight-edge walks, the parity argument also proves
that old vertices with the same image have the same original mark. Applying this to every
successive subdivision still requires a bridge from its geometric covers to the walk hypotheses.
[Collision theorem](../../lean/TopologyByExample/OpenProblems/Solutions/IngramExpansionParity.lean)

To settle 3324 one still needs bonding maps, the arc description of nondegenerate proper
subcontinua, and a proof that arbitrarily fine triod approximations would induce a forbidden
cover after expansion. Once 3324 is proved, 2035 follows because a continuum whose proper
nondegenerate subcontinua are arcs is atriodic. A separate implication specializes 2048 at n = 3
by identifying the planar and coordinate models of each od. The full hierarchy in 2048 needs
all n ≥ 2. [Atriodicity](../../lean/TopologyByExample/OpenProblems/Solutions/OdLikeAtriodic.lean) · [Planar models](../../lean/TopologyByExample/OpenProblems/Solutions/OdLikePlanarModels.lean)

## Countable dense homogeneity

Van Mill's construction starts with pairwise disjoint embedded Hilbert cubes whose embedding maps
are dense in the space of self-maps of the Hilbert cube. The explicit copies here are closed
Z-sets. Their complement is dense, Polish and contractible, and each compact subset of it is
a Z-set in the ambient cube. The later matching of dense families and the construction of a
connected rigid open subspace still need proofs. A connected countable dense homogeneous
metrizable space with a connected nonhomogeneous open subspace would refute 1345, 1331 and 3036.
[Cube construction](../../lean/TopologyByExample/OpenProblems/Solutions/VanMillCubes.lean) · [Implications](../../lean/TopologyByExample/OpenProblems/Solutions/HomogeneityImplications.lean) · [Van Mill’s paper](https://doi.org/10.4064/fm201-1-3)

## Pol's light-map question

For 3323, the catalogue asks for one globally nonconstant function. If the base has two distinct
points, composing with a separating function on the base yields singleton images of all fibers.
If the base is a singleton, the whole nondegenerate domain is zero-dimensional and a nonconstant
clopen indicator works. Uspenskij credits Dranishnikov and Uspenskij with the positive answer to
the printed question and reports Pol’s clarification that he intended a comeager set of functions.
The existence argument leaves that genericity question untouched. [Uspenskij, p. 1](https://arxiv.org/pdf/math/0004135)

This note was written by Codex (OpenAI's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
