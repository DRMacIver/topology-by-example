---
name: Closed discrete subspaces in extensions by isolated points
kind: general
concerns: {properties: [projectively-sigma-compact, projectively-menger, projectively-hurewicz, projectively-rothberger, projectively-gamma]}
status: lean
lean: TopologyByExample.Projectively.IsolatedRetraction.closed_discrete
---
## Statement

Suppose $p:E\to X$ is continuous with a continuous section $i:X\to E$.
Every point outside $i[X]$ is isolated. Suppose also that $p$ has a section
$s:X\to E$ whose values are closed isolated points.

If $E$ has one of the [five projective covering properties](projective-selection-continuous-images.md),
then every closed discrete subspace of $E$ has it.

## Proof

Let $D$ be closed discrete in $E$. We can suppose $D$ is nonempty, as
[countable spaces suffice](projective-selection-countable-images.md).
The trace $A=i^{-1}[D]$ is closed discrete in $X$. We claim $s[A]$
is closed in $E$. Above $X\setminus A$ there is nothing to check. For
$x\in A$, pull back an open neighbourhood of $x$ meeting $A$ only in $x$.
Deleting the closed point $s(x)$ leaves an open neighbourhood of every
other point above $x$, disjoint from $s[A]$.

The set $D\setminus i[X]$ is closed in $E$, since it is a subset of a
closed discrete subspace. Thus
$$
B=s[A]\cup(D\setminus i[X])
$$
is closed and consists of isolated points. It is nonempty and clopen,
so the identity on $B$ extends by a constant elsewhere to a retraction.
Consequently $B$ [inherits the property](projective-selection-continuous-images.md).

Two maps from $B$ to $D$ suffice to cover $D$. Use $b\mapsto b$ and
$b\mapsto i(p(b))$ wherever their values belong to $D$, with a fixed value
in $D$ otherwise. The first map covers $D\setminus i[X]$ and the second
covers $D\cap i[X]$. Both are continuous by discreteness. Apply the
[theorem on images of a single space](projective-selection-countable-images.md). $\blacksquare$
