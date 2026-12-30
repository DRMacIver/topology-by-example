---
name: '$G_\delta$ subspaces of strongly Choquet spaces'
kind: general
concerns:
  properties: [strongly-choquet]
status: lean
lean: TopologyByExample.LuzinResolution.Choquet.subspace
references:
  - {source: kaplan-miller-simon-2013, locator: "Proposition 1.36", note: 'nonempty $G_\delta$ subspaces'}
---
## Statement

Every $G_\delta$ subspace of a
[strongly Choquet](../properties/strongly-choquet.md)
space is strongly Choquet. No separation axiom is needed.

## Proof

Write $S=\bigcap_{n\ge0}O_n$ with each $O_n$ open in $X$.
Use the neighbourhood version of the game and simulate a winning
strategy on $X$. Let $V_{-1}=X$.

When the first player marks $x_n$ in a relative neighbourhood
$U_n\subseteq S$, feed the ambient strategy the point $x_n$ and
the neighbourhood
$$
\bigl(U_n\cup(X\setminus S)\bigr)\cap O_n\cap V_{n-1}.
$$
Here $V_{n-1}$ is the interior in $X$ of the preceding ambient
reply. Legality of the relative play puts $x_n$ in this open set.
The first factor is a neighbourhood in $X$ because its intersection
with $S$ contains a relative neighbourhood of $x_n$ and it contains
every point outside $S$. Take the interior $V_n$ of the ambient
reply and return $V_n\cap S$.

The ambient play is legal, so its marked neighbourhoods have
a common point. That point lies in every $O_n$, hence in $S$.
The first factors now put it in every $U_n$. $\blacksquare$
