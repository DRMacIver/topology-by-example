---
name: 'The local π-base at a listing of the alphabet'
order: 7
status: lean
lean: TopologyByExample.BranchBox.pi
---
## Statement

The $\pi$-character of $X_A$ is $\max\{\aleph_0,|A|\}$,
with the convention that it is infinite.

## Proof

The [character](characters.md) bounds the $\pi$-character
from above. For the converse, use a point $x$ listing all
pairs $(n,w)$ of a level and a word, with datum zero.
Inside each member of a local $\pi$-base at $x$ choose
a basic class. Its centre need not be $x$.

Fix a test $a\in A$. Some chosen class is contained in
the neighbourhood of $x$ testing $a$. Write $N,F$ for the
bound and tests defining this class. If $a\notin F$, choose
$n\ge N$ with $c_n(a)$ different from the words of all tests
in $F$. At the position listing $(n,c_n(a))$, the centre
must also have level $n$ and word $c_n(a)$. Replacing that
word by an impossible one leaves all tests in $F$ unchanged
but spoils the test for $a$, a contradiction. Thus the finite
lists of the chosen classes cover $A$. $\blacksquare$
