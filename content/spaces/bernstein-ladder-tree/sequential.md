---
value: true
status: lean
lean: inferInstance
---
Let $A\subseteq X$ contain the limits of all convergent sequences of its points, and let $t\notin A$ be a node. We show
that the sets $\{\alpha:[t\alpha]\cap A\ne\varnothing\}$ and $\{\alpha:e_\alpha\in A\}$ are small for $t$. This means that
$A$ is closed.

If one of them is not small for $t$, it contains ordinals $\alpha_n$ such that $r(\alpha_n)$ converges to a point
$y\in P_t$. Choose $x_n\in[t\alpha_n]\cap A$, or let $x_n=e_{\alpha_n}\in A$. Let $U$ be an open set with $t\in U$. The
set of all $\alpha$ with $[t\alpha]\not\subseteq U$ or $e_\alpha\notin U$ is small for $t$, so $y$ does not belong to the
closure of its image under $r$. Hence $x_n\in U$ for all large $n$. So $x_n\to t$ and $t\in A$, a contradiction.
$\blacksquare$
