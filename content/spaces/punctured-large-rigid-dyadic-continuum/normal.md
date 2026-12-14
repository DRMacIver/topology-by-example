---
value: false
status: lean
lean: TopologyByExample.RigidCubeQuotient.Puncture.not_normalSpace
---
For $a \in A$ and $n \in \mathbb{N}$ let $e_{a,n}$ be the unit vector of the cube along the
coordinate $(a, n)$, and let $N_n$ be the set of images of the vectors $e_{a,n}$, $a \in A$.
Adding the zero vector to any set of these unit vectors gives a closed subset of the cube, so
every set of images of unit vectors is closed in the puncture.

*Claim: if $G_n \supseteq N_n$ are open for $n \in \mathbb{N}$, then the $G_n$ have a common
point.* The preimage of $G_n$ in the cube is open and contains every $e_{a,n}$, so there is a
finite set $F(a, n)$ of coordinates such that every point agreeing with $e_{a,n}$ on $F(a, n)$ maps
into $G_n$. Call $b \in A$ the *row* of the coordinates $(b, m)$ and of the coordinates in $B_b$,
and let $H(a)$ be the countable set of rows of the coordinates in the sets $F(a, n)$,
$n \in \mathbb{N}$. Since $|A| > 2^{\mathfrak c} \ge \aleph_2$, Hajnal's free set theorem gives
distinct rows $r_0, r_1, \ldots$ with $r_m \notin H(r_n)$ whenever $m \ne n$. Let $x$ be the point
of the cube with coordinate $1$ at each $(r_m, m)$ and $0$ elsewhere. For each $n$, $x$ agrees
with $e_{r_n, n}$ at $(r_n, n)$, and both vanish at the other coordinates of $F(r_n, n)$, whose rows
differ from every $r_m$ with $m \ne n$. So the image of $x$ lies in every $G_n$.

Now $N_0$ and $\bigcup_{n \ge 1} N_n$ are disjoint closed sets. If $U$ and $V$ were disjoint open
sets containing them, the claim applied to $G_0 = U$ and $G_n = V$ for $n \ge 1$ would give a point
of $U \cap V$. $\blacksquare$
