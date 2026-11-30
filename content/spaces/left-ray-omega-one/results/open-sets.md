---
name: 'The open sets are the whole space and the rays $\{s : s < a\}$'
status: lean
lean: TopologyByExample.LeftRay.isOpen_iff
order: 1
---
## Statement

A set $U \subseteq X$ is open if and only if $U = X$ or $U = \{s : s < a\}$ for
some $a \in \omega_1$.

## Proof

*If $U = X$ or $U = \{s : s < a\}$.* Both are lower sets, so $U$ is open.

*If $U$ is open and $U \ne X$.* The complement of $U$ is nonempty, so it has a
least element $a$, since $\omega_1$ is well ordered. Every $s < a$ lies in $U$, by
the choice of $a$. Conversely, if $s \in U$ then $s < a$: otherwise $a \le s$,
and $a \in U$ since $U$ is a lower set, contradicting $a \notin U$. So
$U = \{s : s < a\}$. $\blacksquare$
