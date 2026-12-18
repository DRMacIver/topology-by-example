---
name: Graph ultrafilter space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.GraphUltrafilters
  module: TopologyByExample.Spaces.GraphUltrafilters
forms:
  subject: the graph ultrafilter space
---
## Definition

Choose a family $(f_\alpha)_{\alpha<\omega_1}$ of functions
$\mathbb N\to\mathbb N$ with $f_\alpha(n)<f_\beta(n)$ for all sufficiently
large $n$ whenever $\alpha<\beta$. At each stage one can eventually
dominate the countably many earlier functions by exceeding the maximum
of the first $n$ of them at coordinate $n$. Fix a free ultrafilter
$\mathcal F$ on $\mathbb N$.

Start with the isolated points of $\mathbb N^2$. For each
$\alpha<\omega_1$, add a point $b_\alpha$ with basic neighbourhoods
$$\{b_\alpha\}\cup\{(n,f_\alpha(n)):n\in A\},\qquad A\in\mathcal F.$$
Finally add a point $p$. Its open neighbourhoods consist of $p$ together
with any open subset of the preceding space containing all but countably
many of the $b_\alpha$.
