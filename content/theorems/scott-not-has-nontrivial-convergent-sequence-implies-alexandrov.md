---
name: Scott spaces with no nontrivial convergent sequence are Alexandrov
kind: implication
hypotheses: [scott, ~has-nontrivial-convergent-sequence]
conclusion: alexandrov
status: lean
lean: TopologyByExample.alexandrovDiscrete_of_scott_of_not_hasNontrivialConvergentSequence
---
## Statement

Every space carrying the [Scott topology](../properties/scott.md) that [has no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) is [Alexandrov](../properties/alexandrov.md).

## Proof

Pass to the Kolmogorov quotient $X_0$, which is a $T_0$ space carrying the Scott topology with no nontrivial convergent sequence (both properties pass between $X$ and $X_0$ because open sets in $X$ are precisely preimages of open sets in $X_0$). Let $\mathcal{S}$ be any family of open sets in $X_0$. The intersection $V = \bigcap \mathcal{S}$ is an upper set for the specialisation order. To show that $V$ is Scott-open, let $D \subseteq X_0$ be a nonempty directed set with supremum $s \in V$. Then $D$ must have a greatest element $m$: otherwise, for every $d \in D$ there is $e \in D$ with $e \not\le_\tau d$, and by directedness some $d' \in D$ lies above both $d$ and $e$, giving $d \le_\tau d'$ and $d' \neq d$; choosing inductively builds a strictly increasing sequence $d_0 <_\tau d_1 <_\tau \cdots$ in $D$. Every open neighbourhood of $d_0$ is an upper set and therefore contains all $d_n$, so $(d_n)$ converges to $d_0$ in $X_0$ and takes infinitely many distinct values, yielding a nontrivial convergent sequence in $X_0$. By antisymmetry $m = s$, so $m \in D \cap V$. Thus $V$ is open in $X_0$, showing that $X_0$ is Alexandrov. Pulling back open sets along the quotient map $X \to X_0$ shows that $X$ is also Alexandrov. $\blacksquare$
