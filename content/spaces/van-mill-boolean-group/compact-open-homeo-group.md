---
value: true
status: lean
lean: instance
references:
  - {source: van-mill-1983-translations, locator: "Theorem 3.1, description of the homeomorphisms"}
---
Evaluation at $0$ identifies the homeomorphism group with $H$ as a group,
since [every autohomeomorphism is a translation](uniquely-homogeneous.md).
Evaluation at $0$ is continuous in the compact-open topology because $\{0\}$
is compact.

For continuity of the inverse, suppose $K+a\subseteq U$ with $K$ compact
and $U$ open in $H$. For each $x\in K$ choose open neighbourhoods $V_x$ of
$x$ and $W_x$ of $a$ with $V_x+W_x\subseteq U$. Choose finitely many $V_x$
covering $K$. Every $b$ in the intersection of the corresponding $W_x$
satisfies $K+b\subseteq U$. Thus $a\mapsto(x\mapsto x+a)$ is continuous.
Composition and inversion now correspond to the
[continuous group operations on $H$](admits-topological-group-structure.md).
$\blacksquare$
