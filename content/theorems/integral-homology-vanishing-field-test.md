---
name: 'Testing integral vanishing in two degrees over fields'
kind: general
concerns:
  properties: [acyclic, rationally-acyclic, torsion-free-homology]
status: lean
lean: TopologyByExample.CWComplexes.PrimeCoefficients.integral_vanish
---
## Statement

Let $X$ be a space and $n>0$. If $H_n(X;\mathbb Q)=0$ and
$H_{n+1}(X;\mathbb F_p)=0$ for each prime $p$, then $H_n(X;\mathbb Z)=0$.

## Proof

Any integral $n$-cycle bounds a rational chain. Clearing denominators
shows that its class has finite order. If the order were $d>1$,
choose a prime divisor $p$ of $d$. Multiplying by $d/p$ would give a
class of order $p$, which is excluded by the
[coefficient formula in degree $n+1$](homology-modulo-integer-two-degrees.md). $\blacksquare$
