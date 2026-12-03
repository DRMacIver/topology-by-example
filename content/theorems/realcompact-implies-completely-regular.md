---
name: Realcompact spaces are completely regular
kind: implication
status: lean
lean: instance
references:
- source: gillman-jerison
  locator: Theorem 11.12
hypotheses:
- realcompact
conclusion: completely-regular
---
## Statement

Every [realcompact](../properties/realcompact.md) space is
[completely regular](../properties/completely-regular.md).

## Proof

The real line $\mathbb{R}$ is completely regular, and complete regularity is
preserved by arbitrary products and subspaces. A realcompact space is
homeomorphic to a closed subspace of a product $\mathbb{R}^J$ and is therefore
completely regular. $\blacksquare$
