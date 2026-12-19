---
name: "Lower bound for detecting an unmarked root from leaf tests"
kind: general
concerns:
  properties: [baire, second-countable]
status: lean
lean: TopologyByExample.Miller.obstruction
---
## Statement

Use the [tree tests on $T=\{0,1\}\times P$](miller-tree-upper.md),
where $P=\omega^\omega$, $M$ and $U$ are the marked and unmarked
root sets and $\equiv$ means equality modulo a meagre set.
For $h\ge1$ no member of the [additive level](alternating-additive-levels.md)
$L_h(R_h)$ is equivalent to $U$.

## Proof

*Sections through one child.* A set is comeagre if its complement
is meagre. Call a condition generic if it holds on a comeagre set.
In $T$ and countable products of $P$ every comeagre set meets each
nonempty open set. Indeed, starting with a nonempty basic cylinder
inside the open set, successively refine it inside each of countably
many dense open sets whose intersection lies in the comeagre set.
The consistent finite assignments have a common extension.

Put $Z_k=P^{\omega\setminus\{k\}}$. Given $x=(b,u)\in T$ and
$z\in Z_k$, let $v$ have entry $u$ at $k$ and entries $z_i$ elsewhere.
Set
$$p_k(x,z)=
\begin{cases}
(0,s^{-1}(v))&b=1,\\
(1,k^\frown s^{-1}(v))&b=0.
\end{cases}$$
This inserts $x$ as child $k$, with every other child $(1,z_i)$.
The parent is unmarked exactly when $x$ is marked.
Coordinate rearrangement and prefixing fixed discrete entries
are continuous and open, so $p_k:T\times Z_k\to T$ is continuous
and open on the two clopen pieces and hence on the whole domain.
It pulls dense open sets back to dense open sets and therefore
preserves comeagreness under inverse image.

Write $E[k,z]=\{x:p_k(x,z)\in E\}$. For comeagre $Q\subseteq T$,
$Q[k,z]$ is comeagre for generic $z$ by
[comeagre sections](comeagre-sections.md), since $T$ has a
countable base. For $F\in C_h$ the section belongs to $C_{h-1}$,
since tests on children other than $k$ become constants. For every sufficiently large $k$ and every $z$, the
section $F[k,z]$ is constant as a function of $x$. Thus if $E\in R_h$, generic sections lie in $R_{h-1}$ by
taking a representative $F$ and applying the comeagre assertion
to the set of agreement. Induction gives
$$E\in L_r(R_h)\ \Longrightarrow\
E[k,z]\in L_r(R_{h-1})\text{ for generic }z.$$
At each step impose the countably many conditions simultaneously
and take the section of the union of complements.

*Induction on depth.* Suppose $U\equiv\bigcup_i E_i^c$ with
$E_i\in L_{h-1}(R_h)$. Choose open sets $G_i\equiv E_i^c$ using
the Baire property. For $h=1$ choose $G_i=F_i^c$ with $F_i\in C_1$
and $F_i\equiv E_i$. Let $Q$ be the comeagre set on which the
union and all the individual agreements hold pointwise.
A point of $Q\cap U$ belongs to some $G_i$. On $U$, a basic open
box in the children's $P$-coordinates around this point inside
$G_i$ restricts only finitely many coordinates. Choose $k$ outside
them and at depth one large enough that $F_i[k,z]$ is constant.
There is a nonempty open $V\subseteq Z_k$ such that
$p_k(x,z)\in G_i$ for all $x\in M$ and $z\in V$.

Choose $z\in V$ with $Q[k,z]$ comeagre and
$E_i[k,z]\in L_{h-1}(R_{h-1})$. For $x\in Q[k,z]\cap M$, the parent
belongs to $G_i$, so $x\notin E_i[k,z]$. For $x\in Q[k,z]\cap U$
the parent is marked and lies outside the whole union, so
$x\in E_i[k,z]$. Thus $E_i[k,z]\equiv U$. At depth one it also
agrees generically with the constant $F_i[k,z]$, impossible since
a comeagre set meets both root sets. At greater depth it contradicts
the induction hypothesis. $\blacksquare$
