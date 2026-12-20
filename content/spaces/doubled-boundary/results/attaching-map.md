---
name: Choosing the attaching map
order: 1
status: lean
lean: TopologyByExample.DoubledBoundary.exists_map
---
## Statement

Under the continuum hypothesis, there is a continuous
$f:\beta\mathbb N\to Y$ such that [$P_A(f)$](../index.md) is
non-Hausdorff for every infinite $A\subseteq\mathbb N$.

## Proof

Let $K$ be the topological sum of two ordinary convergent sequences
with their limits. Identifying corresponding finite terms gives a
continuous surjection $q:K\to V$. We construct functions
$h_\alpha:\mathbb N\to K$ for $\alpha<\omega_1$. The coordinate
$f_\alpha$ will be $q$ composed with the continuous extension of
$h_\alpha$ to $\beta\mathbb N$. This extension exists because $K$
is compact Hausdorff, and its value at $p$ is the limit along $p$.

List all infinite subsets of $\mathbb N$ as $(A_\alpha)_{\alpha<\omega_1}$.
At stage $\alpha$ we choose $h_\alpha$ and free ultrafilters
$p_{\alpha,v}$ for $v\in V$. First choose an infinite
$B_\alpha\subseteq A_\alpha$ such that every earlier $h_\xi$ converges
along $B_\alpha$ and no earlier $p_{\xi,v}$ contains $B_\alpha$.

To see that this is possible, take $g:A_\alpha\to 2^{\mathbb N}$ for
which each basic cylinder has infinite preimage, by repeating each
term of a countable dense sequence infinitely often. Extend $g$ to
all natural numbers arbitrarily. Choose $z$ in Cantor space different
from its limits along the countably many earlier ultrafilters. Take
distinct terms of $A_\alpha$ whose images tend to $z$. Pass to a
subsequence on which all the earlier $h_\xi$ converge simultaneously,
using compact metrizability of the countable product $K^\alpha$.
Its range serves as $B_\alpha$. Any free ultrafilter containing this
range gives $g$ the limit $z$, since every neighbourhood of $z$
contains all but finitely many images along the subsequence.

Choose $h_\alpha$ taking each value of $K$ infinitely often on
$B_\alpha$ and a fixed constant value off $B_\alpha$. For each
$v\in V$ choose a preimage $u_v$ under $q$ and a free ultrafilter
$p_{\alpha,v}$ containing $B_\alpha\cap h_\alpha^{-1}(\{u_v\})$.

Fix $\alpha$ and $v$. At $p=p_{\alpha,v}$ each coordinate of $f$ is
constant on some neighbourhood relative to the free ultrafilters.

* For coordinate $\alpha$ use the chosen fibre, giving the value $v$.
* For $\xi<\alpha$ use $B_\alpha^*$, since convergence of $h_\xi$
  on $B_\alpha$ fixes its limit there.
* For $\xi>\alpha$ use $(\mathbb N\setminus B_\xi)^*$, which contains
  $p$ by the choice at stage $\xi$.

Thus $f(p)\in P_{A_\alpha}(f)$. Indeed, given $y\ne f(p)$ take a
coordinate where they differ and $B\in p$ on whose $B^*$ that
coordinate is constant. The corresponding fibre in $Y$ is closed
because [$V$ is $T_1$](../../two-limit-sequence/t1.md), so
$y\notin\overline{f[B^*]}$. The point $f(p)$ itself belongs to every
$f[B^*]$ for $B\in p$.

As $v$ varies, all coordinates except $\alpha$ stay fixed. The resulting
points form a copy of $V$ inside $P_{A_\alpha}(f)$, with coordinate
$\alpha$ giving the inverse homeomorphism. This subspace is
[non-Hausdorff](../../two-limit-sequence/t2.md), as required.
$\blacksquare$
