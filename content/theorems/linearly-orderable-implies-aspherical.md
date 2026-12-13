---
name: Every linearly orderable space is aspherical
kind: implication
hypotheses: [linearly-orderable]
conclusion: aspherical
status: lean
lean: TopologyByExample.linearlyOrderable_aspherical
---
## Statement

Every [linearly orderable](../properties/linearly-orderable.md) topological space is [aspherical](../properties/aspherical.md).

## Proof

Let $X$ be linearly orderable, $x \in X$, and $n \ge 2$. Given a continuous map $f \colon [0, 1]^n \to X$ sending $\partial [0, 1]^n$ to $x$, its image $f([0, 1]^n)$ is compact and connected, hence a closed order interval $[a, b]$ containing $x$. Because every continuous map from the $n$-cube into $[a, b]$ is null-homotopic relative to $\partial [0, 1]^n$ (splitting via $y \mapsto \max(f(y), x)$ and $y \mapsto \min(f(y), x)$ and contracting each half along a continuous monotone path to $x$), every homotopy group $\pi_n(X, x)$ for $n \ge 2$ is trivial. $\blacksquare$
