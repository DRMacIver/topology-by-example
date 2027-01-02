---
value: false
status: lean
lean: TopologyByExample.DihedralIntegers.not_compactOpenHomeoGroup
---
Let $\tau_n$ be the translation $x\mapsto x+n$. We show that every nonempty finite intersection of subbasic sets of the compact-open
topology contains $\tau_n$ for all $n$ outside a set that is nowhere dense in $\mathbb Z_2$, and we derive a contradiction
from this.

*A compact subset $K\neq\mathbb Z$ of $X$ is nowhere dense in $\mathbb Z_2$.* Let $p\in\mathbb Z\setminus K$ and suppose that the closure of $K$ in
$\mathbb Z_2$ contains a nonempty open set $W$. By the [second property of $\varphi$](index.md), applied to $W-p$, there is
$m'\in\Gamma$ with $m'+p\in W$ and $\varphi(m')=0$. For $m=m'+p$ we have $m\in\Gamma$ and $\varphi(m)=p$. As $m$ belongs to the
closure of $K$ and not to $\mathbb Z$, some sequence of distinct elements of $K$ converges to $m$. Let $D$ be the set of its terms. For
$x\in K$ the set $(D\setminus\{x\})\cup\{p\}$ [is closed](index.md), and it does not contain $x$. So its complement is an open neighbourhood of
$x$ that contains at most one point of $D$. Finitely many of these neighbourhoods cover $K$, which contradicts the infinity
of $D\subseteq K$.

*A closed subset $C\ne\mathbb Z$ of $X$ has a countable closure in $\mathbb Z_2$.* The closure is $C\cup L(C)$.

*For such $K$ and $C$ the set $N(K,C)=\{n\in\mathbb Z:(n+K)\cap C\ne\varnothing\}$ is nowhere dense in $\mathbb Z_2$.* Let $B$ and $A$ be the
closures of $K$ and $C$ in $\mathbb Z_2$. The set $A-B$ is compact and contains $N(K,C)$. It is the union of the countably many nowhere dense
sets $a-B$, $a\in A$. By Baire's theorem it has no interior points.

*Every neighbourhood of a homeomorphism $g$ contains $\tau_n$ for all $n$ outside a nowhere dense set.* A finite union of nowhere
dense sets is nowhere dense, so it suffices to consider a set $\{h:h(K)\subseteq U\}$ that contains $g$, with $K$ compact and $U$ open. If
$K=\mathbb Z$, then $U=\mathbb Z$, and if $U=\varnothing$, then $K=\varnothing$. In both cases the set contains all $\tau_n$. In all other cases $K\ne\mathbb Z$, and
$C=\mathbb Z\setminus U$ is a closed set other than $\mathbb Z$. Then $\tau_n(K)\subseteq U$ for all $n\notin N(K,C)$.

*The group operations are not continuous.* Suppose that they are. Then $(f,h)\mapsto f^{-1}h$ is continuous. The set
$$
O=\{h:h(0)\in\mathbb Z\setminus\{0\}\}
$$
is an open set that contains $\tau_1^{-1}$. So there are neighbourhoods $N_1$ of $\tau_1$ and $N_2$ of the identity such that
$f^{-1}h\in O$ for all $f\in N_1$ and $h\in N_2$. Since $\mathbb Z$ is dense in $\mathbb Z_2$, it is not the union of two sets that are nowhere
dense in $\mathbb Z_2$. So some $\tau_n$ belongs to both $N_1$ and $N_2$. Then $\tau_n^{-1}\tau_n\in O$. But the identity does not belong to $O$.
$\blacksquare$
