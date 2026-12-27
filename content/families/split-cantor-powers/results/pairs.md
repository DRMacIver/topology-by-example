---
name: 'A discrete set of split pairs'
when: [two]
status: lean
lean: TopologyByExample.SplitPower.SplitSet.split_pairs
order: 16
---
## Statement

For $|I|\geq 2$, the power $X^I$ contains a discrete subspace
of cardinality $|Y|$.

## Proof

Choose distinct coordinates $i,j$. For each $y\in Y$ take the
tuple equal to $y^+$ at $j$ and $y^-$ elsewhere. Requiring
$s_y=0$ in coordinate $i$ and $s_y=1$ in coordinate $j$
isolates the tuple among these points. The two copies over
any other split base lie on the same side of this cut. $\blacksquare$
