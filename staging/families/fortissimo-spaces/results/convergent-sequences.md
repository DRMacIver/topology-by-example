---
name: Convergent sequences are eventually constant
status: lean
lean: TopologyByExample.Fortissimo.tendsto_nhds_iff
order: 3
---
## Statement

In the fortissimo space on $X \cup \{p\}$, a sequence $(z_n)$ converges to a point $z$ if and
only if there is an $N$ with $z_n = z$ for all $n \ge N$.

## Proof

*If $z_n = z$ for all $n \ge N$.* Every neighbourhood of $z$ contains $z_n$ for all $n \ge N$, so
$(z_n)$ converges to $z$.

*If $(z_n)$ converges to $z$.* Suppose first that $z \in X$. Then $\{z\}$ is an open set containing
$z$, so $z_n \in \{z\}$ for all $n$ beyond some $N$. Suppose now that $z = p$. The set $C$ of the
terms $z_n$ other than $p$ is a countable subset of $X$, so its complement is an open set
containing $p$. Hence $z_n \notin C$, that is $z_n = p$, for all $n$ beyond some $N$.
$\blacksquare$

In particular no sequence of points of $X$ converges to $p$, although for uncountable $X$ the
point $p$ is not isolated and so lies in the closure of $X$.
