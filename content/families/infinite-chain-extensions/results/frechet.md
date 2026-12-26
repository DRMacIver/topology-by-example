---
name: The Fréchet–Urysohn property
order: 18
when: [closed]
status: lean
lean: TopologyByExample.InfiniteChain.frechetUrysohn_iff
---
## Statement

Suppose compact residuals are closed. Then $E$ is Fréchet–Urysohn
if and only if $Z$ is Fréchet–Urysohn.

## Proof

*From $Z$ to $E$.* Suppose $Z$ is Fréchet–Urysohn and $y\in\overline S$ in $E$.
By the [neighbourhood formula](neighbourhoods.md),
$\pi(y)\in\overline{\pi[S\cap W_y]}$. Choose a sequence there,
with terms in $\pi[S\cap W_y]$, converging to $\pi(y)$. Lift each
term into $S\cap W_y$. The lifted sequence
[converges](convergence.md) to $y$.

*From $E$ to $Z$.* The property passes to the
[embedded copy](kernel.md) of $Z$. $\blacksquare$
