---
name: Testing the gamma property on separable metrizable images
kind: implication
hypotheses: [completely-regular, omega-lindelof, projectively-gamma]
conclusion: gamma-space
status: lean
lean: TopologyByExample.SelectionPrinciples.omegaGamma_of_projective
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md) and
[$\omega$-Lindelöf](../properties/omega-lindelof.md).
Suppose that in every separable metrizable continuous image of $X$
each open [$\omega$-cover contains a $\gamma$-cover](gamma-and-omega-covers.md).
Then the same holds in $X$.

## Proof

Fix an open $\omega$-cover $\mathcal U$ of $X$.
For each finite $F\subseteq X$ take a member $U$ containing $F$.
Choose a continuous $f\colon X\to[0,1]$ vanishing on $F$ and equal
to one off $U$, by multiplying one separating function for each
point of $F$. The sets $\{x:f(x)\ne1\}$ form an open $\omega$-cover.
Choose a countable $\omega$-subcover and write $f_n,U_n$ for the
corresponding functions and original cover members.

Map $X$ into the countable cube by $e(x)=(f_n(x))_n$.
The image $Y$ is separable and metrizable. The sets
$W_n=\{y\in Y:y_n\ne1\}$ form an open $\omega$-cover of $Y$,
since each finite subset lifts to a finite subset of $X$.
Take a sequence of distinct members $W_{n_k}$ of a $\gamma$-subcover.
Each $x\in X$ eventually belongs to $e^{-1}(W_{n_k})\subseteq U_{n_k}$.
No $U_{n_k}$ can occur infinitely often, since it misses a point.
The chosen $U_{n_k}$ therefore form a $\gamma$-cover. $\blacksquare$
