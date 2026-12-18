---
value: true
status: lean
lean: instance
---
Given an open cover, choose at each word $x$ a
[basic neighbourhood](first-countable.md) $D_{N(x)}(x)$ inside
a cover member. Mark the root. For each marked $x$, mark its children
$x(b,i)$ with $i<N(x)$. All other children of $x$ have their entire
cones covered by $D_{N(x)}(x)$. Thus the neighbourhoods at marked
words form an open refinement covering the tree.

Fix a word $z$. Choose $M$ at least $N(z)$ and, if $z$ has a parent
$w$, at least $N(w)$. Each cone used in $D_M(z)$ starts at an
unmarked child of $z$ or of $w$, so it contains no marked words.
For a marked word $y$ other than the root, $D_{N(y)}(y)$ lies in
the cone of its parent. If it meets $D_M(z)$, its parent is marked
and must therefore be $z$ or an ancestor of $z$. There are only
finitely many such parents, each with finitely many marked children.
This proves local finiteness. $\blacksquare$
