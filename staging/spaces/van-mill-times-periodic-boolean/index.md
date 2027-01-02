---
name: Product of van Mill’s Boolean group and the periodic Boolean group
aliases: []
construction:
  operator: product
  args: [van-mill-boolean-group, periodic-boolean-group]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.VanMill.Carrier × TopologyByExample.PeriodicBooleanGroup.Space"
  module: TopologyByExample.Spaces.PeriodicBooleanGroup.VanMillProduct
forms:
  subject: the product of van Mill’s Boolean group and the periodic Boolean group
references:
- {source: van-mill-1983-translations, locator: "Theorem 3.1"}
---
## Definition

Let $V$ be [van Mill's Boolean group](../van-mill-boolean-group/index.md) and $Z$ the
[periodic Boolean group](../periodic-boolean-group/index.md). The space is the product $V\times Z$.

The group $V$ is [connected](../van-mill-boolean-group/locally-connected.md), and $Z$ is [zero-dimensional](../periodic-boolean-group/zero-dimensional.md) and
[Hausdorff](../periodic-boolean-group/t2.md). So the connected components of the product are the sets
$V\times\{z\}$ with $z\in Z$.

## Description

The product is a topological group in which $x+x=0$ for all $x$, and
[every homeomorphism has finite order](torsion-homeomorphism-group.md). A homeomorphism permutes the components $V\times\{z\}$.
These
components have more than one point, and [strongly 2-homogeneous spaces that are not connected are totally
separated](../../theorems/strongly-2-homogeneous-not-connected-implies-totally-separated.md), so the product is
not strongly 2-homogeneous. Each of the two factors is strongly 2-homogeneous or has only translations as homeomorphisms:
the [periodic Boolean group](../periodic-boolean-group/index.md) is of the first kind and
[van Mill's Boolean group](../van-mill-boolean-group/results/translations.md) of the second.
