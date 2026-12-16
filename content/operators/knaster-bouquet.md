---
name: Knaster–Kuratowski bouquet
arity: 1
lean: TopologyByExample.KnasterDowkerBouquet {arg1}
notation: 'B_K({arg1})'
phrase: the Knaster–Kuratowski bouquet over {arg1}
---
## Definition

Take the [Knaster–Kuratowski fan](../spaces/knaster-kuratowski-fan/index.md)
$K$ with its Euclidean metric, apex $p$ and a foot $b$ at height zero
over an endpoint of a complementary interval of the Cantor set.
Write $P=K\setminus\{p,b\}$.

For each $x$ in a space $X$, attach a copy of $K$ to $X$ at $x$ by
its foot, and identify the apices to a single point $a$. The **Knaster–Kuratowski
bouquet** $B_K(X)$ consists of $X$, the point $a$ and the open petals
$\{x\}\times P$, each with its original topology. Use the following
neighbourhood bases.

* At $a$ take $a$ together with all $(y,z)$ for which $d(z,p)<r$.
* At $x\in X$ take an open neighbourhood $V$ in $X$ together with all
  $(y,z)$ for which $y\in V$ and $d(z,b)<r$.

Here $r$ ranges over positive reals. In particular $X$ is a closed
subspace, and the bouquet over the empty space is a singleton.
