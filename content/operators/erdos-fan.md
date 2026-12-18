---
name: Erdős fan
arity: 1
lean: TopologyByExample.ErdosFan.Space {arg1}
notation: 'F_E({arg1})'
phrase: the Erdős fan over {arg1}
---
## Definition

Let $E$ be the [complete Erdős dispersion space](../spaces/complete-erdos-dispersion-space/index.md)
with its point at infinity $p$. For a metrizable space $X$, choose a compatible
metric on $X$, complete whenever possible. Give $E\times X$ the maximum product
metric $d$ and identify all the points of $\{p\}\times X$ to a single point
$a$, the *tip*. Write $q$ for the identification map and set $t(e,x)=d_E(e,p)$.
The **Erdős fan** $F_E(X)$ carries the metric
$$
D(q(u),q(v))=\min\{d(u,v),\ t(u)+t(v)\}.
$$
The fan on the empty space is empty. For a nonmetrizable label space we use
the same construction with the discrete topology on its underlying set.

## Notes

For nonempty $X$ the fan is [connected](../theorems/erdos-fan-connected.md).
Each branch $q[E\times\{x\}]$ contains the tip. Away from it, the
[metric](../theorems/erdos-fan-metrizable.md) gives the product topology on
the punctured space $E\setminus\{p\}$ times the label space with its chosen
metric. The distance to the tip is $t(e,x)$, independent of the label $x$.

For nonempty metrizable $X$, totally disconnected labels give a
[dispersion point](../theorems/erdos-fan-dispersion-point.md) and completely
metrizable labels give a [completely metrizable fan](../theorems/erdos-fan-completely-metrizable.md).
The labels can also be used to control
[separability](../theorems/erdos-fan-separable.md),
[category](../theorems/erdos-fan-second-category.md) and
[cardinality](../theorems/erdos-fan-cardinality.md).
