---
name: 'A predecessor missed by a forward orbit'
kind: general
concerns: {properties: [], spaces: [quadratic-julia-graph]}
status: lean
lean: TopologyByExample.exists_preimage_notMem_orbit
---
## Statement

Let $f:X\to X$ be any map, $a\in X$ and $y$ a nonperiodic point
with two distinct preimages. Some preimage of $y$ is absent from the
forward orbit of $a$.

## Proof

If the orbit visited both preimages, one step after each visit it would
hit $y$. The positive difference of these two times would give a period
of $y$.

This supplies a regular backward orbit for the
[holomorphic sections of the Julia graph](../spaces/quadratic-julia-graph/results/sections.md). $\blacksquare$
