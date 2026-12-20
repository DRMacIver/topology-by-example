---
value: true
status: lean
lean: TopologyByExample.RationalTails.unique
---
The coordinate map from $Y$ to the Euclidean plane is a continuous
injection, so two limits in $Y$ must coincide.

Suppose a sequence in $X$ converges to $(x,t)\in Y$. Since $Y$ is
open, a tail of the sequence lies in $Y$. Write this tail as
$(x_n,t_n)$. Then $x_n\to x$ and $t_n\to t$. The set
$K=\{x\}\cup\{x_n:n\in\mathbb{N}\}$ is closed and countable, so its
complement is dense and open in $\mathbb{R}$. Thus
$$
\{p\}\cup\{(y,s)\in Y:y\notin K\text{ or }s>t+1\}
$$
is an open neighbourhood of $p$. It misses all sufficiently late
terms of the sequence, so $p$ cannot be a second limit. $\blacksquare$
