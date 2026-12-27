---
property: alpha-4
value: false
status: lean
lean: TopologyByExample.BranchBox.rich_not_four
lean_proof: 'TopologyByExample.BranchBox.rich_not_four h_cantor'
when: [cantor]
---
Let $e$ embed Cantor space into $A$. Index the positions of
the power by all pairs $(n,w)$ of a level and a word. Start
with a point $x$ having level $n$ at this position, datum zero
and a word nonzero at $n$, so every test fails.

Index the bits of Cantor space by $\mathbb N^2$. Let $D_{mk}$
be the clopen set where the first one in row $m$ occurs in
column $k$. Make a point $x_{mk}$ from $x$ by changing position
$(n,w)$ precisely when $n\ge k$ and
$$
\varnothing\ne\{t:c_n(e(t))=w\}\subseteq D_{mk}.
$$
At each changed position use word $w$ and a positive datum
encoding $(m,k)$.

The word classes about a branch form a neighbourhood base in
Baire space, since a sufficiently large level fixes any prescribed
finite prefix. Hence for $t\in D_{mk}$ a long enough word of $e(t)$
gives a change, by continuity of the inverse on the image. In
particular the points $x_{mk}$ are distinct.

For fixed $m$ these points converge to $x$ as $k$ increases.
Low levels eventually stay fixed. A test from the image can
detect a change for at most one $k$, by disjointness of the
$D_{mk}$ in this row. A test outside the compact image has
a word class missing the image and therefore detects no change
at sufficiently high levels.

Given a choice $d(m)$ in every row, take $t$ whose first one
in each row $m$ occurs in column $d(m)$. The single test $e(t)$
excludes all $x_{m,d(m)}$ from a neighbourhood of $x$. A set
meeting infinitely many rows would thus have infinitely many
points outside some neighbourhood, by choosing one point in
each row it meets and completing the choice arbitrarily. $\blacksquare$
