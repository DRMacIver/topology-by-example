---
name: 'Regular strategically Menger spaces in which closed sets are $G_\delta$ are $\sigma$-compact'
kind: implication
hypotheses: [regular, gdelta-space, strategically-menger]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.SatE.sigmaCompact_of_strategicallyMenger
---
## Statement

Every [regular](../properties/regular.md) [strategically Menger](../properties/strategically-menger.md) [$G_\delta$-space](../properties/gdelta-space.md) is [$\sigma$-compact](../properties/sigma-compact.md).

## Proof

We may assume $X$ is nonempty. Fix a winning strategy $\sigma$ for the second player in the Menger game. For a finite history $s$ of open covers and an open cover $\mathcal U$ write $R(s, \mathcal U)$ for the union of the finitely many sets that $\sigma$ selects in response to $\mathcal U$ after $s$, and put
$$K_s = \bigcap_{\mathcal U} \overline{R(s, \mathcal U)},$$
the intersection over all open covers $\mathcal U$. Each $K_s$ is closed.

*$K_s$ is compact.* Let $(W_i)$ be a family of open sets covering $K_s$. Using regularity, choose for each $x \in K_s$ an open set $O_x \ni x$ with $\overline{O_x} \subseteq W_i$ for some $i$, and for each $x \notin K_s$ an open set $O_x \ni x$ with $\overline{O_x} \cap K_s = \emptyset$ (the latter uses that $K_s$ is closed). The sets $O_x$ form an open cover $\mathcal U_0$. The response to $\mathcal U_0$ is a finite family $\{O_x : x \in T\}$, and $K_s \subseteq \overline{R(s,\mathcal U_0)} = \bigcup_{x \in T} \overline{O_x}$. Only those $x \in T$ that lie in $K_s$ can contribute, and for them $\overline{O_x}$ lies in some $W_i$. So finitely many $W_i$ cover $K_s$.

*Countably many covers suffice.* A Menger space is Lindelöf, so every closed subset is Lindelöf. Since $K_s$ is a closed set, it is a $G_\delta$: $K_s = \bigcap_k G_k$ with each $G_k$ open. The set $X \setminus K_s = \bigcup_k (X \setminus G_k)$ is a countable union of closed sets, hence Lindelöf. It is covered by the open sets $X \setminus \overline{R(s,\mathcal U)}$ for $\mathcal U$ an open cover, so countably many covers $\mathcal U$, forming a set $C_s$, already give $X \setminus K_s \subseteq \bigcup_{\mathcal U \in C_s} \bigl(X \setminus \overline{R(s,\mathcal U)}\bigr)$.

*The countable tree.* Let $A$ be the set of histories $(\mathcal U_0, \dots, \mathcal U_{n-1})$ with $\mathcal U_i \in C_{(\mathcal U_0,\dots,\mathcal U_{i-1})}$ for each $i$. It is countable, since each $C_s$ is. Suppose a point $p$ lies in no $K_s$ with $s \in A$. Since $p \notin K_\emptyset$ there is $\mathcal U_0 \in C_\emptyset$ with $p \notin \overline{R(\emptyset, \mathcal U_0)}$. Since $p \notin K_{(\mathcal U_0)}$ there is $\mathcal U_1 \in C_{(\mathcal U_0)}$ with $p$ outside $\overline{R((\mathcal U_0), \mathcal U_1)}$. Continuing, we obtain a play consistent with $\sigma$ in which none of the selected sets contains $p$, contradicting that $\sigma$ is winning. Hence $X = \bigcup_{s \in A} K_s$ is a countable union of compact sets. $\blacksquare$

The hypothesis on closed sets was used only for the sets $K_s$, so it suffices that every compact set be a $G_\delta$ set. In particular, every strategically Menger metrizable space and every regular strategically Menger perfectly normal space is $\sigma$-compact.
