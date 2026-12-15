---
name: 'Spaces of countable spread with a $\sigma$-locally finite network are hereditarily separable'
kind: implication
hypotheses: [countable-spread, sigma-locally-finite-network]
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.SatG.countableSpread_sigmaLocallyFiniteNetwork_hereditarilySeparable
---
## Statement

Every space of countable spread that has a $\sigma$-locally finite network is hereditarily separable. In
fact, it has a countable network. No separation axiom is assumed.

## Proof

*Locally finite families are countable.* Let $(F_i)_{i \in I}$ be a locally finite family of nonempty sets
in a space of countable spread, and suppose $I$ is uncountable. Choose $x_i \in F_i$ and an open
neighbourhood $W_i$ of $x_i$ meeting $F_j$ for only finitely many $j$. Let $\varphi(i)$ be the finite set of
$j$ with $W_i \cap F_j \neq \emptyset$. A set mapping of finite order on an uncountable set has an
uncountable free set $D$: no $j \in D \setminus \{i\}$ belongs to $\varphi(i)$ for $i \in D$. (Split $I$
according to $|\varphi(i)| = n$ and keep an uncountable piece on which $|\varphi(i)| \le n$. Take a maximal
partial colouring of $I$ with $n+1$ colours in which any two points of the same colour are free of one
another; if its domain were countable, pick a point outside the domain and outside the countably many sets
$\varphi(i)$ for $i$ in the domain, and give it a colour not used on its at most $n$ images. So the domain is
uncountable and one colour class is uncountable.) For $i \neq j$ in $D$ we get $x_j \notin W_i$, while
$x_i \in W_i$. Then $\{x_i : i \in D\}$ is an uncountable discrete subspace, contradicting countable spread.

*The network.* Let $\bigcup_n \mathcal{B}_n$ be a network with each $\mathcal{B}_n$ locally finite. Discarding
the empty set, each $\mathcal{B}_n$ is a locally finite family of nonempty sets, hence countable. So the
network is countable. Intersecting a countable network with a subspace gives a countable network of the
subspace, and choosing a point from each nonempty member gives a countable dense subset. Hence every
subspace is separable. $\blacksquare$
