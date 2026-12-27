---
name: Testing productive Lindelöfness with small partners
kind: general
concerns: {properties: [productively-lindelof, lindelof]}
status: lean
lean: TopologyByExample.ProductivelyLindelof.of_small
---
## Statement

To test whether $X$ is [productively Lindelöf](../properties/productively-lindelof.md), it suffices to consider [Lindelöf](../properties/lindelof.md) partners
that can be injected into the power set of $X\times\mathbb N$.

## Proof

Take a nonempty Lindelöf space $Y$ and an open cover of $X\times Y$.
For each $x\in X$ choose countably many open rectangles $U_{x,n}\times V_{x,n}$
refining the cover and covering $\{x\}\times Y$. This is possible since
the slice is Lindelöf. Record
$$
q(y)=\{(x,n):y\in V_{x,n}\}
$$
and give the range $Z$ the quotient topology for $q$. Then $Z$ is Lindelöf.
The rectangles
$$
U_{x,n}\times\{z\in Z:(x,n)\in z\}
$$
are open and cover $X\times Z$. A countable subcover pulls back to
countably many of the original rectangles covering $X\times Y$. Taking
one cover member containing each chosen rectangle suffices. For empty
$Y$ the product is empty. $\blacksquare$
