---
name: Cauchy sequences give a complete metric space with dense isometric embedding
kind: general
status: lean
lean: TopologyByExample.CauchySequenceCompletion.completion_spec
references:
  - {source: steen-seebach-2e, locator: 'Example 137, p. 154'}
---
## Statement

Let $(X, d)$ be a metric space. On the set of Cauchy sequences in $X$, declare $(x_n)$ and $(y_n)$ equivalent when $d(x_n, y_n) \to 0$. The quotient $X^*$ carries the complete metric
$$d^*\bigl([(x_n)], [(y_n)]\bigr) = \lim_{n \to \infty} d(x_n, y_n),$$
and sending $x \in X$ to the equivalence class of the constant sequence $(x)$ defines a dense isometric embedding $X \to X^*$.

## Proof

Let $\widehat{X}$ be a metric completion of $X$, with dense isometric embedding $j : X \to \widehat{X}$. For every Cauchy sequence $(x_n)$ in $X$, the image sequence $(j(x_n))$ is Cauchy in $\widehat{X}$ and therefore converges to a unique limit $L(x_n) \in \widehat{X}$. Because $j$ is an isometry and the metric on $\widehat{X}$ is continuous,
$$d(x_n, y_n) = d\bigl(j(x_n), j(y_n)\bigr) \longrightarrow d\bigl(L(x_n), L(y_n)\bigr)$$
for any two Cauchy sequences $(x_n)$ and $(y_n)$. Hence $(x_n)$ and $(y_n)$ are equivalent if and only if $L(x_n) = L(y_n)$. Thus $L$ descends to an injection $\Phi : X^* \to \widehat{X}$, and the limit $\lim_{n \to \infty} d(x_n, y_n)$ equals $d(\Phi([(x_n)]), \Phi([(y_n)]))$, so it is independent of representatives and satisfies the metric axioms.

For any $z \in \widehat{X}$, density of $j(X)$ supplies a sequence $(x_n)$ in $X$ with $j(x_n) \to z$. Then $(j(x_n))$ is Cauchy in $\widehat{X}$, so $(x_n)$ is Cauchy in $X$ (as $j$ is an isometry) and $\Phi([(x_n)]) = z$. Hence $\Phi : X^* \to \widehat{X}$ is a surjective isometry, transferring completeness from $\widehat{X}$ to $X^*$. Finally, $\Phi$ sends the class of the constant sequence $(x)$ to $j(x)$; since $j$ is a dense isometric embedding, so is $x \mapsto [(x)]$. This argument also covers the empty space, for which both $X^*$ and $\widehat{X}$ are empty. $\blacksquare$
