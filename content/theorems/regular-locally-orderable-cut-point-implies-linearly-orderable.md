---
name: A cut point forces global orderability in a regular locally orderable space
kind: implication
hypotheses: [locally-orderable, regular, has-cut-point]
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.OrderedRecognition.cutOrder
references:
- {source: pikul-2020-locally-ordered, locator: "Theorem 3.6"}
---
## Statement

A [regular](../properties/regular.md),
[locally orderable](../properties/locally-orderable.md) space with a
[cut point](../properties/has-cut-point.md) is
[linearly orderable](../properties/linearly-orderable.md).

## Proof

By the [noncompact case](noncompact-connected-regular-locally-orderable-implies-linearly-orderable.md)
we may suppose $X$ is compact. Write $X\setminus\{p\}=U\cup V$ as a
separation. Then $K=U\cup\{p\}$ is closed and connected. Indeed, if
$K$ had a separation, the side missing $p$ would be open and closed in
$X$. As a proper subcontinuum, $K$ is linearly orderable by the same
[argument with local endpoints](noncompact-connected-regular-locally-orderable-implies-linearly-orderable.md).
It has a least and a greatest point, at least one of which lies in $U$.
Since $U$ is open in $X$, this gives a local endpoint of $X$. The
compact case of that argument gives a global order on $X$.
$\blacksquare$
