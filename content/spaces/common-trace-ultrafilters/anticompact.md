---
value: true
status: lean
lean: instance
---
Let $K$ be compact. It contains only finitely many free ultrafilters,
since the set of all free ultrafilters is
[closed and discrete](sigma-closed-discrete.md).

Suppose $K\cap\mathbb N$ is infinite. Choose an infinite
$B\subseteq K\cap\mathbb N$ belonging to none of the free ultrafilters
in $K$ and not belonging to $F$. To do so, treat these finitely many
ultrafilters in turn. Split the current infinite set into two infinite
parts and keep one outside the next ultrafilter. Shrinking preserves
all the previous exclusions.

The set of ultrafilters containing $\mathbb N\setminus B$ is open
since its trace is precisely $\mathbb N\setminus B\in F$. Its
intersection with $K$ is $K\setminus B$, so $B$ is closed in $K$.
Also, for each $b\in B$ the open set
$(\mathbb N\setminus B)\cup\{b\}$ meets $B$ only at $b$.
This makes $B$ an infinite compact discrete space, a contradiction.
Thus $K$ is finite. $\blacksquare$
