---
name: Independent binary functions on the colours
order: 1
status: lean
lean: TopologyByExample.ClopenRefinement.independent_bits
---
## Statement

For any infinite $L$ there are functions $h_j:L\to\{0,1\}$ for $j\in J$
such that for each finite $G\subseteq J$ and each $q:J\to\{0,1\}$ there
exists $v\in L$ with $h_j(v)=q(j)$ for all $j\in G$.

## Proof

Choose distinct subsets $E_j$ of $L$ for $j\in J$. There are $\kappa$
pairs $(D,\mathcal H)$ with $D\subseteq L$ finite and
$\mathcal H\subseteq\mathcal P(D)$, since $L$ is infinite. Use these pairs
as colours, putting
$$
h_j(D,\mathcal H)=1\quad\Longleftrightarrow\quad E_j\cap D\in\mathcal H.
$$
For each pair of distinct indices in $G$ choose a point where their sets
differ. Let $D$ consist of these finitely many points. The traces $E_j\cap D$
for $j\in G$ are distinct, so taking
$\mathcal H=\{E_j\cap D:j\in G,\ q(j)=1\}$ gives the required values. $\blacksquare$
