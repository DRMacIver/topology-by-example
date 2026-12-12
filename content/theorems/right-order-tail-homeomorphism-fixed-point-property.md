---
name: Right-order tail extensions have the homeomorphism fixed-point property
kind: general
status: lean
lean: TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
concerns:
  properties: [homeomorphism-fixed-point-property]
---
## Statement

Let $Y$ be the disjoint union of a space $X$, possibly empty, and the set
$\omega_1$ of countable ordinals. Its open sets are the open subsets of $X$
and the unions of $X$ with initial segments of $\omega_1$. Then $Y$ has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Write $p \preceq q$ if every neighbourhood of $q$ contains $p$.
On the tail this is the ordinal order, since $X \cup [0,\alpha]$ is the
least open neighbourhood of $\alpha$. Every point of $X$ lies below
every ordinal, and no ordinal lies below a point of $X$ since $X$ is open.

Let $f$ be a homeomorphism of $Y$ onto itself. Put $h(x)=0$ for $x\in X$
and $h(\alpha)=\alpha$ on the tail. Starting at any ordinal $a_0<\omega_1$,
define
$$
a_{n+1}=\max\{h(f(a_n)),h(f^{-1}(a_n))\}.
$$
The supremum $b=\sup_n a_n$ is a countable ordinal. For every $n$,
$f(a_n)\preceq a_{n+1}\preceq b$ and $f^{-1}(a_n)\preceq a_{n+1}\preceq b$.
Since $f$ and $f^{-1}$ preserve this relation, both $f(b)$ and $f^{-1}(b)$
are upper bounds of the sequence. They therefore lie on the tail and
are at least $b$. Applying $f$ to $b\preceq f^{-1}(b)$ gives
$f(b)\preceq b$, so $f(b)=b$. $\blacksquare$
