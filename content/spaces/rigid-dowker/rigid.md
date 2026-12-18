---
value: true
status: lean
lean: instance
---
For any nonroot $x$, the least size of a set accumulating at $x$
without containing it is $\kappa(x)$. Indeed, any $\kappa(x)$
children suffice. Conversely, if $x\notin S$ and $|S|<\kappa(x)$,
the letters occurring in the words of $S$ form a set $B$ of size
less than $\kappa(x)$, since the label is uncountable. Take $x$
together with all points whose words contain a letter outside $B$.
This neighbourhood misses $S$. It is open because it contains no roots,
contains all the children of each of its points other than $x$, and
omits at most $|B|$ children of $x$.

The nonroots form a dense open set $G$, since every neighbourhood of a
root meets its children. A homeomorphism $h$ preserves the least size
just computed, so it fixes every point of $G\cap h^{-1}(G)$ by
injectivity of the labels. This intersection is dense. The space is
Hausdorff by [normality](normal.md) and [$T_1$ separation](t1.md), so
$h$ is the identity everywhere. $\blacksquare$
