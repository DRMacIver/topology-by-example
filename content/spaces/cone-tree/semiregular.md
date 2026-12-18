---
value: true
status: lean
lean: instance
---
Fix a [basic neighbourhood](first-countable.md) $D=D_N(x)$.
Let $y\notin D$. At most one of the two blocks headed by $y$ can
contain $x$, so choose $b$ with $x\notin B(y,b)$.

Discard from the family $C(y(b,i))$ any cone containing $x$ or
its parent, if it has one. The remaining cones miss $D$. Indeed,
any two cones that meet are nested. None of the remaining cones
can contain the head of a cone used in $D$, since that head is
a child of $x$ or of its parent and cannot equal $y(b,i)$.
Nor can a remaining cone lie strictly inside a cone used in $D$,
since that would put $y$ in $D$.

The union of the remaining cones is open, as it includes all but
finitely many child cones of $B(y,b)$ and is closed under taking
descendants. Every neighbourhood of $y$ meets this union and thus
meets the complement of $\overline D$. Hence
$\operatorname{int}\overline D=D$. $\blacksquare$
