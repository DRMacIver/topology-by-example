---
name: The space of dyadic step functions is semiregular iff the space is
kind: transfer
operator: dyadic-step-functions
rule: iff-all
property: semiregular
status: lean
lean: TopologyByExample.DyadicSteps.semiregularSpace_iff
---
## Statement

The [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$ is [semiregular](../properties/semiregular.md) if and only if $X$ is.

## Proof

*If $X$ is semiregular.* Let $W$ be an open neighbourhood of $f\in S(X)$. By the theorem on [neighbourhood bases](dyadic-step-functions-neighbourhoods.md) there is $N(f,U,r)\subseteq W$ with $r<1$ and $x\in U_x$ for all $x$. For each $x$ choose a regular open set $V_x$ with $x\in V_x\subseteq U_x$. Let $q=(r+1)/2$ and let $O$ be the interior of the closure of $N(f,V,q)$. The set $O$ is regular open and contains $f$. We show that $O\subseteq N(f,U,r)$.

The closure of $N(f,V,q)$ is contained in $K=\{g:\lambda\{t:g(t)\in\overline{V_{f(t)}}\}\ge q\}$, because the complement of $K$ is the set of all $g$ with $\lambda\{t:g(t)\notin\overline{V_{f(t)}}\}>1-q$, which is open by the same theorem.

Let $g\in O$. There is $N(g,P,s)\subseteq O$ with $s<1$ and $y\in P_y$ for all $y$. For each $t$ choose a point $h(t)\in P_{g(t)}$ as follows. If $g(t)\in V_{f(t)}$, let $h(t)=g(t)$. Otherwise $g(t)$ is not in the interior of $\overline{V_{f(t)}}$, since $V_{f(t)}$ is regular open, and we choose $h(t)\in P_{g(t)}\setminus\overline{V_{f(t)}}$. Make the choice depend only on the pair $(f(t),g(t))$. Then $h$ is a dyadic step function and $h\in N(g,P,s)\subseteq O\subseteq K$. By the choice of $h$, the set of all $t$ with $h(t)\in\overline{V_{f(t)}}$ is the set of all $t$ with $g(t)\in V_{f(t)}$. So this set has measure at least $q>r$, and $g\in N(f,V,r)\subseteq N(f,U,r)$.

*If $S(X)$ is semiregular.* Let $U\subseteq X$ be open and $x\in U$. For a point $y$ let $c_y$ be the constant function with value $y$. The set $M([0,1),U,0)$ is an open neighbourhood of $c_x$, and it contains $c_y$ only if $y\in U$. Choose a regular open set $O$ with $c_x\in O\subseteq M([0,1),U,0)$. There is $N(c_x,V,r)\subseteq O$ with $r<1$ and $y\in V_y$ for all $y$. Let $G$ be the interior of the closure of $V_x$. It is regular open and contains $x$. We show that $G\subseteq U$.

Let $Q$ be the set of all $g\in S(X)$ with $\lambda(g^{-1}(\overline{V_x}))>r$. Then $Q\subseteq\overline{N(c_x,V,r)}$. Indeed, let $g\in Q$ and let $N(g,P,s)$ be a basic neighbourhood of $g$, with $s<1$ and $y\in P_y$ for all $y$. If a value $y$ of $g$ is in $\overline{V_x}$, replace it by a point of $V_x\cap P_y$. The resulting function belongs to $N(g,P,s)$ and to $N(c_x,V,r)$.

The set of all $g$ with $\lambda(g^{-1}(G))>r$ is open and contained in $Q$, hence in $\overline O$ and in the interior $O$ of $\overline O$. If $y\in G$, then $c_y$ belongs to this set, so $c_y\in O$ and $y\in U$. $\blacksquare$
