---
value: true
status: lean
lean: TopologyByExample.StageInduced.aspherical
---
Let $E$ be the space of pairs, and let $D_n$ be the set of allowed ratios at height $n$.
The [charts](t0.md) give a covering. We show that every compact
subset upstairs contracts in $E$. It is finite by the
[finite open neighbourhoods](locally-finite.md). Choose $k$ above
all its heights such that $D_k$ contains all ratios between the
finitely many labels used and the identity, including ratios
between two of the labels.

Collapse stages of height below $j$ to $v_j$ while fixing the
others. Between the collapses for $j$ and $j+1$ insert the map
sending all stages through height $j$ to $e_j$ and fixing later
ones. These maps are continuous by incidence and never decrease
height, so they act on $E$ with the labels unchanged. The
intermediate map specialises pointwise to each collapse, giving
homotopies by taking the more specialised map at one endpoint
and the other map at all remaining times.

Starting with $j=0$, this carries the finite set to $v_k$.
Adjoin the label $1$ at the unused position $k$, then erase all
other labels. Both moves respect the ratio condition and are
continuous on the finite set by the extension order. Each gives
another homotopy by specialisation, ending at a constant map.

Applying this to pairs of points and images of spheres shows that
$E$ is path connected and weakly contractible. A free contraction
of a sphere map suffices since it extends the map over a ball.
The covering preserves all homotopy groups in degrees at least two. $\blacksquare$
