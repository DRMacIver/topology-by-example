---
name: 'One base suited to three lifting arguments'
kind: general
concerns:
  properties: [zero-dimensional, completely-regular]
status: lean
lean: TopologyByExample.MooreTraces.suitable
references:
  - source: van-douwen-przymusinski-1980-separable
    locator: '4.4–4.5 and 4.9–4.11, pp. 154–155'
---
## Statement

If $X$ has a base of size at most an infinite cardinal $\kappa$,
it has a base $\mathcal B$ of size at most $\kappa$ satisfying
all the following conditions.

* If $X$ is [zero-dimensional](../properties/zero-dimensional.md),
  the clopen members of $\mathcal B$ form a base.
* If $X$ is [completely regular](../properties/completely-regular.md),
  each $x\in B\in\mathcal B$ has a
  [nested family](../families/moore-trace-extensions/index.md)
  of members of $\mathcal B$ inside $B$.
* If $X$ is quasi-developable, $\mathcal B$ contains all the members
  of a sequence of [open families with the unique-member property](moore-trace-unique-families.md).

## Proof

Start with a base $\mathcal D$ of size at most $\kappa$.

In the zero-dimensional case choose a
[small subfamily](moore-trace-smaller-base.md)
of the clopen base still forming a base and adjoin it.
In the quasi-developable case adjoin the
[small families with unique members](moore-trace-unique-families.md).

In the completely regular case consider pairs $V,U\in\mathcal D$.
Whenever possible choose a continuous $f:X\to\mathbb R$
with $f<1/2$ on $V$ and $f=1$ off $U$.
Adjoin all $\{f<q\}$ for rational $1/2<q<1$.
These are at most $\kappa$ open sets.
For $x$ in any member of the enlarged base take
$U\in\mathcal D$ around $x$ inside that member.
Complete regularity gives a function vanishing at $x$
and equal to one off $U$. Take $V\in\mathcal D$ around
$x$ where it is less than $1/2$.
The function chosen for $(V,U)$ therefore supplies a nested
family at $x$. Indeed the closure of $\{f<r\}$ lies in
$\{f\le r\}\subseteq\{f<s\}$ whenever $r<s$.

All the added sets are open. The original base remains
available to refine every new neighbourhood. $\blacksquare$
