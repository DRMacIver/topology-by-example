---
name: 'Bounded turning passes to the closure'
kind: general
concerns: {properties: [locally-connected, connected]}
status: lean
lean: TopologyByExample.IsBoundedTurning.closure
---
## Statement

The closure of a metric subspace with [bounded turning](bounded-turning-local.md)
has bounded turning.

## Proof

Let $S$ have constant $C$. For $x,y\in\overline S$ with $r=d(x,y)>0$,
take $a\in S\cap B(x,r)$. Every point of $S\cap B(x,2r)$ can be joined to
$a$ in $S$ by a connected set of diameter at most $3Cr$. The union of
all these sets is connected because all contain $a$. Its closure lies
in $\overline S$, contains $x,y$ and is contained in the closed ball of
radius $(3C+1)r$ about $x$. Thus $2(3C+1)$ works. A singleton suffices
when $x=y$. $\blacksquare$
