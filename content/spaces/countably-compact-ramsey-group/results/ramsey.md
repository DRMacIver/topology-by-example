---
name: 'The Ramsey property for iterated limits'
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.System.ramsey
order: 11
---
## Statement

If $a_{ij}\to y_i$ as $j\to\infty$ for each $i$ and $y_i\to x$ in
$G$, there is an infinite $M\subseteq\mathbb N$ such that for each
neighbourhood $U$ of $x$ there is a $k$ with
$$
 a_{ij}\in U\qquad(i,j\in M,\ k<i<j).
$$

## Proof

Apply [triangle selection](selection.md) to $a_{ij}-y_i$. Given
$U$, take neighbourhoods $V$ of zero and $W$ of $x$ with
$V+W\subseteq U$. All but finitely many selected pairs satisfy
$a_{ij}-y_i\in V$, and for all sufficiently large $i$ we have
$y_i\in W$. Taking $k$ beyond the exceptional indices gives the
claim. $\blacksquare$
