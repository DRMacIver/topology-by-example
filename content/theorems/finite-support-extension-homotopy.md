---
name: Homotopy classes of maps to finite support extensions
kind: general
concerns:
  properties: [totally-separated, contractible]
  operators: [finite-support-extension]
status: lean
lean: TopologyByExample.FiniteSupportExtension.homotopic_iff
---
## Statement

Let $X$ be [totally separated](../properties/totally-separated.md).
Two continuous maps $f,g:Y\to F(X)$ into its
[finite support extension](../operators/finite-support-extension.md)
are homotopic if and only if every $y\in Y$ has a neighbourhood $V$
and a finite set $A\subseteq X$ such that
$$
z\in V,\quad f(z)\ne g(z)\quad\Longrightarrow\quad
\operatorname{supp} f(z)\cup\operatorname{supp} g(z)\subseteq A.
$$

## Proof

Given a homotopy, the track of $y$ is compact. It lies in an
[open chart](finite-support-extension-compact-subsets.md) consisting
of $X$ and the vertices supported in some finite set $A$. By compactness
of the time interval the same chart contains the tracks of all points
in some neighbourhood $V$ of $y$.
Each original point outside $A$ is a
[component of the chart](finite-support-extension-connected-compacta.md)
by itself. Thus every nonconstant track in the chart uses only labels
from $A$.

Conversely, set $h=f$ at coincidences and at a disagreement set
$$
h(z)=v_{\operatorname{supp} f(z)\cup\operatorname{supp} g(z)}.
$$
To see continuity at $y$, choose $V,A$ as above. Shrink $V$ so that
the supports of $f(z)$ avoid all labels in $A$ outside the support
of $f(y)$, and similarly for $g$. This is possible since the forbidden
set is finite and closed and the points supported in its complement
form an open set. At a disagreement in $V$, each support is now
contained in the corresponding support at $y$.

If $h(y)$ is a vertex, every neighbourhood of it therefore contains
the values at all nearby disagreements. At nearby coincidences use
continuity of $f$. If $h(y)$ is an original point, shrink $V$ again
so that $f,g$ take only original values there. Any disagreement
would have both singleton supports equal to the support of $h(y)$,
which is impossible. Hence $h=f$ on this neighbourhood.

Finally $f$ and $g$ both
[specialise to $h$](specialization-relative-homotopy.md) pointwise.
Joining the two homotopies gives the result. $\blacksquare$
