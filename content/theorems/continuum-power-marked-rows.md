---
name: 'Reading all two-colourings along a subsequence in a continuum power'
kind: general
concerns: {properties: [separable]}
status: lean
lean: TopologyByExample.SplitPower.Blocks.dense_rows
---
## Statement

Let $X$ be a nonempty [separable](../properties/separable.md)
space, $a,b\in X$ and $|I|=\mathfrak c$. There is a countable
dense $D\subseteq X^I$ such that every injective sequence in $D$
has a subsequence $(u_n)$ with the following property. For each
$S\subseteq\mathbb N$ some coordinate $i$ satisfies $u_n(i)=a$
for $n\in S$ and $u_n(i)=b$ for $n\notin S$.

## Proof

Use a [countable dense sequence](powers-countable-prefix-density.md)
$(d_k)$ in the power, with repetitions allowed. Make a block of
$n+1$ rows for each $n<\omega$, with slots $0,\ldots,n$. Start
every row of that block at $d_{k(n)}$, choosing $k(n)$ so every
$k$ occurs for arbitrarily large $n$.

Give each coordinate a prescription consisting of a natural number
$m_n$ and a bit for every block $n$. All possible prescriptions
can be used since there are $\mathfrak c$ of them. In that
coordinate replace the entry at slot $m_n$, if it exists, by
$a$ or $b$ according to the bit.

*Density.* Let $D$ be the set of resulting rows. Given a nonempty
basic open box restricting $r$ coordinates, pick a $d_k$ in it and
a block with $k(n)=k$ and $n\geq r$. At most $r$ slots there have
been changed in the restricted coordinates, so a row of $D$ still
lies in the box.

*Subsequences.* Represent each term of an injective sequence in
$D$ by a slot in some block. The block numbers tend to infinity
since each initial collection of blocks is finite. Extract a
subsequence using strictly increasing block numbers. Given $S$,
prescribe exactly the chosen slot in each of these blocks, with
the bit giving $a$ or $b$ as required. A coordinate with this
prescription has the desired values. $\blacksquare$
