---
value: true
status: lean
lean: TopologyByExample.RefinedLimitLevel.countablyPracompact
---
Every nonempty open set of $X$ contains $U\cap D$ for some nonempty
product open set $U$. Such a set meets $D$, since $\mathbb N$ is dense
in $\mathbb N^*$. Every sequence in $D$ has a cluster point $x$ in the
[compact product](submetrizable.md). Each neighbourhood of $x$ in $X$
contains the trace on $D$ of a product neighbourhood of $x$, so the
sequence still clusters at $x$ in $X$. $\blacksquare$

Thus $X$ is [selectively pseudocompact](../../theorems/countably-pracompact-implies-selectively-pseudocompact.md)
and hence [feebly compact](../../theorems/selectively-pseudocompact-implies-feebly-compact.md).
