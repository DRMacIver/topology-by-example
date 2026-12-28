---
value: true
status: lean
lean: TopologyByExample.PartialLine.cutPointSpace
---
Call two partial functions compatible if they agree on the
intersection of their domains. If $z\in V$ and $L(z)$ is
compatible with $L(x)$, then $z$ belongs to the closure of
$P(V,L(x))$. Indeed, for any ordinary open neighbourhood
$W$ of $z$, take $t\in W\cap V$ with $A(t)=L(z)\cup L(x)$.
This is a partial function, so $t$ lies in both $P(W,L(z))$
and $P(V,L(x))$.

Now suppose two basic neighbourhoods $P(V,L(x))$ and
$P(W,L(y))$ have $V\cap W\ne\varnothing$. Choose $n$ larger
than all coordinates used by either label and take
$z\in V\cap W$ with $A(z)=\{(n,0)\}$. The label $L(z)$ uses
only the coordinates $n,n+1$, so is compatible with both
labels. Thus the closures of the two neighbourhoods meet at $z$.

Consequently, basic neighbourhoods on opposite sides of a
clopen partition must have disjoint ordinary domains. Each
side is therefore Euclidean open, since with every such
neighbourhood it contains the entire ordinary domain.
Connectedness of the usual line excludes a nontrivial clopen
partition. Removing any point separates the two ordinary open
rays. $\blacksquare$
