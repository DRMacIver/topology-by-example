---
name: Sets whose sequences cluster in a space with a Gδ diagonal
kind: general
concerns:
  properties: [gdelta-diagonal, countably-pracompact]
status: lean
lean: TopologyByExample.CountablyPracompactSpace.clusterSet_le_continuum
---
## Statement

Suppose $X$ has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md)
and $D\subseteq X$. If every sequence in $D$ has a cluster point
in $X$, then $|D|\le\mathfrak c$.

## Proof

Suppose $|D|>\mathfrak c$. Write the diagonal as $\bigcap_n W_n$,
where the $W_n$ are open in $X^2$. Colour each ordered pair of
distinct $x,y\in D$ by a natural number $c(x,y)$ such that
$(x,y)\notin W_{c(x,y)}$.

We give the countable-colour argument for pairs. Build a nonempty
$H\subseteq D$ of size at most $\mathfrak c$ with the following
property. Given countably many $x_i\in H$ and colours $k_i$, if
there is a $y\in D$ distinct from all $x_i$ with $c(x_i,y)=k_i$
for every $i$, there is such a $y$ in $H$. To do this, start
with one point. At each successor stage adjoin one witness for
every such request using points already chosen. Take unions at
limits and stop at $\omega_1$. Each step adds at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ points. Every countable list
of points in the final union is present at some earlier stage.

Fix $b\in D\setminus H$. Choose distinct $x_\alpha\in H$ for
$\alpha<\omega_1$, requiring
$$
c(x_\alpha,x_\beta)=c(x_\alpha,b)
\qquad(\alpha<\beta<\omega_1).
$$
At stage $\beta$ these are countably many requirements witnessed
by $b$, so a suitable $x_\beta$ exists in $H$. For some $n$,
uncountably many $x_\alpha$ have $c(x_\alpha,b)=n$.

Take a sequence of distinct points from this last set and let $p$
be a cluster point. Some neighbourhood $U$ of $p$ satisfies
$U\times U\subseteq W_n$. But $U$ contains two terms $x_\alpha$,
$x_\beta$ with $\alpha<\beta$, contradicting the choice of colour.
$\blacksquare$
