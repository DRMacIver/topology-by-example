---
property: finite
value: false
when: [dense]
status: lean
lean: TopologyByExample.VanDouwen.infinite_of_dense
lean_proof: 'by have := TopologyByExample.VanDouwen.infinite_of_dense h_dense; intro hf; exact _root_.not_finite S'
---
A finite subset of the [$T_1$ space $X$](../../../spaces/van-douwen-space/t1.md)
is closed. Since $X$ is infinite, no finite subset is dense. $\blacksquare$
