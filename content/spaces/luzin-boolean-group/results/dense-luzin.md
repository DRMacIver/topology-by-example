---
name: A dense Luzin subset of the cube
status: lean
lean: TopologyByExample.LuzinBoolean.dense_luzin
order: 4
references:
  - {source: malykhin-1981-luzin, locator: "Abstract, Theorem 2", note: "Dense Luzin subgroups of Boolean groups under CH."}
---
## Statement

The subgroup $G$ is dense in $K$ and is a Luzin set there. It is
uncountable and meets every meagre subset of $K$ in at most countably
many points.

## Proof

The rows are distinct by the [tests on countable sets](tests.md).
Each nonempty cylinder contains rows of arbitrarily high index.
Indeed, the constant code repeating its pattern occurs arbitrarily late,
and beyond the finite support condition 2 in the [definition](../index.md)
applies. In particular $G$ is dense.

Let $D$ be a dense open subset of $K$. By the countable dense subset
used in the [construction](construction.md), we can take a dense union
of countably many cylinders inside $D$. This union is $U(q_i)$ for some
$i$. Bound $i$ and the countable set $S(q_i)$ by $b<\omega_1$.
Condition 3 puts $r_\alpha+G_\alpha$ inside $D$ for every $\alpha>b$.
Each nonempty sum belongs to the coset indexed by its largest row.
Thus $G\setminus D\subseteq G_{b+1}$ is countable.

Each meagre subset of the cube lies in a countable union of closed
nowhere dense sets. Apply the last paragraph to their complements.
$\blacksquare$
