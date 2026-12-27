---
name: 'A locally connected patch forces local connectedness everywhere'
status: lean
lean: TopologyByExample.interior_eq_empty_of_locallyConnected_juliaSubset
order: 24
---
## Statement

If $J_c$ is not locally connected, every locally connected subset of $J_c$
has empty interior relative to $J_c$.

## Proof

The map $f_c$ is continuous and open and $f_c^{-1}(J_c)=J_c$, since
$f_c^{-1}(K_c)=K_c$ and interior membership is preserved in both directions.
We can assume $c\ne0$ since $J_0$ is a [circle](zero.md).

For any $y\in\mathbb C$, its full backward orbit, including $y$, contains
two distinct points. Indeed a singleton would require $f_c^{-1}(\{y\})=\{y\}$,
forcing $y=c=0$. If a disc about a Julia point missed this orbit, every
iterate on the disc would omit two fixed finite values. Schottky's theorem
would bound all iterates on a smaller disc, since their values at its
centre stay bounded. This contradicts the presence of escaping points.
Thus the closure of the backward orbit contains $J_c$. The
[backward orbit criterion](../../../theorems/backward-orbits-local-connectedness.md)
gives the result. $\blacksquare$
