---
name: 'Projective permutations over an algebraically closed field'
kind: general
concerns:
  properties: [homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.ProjectiveAction.line_facts
---
## Statement

Let $K$ be an algebraically closed field of characteristic other than $2$.
Let $P(K)=K\cup\{\infty\}$ be the projective line, and let
$\mathrm{PGL}_2(K)$ be the group of its *projective permutations*
$$
x\mapsto\frac{\alpha x+\beta}{\gamma x+\delta}
\qquad(\alpha\delta-\beta\gamma\ne0).
$$

* If $x\ne y$ and $u\ne v$ in $P(K)$, then some projective permutation sends
  $x$ to $u$ and $y$ to $v$.
* Every projective permutation has a fixed point.
* A projective permutation other than the identity has only finitely many
  fixed points.

## Proof

*Double transitivity.* It suffices to send any distinct $x,y$ to $\infty$ and
$0$. If $x\ne\infty$, apply first $w\mapsto1/(w-x)$, which sends $x$ to
$\infty$. Then $y$ goes to some element of $K$, and a translation sends it
to $0$ while fixing $\infty$.

*Fixed points.* Let $g$ be as displayed. If $\gamma=0$, then $g$ fixes
$\infty$, and on $K$ it is an affine map, which is the identity or has at
most one fixed point. Let $\gamma\ne0$. Then $\infty$ is not fixed, and a
fixed point $x\in K$ satisfies
$$
\gamma x^2+(\delta-\alpha)x-\beta=0 .
$$
So there are at most two. Conversely, this quadratic has a root $x\in K$,
and then $\alpha x+\beta=x(\gamma x+\delta)$. Here
$\gamma x+\delta\ne0$, since otherwise $\alpha x+\beta=0$ too, against
$\alpha\delta-\beta\gamma\ne0$. Hence $g(x)=x$. $\blacksquare$
