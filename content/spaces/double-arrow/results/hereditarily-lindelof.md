---
name: Hereditarily Lindelöf
status: lean
lean: TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
order: 2
---
## Statement

Every subspace of $D$ is [Lindelöf](../../../properties/lindelof.md).

## Proof

Let $T \subseteq D$. Every cover of $T$ by open sets of the subspace $T$ consists
of traces $U \cap T$ of open sets $U$ of $D$, so it suffices to show: every family
$\mathcal{U}$ of open sets of $D$ has a countable subfamily with the same union.

For $U \in \mathcal{U}$ let $O_U$ be the set of $x \in [0, 1]$ that have a
neighbourhood $N$ in $[0, 1]$ with $\pi^{-1}(N) \subseteq U$. It is open in
$[0, 1]$, and $\pi^{-1}(O_U) \subseteq U$. Let $\Omega = \bigcup_U O_U$. The
subspace $\Omega$ of $[0, 1]$ is second countable, since
[subspaces of second countable spaces are second countable](../../../theorems/subspace-second-countable.md),
so it is Lindelöf, since
[second countable spaces are Lindelöf](../../../theorems/second-countable-implies-lindelof.md).
So there is a countable $\mathcal{V}_0 \subseteq \mathcal{U}$ with
$\Omega = \bigcup_{U \in \mathcal{V}_0} O_U$.

Let $R$ be the set of points $p \in \bigcup \mathcal{U}$ with
$\pi(p) \notin \Omega$. We show that $\pi(R)$ is countable. Let $p \in R$, with
$p \in U \in \mathcal{U}$.

- *If $p = (x, 0)$*, then $x > 0$ and $p$ is not the least point of $D$, so there
  is $l < p$ with $\{s : l < s \le p\} \subseteq U$ (the lower end of a basic open
  set containing $p$ inside $U$, or the least point $(0, 1)$ if it has none). Let
  $a = \pi(l)$; then $a < x$. Every point of $D$ with first coordinate in the open
  interval $(a, x)$ lies strictly between $l$ and $p$, so $\pi^{-1}((a, x))
  \subseteq U$, and $(a, x) \subseteq O_U \subseteq \Omega$. So $x$ is a point
  outside $\Omega$ for which some $a < x$ has $(a, x) \subseteq \Omega$.
- *If $p = (x, 1)$*, then $x < 1$ and $p$ is not the greatest point of $D$, so
  there is $r > p$ with $\{s : p \le s < r\} \subseteq U$. Let $b = \pi(r)$;
  then $b > x$, since $r > (x, 1)$. Every point of $D$ with first coordinate in
  $(x, b)$ lies strictly between $p$ and $r$, so as before
  $(x, b) \subseteq O_U \subseteq \Omega$.

The order of $[0, 1]$ is dense and $[0, 1]$ is separable, so by the theorem that
[only countably many points outside a set end an interval inside it](../../../theorems/interval-endpoints-countable.md),
applied to $\Omega$ for the order of $[0, 1]$ and for its reverse, only countably many $x \notin \Omega$
occur in either case. So $\pi(R)$ is countable, and $R$, which lies in the union
of the fibres over $\pi(R)$, each with at most two points, is countable. For each
$p \in R$ choose $U_p \in \mathcal{U}$ containing $p$, and let
$\mathcal{V} = \mathcal{V}_0 \cup \{U_p : p \in R\}$, a countable subfamily of
$\mathcal{U}$.

Every point $p \in \bigcup \mathcal{U}$ lies in $\bigcup \mathcal{V}$: if
$\pi(p) \in \Omega$, then $\pi(p) \in O_U$ for some $U \in \mathcal{V}_0$, so
$p \in U$; otherwise $p \in R$ and $p \in U_p$. $\blacksquare$
