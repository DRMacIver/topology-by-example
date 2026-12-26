# Closed discrete kernels in subspaces of Corson compacta

For each assignment of open neighbourhoods N(y) to points of such a subspace Y,
there is a closed discrete set D such that N[D], the union of N(d) over d ∈ D,
equals Y. This is the D-space property of van Douwen. For an embedding in a
Corson compactum it is proved in [CorsonKernel](../../lean/TopologyByExample/Theorems/Subspaces/CorsonKernel.lean).
In particular a subspace of countable extent is Lindelöf. Given an open cover,
choose each neighbourhood from that cover and use countability of the kernel.

## Neighbourhood tests

Let Y embed in the compact K ⊆ ℝ^Γ with
countable supports. Fix an open neighbourhood assignment N on Y. At each y
choose finite rational open-interval tests on coordinates, with intersection
a neighbourhood of y contained in N(y). Partition the tests into a positive
profile Pᵧ (intervals omitting zero) and a finite set Gᵧ of remaining tests
(intervals containing zero). All points z with profile Pᵧ satisfy those
positive tests. For each point d, only countably many positive profiles can
hold at d, since all coordinates involved lie in its countable support.

Call a set D sticky for this proof if, whenever a positive profile Pᵧ holds at some d ∈ D,
the point y is covered by N[D]. Consequently closure D ⊆ N[D], since the
positive profile of any point in closure D defines an open neighbourhood
meeting D. Consider the closed discrete sticky sets ordered by extension,
requiring D ⊆ E and (E ∖ D) ∩ N[D] = ∅. This is transitive. Every chain
has an upper bound, its union U. Stickiness is preserved. If x ∈ closure A
for A ⊆ U, choose d ∈ U with x ∈ N(d) using stickiness. A chain member D
containing d satisfies U ∩ N(d) ⊆ D by comparability and the extension rule.
Thus x ∈ closure (A ∩ D) ⊆ A, since A ∩ D is closed. This checks that U is
closed discrete.

## Extending the selected set

To extend a noncovering sticky closed discrete set D, pick any point d₀
outside N[D]. Add it as stage zero. At every finite stage, add only a
finite batch of points missed by all previous neighbourhoods including N[D].
Each point d added creates one demand for each positive profile P true at d,
requiring coverage of the targets y with Pᵧ = P. Demands are countably many
per stage. Process each at a finite later stage by enumerating that countable
family and scheduling demand j created at stage i at stage 1 + pair(i,j).

A general demand consists of a target set A with common positive profile
and a finite set Hᵧ ⊆ Gᵧ for each y ∈ A, such that every point of A satisfies
each test in Gᵧ ∖ Hᵧ. Initially Hᵧ = Gᵧ. At processing time restrict A to the
as-yet-uncovered part B. For y ∈ B let Vᵧ be the open subset of K satisfying
Hᵧ. If these sets cover K, pick finitely many such y whose Vᵧ still cover K.
Add all of these y in one batch. They jointly cover B by their N(y), since
points of B satisfy the common positive profile and the tests already removed.
No disjointness within this finite batch is needed.

Otherwise choose a ∈ K outside all Vᵧ. Each y ∈ B has a test t ∈ Hᵧ failing
at a, so its coordinate belongs to the countable support of a. There are
only countably many choices of such t, using rational endpoints. Create
a child demand for each t, with target set {y ∈ B | t ∈ Hᵧ} and with t removed
from Hᵧ. All points of that target set satisfy t. No point need be added
at this step. Children are scheduled like all other demands. For any fixed
still-uncovered target y, an unsatisfied demand creates a child containing
y with strictly fewer remaining tests. Hence every target is eventually
covered in finitely many steps. This avoids a uniform bound on the lengths.

Let E be D together with all finite batches. It is sticky by this coverage
property, and extends D. For any A ⊆ E and x ∈ closure A, choose d ∈ E with
x ∈ N(d) by stickiness. The set E ∩ N(d) is contained in D together with
the finitely many batches up to and including the batch where d was added.
Every subset of this latter set is closed by closed discreteness of D and T₁.
As before x ∈ A. This proves E closed discrete, giving a strict extension
whenever N[D] is not all of Y. Zorn’s lemma therefore yields the required kernel.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
