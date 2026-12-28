---
name: Compact coherent Alexandrov spaces have finitely generated fundamental groups
kind: implication
hypotheses: [compact, coherent, alexandrov]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.AlexandrovLoops.fg_of_compact_coherent
---
## Statement

Every [compact](../properties/compact.md) [coherent](../properties/coherent.md)
[Alexandrov](../properties/alexandrov.md) space has
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

Write $y\le z$ if $z$ lies in the least open neighbourhood
$\uparrow y$. Choose a finite set $P$ such that the sets $\uparrow a$
for $a\in P$ cover the space, and assign to each $y$ some
$p(y)\in P$ below it.

Each $\uparrow a$ is saturated and compact, since any open set
containing $a$ contains all of $\uparrow a$. By coherence,
$\uparrow a\cap\uparrow b$ is compact for $a,b\in P$.
Choose a finite set $Q(a,b)$ in this intersection whose principal
upper sets cover it.

Fix a basepoint. Choose an access path to each reachable $a\in P$,
and reach $y$ by going through $p(y)$ followed by an upward step.
The [loop generators](alexandrov-fundamental-group-generators.md)
for $y\le z$ now run, between access paths, through
$$a=p(y)\longrightarrow y\longrightarrow z\longrightarrow b=p(z).$$
Pick $q\in Q(a,b)$ below $z$. Up to homotopy relative to endpoints,
the part from $a$ to $z$ can go through $q$ instead, since
$\uparrow a$ is contractible. The part from $z$ to $b$ can likewise
go through $q$. The retraced path cancels, leaving only the finitely
many possibilities $a\longrightarrow q\longrightarrow b$. $\blacksquare$
