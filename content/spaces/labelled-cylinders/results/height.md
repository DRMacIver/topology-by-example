---
name: Extending the height to the added points
order: 10
status: lean
lean: TopologyByExample.LabelledCylinders.continuous_level
---
## Statement

The function $H:X\to[0,1]$ given by $H(d)=h(d)$ on words and by the
limiting height of $r$ at $p_r$ is continuous.

## Proof

Admissibility gives a limiting height. It is unique because any two
tails of a row meet, whereas two distinct heights have disjoint
neighbourhoods.

Let $W$ be a neighbourhood of $H(x)$ and choose a closed neighbourhood
$K$ of $H(x)$ inside $W$. There is a basic neighbourhood $\widehat F$
of $x$ with $h(F)\subseteq K$. For a word, take a cylinder of length two.
For an added point, take a tail as in the definition of admissibility.

If $p_s\in\widehat F$, then a tail of $s$ lies in $F$. Since $K$
is closed and meets the heights on every later tail, it contains the
limiting height. Thus $H(\widehat F)\subseteq K\subseteq W$. $\blacksquare$
