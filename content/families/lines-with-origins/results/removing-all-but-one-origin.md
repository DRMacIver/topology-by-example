---
name: Removing all origins but one leaves the real line
status: lean
lean: TopologyByExample.LineWithOrigins.isOpen_and_nonempty_homeomorph_real
order: 7
---
## Statement

Let $i \in I$. The set $U_i$ of points other than the origins $0_k$, $k \ne i$, is open, and it
is homeomorphic to the real line.

## Proof

The map $\varphi_i$ is a bijection from the real line onto $U_i$. It is continuous, being the
composite of the inclusion of $\mathbb{R} \times \{i\}$ in $\mathbb{R} \times I$ and the quotient
map. It maps open sets to open sets: for $V$ open in the real line, $\varphi_k^{-1}(\varphi_i(V))$
is $V$ for $k = i$ and $V \setminus \{0\}$ otherwise, open in both cases since points of the
line are closed. So $U_i = \varphi_i(\mathbb{R})$ is open, and $\varphi_i$ is a homeomorphism onto
it. $\blacksquare$
