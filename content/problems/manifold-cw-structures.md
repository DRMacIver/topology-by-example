---
name: CW structures on topological manifolds
origin: here
status: open
literature_search: 'The survey by Friedl, Nagel, Orson and Powell asks the compact four-dimensional question and the compact question with boundary in higher dimensions. A search for subsequent results on CW structures on topological manifolds did not settle either general implication.'
properties: [cw-complex, topological-manifold, topological-manifold-with-boundary]
combinations:
  - [topological-manifold, ~cw-complex]
  - [topological-manifold-with-boundary, ~cw-complex]
references:
  - {source: friedl-nagel-orson-powell-2025, locator: "Theorem 3.13 and Questions 3.14–3.15, p. 22"}
---
## Statement

Must every [topological manifold](../properties/topological-manifold.md)
admit a [CW structure](../properties/cw-complex.md)? Does this also hold
for [manifolds with boundary](../properties/topological-manifold-with-boundary.md)?

## Discussion

The cells must give the topology of the manifold itself. A homotopy
equivalence with a CW-complex does not suffice.

In dimension three a compact manifold without boundary has a
[finite triangulation](../theorems/closed-three-manifold-triangulation.md)
and hence a [CW structure](../theorems/closed-three-manifold-cw.md).

The compact case still raises two questions. In dimension four one
can ask even about a closed manifold. In dimensions at least five a
closed manifold admits a finite CW structure, but the argument using
a mapping cylinder leaves the case of nonempty boundary.
