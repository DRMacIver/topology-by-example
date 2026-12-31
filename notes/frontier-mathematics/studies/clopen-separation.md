# Clopen separation of zero sets

[Longer arguments](README.md) · [Earlier notes on F011](../arguments/dimension.md#f011)

**Proposed construction.** An induction on supports keeps old coordinates fixed while separating prescribed sets by clopens.

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md)

**Excluded**  [Has a nonempty compact set of countable character](../../../content/properties/has-compact-set-of-countable-character.md) · [Strongly zero-dimensional](../../../content/properties/strongly-zero-dimensional.md)

## Review of the argument

The most delicate full proposal. I checked the support induction, including why one may strengthen the earlier part of a prescription while leaving the later bits fixed. The zero default outside the permitted open set matters. The cofinal scheduling uses the size of the underlying set to capture all the final open sets required for a single request. In the graph argument the P-space property makes countably many local decisions simultaneously constant. The closed interval buffer in the last separation step protects the opposite side. I found no definite gap, though this construction merits a second detailed review.

## Working argument

**Yes, in ZFC.** We construct a graph over a Hausdorff space in which countable intersections of open sets are open (a P-space). The graph is dense over every open part of the base. The key is to give the base enough clopen sets to deal with the exceptional points where vertical closures change.

Write $I=[0,1]$. We first construct a nonempty Baire Hausdorff P-space $D$ and a function $f:D\to I$ with the following properties.

1. Every nonempty open subset of $D$ maps onto $I$.
2. If $E$ is nowhere dense, $h:E\to\mathbb N$ is arbitrary and $U_n$ are open with $h^{-1}(n)\subset U_n$, there are pairwise disjoint clopen sets $C_n$ satisfying
   $h^{-1}(n)\subset C_n\subset U_n$.

##### The construction of the base

Let $\kappa=2^{\aleph_0}$ and $\lambda=2^\kappa$, viewed as initial ordinals. As a set take $D$ to be the countably supported binary functions on $\kappa$, of cardinality $\kappa$. Start with the original binary coordinates. We also prepare raw coordinates $r_i:D\to\mathbb N$ for $i<\lambda$, and $f$, so that every countable prescription on distinct original and raw coordinates is realized at a point of any prescribed color $t\in I$ (color means value of $f$).

Indeed, there is a family of at most $\kappa$ vectors in $\mathbb N^\lambda$ realizing every countable prescription. Identify the indices with distinct subsets $S_i$ of $\kappa$. For countable $T\subset\kappa$ and a countable partial function $g:\mathcal P(T)\rightharpoonup\mathbb N$, take the vector with entries $g(T\cap S_i)$, defaulting to zero. For any countable list of indices, one witness per pair suffices to distinguish their traces on some such $T$. The count follows from $\kappa^{\aleph_0}=\kappa$. Enumerate all triples consisting of a countable original prescription, a vector from this family and a color. There are $\kappa$ triples. For each in turn choose a fresh point satisfying the original prescription (there are $\kappa$ choices), and give it that vector and color. Fill unused points arbitrarily.

Replace the raw coordinates in order by actual discrete coordinates $a_i$. At stage $i$ the topology $\tau_i$ has as base all countable prescriptions on original coordinates and $a_j$ for $j<i$. Use the same definition at limits, including $\lambda$. These are Hausdorff P-space topologies with clopen bases. The permitted operations are as follows.

* Use $a_i=r_i$ except on a $\tau_i$-nowhere dense set $E_i$, where arbitrary values may be assigned.
* For $V_i\in\tau_i$, use $a_i=r_i$ on $V_i$ and $a_i=0$ outside it, again allowing arbitrary changes on a $\tau_i$-nowhere dense $E_i$, provided $a_i$ is still zero outside $V_i$.

The first operation is the second with $V_i=D$.

Here is the verification that these operations preserve the requisite density, including at limits. Call a countable prescription supported if for each specified $a_j$ with nonzero value its restriction to the coordinates preceding $j$ (including the originals) has realization set contained in $V_j$. Any prescription realized by $x$ can be enlarged to a supported one realized by $x$. For every nonzero entry add a basic neighborhood of $x$ witnessing membership in $V_j$, and repeat countably many rounds. The union works. Unions of increasing sequences of supported prescriptions are supported as well.

By induction on $\alpha\le\lambda$, every supported prescription in $\tau_\alpha$ is realized in every color. The initial case was arranged above. Given a supported prescription $p$, enlarge it so as to avoid $E_i$ for every index $i$ mentioned, including newly added indices. To treat one index $i$, the part preceding $i$ is supported and hence has nonempty open realization set by induction at $i<\alpha$. Within that set choose a nonempty basic open set missing $E_i$, retaining the earlier prescription and enlarging it to a supported one around a point there. Put this extension back together with the untouched entries at and after $i$. Support is preserved because earlier requirements have only been strengthened. Treat the countably many current indices successively, taking unions at limits, and repeat in countably many rounds to include all added indices. Denote the union by $q$.

Now realize $q$ in the desired color using the **raw** coordinates with the prescribed values. By transfinite induction on its mentioned indices the point realizes the actual prescription too. At index $i$ it already satisfies the earlier conditions ensuring it misses $E_i$. For a nonzero entry support ensures membership in $V_i$, and a raw zero gives zero whether inside or outside $V_i$. This proves the induction.

Consequently property 1 holds. Also every $\tau_\alpha$ is Baire. Starting inside any nonempty basic open set with a supported prescription, successively enlarge it to supported prescriptions inside each of a given sequence of dense open sets, choosing a point at each step. The union has a realization by the result just proved.

For property 2, schedule all triples $(E,h,(U_n)_n)$ of subsets and functions as in that property, ignoring topology at the scheduling step. There are at most $\lambda$ triples. Schedule each cofinally often in $\lambda$ blocks of order type $\omega$ (partition the block indices into $\lambda$ sets of cardinality $\lambda$). At a block start $i$, if the hypotheses hold in $\tau_i$, use the first operation with $E_i=E$ to make $a_i|E=h$. For each $n$, at a separate subsequent index in this block use the second operation with
$$
V=U_n\cap\{a_i=n\},\qquad E'=h^{-1}(n),
$$
assigning value one on $E'$. Take $C_n$ to be the set where this new coordinate equals one. The exceptional set remains nowhere dense during this block for the following reason.

In fact any $\tau_i$-nowhere dense set remains nowhere dense at every later stage. Given a nonempty later basic open set, support its prescription around a point and extend the part before $i$ to miss the set, exactly as in the induction above. Recombine and apply realizability. This also justifies the subsequent operations in the block. At unused indices take unchanged raw coordinates.

Finally every open set in $\tau_\lambda$ is open at some earlier stage, since one basic neighborhood per point uses altogether at most $\kappa$ indices and $\operatorname{cf}(2^\kappa)>\kappa$ by König's theorem. For a final nowhere dense $E$, the open dense complement of its final closure is therefore open at some earlier stage and dense there as well. Thus $E$ is already nowhere dense at that stage. All the $U_n$ are available together at some later block, proving property 2.

##### The graph

Take $X=\{(d,f(d)):d\in D\}\subset D\times I$ with the subspace topology. It is Hausdorff. Projection to $D$ is continuous and injective, so countable subsets are closed by the Hausdorff P-space property. There are no isolated points by property 1, since every basic neighborhood allows a nondegenerate interval of colors.

For any $A\subset X$ let
$$
F_A(d)=\{t:(d,t)\in\overline A^{D\times I}\}.
$$
For any two sets $A,B$, there is a dense open $G\subset D$ on which both closed-set-valued functions are locally constant. Indeed for each member $J$ of a countable open base of $I$ take the closure in $D$ of the projection of $A\cap(D\times J)$, and likewise for $B$. Remove the boundaries of these countably many closed sets. The remainder is dense by Baire and open by the P-space property. Near each remaining point the membership decisions for all these sets are simultaneously constant, again by the P-space property. These decisions determine $F_A(d)$, since $t$ belongs precisely when all the tests for $J\ni t$ are positive.

Suppose $A,B$ are separated in $X$, meaning each misses the other's closure. On the graph over $G$, use the disjoint open sets defined by
$$
\operatorname{dist}(t,F_A(d))<\operatorname{dist}(t,F_B(d))
\quad\text{and the reverse strict inequality},
$$
with distance to the empty set taken as two. These are open by local constancy and contain the corresponding parts of $A,B$.

For the remaining points of $A\cup B$ let $E$ be their projection, a nowhere dense subset of $D\setminus G$. For each projected point choose a basic rectangle about its graph point whose trace misses the opposite set. Label the point by the side ($A$ or $B$) and the basic interval $J$ of this rectangle. These are countably many labels. For each label let $U_n$ be the union of the chosen horizontal open sets of that label. Then $U_n\times J$ still misses the opposite set. Apply property 2 and take the graph traces of $C_n\times J$ on their respective sides. The only additional care needed is to keep the earlier distance neighborhoods from conflicting with these traces. For this, in the construction of property 2 the sets $C_n$ lie inside the fibers $\{a_i=n\}$ of a single continuous discrete coordinate. Hence their union is clopen (the complement is the union of the open differences in the fibers).

On each clopen piece $C_n$ with label on side $A$, use the rectangle trace for $A$, together with the earlier distance neighborhood for $A$ over $G$. For $B$ use its earlier distance neighborhood over $G$ restricted to the complement of the **closed** interval $\overline J$. To ensure coverage, at the choice of labels above choose $J$ with closure inside the original rectangle's interval, retaining the original horizontal open set. Then $U_n\times\overline J$ misses $B$. Interchange sides for a $B$ label. On the clopen complement of the union use the earlier neighborhoods over $G$ alone. These choices give disjoint open neighborhoods of $A,B$ in $X$, proving complete normality.

The fibers of the continuous second projection at zero and one are disjoint zero sets. If a clopen set $A$ separated them, put $B=X\setminus A$, with the zero fiber in $A$. Choose a nonempty open part of $G$ where $F_A,F_B$ are constant. Their constant closed values cover $I$ by density of the graph, and contain zero and one respectively by property 1. Connectedness of $I$ gives a common value $t$. By property 1 some graph point over that open part has color $t$, so it belongs to both relative closures, a contradiction.

Lastly every compact subset is finite, since otherwise it contains a countably infinite closed discrete subspace, which would be compact. If a nonempty finite set had a countable neighborhood base, any one of its points would have a countable local base by intersecting those neighborhoods with a fixed open neighborhood of the point whose closure misses the other finitely many points (use Hausdorffness). Indeed an open neighborhood of the point together with the complement of that fixed closure covers the finite set. A nonisolated point with a countable local base lies in the closure of a countable set missing it, by picking a different point in each basic neighborhood. This contradicts closedness of countable sets, completing all four checks.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
