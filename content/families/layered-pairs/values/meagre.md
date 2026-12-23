---
property: second-category
when: [no-maximal]
value: false
status: lean
lean: TopologyByExample.LayeredPairing.isMeagre_univ
lean_proof: "not_not_intro (TopologyByExample.LayeredPairing.isMeagre_univ R)"
---
For $p\in P$ let $M_p$ be the set of all orbits that contain a point with label $p$. We show that $M_p$ is nowhere dense. Let a nonempty open set of orbits be given. It contains $G^*$ for some nonempty set $G=\{y\in U:\ell(y)\ge q\}$, where $U$ is a nonempty open subset of $X$ and $q\in P$. There is an element $r\ge q$ with $r\not\le p$: if $q\le p$, then we take some $r>p$, and otherwise we take $r=q$. Let $H=\{y\in U:\ell(y)\ge r\}$. The set $H^*$ is open, contained in $G^*$ and nonempty by the second property of a layered pairing. No point of $H$ has the label $p$, so $H^*$ is disjoint from $M_p$.

Since $P$ is countable, the space is the union of the countably many nowhere dense sets $M_p$. $\blacksquare$
