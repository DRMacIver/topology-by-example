---
value: true
status: lean
lean: TopologyByExample.KhalimskyBaireTree.instStronglyConnectedSpace
---
Let $f : T_B \to \mathbb{R}$ be continuous. Whenever two points $a, b \in T_B$ satisfy that every open set containing $a$ also contains $b$, we have $f(a) = f(b)$: otherwise $f^{-1}(\mathbb{R} \setminus \{f(b)\})$ would be an open set containing $a$ and omitting $b$.

For every edge $e$ with endpoints $u, v$, every open set containing $e$ contains $u$ and $v$, so $f(u) = f(e) = f(v)$. By induction on $k$, $f(c_{t, k}) = f(t)$ for every $t \in \mathbb{T}$ and $k \in \mathbb{N}$ (using the stem edge at $k = 0$ and the step edges for $k + 1$). By induction on the length of $t$, $f(t) = f(\emptyset)$ for all $t \in \mathbb{T}$ (using the child edge between $c_{t, k}$ and $t^\frown k$). Hence $f$ takes the constant value $f(\emptyset)$ on all vertices and edges of $G$. Finally, for any branch $x \in B$, if $f(x) \ne f(\emptyset)$ then $f^{-1}(\mathbb{R} \setminus \{f(\emptyset)\})$ is an open neighbourhood of $x$, so it contains $N_{x \restriction n}$ for some $n$ and therefore contains the node $x \restriction n$, contradicting $f(x \restriction n) = f(\emptyset)$. Thus $f$ is constant. $\blacksquare$
