---
property: semiregular
when: [compatible]
value: false
status: lean
lean: TopologyByExample.LayeredPairing.value_not_semiregular
---
Let $p\ne\bot$ be compatible with every element of $P$, and let $G=\{y\in X:\ell(y)\ge p\}$. By the second property of a layered pairing there is a point $z$ with $\ell(z)=\ell(\sigma(z))=p$, and its orbit belongs to the open set $G^*$. Suppose that the space is semiregular. Then there is an open set $R$ of orbits that contains the orbit of $z$, is contained in $G^*$, and is the interior of its closure. There is a set $U$ with $z,\sigma(z)\in U$, open in the layered topology, such that $U^*\subseteq R$. Let $V\ni z$ be an open subset of $X$ in the original topology such that all points of $V$ with labels $\ge p$ belong to $U$.

We show that $V^*$ is contained in the closure of $R$. Let $y$ be a point whose orbit is contained in $V$, and let $H^*$ be a basic neighbourhood of this orbit. There is a set $A\subseteq V$ with $y\in A$, open in the original topology, such that all points of $A$ with labels $\ge\ell(y)$ belong to $H$. Choose an element $s$ of $P$ with $s\ge p$ and $s\ge\ell(y)$. The set $A$ contains a point with label $s$, and this point belongs to $U\cap H$. Hence the nonempty open set $U\cap H$ contains an orbit, and this orbit belongs to $R\cap H^*$.

Since $V^*$ is open, it is contained in the interior of the closure of $R$, that is, in $R\subseteq G^*$. But $V$ contains an orbit whose points have the label $\bot\not\ge p$, a contradiction. $\blacksquare$
