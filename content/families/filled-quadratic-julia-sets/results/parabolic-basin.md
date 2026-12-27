---
name: 'A neighbourhood of the critical point in a parabolic basin'
status: lean
lean: TopologyByExample.zero_mem_interior_filledJuliaSet_of_parabolic
order: 20
---
## Statement

If $f_c$ has a periodic point whose multiplier is a root of unity,
then $0\in\operatorname{int}K_c$.

## Proof

Choose a positive return time $m$ for which $g=f_c^m$ has derivative
one at this point. The polynomial $g$ has degree greater than one,
so it is tangent to the identity there with finite order of contact.
The Leau–Fatou flower theorem and Fatou's critical point theorem
give an open attracting basin for $g$ containing a point $w$ with
$g'(w)=0$. Convergence of the $g$-orbit gives boundedness of the full
$f_c$-orbit, since the intermediate iterates are continuous. So
$w\in\operatorname{int}K_c$.

The derivative product contains a zero factor, hence $f_c^j(w)=0$
for some $0\le j<m$. As $f_c$ is open and maps $K_c$ into itself,
it maps the interior into itself. This gives the assertion. $\blacksquare$
