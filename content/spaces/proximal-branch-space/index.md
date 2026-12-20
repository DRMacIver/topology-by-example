---
name: Proximal branch space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ProximalTree.Point
  module: TopologyByExample.Spaces.PairProximalTree
forms:
  subject: the proximal branch space
---
## Definition

Put $B=\mathbb N^{\omega_1}$ and $J=\omega_1\times B$.
For a branch $b\in B$ write $j_\alpha(b)=(\alpha,b_{<\alpha})$,
where $b_{<\alpha}$ agrees with $b$ below $\alpha$ and is zero
elsewhere. Write $J_b=\{j_\alpha(b):\alpha<\omega_1\}$.
For each $\alpha<\omega_1$ fix a sequence $e_\alpha$ in $\omega_1$
whose range contains every ordinal up to and including $\alpha$.

The points of $X$ and their supports $S(x)\subseteq J$ are as follows.

* Each countable $A\subseteq J$ gives a point $p_A$ with support $A$.
* For each $b\in B$ and $n\in\mathbb N$ there is a point $q_{b,n}$
  with support $J_b$.
* For each $b,n$ and $t<\omega_1$ there is a point $r_{b,n,t}$ with
  support $\{j_\alpha(b):e_\alpha(n)\ne t\}$.

Use the topology of pointwise convergence on the following discrete
coordinates. A basic neighbourhood specifies the values of finitely
many of them.

* For $j\in J$ record whether $j\in S(x)$.
* For $b\in B$ record $n$ at $q_{b,n}$ and $r_{b,n,t}$, with a
  separate default value at all other points.
* For $b\in B$ and $t<\omega_1$ record whether $x=r_{b,n,t}$ for
  some $n$.

## Description

This space is [proximal](proximal.md) and
[does not embed in any topological $W$-group](embeds-in-w-group.md).
