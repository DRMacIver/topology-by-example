---
value: false
status: lean
lean: TopologyByExample.FiniteSupportExtension.not_cdh_real
---
Let $D$ be a countable dense subset of the real line, $E = D \cup \{v_\varnothing\}$ and $y \in \mathbb{R}$. Every open set containing a vertex contains $v_\varnothing$, so $E$ is dense, and so is $E \cup \{v_{\{y\}}\}$; both are countable. Every neighbourhood of $v_{\{y\}}$ contains $v_\varnothing$. On the other hand, no point $x$ of $E$ has a point other than itself in all of its neighbourhoods: $v_\varnothing$ is isolated, and a real point has neighbourhoods inside the open copy of the real line, which is T₁. If a homeomorphism $h$ carried $E$ onto $E \cup \{v_{\{y\}}\}$, the point $x = h^{-1}(v_{\{y\}})$ of $E$ would have $h^{-1}(v_\varnothing) \ne x$ in all of its neighbourhoods. So there is no such homeomorphism, and the space is not countable dense homogeneous. $\blacksquare$
