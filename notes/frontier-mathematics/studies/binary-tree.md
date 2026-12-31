# A binary tree with a spare piece at each split

[Longer arguments](README.md) · [Mathematical notes](../README.md)

**Cardinal lower bound.** This is an informal note.

**Required**  [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Normal Hausdorff](../../../content/properties/normal-hausdorff.md)

## Review of the argument

The proposed lower bound for an infinite space is $2^{\aleph_1}$. The remainder of the closure of a countable discrete set carries clopens indexed by subsets of the integers modulo finite changes. Save a third piece at each split in a tree of height $\omega_1$. A clopen separating the two colours along a branch encodes the branch by a real. Other branches give distinct intersection points. This obstructs size $\mathfrak c$ under CH. It leaves the case $2^{\aleph_1}=\mathfrak c$ undecided.

## Working argument

I obtain a conditional negative answer. In ZFC, every infinite countably compact extremally disconnected normal Hausdorff space has cardinality at least

$$
2^{\aleph_1}.
$$

Thus the requested space cannot exist if $2^{\aleph_1}>\mathfrak c$, in particular under CH. The equality case $2^{\aleph_1}=\mathfrak c$ remains unresolved by my argument.

##### A closed subspace with many clopen sets

Let $X$ be such an infinite space. Regularity and extremal disconnectedness give a clopen base, by shrinking an open neighborhood and taking the closure. Split an infinite clopen set into two nonempty clopen sets by separating two of its points. Keeping an infinite piece to split again and starting with $X$, we obtain pairwise disjoint nonempty clopen sets $U_n$ for $n\in\omega$. Choose $d_n\in U_n$, put $D=\{d_n:n\in\omega\}$, and write $K=\overline D$, $Y=K\setminus D$. Since $U_n\cap K=\{d_n\}$, the space $Y$ is closed in $X$.

For $A\subseteq\omega$, put

$$
A^*=Y\cap\overline{\{d_n:n\in A\}}.
$$

These are clopen in $Y$. Indeed, the closures in $K$ of the two parts of $D$ corresponding to $A$ and its complement cover $K$ and are disjoint, by applying extremal disconnectedness to the unions of the corresponding $U_n$. The operation $A\mapsto A^*$ respects finite unions and complements and hence finite intersections. Its kernel is precisely the finite sets. For infinite $A$, a sequence listing its corresponding points without repetition has a cluster point by countable compactness, and no point of $D$ can be such a cluster point. In particular

$$
A^*\subseteq B^*\quad\Longleftrightarrow\quad A\setminus B\text{ is finite}.
$$

Any two disjoint closed subsets $F,G$ of $Y$ are separated by one of these clopens. They are closed in $X$, so normality gives disjoint open neighborhoods. The closure of the first neighborhood is a clopen $C$ containing $F$ and missing $G$. Since $D$ is dense in $K$, taking $A=\{n:d_n\in C\}$ gives $A^*=Y\cap C$.

##### A binary tree of height $\omega_1$

Write $B\subseteq^* A$ if $B\setminus A$ is finite. For every binary string $s$ of countable ordinal length, construct infinite subsets $T_s,W_s$ of $\omega$. Start with $T_{\varnothing}=\omega$. Once $T_s$ is defined, partition it into three infinite pieces

$$
W_s,\quad T_{s^\frown 0},\quad T_{s^\frown 1}.
$$

At nonzero limit length $\delta<\omega_1$, let $T_s$ be an infinite set almost contained in every $T_{s\restriction\xi}$ for $\xi<\delta$. These countably many sets are decreasing modulo finite sets by induction. Enumerate them and at each step choose a fresh point in the intersection of the first finitely many, which is infinite. The chosen points give the required set.

Along any branch the $T_s^*$ decrease, and the $W_s^*$ are pairwise disjoint. For a branch $f\in 2^{\omega_1}$ define

$$
F_i(f)=\overline{\bigcup_{\alpha<\omega_1,\ f(\alpha)=i}
W_{f\restriction\alpha}^*}^{\,Y}
\qquad(i=0,1).
$$

If these two closed sets are disjoint, some $A\subseteq\omega$ satisfies $F_0(f)\subseteq A^*$ and $F_1(f)\cap A^*=\varnothing$. Such an $A$ can serve at most one branch. At the first differing bit of two branches, the very same nonempty $W_s^*$ would have to lie both inside and outside $A^*$. Hence at most $\mathfrak c$ branches have disjoint closed sets.

For every other branch the nonempty intersection $F_0(f)\cap F_1(f)$ lies in

$$
\bigcap_{\delta<\omega_1}T_{f\restriction\delta}^*.
$$

Indeed, outside any one of these clopen sets, only the countably many terms indexed by $\alpha<\delta$ can contribute to either closure. Those two countable families have disjoint closures of their unions in $Y$. To see this, list their underlying subsets of $\omega$ as $P_n$ and $Q_n$, padding finite lists with empty sets. Each $P_n\cap Q_m$ is finite. Then

$$
B=\bigcup_{n<\omega}\left(P_n\setminus\bigcup_{m\le n} Q_m\right)
$$

almost contains every $P_n$ and meets each $Q_m$ only finitely. Thus $B^*$ separates the two unions and their closures. This proves the inclusion. The displayed intersections for distinct branches are disjoint by the split at their first differing bit.

If $2^{\aleph_1}>\mathfrak c$, discarding the at most $\mathfrak c$ separated branches leaves $2^{\aleph_1}$ branches, each giving a distinct point of $Y$. If $2^{\aleph_1}=\mathfrak c$, the lower bound follows already by taking one point in each $T_s^*$ at level $\omega$, where there are $\mathfrak c$ pairwise disjoint nonempty clopens.

The obstruction to settling the remaining case is that all branches could then be accounted for by the available separators in this counting argument. Extending the tree beyond $\omega_1$ would require controlling uncountable decreasing families modulo finite sets and separating uncountable initial segments. The two countable diagonal arguments above do not give either step.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
