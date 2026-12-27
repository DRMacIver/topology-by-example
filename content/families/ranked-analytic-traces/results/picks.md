---
name: 'Choosing a point on each copy'
order: 44
status: lean
lean: TopologyByExample.RankedTrace.Trials.pick_exists
---
## Statement

Suppose $x\notin A\subseteq\mathbb R$, and $g_n$ are distinct analytic
diffeomorphisms with $x$ in the ordinary closure of $A\cap g_n[K]$.
Write $x=g_n(e(a_n))$ and $t_n=e(a_n)$. After passing to a subsequence
let $a_n\to a$ and $J_k(g_n,t_n,t_n)\to L_k$ in the extended reals
for each $k$. Put $t=e(a)$.

Choose $y_n=g_n(e(u_n))\in A$ with $|y_n-x|<1/(n+1)$, satisfying all
of the following. Write $j_n$ for the first differing indicator of
$u_n,a_n$ and $s_n=e(u_n)$.

* $j_n\ge n$ and the [index comparison](recognition.md) holds for
  $g_n,a_n,u_n$ with factor $n+1$.
* If $v,a$ have first differing indicator $j_n$, then $a_n=a$.
* For $k\le n$, let $D=J_k(g_n,t_n,s_n)$ and $d=J_k(g_n,t_n,t_n)$.
  Require $|D-d|<1/(n+1)$. If $L_k$ is finite and $d\ne L_k$, require
  also $(n+1)|s_n-t_n|<|D-L_k|$.
* If a motion $h$ has coefficients $L_k$ at $t$ and $h\ne g_n$,
  then $y_n\notin h[K]$.

## Proof

The centres exist since each copy is compact. The subsequence exists
by compactness and metrizability of the product of Cantor space with
a countable power of the extended line.

Fix $n$ and approach $x$ in $A\cap g_n[K]$. The inputs approach
$a_n$ by [embedding](code.md), so the first requirement holds
eventually. If $a_n\ne a$, choose one indicator distinguishing them.
The [earlier indicator test](centres.md) then enforces the second
requirement for all sufficiently late first disagreements.

The finitely many [divided difference](jets.md) tests hold by
continuity, since the right side of the strict lower bound tends
to a positive number whenever that bound is required. The last
requirement excludes at most one other motion by
[uniqueness](jets.md). Its intersection with $g_n[K]$ is
[finite](intersections.md), so we can avoid it as $x\notin A$. $\blacksquare$
