---
name: Convergent sequences are eventually constant
status: lean
lean: TopologyByExample.CocountableTopology.tendsto_nhds_iff
order: 3
---
## Statement

A sequence $(x_n)$ in $X$ converges to a point $x$ if and only if there is an $N$ with
$x_n = x$ for all $n \ge N$.

## Proof

*If $x_n = x$ for all $n \ge N$.* Every neighbourhood of $x$ contains $x_n$ for all
$n \ge N$, so $(x_n)$ converges to $x$.

*If $(x_n)$ converges to $x$.* The set $C = \{x_n : n \in \mathbb{N},\ x_n \ne x\}$ is
countable, so it is closed, and $X \setminus C$ is an open set containing $x$. So
$x_n \notin C$ for all $n$ beyond some $N$, that is, $x_n = x$ for all $n \ge N$.
$\blacksquare$
