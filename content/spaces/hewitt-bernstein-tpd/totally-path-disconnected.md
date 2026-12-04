---
value: true
status: lean
lean: TopologyByExample.HewittBernsteinTPD.totallyPathDisconnectedSpace
---
First observe that the corkscrew $T$ is totally path disconnected. Any continuous path in $T$ visiting an ordinary point with positive second coordinate has a nonempty open preimage of the upper half-plane in that level; since $L \cap (\mathbb{R} \times (0, \infty))$ is homeomorphic to an open subset of the totally path disconnected space $B$, every connected component of that preimage is mapped to a single point, which by T₁ separation forces the entire path to be constant. A path avoiding all points with positive second coordinate maps into the union of the axes and $\{a^-, a^+\}$, where every axis point is isolated in the subspace topology, again forcing the path to be constant.

Next, for any subset $A \subseteq X$ meeting each copy $c_i(T \setminus \{a^-, a^+\})$ in at most one point, $A$ is closed in $X$ because for each $i \in \mathbb{R}$ the preimage $c_i^{-1}(A)$ has at most three points in the Hausdorff space $T$. Consequently, every compact subset of $X$ meets only finitely many copy indices $i \in \mathbb{R}$ (otherwise selecting one point per index produces a countably infinite closed discrete subset of a compact set).

Now let $\gamma : [0, 1] \to X$ be a path. Its compact image meets only finitely many copy indices $i_1, \dots, i_m$. Since each map $c_i : T \to X$ is a closed map, the images $c_{i_r}(T)$ are closed; moreover, on any index $i_0$ actually visited, the open set $c_{i_0}(T \setminus \{a^-, a^+\})$ is separated from the other indices outside the finite set $\{c_{i_r}(a^-), c_{i_r}(a^+) : 1 \le r \le m\}$. Thus every point of $\gamma([0, 1])$ outside this finite set lies in a single copy index, and by connectedness of $[0, 1]$ the entire path $\gamma$ lies in $c_{i_0}(T)$ for a single index $i_0$.

If $\gamma$ visits some point of $c_{i_0}(T \setminus \{a^-, a^+\})$, then on the open subinterval where $\gamma$ avoids $\{c_{i_0}(a^-), c_{i_0}(a^+)\}$, the restriction lifts continuously into $T$ because $c_{i_0}$ is a closed map injective on $T \setminus \{a^-, a^+\}$; total path disconnectedness of $T$ makes $\gamma$ locally constant on that preimage, hence constant on $[0, 1]$. Otherwise $\gamma([0, 1]) \subseteq \{c_{i_0}(a^-), c_{i_0}(a^+)\}$, a finite Hausdorff subspace, so $\gamma$ is again constant. $\blacksquare$
