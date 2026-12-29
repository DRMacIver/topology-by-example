---
value: true
status: lean
lean: instance
---
The open singleton at $*$ is compact. At $z=(x,(a,b))$ let
$U=\{z\}\cup T(A,r)$ be a [basic neighbourhood](index.md).
Choose a compact interval $K\subseteq A$ with $x$ in its interior
and a rational $t$ with $r<t<b$. Then
$V=\{z\}\cup T(\operatorname{int}K,t)$ is a neighbourhood of $z$
contained in $U$. We verify $V\ll U$ by the
[ultrafilter test](../../theorems/way-below-open-ultrafilter.md).

Let $\mathcal F$ be an ultrafilter containing $V$. If it is principal
at $z$ or at $*$, it has a limit in $U$. Otherwise, it contains the
tail $T(\operatorname{int}K,t)$ with $*$ removed. Project each node
to its horizontal coordinate, assigning $0$ to $*$. The image
ultrafilter contains $K$, so it converges to some $y\in K$.

Choose rationals $r<c<d<t$. Then $w=(y,(c,d))$ lies in $U$.
Each basic neighbourhood of $w$ contains a tail $T(B,s)$ with
$y\in B$ and $s<d$. The inverse image of $B$ belongs to
$\mathcal F$, and its intersection with $T(\operatorname{int}K,t)$
lies in $T(B,s)$ because $s<t$. Thus $\mathcal F$ converges to $w$.
$\blacksquare$
