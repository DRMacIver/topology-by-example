---
name: A tenth power relation from a pair of group relations
kind: general
concerns:
  properties: [torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.FivePresentation.tenth
---
## Statement

Suppose $x,t$ in a group satisfy $x^2=t^5=(t^{-1}x)^3$. Then $t^{10}=1$.

## Proof

The common power $z=x^2=t^5$ commutes with $x$ and $t$.
Multiplying $x^2=(t^{-1}x)^3$ on the left by $t$ and on the right by
$x^{-1}t$ gives $txt=xt^{-1}x$. Squaring gives $txt^2xt=xt^3x$,
since $t^{-1}x^2t^{-1}=t^3$.

Put $w=xt^2xt^{-2}x$. Applying the squared relation twice and moving
$t^5$ past $x$ gives
$$
\begin{aligned}
twt&=xt^3xt^{-3}xt\\
   &=xt^{-2}xt^2xt\\
   &=xt^{-3}xt^3x\\
   &=w.
\end{aligned}
$$
Thus $t^5wt^5=w$. Since $t^5$ commutes with $w$, we have $t^{10}=1$.
$\blacksquare$
