---
value: true
status: lean
lean: TopologyByExample.DispersionTail.subparacompact
lean_proof: >-
  by have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ));
  exact TopologyByExample.DispersionTail.subparacompact
---
The apex $p$ and the row limits are closed points. The closure of
$\{(r,k)\}$ consists of $(r,k)$ and $p$, since the complement of that
pair is open and every neighbourhood of $p$ contains $(r,k)$.

Fix an open cover and enumerate the space as $(x_n)_{n\in\mathbb N}$.
For each $n$ choose a cover member containing the whole closure of
$\{x_n\}$. For a tail point take a member through $p$. At stage $n$ keep
the chosen member and subtract the closed set $\overline{\{x_n\}}$ from
all other members. This open refinement still covers, and exactly one
member contains $x_n$. $\blacksquare$
