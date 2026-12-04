---
value: true
status: lean
lean: TopologyByExample.KhalimskyOmegaOne.locallyConnectedSpace
---
We first observe by the same transfinite induction as in the proof of [connectedness](connected.md) that every nonempty half-open interval $(\beta, \alpha]$ ($\beta < \alpha < \omega_1$) is connected: for $\alpha = \beta + 1$ it is the singleton $\{\beta + 1\}$; for $\alpha = \delta + 1$ with $\beta < \delta$ it is $(\beta, \delta] \cup \{\delta, \delta + 1\}$; and for a limit ordinal $\alpha > \beta$ the union $B = \bigcup_{\beta < \delta < \alpha} (\beta, \delta]$ of connected sets all containing $\beta + 1$ is connected and satisfies $\alpha \in \overline{B}$ (taking $\max(\beta, \beta') + 1 < \alpha$ for any neighbourhood witness $\beta' < \alpha$). Consequently every tail $T(\beta) = \bigcup_{\alpha > \beta} (\beta, \alpha] \cup \{\omega_1\}$ is also connected, as $\omega_1$ lies in the closure of $\bigcup_{\alpha > \beta} (\beta, \alpha]$.

Now let $x \in X$ and let $O \subseteq X$ be an open neighbourhood of $x$. We find an open connected neighbourhood $V$ of $x$ with $V \subseteq O$.

- *Case $x = \omega_1$.* Choose $\beta \in \omega_1$ such that $\{\gamma \in \omega_1 : \beta < \gamma\} \subseteq O$, and let $\beta'$ be the smallest even ordinal with $\beta \le \beta'$. Then $V = T(\beta')$ is open, connected, contains $\omega_1$, and satisfies $V \subseteq O$.
- *Case $x = \alpha \in \omega_1$ is odd.* Then $V = \{\alpha\} \subseteq O$ is open and connected.
- *Case $x = 0$.* Since $0$ is even, $1 \in O$. Then $V = S(1) = \{0, 1\} \subseteq O$ is open and connected.
- *Case $x = \beta + 1 \in \omega_1$ is an even successor ordinal.* Then $\beta$ is odd, $\beta + 2$ is odd, and both $\beta$ and $\beta + 2$ lie in $O$. Hence $V = \{\beta, \beta + 1, \beta + 2\} = \{\beta, \beta + 1\} \cup \{\beta + 1, \beta + 2\} \subseteq O$ is open and connected.
- *Case $x = \alpha \in \omega_1$ is a nonzero limit ordinal.* Then $\alpha$ is even, so $\alpha + 1 \in O$ and there is $\beta < \alpha$ with $\{\gamma \in \omega_1 : \beta < \gamma < \alpha\} \subseteq O$. Let $\beta'$ be the smallest even ordinal with $\beta \le \beta'$. Because $\alpha$ is a limit ordinal, $\beta' < \alpha$. The set $V = (\beta', \alpha + 1] = T(\beta') \cap S(\alpha + 1)$ is open (as $\beta'$ is even and $\alpha + 1$ is odd), connected, contains $\alpha$, and satisfies $V \subseteq O$.

In every case $x$ has an open connected neighbourhood contained in $O$, so $X$ is locally connected. $\blacksquare$
