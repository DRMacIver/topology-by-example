---
value: true
status: lean
lean: TopologyByExample.ArrowPointRealLine.prespectralSpace
---
## Proof

We show that every basic open set $K_{a,b}$ with $a < b$ is compact.

Let $\{U_i\}_{i \in \Lambda}$ be an open cover of $K_{a,b}$. Since $a^{+} \in K_{a,b}$, there exist $i_0 \in \Lambda$ and $a_0 \le a < b_0$ with $K_{a_0, b_0} \subseteq U_{i_0}$. Since $b^{-} \in K_{a,b}$, there exist $i_1 \in \Lambda$ and $a_1 < b \le b_1$ with $K_{a_1, b_1} \subseteq U_{i_1}$.

Choose $\varepsilon > 0$ so that $a + \varepsilon < b - \varepsilon$, $a + \varepsilon < b_0$, and $a_1 < b - \varepsilon$. For each $i \in \Lambda$, the set

$$W_i = \{x \in \mathbb{R} : \exists u, v \in \mathbb{R},\ u < x < v \text{ and } K_{u,v} \subseteq U_i\}$$

is open in the Euclidean line. Every $x \in [a + \varepsilon, b - \varepsilon]$ satisfies $x \in K_{a,b}$, so $x$ lies in some $U_i$ and hence in $W_i$. By compactness of $[a + \varepsilon, b - \varepsilon]$ in the Euclidean line, there is a finite subset $F \subseteq \Lambda$ such that $[a + \varepsilon, b - \varepsilon] \subseteq \bigcup_{i \in F} W_i$.

We check that $\{U_i : i \in F \cup \{i_0, i_1\}\}$ covers $K_{a,b}$. Let $z \in K_{a,b}$. If $\rho(z) < a + \varepsilon$, then $z \in K_{a_0, b_0} \subseteq U_{i_0}$. If $\rho(z) > b - \varepsilon$, then $z \in K_{a_1, b_1} \subseteq U_{i_1}$. Otherwise $\rho(z) \in [a + \varepsilon, b - \varepsilon]$, so $\rho(z) \in W_i$ for some $i \in F$, giving $u < \rho(z) < v$ with $K_{u,v} \subseteq U_i$, and therefore $z \in E((u, v)) \subseteq K_{u,v} \subseteq U_i$. Thus $\{K_{a,b} : a < b\}$ is a basis of compact open sets. $\blacksquare$
