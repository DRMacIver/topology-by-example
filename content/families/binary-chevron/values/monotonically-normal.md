---
property: monotonically-normal
value: true
when: [chevron]
status: lean
lean: TopologyByExample.BinaryChevron.normalityOperator
lean_proof: '{ toT1Space := inferInstance, operator := TopologyByExample.BinaryChevron.normalityOperator h_chevron }'
references:
  - source: nyikos-1997-tree-topologies
    locator: '§4, Definition 4.1 and Theorem 4.2, pp. 18–19 of the preprint'
    note: 'monotone normality of the chevron topology'
---
The tree is [T₁](t1.md). Given $x\in U$ with $U$ open, choose
$N(x,F)\subseteq U$. This choice gives a
[monotone normality operator](../../../properties/monotonically-normal.md).

Indeed, suppose $z$ belongs to both $N(x,F)$ and $N(y,G)$. If neither
centre extends the other, the prescribed prefixes are comparable because
both are prefixes of $z$. Here an empty set of tests prescribes the
empty prefix. The centre with the longer prescribed prefix belongs to
the other neighbourhood, with either choice in case of a tie.

If the centres are comparable, name them so that $y$ extends $x$.
Every bit prescribed at $y$ must belong to $D_x$, since otherwise $z$
would strictly extend $x$. Thus $x\in N(y,G)$. In all cases one centre
belongs to the open set given at the other centre. $\blacksquare$
