---
name: 'Adjoining a subsequence of a null sequence'
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.fuse_sequence
order: 5
---
## Statement

Let $\mathcal A$ be countable and [good](masks.md). Every null
sequence $v_j$ in $K$ has a subsequence whose range can be adjoined
to $\mathcal A$ while preserving goodness.

## Proof

Use $x_{ij}=v_j$ for $i<j$, and zero elsewhere. These data converge
cofinitely to zero, since each column contains only finitely many
pairs above the diagonal.

Follow the [successive refinements](fusion.md) starting with
$S_0=\mathbb N$. At step $n$, take $P$ to be $H_n$ together with
only the finitely many points $v_j$ for $j\le b_n$. Such a set
is [free](masks.md). After obtaining $L_n$ choose some $r\in L_n$
and take $S_{n+1}$ to be the tail of $L_n$ above both $b_n$ and $r$.

All later chosen $j=b_m$, $m>n$, give points $v_j=x_{rj}$ of
$\Delta(x,L_n)$. Thus $H_n$ together with the range of the entire
chosen subsequence lies in the free set from step $n$. $\blacksquare$
