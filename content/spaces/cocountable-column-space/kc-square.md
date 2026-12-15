---
value: true
status: lean
lean: TopologyByExample.CocountableColumnSpace.kcSquare
---
We show that every compact subset $K \subseteq Y$ is closed and Hausdorff, which is equivalent to
$Y$ having [KC square](../../properties/kc-square.md).

*Claim 1: $K_F = K \cap F$ is finite.* Suppose $K_F$ is infinite and choose an injection
$f : \mathbb{N} \to K_F$ with range $A$. For each $k \in \mathbb{N}$, the set
$U_k = (F \setminus (A \setminus \{f(k)\})) \sqcup D$ is open, and $\{U_k : k \in \mathbb{N}\}$ covers
$K$. Because $f(k) \in U_j$ only when $j = k$, no finite subfamily covers $K$, contradicting
compactness.

*Claim 2: $K_{\mathrm{out}} = K \setminus \bigcup_{b \in K_F} (\{b\} \cup D_b)$ is finite.* Every
point of $K_{\mathrm{out}}$ lies in $D_b$ for some $b \notin K_F$. If $K_{\mathrm{out}}$ were
infinite, choose a sequence of distinct points $g(k) = (b_k, n_k) \in K_{\mathrm{out}}$ and let
$C = \{b_k : k \in \mathbb{N}\}$. Then $C$ is countable and disjoint from $K_F$. The set
$V = (F \setminus C) \sqcup \bigcup_{b \notin C} D_b$ is open and contains every point of $K$
outside $\bigcup_{b \in C} D_b$. Together with the isolated singletons $\{x\}$ for
$x \in K \cap \bigcup_{b \in C} D_b$, this forms an open cover of $K$ in which $V$ misses
$\{g(k) : k \in \mathbb{N}\}$ and each singleton meets it in at most one point, leaving no finite
subcover.

*Closedness.* Since $K_F$ is finite, it is countable. For every $b \in F \setminus K_F$, the set
$K \cap D_b$ lies in the finite set $K_{\mathrm{out}}$, so a tail of $D_b$ lies in $Y \setminus K$.
Hence $Y \setminus K$ is open and $K$ is closed.

*Hausdorffness.* Every point $(b, n) \in D$ is clopen (its complement omits no base points and
contains all but one point of $D_b$), so any point of $K \cap D$ is separated from every other point
of $K$. For distinct $a, b \in K_F$, let $C_{\mathrm{out}}$ be the finite set of $c \in F$ whose
column meets $K_{\mathrm{out}}$. The open sets
$U_a = (F \setminus ((K_F \setminus \{a\}) \cup C_{\mathrm{out}})) \sqcup \bigcup_{c \notin (K_F \setminus \{a\}) \cup C_{\mathrm{out}}} D_c$
and $U_b$ defined analogously contain $a$ and $b$ respectively, and their traces on $K$ are
disjoint. $\blacksquare$
