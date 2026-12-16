---
name: Countably many representatives for finite families of predicates
kind: general
concerns:
  spaces: [balogh-dowker, marked-balogh]
  properties: [countably-metacompact]
status: lean
lean: TopologyByExample.Balogh.exists_rawCatalogue
---
## Statement

Give each $a$ in a set $I$ a colour $f(a)\in\mathbb N$, a finite
family $g(a)$ of subsets of $I$ and a finite set $h(a)\subseteq I$.
There are countable sets $A\subseteq X\subseteq I$ and a countable
family $M$ of subsets of $I$ such that

* $h(a)\subseteq X$ for each $a\in A$,
* the families $g(a)\setminus M$ for $a\in A$ are pairwise disjoint,
* for every $b\notin X$ some $a\in A$ has $f(a)=f(b)$ and
  $a\in S\iff b\in S$ for every $S\in g(a)\cap M$.

## Proof

A pattern consists of a colour, a finite family $E$ of subsets of $I$
and a choice of membership or nonmembership in each member of $E$.
An index $a$ fits it if it has the given colour, $E\subseteq g(a)$
and its memberships agree with those prescribed. For each pattern $p$
choose a maximal set $K_p$ of fitting indices such that the families
$g(a)\setminus E$ for $a\in K_p$ are pairwise disjoint. Zorn's lemma
applies since the condition is preserved by unions of chains.

Starting with the empty family, at each step consider all patterns whose
$E$ is contained in the current family. For every such pattern with
$K_p$ countable, adjoin all members of $g(a)$ for $a\in K_p$.
Each step preserves countability, since there are only countably many
patterns to consider. Let $M$ be the union after countably many steps.
Every finite $E\subseteq M$ was already present at some step.

For each pattern with $E\subseteq M$ and $K_p$ uncountable, choose one
representative $a\in K_p$ so that $g(a)\setminus E$ avoids $M$ and all
previously chosen families $g(a')$. This is possible in succession
because only countably many members of $K_p$ can be ruled out by
disjointness. Let $A$ consist of these representatives. Form $X$ from
$A$, the $h(a)$ for $a\in A$, and all the countable $K_p$ with
$E\subseteq M$.

For $b\notin X$, take the pattern of $b$ on $E=g(b)\cap M$.
If $K_p$ were countable then $g(a)\subseteq M$ for every $a\in K_p$.
Thus $g(b)\setminus E$ misses all their families, so maximality gives
$b\in K_p\subseteq X$. Hence $K_p$ is uncountable. Its representative
$a$ satisfies $g(a)\cap M=E$, as required. $\blacksquare$
