# Two disjoint countable dispersion sets — a working synthesis

## 1. What would settle it?

Can a nontrivial Polish biconnected space without a dispersion point
have two disjoint closed countable dispersion sets $A,B$? A dispersion
set meets every nondegenerate connected subset. Biconnectedness means
connectedness and the absence of two disjoint nondegenerate connected
subsets. **The question remains unresolved here.** The
[CH example](../conjecture-5-ch-counterexample.md) has only totally
disconnected separable subspaces.

The [formal proof index](formal-proof-index.md) records the Lean results.
In particular, finite deletions preserve connectedness in a candidate.
The reductions below and the model calculation are informal.

**We can assume both cores are closed discrete.** The
[graph refinement](two-core-discrete-graph.md) makes their union
closed discrete on the same points while preserving exactly the
connected subsets and the topology off the union. Thus the
accumulation structure of the original cores can be set aside.
Even two disjoint [scattered dispersion sets](two-core-scattered.md)
suffice. This covers the [single real function case](two-core-single-height.md)
where all fibres are totally disconnected and only countably many
are uncountable. More generally [scattered descent](two-core-scattered-descent.md)
shows that any candidate with uncountably many pairwise disjoint
countable dispersion sets would yield a positive answer after a
change of topology preserving every connected subset.

**One sufficient lemma to aim for.** In a nontrivial Polish space
with two disjoint closed discrete dispersion sets and connected after every
finite deletion, find a nondegenerate connected Polish subspace $W$
and two disjoint countable subsets of $W$ each meeting every
countable closed separator of $W$.

This is an unproved target, possibly stronger than necessary. It is
enough to work locally on one $W$. Equivalently, protecting either
one of the two sets must preserve connectedness under any countable
deletion missing it. In one direction take the intersection of the
closures of the sides after deletion. They cover $W$ by density,
so the intersection separates and lies in the deletion. The other
direction follows by deleting a separator.

To finish from the lemma, extend the two sets disjointly so each
meets every uncountable closed set, choosing two fresh points at
each step. Every uncountable closed Polish set has size continuum
and there are at most continuum many steps. The extensions are
dense, and a separation of either would give a closed separator
missing it, impossible at either cardinality. This is the
[Bernstein argument](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L831).
The two extensions would contradict biconnectedness. A countable
list of infinite sets, one contained in each countable closed
separator, would suffice by a fresh-point colouring.

**The gap.** The [original splitting proof](two-core-separators.md)
produces infinitely many disjoint separators. The
[trace diagonal](two-core-traces.md) gives a countable witness list
for the trace on a core of the closure of **one** clopen side.
A separator uses the **intersection** of the two closures. A witness
in each side separately can miss that intersection entirely.
Even success for cuts contained in $A$ would leave cuts elsewhere.
The [infinite-subspace example](research-account.md#the-algebraic-route-and-its-obstructions)
explains why additivity alone cannot justify a splitting argument.

## 2. Which constraints matter for a construction?

Call a subset thin for an embedding into Cantor space if its image
has countable closure. The current divide concerns a test on one
core in a closed subcandidate, allowing up to two punctures.

* **Some embedding makes every separator in that core nonthin.**
  Equivalently deleting any thin subset leaves the space connected.
  This does not produce two colours, since both colours can have
  uncountable image closure. If no refinement keeps these deletions
  free of dispersion points, the [exceptional point argument](two-core-persistent-point.md)
  gives one point outside the core. Its puncture has infinitely
  many disjoint closed dispersion sets in each core. In particular
  under a finite bound on disjoint countable dispersion sets across
  subcandidates the test can be strengthened to preserve candidacy.
  That bound also forces a [non-P-point ultrafilter](two-core-finite-packing.md)
  on a countable dispersion set after restriction.
* **Neither core admits the test in any such subcandidate.**
  After removing at most two [centres](two-core-centres.md), every
  nondegenerate connected subset survives [compact countable deletions](two-core-compact-traces.md).
  The [grid](two-core-grid.md) also applies, with its own possible
  punctures. A connected set at its first column stage meets
  infinitely many columns of each colour, and within each visited
  column it meets infinitely many rows of each colour. Choosing
  one row colour independently per column still gives a dispersion
  set. These are constraints on connected subsets. They do not
  say the selected cells meet every separator.

**What independence adds.** The raw finite-prescription assertion
for uncountably many colourings costs nothing once every connected
trace sees all natural numbers. In fact the same warning applies
to restricting to a later atom if regrouping is allowed. Index the
colourings by distinct binary sequences. Use the natural numbers
to enumerate, with repetitions, all tables from binary strings of
a finite length to pairs of natural numbers. Evaluate the table
of the old colour on the prefix of the index. The pair specifies
an atom and its first entry is the new colour. Any finite list of
pair prescriptions occurs, by choosing a length distinguishing
the indices. Fixing a later atom still permits every earlier finite
prescription, even with infinitely many distinct earlier atoms per
colour. If the old colour is continuous off the core on a stage,
these regrouped atoms are clopen there too.

The extra control in the [schedule proof](two-core-grid.md#repeating-one-core-without-further-punctures)
is that the **actual open differences** giving the atoms can be
chosen with boundaries thin for all earlier tree tests, also for
additional countably many continuous labellings specified before
each choice. This controls relatively open parts of connected sets
via their boundaries. The table argument supplies no such control.
For example, let a countable discrete boundary have infinitely many
points for each pair of old colours. At each point attach a convergent
sequence alternating those two colours. The colours are continuous
off the boundary. Choose pairwise disjoint Cantor cylinders, one for each pair.
Inside each cylinder choose disjoint finite sets converging in
Hausdorff distance to a nowhere dense Cantor set and missing it.
Label the boundary points for that pair bijectively by their union.
This embeds the discrete boundary since the only accumulation
points within the cylinder belong to the omitted set. Every nontrivial
regrouping then has uncountable boundary image closure, by taking
a pair it separates. This toy space tests the inference only.

**Next construction test.** The [two-copy shift](two-core-shift.md)
achieves two closed discrete dispersion sets and finite-deletion
connectedness. Two disjoint sets independently protect connectedness,
so the sufficient lemma applies to this model. In the more general
homeomorphism model every surviving obstruction to this proof is concentrated on fixed ports.
The [carrier construction](two-core-carrier-shift.md) shows that
these ports can encode the separators contained in any countable
subset of a connected Polish space. Thus solving the sufficient
lemma with $W=X$ would split every such family on every carrier
connected after finite deletions. A carrier on which every pair
of nondegenerate connected sets meets on the marked set would
instead yield a counterexample, provided it survives finite deletions.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
