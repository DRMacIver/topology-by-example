---
name: A code for the permutations outside the group
status: lean
lean: TopologyByExample.DihedralSpace.exists_code
order: 1
---
## Statement

There is a function $\varphi:\mathbb Z_2\to\mathbb Z$ with the following properties.

1. $\varphi(g(m))=g(\varphi(m))$ for all $m\in\Gamma$ and $g\in G$.
2. Every nonempty open subset of $\mathbb Z_2$ contains some $m\in\Gamma$ with $\varphi(m)=0$.
3. For every permutation $h$ of $\mathbb Z$ that does not belong to $G$ there are $m\in\Gamma$, $e\in\mathbb Z_2$ and an infinite
   set $D\subseteq\mathbb Z$ such that $n\to m$ and $h(n)\to e$ in $\mathbb Z_2$ as $n$ runs through $D$, and
   $h(\varphi(m))\ne\varphi(e)$ if $e\in\Gamma$.

## Proof

*The action on $\Gamma$ is free.* If $m+k=m$, then $k=0$. If $-m+k=m$, then $2m=k\in\mathbb Z$ and $m\notin\Gamma$. The complement
of $\Gamma$ is countable, since $m\mapsto2m$ is injective. Every nonempty open subset of $\mathbb Z_2$ has $\mathfrak c$ points,
so it has $\mathfrak c$ generic points.

*Choosing points.* There are at most $\mathfrak c$ permutations of $\mathbb Z$, and $\mathbb Z_2$ has a countable base $\mathcal B$ of nonempty
open sets. Let $(t_\alpha)_{\alpha<\mathfrak c}$ be a list of all permutations of $\mathbb Z$ and all members of $\mathcal B$. By recursion on
$\alpha$ we choose $m_\alpha\in\Gamma$ and $e_\alpha\in\mathbb Z_2$ such that $m_\alpha$ does not belong to the orbit of $m_\beta$ or
$e_\beta$ for any $\beta<\alpha$. These orbits have together fewer than $\mathfrak c$ points.

- If $t_\alpha\in\mathcal B$, choose $m_\alpha\in t_\alpha$ and put $e_\alpha=m_\alpha$.
- If $t_\alpha$ is a permutation $h$, choose any permitted $m_\alpha\in\Gamma$. As $\mathbb Z$ is dense in $\mathbb Z_2$ and
  $m_\alpha\notin\mathbb Z$, some sequence of distinct integers converges to $m_\alpha$. As $\mathbb Z_2$ is compact and
  metrizable, the images under $h$ converge along a subsequence. Let $e_\alpha$ be the limit, and let $D$ be the set of terms of the
  subsequence.

*Choosing values.* The orbits $G m_\alpha$ are pairwise disjoint. As the action on $\Gamma$ is free, an equivariant function on an
orbit in $\Gamma$ is determined by its value at one point, and this value can be prescribed arbitrarily. On $\mathbb Z_2\setminus\Gamma$
let $\varphi=0$. On each orbit in $\Gamma$ that contains no $m_\alpha$ choose any equivariant function. We define $\varphi$ on the orbits
$Gm_\alpha$ by recursion on $\alpha$. The point $e_\alpha$ does not belong to $Gm_\beta$ for any $\beta>\alpha$. So either
$e_\alpha\in Gm_\alpha$, or $\varphi(e_\alpha)$ is already defined.

- If $t_\alpha\in\mathcal B$, or if $t_\alpha$ is a permutation that belongs to $G$, put $\varphi(m_\alpha)=0$.
- Let $t_\alpha=h$ be a permutation outside $G$ and $e_\alpha\notin Gm_\alpha$. Choose $\varphi(m_\alpha)$ such that
  $h(\varphi(m_\alpha))\ne\varphi(e_\alpha)$.
- Let $t_\alpha=h$ be a permutation outside $G$ and $e_\alpha=g(m_\alpha)$ with $g\in G$. As $h\ne g$, there is $p\in\mathbb Z$ with
  $h(p)\ne g(p)$. Put $\varphi(m_\alpha)=p$. Then $\varphi(e_\alpha)=g(p)\ne h(\varphi(m_\alpha))$.

The function is equivariant on $\Gamma$. Every nonempty open set contains a member $t_\alpha$ of $\mathcal B$ and hence the point
$m_\alpha$ with $\varphi(m_\alpha)=0$. The third property holds by the choice of the values. $\blacksquare$
