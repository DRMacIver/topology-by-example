---
name: Extension by an asymmetric suspension
arity: 1
lean: 'TopologyByExample.CircleExtension.Space {arg1}'
notation: 'S_{\mathrm{asym}}({arg1}^{\triangledown}\sqcup\{\ast\})'
phrase: the extension by an asymmetric suspension of {arg1}
---
## Definition

Adjoin an excluded point $o$ to $X$ to form its
[open extension](open-extension.md) $X^{\triangledown}$.
Take the [disjoint sum](sum.md) of $X^{\triangledown}$ with a single
point $\ast$ and form the [asymmetric suspension](asymmetric-suspension.md)
of this sum. Thus the three new poles are $p,q_0,q_1$, with $q_0<q_1$
and $p$ incomparable with both. An open set meeting the poles contains
the entire sum and meets the poles in an upper set. An open set
missing the poles is just an open set of the sum.

## Notes

The original $X$ is an [open subspace](../theorems/circle-extension-subspace.md).
The extension has the [homotopy type of the pseudocircle](../theorems/circle-extension-euler.md)
and [preserves rigidity for nonempty spaces](../theorems/circle-extension-rigid.md).
