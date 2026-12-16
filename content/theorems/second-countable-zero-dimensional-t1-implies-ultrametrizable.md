---
name: 'Second countable zero-dimensional T₁ spaces are ultrametrizable'
kind: implication
hypotheses: [second-countable, zero-dimensional, t1]
conclusion: ultrametrizable
status: lean
lean: TopologyByExample.UltrametrizableSpace.of_secondCountable_zeroDimensional
---
## Statement

Every [second countable](../properties/second-countable.md)
[zero-dimensional](../properties/zero-dimensional.md) [$T_1$](../properties/t1.md)
space is [ultrametrizable](../properties/ultrametrizable.md).

## Proof

Fix a countable basis $\mathcal B$. For each pair $U,V\in\mathcal B$
with $U\subseteq C\subseteq V$ for some clopen $C$, choose one such $C$.
The chosen sets form a basis. Indeed, given a point and an open
neighbourhood, take a basic neighbourhood $V$ inside it, then a clopen
neighbourhood inside $V$, and then a basic neighbourhood $U$ inside that.

List the clopen basis as $(C_n)_{n\ge0}$, allowing repetitions and
adding the empty set. The map
$$
x\longmapsto (\mathbf 1_{C_n}(x))_{n\ge0}
$$
is continuous into the countable power of the discrete two-point space.
The $T_1$ axiom and the basis property ensure injectivity, and each
$C_n$ is the inverse image of a cylinder. This gives an embedding, so
the [first-difference ultrametric](countable-power-discrete-ultrametrizable.md)
induces the original topology. $\blacksquare$
