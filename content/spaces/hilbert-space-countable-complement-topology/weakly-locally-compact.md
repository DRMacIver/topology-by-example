---
value: false
status: lean
lean: TopologyByExample.HilbertCountableComplement.not_weaklyLocallyCompactSpace
---
Suppose $K$ is a compact neighbourhood of $0 \in \ell^2$. Then $K$ contains a nonempty open set $U$, whose complement in $\ell^2$ is countable. Every nonempty open norm ball $B(z, r)$ contains the uncountable segment $\{z + t e_0 : 0 < t < r\}$ and therefore meets $U \subseteq K$. Hence $K$ is norm-dense in $\ell^2$, so $\operatorname{int}(\overline{K}) = \ell^2 \ne \emptyset$. This contradicts the fact that [every compact subset has nowhere dense norm closure in $\ell^2$](sigma-compact.md). $\blacksquare$
