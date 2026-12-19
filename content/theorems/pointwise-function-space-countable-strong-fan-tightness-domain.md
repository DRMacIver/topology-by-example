---
name: A path in the target lets countable strong fan tightness detect the ω-Rothberger property
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.completely-regular, ~arg2.t1, ~result.countable-strong-fan-tightness, arg1.omega-rothberger, arg2.totally-path-disconnected]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.fanTightness_domain
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md) and let
$Y$ be a [$T_1$ space](../properties/t1.md) containing a
[nonconstant path](../properties/totally-path-disconnected.md).
If $C_p(X,Y)$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md),
then $X$ is [ω-Rothberger](../properties/omega-rothberger.md).

## Proof

Take a path $p$ from $a$ to $b$ with $a\ne b$, restricting the given
path if necessary. For a sequence of $\omega$-covers $\mathcal U_n$
of $X$, let $A_n$ consist of all continuous $g:X\to Y$ equal to $b$
outside some member of $\mathcal U_n$.

The constant $a$ lies in $\overline{A_n}$. Indeed, given a finite
set $F$ choose $U\in\mathcal U_n$ containing $F$. For each $x\in F$
choose a continuous $[0,1]$-valued function vanishing at $x$ and
equal to $1$ off $U$. Composing their product with $p$ gives a
member of $A_n$ taking value $a$ on $F$.

Select one member of each $A_n$ so the constant $a$ remains
in the closure of all chosen functions. For each chosen $g\in A_n$
take one witnessing $U\in\mathcal U_n$. Given any finite $F$,
the open test $g(x)\ne b$ for every $x\in F$ holds for some chosen
$g$. Its witnessing set contains $F$, so these sets form an
$\omega$-cover. $\blacksquare$
