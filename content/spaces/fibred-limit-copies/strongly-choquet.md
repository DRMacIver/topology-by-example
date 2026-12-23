---
value: true
status: lean
lean: inferInstance
---
Apply the [theorem on strategies up to countable sets](../../theorems/countable-errors-strongly-choquet.md) to the
complete metric space $K=[0,1]\times\mathbb N$, where $[0,1]$ has the Euclidean metric and $\mathbb N$ is discrete, and to
the map $s\colon K\to X$ with $s(y,n)=(y,n)$.

*Condition 1.* A neighbourhood of $(y,n)$ in $X$ contains $(V\setminus C)\times\{n\}$ for a Euclidean neighbourhood $V$ of
$y$ and a countable $C$.

*Condition 2.* If $V$ is Euclidean open, then $\bigcup_{z\in V}F_z\times\{n\}$ is open in $X$.

*Condition 3.* Let $\rho(p)=4$ and $T(p)=X$. For $n\in\mathbb N$, $y\in J$ and $a\in\mathbb R$ let
$$ \rho(\infty,n)=3,\quad\rho(y,n)=2,\quad\rho(t_y,n)=1,\quad\rho(\ell_{y,a},n)=0 $$
and
$$ T(\infty,n)=S\times\{n\},\quad T(y,n)=(S\setminus\{\infty\})\times\{n\},\quad
T(t_y,n)=(\{t_y\}\cup L_y)\times\{n\},\quad T(\ell_{y,a},n)=\{(\ell_{y,a},n)\}. $$
These sets are open. In $T(y,n)$ the points with $\rho\ge2$ belong to $J\times\{n\}\subseteq s(K)$. In the other sets
$T(x)$ all points except $x$ have a smaller value of $\rho$ than $x$. $\blacksquare$
