---
name: Bounded extension from the naturals
status: lean
lean: TopologyByExample.GillmanJerisonLambda.exists_natural_bounded_extension
references:
- source: gillman-jerison
  locator: 6P.4, p. 97
---
## Statement

Every bounded function $f : \mathbb{N} \to \mathbb{R}$ extends to a continuous function $g : \Lambda \to \mathbb{R}$ with $|g(x)| \le \sup_{n \in \mathbb{N}} |f(n)|$ for every $x \in \Lambda$.

## Proof

Let $M = \sup_{n \in \mathbb{N}} |f(n)|$. Since $\mathbb{N}$ is a closed discrete subset of the normal space $\mathbb{R}$, the Tietze extension theorem extends $f$ to a continuous function $f_1 : \mathbb{R} \to [-M, M]$. Because $[-M, M]$ is compact and Hausdorff, $f_1$ extends continuously to $\beta\mathbb{R}$, and restricting this extension to $\Lambda$ yields a continuous function $g : \Lambda \to [-M, M]$ extending $f$. $\blacksquare$
