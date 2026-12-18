---
name: Under $2^{\aleph_1} > \mathfrak{c}$, separable normal spaces have countable extent
kind: implication
hypotheses: [separable, normal]
conclusion: countable-extent
axioms: [~continuum-power-aleph-one]
status: lean
lean: TopologyByExample.HighLeverage.not_two_pow_aleph1_eq_c_separable_normal_implies_countableExtent
---
## Statement

Assume that [$2^{\aleph_1} \ne \mathfrak{c}$](../axioms/continuum-power-aleph-one.md) (equivalently, $2^{\aleph_1} > \mathfrak{c}$). Every [separable](../properties/separable.md) [normal](../properties/normal.md) space has [countable extent](../properties/countable-extent.md).

## Proof

Suppose towards a contradiction that $X$ contains an uncountable closed discrete subset $S$. Choose a countable dense subset $D \subseteq X$. Since $S$ is closed and discrete, every subset $A \subseteq S$ is closed in $S$ and therefore closed in $X$; similarly $S \setminus A$ is closed in $X$. By normality, for each $A \subseteq S$ there exist disjoint open sets $U_A, V_A \subseteq X$ with $A \subseteq U_A$ and $S \setminus A \subseteq V_A$.

The map $\Phi : \mathcal{P}(S) \to \mathcal{P}(D)$ defined by $\Phi(A) = U_A \cap D$ is injective. Indeed, if $A \ne B$, then without loss of generality there exists $x \in A \setminus B$, so $U_A \cap V_B$ is a nonempty open set containing $x$. By density of $D$, there exists $d \in D \cap U_A \cap V_B$; since $U_B \cap V_B = \emptyset$, this gives $d \in \Phi(A) \setminus \Phi(B)$.

Injectivity of $\Phi$ yields $2^{|S|} \le 2^{|D|} \le 2^{\aleph_0} = \mathfrak{c}$. Because $S$ is uncountable, $\aleph_1 \le |S|$, so $\mathfrak{c} = 2^{\aleph_0} \le 2^{\aleph_1} \le 2^{|S|} \le \mathfrak{c}$ and therefore $2^{\aleph_1} = \mathfrak{c}$, contradicting $2^{\aleph_1} \ne \mathfrak{c}$. Hence every closed discrete subset of $X$ is countable. $\blacksquare$
