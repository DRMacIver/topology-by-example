---
value: true
status: lean
lean: TopologyByExample.KhalimskyLine.semiregularSpace
---
The sets $U_n$ form a base, so it suffices to show that each $U_n$ is
[regular open](../../properties/semiregular.md): $\operatorname{int} \overline{U_n} = U_n$. Since
$U_n$ is open and contained in its closure, $U_n \subseteq \operatorname{int} \overline{U_n}$.

A point $m$ lies in the closure of a set $A$ if and only if $U_m$ meets $A$, since $U_m$ is the
smallest open set containing $m$; and $m$ lies in the interior of $A$ if and only if
$U_m \subseteq A$.

*Case $n$ odd.* Then $U_n = \{n\}$, and $\overline{U_n} = \{n - 1, n, n + 1\}$: an odd $m$ has
$U_m = \{m\}$, which meets $\{n\}$ only if $m = n$, and an even $m$ has $U_m = \{m - 1, m, m + 1\}$,
which contains $n$ exactly when $m = n \pm 1$. The interior of $\{n - 1, n, n + 1\}$ contains no
even point, since $U_{n \pm 1}$ contains $n \pm 2$; so it is $\{n\}$.

*Case $n$ even.* Then $U_n = \{n - 1, n, n + 1\}$, and its closure is
$\{n - 2, n - 1, n, n + 1, n + 2\}$, by the same description of closures. Its interior contains
the odd points $n \pm 1$ and the even point $n$, but not the even points $n \pm 2$, since
$U_{n \pm 2}$ contains $n \pm 3$. So it is $U_n$.

In both cases $U_n$ is regular open. $\blacksquare$
