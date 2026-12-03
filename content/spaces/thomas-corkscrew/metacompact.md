---
value: true
status: lean
lean: TopologyByExample.ThomasCorkscrew.metacompactSpace
---
For each point $y = (s, t)$ of the Thomas plank $P = ((\mathbb{R} \cup \{\infty\}) \times [0, \omega]) \setminus \{(\infty, \omega)\}$, define an open neighbourhood $A_y \subseteq P$ by fixing each non-limit coordinate:

- if $s \in \mathbb{R}$ and $t \in \mathbb{N}$, set $A_y = \{(s, t)\}$;
- if $s = \infty$ and $t \in \mathbb{N}$, set $A_y = (\mathbb{R} \cup \{\infty\}) \times \{t\}$;
- if $s \in \mathbb{R}$ and $t = \omega$, set $A_y = \{s\} \times [0, \omega]$.

Each $A_y$ is open in $P$ because each fixed coordinate ($s \in \mathbb{R}$ or $t \in \mathbb{N}$) is isolated in its factor. A point $w = (u, v) \in P$ can belong to $A_y$ only when $s \in \{u, \infty\}$ and $t \in \{v, \omega\}$; since $(\infty, \omega) \notin P$, each $w \in P$ belongs to at most three sets $A_y$.

On the unglued space $Z$, assign to each $(n, y) \in P_n$ the open neighbourhood $\{n\} \times A_y \subseteq P_n$, and assign the whole space $Z$ to both ends $a^-$ and $a^+$. Every point of $Z$ belongs to at most five of these neighbourhoods (at most three from its own plank plus the two assigned to $a^-$ and $a^+$). Because the [quotient map $q : Z \to X$ is closed](regular.md), the [closed-image theorem for point-finite neighbourhood assignments](../../theorems/closed-image-point-finite-neighbourhoods-metacompact.md) shows that $X$ is metacompact. $\blacksquare$
