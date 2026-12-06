---
value: false
status: lean
lean: TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
---
Since $\mathbb{N}$ is dense in $X$, we have $\infty \in \overline{\mathbb{N}}$. However, no sequence $(n_k)$ in $\mathbb{N}$ converges to $\infty$: if $\{n_k : k \in \mathbb{N}\}$ is finite, it is compact in $\Psi(\mathcal{A})$ and bounded away from $\infty$; if it is infinite, maximality of $\mathcal{A}$ yields some $A \in \mathcal{A}$ such that $A \cap \{n_k : k \in \mathbb{N}\}$ is infinite, and then the compact clopen set $\{A\} \cup A$ contains infinitely many terms of the sequence, so its complement is a neighbourhood of $\infty$ failing to capture a tail of $(n_k)$. Hence $X$ is not Fréchet–Urysohn. $\blacksquare$
