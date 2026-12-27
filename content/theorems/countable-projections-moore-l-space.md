---
name: Countable projections of Moore’s L-space
kind: general
concerns:
  properties: [gdelta-diagonal]
status: lean
lean: TopologyByExample.CountableDeletion.Moore.countable_projections
references:
  - source: moore-l-space-problem
    locator: 'Proposition 7.13, p. 17'
    note: 'The proof uses countability of the levels of the lower trace and oscillation trees.'
---
## Statement

The image of [Moore's $L$-space](../spaces/moore-zfc-l-space/index.md)
under projection to any countable set of circle coordinates is countable.

## Proof

Write $e_\alpha$ for the coherent sequence and $L(\alpha,\beta)$ for the
lower trace, [defined here](../spaces/paired-moore/index.md). For
$0<\alpha\le\beta$ it is a finite set of ordinals below $\alpha$, with
$L(\alpha,\alpha)=\varnothing$. Two properties are used.

* *Concatenation.* If $\alpha\le\beta\le\gamma$ and each element of
  $L(\beta,\gamma)$ is less than each element of $L(\alpha,\beta)$, then
  $L(\alpha,\gamma)=L(\alpha,\beta)\cup L(\beta,\gamma)$.
* *Limits.* If $\theta$ is a limit and $\gamma<\theta$, there is
  $\delta<\theta$ such that every element of $L(\alpha,\theta)$ exceeds
  $\gamma$ when $\delta<\alpha<\theta$.

*Lower traces.* We first show by induction on $\theta<\omega_1$ that
there are only countably many lists
$$
\bigl(L(\alpha,\beta)\bigr)_{0<\alpha\le\theta}
$$
as $\beta$ varies. For $\theta=0$ the list is empty. Suppose
$\theta>0$. There are only countably many choices $\beta<\theta$,
so fix $\beta\ge\theta$.

There is a $\delta<\theta$ such that
$$
L(\alpha,\beta)=L(\alpha,\theta)\cup L(\theta,\beta)
\qquad(\delta<\alpha\le\theta).
$$
At $\alpha=\theta$ this uses $L(\theta,\theta)=\varnothing$, and for
a successor $\theta$ we can simply take its predecessor as $\delta$.
For limit $\theta$, choose $\gamma<\theta$ above every member of the
finite set $L(\theta,\beta)$. The limit property of lower traces gives
$\delta<\theta$ such that every member of $L(\alpha,\theta)$ is
above $\gamma$ for $\delta<\alpha<\theta$. The concatenation property
then gives the displayed equality.

Thus it suffices to specify $\delta$, the list through $\delta$ and
the finite subset $L(\theta,\beta)$ of $\theta$. Each admits only
countably many possibilities by countability of $\theta$ and the
induction hypothesis.

*The circle coordinates.* Bound the chosen set of coordinates by a
countable ordinal $\theta$. Again we may set aside the countably many
$\beta\le\theta$. For $\beta>\theta$, coherence gives only finitely
many differences between $e_\beta$ and $e_\theta$ below $\theta$.
Consequently there are only countably many restrictions
$e_\beta\restriction\theta$.

At $0<\alpha\le\theta$ the oscillation count compares $e_\alpha$
and $e_\beta$ along $L(\alpha,\beta)$, a set of ordinals below $\alpha$.
Hence the trace list through $\theta$ and $e_\beta\restriction\theta$
determine all these counts, and with them all corresponding circle
coordinates of $p_\beta$. The remaining coordinate at $0$ has at most
countably many values, as it is an integer multiple of $z_0$.
This proves countability of the projection. $\blacksquare$
