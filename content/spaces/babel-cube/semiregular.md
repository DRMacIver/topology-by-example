---
value: false
status: lean
lean: TopologyByExample.BabelCube.not_semiregularSpace
---
Let $P = \{a_0, a_1, b_0, b_1\}$ be the factor homeomorphic to the
[pseudocircle](../pseudocircle/index.md). Every neighbourhood of $a_0$ in $P$ contains
$\{a_0, b_0, b_1\}$ and is therefore dense, since the closure of $\{b_0, b_1\}$ is $P$.

Let $x \in \mathcal{B}$ have $P$-coordinate $a_0$, and let $S$ be the open set of points whose
$P$-coordinate lies in $\{a_0, b_0, b_1\}$. Suppose that $W$ is a regular open set with
$x \in W \subseteq S$. It contains a basic open set
$V = \{y : y_X \in W_X \text{ for } X \in E\}$ around $x$, with $E$ finite. The closure of $V$ is
the set of points $y$ with $y_X \in \overline{W_X}$ for $X \in E$; if $P \in E$ then $W_P$ is a
neighbourhood of $a_0$, hence dense, so in either case this closure contains the open set
$V' = \{y : y_X \in W_X \text{ for } X \in E \setminus \{P\}\}$. So
$V' \subseteq \operatorname{int} \overline{V} \subseteq \operatorname{int} \overline{W} = W$. But
the point that agrees with $x$ except for $P$-coordinate $a_1$ lies in $V'$ and not in $S$, a
contradiction. So $x$ has no regular open neighbourhood inside $S$, and the regular open sets do not
form a base. $\blacksquare$
