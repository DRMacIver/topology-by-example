---
name: Pseudometric images of δ-spaces have strong measure zero
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.strongMeasureZero_range
---
## Statement

A subset $S$ of a pseudometric space $M$ has *strong measure zero*
if for every sequence of positive radii $(\varepsilon_k)_{k\in\mathbb N}$
there are centres $c_k\in M$ such that
$$
S\subseteq\bigcup_k B(c_k,\varepsilon_k).
$$

If $X$ has the [$\delta$ property](delta-cover-by-finite-tests.md)
and $f:X\to M$ is continuous with $M$ a nonempty pseudometric space,
then $f[X]$ has strong measure zero.

## Proof

Partition the given radii into blocks indexed by $n\in\mathbb N$,
with $n+1$ entries in block $n$. Let $r_n$ be its least radius.
For $A\subseteq X$ let $P_n(A)$ say that every finite $F\subseteq A$
with
$$
d(f(x),f(y))\ge r_n\quad\text{for all distinct }x,y\in F
$$
has at most $n+1$ points.

These conditions hold for the empty set and are determined by finite
subsets. Given a finite set $E$, take $n=|E|$. The inverse image of the
union of the balls of radius $r_n/2$ about $f[E]$ is open and contains
$E$. It satisfies $P_n$ since each ball can contain the image of at most
one point of such an $F$.

By the [covering lemma](delta-cover-by-finite-tests.md), write
$X=\bigcup_n A_n$ with $P_n(A_n)$. For each $n$ choose a set $F$
as above in $A_n$ of largest possible size. The open balls of radius
$r_n$ about $f[F]$ cover $f[A_n]$, since any missed point would
allow an enlargement. Use a different entry of block $n$ for each
of these centres and choose any centres for unused entries. The
prescribed balls cover $f[X]$. $\blacksquare$
