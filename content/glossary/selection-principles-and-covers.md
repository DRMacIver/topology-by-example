---
name: Selection principles and special covers
aliases: ['$\omega$-cover', '$k$-cover', selection principle, Menger game, Rothberger game]
topics: [compactness, countability]
summary: Special open covers ($\omega$-covers and $k$-covers) and diagonalisation schemas $\mathsf{S}_1(\mathcal{A}, \mathcal{B})$ and $\mathsf{S}_{\mathrm{fin}}(\mathcal{A}, \mathcal{B})$ together with their game-theoretic counterparts.
---
## Special open covers

Let $X$ be a topological space.

- An open cover $\mathcal{U}$ of $X$ is an **$\omega$-cover** if $X \notin \mathcal{U}$ and every finite subset $F \subseteq X$ is contained in some $U \in \mathcal{U}$.
- An open cover $\mathcal{U}$ of $X$ is a **$k$-cover** if $X \notin \mathcal{U}$ and every compact subset $K \subseteq X$ is contained in some $U \in \mathcal{U}$.

## Selection principles

Given two classes $\mathcal{A}$ and $\mathcal{B}$ of covers (or families of subsets) of $X$:

- $\mathsf{S}_{\mathrm{fin}}(\mathcal{A}, \mathcal{B})$ states that for every sequence $\mathcal{U}_0, \mathcal{U}_1, \dots \in \mathcal{A}$ there exist finite subsets $\mathcal{F}_n \subseteq \mathcal{U}_n$ such that $\bigcup_{n \in \mathbb{N}} \mathcal{F}_n \in \mathcal{B}$.
- $\mathsf{S}_1(\mathcal{A}, \mathcal{B})$ states that for every sequence $\mathcal{U}_0, \mathcal{U}_1, \dots \in \mathcal{A}$ there exist single elements $U_n \in \mathcal{U}_n$ such that $\{U_n : n \in \mathbb{N}\} \in \mathcal{B}$.

Taking $\mathcal{A}$ and $\mathcal{B}$ to be all open covers $\mathcal{O}$, all $\omega$-covers $\Omega$, or all $k$-covers $\mathcal{K}$ yields the [Menger](../properties/menger.md) ($\mathsf{S}_{\mathrm{fin}}(\mathcal{O}, \mathcal{O})$), [Rothberger](../properties/rothberger.md) ($\mathsf{S}_1(\mathcal{O}, \mathcal{O})$), [$\omega$-Menger](../properties/omega-menger.md), [$\omega$-Rothberger](../properties/omega-rothberger.md), [$k$-Menger](../properties/k-menger.md), and [$k$-Rothberger](../properties/k-rothberger.md) properties.

## Topological selection games

Each selection principle has a natural two-player infinite game $\mathsf{G}_{\mathrm{fin}}(\mathcal{A}, \mathcal{B})$ (the **Menger game**) or $\mathsf{G}_1(\mathcal{A}, \mathcal{B})$ (the **Rothberger game**): in round $n$, Player I chooses $\mathcal{U}_n \in \mathcal{A}$ and Player II picks a finite subset $\mathcal{F}_n \subseteq \mathcal{U}_n$ (or a single $U_n \in \mathcal{U}_n$). Player II wins if the combined picks belong to $\mathcal{B}$. Existence of a winning strategy (or a *Markov strategy* depending only on the current move and round number) for Player II gives stronger properties such as [strategically Menger](../properties/strategically-menger.md) and [Markov Menger](../properties/markov-menger.md).
