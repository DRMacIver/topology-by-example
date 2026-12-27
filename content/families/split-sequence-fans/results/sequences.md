---
name: 'Convergence of tip images'
order: 14
status: lean
lean: TopologyByExample.SplitSequences.Data.metric_limit
---
## Statement

Let $f$ be a continuous map of the fan to a metric space.
For every sequence of distinct rows $x_i$ the sequence
$f(p_{x_i})$ converges.

## Proof

Choose $n_i\ge i$ so that the image of $R(x_i,n_i)$ lies
within distance $1/(i+1)$ of $f(p_{x_i})$. Then
$d=\{(x_i,n_i):i\in\mathbb N\}$ is a direction. In its chosen
patch in cell $(x_i,n_i)$ take a point $a_i$. These points converge to
$z_d$ because $n_i\ge i$. Hence $f(a_i)$ converges to $f(z_d)$.
The distances from $f(a_i)$ to $f(p_{x_i})$ tend to zero, giving
the same limit for the latter sequence. $\blacksquare$
