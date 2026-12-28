---
name: 'Character and local tests'
order: 11
status: lean
lean: TopologyByExample.PointwisePerm.Data.localCardinals
---
## Statement

The character, pseudocharacter and $\pi$-character of $G$ all
equal $|I|$.

## Proof

The [weight](global-cardinals.md) gives the upper bounds.
At the identity a family of fewer than $|I|$ neighbourhoods
uses fewer than $|I|$ inputs after shrinking to basic cylinders.
A transposition on two other points belongs to their intersection.
This proves the lower bound for pseudocharacter and hence character.

In a local $\pi$-base at the identity, shrink each member to a
nonempty cylinder. For any $x\in I$ one cylinder lies inside
$\{g:g(x)=x\}$. It must prescribe the value at $x$. Otherwise
composition on the right with a transposition of $x$ and a fresh
input preserves the prescribed values but changes the value at $x$.
Thus these finite prescriptions cover $I$. $\blacksquare$
