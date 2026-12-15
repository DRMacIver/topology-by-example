---
name: Regular σ-relatively compact spaces are σ-compact
kind: implication
hypotheses: [regular, sigma-relatively-compact]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.SatE.regular_sigmaRelative_sigmaCompact
---
## Statement

Every regular σ-relatively compact space is σ-compact.

## Proof

Call a set $A \subseteq X$ *bounded* if every open cover of $X$ has a finite subfamily covering $A$. We show that in a regular space the closure of a bounded set $A$ is compact.

Let $(W_i)_{i \in I}$ be a family of open sets covering $\overline{A}$. For each $x \in \overline{A}$ choose an index $i_x$ with $x \in W_{i_x}$ and, by regularity, an open set $O_x$ with $x \in O_x$ and $\overline{O_x} \subseteq W_{i_x}$. The sets $O_x$ for $x \in \overline{A}$, together with the open set $X \setminus \overline{A}$, cover $X$. Since $A$ is bounded, finitely many of these sets cover $A$. The set $X \setminus \overline{A}$ misses $A$, so $A \subseteq O_{x_1} \cup \dots \cup O_{x_k}$ for some $x_1, \dots, x_k \in \overline{A}$. Hence
$$\overline{A} \subseteq \overline{O_{x_1}} \cup \dots \cup \overline{O_{x_k}} \subseteq W_{i_{x_1}} \cup \dots \cup W_{i_{x_k}}.$$
So $\overline{A}$ is compact. (If $\overline{A}$ is empty there is nothing to prove.)

Now let $X = \bigcup_n A_n$ with every $A_n$ bounded. Then $X = \bigcup_n \overline{A_n}$ is a countable union of compact sets. $\blacksquare$
