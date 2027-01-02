---
name: "Complete normality of tagged levels with labels in a $Q$-set"
kind: general
concerns:
  properties: [completely-normal, normal, t2]
  spaces: [tagged-level-compactum]
status: lean
lean: TopologyByExample.Alpha.TransversalLevels.compact_normal_of_qSet
---
## Statement

Let $e:I\to T\subseteq 2^{\mathbb N}$ be injective, and assign
a function $f_i:\mathbb N\to\mathbb N$ to each $i\in I$. Write
$w_i(n)$ for the first $n$ bits of $e(i)$. Use the same coding of
triples as in the [tagged level compactum](../spaces/tagged-level-compactum/index.md)
and put
$$
C_i=\{(1,w_i(n),f_i(n))\mid n\in\mathbb N\}
\cup\{(2,w_i(n),k)\mid n\in\mathbb N,\ 0\le k\le f_i(n)\}.
$$
Let $Y$ be the [Ψ-space](../families/psi-spaces/index.md) of these
traces and $X$ its [one-point compactification](../operators/one-point-compactification.md).

If $T$ is a [$Q$-set](../axioms/uncountable-q-set.md), then $X$ is
[completely normal](../properties/completely-normal.md).

## Proof

*Separating the tips.* Work on each tag separately, using pairs
$(s,k)$ of finite binary words and natural numbers. Each trace on a
tag is infinite. Two distinct labels agree on only finitely many
prefixes, and each prefix contributes only finitely many points
to a trace. Thus the traces on each tag form an almost disjoint
family.

For $J\subseteq I$, both $e[J]$ and its complement in $T$ are
$G_\delta$ in $T$. The [branch partitioner criterion](psi-branch-partitioners.md)
gives a set $P$ of words containing almost all prefixes of each
label in $e[J]$ and only finitely many prefixes of every other
label in $T$. Use all pairs $(s,k)$ with $s\in P$. On either tag
the pairs so obtained form a partitioner for $J$, since each of the
finitely many exceptional prefixes accounts for only finitely many
points of a given trace. The [normality criterion](../families/psi-spaces/results/normality.md)
applies to each tag. [Combining the two families](psi-tagged-union-normal.md)
now gives normality of $Y$.

*Passing to the compactification.* The Ψ-space $Y$ is
[developable](../families/psi-spaces/values/developable.md), so
[each closed set is $G_\delta$](developable-implies-gdelta-space.md).
Together with normality this gives
[perfect normality](normal-gdelta-space-implies-perfectly-normal.md),
hence [complete normality](perfectly-normal-implies-completely-normal.md).
It is [Hausdorff](../families/psi-spaces/values/t2.md) and has a
[base of compact open sets](../families/psi-spaces/values/compact-open-basis.md).
In particular every point has a compact neighbourhood.
The [compactification theorem](one-point-compactification-completely-normal-of-t2.md)
therefore gives complete normality of $X$. $\blacksquare$
