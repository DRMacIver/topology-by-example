---
name: 'Injective labels and tall cofinite-capture ideals give equivalent incidence tests'
kind: general
concerns:
  properties: [alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.Overlap.halfFor_onFamily_iff_tall
---
## Statement

Fix a family $\mathcal R$ of finite subsets of $\mathbb N$.
An array $(S_n)$ *admits labels in $\mathcal R$* if there is an
injection $b:\mathbb N\to\mathbb N$ such that $b[F]\in\mathcal R$
whenever $F$ is finite and $\bigcap_{n\in F} S_n$ is nonempty.
The *test for $\mathcal R$* at $x$ requires that for every such
array of countably infinite sets converging to $x$, some set $A$
converging to $x$ contains almost all of each of infinitely many
$S_n$. Here a set converges to $x$ if each neighbourhood of $x$
misses only finitely many of its points. In particular every finite
set converges to $x$.

The test is equivalent to the following condition with the original
labels. Consider any array of countable sets converging to $x$,
allowing finite sets, for which $F\in\mathcal R$ whenever
$\bigcap_{n\in F}S_n$ is nonempty and $F$ is finite. Its
*cofinite-capture ideal* consists of those $I\subseteq\mathbb N$
for which some $A$ converging to $x$ has $S_i\setminus A$ finite
for all $i\in I$. Require this ideal to be *tall*, meaning that
each infinite set of indices has an infinite subset in the ideal.

## Proof

*Injected labels give tallness.* Fix an infinite set of indices.
If infinitely many corresponding rows are finite then the empty
set captures all of those rows cofinitely. Otherwise enumerate
the infinite rows in this set and use their original indices as
labels. Apply the test to get the required infinite subset.

*Tallness permits injected labels.* Given $b$, place $S_n$ in slot
$b(n)$ and put the empty set in every unused slot. A finite set
of slots with nonempty intersection consists only of used slots
and is permitted by $\mathcal R$. Apply tallness inside the range
of $b$ and pull the resulting infinite set back along $b$.
$\blacksquare$
