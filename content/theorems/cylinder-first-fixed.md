---
name: 'A fixed point before the first zero'
kind: general
concerns: {properties: [fixed-point-property]}
status: lean
lean: TopologyByExample.exists_fixed_before_zero
---
## Statement

Let $f:[0,1]\to[0,1]$ be continuous with $f(0)>0$.
Some $a$ satisfies $f(a)=a$ and $f(t)>0$ throughout $[0,a]$.

## Proof

The continuous function $f(t)-t$ starts positive and ends
nonpositive. Its zero set is nonempty and compact. Up to its
first zero $a$ we have $f(t)\ge t$, so $f$ stays positive. $\blacksquare$
