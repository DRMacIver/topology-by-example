---
name: Corson compact spaces are Fréchet–Urysohn
kind: implication
hypotheses:
- corson-compact
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.CompactHausdorff.corsonCompact_frechetUrysohn
---
## Statement

Every [Corson compact](../properties/corson-compact.md) space is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Embed $X$ into $\Sigma(\mathbb{R}^\Gamma)$ and let $x \in \overline{A}$. Translating by $e(x)$, we may assume $e(x) = 0$. Build a sequence $(u_n)$ in $A$ recursively by enumerating the countable support of each $e(u_k)$ and choosing $u_{n+1} \in A$ with $|e(u_{n+1})(\gamma)| < 1/(n+1)$ on the first $n+1$ coordinates from the supports of $u_0, \dots, u_n$. Every coordinate outside $\bigcup_n \operatorname{supp}(e(u_n))$ vanishes along the whole sequence, while every coordinate inside it tends to $0$, so $(u_n)$ converges to $x$. $\blacksquare$
