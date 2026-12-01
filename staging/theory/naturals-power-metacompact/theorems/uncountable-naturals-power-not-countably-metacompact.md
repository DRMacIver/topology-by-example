---
name: Uncountable powers of the discrete naturals are not countably metacompact
kind: general
status: lean
lean: TopologyByExample.NaturalsPowerMetacompact.not_countablyMetacompactSpace_of_embedding
concerns:
  properties: [countably-metacompact]
references:
  - {source: aldaz-1997, locator: 'Theorem 3.15 and Corollary 3.16, pp. 290–291', note: 'The direct proof is credited there to M. E. Rudin.'}
---
## Statement

If $\omega_1$ injects into $J$, then the product $\mathbb N^J$ of discrete copies
of $\mathbb N$ is not countably metacompact.

## Proof

First use $J=\omega_1$. Let $F_n$ consist of functions whose fibres over
$0,\ldots,n$ each have at most one point. These closed sets decrease to the empty
set: a function in their intersection would inject $\omega_1$ into $\mathbb N$.

Suppose open sets $U_n$ contain $F_n$. Starting with finite injective requirements,
extend them to functions in $F_n$ injective on successively larger countable
initial segments. Choose finite cylinders inside $U_n$ around these functions.
The [finite-kernel lemma](finite-support-kernel.md) gives an injective kernel
extending the previous requirements, with petals avoiding any countable set.
Injectivity follows by choosing an initial segment containing the kernel.

Iterate to obtain increasing kernels. Choose a cylinder for each $U_n$, with
its petals avoiding all kernel coordinates and all earlier petals. These finite
requirements are compatible, so their union extends to a function in every $U_n$.
This contradicts the [decreasing-closed-set criterion](countably-metacompact-decreasing-closed-sets.md).

For general $J$, restriction to the embedded $\omega_1$ has a continuous section
extending functions by zero. Countable metacompactness
[passes to retracts](retract-countably-metacompact.md). $\blacksquare$
