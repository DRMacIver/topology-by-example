---
name: 'A family of grid tests controlling heights and probabilities simultaneously'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.Readings.schedule
---
## Statement

Let $\mu$ be fair coin probability on $2^{\mathbb N}$.
Call an array $(E_{n,m})$ of events *small in probability* if
for each $k\in\mathbb N$,
$$
 \text{for all sufficiently large } n,\quad
 \text{for all sufficiently large } m,\quad
 \mu(E_{n,m})\le 2^{-k}.
$$
The threshold for $m$ may depend on $n$ as well as $k$.

Let $D\subseteq\mathcal P(\mathbb N)$. Use the
[bounding number](bounding-dominating-splitting-numbers.md)
$\mathfrak b$ as an initial ordinal. Consider the following
three properties of a family $(t_\xi)_{\xi<\mathfrak b}$ of
[tests on the grid](transversal-reading-avoid.md) for $D$.
Write $t_\xi(i)=(n_{\xi,i},m_{\xi,i})$.

1. For every [coded family of clopen events](transversal-reading-levels.md)
   $(U_{r,d})$ in $D$, indexed by $r\in\mathbb N$ and
   $d\in\mathbb N^2$, some $t_\xi$
   [monitors $U$](transversal-reading-monitor.md).
2. For every $v:\mathbb N\to\mathbb N$ some $\xi$ satisfies
   $v(n_{\xi,i})\le m_{\xi,i}$ for every $i$.
3. For every array $(E_d)_{d\in\mathbb N^2}$ of clopen events
   coded in $D$ and small in probability, there is an
   $\eta<\mathfrak b$ such that for each $\xi>\eta$,
   $$
    \mu(E_{t_\xi(i)})\le 2^{-i}
    \qquad\text{for all sufficiently large }i.
   $$

If $D$ satisfies
[arithmetic closure and domination](transversal-directed-events.md)
and $\mathfrak b=\mathfrak c$, then a family of tests satisfying
all three properties exists.

## Proof

*Listing the requirements.* By the
[enumeration of coded families](transversal-reading-list.md)
list all the families in condition 1 as $U^\xi$ and all the
arrays in condition 3 as $E^\xi$. Both lists can use the same
index ordinal $\mathfrak b$ since the empty events are small in
probability. List all functions in condition 2 as $v_\xi$,
using $|\mathbb N^{\mathbb N}|=\mathfrak c$.

For each $\eta$ choose functions $f_\eta,g_\eta$ on $\mathbb N$
such that
$$
 n\ge f_\eta(i),\quad m\ge g_\eta(\langle i,n\rangle)
 \quad\Longrightarrow\quad
 \mu(E^\eta_{n,m})\le 2^{-i}.
$$
This is exactly smallness, with arbitrary values of $g_\eta$
where $n<f_\eta(i)$.

*Obtaining bounds coded in $D$.* Every function on $\mathbb N$
has a pointwise upper bound coded in $D$. Take an eventual upper
bound by domination, then add a constant large enough for the
finitely many exceptions. Arithmetic closure preserves the code.

Fix $\xi<\mathfrak b$. Take an eventual upper bound for all
$f_\eta$ with $\eta<\xi$, and another for all $g_\eta$ with
$\eta<\xi$. They exist by the definition of $\mathfrak b$.
Increase the second bound at $\langle i,n\rangle$ to at least
$v_\xi(n)$. Now take pointwise upper bounds $f,g$ coded in $D$
for these two functions.

*Choosing the graph.* Use the
[monitoring theorem](transversal-reading-monitor.md) for $U^\xi$
with these bounds. Its test $t_\xi$ satisfies
$$
 n_{\xi,i}\ge f(i),\qquad
 m_{\xi,i}\ge g(\langle i,n_{\xi,i}\rangle)\ge v_\xi(n_{\xi,i}).
$$
For each fixed $\eta<\xi$, the first bound eventually dominates
$f_\eta(i)$, and the second eventually dominates
$g_\eta(\langle i,n_{\xi,i}\rangle)$. Indeed, these paired
arguments are distinct as $i$ varies. The probability estimate
for $E^\eta$ follows. Taking one such test at each $\xi$ gives
all three properties. $\blacksquare$
