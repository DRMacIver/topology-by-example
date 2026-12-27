---
name: 'Finite selections along an ultrafilter'
order: 1
status: lean
lean: TopologyByExample.MichaelScale.restricted_iff
---
## Statement

Let $U$ be a free ultrafilter on $\mathbb N$. A space is *$U$-Menger*
if for each sequence $(\mathcal V_n)$ of open covers one can select
finite subfamilies $\mathcal F_n\subseteq\mathcal V_n$ with
$$
  \{n:x\in\bigcup\mathcal F_n\}\in U
$$
for each point $x$. It suffices to test sequences in which no cover
has a finite subcover.

## Proof

If every cover has a finite subcover, take those subcovers. Otherwise
choose one cover without a finite subcover. Temporarily replace each
cover having a finite subcover by a copy of that one. Make selections
for the modified sequence, then restore the original covers, selecting
finite subcovers at all restored positions. Each point retains every
successful index. $\blacksquare$
