---
name: 'Continuous separation using nested neighbourhoods'
order: 34
status: lean
lean: TopologyByExample.EscapingTraces.Data.completely_regular
---
## Statement

Suppose $J$ is a densely ordered linear order with at least two points.
Suppose that for each $x\in B\in\mathcal B$ there are $V_r\in\mathcal B$
for $r\in J$ with $x\in V_r\subseteq B$ and
$\overline{V_r}^{\,X}\subseteq V_s$ when $r<s$.
Then $Y$ is [completely regular](../../../properties/completely-regular.md).

## Proof

The points outside $X$ have clopen neighbourhood bases by
[clopenness of tails](tails.md) and the definition at integers.
Characteristic functions of their complements give the required
continuous separation there.

Given $x\in X$ in an open $U\subseteq Y$, take
$x\in P(B,k)\subseteq U$ and choose $V_r$ as in the hypothesis.
For $r<s$, any $P(V_s,m)$ contains the closure of $P(V_r,l)$ for
some $l$, by the [closure formula](closure.md) and almost inclusion
of the traces. It therefore contains $\overline{P(V_r,0)}$ apart
from finitely many integers.

For a closed $C$ inside an open $O$, call the pair *admissible*
if some $r<s$ satisfy
$C\subseteq\overline{P(V_r,0)}$ apart from finitely many integers
and $P(V_s,m)\subseteq O$ for some $m$.
Start with $O=U$. Choose $r<s$, take $m$ with
$P(V_s,m)\subseteq P(B,k)$ and let $C$ be the closure of a late
$P(V_r,l)$ inside $P(V_s,m)$. Then $x\in C$.

For any admissible pair choose $r<t<s$ and a patch $P(V_t,l)$
whose closure lies in $P(V_s,m)$. It misses only finitely many
integers of $C$ and no other points of $C$. Add the missed points.
As these singletons are clopen the resulting open $W$ satisfies
$C\subseteq W\subseteq\overline W\subseteq O$.
Both $(C,W)$ and $(\overline W,O)$ are admissible, using $r<t$
and $t<s$ respectively.

Repeated insertion gives open sets $W_d$ indexed by the dyadic
rationals in $(0,1)$, all containing the initial $C$ and contained in
$U$, with $\overline{W_d}\subseteq W_e$ when $d<e$.
The function $y\mapsto\inf(\{d:y\in W_d\}\cup\{1\})$ is continuous.
Its strict lower level sets for $0<a\le 1$ are unions of $W_d$
for $d<a$. Its strict upper level sets for $0\le a<1$ are unions of
$Y\setminus\overline{W_d}$ for $d>a$.
It vanishes at $x$ and equals one off $U$. $\blacksquare$
