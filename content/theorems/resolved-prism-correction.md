---
name: 'Matching countably many interval coordinates at positive times'
kind: general
concerns:
  properties: [first-countable, weakly-contractible]
status: lean
lean: TopologyByExample.LuzinResolution.correction
---
## Statement

For the [resolved prism](resolved-prism.md) $X_E$ and any countable
set $S\subseteq E$, there is a continuous function
$A:(0,\infty)\times X_E\to[-1,1]$ such that, for each $x\in S$,
some $\varepsilon_x>0$ satisfies

$$
A(s,p)=z_x(p)\quad\text{whenever}\quad
0<s<\varepsilon_x,\quad |t(p)-x|\le s.
$$

## Proof

Number the members of $S$ injectively by natural numbers $n(x)$.
Choose $0<r_x<1/(1+n(x))$ so that $4r_x<|y-x|$ for every earlier
site $y$. There are only finitely many earlier sites. Put

$$
w_x(s,p)=\min\left\{1,\max\left\{0,\min\left\{
  2-\frac{2s}{r_x},\,2-\frac{|t(p)-x|}{s}
\right\}\right\}\right\}.
$$

A nonzero weight requires $s<r_x$ and $|t(p)-x|<2s$. Two weights
cannot be nonzero at once. If $y$ were earlier than $x$ this would
give $|y-x|<4s<4r_x$.

At positive times only finitely many weights can be nonzero in
a neighbourhood of any given point because $r_x<1/(1+n(x))$.
Consequently

$$
A(s,p)=\sum_{x\in S} w_x(s,p)z_x(p)
$$

is continuous and has absolute value at most one. Taking
$\varepsilon_x=r_x/2$ ensures $w_x(s,p)=1$ in the indicated
region. $\blacksquare$
