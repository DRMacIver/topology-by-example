---
name: Density of the retained remainder
status: lean
lean: TopologyByExample.GillmanJerisonLambda.closure_remainder_image
references:
- source: gillman-jerison
  locator: 6P.2, p. 97
---
## Statement

The closure of $\Lambda \setminus \mathbb{R}$ in $\beta\mathbb{R}$ is $\beta\mathbb{R} \setminus \mathbb{R}$.

## Proof

Since $\mathbb{R}$ is locally compact and dense in the Hausdorff compactification $\beta\mathbb{R}$, $\mathbb{R}$ is open in $\beta\mathbb{R}$, so $\beta\mathbb{R} \setminus \mathbb{R}$ is closed in $\beta\mathbb{R}$. Because $\Lambda \setminus \mathbb{R} \subseteq \beta\mathbb{R} \setminus \mathbb{R}$, it follows that $\overline{\Lambda \setminus \mathbb{R}}^{\,\beta\mathbb{R}} \subseteq \beta\mathbb{R} \setminus \mathbb{R}$.

For the reverse inclusion, let $p \in \beta\mathbb{R} \setminus \mathbb{R}$ and let $W$ be an open neighbourhood of $p$ in $\beta\mathbb{R}$. By regularity of $\beta\mathbb{R}$, choose an open neighbourhood $V$ of $p$ in $\beta\mathbb{R}$ with $\overline{V}^{\,\beta\mathbb{R}} \subseteq W$. Because $\mathbb{R} \setminus \mathbb{N}$ is dense in $\mathbb{R}$ and hence dense in $\beta\mathbb{R}$, for each $n \in \mathbb{N}$ the open neighbourhood $V \setminus [-n, n]$ of $p$ meets $\mathbb{R} \setminus \mathbb{N}$ at some point $x_n$ with $|x_n| > n$.

The set $A = \{x_n : n \in \mathbb{N}\}$ is closed in $\mathbb{R}$ (since $|x_n| \to \infty$, it has no accumulation point in $\mathbb{R}$) and disjoint from $\mathbb{N}$. Since [disjoint closed sets in a normal space have disjoint compactification hulls](../../../theorems/disjoint-stone-cech-hulls.md), the closure $\overline{A}^{\,\beta\mathbb{R}}$ is disjoint from $H$ and therefore lies in $\Lambda$. Because $A$ is closed and unbounded in $\mathbb{R}$, $\overline{A}^{\,\beta\mathbb{R}}$ contains a point $q \in \beta\mathbb{R} \setminus \mathbb{R}$ (otherwise $\overline{A}^{\,\beta\mathbb{R}} = A$ would be compact in $\mathbb{R}$). Then $q \in \Lambda \setminus \mathbb{R}$ and $q \in \overline{A}^{\,\beta\mathbb{R}} \subseteq \overline{V}^{\,\beta\mathbb{R}} \subseteq W$, so $W$ meets $\Lambda \setminus \mathbb{R}$. $\blacksquare$
