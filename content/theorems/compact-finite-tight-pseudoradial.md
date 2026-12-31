---
name: 'Local finiteness of compact-finite sets in countably tight pseudoradial spaces'
kind: general
concerns:
  properties: [countable-tightness, pseudoradial]
status: lean
lean: TopologyByExample.CoverGames.compactFinite.of_tight_pseudoradial
---
## Statement

Let $X$ be a [pseudoradial](../properties/pseudoradial.md) space of
[countable tightness](../properties/countable-tightness.md).
If $D\subseteq X$ meets each compact set in a finite set, then
each point of $X$ has a neighbourhood meeting $D$ in a finite set.

## Proof

Write $\uparrow K$ for the intersection of all open supersets of $K$.
If $K$ is compact then so is $\uparrow K$, since any finite union
of open sets covering $K$ covers $\uparrow K$. Thus only finitely
many $d\in D$ have $\overline{\{d\}}$ meeting $K$, as each such $d$
belongs to $\uparrow K$.

For any countable $A\subseteq D$, put
$$
F_A=\bigcup_{a\in A}\overline{\{a\}}.
$$
An ordinary convergent sequence in $F_A$ together with its limit is
compact. Only finitely many of these singleton closures meet that
compact set, and their union contains the sequence and hence its
limit. Therefore $F_A$ is sequentially closed.

In a pseudoradial space a sequentially closed countable union of
closed sets is closed. Indeed, a transfinite sequence in the union
converging to a point outside it would eventually avoid each finite
initial union. Choose successively later terms beyond the corresponding
escape stages. Their indices are cofinal, since an upper bound would
give a term outside the entire union. So these terms form an ordinary
sequence converging to the same external point, a contradiction.

Now fix $x\in X$. If $x$ belonged to the closure of
$D\setminus{\uparrow\{x\}}$, countable tightness would put it in the
closure of a countable subset $A$ of this difference, hence in $F_A$.
Then some $a\in A$ belongs to $\uparrow\{x\}$, a contradiction.
Thus $x$ has a neighbourhood meeting $D$ only in the compact set
$\uparrow\{x\}$, as required. $\blacksquare$
