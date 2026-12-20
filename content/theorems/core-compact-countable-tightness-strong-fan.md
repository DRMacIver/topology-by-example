---
name: Strong fan tightness in core-compact spaces
kind: implication
hypotheses: [core-compact, countable-tightness]
conclusion: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.CoreCompactSpace.strongFanTightness
---
## Statement

Every [core-compact](../properties/core-compact.md) space of
[countable tightness](../properties/countable-tightness.md) has
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Let $x\in\overline{A_n}$ for every $n\in\mathbb{N}$. Choose countable
$B_n\subseteq A_n$ with $x\in\overline{B_n}$. We adapt the
[proof of countable fan tightness](core-compact-countable-tightness-fan.md)
by reserving an infinite set of indices for each choice of points
$a_n\in B_n$.

There are only countably many finite initial segments of such choices,
since $\bigcup_n B_n$ is countable. Assign distinct natural numbers to
these segments. For each choice $a=(a_n)$, let $i_a(k)$ be the number
assigned to its initial segment of length $k$. The sets
$I_a=\{i_a(k):k\in\mathbb{N}\}$ are infinite. Any two distinct choices
have only finitely many common initial segments, so their sets of
indices intersect in a finite set.

Let $S$ consist of all cluster points of the sequences
$(a_{i_a(k)})_{k\in\mathbb{N}}$ as $a$ varies. For each open neighbourhood
$U$ of $x$, choose an open neighbourhood $V$ of $x$ way below $U$
and take $a_n\in B_n\cap V$ for every $n$. If $(a_{i_a(k)})$ had no
cluster point in $U$, each point of $U$ would have an open neighbourhood
containing only finitely many terms. Finitely many of these neighbourhoods
would cover $V$, which contains all the terms. Thus $x\in\overline S$.

By countable tightness choose a countable $C\subseteq S$ with
$x\in\overline C$. For each $y\in C$ choose a sequence as above with
cluster point $y$. List the distinct choices $a$ used, without repetitions.
For each $n$ take $b_n=a_n$ from the first choice on the list with
$n\in I_a$, or take any $b_n\in B_n$ if there is none. For each listed
$a$, the finitely many earlier choices use only finitely many indices
in $I_a$. Hence $\{b_n:n\in\mathbb{N}\}$ contains a tail of every
chosen sequence. Its closure contains $C$ and therefore $x$.
$\blacksquare$
