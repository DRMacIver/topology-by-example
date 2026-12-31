# Choice of ultrafilters for the countable layer

## TBE-OP-11195. Informal model argument

The [formal equivalence](../../../lean/TopologyByExample/OpenProblems/Resolved/TreePiWeights.lean)
reduces the model question exactly to ℵ₁ < 𝔠, 𝔡 = ℵ₁ and the existence of a
countably infinite sequence of pairwise Rudin–Keisler incomparable ultrafilters
on ℕ with bases of size at most ℵ₁. The [topological arguments](../../../lean/TopologyByExample/Spaces/TreePiWeights)
are in ZFC. In particular, one assignment always has π-weight 𝔠.
The joint hypotheses are [certified consistent](../../../lean/TopologyByExample/OpenProblems/Resolved/SmallIncomparables/Bridge.lean)
by a short mixed Hechler and Mathias iteration. The Sacks-model argument below is a separate informal route.

Let D be the countable alphabet of KannanUltrafilters.
A valid assignment gives a nonprincipal ultrafilter u_x to each node x
in the tree of finite sequences in D, extending the row filter, with
distinct nodes Rudin–Keisler incomparable. To agree literally with the
repository allow the assignment to all pairs (integer, node) and use
the layer at zero. The row filter requires cofinitely many of the
tag-zero letters in every sufficiently late row. A set U is open iff
for every x in U, the letters d with d::x in U form a member of u_x.

Can two valid choices give different π-weights? More sharply, formalise
the consistency of choices in the same universe with π-weights ℵ₁ and 𝔠
respectively, with ℵ₁ < 𝔠. CH precludes this strict inequality. The Sacks-model
argument below gives an informal consistency proof. The question quantifies over the full assignments of ultrafilters on
integer and node pairs. A model with two such assignments need not
determine which value a fixed choice operator supplies.

## Uniform lower bound

Let B be a π-base. Every nonempty open U has a node at every sufficiently
large finite depth, by following one child at a time. Let g_U(n) record
the row of a child lying in U of a node in U at depth n when such a node
exists, and zero otherwise. For a function f on the naturals consider the set of all
nodes whose every edge from a parent at depth n has row greater than
f(n). It contains the root and is open since each row tail belongs to
every u_x. Some U in B lies inside this set, so g_U dominates f eventually.
Thus 𝔡 ≤ πw ≤ w ≤ 𝔠. On the countable layer πχ = πw and χ = w. Any space
with that layer open and dense has the same π-weight, by restriction
and by taking images of a π-base. In the two RigidTreeAttachment examples
the layer is still a countable dense set, so πχ = πw there too.

## A choice with large π-weight (ZFC)

Use the independent family of continuum many binary tests on the alphabet
from Kannan.rows_reserve. Split it into two disjoint families of size 𝔠.
Write A_α, α < 𝔠, for the positive sets of the first family. Strengthen
the initial row filter by all A_α and by the complements of all intersections
of countably infinitely many distinct A_α. This is a proper filter and the
second family remains independent modulo it: for finitely many requested
complements, choose a single index from each infinite list outside the
finitely many positive requirements, prescribe zero at those indices,
and use the independent finite traces. Repeat the construction of
Kannan.exists_incomparable on this filter using only the second half,
reindexed by the original bit set. The preservation argument uses only
the initial independent family modulo the filter, not any further
geometry of the rows. Every resulting ultrafilter has all A_α and
none contains the intersection over infinitely many α.

For each α take the nonempty open set U_α of nodes whose every letter
belongs to A_α. Any π-basic set B contained in U_α has a node in it
with u_x-many immediate children still in B. If B refined infinitely
many U_α then this set of children would contradict the filter conditions.
Thus each B refines only finitely many, giving πw = 𝔠. This argument
is motivated by the independent-family construction of Tukey-top
ultrafilters. See Dobrinen–Todorčević, Tukey types of ultrafilters,
Theorem 17 (Isbell) and the preceding definition, p. 7 of
https://cs.du.edu/~ndobrine/ijm_DobrinenTodorcevic_revision2.pdf .
The simultaneous RK-incomparability and tree calculation above are
separate arguments.

## A choice with small π-weight in the same Sacks model

Start in CH with countably many pairwise RK-incomparable selective
ultrafilters p_i. For completeness, form one mod-finite decreasing tower
of infinite subsets of ℕ per i through ω₁ stages. Handle all subset-decision
tasks by taking an infinite homogeneous side, each map ℕ→ℕ by thinning
to a constant or injective restriction, and each triple (i,j,f), i≠j,
by thinning the current sets A_i,A_j so f[A_i] misses A_j. For the last
step either restrict to an infinite constant fibre, or first make f
injective and, when infinitely many images hit A_j, split those images
in two infinite parts. At countable limits use diagonal pseudointersections.
Take filters generated with the cofinite sets. This gives the required
selectivity and incomparability. In particular they have no common
nonprincipal RK image, since every nonprincipal RK image of a selective
ultrafilter projects back by inverting on a large injective restriction.

In the countable support ℵ₂-stage iteration of Sacks forcing these ground
filters generate P-points, the extension is ω^ω-bounding and cardinal
preserving, and 𝔡 = ℵ₁ < 𝔠 = ℵ₂. For single-step P-point preservation
see Geschke–Quickert, On Sacks forcing and the Sacks property,
Lemma 29 (PDF page 22), and for the model and bounding see their
§7, PDF pp. 42–43 and p. 28 (the Sacks property implies bounding),
https://www.math.uni-hamburg.de/home/geschke/papers/OnSacks_main.pdf .
At limit stages apply Blass–Shelah, There may be simple Pℵ₁- and Pℵ₂-points
and the Rudin–Keisler ordering may be downward directed, Theorem 4.1,
p. 228, https://shelah.logic.at/files/95868/242.pdf#page=16 .

These P-points remain RK-incomparable. Indeed if f in the extension
maps p_i to p_j, pass to a p_i-large A on which f is finite-to-one
by the P-point property and nonprincipality of p_j. Bound f(n) and
max({n∈A : f(n)=m}∪{0}), as functions of n and m, by a common increasing
ground-model function g. Bounding first gives eventual
domination. Increase finitely many values and take increasing maxima to
obtain pointwise domination. Partition ℕ in the ground model into successive
finite intervals with a_{k+1} > g(a_k), starting at a_0=0. For n∈A,
the indices of the intervals containing n and f(n) differ by at most
one. On some p_i-large subset the offset is constant. The interval index
map on p_j and the shifted interval index map on p_i (with a harmless
adjustment at zero) are ground-model finite-to-one maps giving equal
images in the extension. Restricted to ground sets, this contradicts
absence of a common nonprincipal RK image in the ground model.

On the tag-zero part of D identify a letter with a pair (row, auxiliary
natural), and take u_i = p_i ⊗ p_i with the first p_i on the rows.
These extend the row filter. If a map took u_i to u_j, projection to the
row would map p_i ⊗ p_i to p_j. For a proposed map to ℕ, write q_n for
the image of the inner p_i on row n. Either p_i-many q_n are principal,
in which case their values give a map taking p_i to p_j, or p_i-many
are nonprincipal. In the latter case no q_n equals p_j by the previously
proved incomparability. Take one member of p_j missing from each such
q_n, and a p_j-pseudointersection. It still misses each nonprincipal
q_n, so the outer ultrafilter limit cannot be p_j, a contradiction.

Each p_i has a ground-model base of size ℵ₁. For any countable sequence
of p_i-members, there is a *common* basic set included modulo finite
differences in each, since p_i is a P-point. Thus p_i ⊗ p_i has a base
of size ℵ₁: choose an outer basic set, a common inner basic set, and on
each row delete an initial segment of the latter according to a function
from a pointwise dominating family of size ℵ₁ (finite corrections to an
eventually dominating family suffice). For the tree topology one still
needs a simultaneous choice of basic sets at every node. Enumerate a
base in each p_i by ω₁. A countable list of choices from all the bases
is bounded by a countable ordinal γ. For each γ, fix in each p_i a common
basic pseudointersection of the first γ sets. Apply the same initial-segment
correction to the outer and inner choices at all nodes simultaneously,
using one pointwise dominating function on the countable set of all
nodes and all (node, row) pairs. Thus ℵ₁ many sequences of child sets
suffice to refine any simultaneous choice of u_x-members. Given a node
inside an open set, retain only descendants reached by these prescribed
child sets. These rooted subtrees form a basis, so w = πw = ℵ₁.

## Literature check

Checked Vaughan, Two spaces homeomorphic to Seq(p), Comment. Math.
Univ. Carolin. 42 (2001), 209–218,
https://www.emis.de/ft/27665 for the
tree construction, and searched for Seq(p), ultrafilter trees,
π-weight and π-character. No value for this precise varying-ultrafilter
question was located. The other checked sources above supply component
results, not a cited resolution of the complete formulation.

Written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
The formalisation update was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
