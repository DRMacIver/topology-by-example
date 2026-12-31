---
value: false
status: lean
lean: TopologyByExample.AlmostDisjointNoetherianNat.not_alpha_two
---
Use the [tree of increasing words](../increasing-word-tree/index.md).
Code a finite subset $s$ of $\mathbb N$ by an initial $1$ followed
by its characteristic bits up to and including the last $1$.
The empty set has code $1$. These codes are distinct.

For each $A\subseteq\mathbb N$, the branch of the binary tree that
begins with $1$ and continues with the characteristic bits of $A$
contains exactly the codes of the finite initial segments of $A$.
It misses the one-letter word $0$. Branches beginning with $0$ contain
no codes. Thus a set of codes converges to the one-letter word $0$
exactly when the corresponding increasing words meet every branch
in only finitely many words. This is precisely
[convergence at the root](../increasing-word-tree/results/convergence.md)
of the increasing-word tree.

By the [injection test](../../theorems/alpha-injected-convergence-test.md),
$\alpha_2$ here would give $\alpha_2$ on that tree,
[which fails](../increasing-word-tree/alpha-2.md).
$\blacksquare$
