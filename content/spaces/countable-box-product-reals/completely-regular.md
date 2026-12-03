---
value: true
status: lean
lean: TopologyByExample.BoxRealPower.completelyRegular
---
## Proof

Coordinatewise addition $(x, y) \mapsto x + y$ and negation $x \mapsto -x$ are continuous in the
box topology. For addition, if $x + y$ lies in a basic open box $\prod_{n \in \mathbb{N}} U_n$,
continuity of addition on $\mathbb{R}$ gives open neighbourhoods $V_n$ of $x(n)$ and $W_n$ of
$y(n)$ with $V_n + W_n \subseteq U_n$ for every $n \in \mathbb{N}$, so
$\bigl(\prod_{n \in \mathbb{N}} V_n\bigr) + \bigl(\prod_{n \in \mathbb{N}} W_n\bigr) \subseteq \prod_{n \in \mathbb{N}} U_n$;
continuity of negation follows similarly coordinatewise. Thus $X$ is a topological group, and
therefore uniformisable and completely regular. $\blacksquare$
