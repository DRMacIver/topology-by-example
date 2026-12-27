---
name: 'Every interval remains connected'
order: 3
status: lean
lean: TopologyByExample.LeftDeletion.Line.interval
references:
  - source: van-mill-2013-n-homogeneity
    locator: '§6, Lemma 6.3, p. 868'
    note: 'The argument for the dyadic rule.'
---
## Statement

No interval of $\mathbb R$ is the union of two disjoint nonempty sets that
are relatively open in the topology of $X_{\mathcal I}$.

## Proof

A separation would give points $a<b$ in its different parts.
Restricting to $[a,b]$ gives a partition into relatively open sets
$A,B$ with $a\in A$ and $b\in B$. Put $c=\inf B$.

Use the [two neighbourhood conditions](neighbourhoods.md).
If $c\in B$, then $c>a$ and a neighbourhood witnessing relative
openness meets $(a,c)$, giving a point of $B$ below $c$.
If $c\in A$, then $c<b$ and $[c,d)\subseteq A$ for some
$c<d\le b$. This would make $d$ a larger lower bound for $B$.
Both possibilities are impossible. $\blacksquare$
