---
value: true
status: lean
lean: TopologyByExample.FortissimoSierpinski.semiregularSpace
---
We show that every open set $W$ contains, around each of its points $x$, a regular open set, that
is, an open set equal to the interior of its closure.

*If $x \in \omega_1$.* The set $\{x\}$ is open, since it does not contain $p$, and closed, since its
complement contains $p$, $q$ and all of $\omega_1$ but $x$. A clopen set is regular open.

*If $x = p$.* Every set containing $p$ is closed, since its complement does not contain $p$ and so
is open. So $W$ itself is clopen, hence regular open.

*If $x = q$.* We show that $\{q\}$ is regular open. It is open. The set $\{p, q\}$ is closed, as it
contains $p$, so $\overline{\{q\}} \subseteq \{p, q\}$. The interior of $\{p, q\}$ does not contain
$p$: an open set containing $p$ contains all but countably many elements of $\omega_1$, so it does
not lie in $\{p, q\}$. So $\operatorname{int} \overline{\{q\}} \subseteq \{q\}$, and $\{q\}$ is
regular open.

So the regular open sets form a base, and $X$ is
[semiregular](../../properties/semiregular.md). $\blacksquare$
