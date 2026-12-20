---
value: true
status: lean
lean: TopologyByExample.RigidBranchLine.rigid
---
Two points cannot be separated by disjoint open sets precisely when
they have the same coordinate $t$ and their histories agree strictly
before $t$. Indeed, projection separates different coordinates. If
the histories differ at $q<t$, their [open paths](locally-one-euclidean.md)
restricted to $(q,\infty)$ separate the points. Conversely, histories
agreeing strictly before $t$ give paths that coincide all the way up to
$t$ from the left, so any two neighbourhoods meet.

At an irrational coordinate this makes each class a singleton. At
$q\in\mathbb Q$ the class of $(q,h)$ has exactly $2+c(q,h_{<q})$
points, one for each allowed value at $q$. Any homeomorphism $f$
preserves these sizes. By injectivity of $c$, it therefore preserves the
coordinate and all strictly earlier choices at every rational coordinate.
By continuity of the first coordinate of $f\circ g_b$ and density of
the rationals, $f$ preserves every real coordinate.

Write $f(t,h)=(t,k)$. The range of $g_k$ is open, so we can choose
a rational $q>t$ close enough to $t$ that $f(g_h(q))$ belongs to this
range. It must equal $g_k(q)$. The earlier choices at $q$ thus agree,
giving $h=k$ since both vanish above $t$. $\blacksquare$
