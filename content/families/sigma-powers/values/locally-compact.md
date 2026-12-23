---
property: locally-compact
when: [uncountable]
value: false
status: lean
lean: TopologyByExample.SigmaPowers.not_locallyCompact
---
Suppose that the constant function $e$ has a compact neighbourhood $K$. Then $K$ contains every $x\in\Sigma(I,M)$ that equals $e$ on some fixed finite set
$F\subseteq I$. Choose $m\ne e$ and let $z$ equal $e$ on $F$ and $m$ off $F$. For finite $G\subseteq I$ the function
that agrees with $z$ on $G$ and equals $e$ elsewhere belongs to $K$. These functions converge to $z$
in $M^I$, and $K$ is closed there, so $z\in K$. But the support of $z$ is uncountable. $\blacksquare$
