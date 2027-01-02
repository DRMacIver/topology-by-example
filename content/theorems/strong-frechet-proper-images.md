---
name: 'Strong and strict Fréchet selection under proper maps'
kind: general
concerns:
  properties: [strongly-frechet-urysohn, strictly-frechet-urysohn, alpha-2, alpha-4, t2, countably-compact, first-countable]
status: lean
lean: TopologyByExample.stronglyFrechetUrysohn_proper_iff
---
## Statement

Let $f:X\to Y$ be a continuous closed surjection. Suppose $X$ is
Hausdorff and each fibre is compact and first countable. Then $X$
is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
if and only if $Y$ is strongly Fréchet–Urysohn.

## Proof

*Descent.* This direction only requires a continuous closed
surjection with [countably compact](../properties/countably-compact.md)
fibres. No separation assumption is needed. Let $A_n$ be decreasing
sets with $y$ in all their closures. The closed sets
$$
 H_n=\overline{f^{-1}(A_n)}
$$
meet the fibre over $y$, since $f(H_n)$ is closed and contains $A_n$.
By countable compactness choose $x$ in the fibre belonging to every
$H_n$. Strong selection gives $a_n\in f^{-1}(A_n)$ converging to
$x$. Their images give the required choices in $Y$.

*Ascent.* Suppose $A_n$ are decreasing sets with
$x\in\overline{A_n}$ for all $n$ in $X$. Take the decreasing
open neighbourhoods $V_n$ of $x$ from the
[lifting lemma](alpha-proper-lift-sequence.md). By continuity
$f(x)$ is in the closure of each $B_n=f(A_n\cap V_n)$. The $B_n$
are decreasing. Strong selection in $Y$ gives $b_n\in B_n$ tending
to $f(x)$. Choose any $a_n\in A_n\cap V_n$ with $f(a_n)=b_n$.
The lifting lemma gives $a_n\to x$. $\blacksquare$

*Strict selection.* If $Y$ is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md),
so is $X$. The ascent argument works for arbitrary $A_n$, since
strict selection in $Y$ allows arbitrary $B_n$.

Under either $\mathfrak t=\mathfrak b$ or $\mathfrak b<\mathfrak d$,
the [tower quotient](alpha-branch-tower.md) shows that strict
selection need not descend, even with only one nonsingleton fibre,
a convergent sequence with its limit. Both spaces are strongly
Fréchet–Urysohn. The domain has $\alpha_2$, so
[strict selection holds there](frechet-urysohn-alpha-2-implies-strictly-frechet-urysohn.md).
The image fails $\alpha_2$, which
[strict selection would imply](strictly-frechet-urysohn-implies-alpha-2.md).
