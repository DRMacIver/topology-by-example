---
name: Labels realizing finite coordinate patterns
order: 1
status: lean
lean: TopologyByExample.MarkedLine.exists_labels
---
## Statement

There is a sequence $(b_i)_{i\in\mathbb N}$ in the
[double](../../evaluation-glue/index.md) $Y$ such that, for either
copy of $P=V^{V^{\mathbb N}}$, any $x\in P$ and any finite set
$F\subseteq V^{\mathbb N}$, some $b_i$ is the image in that copy
of a function agreeing with $x$ on $F$.

## Proof

Since $V$ is countable, encode the sequences in $V^{\mathbb N}$
by distinct binary sequences, for instance by recording their graphs
in a countable array. For each $m\in\mathbb N$, take all functions in
$P$ obtained by assigning a value of $V$ to each binary word of length
$m$ and reading the first $m$ bits of the code. There are countably
many such functions. Any finite set of codes can be distinguished
by initial segments of a common length, so these functions suffice
to realize every finite pattern. Enumerate their images in both copies.
$\blacksquare$
