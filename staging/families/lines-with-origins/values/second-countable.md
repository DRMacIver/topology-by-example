---
property: second-countable
value: true
when: [countable]
status: lean
lean: TopologyByExample.LineWithOrigins.secondCountableTopology
---
Let $\mathcal{B}$ be the family of sets $\varphi_i((a, b))$ with $i \in I$ and $a < b$
rational; it is countable, since $I$ is. Each member is open: $\varphi_k^{-1}(\varphi_i((a, b)))$
is $(a, b)$ for $k = i$ and $(a, b) \setminus \{0\}$ otherwise. We show that $\mathcal{B}$ is a
base. Let $U$ be open and $q \in U$, say $q = \varphi_i(x)$. The set $\varphi_i^{-1}(U)$ is open
and contains $x$, so it contains an interval $(a, b)$ with rational endpoints containing $x$,
and then $q \in \varphi_i((a, b)) \subseteq U$. $\blacksquare$
