---
name: Point stabilizers of products
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~arg1.nontrivial-point-stabilizers, result.nontrivial-point-stabilizers]
  - [~arg2.nontrivial-point-stabilizers, result.nontrivial-point-stabilizers]
  - [~arg1.connected, ~arg1.t0, ~arg1.alexandrov, ~arg2.t1, ~arg2.connected, ~result.nontrivial-point-stabilizers, arg1.nontrivial-point-stabilizers, arg2.nontrivial-point-stabilizers]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.stabilizer_of_prod
lean_proof: >-
  ⟨TopologyByExample.HomeoGroups.prod_stabilizer_left,
  TopologyByExample.HomeoGroups.prod_stabilizer_right,
  fun a b c d e ↦ by
    let := a; let := b; let := c; let := d; let := e
    exact TopologyByExample.HomeoGroups.stabilizer_of_prod⟩
---
## Statement

If one of two nonempty spaces $X$ and $Y$ has
[nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md), so does the
[product](../operators/product.md) $X\times Y$.

Conversely, suppose that the nonempty spaces $X$ and $Y$ are [connected](../properties/connected.md), that $X$ is
[$T_0$](../properties/t0.md) and [Alexandrov](../properties/alexandrov.md), and that $Y$ is
[$T_1$](../properties/t1.md). If $X\times Y$ has nontrivial point stabilizers, so does $X$ or $Y$.

The same holds with the two factors exchanged.

## Proof

If $f\ne\operatorname{id}$ is a homeomorphism of $X$ fixing $x$, then $f\times\operatorname{id}$ is a
homeomorphism of $X\times Y$ other than the identity, and it fixes $(x,y)$ for every $y$. The
argument for $Y$ is the same.

For the converse, suppose that only the identity fixes some $x\in X$ and only the identity fixes
some $y\in Y$. Under the stated hypotheses
[every homeomorphism of the product has the form $f\times g$](product-split-alexandrov.md) for
homeomorphisms $f$ of $X$ and $g$ of $Y$. If it fixes $(x,y)$ then $f(x)=x$ and $g(y)=y$, so both
$f$ and $g$ are the identity. Thus only the identity fixes $(x,y)$.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
