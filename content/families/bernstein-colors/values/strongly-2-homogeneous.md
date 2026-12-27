---
property: strongly-2-homogeneous
value: false
when: [higher, splits]
status: lean
lean: TopologyByExample.BernsteinGroup.not_two
lean_proof: 'TopologyByExample.BernsteinGroup.not_two A.property h_splits h_higher'
---
Fix distinct points $a,b$ of $X$. The
[point stabilizer](../results/stabilizer.md) of $a$ is countable, so
the possible images of $b$ under its action cannot exhaust
$X\setminus\{a\}$, which has [size continuum](../results/open-size.md). $\blacksquare$
