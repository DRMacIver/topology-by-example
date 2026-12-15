---
value: false
status: lean
lean: TopologyByExample.SatV1.sorgenfreyLine_not_linearlyOrderable
---
Suppose a linear order $\prec$ on $\mathbb R$ induces the Sorgenfrey topology. The rational points form a
countable dense set $D$, and no point is isolated. We show that $\mathbb R$ is countable.

*Two-sided points.* Call $x$ two-sided if it has points of $\prec$ on both sides and no point immediately before or
after it. The neighbourhood $[x,x+1)$ contains an order interval $(l,u)\ni x$ with $l\prec x\prec u$, and by
density we find $d,f\in D$ with $x\in(d,f)\subseteq[x,x+1)$. If two two-sided points $x,x'$ gave the same pair
$(d,f)$, then $x'\in[x,x+1)$ and $x\in[x',x'+1)$, so $x=x'$. So there are only countably many two-sided points.

*Jumps.* Suppose $a\prec y$ with nothing between them. Then $a$ is not the least point and has no immediate
predecessor, since otherwise $\{a\}$ would equal an order ray or an order interval and would be open, whereas
the Sorgenfrey line has no isolated points. Choose $n$ with $1/(n+1)<|y-a|$ (real difference). The set
$[a,a+\frac1{n+1})$ is a neighbourhood of $a$, so it contains an order interval $C=(l,u)\ni a$, with $l\prec a$, and
$(l,a)$ is nonempty and open, so it contains some $d\in D$. Record $(n,d)$. Suppose two jumps $a\prec y$ and
$a'\prec y'$ with $a\prec a'$ have the same record. Then $y\preceq a'$, and $d\prec a\prec y\preceq a'$ with $d,a'$ in
the convex set $C'$ chosen for the second jump. So $a,y\in C'$, whence $|y-a|<\frac1{n+1}$, contradicting the choice of $n$.
So jumps are recorded injectively by $\mathbb N\times D$ and there are countably many points with an immediate
predecessor. The same argument for the reversed order handles points with an immediate successor.

Every point is two-sided, least, greatest, or has an immediate predecessor or successor, so $\mathbb R$ would be
countable, which is false. $\blacksquare$
