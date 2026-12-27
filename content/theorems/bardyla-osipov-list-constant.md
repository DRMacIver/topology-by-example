---
name: 'From agreement at two points to constancy on a space of finite lists'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.apply_eq_apply_nil
references:
  - {source: bardyla-osipov-2020, locator: "Section 2", note: 'The construction of $H_{a,b}(X)$ there uses successive adjunctions of copies of $X$.'}
---
## Statement

Let $a,b$ be distinct points of a space $X$. Write $L(X,a,b)$ for the set of finite lists of elements of $X\setminus\{a,b\}$, including the empty list $\varepsilon$. Write $xw$ for the list formed by prefixing $x$ to $w$. For each list $w$ define
$$
 \phi_w:X\longrightarrow L(X,a,b),\qquad
 \phi_w(a)=w,\quad \phi_w(b)=\varepsilon,\quad
 \phi_w(x)=xw\quad(x\ne a,b).
$$
Give the list space the [final topology](../glossary/initial-and-final-topologies.md) for these maps, so a set is open if and only if every $\phi_w$ has open inverse image of it.

Let $R$ be a space such that every continuous $g:X\to R$ satisfies $g(a)=g(b)$. Then every continuous $f:L(X,a,b)\to R$ satisfies $f(w)=f(\varepsilon)$ for every list $w$.

## Proof

For each $w$ the map $f\circ\phi_w$ is continuous. It takes the same value at $a$ and $b$, so $f(w)=f(\phi_w(a))=f(\phi_w(b))=f(\varepsilon)$. $\blacksquare$
