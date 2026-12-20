---
name: Sobriety from a continuous map with discrete fibres
kind: general
concerns: {properties: [t1, sober, discrete]}
status: lean
lean: TopologyByExample.soberSpace_of_discrete_fibres
---
## Statement

Let $f:X\to Y$ be a continuous map with discrete fibres between
[$T_1$ spaces](../properties/t1.md). If $Y$ is
[sober](../properties/sober.md), then $X$ is sober.

## Proof

Let $F$ be a nonempty irreducible closed subset of $X$. The closure of
$f(F)$ is irreducible. Indeed, if two closed sets cover it, their inverse
images cover $F$, so one inverse image contains $F$. The corresponding
closed set then contains all of $\overline{f(F)}$.

Since $Y$ is sober and $T_1$, this closure is a singleton. Thus $F$ lies
in one discrete fibre. An irreducible discrete space has only one point,
since otherwise a singleton and its complement would be two proper
closed sets covering it. This point is the unique generic point of $F$.
$\blacksquare$
