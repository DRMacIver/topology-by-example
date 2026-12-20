---
value: true
status: lean
lean: TopologyByExample.RationalTails.kTwoHausdorff
---
*Traces of compact sets.* We show that $K\cap Y$ is closed in $Y$
for every compact $K\subseteq X$. Take a sequence in $K\cap Y$
converging in $Y$ and let $D$ consist of its terms and its limit.
Then $D$ is compact in $Y$ and hence closed there, since the
coordinate map to the plane is a continuous injection.

The first projection $F$ of $D$ is compact and countable, so its
complement is dense and open. The heights in $D$ are bounded above
by some $c$. Thus
$$
\{p\}\cup\{(x,t)\in Y:x\notin F\text{ or }t>c\}
$$
is an open neighbourhood of $p$ disjoint from $D$, proving that
$D$ is closed in $X$. It follows that $K\cap D$ is compact, hence
closed in $Y$, and contains the limit of the sequence.

This proves sequential closedness of $K\cap Y$ in $Y$. Its traces
on the zero section and on each attached line are therefore
sequentially closed in the usual real line, hence closed there.
By the [definition of the topology on $Y$](../../operators/attached-lines.md),
$K\cap Y$ is closed in $Y$.

*Coincidence sets.* Let $f,g\colon Z\to X$ be continuous with $Z$
compact Hausdorff. Suppose $f(z)\ne g(z)$. Exchanging $f$ and $g$
if necessary, take $f(z)\in Y$. The space $X$ is
[semi-Hausdorff](semi-hausdorff.md), so there is an open
neighbourhood of $g(z)$ omitting $f(z)$. Its preimage under $g$
contains a closed neighbourhood $C$ of $z$ by regularity of $Z$.
The compact set $g(C)$ misses $f(z)$, and its trace in $Y$ is
closed there. Hence $Y\setminus g(C)$ is open in $X$. On the
neighbourhood $C\cap f^{-1}(Y\setminus g(C))$ of $z$, the two maps
differ everywhere. Their coincidence set is closed. $\blacksquare$
