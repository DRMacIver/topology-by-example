---
name: Extending maps across interval gaps by small paths
kind: general
status: lean
lean: TopologyByExample.Peano.IntervalClosedSet.exists_continuous_extension
---
## Statement

Let $C\subseteq[0,1]$ be closed and contain $0,1$. If $X$ is a nonempty compact
path-connected locally path-connected metric space, every continuous
map $f:C\to X$ extends to a continuous map $g:[0,1]\to X$.

## Proof

Choose [uniformly small joining paths](compact-locally-path-connected-small-paths.md)
$p_{x,y}$. For each complementary interval $(a,b)$ of $C$, define
$$g(t)=p_{f(a),f(b)}\left(\frac{t-a}{b-a}\right),\qquad a<t<b,$$
and put $g=f$ on $C$. The endpoints $a,b$ belong to $C$, since $C$ is
closed and contains $0,1$. Thus the formula agrees with $f$ at both
endpoints and is continuous on each gap.

It remains to check continuity at $c\in C$. Fix $\varepsilon>0$.
Uniform continuity of $f$ and the small-path condition give $\eta>0$
such that, whenever $|t-c|<\eta$ and the gap containing $t$ has length
less than $\eta$, one has $d(g(t),f(c))<\varepsilon$. Indeed, its two
endpoints are close enough for the whole joining path to stay within
$\varepsilon/2$ of $f(a)$; the point $a$ is within $2\eta$ of $c$, so
$f(a)$ is within $\varepsilon/2$ of $f(c)$. Points of $C$ satisfy the
same bound by continuity of $f$.

For the left side, if some $a\in C$ satisfies $c-\eta<a<c$, then every
point sufficiently near $c$ from the left lies between $a$ and $c$.
Its gap has length at most $c-a<\eta$, so the preceding bound applies.
If there is no such $a$, all nearby points to the left of $c$, when
there are any, lie in one complementary interval ending at $c$.
Continuity of that interval's selected path gives the bound instead.
For the right side, a point $b\in C$ with $c<b<c+\eta$ makes every
intervening gap short; if there is none, the nearby points lie in one
complementary interval starting at $c$. Its selected path is continuous
at its initial endpoint. Combining these two one-sided bounds proves
continuity at $c$, including at $0$ and $1$. $\blacksquare$
