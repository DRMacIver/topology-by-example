---
name: 'Almost discrete spaces with open components are Alexandrov'
kind: implication
hypotheses: [almost-discrete, open-components]
conclusion: alexandrov
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.alexandrovDiscrete_of_openComponents
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space with [open components](../properties/open-components.md) is an [Alexandrov](../properties/alexandrov.md) space.

## Proof

Let $X$ be such a space, and let $p$ be its only point that is not isolated. Every set that does not contain $p$ is open, so every neighbourhood of $p$ is open and
closed. Let $M$ be the intersection of all neighbourhoods of $p$. The space $X$ is [Alexandrov if and only if $M$ is a neighbourhood of $p$](almost-discrete-least-neighbourhood.md).

The component $C$ of $p$ is connected and meets every neighbourhood of $p$, so it lies in each of these open and closed sets. Hence $C \subseteq M$. Since $C$ is open, $M$ is a neighbourhood of $p$. $\blacksquare$
