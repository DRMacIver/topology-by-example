---
value: true
status: lean
lean: TopologyByExample.LexicographicIntegerOmegaOne.instBaireSpace
---
## Proof

Let $U_n$ be dense open sets and let $O$ be a nonempty open set. Choose a cylinder $C_0\subseteq O$, then recursively choose cylinders $C_{n+1}\subseteq C_n\cap U_n$. These choices are possible because $U_n$ is dense and cylinders form a base. Nested cylinders prescribe consistent coordinate values: if two of them prescribe a coordinate, any later cylinder agrees with both. Define a function by these prescribed values wherever a coordinate is prescribed, and set every other coordinate to zero. This function belongs to every $C_n$, hence to $O\cap\bigcap_n U_n$. Therefore the intersection of the $U_n$ is dense. $\blacksquare$
