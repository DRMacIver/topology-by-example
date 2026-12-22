---
name: CW-complex
aliases: [admits a CW-complex structure, cell complex]
role: secondary
cross_ids:
  pi-base: P000240
lean: TopologyByExample.CWComplexSpace X
lean_invariant: TopologyByExample.Homeomorph.cwComplexSpace_iff
forms:
  adjective: a CW-complex
  predicate: is a CW-complex
  negation: is not a CW-complex
  plural: are CW-complexes
  plural_negation: are not CW-complexes
---
## Definition

A space $X$ is a **CW-complex** if it is [Hausdorff](t2.md) and admits a
partition into pairwise disjoint *open cells* $\{e_\alpha\}$ of dimensions
$n_\alpha \ge 0$, each equipped with a continuous *characteristic map*
$\Phi_\alpha : D^{n_\alpha} \to X$ from the closed unit $n_\alpha$-ball such
that:

- each $\Phi_\alpha$ maps the open ball $\operatorname{int}(D^{n_\alpha})$
  homeomorphically onto $e_\alpha$;
- the boundary $\Phi_\alpha(\partial D^{n_\alpha})$ of every $n$-cell lies in
  a finite union of open cells of dimension strictly less than $n$
  (*closure-finiteness*);
- a subset $A \subseteq X$ is closed whenever $A \cap \Phi_\alpha(D^{n_\alpha})$
  is closed in $X$ for every cell $e_\alpha$ (*weak topology*).

Every CW-complex is [locally path connected](locally-path-connected.md) and
[locally connected](locally-connected.md); in particular, its connected
components coincide with its path components and are open.

## Motivation

CW-complexes are the standard class of spaces in algebraic topology, built inductively by attaching Euclidean balls along their boundaries so that homotopy and homology invariants can be computed cell by cell. From a point-set perspective, every CW-complex is [paracompact](paracompact.md), normal, and [locally path connected](locally-path-connected.md), yet infinite-dimensional or non-locally-finite CW-complexes need not be metrizable or even first-countable. They therefore provide a natural family of well-behaved geometric spaces that go beyond metric spaces.
