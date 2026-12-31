# Čech completeness, the countable chain condition and the square

[Longer arguments](README.md) · [Mathematical notes](../README.md)

**Proposed obstruction.** This is an informal note.

**Required**  [Čech complete](../../../content/properties/cech-complete.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md)

**Excluded**  [Lindelöf square](../../../content/properties/lindelof-square.md)

## Review of the argument

Here ordinary paracompactness suffices. After empty members are discarded, the countable chain condition makes a locally finite refinement countable. In the compact approximation one can make choices for finite initial segments. Although the branch depends on the point, compactness guarantees that some finite initial segment already works.

## Working argument

**No such space exists.** In fact, paracompactness of the space itself suffices in place of hereditary paracompactness.

Suppose $X$ satisfies the first three conditions. The empty space has a Lindelöf square, so take $X$ nonempty. First, $X$ is Lindelöf. Given an open cover, paracompactness supplies a locally finite open refinement $\mathcal V$ covering $X$. By Zorn's lemma take a maximal pairwise disjoint family $\mathcal D$ of nonempty open sets each meeting only finitely many members of $\mathcal V$. Its union is dense, since any nonempty open set disjoint from the union could be shrunk, by local finiteness, to a nonempty open set eligible to be added. The countable chain condition makes $\mathcal D$ countable. Every nonempty member of $\mathcal V$ meets some member of $\mathcal D$, so there are only countably many nonempty members of $\mathcal V$. Choosing an original cover element containing each of them gives a countable subcover.

By Čech completeness, write $X=\bigcap_{n\ge 1}G_n$ in a compact Hausdorff space $K$, with each $G_n$ open in $K$. For each $n$, regularity of $K$ gives a cover of $X$ by open sets in $K$ whose closures lie in $G_n$. By Lindelöfness of $X$ we can take this cover to be countable, say $(U_{n,j})_{j\ge 1}$, allowing repetitions.

Let $\mathcal A$ be any open cover of $X^2$. For each $A\in\mathcal A$ choose an open $W_A\subseteq K^2$ with $W_A\cap X^2=A$. Consider all the compact sets
$$
B=\bigcap_{n=1}^{m}\left(\overline{U_{n,i_n}}\times\overline{U_{n,j_n}}\right),
$$
where $m\ge 1$ and all indices range over the positive integers. There are only countably many such sets. For each $B$ that can be covered by finitely many $W_A$, choose one such finite cover and retain the corresponding members of $\mathcal A$.

To see that the countably many retained members cover $X^2$, fix $(x,y)\in X^2$ and choose $i_n,j_n$ with $x\in U_{n,i_n}$ and $y\in U_{n,j_n}$ for every $n$. The resulting sets $B_m$ decrease, all contain $(x,y)$, and have compact intersection contained in $\bigcap_n G_n^2=X^2$. Finitely many $W_A$ cover this intersection. Their union $W$ contains some $B_m$, since otherwise the decreasing nonempty compact sets $B_m\setminus W$ would have nonempty intersection. Thus a finite cover was chosen for that $B_m$, and one of its retained members covers $(x,y)$. This proves that $X^2$ is Lindelöf, contradicting the last condition.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
