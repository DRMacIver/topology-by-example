---
name: A development for the space of words
kind: general
concerns: {properties: [moore-space, developable]}
status: lean
lean: TopologyByExample.BlockWords.Block.moore
---
## Statement

In the [space of words](block-words.md), suppose each letter $a$ has
a decreasing open neighbourhood base $(W_n(a))$ in $B$ such that
for some $n$ the only letter $b$ with $a\in W_n(b)$ is $a$.
Then the word space is a [Moore space](../properties/moore-space.md).

## Proof

At stage $n$ take the singleton at each $d_i$, the set $R_n$ at
$o$, and $C_n(W_n(a),w)$ at $aw$, using only the letters in
$W_n(a)$. These are open and give decreasing neighbourhood bases.
Indeed, any prescribed clopen neighbourhood of a letter contains
all sufficiently late members of its given base.

Each point eventually belongs only to the set centred there.
This is immediate at $o$ and holds at $d_i$ for $n>i$. For $aw$,
take $n$ large enough that $a$ belongs to neither tail nor to
$W_n(b)$ for any other letter $b$. Membership in a set at that
stage then requires the same parent $w$ and the centre $aw$.
Consequently the stars form neighbourhood bases, giving a
development. The space is already regular Hausdorff. $\blacksquare$
