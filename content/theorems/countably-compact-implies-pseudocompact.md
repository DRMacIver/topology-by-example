---
name: Countably compact spaces are pseudocompact
kind: implication
hypotheses: [countably-compact]
conclusion: pseudocompact
status: lean
lean: TopologyByExample.PseudocompactSpace.of_countablyCompactSpace
cross_ids:
  pi-base: [T000004]
---
## Statement

Every [countably compact](../properties/countably-compact.md) space is
[pseudocompact](../properties/pseudocompact.md): every continuous function
$f : X \to \mathbb{R}$ is bounded.

## Proof

Let $X$ be countably compact and $f : X \to \mathbb{R}$ continuous. For each
$n \in \mathbb{N}$ let $U_n = \{x \in X : |f(x)| < n\}$. Each $U_n$ is open, since
$f$ is continuous, $U_0 \subseteq U_1 \subseteq \cdots$, and the $U_n$ cover $X$.
By countable compactness finitely many of them cover $X$, and since they
increase, $X = U_N$ for some $N$ (if the finite subfamily is empty, $X$ is empty
and $X = U_0$). So $|f(x)| < N$ for every $x \in X$. $\blacksquare$
