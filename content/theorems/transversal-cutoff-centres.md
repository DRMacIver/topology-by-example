---
name: 'Countably many coordinate fibres cover the centres of large traces'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.FiniteCutoffs.Tests.cover
---
## Statement

Let $Z=2^{\mathbb N}$ be the [Cantor set](../spaces/cantor-set/index.md)
and $I$ a finite set. Give each point $y$ of a set $Y$ a label
$\lambda(y)\in Z^I$. Fix sets $T_n\subseteq Y$ for $n\in\mathbb N$
and $L_{i,w}\subseteq Y$ for $i\in I$ and $w\in Z$.

A set $A\subseteq Y$ *passes the tests* if both conditions hold.

* For every $n$, the set $A\setminus T_n$ is finite.
* For each $i\in I$ and $w\in Z$ there is a depth $m$ such that
  every $y\in A$ with $\lambda_i(y)\restriction m=w\restriction m$
  belongs to $L_{i,w}$.

Let $(S_r)_{r\in\mathbb N}$ be sets passing the tests. They may
overlap, repeat and be finite. Call a set $A$ *large* if the set of
indices $r$ for which $A\cap S_r$ is infinite is itself infinite.
Suppose no large set passes the tests.

Suppose $\chi:Z\to\Gamma$ satisfies the
[simultaneous colouring condition](transversal-cutoff-colouring.md).
A colour $c\in\Gamma$ is *safe* for the rows if for every $w\in Z$
of colour $c$ we have
$$
 S_r\subseteq L_{i,w}\qquad\text{for every }i\in I,\ r\in\mathbb N.
$$
Assume there is a safe colour $c$.

An *assignment* is a set $a\subseteq I\times Z$ of prescriptions.
A tuple $z\in Z^I$ *matches* $a$ if $z_i=w$ for every $(i,w)\in a$.
Conflicting prescriptions at one coordinate give no matching tuple.
A coordinate $i$ is *free* if there is no prescription at $i$.
Write $B_n(z)$ for the box of tuples agreeing with $z$ below $n$
in every coordinate. Put
$$
 D_a(z,n)=\lambda^{-1}[B_n(z)]\cap
           \bigcap_{(i,w)\in a}L_{i,w}.
$$
A *centre* for $a$ is a matching tuple $z$ for which $D_a(z,n)$ is
large at every depth $n$.

For every assignment $a$ there is a countable $E\subseteq Z$ such
that each centre $z$ for $a$ has $z_i\in E$ at some free coordinate
$i$.

## Proof

The set $K$ of centres is closed in $Z^I$. Each matching equation is
closed. At a fixed depth $n$, the set $D_a(z,n)$ is unchanged as
$z$ varies in $B_n(z)$, so failure of largeness there excludes a
whole neighbourhood from $K$.

We show that a centre with colour $c$ at all free coordinates would
give a large set passing the tests. Suppose $z$ is such a centre.

*Choosing the traces.* For each $n$ choose $r_n>n$ with
$S_{r_n}\cap D_a(z,n)$ infinite. Set
$$
 A_n=S_{r_n}\cap D_a(z,n)\cap\bigcap_{m\le n}T_m.
$$
The last intersection discards only finitely many points, since
$S_{r_n}$ passes the tests. Thus $A=\bigcup_n A_n$ meets $S_{r_n}$
in an infinite set for every $n$. The indices $r_n$ are unbounded,
so $A$ is large.

*Passing the tests.* For fixed $m$, only the first $m$ traces can
contribute points outside $T_m$, and each contributes only finitely
many. At coordinate $i$ every $A_n$ lies in $L_{i,z_i}$. On a
prescribed coordinate this follows from matching and the definition
of $D_a(z,n)$. On a free coordinate it follows from $\chi(z_i)=c$
and safety on all the rows.

For $w\ne z_i$ choose a bit $b$ where $w$ and $z_i$ differ. For
$n>b$ the labels in $A_n$ agree with $z_i$ at that bit in coordinate
$i$. For each $n\le b$ take a depth witnessing the test at $i,w$
for $S_{r_n}$. A common depth greater than $b$ and at least as large
as all these depths works for $A$.

This contradicts the assumption on large sets. In particular, if
there are no free coordinates, there are no centres, since the
requirement on the colours of the free coordinates is then vacuous.
Apply the [covering theorem for closed sets](transversal-cutoff-fibres.md)
to $K$ with $J$ the set of free coordinates and colour $c$.
The resulting $E$ has the required property. $\blacksquare$
