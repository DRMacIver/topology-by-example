---
name: 'Tightness and character'
order: 6
status: lean
lean: TopologyByExample.BranchBox.invariants
---
## Statement

With both cardinal functions taken to be infinite,
$t(X_A)=\chi(X_A)=\max\{\aleph_0,|A|\}$.

## Proof

There are only $\max\{\aleph_0,|A|\}$ pairs of a bound and
a finite list of tests. This bounds character and hence
tightness from above.

Index the positions by the pairs $(n,w)$ of a level and
a word. Let $p$ have level $n$, an impossible word at that
level and datum zero at $(n,w)$. Let $S$ consist of all
points at which only finitely many tests fail everywhere.

Every basic neighbourhood of $p$ with bound $N$ and tests $F$
meets $S$. Replace the impossible word at $(n,w)$ by $w$
whenever $n\ge N$ and $w$ matches none of $F$. A branch
$a\notin F$ differs from every member of $F$ in its word
at some common level $n\ge N$, so its own test succeeds at
$(n,c_n(a))$.

If $T\subseteq S$ and $p\in\overline T$, each test fails
everywhere at some member of $T$. Indeed the basic
neighbourhood of $p$ using that test already requires this.
The finite sets of omitted tests of members of $T$ therefore
cover $A$, giving the lower bound. $\blacksquare$
