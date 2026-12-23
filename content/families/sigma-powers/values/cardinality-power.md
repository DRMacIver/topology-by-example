---
property: cardinality-at-most-2-to-c
when: [power]
value: true
status: lean
lean: TopologyByExample.SigmaPowers.card_power
lean_proof: "(TopologyByExample.SigmaPowers.card_power h_power).le"
---
A point of $\Sigma(I,M)$ is determined by its restriction to its support, which is a countable subset of $I\times M$. As $M$ is compact and metrizable, $|M|\le\mathfrak c$.
Hence there are at most $(2^{\mathfrak c})^{\aleph_0}=2^{\mathfrak c}$ points. $\blacksquare$
