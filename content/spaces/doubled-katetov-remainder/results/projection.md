---
name: 'The projection onto $\beta\mathbb N$'
order: 1
status: lean
lean: TopologyByExample.DoubledKatetovRemainder.projection
---
## Statement

The map $\pi$ to the [Stone–Čech compactification of the natural numbers](../../stone-cech-naturals/index.md)
that sends each $n\in D$ to the principal ultrafilter at $n$ and
both points of $P_q$ to $q$ is a continuous surjection.

## Proof

Every ultrafilter is principal or free. Indeed, one missing a cofinite
set contains a finite set, hence a singleton. This proves surjectivity.

For $A\subseteq D$ the basic clopen set $\widehat A=\{q:A\in q\}$
has inverse image
$$
\pi^{-1}(\widehat A)=A\cup\bigcup_{\substack{q\ \mathrm{free}\\A\in q}}P_q.
$$
The trace on $D$ is $A$, a member of every free ultrafilter in the
union, so this inverse image is open. $\blacksquare$
