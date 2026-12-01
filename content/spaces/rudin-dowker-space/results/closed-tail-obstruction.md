---
name: The decreasing closed-tail obstruction
status: lean
lean: TopologyByExample.RudinDowker.closed_tail_obstruction
references:
- source: rudin-1971-dowker
  locator: §II, Lemmas 1–3, pp. 179–181
---
## Statement

For each positive integer $n$, let
$$
D_n=\{x:\text{some }k\geq n\text{ satisfies }x(k)=\omega_k\}.
$$
These sets are closed, decrease with $n$, and have empty intersection. If $U_n$ is open and $D_n\subseteq U_n$ for every $n$, then $\bigcap_n U_n\ne\varnothing$.

## Proof

A point outside $D_n$ has no top coordinate in the indicated tail. Its self-bounded box $(0,x]$ still has none, proving closedness. Decrease is immediate. If $x$ belonged to every $D_n$, it would have arbitrarily late top coordinates, whose cofinalities are arbitrarily large finite alephs. This contradicts the finite uniform bound in the definition of $X$.

For $m\geq1$, let $C_m$ consist of points with $x(k)=\omega_k$ for $k\leq m$ and $x(k)<\omega_k$ for $k>m$. A *strict tail cone* above $g\in C_m$ consists of the $x\in C_m$ satisfying $g(k)<x(k)$ for every $k>m$.

The key fact is that an open set containing a closed tail contains a strict tail cone in $C_1$. Here is the ordinal-chain argument. A subset of $C_m$ meeting every strict tail cone contains a chain, strictly increasing in every tail coordinate, of length $\omega_{m+1}$. At each stage fewer than $\aleph_{m+1}$ earlier bounds need to be exceeded. Regularity of the coordinate bounds supplies a new point, with all tail cofinalities $\aleph_1$ if needed. The coordinatewise supremum of the chain belongs to $C_{m+1}$: coordinate $m+1$ reaches its top, while later coordinates stay below their larger regular bounds. Its tail cofinalities equal $\aleph_{m+1}$, so it still belongs to $X$. Every neighbourhood of this supremum meets the chain, because countably many coordinate requirements can be bounded below one stage.

Consequently an open set containing $C_{m+1}$ contains a cone in $C_m$; otherwise its closed complement would contain such a chain and its supremum. The same argument below a prescribed upper cone lets this conclusion descend one level at a time. Since a sufficiently late $C_m$ lies in any prescribed $D_n$, a cone in $C_1$ follows.

Apply this fact to every $U_n$, obtaining lower points $g_n\in C_1$. Coordinatewise regularity gives one point of $C_1$ strictly above all the countably many $g_n$ in every tail coordinate. That point belongs to every $U_n$. $\blacksquare$
