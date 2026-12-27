---
name: Extension by two isolated points
arity: 1
lean: TopologyByExample.TwoOpenPoints {arg1}
notation: 'E_2({arg1})'
phrase: the extension of {arg1} by two isolated points
---
## Definition

Form $E_2(X)$ by adjoining two isolated points $b_0,b_1$ to $X$.
The open sets are the subsets of $\{b_0,b_1\}$ and the sets
$V\cup\{b_0,b_1\}$ with $V$ open in $X$. Equivalently, require
an open trace on $X$ and require both added points whenever the
trace is nonempty. These two conditions are preserved by unions
and finite intersections.

## Notes

The original space is a closed subspace and
[the added pair is dense](../theorems/two-open-points-separable.md).
For a discrete two-point input one obtains the
[pseudocircle](../spaces/pseudocircle/index.md).
More generally, a clopen separation allows a
[retraction onto a pseudocircle](../theorems/two-open-points-pseudocircle.md).
In particular, starting with any nondiscrete totally separated
P-space gives a separable [P-space](../theorems/two-open-points-p-space.md)
which is [not semilocally contractible](../theorems/two-open-points-semilocal.md).
