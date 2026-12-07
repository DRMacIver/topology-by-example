/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions

/-!
# Open Problems in Topology

Root import module for the formalized catalogue of 744 open problems in pure topology and
project-frontier conjectures, paired with the ranked bibliographic metadata under
`notes/open-problems-survey/`.

The shared predicates, cardinal invariants, selection principles, function spaces, topological
group properties, continuum predicates, and dimension predicates live in
`TopologyByExample.OpenProblems.Definitions`. The ten thematic modules partition the formalized
problems by domain:

* `FrontierMined`: dataset-mined minimal unresolved study tuples, sharpness conjectures, and
  cardinal-invariant polytope questions.
* `SetTheoreticFlagship`: flagship problems in set-theoretic topology, normality, Dowker spaces,
  $D$-spaces, box products, and reflection principles.
* `BetaNatAndUltrafilters`: $\beta\mathbb{N}$, $\mathbb{N}^*$, ultrafilter orders, MAD families,
  and remote points.
* `SelectionAndReals`: selection principles, Scheepers diagram, special sets of reals, and Cichoń's
  diagram.
* `CompactaAndHomogeneity`: compacta, homogeneous compacta, Efimov/Fedorchuk/Corson/Eberlein
  spaces, and countable dense homogeneity.
* `GeneralAndOrdered`: generalized metric spaces, orderable/GO-spaces, cleavability, resolvability,
  star-covering properties, and non-Hausdorff topology.
* `CpTheoryAndFunctionSpaces`: $C_p(X)$ theory, $t$- and $l$-equivalence, Lindelöf $\Sigma$-spaces,
  and function-space covering properties.
* `TopologicalGroups`: countably compact and pseudocompact groups, minimal groups, Zariski vs.
  Markov topologies, Bohr topologies, and topological algebra.
* `ContinuaAndDimension`: continua, hyperspaces, fixed-point property, homogeneity, and classical
  inductive and covering dimension theory.
* `CardinalInvariantsAndPartitions`: cardinal functions, scattered spaces and cardinal sequences,
  and partition relations in topology.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
