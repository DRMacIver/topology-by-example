---
value: true
status: lean
lean: TopologyByExample.PuncturedFedorchuk.coSequentiallyDiscreteSpace
lean_proof: "TopologyByExample.PuncturedFedorchuk.coSequentiallyDiscreteSpace required_pos_diamond"
---
If a sequence converging to $x$ in $Z$ has infinitely many terms different from $x$, take a subsequence of those terms. Countable compactness in $Y$ gives a cluster point, so infinitely many of these terms lie in a single compact neighbourhood in $Y$. Adjoin $x$ to this compact set. It [retains its topology](coherent.md), contradicting sequential discreteness in $Y$. $\blacksquare$
