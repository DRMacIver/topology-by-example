---
value: false
status: lean
lean: TopologyByExample.FortissimoSierpinski.not_sequentialSpace
---
We show that $\omega_1$ is sequentially closed but not closed; then $X$ is not
[sequential](../../properties/sequential.md).

*$\omega_1$ is sequentially closed.* Let $(x_n)$ be a sequence in $\omega_1$ converging to a point
$y$. If $y = q$, the open set $\{q\}$ contains some $x_n$, which is impossible. If $y = p$, this is
impossible as well, since
[no sequence of points of $\omega_1$ converges to $p$](results/no-sequence-converges-to-p.md). So
$y \in \omega_1$.

*$\omega_1$ is not closed.* An open set containing $p$ contains all but countably many elements of
the uncountable set $\omega_1$, so it meets $\omega_1$. Hence $p \in \overline{\omega_1}$, while
$p \notin \omega_1$. $\blacksquare$
