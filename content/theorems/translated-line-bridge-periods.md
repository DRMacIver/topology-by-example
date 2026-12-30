---
name: 'Homeomorphisms of a line with translated rows of bridges'
kind: general
concerns:
  properties: [abelian-homeomorphism-group, compact-open-homeo-group, locally-one-euclidean]
status: lean
lean: TopologyByExample.LineBridges.Pattern.periods
---
## Statement

Let $(q_n)$ be an injective dense sequence in $\mathbb R$, and
let $S\subseteq\mathbb R$ be nonempty. Suppose the marks
$p_{sn}=s+q_n$ for $s\in S$ and $n\in\mathbb N$ are distinct.
Apply the [construction by rows of bridges](line-bridges-constant.md)
using the charts $x\mapsto p_{sn}+x$.

The homeomorphism group consists exactly of the translations by
periods $t$ of $S$, meaning $t+S=S$. A translation carries each
bridge $b_{sn}$ to $b_{t+s,n}$.

## Proof

A homeomorphism carries a chosen row $s$ to a row $r$, preserving
the order of the marks, and
[restricts to a homeomorphism of the line](line-bridges-trivial-stabilizer.md).
On the dense set of marks in row $s$ its displacement is $t=r-s$,
so it is translation by $t$ on the whole line. Initial marks
are permuted, whence $t+S=S$. The image of each initial mark
determines the images of the remaining vertices of the same ray.

Conversely, a translation with $t+S=S$ extends by the displayed
rule. Basic neighbourhoods at a bridge go to basic neighbourhoods
of the same size at its image, so the extension is a homeomorphism.
Composition adds the displacements. $\blacksquare$
