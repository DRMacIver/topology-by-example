---
name: Incompatible coordinate bounds in the product of rays
kind: general
status: lean
lean: TopologyByExample.Gate.no_compatible_functions
---
## Statement

On $P=[0,\infty)^{\mathbb N}$ with the product topology, there is no
sequence of continuous functions $u_i:P\to[0,1]$ satisfying both of
the following.

* Each $x\in P$ has $u_i(x)=1$ for arbitrarily large $i$.
* Whenever $i<j$ and $u_i(x),u_j(x)>0$, one has $x_i<j$.

## Proof

Suppose such functions exist. Put
$$
a(x)=\max\{1,x_0,x_1\},\qquad
v_i(x)=\max\{0,i-a(x)\}\,u_i(x).
$$
Each $x$ has some $v_i(x)\ge1$, by choosing $i>a(x)+1$ with
$u_i(x)=1$. [Thin these weights](locally-finite-weight-thinning.md)
to a locally finite family $p_i$ still taking value one somewhere
in the sequence at each point. If $p_i(x)>0$ then $i>a(x)$ and
$u_i(x)>0$. Thus simultaneous positivity at $i<j$ requires $x_i<j$.

On $P\times[0,1]$ use $z(x,t)=t$ and the functions $(x,t)\mapsto p_i(x)$.
Their restrictions to the middle level satisfy all the conditions
excluded by the [crossing label obstruction](crossing-label-obstruction.md).
$\blacksquare$
