---
name: Avoiding null sets in every finite power
order: 1
status: lean
lean: TopologyByExample.SierpinskiDensity.exists_system
---
## Statement

Under the continuum hypothesis there is a sequence $(x_\alpha)_{\alpha<\omega_1}$
of distinct irrational numbers in $(0,1)$ satisfying the null set
condition in the [definition of the space](../index.md).

## Proof

For each positive integer $n$, list the Borel null sets in $\mathbb R^n$
as $(N^n_\beta)_{\beta<\omega_1}$, allowing repetitions. There are at
most continuum many Borel sets, since each can be coded by a countable
tree of unions and complements starting from a countable base.

At stage $\alpha$, consider every $n\ge 1$ and every $\beta\le\alpha$.
In $N^n_\beta$ fix all but one of the coordinates to values chosen at
earlier stages, in every possible way. Whenever the resulting section
on the remaining coordinate has measure zero, exclude it from the
choices for $x_\alpha$. There are countably many such exclusions since
$\alpha$ is countable. We can therefore choose $x_\alpha$ in $(0,1)$
avoiding them all, the rationals and the earlier points.

We prove the required property by induction on $n$. It suffices to
consider the listed sets since every null set is contained in a Borel
null set. For $n=1$ every $x_\alpha$ with $\alpha\ge\beta$ avoids
$N^1_\beta$ by construction.

For $N^{n+1}_\beta$, consider each of the $n+1$ choices of the free
coordinate in turn. By Fubini's theorem the $n$-tuples determining a
section of positive measure form a null set. Take a countable ordinal
$\gamma\ge\beta$ at least as large as all the bounds given by induction
for these finitely many null sets. In any tuple of $n+1$ points with
distinct indices at least $\gamma$, consider the coordinate with
largest index. The other coordinates were chosen earlier and give a
null section. The last point chosen therefore avoids that section,
as required. $\blacksquare$
