---
name: 'Shrinking a neighbourhood in a space of finite lists'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.separate_of_compact_preimages
concerns:
  properties: [regular, t1, compact]
---
## Statement

Let $X$ be a [regular](../properties/regular.md) [T₁](../properties/t1.md) space and $a,b$ distinct points of $X$. In the [list space](bardyla-osipov-list-constant.md) $L(X,a,b)$ suppose $F\subseteq U$, where $U$ is open and $\phi_w^{-1}(F)$ is compact for every list $w$. Then there is an open $V$ with $F\subseteq V$ and $\overline V\subseteq U$.

## Proof

We construct an open $V$ and a closed $D$ with $F\subseteq V\subseteq D\subseteq U$. We decide membership in both sets in order of increasing list length. Put the empty list $\varepsilon$ in both sets if it belongs to $F$, and in neither otherwise.

*Choosing a neighbourhood on the copy indexed by $w$.* Suppose membership has been decided up to length $n$, respecting the inclusions, and $w$ has length $n$. Both $\phi_w(a)=w$ and $\phi_w(b)=\varepsilon$ have been decided. In $X$ put
$$
 \begin{aligned}
 K_w &= \phi_w^{-1}(F)\cup\{e\in\{a,b\}:\phi_w(e)\in V\},\\
 G_w &= \phi_w^{-1}(U)\setminus\{e\in\{a,b\}:\phi_w(e)\notin D\}.
 \end{aligned}
$$
The set $K_w$ is compact and $G_w$ is open, since finite sets are compact and closed in $X$. The inclusions already secured at $w$ and $\varepsilon$ give $K_w\subseteq G_w$. By regularity each point of $K_w$ has an open neighbourhood whose closure is in $G_w$. The union $O_w$ of finitely many of these covering $K_w$ satisfies
$$
 K_w\subseteq O_w\subseteq\overline{O_w}\subseteq G_w.
$$

*Deciding the next length.* For $x\ne a,b$ put $xw$ in $V$ exactly when $x\in O_w$, and in $D$ exactly when $x\in\overline{O_w}$. The inclusions hold at $xw$ by the choice of $O_w$. Every list of length $n+1$ has a unique such expression, so these choices determine $V$ and $D$ by induction.

*Openness and closedness.* At each $w$, the preimage $\phi_w^{-1}(V)$ is obtained from $O_w$ by deleting the endpoints whose images are outside $V$, since the endpoints with images in $V$ belong to $K_w$. It is open. The preimage $\phi_w^{-1}(D)$ is obtained from $\overline{O_w}$ by adjoining the endpoints with images in $D$, since the other endpoints lie outside $G_w$. It is closed. The final topology therefore makes $V$ open and $D$ closed, so $\overline V\subseteq D\subseteq U$. $\blacksquare$
