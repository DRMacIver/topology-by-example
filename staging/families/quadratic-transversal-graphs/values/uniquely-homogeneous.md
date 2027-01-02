---
property: uniquely-homogeneous
value: true
status: lean
lean: instance
---
We apply the theorem on [homeomorphisms of transversal graphs](../../../theorems/transversal-graph-homeomorphisms.md) with $R=J$, and check
its hypotheses. Since $*\notin J$, nothing is required of $Q$ and $\beta$ on account of $R$. Let $M'$ be the space in the [construction](../results/construction.md).

- The space $W$ is complete, as shown in the proof of that theorem. So spaces of families in $W$ with the supremum norm are complete, and $M'$ is a countable product of complete metric
  spaces. Addition, negation and multiplication by scalars are continuous in $M'$ and $U$.
- For a family $f$ in $W$ let $\chi_tf$ be the family of the products with $\chi_t$. Since $\|\chi_tw-\chi_sw\|\le|t-s|$ for every $w$, the map
  $t\mapsto\chi_tf$ is continuous for the supremum norm. It leads from $0$ to $f$, and the support does not grow. So $M$ and $U$ are path connected.
- We have $Q(tc)=t^2Q(c)$ for $t\in F$, and $Q(c+c')=Q(c)+Q(c')+\beta(c,c')$. Let $c=(a,f,g)$ be fixed. Since $f$ and $g$ have finite support, $\beta(c,c')$ has its support in a fixed finite
  set of indices $p$, and there its entry $f_pg'_p+f'_pg_p$ depends continuously on $c'$.
- Each $k\in J$ belongs to $R$. For $k=*$ choose $l\in L$ and let $c_n=(0,e_p\chi_{1/2},e_p\chi_{1/2})$ with $p=(n,l)$. Then $c_n\to0$ in $M$,
  because each row of $c_n$ vanishes for large $n$. Also $(0,c_n)\in B_*$ and $\lambda(0,c_n)=-Q(c_n)$ by the choice of $\lambda$. For
  $t\ne0$ we have $\|tQ(c_n)\|=\|\chi_{1/2}\|=\frac12$, so $tQ(c_n)$ does not tend to $0$.

So the homeomorphisms of $X$ are exactly the maps $T_x$ for $x\in X$ with
$$
\pi_k(T_x(y))=\varepsilon_k(x)\,\pi_k(y)+\pi_k(x),\qquad \upsilon(T_x(y))=\upsilon(y)+\beta(m(x),m(y))+\upsilon(x),
$$
where $\varepsilon_k(x)=1$ if $\pi_k(x)\in B_k$ and $\varepsilon_k(x)=-1$ otherwise. In particular $\varepsilon_*(x)=1$. Moreover $T_x(0)=x$.

Let $x,y\in X$. Then $T_yT_x^{-1}$ maps $x$ to $y$. If a homeomorphism $h$ maps $x$ to $y$, then $hT_x$ is the homeomorphism that maps $0$ to
$y$, so $hT_x=T_y$ and $h=T_yT_x^{-1}$. $\blacksquare$
