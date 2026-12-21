---
name: Private extension of the incidence space over antipodal sequences
construction:
  operator: private-extension
  args: [antipodal-incidence]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AntipodalIncidence.privateNonempty}
lean:
  type: TopologyByExample.PrivateExtension TopologyByExample.AntipodalIncidence.Space
  module: TopologyByExample.Spaces.AntipodalIncidence
forms:
  subject: the private extension of the incidence space over antipodal sequences
---
## Definition

Let $Y$ be the [incidence space over antipodal sequences](../antipodal-incidence/index.md).
Form its [private extension](../../operators/private-extension.md)
by adjoining two isolated leaves to every point of $Y$, including
the edges. At an original point use the basic neighbourhoods
of $Y$ enlarged by both leaves of every point they contain.

## Description

The [compact-open topology](compact-open-homeo-group.md) makes
the homeomorphisms a topological group. The
[finite orbit property](../antipodal-incidence/finitely-many-orbits.md)
[passes to the extension](../../theorems/private-extension-finitely-many-orbits.md),
as does [metacompactness](../../theorems/private-extension-metacompact.md)
of the [incidence space](../antipodal-incidence/metacompact.md).
