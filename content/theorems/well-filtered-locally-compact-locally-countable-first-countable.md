---
name: 'Locally countable well-filtered locally compact spaces are first countable'
kind: implication
hypotheses: [locally-compact, well-filtered, locally-countable]
conclusion: first-countable
status: lean
lean: TopologyByExample.FilteredCharacter.first_of_locallyCountable
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[well-filtered](../properties/well-filtered.md)
[locally compact](../properties/locally-compact.md) space is
[first countable](../properties/first-countable.md).

## Proof

Take a countable open neighbourhood $D$ of $x$. Let $\uparrow x$
denote the intersection of all open neighbourhoods of $x$. We have
$$
\uparrow x=D\cap\bigcap_{y\in D\setminus\,\uparrow x}
             \bigl(X\setminus\overline{\{y\}}\bigr).
$$
Indeed, for each such $y$ an open neighbourhood of $x$ misses $y$
and therefore its closure. This proves the forward inclusion.
Conversely each point of $D\setminus\,\uparrow x$ is excluded by
its own term. Now $\uparrow x$ is $G_\delta$, so apply the
[saturation criterion](well-filtered-locally-compact-first-countable-criterion.md).
$\blacksquare$
