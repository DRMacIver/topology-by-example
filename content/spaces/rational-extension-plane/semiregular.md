---
value: false
status: lean
lean: TopologyByExample.RationalExtensionPlane.not_semiregularSpace
---
Let $p = (\sqrt{2}, 0)$, a point not in $D$, and let $N = \{p\} \cup D$, an open set containing
$p$. We show that no regular open set $R$ (one equal to the interior of its closure) satisfies
$p \in R \subseteq N$; then the regular open sets do not form a base, and $X$ is not
[semiregular](../../properties/semiregular.md).

Suppose that $R$ is such a set. It is a neighbourhood of $p$, so it contains $D \cap U$ for some
Euclidean open set $U$ containing $p$; let $\varepsilon > 0$ be such that the Euclidean disc
$B(p, \varepsilon)$ lies in $U$. Choose an irrational $r$ with $\sqrt{2} < r < \sqrt{2} + \varepsilon$
and let $q = (r, 0)$. Then $q \in B(p, \varepsilon)$, $q \notin D$ and $q \ne p$.

The set $W = \{q\} \cup (D \cap B(p, \varepsilon))$ is a generating set, hence open, and it lies in
the closure of $R$: its points of $D$ are in $D \cap U \subseteq R$, and $q$ is in the Euclidean
interior of $U$, so by the result that
[the closure of $D \cap U$ contains the Euclidean interior of $U$](results/closure-of-rational-points.md)
it is in the closure of $D \cap U \subseteq R$. So $q$ is in the interior of the closure of $R$,
which is $R$. But $q \notin N$, since $q \ne p$ and $q \notin D$, contradicting $R \subseteq N$.
$\blacksquare$
