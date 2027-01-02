---
name: The diagonal construction at an uncountable cardinal
status: lean
lean: TopologyByExample.VanMill.General.diagonal
order: 1
references:
- {source: van-mill-1983-translations, locator: "§3.2, adapted diagonal construction"}
---
## Statement

Let $\kappa$ be an uncountable cardinal, $G$ an abelian group with $x+x=0$ for all $x\in G$, and $I$ a set of cardinality $\kappa$. For each
$i\in I$ let $f_i:G\to G$ be a function and $K_i\subseteq G$ a set of cardinality $\kappa$. There is a subgroup $H\ne G$ such that for all $i\in I$

1. $K_i\cap H$ has cardinality $\kappa$;
2. either $f_i(x)\notin H$ for some $x\in H$, or there is $S\subseteq G$ with $|S|<\kappa$ such that for every $x\in G$ one of $f_i(x)$ and
   $f_i(x)+x$ belongs to $S$.

## Proof

Well-order $I\times I$ such that every proper initial segment has fewer than $\kappa$ elements. By recursion on $(i,k)\in I\times I$ we
construct increasing subgroups $H_{(i,k)}$ and increasing sets $V_{(i,k)}$ with $H_{(i,k)}\cap V_{(i,k)}=\varnothing$. Both have at most
$\mu$ elements, where $\mu<\kappa$ is the maximum of $\aleph_0$ and the number of predecessors of $(i,k)$. At the step $(i,k)$ let $H'$
and $V'$ be the unions of the previous subgroups and sets, with $H'=\{0\}$ and $V'=\varnothing$ at the first step.

*Adjoining a point.* Let $T\subseteq G$ have at least $\kappa$ elements, and let $H''$ be a subgroup and $V''$ a set that are disjoint and have at most
$\mu$ elements. Then there is $x\in T$ outside $H''\cup(H''+V'')$. The set $H''\cup(H''+x)$ is a subgroup, as $x+x=0$. It is disjoint from $V''$, since
$y+x\in V''$ with $y\in H''$ would give $x\in H''+V''$.

*The step.* First adjoin in this way a point $x\in K_i\setminus H'$ to $H'$, and let $H''$ be the new subgroup. Let
$$
T=\{x\in G:f_i(x)\notin H''\text{ and }f_i(x)+x\notin H''\}.
$$

- If $|T|\ge\kappa$, adjoin a point $x\in T$ to $H''$ to get $H_{(i,k)}$, and put $V_{(i,k)}=V'\cup\{f_i(x)\}$. The point $f_i(x)$ does not belong to
  $H_{(i,k)}=H''\cup(H''+x)$, by the definition of $T$.
- If $|T|<\kappa$, put $H_{(i,k)}=H''$ and $V_{(i,k)}=V'\cup\{y\}$ for some $y\notin H''$. The set $S=H''\cup f_i(T)$ has fewer than $\kappa$
  elements, and for every $x\in G$ it contains $f_i(x)$ or $f_i(x)+x$.

*The result.* Let $H$ be the union of all $H_{(i,k)}$ and $V$ the union of all $V_{(i,k)}$. They are disjoint, and $V$ is nonempty, so $H\ne G$. For fixed
$i$ the points of $K_i$ adjoined at the steps $(i,k)$, $k\in I$, are distinct elements of $K_i\cap H$, so this set has $\kappa$ elements. In the first
case of a step $(i,k)$ the adjoined point $x\in H$ satisfies $f_i(x)\in V$, so $f_i(x)\notin H$. In the second case $S$ is as required.
$\blacksquare$
