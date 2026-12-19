---
value: true
status: lean
lean: TopologyByExample.SimpleTails.kTwoHausdorff
---
*Compact traces.* If $D$ is compact and countable in $Y$, its
projection onto $E$ is compact and countable, and its heights
are bounded above. Thus $X\setminus D$ is open. In particular
every singleton in $Y$ is closed in $X$, as is $\{p\}$ since $Y$
is open.

Let $C\subseteq X$ be compact. We show that $C\cap Y$ is closed in
$Y$. Take a sequence in $C\cap Y$ converging in $Y$. Its terms
together with its limit form a compact countable set $D$ in $Y$,
hence a closed set in $X$. Therefore $C\cap D$ is compact and
closed in $Y$. It contains all terms of the sequence, so it also
contains the limit. This gives closedness of $C\cap Y$, since
$Y$ is metrizable.

*Coincidence sets.* Let $f,g\colon Z\to X$ be continuous maps from
a compact Hausdorff space. At a point $z$ where they differ, take
$f(z)\in Y$ by exchanging $f$ and $g$ if necessary.
The open set $g^{-1}(X\setminus\{f(z)\})$ contains a closed
neighbourhood $A$ of $z$ by regularity of $Z$. The compact set
$g(A)$ has closed trace in $Y$, so $Y\setminus g(A)$ is open in
$X$. On the neighbourhood $A\cap f^{-1}(Y\setminus g(A))$ of $z$
the two maps differ everywhere. Thus the coincidence set is closed.
$\blacksquare$
