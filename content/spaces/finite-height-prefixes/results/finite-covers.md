---
name: Finite covers inside the first cylinders
status: lean
lean: TopologyByExample.FinitePrefixBounds.obstruction
---
## Statement

Let $\mathcal B=\bigcup_n\mathcal B_n$ be a countable union of
point-finite families of subsets of the [finite-height prefix
space](../index.md). There is a branch $x$ such that no finite
union of members of $\mathcal B$ contained in $B(x,1)$ is a
neighbourhood of $x$.

## Proof

Suppose instead that at each branch $x$ we can choose a finite
family $\mathcal F_x\subseteq\mathcal B$ with
$$
B(x,d(x))\subseteq\bigcup\mathcal F_x\subseteq B(x,1)
$$
for some $d(x)>0$. Choose $k(x)$ large enough that
$\mathcal F_x\subseteq\bigcup_{n\le k(x)}\mathcal B_n$.

For each nonempty $U\in\mathcal B$, the ordinals $x_0$ for which
$U\subseteq B(x,1)$ are bounded. Indeed, a branch $y\in U$ would
force $x_0=y_0$, and an isolated point $(b,m)\in U$ would force
$x_0\le b_0$. Number these ordinals injectively by natural numbers.
Let $c_U(x)$ be the number assigned to $x_0$ when defined, and zero
otherwise. Take $c_\varnothing$ to be constantly zero.

Apply the [common point lemma](../../bounded-prefixes/results/common-dot.md)
to the depths $d(x)$ and the finite sets of colours
$$
\{d,k\}\cup\{c_U:U\in\mathcal F_x\}.
$$
It gives infinitely many branches with distinct first coordinates
and a common sequence of bounds $b$. The depths on these branches
all have the same value $m$, and the layer bounds all have the same
value $r$. Whenever two of the branches use the same colour, it
takes the same value on both.

Thus $(b,m)$ belongs to $B(x,d(x))$ for every chosen branch.
Choose $U_x\in\mathcal F_x$ containing $(b,m)$. If two branches
used the same $U_x$, its colour would give them the same first
coordinate. So infinitely many distinct sets from
$\bigcup_{n\le r}\mathcal B_n$ contain $(b,m)$, contradicting
point-finiteness. $\blacksquare$
