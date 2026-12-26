---
name: Half-cylinder remainders are F-spaces
kind: general
concerns: {properties: [compact, t2, f-space]}
status: lean
lean: TopologyByExample.HalfCylinder.fSpace
---
## Statement

For [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
$K$, the Stone–Čech remainder $R(K)$ of $H(K)=[0,\infty)\times K$
is an [F-space](../properties/f-space.md).

## Proof

Let $f,g$ be continuous real functions on $R(K)$ with disjoint
cozero sets $U,V$. The remainder is
[closed in the compactification](half-cylinder-compact.md), so by
Tietze extension there is a continuous $h:\beta H(K)\to\mathbb R$
restricting to $|f|-|g|$. The two sets
$$
A=\{(t,x):t\,h(t,x)\ge 1\},\qquad
B=\{(t,x):t\,h(t,x)\le -1\}
$$
are closed and disjoint in $H(K)$. This product is normal, being
regular and a countable union of compact strips. Hence $A$ and $B$
have [disjoint closures in the compactification](disjoint-stone-cech-hulls.md).

For $p\in U$, take $0<\delta<h(p)$. Any neighbourhood of $p$ can
be restricted to the open set where $h>\delta$. It still meets the
tail starting at $1/\delta$, by the
[description of the remainder](half-cylinder-compact.md), so meets
$A$. This puts $U$ in the closure of $A$. Applying the same argument
to $-h$ puts $V$ in the closure of $B$. Thus $U$ and $V$ have
disjoint closures. $\blacksquare$
