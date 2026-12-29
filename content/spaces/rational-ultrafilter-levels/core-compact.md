---
value: true
status: lean
lean: instance
---
At $d_n$ the open singleton is compact. At $x=(p,(a,b))$, let
$U=\{x\}\cup T(A,r)$ be a [basic neighbourhood](index.md).
Choose $r<t<b$ and put $V=\{x\}\cup T(A,t)$. We show $V\ll U$
by the [ultrafilter test](../../theorems/way-below-open-ultrafilter.md).

Let $\mathcal F$ be an ultrafilter containing $V$. If it contains
$\{x\}$ it converges to $x$. Otherwise it contains $T(A,t)$, so
its image under $\pi$ contains $\widehat A$. This clopen subset of
[compact $\beta\mathbb N$](../stone-cech-naturals/compact.md) is
compact, so the image ultrafilter converges to some $q\in\widehat A$.

Choose rationals $r<c<d<t$. Then $y=(q,(c,d))\in U$. Every
basic neighbourhood of $y$ contains $T(B,s)$ with $B\in q$ and
$s<d$. Since $\widehat B$ is a neighbourhood of $q$,
$\pi^{-1}(\widehat B)$ belongs to $\mathcal F$. Its intersection
with $T(A,t)$ lies in $T(B,s)$ because $s<t$. Thus $\mathcal F$
converges to $y$, as required. $\blacksquare$
