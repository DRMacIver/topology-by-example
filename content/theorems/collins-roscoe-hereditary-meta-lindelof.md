---
name: 'Collins–Roscoe spaces are hereditarily meta-Lindelöf'
kind: general
concerns: {properties: [meta-lindelof]}
status: lean
lean: TopologyByExample.WeakProduct.hereditary_meta
references:
  - source: qagt-v35n1-p1-tkachuk
    locator: 'Paragraph after Theorem 4.26, p. 15'
---
## Statement

Every subspace of a [Collins–Roscoe](weak-products-collins-roscoe.md)
space is Collins–Roscoe and [meta-Lindelöf](../properties/meta-lindelof.md).

## Proof

Taking traces of the families $\mathcal G(y)$ on a subspace gives
the Collins–Roscoe condition there. It suffices to show that a
space with such families is meta-Lindelöf.

Well-order an open cover and let $U(x)$ be its first member
containing $x$. Choose an open $V(x)$ with $x\in V(x)\subseteq U(x)$
so that for every $y\in V(x)$ some $P\in\mathcal G(y)$ satisfies
$x\in P\subseteq U(x)$. For each cover member $U$ take
$$
W(U)=\bigcup_{x:\,U(x)=U} V(x).
$$
These sets form an open refinement covering the space.

If $y\in W(U)$, choose $x$ and $P$ as above. Then $U$ is the
first cover member containing $P$, since any such member also
contains $x$. Thus every possible $U$ is determined by a member
of the countable family $\mathcal G(y)$. This proves point-countability. $\blacksquare$
