---
name: Lifting a pointed contraction to a word tree
kind: general
concerns:
  properties: [contractible]
  spaces: [tree-of-pointed-lines]
status: lean
lean: TopologyByExample.PointedWordTree.contractible
---
## Statement

Suppose $H:[0,1]\times X\to X$ is a homotopy from the constant
map with value $o$ to the identity, with $H(t,o)=o$ throughout.
Then the [word tree](../spaces/tree-of-pointed-lines/index.md)
$T(X,o)$ is contractible.

## Proof

Put $s_n=1-1/(n+1)$. Construct a path $g_p$ from the root to each
word $p$, starting with the constant path for the root. For a word
$p$ of length $n$ define $g_{i_p(a)}$ to follow $g_p$ up to $s_n$,
then to follow
$$
i_p\left(H\left(\frac{t-s_n}{s_{n+1}-s_n},a\right)\right)
$$
until $s_{n+1}$ and remain at $i_p(a)$ thereafter. Inductively
$g_p$ has already reached $p$ by $s_n$, so the pieces agree.
For $a=o$ the formula recovers $g_p$.

On each branch the displayed construction is jointly continuous
in $a,t$ by closed pasting. Therefore the map $p\mapsto g_p$
into the compact-open path space is continuous on each branch
and hence on the tree. Evaluation is continuous since the time
interval is locally compact Hausdorff, giving the homotopy from
the constant root map to the identity. $\blacksquare$
