---
name: A closed discrete subspace of full cardinality
order: 5
status: lean
lean: TopologyByExample.ClopenRefinement.large_closed_discrete
---
## Statement

For every infinite $L$ there exists a closed discrete subset of $X$ of
cardinality $|X|$.

## Proof

Let $D=\{\{m\}:m\in M\}$. Each $M_m$ meets $D$ just in $\{m\}$.
Every point outside $D$ contains two different triples $m,m'$, so has the
neighbourhood $M_m\cap M_{m'}$ missing $D$. Hence $D$ is closed and discrete.
Since $M$ is infinite, it has as many elements as nonempty finite subsets.
Thus $|D|=|X|$. $\blacksquare$
