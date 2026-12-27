---
name: 'A schedule and legal blocks under CH'
order: 1
status: lean
lean: TopologyByExample.DelayedRows.Construction.exists_of_ch
---
## Statement

Assume the [continuum hypothesis](../../../axioms/ch.md). There is a
[delayed row construction](../index.md).

## Proof

There are $\aleph_1$ requests, since
$\aleph_1^{\aleph_0}=\mathfrak c=\aleph_1$. Use a bijection between
$\omega_1$ and the product of the set of requests with $\omega_1$.
Then each request occurs unboundedly often. For the row labels,
enumerate the positions $(a,n)$ in order type $\omega_1$ and give
each a fresh label at least $a$. Let unused labels $i$ also refer to
entry zero of block $i$.

At stage $a$, suppose $I\subseteq a$ meets only finitely many
tuples of each earlier test. We can repeat a single row containing
$I$ in its support to obtain an admissible block. Indeed, for
each test registered at $b<a$ consider the earlier rows not
supported below $b$. There are countably many choices of a finite
set of these rows, prescribed words on them and a further word
for the proposed row. Visit every such request infinitely often.

Infinitely many tuples match the old words by the condition
maintained so far. Choose one missing $I$ and the finitely many
columns already assigned, then write the further word there.
Finally put ones on $I$ and zeros on all remaining columns.
The repeated block works even if the new row is exempt from
some tests. At limit stages each finite set of earlier rows has
already occurred together.

For tag zero take a block realising the requested support if
possible. For a positive tag the rows named in a candidate test
have already appeared, so we can choose an admissible block of
limits and its test if they exist. In all other cases the construction
with $I=\varnothing$ supplies a block. $\blacksquare$
