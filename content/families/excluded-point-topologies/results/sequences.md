---
name: Every sequence converges to the excluded point
status: lean
lean: TopologyByExample.ClosedExtension.tendsto_atTop_nhds_iff
order: 3
---
## Statement

A sequence $(z_n)$ in $X \cup \{p\}$ converges to a point $z$ if and only if
$z = p$ or $z_n = z$ for all but finitely many $n$.

## Proof

The only open set containing $p$ is the whole space, which contains every term
of every sequence, so every sequence converges to $p$.

Let $x \in X$. The set $\{x\}$ is open, since it does not contain $p$, so it is
the smallest neighbourhood of $x$. A sequence converges to $x$ exactly when all
but finitely many of its terms lie in every neighbourhood of $x$, that is, in
$\{x\}$: exactly when $z_n = x$ for all but finitely many $n$. $\blacksquare$

So a sequence of ordinary points that is not eventually constant converges to
$p$ alone, while the constant sequence at an ordinary point $x$ converges to both
$x$ and $p$: limits of sequences are not unique once $X$ is nonempty.
