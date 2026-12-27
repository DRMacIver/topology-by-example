---
name: 'Uniform separation forces cutoffs'
order: 8
when: [selective]
status: lean
lean: TopologyByExample.IncidentTwins.Graph.cutoffs_of_strong
---
## Statement

Suppose $K$ is selective. If $X$ is
[continuously Urysohn](../../../theorems/continuously-urysohn-weakly.md),
then the graph [admits cutoffs](thinning.md).

## Proof

Take a separating family $F_q$ continuous in the uniform norm.
We find initial thresholds leaving only countably many neighbours
at each code.

*Controlling the gap.* Write
$\delta(q)=|F_q(q_1)-F_q(q_2)|$ for the gap at an ordered pair
$q$ of distinct points. It is positive and continuous by
[joint continuity of evaluation](../../../theorems/continuously-urysohn-weakly.md).
For each $a$ put $p_a=(a_0,a_1)$. In some neighbourhood of $p_a$,
every pair $r$ satisfies
$$
 \tfrac12\delta(p_a)<\delta(r)<2\delta(p_a),
 \qquad |F_r(z)-F_{p_a}(z)|<\delta(p_a)/16
 \quad(z\in X).
$$
The [tail bases](tails.md) give a threshold $n(a)$ so that
the pair $r=(v(e,0),v(e,1))$ belongs to this neighbourhood
whenever $e$ is incident at $a$ and $\ell(e)\ge n(a)$.

*Counting the remaining neighbours.* If the edge between $a,b$
reaches both thresholds, use its pair $r$ in both estimates.
Then $\delta(p_a)<4\delta(p_b)$ and for each $z\in X$
$$
 |F_{p_a}(z)-F_{p_b}(z)|
  <\frac{\delta(p_a)+\delta(p_b)}{16}<\frac{\delta(p_b)}2.
$$
Thus $F_{p_a}$ must distinguish $b_0,b_1$, since otherwise the
gap of $F_{p_b}$ there would be less than $\delta(p_b)$.
The restriction of $F_{p_a}$ to $K$ can
[distinguish only countably many pairs](../../isolated-twin-deletions/results/collapse.md).
Now [raise the thresholds](thinning.md). $\blacksquare$
