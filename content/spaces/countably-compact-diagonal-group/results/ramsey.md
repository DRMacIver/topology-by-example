---
name: 'The Ramsey property for iterated limits'
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.System.ramsey
order: 6
---
## Statement

Let $a_{ij}\to y_i$ as $j\to\infty$ in $G$ and $y_i\to x$.
There is an infinite $M\subseteq\mathbb N$ such that for every
neighbourhood $U$ of $x$ some $k$ satisfies
$$
 a_{ij}\in U\qquad(i,j\in M,\ k<i<j).
$$

## Proof

Choose a [stage recording](projection.md) $a_{ij}-y_i$. Every
visible row tends to zero, so the [construction](construction.md)
gives cofinite convergence to zero on the selected pairs
$S_b$ in the visible projection. Their first coordinates are
prescribed, so [extension of visible limits](extension.md)
gives the same convergence in $G$. Put $M=b(\mathbb N)$.
Each pair $i<j$ in $M$ belongs to $S_b$ since $i$ is at most
the predecessor of $j$ in $M$.

Given $U$, choose neighbourhoods $V$ of zero and $W$ of $x$
with $V+W\subseteq U$. Only finitely many selected pairs have
$a_{ij}-y_i\notin V$, and only finitely many $i$ have
$y_i\notin W$. Taking $k$ beyond these exceptions suffices.
$\blacksquare$
