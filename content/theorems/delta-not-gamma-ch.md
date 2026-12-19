---
name: A δ-set of reals without the γ property under CH
kind: general
status: lean
axioms: [ch]
lean: TopologyByExample.DeltaExample.exists_real
concerns: {spaces: [real-line, cantor-set]}
references:
  - source: bardyla-supina-zdomskyy-functional
    locator: Theorem 3.1
    note: The theorem there assumes $\mathfrak p=\mathfrak c$.
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). There is a subset of
the [real line](../spaces/real-line/index.md) with the
[Gerlits–Nagy $\delta$ property](gerlits-nagy-delta.md) that fails
[the $\gamma$ property](gamma-cover-diagonal-selection.md).

## Proof

Use the intervals $I_{n,k}(b)$ of the [block criterion](delta-blocks.md).
List all strictly increasing sequences of natural numbers as
$(b_\xi)_{\xi<\omega_1}$. Their ranges include every infinite subset
of $\mathbb N$.

At stage $\alpha$ take a free ultrafilter containing the range of
$b_\alpha$. For each $b$ among the $b_\xi$ with $\xi\le\alpha$ and the
identity sequence, the sets
$$
D_n(b)=\bigcup_k I_{n,k}(b)
$$
are pairwise disjoint as $n$ varies. At most one belongs to the
ultrafilter. Collect all complements of these sets that belong to the
ultrafilter. There are countably many. Choose an increasing sequence
in the range of $b_\alpha$ whose $i$th term belongs to each of the first
$i$ complements. This is possible since each finite intersection
in the ultrafilter is infinite.

Let $a_\alpha$ be the set of terms of this sequence. For each of the
specified $b$ it meets all but at most one $D_n(b)$ in finite sets.
It therefore misses the blocks of $b$. Adjoining all finite sets to
the family of the $a_\alpha$ gives a subspace $X$ of the Cantor set
with the $\delta$ property by the block criterion.

For $i\in\mathbb N$ let $U_i=\{x\in X:i\notin x\}$. These proper
clopen sets form an $\omega$-cover. Indeed, every point misses the
blocks of the identity sequence. For finitely many points choose
a common sufficiently large row and then a common sufficiently late
column. The corresponding singleton block supplies the required $i$.

Every infinite set of indices contains an infinite $a_\alpha$.
The point $a_\alpha$ thus misses infinitely many members of the
corresponding subfamily. There is no $\gamma$-subcover.
Finally embed the Cantor set in the real line. $\blacksquare$
