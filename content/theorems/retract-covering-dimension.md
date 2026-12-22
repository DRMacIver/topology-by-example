---
name: 'Covering dimension does not increase on retracts'
kind: general
concerns: {properties: [finite-dimensional, dim-at-most-one]}
status: lean
lean: TopologyByExample.CoveringDimLe.of_retract
---
## Statement

If $X$ is a retract of $Y$ and $Y$ has covering dimension at most $n$,
then $X$ also has covering dimension at most $n$.

## Proof

Write $r:Y\to X$ for the retraction and $i:X\to Y$ for its section.
Pull a finite open cover of $X$ back along $r$. Shrink the resulting open
cover of $Y$ to one of multiplicity at most $n+1$, then pull it back
along $i$. Since $r\circ i$ is the identity, this gives a shrinking of
the original cover of the required multiplicity. $\blacksquare$
