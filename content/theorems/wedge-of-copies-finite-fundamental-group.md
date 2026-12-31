---
name: 'Wedges of copies of totally path disconnected $T_1$ spaces inherit finite fundamental groups'
kind: transfer
operator: wedge-of-copies
conditions: [arg1.nonempty]
clauses:
  - [~arg1.t1, ~arg1.totally-path-disconnected, ~arg2.finite-fundamental-group, result.finite-fundamental-group]
status: lean
lean: TopologyByExample.WedgeOfCopies.finiteFundamentalGroup
lean_proof: "fun t p f ↦ @TopologyByExample.WedgeOfCopies.finiteFundamentalGroup X Y _ _ inferInstance t p f"
---
## Statement

Let $X$ be a nonempty [$T_1$](../properties/t1.md)
[totally path disconnected](../properties/totally-path-disconnected.md)
space and $L$ any space. If $L$ has
[finite fundamental groups](../properties/finite-fundamental-group.md),
then so does the [wedge of copies](../operators/wedge-of-copies.md)
$X\bowtie L$ of $X$ over $L$.

## Proof

If $L$ is empty, the wedge is empty and the conclusion is vacuous.
Otherwise let $x_0$ be the chosen basepoint of $X$. The projection
to $X$ is continuous, so every loop lies in a single fibre. The
fibre over $x_0$ is a singleton, so every loop at the vertex is constant. Since $X$ is $T_1$, the complement
of $x_0$ is open. Away from the vertex the wedge therefore has
the product topology, so each other fibre is homeomorphic to $L$.

Thus every loop at a nonvertex point lifts to a loop at the
corresponding label in $L$. The fibre inclusion induces a surjection
of fundamental groups, and the domain is finite. $\blacksquare$
