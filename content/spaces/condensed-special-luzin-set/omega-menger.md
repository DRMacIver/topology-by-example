---
value: false
status: lean
lean: TopologyByExample.CondensedSpecialLuzin.not_omegaMenger
lean_proof: TopologyByExample.CondensedSpecialLuzin.not_omegaMenger required_pos_ch
---
*Large sums.* Let $b\in\mathbb Z^{\mathbb N}$. We claim that there are $x,y\in C$ with $x(n)+y(n)\ge b(n)$ for all $n$.

For $a\in\mathbb Z^{\mathbb N}$ the set $Z_a=\{z:z(n)\ge a(n)\text{ for all }n\}$ is uncountable, closed and nowhere dense, as
changing one late coordinate of a point leads outside it. So $L\cap Z_a$ is countable. The set $L\setminus C$ is
[countable](cardinality-c.md), and therefore so is
$$
\bigcup_{c\in L\setminus C}\bigl(c+(L\cap Z_{b-c})\bigr).
$$
Choose $z\in Z_b$ outside it. The [full sumset](../special-luzin-set/results/full-sumset.md) of $L$ gives $x,y\in L$ with
$x+y=z$. If $x\notin C$, then $y=z-x$ belongs to $L\cap Z_{b-x}$, so $z$ is in the union, a contradiction. The same
argument shows that $y\in C$.

*The covers.* For each $n$ the sets $U_{n,k}=\{x\in C:x(n)<k\}$ with $k\in\mathbb Z$ form an $\omega$-cover of $C$. They are proper by the
claim, applied to a constant $b$ with value $2k$. Suppose that finitely many sets are selected for each $n$, and let $k_n$ bound the indices
$k$ of those for $n$. By the claim for the sequence $(2k_n)_n$ there are $x,y\in C$ with $x(n)+y(n)\ge2k_n$ for all $n$. For each
$n$ one of $x(n)$ and $y(n)$ is at least $k_n$. So no selected set contains $\{x,y\}$. $\blacksquare$
