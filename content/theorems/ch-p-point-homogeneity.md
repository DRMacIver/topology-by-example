---
name: P-point homogeneity under CH
kind: general
status: lean
axioms: [ch]
lean: TopologyByExample.StoneCechRemainder.exists_homeomorph_pPoints
references:
  - {source: van-mill-1986-puncture, locator: 'p. 82, reduction to the P-point case'}
concerns:
  spaces: [stone-cech-remainder]
---
## Statement

Assume the continuum hypothesis. If $p$ and $q$ are P-points of
$\mathbb N^*=\beta\mathbb N\setminus\mathbb N$, there is a homeomorphism
$h:\mathbb N^*\to\mathbb N^*$ with $h(p)=q$.
Here a point is a **P-point** when the intersection of every countable
family of its neighbourhoods is again a neighbourhood.

## Proof

Use the clopen back-and-forth construction from the
[Parovičenko characterization](parovicenko-characterization.md), preserving
one additional condition: each matched pair of clopens must agree on whether
it contains the distinguished point. At a countable stage, write the matched
families as $(A_i)$ and $(B_i)$. Their finite Boolean patterns agree, and the
membership pattern of $p$ in the $A_i$ equals that of $q$ in the $B_i$.

Suppose a new clopen $U$ is prescribed on the source side. The ordinary
extension step gives a target clopen $V$ that splits every old finite pattern
in the same way as $U$. It remains to arrange $p\in U$ if and only if
$q\in V$.

Consider first $p\in U$ and $q\notin V$. The set of points sharing all of
$q$'s old membership coordinates is a countable intersection of clopen
neighbourhoods of $q$. Since $q$ is a P-point, its intersection with the
complement of $V$ is a neighbourhood of $q$. There are no isolated points,
so choose another point $r$ in that neighbourhood. Choose a clopen
neighbourhood $D$ of $q$ contained in this common membership set and outside
$V$, with $r\notin D$, and replace $V$ by $V\cup D$.

Every finite pattern meeting $D$ is satisfied by $q$, hence by $p$ on the
source side; it already meets $U$. Thus no forbidden positive pattern has
been introduced. If adding $D$ removes a witness outside $V$, the point
$r$ supplies another outside witness with the same old coordinates. All
finite patterns are therefore preserved. When $p\notin U$ and $q\in V$,
apply the same argument to the complements. The reverse extension step
uses the P-point property of $p$.

Under CH, enumerate all clopens on each side in order type $\omega_1$.
At each stage the earlier correspondence is countable; take its union and
perform the two pointed extension steps. The union of the resulting
correspondences matches every clopen on both sides and preserves every
finite Boolean pattern. Compactness realizes the full matched membership
pattern of each point, and clopens distinguish points, giving a bijection.
Preimages of clopens are clopen, so this bijection is a homeomorphism.
The maintained distinguished-point condition makes its value at $p$ equal
to $q$.
$\blacksquare$
