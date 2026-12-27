---
name: 'Closure of a basic neighbourhood'
order: 5
status: lean
lean: TopologyByExample.EscapingTraces.Data.patch_closure
---
## Statement

For $B\in\mathcal B$ and $k\in\mathbb N$,
$$
 \overline{P(B,k)}^{\,Y}=P(B,k)\cup\overline B^{\,X}.
$$

## Proof

Since [$X$ is embedded](embedding.md), the closure on the left
contains $\overline B^{\,X}$. Integers outside the patch are isolated.
At $z_i$ outside it, $B\notin p_i$, so $A_B\cap F_i$ is finite
and some tail misses the patch. At $x\in X\setminus\overline B^{\,X}$
choose $C\in\mathcal B$ through $x$ disjoint from $B$. No ultrafilter
contains both $B$ and $C$, and $A_B\cap A_C$ is finite. Thus a
sufficiently late $P(C,m)$ misses $P(B,k)$. $\blacksquare$
