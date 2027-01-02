---
name: 'A single sentence expresses the row bounds principle'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.PrincipleIn.hasSentence
---
## Statement

There is a closed first-order sentence of set theory which, in
each transitive model $M$ of ZFC, holds exactly when the
[row bounds principle](alpha-scheduled-bounds.md) holds with
$\omega_2$, functions and finite subsets interpreted in $M$.

## Proof

We describe the sentence and verify the interpretation of its
quantifiers.

*The domains.* Use the least infinite ordinal for $\omega$.
Take $\omega_1$ to be the least ordinal admitting no injection
into $\omega$, and $\kappa$ the least admitting no injection into
$\omega_1$. These descriptions use only membership and equality,
since ordinals, ordered pairs and graphs of injections have
first-order definitions. Require $A\subseteq\kappa$ to be finite
by requiring a bijection between $A$ and some member of $\omega$.
Thus $X=\omega\times[\kappa]^{<\omega}$ is defined uniformly too.

*The lists.* Quantify existentially over graphs of an injection
$b:\omega\to\kappa$ and a function $e:\kappa\times\omega\to\kappa$.
For $s\in\kappa$ outside the range of $b$ require $e(s,k)\in s$
for every $k\in\omega$. For each function $u:\omega\to\kappa$
and $a\in\kappa$, require an $s\in\kappa$ with $a\in s$ such
that for every $j\in\omega$ some $k\in\omega$ has $e(s,k)=u(j)$.

*The bounds.* Require a graph $g:\kappa\times\omega\to\omega$
such that for every graph $H:X\to\omega$ there is a graph
$d:\kappa\to\omega$ with the following property. For every
$m\in\omega$ some $(n,A)\in X$ has $m\in n$ and satisfies the
following clause for each $s\in\kappa\setminus A$ with $n\notin d(s)$.
Require $s$ to lie outside the range of $b$ and require
$$
 g(s,k)\notin H(n,A)
 \quad\text{for every }k\in\omega
 \text{ with }k=n\text{ or }n\in d(e(s,k)).
$$

All evaluations abbreviate membership of an ordered pair in a
function graph. Expanding the definitions leaves no free variables.
In a transitive model the graph quantifiers range over exactly
its functions, with membership of ordinals expressing strict
order. In particular $n\notin d(s)$ means $d(s)\le n$, and
$g(s,k)\notin H(n,A)$ means $H(n,A)\le g(s,k)$. Thus the sentence
has the asserted interpretation in every such model. $\blacksquare$
