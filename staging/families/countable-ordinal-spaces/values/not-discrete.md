---
property: discrete
value: false
when: [above-omega]
status: lean
lean: TopologyByExample.OrdinalSpace.not_discreteTopology
---
Since $\omega < \alpha$, the ordinal $\omega$ is a point of the space. It is not
isolated. An open set containing $\omega$ contains a set $\{s : \beta < s < \gamma\}$
with $\beta < \omega < \gamma$, or a set $\{s : s < \gamma\}$ with $\omega < \gamma$.
In the first case it contains the natural number $\beta + 1$, and in the second the
natural number $0$, and neither is $\omega$. $\blacksquare$
