---
name: 'Subsequences with Stone–Čech closures in continuum powers'
kind: general
concerns: {properties: [compact, t2, separable, contains-beta-nat]}
status: lean
lean: TopologyByExample.SplitPower.dense_beta
---
## Statement

Let $X$ be a separable compact Hausdorff space with at least two
points and $|I|=\mathfrak c$. There is a countable dense subset
$D$ of $X^I$ such that every injective sequence in $D$ has a
subsequence whose map from $\mathbb N$ extends to a closed
embedding of [$\beta\mathbb N$](../spaces/stone-cech-naturals/index.md)
onto the closure of that subsequence.

## Proof

Apply the [construction with marked slots](continuum-power-marked-rows.md)
to distinct $a,b\in X$. Extend the resulting subsequence map from
$\mathbb N$ to its Stone–Čech compactification, using compactness
and Hausdorffness of $X^I$.

For distinct ultrafilters $p,q$ take $S\in p$ with
$\mathbb N\setminus S\in q$. Some coordinate takes the value $a$
exactly on $S$ and the value $b$ elsewhere. In this coordinate
the extension has value $a$ at $p$ and $b$ at $q$, so the
extension is injective. Compactness makes it a closed embedding.
Density of $\mathbb N$ gives precisely the indicated closure as
its image. $\blacksquare$
