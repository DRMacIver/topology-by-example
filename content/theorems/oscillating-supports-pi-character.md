---
name: "Local π-character of the space of oscillating supports"
kind: general
concerns:
  spaces: [oscillating-supports]
  properties: [countable-pi-character, weight-at-most-c]
status: lean
lean: TopologyByExample.OscillatingSupports.localPiCharacter_eq
---
## Statement

Every point in the [space of oscillating supports](../spaces/oscillating-supports/index.md)
has local $\pi$-character $\mathfrak c$.

## Proof

Let $\mathcal B$ be a local $\pi$-base at $x$.
Each of its members [fixes only finitely many bits](oscillating-supports-free-columns.md)
at admitted labels. But for each rank-zero label $d$, the neighbourhood
$\{y:y(d)=x(d)\}$ contains some member of $\mathcal B$. All rank-zero
labels are admitted, so $\mathfrak c$ many labels must occur in the
union of these finite sets. It follows that $|\mathcal B|\ge\mathfrak c$.
The [weight bound](../spaces/oscillating-supports/weight-at-most-c.md)
gives the opposite inequality. $\blacksquare$
