---
value: false
status: lean
lean: TopologyByExample.OrdinalThreshold.not_strategic
---
Fix a strategy for the second player in the
[Menger game](../../properties/strategically-menger.md). We construct
a play in which all the responses miss one isolated point.

*The covers.* For each $\alpha<\omega_1$ use the increasing open cover
whose $m$th member is
$$
U(\alpha,m)=\{p_j:j\le m\}\cup\{x_\beta:\beta\le\alpha\}\cup A(\alpha,m).
$$
It is open since $A(\alpha,j)\subseteq A(\alpha,m)$ for $j\le m$.
If $\beta>\alpha$, then $x_\beta$ belongs to the member with
$m=e_\beta(\alpha)$.

After a finite history $s$ of cover indices, let $f(s,\alpha)$ be an
index such that $U(\alpha,f(s,\alpha))$ contains the union of the
finite response to the cover indexed by $\alpha$. Some $m_s$ occurs
as $f(s,\alpha)$ for unboundedly many $\alpha$. Otherwise the
[countably many bounds have a common bound](../omega-one/results/countable-sets-bounded.md)
below $\omega_1$. For each $a<\omega_1$ choose $q(s,a)>a$ with
$f(s,q(s,a))=m_s$.

*The missed point.* Starting at $a_0=0$, take $a_{k+1}>a_k$ strictly
above every $q(s,a_k)$ for histories $s$ with all entries at most
$a_k$. There are only countably many such finite strings.
Put $\beta=\sup_k a_k<\omega_1$.

Given a history $s$ of indices below $\beta$, the set
$\{\gamma<\beta:e_\beta(\gamma)\le m_s\}$ is finite. Choose $k$
so that $a_k$ exceeds all its elements and all entries of $s$.
Play the cover indexed by $\alpha=q(s,a_k)$. Then
$a_k<\alpha<a_{k+1}<\beta$, and $x_\beta\notin U(\alpha,m_s)$.
Hence the response misses $x_\beta$. This move keeps every index
below $\beta$, so it can be repeated throughout the play.
$\blacksquare$
