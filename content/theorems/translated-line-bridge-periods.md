---
name: 'The homeomorphisms of a line with translated rows of bridges are the translations by periods'
kind: general
concerns:
  properties: [abelian-homeomorphism-group, compact-open-homeo-group, locally-one-euclidean]
status: lean
lean: TopologyByExample.LineBridges.Pattern.classification
---
## Statement

Let $(q_n)$ be an injective dense sequence in $\mathbb R$, and
let $S\subseteq\mathbb R$ be nonempty. Suppose the marks
$p_{sn}=s+q_n$ for $s\in S$ and $n\in\mathbb N$ are distinct.
Apply the [construction by rows of bridges](line-bridges-constant.md)
to the line, using the charts $x\mapsto p_{sn}+x$. It adjoins a bridge
$b_{sn}$ between $p_{sn}$ and $p_{s,n+1}$ for all $s\in S$ and
$n\in\mathbb N$. We call the result the *line with translated rows of
bridges* and $S$ its set of *offsets*.

A *period* of $S$ is a real number $t$ with $t+S=S$. For each period
$t$ there is exactly one homeomorphism of the space onto itself which
is $x\mapsto t+x$ on the line. It carries each bridge $b_{sn}$ to
$b_{t+s,n}$. There are no other homeomorphisms, and composing two of
them adds their periods.

## Proof

Join two distinct points by an edge if they have no disjoint
neighbourhoods. As in the
[proof for a single dense row](line-bridges-trivial-stabilizer.md),
the edges form the rays $p_{s0},b_{s0},p_{s1},b_{s1},\ldots$ for
$s\in S$. A homeomorphism carries rays to rays in order. Thus it
permutes the bridges and restricts to a homeomorphism of the line,
and it carries the marks of a chosen row $s$ in order to those of a
row $r$. On the dense set of marks in row $s$ its displacement is $t=r-s$,
so it is translation by $t$ on the whole line. Initial marks
are permuted, whence $t+S=S$. The image of each initial mark
determines the images of the remaining vertices of the same ray.

Conversely, a translation with $t+S=S$ extends by the displayed
rule. Basic neighbourhoods at a bridge go to basic neighbourhoods
of the same size at its image, so the extension is a homeomorphism.
Composition adds the displacements. $\blacksquare$
