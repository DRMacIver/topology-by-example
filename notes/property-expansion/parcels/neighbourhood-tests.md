# Tests for local countability and compactness

These arguments relate the neighbourhood properties to global bounds.

* A finite neighbourhood or a chart modelled on a second countable
  space is second countable. In a partition topology the closure of a
  singleton is open and indiscrete, so it has a one-element base.
* Tightness is local. Intersect a set with the neighbourhood before
  choosing a subset of bounded cardinality whose closure contains the
  point. This gives countable tightness from local countable networks.
* In a regular countably compact space shrink a Lindelöf neighbourhood
  to a closed one. It becomes compact as it is both countably compact
  and Lindelöf. In a regular space local Lindelöfness also passes to
  open subspaces by shrinking. The same argument applies to local
  σ-compactness.
* A neighbourhood in a countable power contains a copy of the whole
  power as a retract. Prepend a sufficiently long finite initial
  segment of the given point, then drop that many terms. In particular
  countable powers that fail the Lindelöf property cannot be locally
  Lindelöf.
* For a real topological vector space, positive integral dilates of a
  neighbourhood of zero cover the space by continuity of scalar
  multiplication. Countable unions suffice for networks, dense sets,
  the countable chain condition, Lindelöfness and σ-compactness.
  For bases, work inside the interior first. For k-networks, shrink
  first so that finite subcovers of compacta give compact pieces.

The [base criteria](../../../lean/TopologyByExample/Theorems/LocalBaseCriteria.lean),
[local tightness estimate](../../../lean/TopologyByExample/Cardinals/LocalTightness.lean)
and [retraction of a neighbourhood](../../../lean/TopologyByExample/Theorems/LocalPowerRetracts.lean)
apply independently of the vector space argument. In a real vector space the
[dilation bounds](../../../lean/TopologyByExample/Theorems/VectorSpaceCoverDegrees.lean)
give the Lindelöf property and the countable chain condition from their local
versions. Applying the [local implications](../../../lean/TopologyByExample/Theorems/LocalCountabilityImplications.lean)
and [patching results](../../../lean/TopologyByExample/Theorems/LocalToGlobal.lean)
gives the other conclusions. The [query tests](../../../tests/test_query_engine.py)
check all seven implications.

## A Dowker space of countable π-character

The [construction](../../../lean/TopologyByExample/Spaces/MarkedBaloghLines.lean)
attaches a real line at each point of a Dowker space. The resulting
space is normal and Hausdorff. Its closed zero section is a copy of
the original space, so it cannot be countably paracompact. Punctured
intervals in the attached lines give countable local π-bases, even at
the points of the zero section. The marked Balogh space supplies the
initial example in ZFC. It fails countable metacompactness, hence also
countable paracompactness.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
