---
name: Specialisation is reverse inclusion of supports
status: lean
lean: TopologyByExample.SupportScott.spec_iff
order: 3
---
## Statement

In the [specialisation preorder](../../../glossary/specialisation-preorder.md),
$x\le y$ holds exactly when $y\in S(x)$.

## Proof

The support formula gives $S(y)\subseteq S(x)$ whenever $y\in S(x)$,
by induction on $x$ and the nesting of each chain of supports.
Thus $y$ belongs to every $B_m(x)$. Conversely, if $y$ belongs to
every $B_m(x)$, then $c_m(y)\in A_m(x)$ for every $m$. Apply the
[support limit property](support-limits.md) to the principal ultrafilter
at $y$. Some $r\in S(x)$ agrees with $y$ at every depth, so $r=y$.
$\blacksquare$
