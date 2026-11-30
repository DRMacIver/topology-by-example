---
value: false
status: lean
lean: TopologyByExample.AlexandroffPlank.not_firstCountableTopology
---
The map $s \mapsto (s, 1)$ from $[0, \omega_1]$ to $X$ is continuous, since its image avoids $c$
and it is continuous into $P$, and its inverse on the image is the first projection; so it is a
homeomorphism onto the row $[0, \omega_1] \times \{1\}$. If $X$ were first countable, so would be this row, since
[subspaces of first countable spaces are first countable](../../theorems/subspace-first-countable.md),
and hence so would be $[0, \omega_1]$.

But $[0, \omega_1]$ is not first countable at $\omega_1$. Let $W_0, W_1, \dots$ be neighbourhoods of $\omega_1$ in $[0, \omega_1]$. Since [$[0, \omega_1]$ carries the order topology](../omega-one-plus-one/results/ordinal-space.md),
each $W_k$ contains all countable ordinals above some countable ordinal $b_k$. As
[countable sets of countable ordinals are bounded](../omega-one/results/countable-sets-bounded.md)
and [$\omega_1$ has no greatest element](../omega-one/results/no-greatest-element.md), there is a
countable ordinal $\beta > b_k$ for every $k$. The neighbourhood $\{s : \beta < s \le \omega_1\}$ of
$\omega_1$ contains no $W_k$, since $\beta \in W_k$ and $\beta$ does not lie in it. $\blacksquare$
