---
value: true
status: lean
lean: TopologyByExample.WithOrigins.injectivelyPathConnectedSpace_circle
---
## Proof

Let $x, y \in X$ be distinct points. Each map $\varphi_k : S^1 \to X$ ($k \in \{0, 1\}$) is continuous and injective, with image $X \setminus \{b\}$ for $k = 0$ and $X \setminus \{a\}$ for $k = 1$.

If $\{x, y\} \ne \{a, b\}$, then both $x$ and $y$ lie in the image of $\varphi_k$ for at least one $k \in \{0, 1\}$. Since the [circle is injectively path connected](../circle/injectively-path-connected.md), their preimages under $\varphi_k$ are joined by an injective continuous map $[0, 1] \to S^1$, and composing with $\varphi_k$ joins $x$ to $y$ by an injective continuous map $[0, 1] \to X$.

It remains to join the two origins $a$ and $b$. Define $\gamma : [0, 1] \to X$ by $\gamma(t) = \varphi_0(e^{2\pi i t})$ for $0 \le t < 1$ and $\gamma(1) = b$. On $[0, 1)$, $\gamma$ agrees with the continuous map $t \mapsto \varphi_0(e^{2\pi i t})$, while on $(0, 1]$, $\gamma$ agrees with the continuous map $t \mapsto \varphi_1(e^{2\pi i t})$ (since $\varphi_0(z) = \varphi_1(z)$ for $z \ne 1$ and $\varphi_1(e^{2\pi i}) = \varphi_1(1) = b$). Hence $\gamma$ is continuous on $[0, 1]$. It is injective because $t \mapsto e^{2\pi i t}$ is injective on $[0, 1)$ and $b \notin \varphi_0(S^1)$. Reversing $\gamma$ (replacing $t$ by $1 - t$) joins $b$ to $a$. $\blacksquare$
