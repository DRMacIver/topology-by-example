---
name: 'No approach by sequences from below'
order: 5
status: lean
lean: TopologyByExample.LeftDeletion.Line.not_from_left
references:
  - source: van-mill-2013-n-homogeneity
    locator: '§6, Lemma 6.3, p. 868'
    note: 'The argument for the dyadic rule.'
---
## Statement

No sequence of points strictly below $x$ converges to $x$ in
$X_{\mathcal I}$.

## Proof

If it did, it would also converge to $x$ in the ordinary topology.
Its range would then be an allowed deletion at $x$, since it is
countable and becomes compact on adjoining $x$. The complement
is a neighbourhood of $x$ missing every term. $\blacksquare$
