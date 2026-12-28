---
name: 'Only finitely many large interior components'
kind: general
concerns: {properties: [compact, connected, locally-connected, finite]}
status: lean
lean: TopologyByExample.finite_large_interior_components
---
## Statement

Let $K$ be a locally connected plane continuum with connected complement.
For every $\varepsilon>0$ only finitely many components of
$\operatorname{int}K$ have diameter at least $\varepsilon$.

## Proof

The boundary of each component is a [Jordan curve](full-interior-jordan-domains.md)
in $\partial K$. Indeed, no point of $\operatorname{int}K$ can be a
boundary point of one of its components, which are relatively clopen.
The diameter of a bounded domain equals that of its boundary.
A pair realising the diameter of its closure must have both points on
the boundary, since an interior endpoint could be moved farther away.

The boundary of $K$ is [finitely Suslinian](finitely-suslinian-boundary.md).
The component boundaries meet [at most once in pairs](interior-components-one-contact.md).
The [one-point contact bound](finitely-suslinian-contacts.md) gives the
required finiteness. $\blacksquare$
