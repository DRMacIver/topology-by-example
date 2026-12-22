---
name: Comparing escape times when compact subgroups are totally disconnected
kind: general
status: lean
lean: TopologyByExample.LocalGroup.escape_bound
concerns:
  properties: [locally-compact, t2, admits-topological-group-structure, totally-disconnected]
---
## Statement

Let $G$ be a [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) topological group in which every compact
subgroup is [totally disconnected](../properties/totally-disconnected.md).
Given a compact set $K$ and a neighbourhood $U$ of $1$, there are a
positive integer $m$ and a neighbourhood $V$ of $1$ such that for any
$1\in Q\subseteq V$ and any $n\in\mathbb{N}$,
$$
Q^{mn}\subseteq K\quad\Longrightarrow\quad Q^n\subseteq U,
$$
where $Q^n$ denotes products of $n$ members of $Q$ and $Q^0=\{1\}$.

## Proof

Suppose otherwise. Index counterexamples by $i=(m_i,V_i)$, ordered by
increasing positive integer and shrinking identity neighbourhood. Choose
$1\in Q_i\subseteq V_i$ and $n_i$ with $Q_i^{m_i n_i}\subseteq K$ but
$Q_i^{n_i}\not\subseteq U$. Take limits along an ultrafilter containing
all tails of this directed set. Every family eventually in $K$ has a
unique such limit in $K$ by compactness and the Hausdorff property.

*A compact subgroup of limits.* Let $S$ consist of the limits of families
$x_i$ satisfying $x_i\in Q_i^{r n_i}$ eventually for some fixed
$r\in\mathbb{N}$. Then $S\subseteq K$ since $m_i\ge r$ eventually and
words can be padded with identities. The set $S$ contains $1$ and is
closed under multiplication by adding the two length bounds. Hence
$H=\overline S$ is a compact submonoid.

For $x\in H$, take a limit $y$ of $x^k$ along a free ultrafilter on
$\mathbb N$. For fixed $j$, the elements $x^k(x^{j+1})^{-1}$ belong
to $H$ for $k>j$. Taking the limit in $k$ puts $y(x^{j+1})^{-1}$
in $H$. Taking the same ultrafilter limit in $j$ then puts
$y(xy)^{-1}=x^{-1}$ in $H$. Thus $H$ is a subgroup.

*Crossing a boundary.* By hypothesis $H$ is totally disconnected and
therefore [has a clopen base](t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md).
Choose a clopen neighbourhood $A$ of $1$ in $H$ contained in
$\operatorname{int}U$. The compact set $A$ misses the closed set
$(H\setminus A)\cup(G\setminus\operatorname{int}U)$. By regularity
there is an open $W$ containing $A$ whose closure misses this closed
set. In particular $\overline W\cap H\subseteq W\subseteq U$.

Take a word of length $n_i$ outside $U$. At its first exit from $W$
write the new prefix as $p_iq_i$ with $p_i\in W$ and $q_i\in Q_i$.
Then $p_i\in Q_i^{n_i}$, so its limit $p$ lies in $H\cap\overline W$.
But $q_i$ tends to $1$, so $p_iq_i$ also tends to $p$ and lies outside
$W$, a contradiction. $\blacksquare$
