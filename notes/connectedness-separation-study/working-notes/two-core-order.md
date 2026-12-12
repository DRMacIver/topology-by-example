# A singleton cut from two pairs of initial labels

The transition example at the end of the [affine cut argument](two-core-affine.md)
fails both recurrence tests there. It nevertheless gives a singleton cut.
The following informal proof allows arbitrary dependence on the sequence
of runs and on the two highest coordinates. It also gives a necessary
condition when the rule on tied highest coordinates is left free.

Use the same finite words $A_v$ on the nonzero vectors of the countable
binary direct sum. Put $a(v,w)=1_{A_v}(w)$ with zero diagonal. For each
infinite-dimensional affine space $S$ avoiding zero, the continuous
binary function $f_S$ has values
$$
f_S(x_v)=\sum_{w\in S}a(v,w),\qquad
f_S(y_v)=f_S(x_v)+1_S(v)
$$
in the two-element field. We use only these endpoint formulas and
Boolean combinations. A singleton cut is impossible in the proposed
[closed cover](two-core-affine.md#from-closed-pieces-to-cuts).

Identify labels with positive integers written in binary, with vector
addition given by exclusive or. Write $h(v)$ for the index of the
highest set bit, starting at zero. Form $W(v,w)$ by reading from low
to high, recording $R$ for a bit of $v$ alone and $C$ for a bit of
$w$ alone. Ignore equal bits and compress consecutive equal letters
to one. Thus for distinct labels the last letter is $R$ exactly
when $v>w$ in the integer order.

## The transition example

Here $a(v,w)$ is zero unless $h(w)<h(v)$, and otherwise counts $CR$
transitions modulo two. Take
$$
S=\{6,14\}+\operatorname{span}\{2^4,2^6,2^8,\ldots\},\qquad
T=\{3,5\}+\operatorname{span}\{2^5,2^7,2^9,\ldots\}.
$$
Each initial pair is an affine line. These two affine spaces are
disjoint, so the product $f_S f_T$ changes on a label of $S$ exactly
when its word meets $T$ oddly, and symmetrically for $T$.

All four initial comparisons in the direction from $S$ to $T$ give
the word $CR$. At label $6$ only $3$ passes the strict height test.
At $14$ both pass. In the reverse direction neither $3$ nor $5$ has
a qualifying initial label. Higher labels cannot contribute to these
four rows.

For a higher row of $S$, pair the columns of $T$ having the same high
bits. The word is unchanged within a pair since its initial part was
always $CR$ and the appended letters are the same. The height test
also gives the same answer for both. For higher rows of $T$ the same
argument starts with $RC$. Thus the cut is exactly $\{6\}$.

## A more general rule

Assume only that, when $h(v)>h(w)$,
$$
a(v,w)=g(h(v),h(w),W(v,w))
$$
for some binary function $g$. Entries above the row height may be
arbitrary subject to finiteness of the words. If tied heights always
give zero, **a singleton cut exists**.

In fact, even allowing arbitrary tied entries, the absence of nonempty
cuts on at most two labels implies the following. There are increasing indices $j_0,j_1,\ldots$
and a nonzero binary function $b$ on alternating words ending in $R$
such that on the affine space
$$
M=2^{j_0}+\operatorname{span}\{2^{j_n}:n\ge1\}
$$
the entire matrix is given, for $v>w$, by
$$
a(v,w)=b(W(v,w)),\qquad a(w,v)=0 .
$$
This includes ties of the highest coordinates. It is a necessary
condition only.

### Thinning the coordinates

First choose an infinite increasing list of coordinates, each new one
above every bit in every $A_v$ for labels supported on the earlier
coordinates. Only finitely many words are involved at each step.
Hence on the span of the list all entries with higher column than
row height vanish.

At step $n$, thin the remaining infinite list to an infinite subset
homogeneous on ordered pairs of distinct heights $i>j$ for the finite
vector of values $g(i,j,W)$ with $|W|\le 2n+1$ and last letter $R$.
For this elementary Ramsey step, repeatedly select one height and
keep an infinite tail on which its pair colour is fixed. Retain an
infinite subsequence of selected heights having the same fixed colour.
Take $j_n$ to be the first height of the thinned set and continue
on its tail. The homogeneous values agree with previous ones by
nesting, defining $b$ on all the stated words.

For $v,w\in M$ with $h(w)=j_n<h(v)$ the column has at most $n$ bits
that can contribute $C$, since the lowest bit is shared. Thus the
word has length at most $2n+1$, giving $a(v,w)=b(W(v,w))$.

If $b$ vanishes identically, partition the directions of $M$ into
two infinite lists. Take the two affine spaces through $2^{j_0}$
using these separate lists. All cross comparisons except the common
initial label have unequal heights, so all cross entries vanish.
Their product cut is the singleton consisting of that initial label.

### Ties of the highest coordinates

Suppose $v,w\in M$ have common highest bit $2^{j_n}$ and $v>w$.
Let $w'$ be $w$ with this bit removed, and $v'$ be $v$ with a fresh
higher bit of the list added. The shared lowest bit ensures $w'\ne0$.
All four comparisons from $\{v,v'\}$ to $\{w,w'\}$ give $W(v,w)$.
Indeed the only possible change is appending copies of its final $R$.
All except $(v,w)$ have strictly higher row height.

Extend the two pairs to disjoint infinite-dimensional affine spaces
$S,T$ by adding spans of disjoint infinite lists of still higher
directions. For a noninitial row, pair the opposite columns by their
added directions, just as in the example. If the columns have no
added directions, both are lower than the row. Otherwise they have
the same height, different from the row height. The comparison word
is the same within each pair. Hence the contributions cancel.

In the four initial rows the only possible cut labels of $f_S f_T$
are $v,w$. With $d=b(W(v,w))$, the respective cut bits are
$$
a(v,w)+d,\qquad a(w,v).
$$
If both bits are one this is a two-label cut. Thus excluding cuts on
one or two labels forces both claimed identities.

Finally every alternating word ending in $R$ occurs on a tied pair
in $M$. Use successive directions for its letters, putting each
bit only in the specified label, and then add a common higher bit.
If tied entries vanish, choose a word with $d=1$. The two displayed
bits are then one and zero, giving the promised singleton cut.

The integer order in the necessary condition is stronger than the
strict height test. For example a rule assigning a value from the
reduced word whenever $v>w$ can give nonzero entries on ties while
still using finite words. This argument does not handle all such
rules, and does not establish that the affine formulas apply to
arbitrary closed covers.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
