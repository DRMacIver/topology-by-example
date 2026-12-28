---
value: false
status: lean
lean: TopologyByExample.ScottCliqueIncidence.not_metacompactSpace
---
*Every uncountable set of labels contains an infinite clique.* Let
$A\subseteq I$ be uncountable and put
$$
B=\{i\in A:\{j\in A:i<j\}\text{ is countable}\}.
$$
The set $B$ is countable. Apart from a possible least element, each
$j\in B$ exceeds some $i\in B$ in lexicographic order. The prefix of
$j$ through the first differing digit determines a cylinder consisting
of all sequences with that prefix. All its members exceed $i$. Thus
this cylinder meets $A$ in only countably many points, and there are
just countably many cylinders.

Take the $\prec$-least $i$ in $A\setminus B$. Uncountably many
$j\in A\setminus B$ satisfy $i<j$, and each also satisfies $i\prec j$.
Repeat with this uncountable set of larger labels in place of $A$.
The chosen sequence increases strictly in both orders, so its range
is an infinite clique.

*No choice of thresholds gives finite overlap.* Let $f\colon I\to\mathbb N$.
There are only countably many finite words, while $I$ is uncountable
by the diagonal argument. Thus for some $w$ the labels $i$ with
$i\upharpoonright f(i)=w$ form an uncountable set. Take an infinite clique $C$
in that set. Then $(w,C)\in P_{i,f(i)}$ for every $i\in C$, violating
the [point-finite refinement criterion](../../theorems/scott-incidence-covers.md).
$\blacksquare$
