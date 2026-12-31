---
name: Regular para-Lindelöf spaces are collectionwise Hausdorff
kind: implication
hypotheses: [regular, para-lindelof]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.collectionwiseHausdorffSpace_of_regularSpace_of_paraLindelofSpace
references:
  - {source: van-mill-reed-1990-open-problems, locator: "S. Watson, Problems I wish I could solve, Section 7, p. 54", note: "states without proof that para-Lindelöf spaces are strongly collectionwise Hausdorff, citing Fleissner and Reed (1977)"}
---
## Statement

Every [regular](../properties/regular.md), [para-Lindelöf](../properties/para-lindelof.md) space is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Let $X$ be a regular, para-Lindelöf space and let $D \subseteq X$ be closed and discrete. For each $d \in D$, discreteness prevents $d$ from lying in $\overline{D \setminus \{d\}}$, while closedness of $D$ keeps the closure inside $D$, so $D \setminus \{d\}$ is closed. Thus $\{ X \setminus D \} \cup \{ X \setminus (D \setminus \{d\}) : d \in D \}$ is an open cover of $X$ each of whose members meets at most one point of $D$.

Take a locally countable open refinement $\mathcal{V}$ of this cover. Each $V \in \mathcal{V}$ contains at most one point of $D$. Defining $W_d = \bigcup \{ V \in \mathcal{V} : d \in V \}$ for each $d \in D$ gives open sets with $W_d \cap D = \{d\}$ such that every $x \in X$ has a neighbourhood meeting at most countably many sets $W_d$: a neighbourhood $t$ meeting countably many $V \in \mathcal{V}$ meets $W_d$ only when $d \in V$ for one of those $V$, and each of them contains at most one point of $D$.

For each $d \in D$, choose an open neighbourhood $O_d$ of $d$ meeting at most countably many sets $W_e$, and set $H_d = W_d \cap O_d$. Each $H_d$ meets at most countably many sets $H_e$, so every connected component $C$ of the graph on $D$ joining $d$ and $e$ whenever $H_d \cap H_e \neq \emptyset$ is countable. Write $C(d)$ for the component of $d$. By regularity, choose for each $d \in D$ an open set $M_d$ with $d \in M_d$ and $\overline{M_d} \subseteq H_d$. Enumerating each component $C$ into $\mathbb{N}$ by an injection $\mathrm{rk} \colon C \to \mathbb{N}$ and setting
$$
U_d = M_d \setminus \bigcup_{\substack{e \in C(d) \\ \mathrm{rk}(e) < \mathrm{rk}(d)}} \overline{M_e},
$$
each removed union is finite and hence closed, so $U_d$ is open. Since $\overline{M_e} \subseteq H_e$ and $H_e \cap D = \{e\}$, each $d \in U_d$. Finally, if $d_1 \neq d_2$ lie in distinct components, then $H_{d_1} \cap H_{d_2} = \emptyset$ makes $U_{d_1}$ and $U_{d_2}$ disjoint; if they lie in the same component, say with $\mathrm{rk}(d_1) < \mathrm{rk}(d_2)$, then $\overline{M_{d_1}}$ is removed from $M_{d_2}$, so $U_{d_1} \cap U_{d_2} = \emptyset$. $\blacksquare$
