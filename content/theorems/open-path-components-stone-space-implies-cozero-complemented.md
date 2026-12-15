---
name: A space that has open path components and is a Stone space is cozero complemented
kind: implication
hypotheses:
- open-path-components
- stone-space
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.ForbiddenTriples.T731
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T731 _ _ hn h1 h2)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is a Stone space](../properties/stone-space.md), then $X$ [is cozero complemented](../properties/cozero-complemented.md).

## Proof

$X$ [is compact](stone-space-implies-compact.md), [is Hausdorff](stone-space-implies-t2.md), and [is realcompact](compact-hausdorff-implies-realcompact.md). It follows that $X$ [is completely regular](realcompact-implies-completely-regular.md), [has open components](open-path-components-implies-open-components.md), and [is totally disconnected](stone-space-implies-totally-disconnected.md).

It follows that $X$ [is discrete](open-components-totally-disconnected-implies-discrete.md), [is finite](discrete-compact-implies-finite.md), and [is dyadic](finite-t2-implies-dyadic.md). It follows that $X$ [satisfies the countable chain condition](dyadic-implies-ccc.md).

Thus $X$ [is cozero complemented](completely-regular-countable-chain-condition-implies-cozero-complemented.md). $\blacksquare$

## Examples

* [The long circle](../spaces/long-circle/index.md) is not cozero complemented and has open path components.
* [The uncountable Fort space](../spaces/fort-uncountable/index.md) is not cozero complemented and is a Stone space.
* [The empty space](../spaces/empty-space/index.md) has open path components and is a Stone space.
