---
name: Paracompact Hausdorff scattered spaces are zero-dimensional
kind: implication
hypotheses: [paracompact, t2, scattered]
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace
---
## Statement

Every [paracompact](../properties/paracompact.md), [Hausdorff](../properties/t2.md),
[scattered](../properties/scattered.md) space is
[zero-dimensional](../properties/zero-dimensional.md).

## Proof

Call a topological space *ultranormal* if every pair of disjoint closed subsets is separated by
a clopen set (that is, given disjoint closed sets $A$ and $B$, there is a clopen set $U$ with
$A \subseteq U$ and $U \cap B = \emptyset$). Any closed subspace of an ultranormal space is
ultranormal: pushing disjoint closed subsets into the ambient space, separating them by a clopen
set and taking the intersection with the subspace yields a clopen separator in the subspace.

We show that $X$ is ultranormal. Since $X$ is [Hausdorff](../properties/t2.md), singletons are
closed, so for any point $x \in X$ and open neighbourhood $V$ of $x$, separating $\{x\}$ from
$X \setminus V$ by a clopen set produces a clopen neighbourhood of $x$ inside $V$; thus
ultranormality implies that $X$ is zero-dimensional.

*Claim 1: locally finite closed sum theorem for ultranormality.* Let $\{F_i\}_{i \in I}$ be a
locally finite cover of a space $Y$ by closed ultranormal subspaces. We show that $Y$ is
ultranormal. Let $A, B \subseteq Y$ be disjoint closed sets, and fix a well-ordering $<$ on $I$.
By transfinite recursion on $i \in I$, we construct closed subsets $C_i, D_i \subseteq F_i$ such
that $C_i \cap D_i = \emptyset$, $C_i \cup D_i = F_i$, $A \cap F_i \subseteq C_i$,
$B \cap F_i \subseteq D_i$, and for every $j < i$, both $C_j \cap F_i \subseteq C_i$ and
$D_j \cap F_i \subseteq D_i$.

At step $i$, set $A_i = A \cup \bigcup_{j < i} C_j$ and $B_i = B \cup \bigcup_{j < i} D_j$.
Because $C_j \subseteq F_j$ and $D_j \subseteq F_j$ for all $j < i$ and $\{F_j\}_{j \in I}$ is
locally finite, the families $\{C_j\}_{j < i}$ and $\{D_j\}_{j < i}$ are locally finite
families of closed sets, so their unions are closed; hence $A_i$ and $B_i$ are closed in $Y$.
Moreover $A_i$ and $B_i$ are disjoint: $A$ and $B$ are disjoint; if $x \in A \cap D_k$ for some
$k < i$, then $x \in A \cap F_k \subseteq C_k$, contradicting $C_k \cap D_k = \emptyset$;
similarly $C_j \cap B = \emptyset$; and if $x \in C_j \cap D_k$ with $j, k < i$, then $j = k$
contradicts $C_j \cap D_j = \emptyset$, $j < k$ gives $x \in C_j \cap F_k \subseteq C_k$, and
$k < j$ gives $x \in D_k \cap F_j \subseteq D_j$, both contradicting disjointness. Because $F_i$
is ultranormal, there is a clopen subset $C_i$ of $F_i$ with $A_i \cap F_i \subseteq C_i$ and
$C_i \cap B_i = \emptyset$. Setting $D_i = F_i \setminus C_i$ yields closed subsets of $F_i$,
hence of $Y$, satisfying all conditions at step $i$.

Once the recursion is complete, let $U = A \cup \bigcup_{i \in I} C_i$ and
$V = B \cup \bigcup_{i \in I} D_i$. By local finiteness of $\{F_i\}_{i \in I}$, both $U$ and
$V$ are closed in $Y$. The same check as in the recursion step shows that $U \cap V = \emptyset$,
and $U \cup V \supseteq \bigcup_{i \in I} (C_i \cup D_i) = \bigcup_{i \in I} F_i = Y$. Hence
$V = Y \setminus U$, so $U$ is clopen with $A \subseteq U$ and $U \cap B = \emptyset$.

*Claim 2: every closed subset of the locally ultranormal locus is ultranormal.* Define
$$O = \{x \in X : \text{there is an open set } U \subseteq X \text{ with } x \in U \text{ and } \overline{U} \text{ ultranormal}\}.$$
Let $C \subseteq O$ be closed in $X$. Because
[closed subspaces of paracompact spaces are paracompact](closed-subspace-paracompact.md), $C$
is paracompact. For each $x \in C$, choose an open set $U_x \subseteq X$ with $x \in U_x$ and
$\overline{U_x}$ ultranormal. The open cover $\{U_x \cap C : x \in C\}$ of $C$ has a locally
finite open refinement $\{W_j\}_{j \in J}$ covering $C$. Taking closures in $C$ yields a
locally finite closed cover $\{\overline{W_j}^C\}_{j \in J}$ of $C$. Each $W_j$ lies in
$U_x \cap C$ for some $x \in C$, so $\overline{W_j}^C$ is a closed subset of $\overline{U_x}$
and is therefore ultranormal. By Claim 1, $C$ is ultranormal.

*Claim 3: $O = X$.* Because [paracompact Hausdorff spaces are normal](paracompact-t2-implies-normal.md)
and Hausdorff spaces are T₁, $X$ is regular: every open neighbourhood of a point contains the
closure of a smaller open neighbourhood of that point. Suppose for contradiction that
$K = X \setminus O$ is nonempty. Since $X$ is scattered, $K$ has an isolated point $p \in K$,
so there is an open neighbourhood $W$ of $p$ in $X$ with $W \cap K = \{p\}$. By regularity,
choose an open set $G \subseteq X$ with $p \in G$ and $\overline{G} \subseteq W$.

We show that $\overline{G}$ is ultranormal. Let $A, B \subseteq \overline{G}$ be disjoint
closed sets. Since $A$ and $B$ are disjoint, $p$ cannot lie in both. Suppose first that
$p \notin A$. Because $A$ is closed in $X$ and $X$ is regular, there is an open set
$H \subseteq X$ with $p \in H$ and $\overline{H} \cap A = \emptyset$. Set
$C = \overline{G} \setminus H$. Then $C$ is closed in $X$, and every point $z \in C$ lies in
$W \setminus \{p\}$ and hence outside $K$, so $C \subseteq O$. By Claim 2, $C$ is ultranormal.
In $C$, the sets $A$ and $B' = (B \cup (\overline{G} \cap \overline{H})) \cap C$ are closed and
disjoint (since $A \subseteq \overline{G} \setminus \overline{H} \subseteq C$,
$A \cap B = \emptyset$, and $A \cap \overline{H} = \emptyset$). Thus there is a clopen subset
$U$ of $C$ with $A \subseteq U$ and $U \cap B' = \emptyset$.

Then $U$ is closed in $\overline{G}$, since $C$ is closed in $\overline{G}$. Moreover,
$U$ is disjoint from $\overline{G} \cap \overline{H}$ (points in $H$ lie outside $C \supseteq U$,
and points in $(\overline{G} \cap \overline{H}) \cap C$ lie in $B'$), so
$$\overline{G} \setminus U = (C \setminus U) \cup (\overline{G} \cap \overline{H}),$$
which is a union of two closed subsets of $X$ and hence closed in $\overline{G}$. Therefore $U$
is clopen in $\overline{G}$, with $A \subseteq U$ and $U \cap B = \emptyset$. If instead
$p \in A$, then $p \notin B$; exchanging the roles of $A$ and $B$ produces a clopen subset $V$
of $\overline{G}$ with $B \subseteq V$ and $V \cap A = \emptyset$, and $\overline{G} \setminus V$
is a clopen separator of $A$ and $B$ in $\overline{G}$.

Hence $\overline{G}$ is ultranormal, giving $p \in O$ and contradicting $p \in K$. Therefore
$K = \emptyset$, so $O = X$. Applying Claim 2 to $C = X$ shows that $X$ is ultranormal, and
therefore zero-dimensional. $\blacksquare$
