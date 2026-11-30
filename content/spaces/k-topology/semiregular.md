---
value: false
status: lean
lean: TopologyByExample.KTopology.not_semiregularSpace
---
We show that no regular open set $V$ satisfies
$0 \in V \subseteq \mathbb{R} \setminus K$. The set $\mathbb{R} \setminus K$ is open
and contains $0$, so the space is not semiregular, by the
[equivalent form](../../properties/semiregular.md) of the definition (the regular
open sets would form a base).

Suppose that $V$ is such a set. It is open, so $V = U \setminus B$ with $U$
Euclidean open and $B \subseteq K$. Since $0 \in U$, there is $\varepsilon > 0$
with $(-\varepsilon, \varepsilon) \subseteq U$, so
$(-\varepsilon, \varepsilon) \setminus K \subseteq V$.

*Claim: $(-\varepsilon, \varepsilon) \subseteq \overline{V}$.* Let
$x \in (-\varepsilon, \varepsilon)$. If $x \notin K$, then $x \in V$. Otherwise let
$N$ be a neighbourhood of $x$; it contains an open set $U' \setminus B'$
containing $x$, with $U'$ Euclidean open and $B' \subseteq K$. The set
$U' \cap (-\varepsilon, \varepsilon)$ is a nonempty Euclidean open set, so it is
uncountable, and it contains a point $z \notin K$. Then $z \in V$, and
$z \in U' \setminus B' \subseteq N$, since $B' \subseteq K$. So $N$ meets $V$, and
$x \in \overline{V}$.

The interval $(-\varepsilon, \varepsilon)$ is Euclidean open, so it is open in the
K-topology, and by the claim it lies in $\operatorname{int} \overline{V} = V$.
Choose $n \ge 1$ with $1/n < \varepsilon$. Then $1/n \in V$, but $1/n \in K$,
contradicting $V \subseteq \mathbb{R} \setminus K$. $\blacksquare$
