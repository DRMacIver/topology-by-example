---
name: "First countable, Well-filtered implies Quasi-sober"
kind: implication
hypotheses: [first-countable, well-filtered]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.OpenProblems.Solutions.TbeOp4890.quasiSober_of_firstCountable_of_wellFiltered
---
## Statement

Every [first countable](../properties/first-countable.md) [well-filtered](../properties/well-filtered.md) space is [quasi-sober](../properties/quasi-sober.md).

## Proof

Let $X$ be first countable and well-filtered. Write $x \le y$ if $x \in \overline{\{y\}}$, so
that the saturated sets are the upper sets of this
[specialisation preorder](../glossary/specialisation-preorder.md), and let
$\uparrow S$ be the set of points $y$ with $x \le y$ for some $x \in S$. Every open set
containing $S$ contains $\uparrow S$, so $\uparrow S$ is compact if $S$ is. For each
$x \in X$ fix a neighbourhood base $B_0(x) \supseteq B_1(x) \supseteq \cdots$ of open sets.

Let $F$ be a nonempty [irreducible closed](../glossary/irreducible-closed-set.md) set, so that
finitely many open sets that each meet $F$ have a common point in $F$.

*A consequence of well-filteredness: if $\mathcal{K}$ is a filtered family of compact
saturated sets and every member of $\mathcal{K}$ meets $F$, then $\bigcap \mathcal{K}$ meets
$F$.* Otherwise $\bigcap \mathcal{K}$ lies in the open set $X \setminus F$, so some member
of $\mathcal{K}$ does, a contradiction.

*Any two points $a, b \in F$ have an upper bound in $F$.* Choose $c_0, c_1, \dots$
recursively with
$$c_n \in F \cap B_n(a) \cap B_n(b) \cap \bigcap_{j < n} B_n(c_j).$$
This is possible because $F$ is irreducible and each of these open sets contains $a$, $b$ or
some $c_j$, all of which lie in $F$. For every $m$ the sequence $(c_n)_{n \ge m}$ converges
to $c_m$, since $c_n \in B_n(c_m)$ for $n > m$. So $\{c_n : n \ge m\}$ is compact, and
$K_m = {\uparrow}\{c_n : n \ge m\}$ is compact and saturated. The sets
$K_0 \supseteq K_1 \supseteq \cdots$ form a filtered family, and $c_m \in K_m \cap F$. So
there is a point $p \in F \cap \bigcap_m K_m$. Let $G$ be an open set containing $a$. Then
$B_k(a) \subseteq G$ for some $k$, so $G$ contains $c_n$ for all $n \ge k$, hence contains
$K_k$ and the point $p$. So $a \le p$, and $b \le p$ in the same way.

*$F$ has a generic point.* The sets ${\uparrow}\{x\}$, $x \in F$, are compact and saturated.
They form a filtered family, since ${\uparrow}\{p\} \subseteq {\uparrow}\{a\} \cap {\uparrow}\{b\}$ when
$a, b \le p$, and each of them meets $F$. So there is a point $z \in F$ with
$z \in {\uparrow}\{x\}$, that is, $x \in \overline{\{z\}}$, for every $x \in F$. As $F$ is closed,
$F = \overline{\{z\}}$. $\blacksquare$
