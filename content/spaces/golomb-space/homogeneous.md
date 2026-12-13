---
value: false
status: lean
lean: TopologyByExample.GolombSpace.not_homogeneous
---
Write $P_m(y)$ for the progression of $y$ modulo $m$. Say $z$ **dominates**
$y$ at $x$ if, whenever $A$ contains the intersection of the closures of
some neighbourhoods of $x$ and $y$, it also contains such an intersection
for $x$ and $z$. Homeomorphisms preserve this relation.

At $1$ every $y>1$ is dominated by $z=y^2$. Given neighbourhoods $U$ of
$1$ and $V$ of $y$, take $P_m(y)\subseteq V$ basic and put $t=m^z$.
Use $U\cap P_t(1)$ and $P_t(z)$ as neighbourhoods of $1$ and $z$.
Any $w$ in the intersection of their closures is divisible by every
prime $p\mid m$. Otherwise $P_{p^z}(w)$ would be a neighbourhood meeting
both progressions, forcing $1\equiv z$ modulo $p^z>z$. Thus every basic
neighbourhood of $w$ has modulus coprime to $m$ and meets $P_m(y)$.
This puts $w$ in $\overline U\cap\overline V$ as required.

To see the obstruction at $3$, put $r=z$ if $3\nmid z$ and $r=2$ otherwise.
Take arbitrary basic neighbourhoods $P_a(3)$ and $P_b(z)$ and write
$b=3^j t$ with $3\nmid t$. Since $3\nmid at$, the Chinese remainder theorem
gives a positive multiple $w$ of $at$ congruent to $r$ modulo $3^{j+k}$.
It lies in both closures. Indeed, for any basic neighbourhood $P_d(w)$
the modulus $d$ is coprime to $at$, so the progression meets $P_a(3)$
and also $P_b(z)$, since $\gcd(d,b)$ divides $3^j$ and $w\equiv z$
modulo $3^j$ (if $3\mid z$ then $j=0$).

If $z$ dominates $1$ at $3$, apply the definition with $A=\overline{P_{3^k}(1)}$
and $k=z$. The two neighbourhoods above can then be chosen so that
$w\in A$. Since $3\nmid w$, the neighbourhood $P_{3^k}(w)$ meets
$P_{3^k}(1)$, forcing $r\equiv 1$ modulo $3^k$. Since $r<3^k$, this
requires $r=1$, hence $z=1$. Thus at $3$ the point $1$ has no distinct
dominating point, so no homeomorphism carries $1$ to $3$. $\blacksquare$
