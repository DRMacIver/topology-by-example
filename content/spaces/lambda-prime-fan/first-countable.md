---
value: false
status: lean
lean: TopologyByExample.LambdaPrimeFan.not_first
---
For each neighbourhood $U$ of $v$, the balls $B(p)$ for $p\in U$ cover
all but finitely many points of Cantor space. Otherwise, by compactness
there are missed points $x_i$ tending to a point $b$ with $x_i\ne b$
for every $i$. Choose a radius $r_i$ of the form $1/(k+1)$ smaller than
both $1/(i+1)$ and half the distance from $x_i$ to $b$. By density we
can choose a centre $d_m$ within $r_i$ of $x_i$. The corresponding
point $p_i=(m,k)$ has $x_i\in B(p_i)$ and $b\notin B(p_i)$. The centres
tend to $b$ and the radii tend to zero, so every other point is also
eventually missed. Thus $(p_i)$ is admissible, contradicting $p_i\notin U$
for every $i$.

Given countably many neighbourhoods $U_n$ of $v$, choose $y\in H$
outside all their finite exceptional sets. This is possible since $H$
is uncountable. The set $\{p:y\notin B(p)\}$ is open by admissibility
and contains $v$, yet contains none of the $U_n$ as a subset.
$\blacksquare$
