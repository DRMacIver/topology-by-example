---
property: path-connected
value: true
status: lean
lean: TopologyByExample.IdealPoint.Ranked.path
lean_proof: 'by have := h_path; exact TopologyByExample.IdealPoint.Ranked.path G'
when: [path]
---
Each function has countably many nonzero difference coordinates.
Join it to zero by paths in the individual coordinates, scheduling
their arrival at zero so that at each positive time just finitely
many coordinates remain active. This gives a
[path in the function space](../results/paths.md). $\blacksquare$
