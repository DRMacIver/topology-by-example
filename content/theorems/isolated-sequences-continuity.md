---
name: 'Continuity of maps supported on two convergent sequences'
kind: general
concerns:
  properties: [t2]
status: lean
lean: TopologyByExample.IsolatedSequences.continuous_on_sequences
---
## Statement

In a Hausdorff space $X$, let $(a_n)$ and $(b_n)$ be sequences of
isolated points with limits $p$ and $q$ respectively. Suppose
$f\colon X\to X$ fixes every point outside the two sequences
and $f(a_n)\to p$, $f(b_n)\to q$. Then $f$ is continuous.

## Proof

Only continuity at nonisolated points $x$ requires proof. Such a
point is fixed. Given a neighbourhood $U$ of $x$, first find a
neighbourhood $V$ of $x$ such that $a_n\in V$ implies $f(a_n)\in U$.

If $x=p$, remove the finitely many early terms before $f(a_n)$
stays in $U$. If $x\ne p$, remove the compact set
$\{p\}\cup\{a_n:n\in\mathbb N\}$. Either removal leaves a
neighbourhood of $x$, since $X$ is Hausdorff.

Intersect $V$ with $U$ and with the analogous neighbourhood for
$(b_n)$. The result maps into $U$. $\blacksquare$
