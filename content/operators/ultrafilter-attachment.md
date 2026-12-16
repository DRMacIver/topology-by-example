---
name: Ultrafilter attachment
arity: 1
lean: TopologyByExample.UniformAttachment {arg1}
notation: '\mathcal U({arg1})'
phrase: the uniform ultrafilter attachment to {arg1}
---
## Definition

Let $X$ be a space and mark a subset $K\subseteq X$. Choose an
*ultrafilter* $\mathcal F$ on a set $A$. This is a family of subsets
closed under supersets and finite intersections, containing exactly one
of each set and its complement. Call its members *large*.

The **ultrafilter attachment** $U_{\mathcal F}(X,K)$ has underlying set
$A\sqcup X$. Call $A$ the *core*. A set $V$ is open if $V\cap X$ is
open in $X$ and
$$
V\cap(A\cup K)\ne\varnothing\quad\Longrightarrow\quad V\cap A\in\mathcal F.
$$
If a union meets $A\cup K$, some member already does. If a finite
intersection meets it, every member does. The filter laws therefore
give a topology.

For the **uniform ultrafilter attachment** $\mathcal U(X)$ mark every
point of $X$. Take $A=\omega_1\times\mathbb N$, where $\omega_1$ is
the first uncountable ordinal, with a
[fixed ultrafilter](../spaces/uniform-ultrafilter-omega1/index.md)
containing every cocountable subset and every tail
$\omega_1\times[n,\infty)$. Thus every nonempty open set in
$\mathcal U(X)$ has large trace on the core.

## Notes

The original space is a [closed subspace](../theorems/ultrafilter-attachment-closed-base.md).
The marked set determines [connectedness](../theorems/ultrafilter-attachment-connected.md).
When the core has at least two points,
[biconnectedness](../theorems/ultrafilter-attachment-biconnected.md)
requires in addition that $X$ be totally disconnected.

For example, marking only the upper bands of punctured fans and all
points of the other summands gives both a
[one-point attachment](../spaces/point-fan-attachment/index.md)
and a [uniform attachment along those bands](../spaces/uniform-fan-attachment/index.md).
Marking every point and taking a singleton core gives the
[closed extension](closed-extension.md).

The space $\mathcal U(X)$ is always
[hyperconnected](../theorems/uniform-attachment-hyperconnected.md)
and has [no countable dispersion set](../theorems/uniform-attachment-no-countable-dispersion.md).
It shares [countable metacompactness](../theorems/uniform-attachment-countably-metacompact.md)
and [anticompactness](../theorems/uniform-attachment-anticompact.md)
with $X$. Compare the attachments to the
[discrete double power set of the reals](../spaces/uniform-attachment-discrete-supercontinuum/index.md)
and the [diagonal sequence line](../spaces/uniform-attachment-diagonal-sequence-line/index.md).
