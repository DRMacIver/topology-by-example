---
name: A ladder system with empty rows
order: 1
status: lean
lean: TopologyByExample.LadderFan.exists_system
---
## Statement

Under diamond there is a family $(R_\alpha)_{\alpha<\omega_1}$ satisfying
the conditions in the [definition of the fan](../index.md).

## Proof

Let $(D_\alpha)_{\alpha<\omega_1}$ be a diamond sequence. At a nonzero
limit ordinal $\alpha$ where $D_\alpha$ is cofinal in $\alpha$, take
$R_\alpha$ to be the range of a strictly increasing sequence in $D_\alpha$
with supremum $\alpha$. Elsewhere put $R_\alpha=\varnothing$. Each
$R_\alpha$ has finite intersection with every $\beta<\alpha$.

For any $f\colon\omega_1\to\omega_1$ the nonzero limit ordinals $\delta$
with $f[\delta]\subseteq\delta$ form a closed unbounded set. It is closed
by taking unions. To find such a $\delta$ above any given ordinal, start
above it and repeatedly take a countable ordinal strictly above the current
ordinal and all the values of $f$ below it. The supremum of the resulting
sequence works. Diamond therefore guesses any prescribed set correctly at
some such $\delta$. Guessing the empty set gives $R_\delta=\varnothing$.

Given an uncountable $A\subseteq\omega_1$, choose $f(\beta)\in A$ above
$\beta$ for each $\beta$. At a corresponding $\delta$ with
$D_\delta=A\cap\delta$, this intersection is cofinal in $\delta$.
Thus $R_\delta$ is an infinite subset of $A$. $\blacksquare$
