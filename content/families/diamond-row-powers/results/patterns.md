---
name: 'Simultaneous patterns on a countable family of tuples'
order: 2
status: lean
lean: TopologyByExample.DiamondRows.Construction.simultaneous
---
## Statement

Let $m>0$ and let $\mathcal F$ be an uncountable family of ordered
$m$-tuples of distinct columns with pairwise disjoint ranges.
There are a countable $\mathcal G\subseteq\mathcal F$ and a countable
$E\subseteq X_C$ with the following property. For every finite set
$A\subseteq X_C\setminus E$ and words $w_y\in 2^m$ for $y\in A$,
a single $s\in\mathcal G$ satisfies $y[s]=w_y$ for every $y\in A$.

## Proof

*Approximating tuples.* For each countable ordinal $c$, consider
every finite $K\subseteq c$ and every list of $m$ bit patterns on
$K$. Look at the tuples $s\in\mathcal F$ for which the rows
$x_{s(i)}$ realise the list on $K$. If there are only finitely many
such tuples, retain them all. Otherwise retain a countably infinite
subfamily. Choose $f(c)>c$ above all entries of all tuples retained
for this $c$. Enlarge $f(c)$ to bound the codes of all $m$-tuples
below $c$.

Take a correct guess of $m$ and the codes of $\mathcal F$ at a
nonzero limit ordinal $a$ closed under $f$ and successor. Thus the
decoded family consists of precisely the members of $\mathcal F$
below $a$. Choose $t\in\mathcal F$ whose labels all refer to blocks
at or after $a$. This excludes only countably many tuples, since
their ranges are disjoint. The entries of $t$ are at least $a$.

For every finite $K\subseteq a$, infinitely many tuples below $a$
match the rows of $t$ on $K$. Indeed take $c<a$ above $K$. Had there
been only finitely many matches in $\mathcal F$, we would have retained
$t$ itself below $f(c)$. Exhaust $a$ by an increasing sequence of finite
sets. Choosing a distinct match each time gives a sequence whose rows
in position $i$ converge to $p_i$, the row $x_{t(i)}$ truncated to
zero from $a$ onward. The approximating rows already vanish there.

*Admissibility.* The block consisting of the $p_i$ with repetitions
preserves every earlier test. For a test registered at $b<a$, truncate
all rows from blocks strictly after $b$ at $a$. This leaves the rows
of the intervening blocks unchanged and adds the $p_i$ to the image.
The tested columns lie below $b$, so the simultaneous pattern
requirement passes to this image by choosing one preimage for each
requested row.

The [recursion](construction.md) must therefore register some test at
$a$. Take its tuples for $\mathcal G$ and the rows of blocks up to
and including $a$ for $E$. The test requirement gives the conclusion.
$\blacksquare$
