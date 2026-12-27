---
name: 'Detecting a discrete centralizer topology'
order: 23
status: lean
lean: TopologyByExample.PointwisePerm.Data.centralizer_discrete_iff
---
## Statement

The [centralizer topology](centralizer-topology.md) is discrete
if and only if some finite subset of $G$ has trivial common centralizer.

## Proof

*A finite set suffices.* Suppose $S$ has this property. For any
$f\in G$, the conditions $gsg^{-1}=fsf^{-1}$ for $s\in S$ force
$f^{-1}g$ to commute with all of $S$. Hence they isolate $f$.

*Discreteness supplies a finite set.* Take a basic neighbourhood
isolating the identity. It is a finite intersection of conjugate
fibres, each containing the identity and therefore a centralizer.
The corresponding finite set has the required property. $\blacksquare$
