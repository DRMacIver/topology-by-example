---
name: Every infinite dyadic space has a nontrivial convergent sequence
kind: implication
hypotheses: [dyadic, ~finite]
conclusion: has-nontrivial-convergent-sequence
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.dyadic_infinite_hasNontrivialConvergentSequence
---
## Statement

Every infinite [dyadic](../properties/dyadic.md) space
[has a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Let $f : \{0, 1\}^I \to X$ be a continuous surjection onto an infinite compact Hausdorff space $X$,
and let $D \subseteq \{0, 1\}^I$ be the dense set of points with only finitely many coordinates
equal to $1$. Since $X$ is infinite and $T_1$, the image $f(D)$ must be infinite (otherwise $f(D)$
would be closed and therefore equal to $X$). Choose points $d_n \in D$ whose images $f(d_n)$ are
pairwise distinct, and let $J \subseteq I$ be the union of the finite supports of the $d_n$. Then
$J$ is countable, and every $d_n$ lies in the closed subcube
$K = \{z \in \{0, 1\}^I : z_i = 0 \text{ for all } i \notin J\} \cong \{0, 1\}^J$. Since $K$ is
compact and metrizable, it is sequentially compact, so $(d_n)$ has a convergent subsequence
$d_{n_k} \to z \in K$. By continuity, $f(d_{n_k}) \to f(z)$ is an injective convergent sequence in
$X$. $\blacksquare$
