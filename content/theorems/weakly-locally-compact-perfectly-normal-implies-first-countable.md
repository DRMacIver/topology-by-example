---
name: Weakly locally compact perfectly normal spaces are first countable
kind: implication
hypotheses: [weakly-locally-compact, perfectly-normal]
conclusion: first-countable
status: lean
lean: TopologyByExample.firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[perfectly normal](../properties/perfectly-normal.md) space is
[first countable](../properties/first-countable.md).

## Proof

Let $X$ be weakly locally compact and perfectly normal. As in the proof that
[countably compact perfectly normal spaces are first countable](countably-compact-perfectly-normal-implies-first-countable.md),
$X$ is regular and the closure of each point is a $G_\delta$ set. Each point has a
compact neighbourhood $K$, and $K$ is countably compact: if a sequence in $K$
had no cluster point in $K$, each point of $K$ would have an open neighbourhood
containing the $n$-th term for only finitely many $n$; finitely many of these
neighbourhoods cover $K$, and then only finitely many $n$ remain, which is
impossible. By the theorem that
[a regular space whose point closures are $G_\delta$ sets and whose points have countably compact neighbourhoods is first countable](first-countable-criterion-regular.md),
$X$ is first countable. $\blacksquare$
