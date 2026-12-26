---
name: 'Compact sets in the Wallman extension determined by small subsets'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.Wallman.isCompact_setOf_closure_mem
concerns:
  properties: [compact]
references:
  - {source: bardyla-osipov-2020, locator: "Section 1, Lemma 1 and Proposition 1", note: 'The construction for infinite $\kappa$ and spaces with closed singletons.'}
---
## Statement

Let $H$ be a space and $\kappa$ a cardinal. A family of closed subsets of $H$ is *centred* if every finite subfamily has nonempty intersection. Let $W_\kappa(H)$ consist of those maximal centred families $p$ of closed sets for which $\overline C\in p$ for some $C\subseteq H$ with $|C|\le\kappa$. Give it the topology with basic open sets
$$
 \langle U\rangle=\{p:\text{some }F\in p\text{ satisfies }F\subseteq U\}
 \qquad (U\text{ open in }H).
$$
For $G$ closed in $H$ write $[G]=\{p\in W_\kappa(H):G\in p\}$.

If $C\subseteq H$ and $|C|\le\kappa$, then $[\overline C]$ is compact in $W_\kappa(H)$.

## Proof

We first describe the complements of basic open sets and then use them to test a cover for a finite subcover.

*Basic open sets.* A maximal centred family contains $H$ and is closed under finite intersections and passage to closed supersets, since adjoining any such set preserves centredness. Thus $\langle H\rangle=W_\kappa(H)$ and $\langle U\rangle\cap\langle V\rangle=\langle U\cap V\rangle$, as required for a base. If a closed set $G$ is absent from $p$, adjoining it destroys centredness, so some member of $p$ misses $G$. Conversely, if some member misses $G$, then $G\notin p$. In particular
$$
 W_\kappa(H)\setminus[G]=\langle H\setminus G\rangle,
$$
so $[G]$ is closed.

*Compactness.* It suffices to consider a cover of $[\overline C]$ by basic open sets $\langle U_i\rangle$, since every open cover admits such a refinement. Suppose there is no finite subcover. For each finite set $I$ of indices there is a family in $[\overline C]$ missing all the $\langle U_i\rangle$ for $i\in I$. It contains $\overline C$ and each $H\setminus U_i$ for $i\in I$. These sets therefore intersect.

Consequently $\overline C$ together with all the $H\setminus U_i$ form a centred family. Extend it to a maximal centred family by Zorn's lemma, since the union of a nonempty chain of centred families is centred. This family belongs to $W_\kappa(H)$ by the choice of $C$. It lies in $[\overline C]$ and misses the whole cover, a contradiction. $\blacksquare$
