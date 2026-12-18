---
property: paracompact
value: true
status: lean
lean: instance
---
Fix an open cover $\mathcal U$. Each point has an open neighbourhood
whose closure is covered by finitely many members of $\mathcal U$.
At the tip, choose $T_N$ inside a cover member. Then
$\overline{T_{N+2}}\subseteq T_N$, as the open set of points $(s,n)$
with $n\ge c_{N+2}(s)+2$ misses $T_{N+2}$ and contains the complement
of $T_N$ by the cutoff recursion.

Call the three points $(t,k-1),(t,k),(t,k+1)$ the *band* of $(t,k)$.
At a point $(s,n)$ choose one cover member for each point of its
band and let $O$ be their union. Start $W$ with $(s,n)$. Recursively
consider the children of each point already included, adjoining a child
whenever its band lies in $O$. Thus every point of $W$ has its band in $O$.
For $(t,k)\in W$, openness of $O$ at the three points of its band
ensures that, for a set of labels $i$ in $\mathcal F$, the children
of all three points belong to $O$. These children include the bands
of the three children of $(t,k)$ on the line $i::t$. Hence $W$ is open.

The tip and all points whose bands miss $W$ form an open set $E$.
Indeed, choose $N$ with $n\ge c_N(s)+2$. Each $(t,k)\in W$ satisfies
$k\ge c_N(t)+2$ by induction, so $T_N\subseteq E$. At a point whose
band misses $W$, omit the finitely many labels occurring in $s$.
No child line for a remaining label can be the initial line.
If the band of a child met $W$, the point of $W$ in that band would
have a parent in $W$ at distance at most one from the original point on its line,
since doubling the parent coordinates multiplies their distance by two
and each child differs from its doubled parent coordinate by at most one.
This is impossible, proving openness of $E$. Since $E$ misses $W$,
every point of $\overline W$ belongs to the band of a point of $W$,
and hence to $O$.

By countability, enumerate such neighbourhoods covering the space as
$W_0,W_1,\ldots$, and choose finite $\mathcal U_j\subseteq\mathcal U$
covering $\overline{W_j}$. Use the open refinement consisting of
$$
U\setminus\bigcup_{i<j}\overline{W_i}\qquad (U\in\mathcal U_j).
$$
Each point is covered at the first stage $j$ with the point in
$\overline{W_j}$. Choose $k$ with the point in $W_k$. This neighbourhood meets no sets from later
stages, so the refinement is locally finite. $\blacksquare$
