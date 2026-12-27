---
name: 'Six cardinal functions determined by the centres'
order: 10
status: lean
lean: TopologyByExample.PrueferFunction.six_invariants
---
## Statement

The density, network weight, tightness, spread, hereditary density
and hereditary Lindelöf degree of $G_A$ are all
$\kappa=\max(\aleph_0,|A|)$, taking each invariant to be at least
$\aleph_0$.

## Proof

*Upper bounds.* The [density argument](density.md) gives a network
of size at most $\kappa$. Its traces on each subspace again form a
network. Choosing a point of each nonempty member bounds the density
of that subspace. For any open cover of the subspace choose, for each
network member contained in some element of the cover, one such
element. This gives a subcover of size at most $\kappa$. Applying
the density bound to a discrete subspace bounds its cardinality,
and applying it to an arbitrary subset shows that each point of its
closure lies in the closure of at most $\kappa$ of its points.

*The discrete family.* The [peak functions](peaks.md) form a
discrete set of size $|A|$. This gives the reverse bound for spread
and both hereditary invariants. The [density](density.md) already
bounds the network weight from below.

*Tightness.* Let $B$ consist of functions in $G_A$ nonzero at only
finitely many vertical points $[a,0]$. The constant one function
belongs to $\overline B$. Indeed, a finite set of points lies in
$P_F$ for some finite $F\subseteq A$. This is open in $P_A$ as the
union of $H$ and the charts at centres in $F$. By
[finite interpolation](../../../theorems/pointwise-function-space-interpolation.md)
there is a function equal to one on the finite set and zero outside $P_F$.

If $C\subseteq B$ has the constant one function in its closure, then
for each $a\in A$ some member of $C$ is nonzero at $[a,0]$. Hence
$|A|\le |C|\cdot\aleph_0$, proving the lower bound. $\blacksquare$
