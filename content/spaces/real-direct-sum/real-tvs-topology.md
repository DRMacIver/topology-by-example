---
value: true
status: lean
lean: TopologyByExample.RealDirectSum.vectorTopology
---
Use coordinatewise addition and scalar multiplication. Around each
point $x$ the boxes $|y_i-x_i|<\varepsilon_i$ with all
$\varepsilon_i>0$ form a neighbourhood basis. They are open on
each finite-dimensional stage. Conversely, given an open set $U$
containing $x$, start on a stage containing $x$ with a closed box
about $x$ inside $U$. At each successive stage, compactness of the
previous box allows a positive width in the extra coordinate while
keeping the enlarged closed box in $U$. The resulting open box
lies in $U$ since every point has finite support.

Halving each width proves continuity of addition. For scalar
multiplication at $(t,x)$, take $s$ near $t$ with $|s|<|t|+1$ and
$|(s-t)x_i|<\varepsilon_i/2$ for the finitely many nonzero $x_i$.
If $|y_i-x_i|<\varepsilon_i/(2(|t|+1))$ for all $i$, then
$$
|s y_i-t x_i|
\le |s|\,|y_i-x_i|+|(s-t)x_i|
<\varepsilon_i.
$$
This proves joint continuity. $\blacksquare$
