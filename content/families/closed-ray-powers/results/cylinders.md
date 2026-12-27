---
name: 'Neighbourhoods in a power of closed-ray spaces'
order: 1
status: lean
lean: TopologyByExample.RayPowers.cylinders
---
## Statement

For each $x\in X$, a neighbourhood base at $x$ consists of the sets
$$
C(x,F)=\{y\in X\mid x_i\le y_i\text{ for every }i\in F\}
$$
with $F$ a finite subset of $I$.

## Proof

These sets are open by the product topology and contain $x$.
Every neighbourhood of $x$ contains a basic product neighbourhood.
At each of its finitely many restricted coordinates the open set
containing $x_i$ also contains the entire ray $[x_i,\to)$.
Replacing each restriction by this ray gives the stated form. $\blacksquare$
