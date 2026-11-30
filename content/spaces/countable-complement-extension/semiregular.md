---
value: false
status: lean
lean: TopologyByExample.CountableComplementExtension.not_semiregularSpace
---
Let $K = \{1/n : n = 1, 2, 3, \dots\}$. It is countable, so by the description of the
[open sets](results/open-sets.md) the set $\mathbb{R} \setminus K$ is open; it contains $0$. We
show that no regular open set $V$ satisfies $0 \in V \subseteq \mathbb{R} \setminus K$, so the
regular open sets do not form a base and the space is not
[semiregular](../../properties/semiregular.md).

Suppose that $V$ is such a set, and write $V = U \setminus C$ with $U$ Euclidean open and $C$
countable.

*Claim: $U \subseteq \overline{V}$.* Let $x \in U$ and let $N$ be an open set containing $x$, say
$N = U' \setminus C'$ with $U'$ Euclidean open and $C'$ countable. The set $U \cap U'$ is a
nonempty Euclidean open set, so it is uncountable and contains a point $z \notin C \cup C'$. Then
$z \in V \cap N$. So $N$ meets $V$, and $x \in \overline{V}$.

The set $U$ is Euclidean open, hence open, so by the claim
$U \subseteq \operatorname{int} \overline{V} = V$. Since $0 \in U$, there is $\varepsilon > 0$ with
$(-\varepsilon, \varepsilon) \subseteq U$; choose $n$ with $1/n < \varepsilon$. Then
$1/n \in U \subseteq V$, contradicting $V \subseteq \mathbb{R} \setminus K$. $\blacksquare$
