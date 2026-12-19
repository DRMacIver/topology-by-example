---
name: 'Detecting $\omega$-Lindelöfness by pointwise convergence'
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.completely-regular, ~arg2.t1, ~result.countable-tightness, arg1.omega-lindelof, arg2.totally-path-disconnected]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.omega_or_totallyPathDisconnected
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md) and
$Y$ a [$T_1$ space](../properties/t1.md) with a
[nonconstant path](../properties/totally-path-disconnected.md).
If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has [countable tightness](../properties/countable-tightness.md),
then $X$ is [$\omega$-Lindelöf](../properties/omega-lindelof.md).

## Proof

Take a path $p$ from $a$ to $b$ with $a \ne b$, restricting and
reparametrising the given path if necessary. Given an open $\omega$-cover
$\mathcal U$ of $X$, let $A$ consist of all $g \in C_p(X,Y)$ that equal
$b$ outside some member of $\mathcal U$.

The constant function with value $a$ lies in $\overline A$. Indeed, choose
$U \in \mathcal U$ containing a given finite set $F$. For each $x \in F$,
complete regularity supplies a continuous $f_x \colon X \to [0,1]$ vanishing
at $x$ and equal to $1$ outside $U$. Composing their product with $p$ gives
a member of $A$ taking the value $a$ throughout $F$.

Choose a countable $B \subseteq A$ with the same constant function in its
closure. For each $g \in B$ choose $U_g \in \mathcal U$ outside which $g$
equals $b$. For every finite $F$ some $g \in B$ avoids $b$ on $F$, since
$Y \setminus \{b\}$ is an open neighbourhood of $a$. Then $F \subseteq U_g$,
so these sets form a countable $\omega$-subcover. $\blacksquare$
