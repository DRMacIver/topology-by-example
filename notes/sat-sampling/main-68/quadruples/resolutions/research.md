# Four search gaps

The [three triples](../triples.csv) and [first quadruple](../top-100.csv)
were unwitnessed on the search at `095cff972`. The questions use
injective paths. Embedded arcs would suffice for positive assertions,
but failure of embedded arc connectedness alone would not suffice for a
negative assertion.

## Mathematical parcels

* **Product.** A separable factor preserves the countable chain condition
  by slicing along a countable dense set. Apply this to the Cantor cube
  of weight $2^{\mathfrak c}$ and an indiscrete pair. Clopen cylinders
  still give a base and every real function identifies each fibre. The
  projection onto the cube rules out a countable dense set. The two
  transfer directions and the four resulting signs passed focused checks.
* **Tree.** Seek a binary tree with a countable set of cuts on its edges
  and a refinement permitting countable deletions at the leaves. Paths
  along branches retain their continuity and no countable set of other
  leaves approaches a given leaf. Check embedded arcs for TBE-OP-9957.
* **Compact neighbourhoods.** Seek a space retaining the diagonal sequence
  line as a closed subspace. An alternating order on successive levels can
  force real functions to agree. A compactification on finite levels
  should allow the levels at infinity to retain compact neighbourhoods.
* **Telophase.** Over the interval with doubled endpoint add bridges and
  a directed family of indiscrete intervals. Index both by finite sets
  of functions from the unit interval to the natural numbers. Neighbourhoods
  of a base point contain its bridges for all sufficiently large indices.
  Every open set containing a bridge contains its base point and all
  intervals at or above its index. Every open set that meets an added interval contains all higher
  intervals. This forces hyperconnectedness. A path in the base can end
  at a bridge instead of its endpoint and then continue through one of
  the higher intervals. Thus small injectively path connected neighbourhoods
  in the base yield such neighbourhoods upstairs. Yet a path uses only
  finitely many labels at each time. Diagonalisation gives one label
  missing throughout. Requiring that label on all added points cuts out
  an open neighbourhood of the base on which the path stays in the base.
  An injective path between the endpoints would therefore cross the
  same underlying coordinate twice near its ends.

Each parcel must pass focused Lean and catalogue checks before integration.
Use separate staging directories and Wip modules and leave shared inputs to
the coordinator.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
