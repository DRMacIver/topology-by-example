---
value: false
status: lean
lean: TopologyByExample.SigmaCantorTrace.not_stronglyStarLindelof
---
For $r\in\mathbb R$ let $z_r$ have value zero at $r+1$ and value one
everywhere else. Use the open neighbourhoods
$$
U_r=\{z_r\}\cup\{x\in D:x(r)=1\}.
$$
These points lie outside $D$ and form a closed set, since every subset
of the [closed discrete remainder](closed-discrete-continuum.md) is closed.
A point in $D$ belongs to only countably many $U_r$, by its support,
and a point outside $D$ belongs to at most one.

Adjoin the complement of the set of all $z_r$ to form an open cover.
Any set with full star must meet every $U_r$, the only cover member
containing $z_r$. Each point meets only countably many patches, so covering
all $\mathfrak c$ indices takes at least $\mathfrak c$ points, as in the
[point-countable expansion bound](../../theorems/weak-extent-open-expansion.md). $\blacksquare$
