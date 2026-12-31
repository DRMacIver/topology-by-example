---
name: Under $\mathsf{MA}(\aleph_1)$, Čech-complete ccc radial spaces are separable
kind: implication
hypotheses: [cech-complete, countable-chain-condition, radial]
conclusion: separable
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.Independence.cech_radial_separable
---
## Statement

Assume [Martin's axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md).
Every [Čech-complete](../properties/cech-complete.md)
[radial](../properties/radial.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
is [separable](../properties/separable.md).

## Proof

Suppose otherwise. Use the construction in the
[countably tight case](ma-aleph-one-cech-complete-ccc-countably-tight-implies-separable.md),
writing $O$ for the open set having no nonempty separable open subset.
As in the [compact radial case](ma-aleph-one-compact-t2-ccc-radial-implies-separable.md),
there is a continuous map $f$ to a countable product of real lines
whose fibres have empty interior in $O$. The splitting argument there
needs only ccc and continuous real functions separating pairs of points,
which are available by complete regularity.

At each stage choose the countable sample outside all fibres meeting
earlier samples. Only countably many closed nowhere dense sets in $O$
are excluded, so this is possible by the
[Baire property](cech-complete-implies-completely-baire.md). The sample
union $D$ meets each fibre countably. The ultrafilter argument gives
$z\in\overline D$ outside the closure of every countable subset of $D$.

Then $z$ is in the closure of $D\setminus f^{-1}\{f(z)\}$. Take a
well-ordered net in this difference converging to $z$. For each member
of a countable local base at $f(z)$ choose an index after which the
images lie in that neighbourhood. The chosen indices have no common
upper bound, since the net avoids the fibre. Thus they are cofinal,
giving a countable subset of $D$ with $z$ in its closure. $\blacksquare$
