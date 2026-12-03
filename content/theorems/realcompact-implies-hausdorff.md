---
name: Realcompact spaces are Hausdorff
kind: implication
status: lean
lean: instance
references:
- source: gillman-jerison
  locator: Theorem 11.12
hypotheses:
- realcompact
conclusion: t2
---
## Statement

Every [realcompact](../properties/realcompact.md) space is
[Hausdorff](../properties/t2.md).

## Proof

The real line $\mathbb{R}$ is Hausdorff, and the Hausdorff property is
preserved by arbitrary products and subspaces. A realcompact space is
homeomorphic to a closed subspace of a product $\mathbb{R}^J$ and is therefore
Hausdorff. $\blacksquare$
