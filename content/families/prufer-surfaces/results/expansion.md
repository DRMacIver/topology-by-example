---
name: 'Expanding a closed set in the upper half-plane'
order: 14
status: lean
lean: TopologyByExample.Pruefer.edge_mem_of_mem_closure_expansion
---
## Statement

For a closed set $F\subseteq P_A$ let $B(F)$ consist of the points
$(x,y)\in H$ for which there is $(u,v)\in F\cap H$ satisfying
$$
\left|\frac uv-\frac xy\right|<y,\qquad
\left|\frac1v-\frac1y\right|<y.
$$
If $[a,s]\in\overline{B(F)}$, then $[a,s]\in F$.

## Proof

By [first countability](../values/first-countable.md) choose a sequence
$(x_n,y_n)$ in $B(F)$ converging to $[a,s]$, with corresponding
$(u_n,v_n)\in F\cap H$. In the chart at $a$ we have
$y_n\to0$ and $(x_n-a)/y_n\to s$. Put
$$
d_n=u_n/v_n-x_n/y_n,\qquad e_n=1/v_n-1/y_n.
$$
These errors tend to zero because their absolute values are less than
$y_n$. Hence
$$
v_n=\frac{y_n}{1+e_ny_n}\longrightarrow0,\qquad
\frac{u_n-a}{v_n}=\frac{x_n-a}{y_n}+d_n-ae_n\longrightarrow s.
$$
So $(u_n,v_n)$ also converges to $[a,s]$. Closedness of $F$ gives
the result. $\blacksquare$
