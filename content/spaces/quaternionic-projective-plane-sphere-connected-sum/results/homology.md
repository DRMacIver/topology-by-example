---
name: Positive homology over a commutative ring
order: 2
status: lean
lean: TopologyByExample.CWConnectedSum.Quaternionic.homology
---
## Statement

For every commutative ring $R$ and every $n>0$,
$$
H_n(M;R)\cong
\begin{cases}
R & n\in\{3,4,5,8\},\\
0 & \text{otherwise}.
\end{cases}
$$

## Proof

The [punctured summands](../simply-connected.md) have homotopy
types $U\simeq S^4$ and $V\simeq S^3\vee S^5$, and the intersection
has the homotopy type of $S^7$. The positive homology of $U$ is
one copy of $R$ in degree four. The
[wedge isomorphism](../../../theorems/wedge-positive-homology-sum.md)
gives one copy each in degrees three and five for $V$. In particular
both groups vanish in degrees seven and eight on both sides.
Thus [Mayer–Vietoris](../../../theorems/mayer-vietoris-disjoint-degrees.md)
gives the three classes from $U,V$ and identifies $H_8(M;R)$ with
$H_7(U\cap V;R)$ by the connecting map. $\blacksquare$
