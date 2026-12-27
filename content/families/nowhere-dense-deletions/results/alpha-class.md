---
name: 'The closure of the interior'
order: 5
status: lean
lean: TopologyByExample.ThinDeletion.closure_interior_alpha
references:
  - source: njastad-1965-nearly-open
    locator: 'Proposition 10, pp. 966–967'
    note: 'Topologies intermediate between a topology and its α-topology.'
---
## Statement

For every set $A$, the set $\overline{\operatorname{int} A}$ is
the same in $X$ and $X_\kappa$. The two topologies therefore
give the same class of [$\alpha$-open sets](../../../theorems/nowhere-dense-refinement-open.md),
those satisfying $A\subseteq\operatorname{int}\overline{\operatorname{int} A}$.

## Proof

*From the refined interior to the original one.* If
$x\in U\setminus N\subseteq A$, the original open
$U\setminus\overline N$ is dense in $U$ and contained in $A$.
Thus the refined interior of $A$ lies in the original closure
of its original interior. This last set remains closed.

*From the original interior to the refined one.* If $x$ lies in
the closure of the original interior, each basic neighbourhood
$U\setminus N$ of $x$ meets it. Indeed, $U$ meets that interior
in a nonempty original open set, which $N$ cannot contain.

The same first argument applied to any originally closed $F$
shows that its interior is unchanged. Apply this to the common
closure of the two interiors to get the $\alpha$-open criterion. $\blacksquare$
