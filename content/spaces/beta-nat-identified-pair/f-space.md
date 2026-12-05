---
value: false
status: lean
lean: TopologyByExample.BetaNatIdentifiedPair.not_fSpace
---
Let $A_0 = \{4k : k \in \mathbb{N}\}$ and $A_1 = \{4k + 1 : k \in \mathbb{N}\}$, so $A_0 \in p$, $A_1 \in q$, and $A_0 \cap A_1 = \emptyset$. Define $f_0, f_1 : \beta\mathbb{N} \to \mathbb{R}$ by setting $f_0(u) = \tfrac{1}{k + 1}$ when $u$ is the principal ultrafilter at $4k \in A_0$ and $f_0(u) = 0$ otherwise, and $f_1(u) = \tfrac{1}{k + 1}$ when $u$ is the principal ultrafilter at $4k + 1 \in A_1$ and $f_1(u) = 0$ otherwise. Both $f_0$ and $f_1$ are continuous on $\beta\mathbb{N}$ (each vanishes at all non-principal ultrafilters and tends to $0$ along $A_0$ or $A_1$) and satisfy $f_0(p) = f_0(q) = 0$ and $f_1(p) = f_1(q) = 0$, so they descend to continuous functions $\bar{f}_0, \bar{f}_1 : X \to \mathbb{R}$. Their cozero sets $\{\bar{f}_0 \ne 0\} = \pi(A_0)$ and $\{\bar{f}_1 \ne 0\} = \pi(A_1)$ are disjoint, yet $\pi(p) \in \overline{\pi(A_0)}$ (since $A_0 \in p$) and $\pi(p) = \pi(q) \in \overline{\pi(A_1)}$ (since $A_1 \in q$). Hence two disjoint cozero sets in $X$ do not have disjoint closures, so $X$ is not an F-space. $\blacksquare$
