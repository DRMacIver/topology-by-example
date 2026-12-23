---
name: Compact sets
order: 3
status: lean
lean: TopologyByExample.LuzinLadders.compact_shape
---
## Statement

Let $K$ be a compact subset of the [space](../index.md). Then $K\cap\mathbb Q$ is finite, and there is a finite
$E\subseteq I$ with
$$
K\cap I\subseteq\bigcup_{i\in E}(\{i\}\cup A_i).
$$

## Proof

Let $K$ be compact. The set $\mathbb Q$ is closed and discrete in $X$, so $K\cap\mathbb Q$ is finite. The set
$\rho[K]$ is a compact subset of $L=\rho[X]$, and $L$ is uncountable. By condition 3 it is a [Luzin
set](../../../glossary/special-sets-of-reals.md). The complement of $L$ is dense, since otherwise $L$ would contain an
interval and hence an uncountable nowhere dense set. So $\rho[K]$ is a closed set without interior points. It is
nowhere dense and therefore countable. As $\rho$ is injective, $K\cap I$ is countable. Choose $j'\in I$ above every
point of $K\cap I$, and let $j=j'+1$.

Suppose first that $K\cap I\setminus\bigcup_{i\in F}A_i$ is finite for some finite $F\subseteq\{i:i<j\}$. Then take
$E$ to be $F$ together with the remaining points.

Suppose that there is no such $F$. The set $\{i:i<j\}$ is countable, so it is the union of an increasing sequence of
finite sets $F_m$. Choose distinct points $x_m\in K\cap I\setminus\bigcup_{i\in F_m}A_i$ and let $C=\{x_m:m\in\mathbb
N\}$. Then $C\cap A_i$ is finite for every $i<j$. If $i\ge j$ it is finite by condition 1, since every point of $C$ is
less than $j'$ and $j'<i$. Hence $C$ is closed in $X$, and so is every subset of $C$. Thus $C$ is an infinite closed
discrete subset of $K$, which is impossible. $\blacksquare$
