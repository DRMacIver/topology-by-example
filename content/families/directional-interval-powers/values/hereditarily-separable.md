---
property: hereditarily-separable
value: true
when: [single]
status: lean
lean: TopologyByExample.DirectionalInterval.single
lean_proof: '(TopologyByExample.DirectionalInterval.single ι).2.1'
---
Let $Y\subseteq D$ and take representatives $E$ in $Y$ of a
countable dense subset of $\pi(Y)$ with its usual real topology.
Every point outside the closure of $E$ in $Y$ is isolated in $Y$.
Indeed take a basic neighbourhood missing $E$. Apart from its
distinguished point the neighbourhood in $Y$ is the inverse image
of a relatively open set of levels, which would meet the selected
dense set if nonempty.

The isolated points of $Y$ form a discrete subspace and are
therefore countable by [hereditary Lindelöfness](hereditarily-lindelof.md).
Adjoining them to $E$ gives a countable dense subset of $Y$. $\blacksquare$
