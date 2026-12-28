---
name: Cut points of Katětov extensions
kind: transfer
operator: katetov-extension
rule: iff-all
property: has-cut-point
status: lean
lean: TopologyByExample.KatetovExtension.hasCutPoint_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$ has
[a cut point](../properties/has-cut-point.md) if and only if $X$ does.
In fact the cut points are precisely those of $X$.

## Proof

The [connectedness criterion](katetov-extension-connected.md) lets us
assume $X$ is connected. Deleting an added point leaves $X$ as a
dense connected subspace, so the remainder is connected.

For $x\in X$ and any added point $p$, some open neighbourhood $U$ of $x$
is missing from $p$. Every representing ultrafilter of $p$ therefore
contains $X\setminus U$, hence $X\setminus\{x\}$. In the notation of
the criterion, $E(X\setminus\{x\})=\kappa(X)\setminus\{x\}$. The
criterion gives connectedness of one punctured space exactly when
the other is connected. $\blacksquare$
