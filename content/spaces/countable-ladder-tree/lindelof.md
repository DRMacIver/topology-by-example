---
value: true
status: lean
lean: instance
---
For a countable ordinal $\delta$ let $Y_\delta$ consist of the nodes with all terms below $\delta$ and the branches
$b_\varepsilon$ with $\varepsilon<\delta$. This set is countable.

Let $\mathcal U$ be an open cover. For each $x\in X$ choose $U_x\in\mathcal U$ containing $x$. For each node $t$ choose a
countable set $S_t$ such that $[t\alpha]\subseteq U_t$ for $\alpha\notin S_t$. For each $\beta<\omega_1$ there is
$f(\beta)<\omega_1$ above all elements of the sets $S_t$ with $t\in Y_\beta$. Choose a limit ordinal $\delta>0$ with
$f(\beta)<\delta$ for all $\beta<\delta$. We show that the sets $U_x$ with $x\in Y_\delta\cup\{b_\delta\}$ cover $X$.

Let $y\notin Y_\delta\cup\{b_\delta\}$. Then $y$ has a term that is at least $\delta$. This is clear for a node, and for a
branch $b_\varepsilon$ it holds because $\varepsilon>\delta$. Let $t$ be the longest initial segment of $y$ with all terms
below $\delta$. Then $y\in[t\alpha]$ for some $\alpha\ge\delta$. As $\delta$ is a limit ordinal and $t$ is finite,
$t\in Y_\beta$ for some $\beta<\delta$. The elements of $S_t$ are below $f(\beta)<\delta$, so $\alpha\notin S_t$ and
$y\in U_t$. $\blacksquare$
