---
name: D-space (van Douwen)
role: secondary
lean: TopologyByExample.VanDouwenDSpace (X)
lean_invariant: TopologyByExample.TargetSpaceClosures.vanDouwenDSpace_iff
references:
  - {source: tsaban-2026-d-space, locator: "Section 1", note: "definition, and the D-space problem"}
forms:
  adjective: D-space in the sense of van Douwen
  predicate: is a D-space in the sense of van Douwen
  negation: is not a D-space in the sense of van Douwen
  plural: are D-spaces in the sense of van Douwen
  plural_negation: are not D-spaces in the sense of van Douwen
---
## Definition

A *neighbourhood assignment* on a space $X$ is a map $N$ sending each point $x$ to an open set
$N(x)$ containing $x$. The space $X$ is a *D-space* if for every neighbourhood assignment $N$
there is a closed discrete subset $D \subseteq X$ with $\bigcup_{d \in D} N(d) = X$.

## Conventions

The term is unrelated to the $d$-spaces (monotone convergence spaces) of domain theory.
