---
property: semiregular
when: [not-separative]
value: false
status: lean
lean: TopologyByExample.Layered.value_not_semiregular
---
Since $P$ is not separative, there are $p\not\le q$ such that every $r\ge q$ is compatible with $p$. Let $x\in X_p$ and suppose that $R$ is a regular open set of $X_\ell$ with $x\in R\subseteq X_{\ge p}$. It contains
$U\cap X_{\ge p}$ for some open neighbourhood $U$ of $x$ in $X$.

Let $y\in U$ with $r=\ell(y)\ge q$. Choose $s$ above both $p$ and $r$. Each neighbourhood of $y$ contains points of $U\cap X_s$, and these belong to $R$. So the open set $U\cap X_{\ge q}$ is contained in the closure of $R$, and hence in $R$. But
$U\cap X_q$ is nonempty and disjoint from $X_{\ge p}$, a contradiction. $\blacksquare$
