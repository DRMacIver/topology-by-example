---
name: Maps from collectionwise normal spaces to finite-range spaces
kind: general
concerns:
  properties: [collectionwise-normal, contractible]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.null_of_collectionwiseNormal
---
## Statement

For any $A$, every continuous map $f:Y\to X_A$ from a collectionwise
normal space into the [finite-range function space](../spaces/finite-range-evaluations/index.md)
is nullhomotopic.

## Proof

The fibres $F_a=f^{-1}(\{e_a\})$ form a discrete family of
closed sets because $D_A$ is [closed](finite-range-closed.md)
and [discrete](finite-range-discrete.md). Take
[discrete open expansions](collectionwise-normal-discrete-open-expansions.md)
$V_a$. By [normality](collectionwise-normal-implies-normal.md)
and Urysohn's lemma choose a continuous cutoff $\lambda:Y\to[0,1]$
equal to one on a neighbourhood of $\bigcup F_a$ and zero off
$\bigcup V_a$.

For $y\in V_a$ move $f(y)$ toward $e_a$ by the fraction $t\lambda(y)$,
leaving other values unchanged. Near each point at most one such
formula is needed. At a point of $F_a$ the value stays $e_a$,
so coordinatewise continuity suffices. Elsewhere $f$ is continuous
into the uniform metric, and so is the homotopy. The final map
is locally constant near the fibres, hence continuous into the
uniform metric everywhere. Contract it linearly to zero.
$\blacksquare$
