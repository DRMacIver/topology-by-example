---
name: A Sierpiński join of nonempty spaces is path connected and strongly connected
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - result.path-connected
- - result.strongly-connected
status: lean
lean: TopologyByExample.SierpinskiJoin.pathPreconnectedSpace
lean_proof: "⟨TopologyByExample.SierpinskiJoin.pathPreconnectedSpace, TopologyByExample.SierpinskiJoin.stronglyConnectedSpace⟩"
---
## Statement

If $X$ and $Y$ are nonempty, then $X \triangleleft Y$ is [path connected](../properties/path-connected.md) and [strongly connected](../properties/strongly-connected.md).

## Proof

Pick $x_0 \in X$ and $y_0 \in Y$. For any $x \in X$ and $y \in Y$, $y$ specialises to $x$, so there is a continuous path from $y$ to $x$. Composing paths through $x_0$ and $y_0$ joins any two points of $X \triangleleft Y$, making $X \triangleleft Y$ path connected. Moreover, any continuous real-valued function takes the same value at $y$ and $x$ whenever $y$ specialises to $x$, hence is constant on $X \triangleleft Y$. $\blacksquare$
