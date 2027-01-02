---
name: 'Colourings with permutations tending to the identity while their inverses escape'
kind: general
concerns:
  properties: [countable]
status: lean
lean: TopologyByExample.ContactRigid.escape_sequence
---
## Statement

Let a group $G$ act on a set $X$. The action *escapes* at $z\in X$ if for
all finite sets $A\subseteq G$ and $E,S\subseteq X$ there is $g\in G$ such
that

* $g^{-1}z\notin S$,
* $agx\notin S$ and $agx\ne g^{-1}z$ for all $a\in A$ and $x\in E$, and
* if $agx=bgy$ with $a,b\in A$ and $x,y\in E$, then $ax=by$.

Suppose that $G$ is countable, that $X$ is countably infinite, that the
action is transitive, that each $g\ne1$ has only finitely many fixed points
in some fixed infinite set $D\subseteq X$, and that the action escapes at
$z$. Then there are a colouring $c=(t,m):X\to\{0,1,2\}^2$ and a sequence
$(u_n)$ in $G$ with the following properties.

* $c$ is [rich](rich-colourings.md) on $D$ and separating, and
  $c(z)=(0,0)$.
* $c(u_n^{-1}z)=(2,2)$ for all $n$.
* For each $x\in X$ the map $n\mapsto u_nx$ is injective on
  $\{n:n\ge N\}$ for some $N$.
* For each $x\in X$ we have $u_nx\to x$ in the
  [coarse topology](rich-colouring-closures.md) of $c$.
* For all $a\in G$ and $x\in X$ we have $m(au_nx)=0$ for all large $n$.

## Proof

*The colouring.* Take finite sets $A\subseteq G$ and $E,S\subseteq X$, and
$f:A\times E\to\{0,1,2\}$ such that $f(a,x)=f(b,y)$ whenever $ax=by$. Ask
for $g\in G$ with $c(g^{-1}z)=(2,2)$, and with $agx\notin S$ and
$c(agx)=(f(a,x),0)$ for all $a\in A$ and $x\in E$. This is a
[local request](rich-colourings.md). Indeed, given a finite
$d\subseteq X$, take $g$ as in the definition of escape for $A$, $E$ and
$S\cup d$. The points $g^{-1}z$ and $agx$ are outside $d$, the first differs
from all the others, and $f(a,x)=f(b,y)$ whenever $agx=bgy$. So these
colours can be prescribed.

There are countably many such requests. Hence some colouring $c=(t,m)$ with
$c(z)=(0,0)$ is [rich on $D$, separating and satisfies all of them](rich-colourings.md).
The function $f(a,x)=t(ax)$ is allowed. So for all finite $A$, $E$ and $S$
there is $g$ with $c(g^{-1}z)=(2,2)$, $agx\notin S$ and
$c(agx)=(t(ax),0)$ for all $a\in A$ and $x\in E$.

*The sequence.* These elements $g$ give a
[sequence with the remaining properties](escaping-sequence-from-arrays.md).
$\blacksquare$
