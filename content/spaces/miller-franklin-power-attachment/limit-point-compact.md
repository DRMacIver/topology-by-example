---
value: false
status: lean
lean: TopologyByExample.CorkscrewMillerMainClosures.millerFranklinPower_not_limitPointCompact
lean_proof: TopologyByExample.CorkscrewMillerMainClosures.millerFranklinPower_not_limitPointCompact required_pos_ch
---
Fix a point $q$ in the ambient plane continuum outside $M$, and define the continuous function $g(w) = d(\pi(w), q)^{-1}$ on $X$. Because $M^{\circ}$ is dense in the ambient continuum, $g$ is unbounded, so we may recursively choose a sequence $(w_n)_{n \in \mathbb{N}}$ in $X$ with $g(w_{n+1}) > g(w_n) + 1$ for all $n$. The set $S = \{w_n : n \in \mathbb{N}\}$ is infinite. For any $x \in X$, the open neighbourhood $g^{-1}((g(x) - 1, g(x) + 1))$ meets $S$ in only finitely many points; since $X$ is Hausdorff, removing those points other than $x$ leaves a neighbourhood of $x$ meeting $S \setminus \{x\}$ emptily. Hence $S$ has no accumulation point in $X$. $\blacksquare$
