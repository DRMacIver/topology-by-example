# Compact covers and the γ-property

[Longer arguments](README.md) · [Earlier notes on F020](../arguments/game.md#f020)

**Conditional on CH.** A common cutoff for each finite tuple handles the tail. A divergent sum obstructs a γ-subcover.

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [k-Menger](../../../content/properties/k-menger.md) · [Shrinking](../../../content/properties/shrinking.md)

**Excluded**  [Gerlits–Nagy γ property](../../../content/properties/gamma-space.md)

## Review of the argument

The branch recursion uses CH to fit all preceding requirements into countable lists. A common cutoff for a finite tuple gives coverage on the tail, and the inductive argument handles exceptional slices. The harmonic-sum bound is used both to get an omega-cover and to prevent a gamma-subcover.

## Working argument

### Conditional positive solution

I obtain an example assuming CH. Thus a ZFC impossibility proof would contradict the consistency of ZFC. I have not eliminated CH.

Use positive integers for indices. Enumerate all nonempty finite sets of positive integers as distinct labels $F_i$, one for each positive integer $i$. Fix a free ultrafilter $p$ on the indices containing all the sets
$$
\{i:\textstyle\sum_{m\in F_i}1/m<\epsilon\},\qquad
\{i:F_i\cap S\ne\varnothing\}
$$
for $\epsilon>0$ and infinite $S\subseteq\mathbb N$. For the finite intersection property choose one sufficiently large element from each of finitely many prescribed infinite sets.

#### The underlying topology

Let $T$ be the tree of strictly increasing finite strings of positive integers, including the empty string. Write $si$ for a one-step extension. Give $T$ the topology in which $U$ is open exactly when each $s\in U$ has $\{i:si\in U\}\in p$. Invalid extensions are ignored. A set is clopen precisely when membership of each node agrees with membership of its successors on a $p$-large set. The cones of extensions of individual strings are clopen. Each open neighborhood of a node contains a clopen neighborhood formed by retaining that node and recursively all its immediate successors lying in the open set, continuing only from retained nodes. The complement is open since an excluded node has at most one immediate successor entering this subtree.

In fact the closure of an open $U$ is open. Starting with $U$, repeatedly adjoin nodes with a $p$-large set of successors already present, taking unions at limits until stable. Each stage is open and contained in the closure, and the stable set has open complement by the ultrafilter property.

Select branches $b_\alpha$ for $\alpha<\omega_1$ as below. Form $X$ from $T$ by adding a point for each distinct selected branch. Fix a free ultrafilter $r$ on the lengths. For every clopen $C\subseteq T$ put
$$
C^*= C\cup\{b:\{k:b\upharpoonright k\in C\}\in r\}.
$$
These sets form a clopen base since the operation preserves finite Boolean operations. Cones distinguish different points, and $T$ is dense. For every open $V\subseteq X$, taking $C=\overline{V\cap T}^{\,T}$ gives $\overline V^{\,X}=C^*$ by density and clopenness. Thus $X$ is even extremally disconnected. Each branch is isolated by intersecting its countably many prefix cones, and each node by removing from its cone the countably many child cones. This proves the singleton condition.

#### Choosing branches

Under CH list all infinite sets $S_\alpha$ of positive integers and all tables $H_\alpha$ assigning a member $H_\alpha(n,s)$ of $p$ to every positive integer $n$ and node $s$, with both lists indexed by $\omega_1$. We will also choose infinite sets $D_\alpha$ of cutoffs with the finite intersection property in the stronger sense that every finite intersection is infinite.

At stage $\alpha$, list all tables through stage $\alpha$ in a sequence $H^1,H^2,\ldots$ allowing repetitions. List the finite intersections of preceding cutoff sets, including the whole set, as $A_1,A_2,\ldots$ with each repeated infinitely often. These lists exist because each initial segment is countable. At step $j\ge1$ let $s$ be the length $j-1$ prefix constructed so far. Choose $n_j\in A_j$ larger than all entries of $s$, then choose the next entry $i_j>n_j$ with
$$
F_{i_j}\cap S_\alpha\ne\varnothing,\qquad
\sum_{m\in F_{i_j}}1/m<2^{-j},\qquad
i_j\in\bigcap_{1\le h\le j}\bigcap_{1\le l\le j}H^h(n_l,s).
$$
These are finitely many $p$-large constraints. Set $b_\alpha=(i_j)_j$ and $D_\alpha=\{n_j:j\ge1\}$. The intersection requirement persists. For every $\beta\le\alpha$ and all but finitely many $n\in D_\alpha$, **every** step of this branch with next entry $i>n$ from prefix $s$ satisfies $i\in H_\beta(n,s)$. Indeed, if $H_\beta=H^h$ and $n=n_l$ with $l\ge h$, all such steps have $j\ge l$.

#### All finite powers are Menger

Use the ordinary Menger property, allowing arbitrary open covers and requiring the selected sets jointly to cover. Induct on the exponent $d$ from the trivial zeroth power. Given a sequence of open covers of $X^d$, split it into two infinite subsequences. Index the first by $n\ge1$. For each $n$ and each tuple of nodes all of whose entries are strings drawn from $\{1,\ldots,n\}$, choose one member of the $n$th cover containing the tuple and inside it a basic rectangle containing the tuple. This uses finitely many choices per cover.

Make a table $H(n,s)$ by intersecting, over all coordinate clopens $C^*$ of these finitely many rectangles for which $s\in C$, the sets $\{i:si\in C\}$. Take the whole index set for an empty intersection. This table equals some $H_\beta$. Every tuple of branches with indices $\alpha_1,\ldots,\alpha_d\ge\beta$ is covered. Choose $n$ in the intersection of their cutoff sets avoiding all finitely many exceptions for this table. Truncate each branch just before its first entry greater than $n$. The rectangle selected for that tuple of truncations contains the branch tuple, since in every coordinate the table keeps all subsequent prefixes in the corresponding clopen, hence puts the branch in its extension.

Every remaining tuple has some coordinate in the countable set of nodes and earlier branches. These countably many coordinate slices are homeomorphic to $X^{d-1}$. Allocate to each slice a separate infinite subsequence of the reserved covers and use induction on their restrictions. This finishes the proof.

In particular $X$ is Lindelöf. For any open cover choose a countable clopen refinement covering $X$, disjointify by subtracting the finitely many preceding clopens, and assign each piece to a containing original member. Each union of assigned pieces is clopen since the pieces partition $X$. This gives shrinking.

Every compact subset is finite. An infinite compact subset would have a nonisolated point with a countable neighborhood base in the subset, by the singleton condition and compactness applied to nested clopen neighborhoods with singleton intersection. It would give a sequence of distinct points converging to that point. Recursively choose a subsequence in pairwise disjoint clopens avoiding the limit, using convergence to avoid each finite union of earlier clopens. The unions for alternate terms are disjoint open sets whose closures both contain the limit, impossible since the closure of either open set is open and misses the other.

Now partition the indices of any sequence of $k$-covers into infinite blocks for the positive integers $d$. On block $d$ use the Menger property of $X^d$ on covers by $U^d$ from the given members $U$. The corresponding finite selections cover every finite subset in a single chosen member, which is exactly the required $k$-cover condition here.

#### Failure of the gamma property

Assign to a node or branch $x$ the union $B_x$ of the labels of its entries. This has finite harmonic sum by construction for branches and by finiteness for nodes. For each $m$ let $U_m=\{x:m\notin B_x\}$. On nodes this is clopen because $p$-almost every label omits $m$, and the extension to branches is exactly the displayed set since prefix membership eventually stabilizes. The sets are proper and distinct by one-entry nodes carrying singleton labels. Every finite union of the $B_x$ misses some integer by divergence of the harmonic series. Thus the $U_m$ form an omega-cover. For any infinite set of indices $S=S_\alpha$, the branch $b_\alpha$ hits $S$ with every label and each fixed integer occurs in only finitely many of its labels by the weight bound. It therefore misses infinitely many of the corresponding open sets. No infinite subfamily is a gamma-cover.

The use of CH is substantive in this proof. It makes earlier tables countable when constructing each branch, and earlier branches countable when covering exceptional coordinate slices. The argument gives relative consistency of existence, leaving unconditional existence undecided.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
