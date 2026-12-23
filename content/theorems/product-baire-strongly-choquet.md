---
name: The product of a Baire space and a strongly Choquet space
kind: transfer
operator: product
clauses:
  - [~arg1.baire, ~arg2.strongly-choquet, result.baire]
  - [~arg1.strongly-choquet, ~arg2.baire, result.baire]
status: lean
lean: TopologyByExample.BaireChoquet.baireSpace_prod
lean_proof: >-
  ⟨fun h h' ↦ @TopologyByExample.BaireChoquet.baireSpace_prod X Y _ _ h h',
  fun h h' ↦ @Homeomorph.baireSpace _ _ _ _ (@TopologyByExample.BaireChoquet.baireSpace_prod Y X _ _ h' h) (Homeomorph.prodComm Y X)⟩
---
## Statement

If one of $X$ and $Y$ is a [Baire space](../properties/baire.md) and the other is
[strongly Choquet](../properties/strongly-choquet.md), then the [product](../operators/product.md) $X\times Y$ is a Baire
space.

## Proof

By symmetry let $X$ be a Baire space and $Y$ strongly Choquet. Fix a winning strategy for the second player on $Y$, dense open
sets $D_0,D_1,\dots$ in $X\times Y$ and a nonempty open rectangle $U\times V$ with a point $(a,b)$. We find a point of
$U\times V$ in every $D_n$.

For each $n$ we choose a family $\mathcal L_n$ of nonempty open subsets of $U$ with the following properties.

- The members of $\mathcal L_n$ are pairwise disjoint and their union is dense in $U$.
- Each $O\in\mathcal L_n$ carries the first $n+1$ moves of the first player in a play on $Y$ against the strategy. We write
  $(y_O,V_O)$ for the last of these moves.
- Each $O'\in\mathcal L_{n+1}$ is contained in some $O\in\mathcal L_n$. The moves carried by $O'$ prolong those carried by $O$, and
  $O'\times V_{O'}\subseteq D_n$.

Let $\mathcal L_0=\{U\}$, with the first move $(b,V)$. Given $\mathcal L_n$, let $O\in\mathcal L_n$, let $W$ be the strategy's reply
to the moves carried by $O$, and let $G$ be a nonempty open subset of $O$. As $D_n$ is dense and open, it contains a
rectangle $O'\times V'$ with $O'\subseteq G$ and $V'\subseteq W$ nonempty and open. Marking a point $y'\in V'$ in $V'$ is a legal
next move. So the sets $O'$ that carry a play as required are found below every nonempty open subset of a member of $\mathcal L_n$.
By Zorn's lemma there is a maximal disjoint family $\mathcal L_{n+1}$ of them, and its union is dense in $U$ by maximality.

The union of $\mathcal L_n$ is open and dense in $U$. The open subspace $U$ of $X$ is a Baire space, so there is a point $x$ that lies in a member
$O_n$ of $\mathcal L_n$ for every $n$. Since the members of $\mathcal L_n$ are disjoint, $O_{n+1}\subseteq O_n$ and the moves
carried by $O_{n+1}$ prolong those carried by $O_n$. Together they form an infinite play. The strategy wins it, so some $y$ lies in
$V_{O_n}$ for every $n$. Then $y\in V$, and $(x,y)\in O_{n+1}\times V_{O_{n+1}}\subseteq D_n$ for every $n$. $\blacksquare$
