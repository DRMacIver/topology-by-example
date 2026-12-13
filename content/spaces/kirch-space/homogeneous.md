---
value: false
status: lean
lean: TopologyByExample.KirchSpace.not_homogeneous
---
Write $P_m(y)$ for the progression of $y$ modulo $m$. Say $z$ **dominates**
$y$ at $x$ if, whenever $A$ contains the intersection of the closures of
some neighbourhoods of $x$ and $y$, it also contains such an intersection
for $x$ and $z$. Homeomorphisms preserve this relation.

At $1$ the point $2$ dominates every $y$. Given neighbourhoods $U$ of $1$
and $V$ of $y$, take $P_m(y)\subseteq V$ basic and let $t$ be the odd part
of $m$. Use $U\cap P_t(1)$ and $P_t(2)$ as neighbourhoods of $1$ and $2$.
Any $w$ in the intersection of their closures is divisible by each prime
$p\mid t$. Otherwise $P_p(w)$ would be a neighbourhood meeting both
progressions, forcing $1\equiv 2$ modulo $p$. Thus any basic neighbourhood
$P_d(w)$ has $d$ coprime to $t$. Since $m$ is squarefree, $\gcd(d,m)$
is $1$ or $2$, and in the latter case $w$ and $y$ are both odd.
The Chinese remainder theorem gives a point of $P_d(w)\cap P_m(y)$.
This puts $w$ in $\overline U\cap\overline V$.

To see the obstruction at $3$, take $k=1$ and put $r=z$ if $3\nmid z$ and $r=2$ otherwise.
Take arbitrary basic neighbourhoods $P_a(3)$ and $P_b(z)$ and write
$b=3^j t$ with $3\nmid t$. Since $3\nmid at$, the Chinese remainder theorem
gives a positive multiple $w$ of $at$ congruent to $r$ modulo $3^{j+k}$.
It lies in both closures. Indeed, for any basic neighbourhood $P_d(w)$
the modulus $d$ is coprime to $at$, so the progression meets $P_a(3)$
and also $P_b(z)$, since $\gcd(d,b)$ divides $3^j$ and $w\equiv z$
modulo $3^j$ (if $3\mid z$ then $j=0$).

For $y=1,2$, if $z$ dominates $y$ at $3$, apply the definition with
$A=\overline{P_3(y)}$. The two neighbourhoods above can be chosen so that
$w\in A$. Since $3\nmid w$, its neighbourhood $P_3(w)$ meets $P_3(y)$,
forcing $r\equiv y$ modulo $3$. No $z$ can therefore dominate both
$1$ and $2$ at $3$, ruling out a homeomorphism sending $1$ to $3$. $\blacksquare$
