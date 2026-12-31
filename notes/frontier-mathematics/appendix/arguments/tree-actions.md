# Closed subgroups of the centralizer of a minimal Cantor system

[Further arguments](../README.md) · Informal working notes

An early symmetry question asked for the whole automorphism group of the trivalent tree as a closed subgroup of the centralizer of a minimal Cantor homeomorphism, with its ordinary permutation topology. I get an affirmative answer. The argument seems to apply to a much wider class.

**Informal statement.** A locally compact Hausdorff group can occur as a closed topological subgroup of such a centralizer precisely if it is second countable and totally disconnected.

Necessity follows from the automorphism group of the Cantor set. Its action on the countable Boolean algebra of clopens is faithful, with the pointwise topology corresponding to uniform convergence. For the latter, a finite clopen partition of small mesh detects uniform smallness of an element near the identity, and a sufficiently small perturbation preserves each cell of a given finite clopen partition.

## A set of coordinates

For the sufficiency direction, let $G$ have the two stated properties. Take a decreasing sequence of compact open subgroups $U_j$ forming an identity basis, by van Dantzig's theorem and second countability. Let $V$ be the disjoint union, indexed by the positive integers, of $G/U_j$. Each coset set is countable by second countability and openness. The action of $G$ on this countably infinite discrete set is faithful, has compact open point stabilizers, and its permutation topology is the given topology. Repetitions of a subgroup cause no difficulty.

The image is closed in the permutation group. If permutations from $G$ converge to a permutation, the images of one point eventually agree. The tail of the sequence is thus in a translate of a compact stabilizer. Compactness gives the claim. For the particular trivalent tree one can just take the tree vertex set, with stabilizers compact by restriction to the nested finite balls. The group is closed since it preserves adjacency in both directions.

We construct a closed, nonempty

$$
X\subset\{0,1\}^{V\times\mathbb Z}
$$

invariant under the vertical shift $T$ and all the horizontal permutations from $G$, with $T$ minimal. Every assignment on $V\times\{0\}$ will occur. The horizontal action will therefore remember the group topology. We do not require a single vertical column to determine the whole array.

## Horizontal gluing and vertical recurrence

Call a symmetric relation on $V$ bounded if the number of neighbours of a vertex has a finite uniform bound. Only $G$-invariant reflexive bounded relations will be used. Any fixed finite composition of them has bounded degree. Say two sets are separated for such a relation if no pair across them belongs to the relation.

At stage $j$ use a nonempty compact $G$-invariant family $B_j$ of whole horizontal slabs of height $L_j$, with the following gluing property for a relation $D_j$. Given two $D_j$-separated sets of columns and a slab prescribed on each by restricting a member of $B_j$, some member realizes both prescriptions. Any collection of pairwise separated prescriptions can then be realized at once, by finite induction followed by compactness. Start at height one with every binary row allowed and the diagonal relation.

Fix an increasing exhaustion of $V$ by nonempty finite sets $F_j$. Put $\mathcal A_j=\{gF_j:g\in G\}$, counting each translate just once. Each vertex is in at most a fixed finite number of these sets. Indeed, for any $u\in F_j$, all the images of $F_j$ by elements taking $u$ to a fixed $v$, if any, are the images of the finite orbit of $F_j$ under the stabilizer of $u$, followed by one fixed permutation. That orbit is finite by compactness and discreteness. Sum over the finitely many $u$. Let $R_j$ relate any two points in a common member of $\mathcal A_j$, and include the diagonal. It is bounded.

Make one task for every pair $(A,w)$ where $A\in\mathcal A_j$ and $w$ is **any** possible restriction to $A$ of two successive slabs from $B_j$, chosen independently. Two distinct tasks conflict if their sets of columns fail to be $D_j$-separated. This graph of tasks has finite maximum degree, using the incidence bound, the bounded degree of $D_j$ and the uniform finite bound on the number of patterns on one translate. Choose $q_j$ strictly larger than the maximum degree. Even an arbitrary proper partial colouring by $q_j$ colours can be extended greedily to all tasks. The task set is countable.

Form $B_{j+1}$ by taking one unrestricted initial member of $B_j$ followed by $q_j$ slots, each containing a pair of members of $B_j$. Require existence of a proper colouring of the tasks such that each task's pattern appears at its specified columns in the slot of its colour. With that requirement take all such concatenations. The new height is $(1+2q_j)L_j$. This family is invariant and compact. For compactness retain the witnessing colours as extra coordinates, impose all the closed conditions and then project. It is nonempty since within any colour the tasks have pairwise separated supports, so can be realized by gluing in each of the two old slabs separately. The first slab remains free.

I claim it has the gluing property with

$$
D_{j+1}= D_j R_j D_j R_j D_j
$$

where juxtaposition means relational composition. Suppose we have two sets $P,Q$ separated for this new relation and two witnessing concatenations including colourings. Retain from the first colouring the colour of each task whose columns are $D_j$-near $P$, meaning some column is related to some point of $P$. Retain the analogous colours near $Q$ from the second. No task can occur in both prescriptions and no tasks from opposite prescriptions can conflict. Either event would give a chain in $D_j R_j D_j R_j D_j$ from $P$ to $Q$. Extend this proper partial colouring.

In each slot, prescribe from the first witness the whole restriction to $P$ together with the supports of its retained tasks in that slot, and do the same for $Q$ from the second witness. The two enlarged sets are $D_j$-separated by the same five-step test. Every additional task in the slot is separated from both original sets by the choice of retained tasks, and from the other task supports by proper colouring. Apply gluing in each of the two old slabs to fulfill all requirements. The initial free slab needs only the two original restrictions. This proves the induction.

## Taking the limit and checking the topology

Let $X_j$ be the set of bi-infinite vertical concatenations of $B_j$ slabs with arbitrary common phase. These sets are compact by a finite union of continuous images of compact products. They are nested, and invariant under both the vertical shift and $G$. Their intersection $X$ is nonempty. For a prescribed full row at time zero take a member of $B_j$ with that first row, possible by following the free initial slab through the induction. Repetition shows that every $X_j$ meets the closed row prescription. Thus so does $X$.

For $x,y\in X$, take a finite pattern in $x$. Choose $j$ so its columns lie in $F_j$ and its time span is at most $L_j$. In a decomposition at level $j$ it lies in at most two successive slabs. Their joint pattern on $F_j$ is a task, so occurs in every slab of $y$ at level $j+1$. A translate of $y$ therefore realizes the finite pattern in precisely its original position. This proves minimality. The space $X$ is an infinite zero-dimensional compact metric space. Minimality excludes isolated points, as their open singleton translates would cover $X$ and hence give a finite space. Consequently $X$ is a Cantor space.

Let $h_g$ permute the horizontal coordinates by $g$, with output at $v$ read from $g^{-1}v$. These homeomorphisms commute with $T$. Continuity into the group with the uniform topology follows from agreement on finitely many coordinates. Conversely, uniform equality of the outputs at $v$ at time zero over all inputs forces equality of $g^{-1}v$, since arbitrary rows occur. This proves faithfulness and the embedding assertion. If a sequence of the $h_g$ converges uniformly to a homeomorphism, their inverses converge uniformly as well by compactness. Consequently the permutations and their inverses stabilize pointwise and yield inverse limit permutations. By closedness on $V$ the limit comes from $G$. Uniform convergence is metrizable here, proving that the image is closed.

In fact the group generated together with $T$ is a closed copy of $\mathbb Z\times G$. Fix a column $v$. For $k>0$ and $g\in G$, choose $j$ large enough that $L_j\ge k$ and $v,g^{-1}v\in F_j$. A task on $F_j$ may prescribe two slabs in which the value at $g^{-1}v$, $k$ steps before their seam, differs from the first value at $v$ after the seam. Fix any first slab and choose the initial row of the second freely. Translating an occurrence gives $x$ such that $T^k x$ and $h_g x$ differ at $(v,0)$. For negative $k$ choose the free row on the later side of the seam at $g^{-1}v$. Hence no element $T^k h_g$ with $k\ne0$ preserves the clopen test at that single coordinate on all inputs. The subgroup of horizontal permutations is open in the combined group, and for any sequence converging in the homeomorphism group the exponents are eventually constant by applying the same test to pairwise differences. This proves the claim. Constraining the **entire** centralizer to this subgroup would need a further argument.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
