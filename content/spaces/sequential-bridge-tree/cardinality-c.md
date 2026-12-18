---
value: false
status: lean
lean: TopologyByExample.SequentialBridgeTree.not_card_eq_continuum
---
We show that $|B|>\mathfrak c$. The set $\mathcal P(I)$ has cardinality $2^{|I|}\ge 2^{\aleph_0}=\mathfrak c$, so
$|P|=2^{|\mathcal P(I)|}>|\mathcal P(I)|\ge\mathfrak c$ by Cantor's theorem. Fix $i\in I$. To $x\in P$ assign
the point $x'$ obtained by setting $x'(\{i\})=x'(I\setminus\{i\})=1$, together with the two values
$x(\{i\})$ and $x(I\setminus\{i\})$. Then $x'\in B$ and $x$ is recovered from the triple, so
$|P|\le 4|B|$. If $|B|\le\mathfrak c$ then $4|B|\le\mathfrak c$, as $\mathfrak c$ is infinite, contradicting
$|P|>\mathfrak c$. So $|B|>\mathfrak c$. Since $r_{a_i}$ is injective on $B$, the tree has at least
$|B|>\mathfrak c$ points. $\blacksquare$
