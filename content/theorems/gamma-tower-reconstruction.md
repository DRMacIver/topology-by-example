---
name: 'Chains for all $\gamma\mathbb N$-spaces'
kind: general
concerns:
  properties: [locally-compact, t2, separable]
status: lean
lean: TopologyByExample.GammaTowers.reconstruction
references:
  - source: van-mill-reed-1990-open-problems
    locator: 'Nyikos, On first countable, countably compact spaces III, ch. 8, §2, Example 2.2, p. 133'
---
## Statement

Let a locally compact Hausdorff space consist of a dense
set of isolated points indexed by $\mathbb N$ and a specified
copy of $\omega_1$ as remainder. It admits a
[presentation $X(C)$ by a chain](../families/gamma-towers/index.md),
with a homeomorphism respecting both sets of labels. This refines the
[representation of a $\gamma\mathbb N$-space by a tower](gamma-n-tower-representation.md)
by keeping track of the labels.

## Proof

For each $i<\omega_1$ choose a
[compact clopen lift](integer-trace-reconstruction.md)
$L_i$ of $[0,i]$ and let $C_i=L_i\cap\mathbb N$.
These traces are infinite by density of the integers.
If $j<i$ then $L_j\setminus L_i$ is compact and consists
of isolated points, hence is finite. The open set
$L_i\setminus L_j$ contains $i$, so meets the integers
infinitely often. This proves strict increase modulo finite sets.

The differences $L_i\setminus L_j$ are compact clopen lifts
of $(j,i]$ and have traces exactly $C_i\setminus C_j$.
Using these lifts together with the $L_i$ in the
[reconstruction argument](integer-trace-reconstruction.md)
gives the required homeomorphism. $\blacksquare$
