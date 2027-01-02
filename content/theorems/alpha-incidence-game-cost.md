---
name: 'Natural sums stay below an additively indecomposable ordinal'
kind: general
status: lean
lean: TopologyByExample.Alpha.Overlap.naturalSum_lt
---
## Statement

The *natural sum* of two ordinals is given by the recursion
$$
a\oplus b=\sup\bigl(
\{(u\oplus b)+1:u<a\}\cup
\{(a\oplus v)+1:v<b\}\bigr).
$$
An ordinal $\kappa$ is *additively indecomposable* if
$a+b<\kappa$ whenever $a,b<\kappa$. Then $a,b<\kappa$ also implies
$a\oplus b<\kappa$.

## Proof

If $\kappa=0$ there are no such $a,b$. Otherwise write
$\kappa=\omega^\eta$. Indeed the positive additively indecomposable
ordinals are precisely the powers of $\omega$. A positive ordinal
strictly above its [leading power](alpha-incidence-leading-power.md)
cannot be closed under finite sums of that power. Conversely for
$\eta>0$ any two ordinals below $\omega^\eta$ are bounded by a
common finite multiple of $\omega^\mu$ for some $\mu<\eta$.
This follows by taking the leading power of the larger one, with
$\mu=0$ if both are zero. Finite multiples of $\omega^\mu$ are
still below $\omega^\eta$. The case $\eta=0$ is immediate.

Induct on $\eta$. At $\eta=0$ only $0\oplus0=0$ occurs. Otherwise
choose $\delta=\omega^\mu$ as above. By induction the natural sum
of two ordinals below $\delta$ is below $\delta$.

*Estimate in a block.* For $m,n<\omega$ and $u,v<\delta$ we claim
$$
(\delta m+u)\oplus(\delta n+v)
\le \delta(m+n)+(u\oplus v).
$$
Induct on $m+n$, and within each pair of blocks use induction
on the two offsets in lexicographic order. Decreasing either
argument into an earlier block produces a natural sum below
$\delta(m+n)$ by the outer induction and closure below $\delta$.
Decreasing an offset within the same block gives a natural sum
strictly below the right hand side by the inner induction, since
$\oplus$ is strictly increasing in each variable by definition.
Thus the supremum of all successors in the recursion is at most
the stated bound.

*Conclusion.* The given $a,b$ lie in such blocks. Their natural
sum is below $\delta(m+n+1)$, hence below $\omega^\eta$.
$\blacksquare$
