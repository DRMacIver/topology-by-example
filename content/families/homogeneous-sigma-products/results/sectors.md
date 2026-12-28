---
name: 'Countable sectors are closed retracts'
status: lean
lean: TopologyByExample.HomogeneousSigma.sectors
order: 3
---
## Statement

For a countable set $C\subseteq A$, write $p_C(u)=u|_C$ and
let $e_C:X^C\to S(X,I)$ extend a tuple by $b$ off $C$.
Then $p_C$ is continuous and $p_C e_C=\mathrm{id}_{X^C}$.
The map $e_C$ embeds $X^C$ onto the closed sector on $C$.

## Proof

The extension changes at most countably many entries of $b$.
Both maps are continuous, since each coordinate is either constant
or a projection. Restriction recovers the original tuple and extension
recovers every tuple supported in $C$. The sector is the intersection
of the closed sets $\pi_j^{-1}\{b(j)\}$ for $j\notin C$. $\blacksquare$
