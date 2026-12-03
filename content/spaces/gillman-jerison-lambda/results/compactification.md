---
name: The Stone–Čech compactification
status: lean
lean: TopologyByExample.GillmanJerisonLambda.compactificationHomeomorph
references:
- source: gillman-jerison
  locator: 6P.1, p. 97
---
## Statement

The Stone–Čech compactifications $\beta\Lambda$ and $\beta\mathbb{R}$ are homeomorphic.

## Proof

Let $\iota : \Lambda \to \beta\Lambda$ be the canonical map into the Stone–Čech compactification of $\Lambda$. Extending the subspace inclusion $\Lambda \hookrightarrow \beta\mathbb{R}$ gives a continuous map $\Phi : \beta\Lambda \to \beta\mathbb{R}$, and extending the composite $\mathbb{R} \hookrightarrow \Lambda \xrightarrow{\iota} \beta\Lambda$ gives a continuous map $\Psi : \beta\mathbb{R} \to \beta\Lambda$.

On $\mathbb{R}$, the restriction $\Psi|_{\Lambda}$ agrees with $\iota$; since $\mathbb{R}$ is dense in $\Lambda$ and $\beta\Lambda$ is Hausdorff, $\Psi|_{\Lambda} = \iota$. Consequently $\Psi \circ \Phi$ agrees with the identity on the dense set $\iota(\Lambda) \subseteq \beta\Lambda$, so $\Psi \circ \Phi = \mathrm{id}_{\beta\Lambda}$. Similarly, $\Phi \circ \Psi$ agrees with the identity on the dense set $\mathbb{R} \subseteq \beta\mathbb{R}$, so $\Phi \circ \Psi = \mathrm{id}_{\beta\mathbb{R}}$. Therefore $\Phi$ and $\Psi$ are inverse homeomorphisms. $\blacksquare$
