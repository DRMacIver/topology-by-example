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

Every realcompact space is Hausdorff.

## Proof

Products and subspaces of Hausdorff spaces are Hausdorff. Apply this to a closed embedding into a product of real lines. $\blacksquare$
