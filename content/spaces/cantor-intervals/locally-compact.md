---
value: true
status: lean
lean: instance
---
Given $B(x,r,t,U)$ at $(x,r,s)$, choose a clopen cylinder
$x\in L\subseteq U$ and rationals $s<v<w<t$. On $L$ take the
[continuous section](contains-cantor-set.md) with right endpoint
$w$ and left endpoint $r$ at $x$ and $v$ everywhere else.
Its image is compact.

In each fibre over $L$ include all intervals whose two endpoints
are at most the corresponding endpoints of the chosen interval.
This enlarged set is compact. Every open set containing a chosen
interval contains its entire enlargement in that fibre, so a finite
subcover of the section covers the enlarged set as well.
The enlarged set contains $B(x,r,v,L)$ and is contained in
$B(x,r,t,U)$. $\blacksquare$
