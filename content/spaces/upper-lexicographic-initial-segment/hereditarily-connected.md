---
value: true
status: lean
lean: TopologyByExample.UpperLexSegment.hereditarilyConnected
---
Every open set is an upper set in the lexicographic order. Given open sets
$U,V$ with $U\not\subseteq V$, pick $x\in U\setminus V$. Each point of $V$
is greater than $x$, so $V\subseteq U$. The open sets therefore form a
chain, which is [equivalent to hereditary connectedness](../../properties/hereditarily-connected.md). $\blacksquare$
