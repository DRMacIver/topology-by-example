---
name: 'Closed images of locally finite sets under a section'
kind: general
concerns:
  properties: [countable-extent, countably-compact]
status: lean
lean: TopologyByExample.StarCover.marks_closed
---
## Statement

Let $p:Y\to X$ be continuous with a section $s:X\to Y$ such that
each singleton $\{s(x)\}$ is clopen. If every point of $X$ has a
neighbourhood meeting $A\subseteq X$ in a finite set, then $s[A]$
is closed in $Y$.

## Proof

For $y\notin s[A]$ choose an open neighbourhood $U$ of $p(y)$
meeting $A$ in a finite set $F$. Then $p^{-1}(U)\setminus s[F]$
is an open neighbourhood of $y$ missing $s[A]$. $\blacksquare$
