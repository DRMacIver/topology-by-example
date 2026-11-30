---
name: No sequence of points of $\omega_1$ converges to $p$
status: lean
lean: TopologyByExample.FortissimoSierpinski.not_tendsto_p
order: 2
---
## Statement

No sequence of elements of $\omega_1$ converges to $p$.

## Proof

Let $(x_n)$ be a sequence in $\omega_1$, and let $T = \{x_n : n \in \mathbb{N}\}$. The set
$X \setminus T$ contains $p$, $q$ and all elements of $\omega_1$ outside the countable set $T$, so
it is open. It is a neighbourhood of $p$ containing no term of the sequence, so the sequence does
not converge to $p$. $\blacksquare$
