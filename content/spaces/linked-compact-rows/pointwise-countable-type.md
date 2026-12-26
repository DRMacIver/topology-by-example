---
value: false
status: lean
lean: TopologyByExample.LinkedCompactRows.not_pointwiseCountableType
---
Suppose $K$ were compact with a countable neighbourhood base and
$p_0\in K$. We show that whenever $p_n\in K$, also $p_{n+1}\in K$.

Take a countable base of open neighbourhoods of $K$. Each member omits
only countably many points of $D_{n+1}$. Any $d\in D_{n+1}\setminus K$
is omitted by some member, since the complement of $\{d\}$ is an
[open neighbourhood](t1.md) of $K$. Hence $K$ contains all but
countably many points of $D_{n+1}$.

Choose a countably infinite $C\subseteq K\cap D_{n+1}$. The set
$C\cup\{p_{n+1}\}$ is closed. Indeed, among the poles in its
complement only $p_n$ has a requirement on row $D_{n+1}$, where the
countable omission is allowed. If $p_{n+1}\notin K$, it follows
that $C$ is closed in $K$. This contradicts compactness, since $C$
is infinite discrete.

Thus $K$ contains every pole. But the
[open sets $V_n$](sigma-locally-compact.md) cover the space and each
contains just one pole. They cannot cover $K$ by finitely many members. $\blacksquare$
