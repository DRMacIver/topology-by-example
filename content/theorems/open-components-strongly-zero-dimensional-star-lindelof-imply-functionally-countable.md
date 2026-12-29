---
name: Countable real images from open components and star selections
kind: implication
hypotheses: [open-components, strongly-zero-dimensional, star-lindelof]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.FunctionallyCountable.of_openComponents_starLindelof
---
## Statement

A [star-Lindelöf](../properties/star-lindelof.md)
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
space with [open components](../properties/open-components.md) is
[functionally countable](../properties/functionally-countable.md).

## Proof

Let $f$ be a continuous real function on the space. If $f$ took two
different values on the same component, their fibres would be
disjoint zero sets. A clopen set separating these fibres would
disconnect the component. Thus $f$ is constant on each component.

Since the components are open, $f$ is locally constant. It therefore
[has countable range](star-lindelof-locally-constant-countable-range.md).
$\blacksquare$
