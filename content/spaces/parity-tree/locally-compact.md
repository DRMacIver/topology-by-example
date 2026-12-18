---
value: true
status: lean
lean: instance
---
Write $Y_w$ for the cone at $w$ with $q_w$ removed. For $w=v[j]$
write $I_w=\{e_{v,j}\}$ and for $w=v[j+1]$ write
$J_w=\{e_{v,j}\}$, taking each set to be empty when the address has
no such form. Put
$$Z_w=Y_w\cup I_w\cup J_w.$$
The link in $I_w$ is forced by $p_w$ and the link in $J_w$ by
$q_{w[0]}$. These are the only links outside the cone forced by
points in $Y_w$, so $Z_w$ is open.

The least open neighbourhood $Q_w$ of $q_w$ is $Z_w\cup\{q_w\}$
together with $J_v$ if $w=v[0]$. It is compact, since any open set
containing $q_w$ contains all of $Q_w$. For $N\in\mathbb N$ put
$$
P_w(N)=\{p_w\}\cup I_w\cup\bigcup_{j\ge N}Z_{w[j]},
\qquad
S_w^b(N)=\{r_w^b\}\cup
\bigcup_{\substack{j\ge N\\ \epsilon(j)=b}} Q_{w[j]}.
$$
The rules for open sets give neighbourhood bases of open sets $P_w(N)$ at
$p_w$ and $P_w(N)\cup S_w^b(N)$ at $r_w^b$. Indeed, each includes
the required child tails and links. Conversely, in any open
neighbourhood the required tails occur beyond some common cutoff,
and all the links they force are present.

Each $S_w^b(N)$ is compact. In an open cover a member containing
$r_w^b$ covers every sufficiently late $Q_{w[j]}$ of the indicated
parity. Only finitely many compact sets remain. Now
$$
Z_w=\{p_w\}\cup I_w\cup J_w\cup S_w^0(0)\cup S_w^1(0).
$$
Indeed the child neighbourhoods include all child cones and their
links, including every $e_{w,j}$. Thus $Z_w$ is compact. In turn
$P_w(N)$ is compact since a cover member containing $p_w$ contains
all sufficiently late $Z_{w[j]}$. The basis sets at $r_w^b$ are
finite unions of compact sets, and links have compact open singletons.
$\blacksquare$
