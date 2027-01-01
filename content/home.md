---
featured:
  - link: slices/connectedness-separation-covering.md
    title: Separation, connectedness, and covering
    blurb: Thirty central properties of general topology reduced by 104 exclusion theorems to 1,467 realisable combinations, 1,456 realised in ZFC and 11 under CH or a normal binary Souslin tree.
  - link: slices/compact-hausdorff.md
    title: Compact Hausdorff spaces
    blurb: Twenty-eight cardinal, convergence, hereditary, Banach-space, and Stone-duality properties of compacta; 438 of 598 candidate combinations are realised and 154 of the remaining 160 are conditionally ruled out.
  - link: slices/non-hausdorff-domain-theory.md
    title: Non-Hausdorff topology and domain theory
    blurb: Twenty-seven sobriety, order, compactness, duality and quasi-metric properties of $T_0$ spaces; 1,969 combinations are realised in ZFC, four more are independent of ZFC, and no others occur.
  - link: slices/polish-spaces.md
    title: Polish spaces
    blurb: Thirty-one connectedness, homogeneity, orderability, and dimension properties of separable completely metrizable spaces, spanning finite-dimensional manifolds to strongly infinite-dimensional compacta.
  - link: slices/homeomorphism-groups.md
    title: Homeomorphism groups
    blurb: Twenty-three properties of the autohomeomorphism group of a $T_0$ space, from rigidity and torsion to strong local homogeneity and countable dense homogeneity.
  - link: theorems/arhangelskii-first-countable-compact-t2-cardinality.md
    title: Arhangel'skiĭ's cardinality theorem
    blurb: Every first-countable compact Hausdorff space has cardinality at most $\mathfrak{c}$, proved by a transfinite closure chain of length $\omega_1$.
  - link: theorems/hofmann-mislove-theorem.md
    title: The Hofmann–Mislove theorem
    blurb: In any sober space, compact saturated subsets correspond order-reversingly to Scott-open filters of open sets.
  - link: spaces/pseudo-arc/index.md
    title: The pseudo-arc
    blurb: A nondegenerate, chainable, hereditarily indecomposable metric continuum that is nevertheless homogeneous and contains no arc.
  - link: spaces/vaughan-space/index.md
    title: A first countable, countably compact space that is not normal
    blurb: Vaughan's space is first countable, countably compact, regular and Hausdorff but not normal, with no axioms beyond ZFC; whether such a space can also be separable is open.
  - link: spaces/franklin-rajagopalan-space/first-countable.md
    title: A space whose first countability depends on set theory
    blurb: The Franklin–Rajagopalan space is first countable if the tower number $\mathfrak{t}$ equals $\aleph_1$ and not first countable otherwise, so ZFC does not decide whether it is first countable.
  - link: axioms/pfa.md
    title: The Proper Forcing Axiom
    blurb: A strong forcing axiom deciding large portions of the compact Hausdorff frontier, consistent relative to a supercompact cardinal and incompatible with the continuum hypothesis.
  - link: problems/nyikos-problem-1.md
    title: An open problem from the literature
    blurb: Is there, provably in ZFC, a separable, first countable, countably compact Hausdorff space that is not compact? Whether some combinations of properties occur depends on the answer.
---

"Topology by Example" is an experiment in LLM-assisted mathematics, gathering a large
body of theorems about and examples of topological spaces, mostly centred on what
combinations of topological properties can hold at once.

This sort of problem has a long-standing tradition in point-set topology, and Steen
and Seebach's *Counterexamples in Topology* is a classic of the genre and the original
inspiration for this site. [π-Base's topology database](https://topology.pi-base.org/theorems)
is another modern incarnation of this idea.

The big novelty of "Topology by Example" is the way it is structured and developed.
We build large tables of assignments, taking a set of preconditions (for example finite $T_0$
spaces, compact Hausdorff spaces, or Polish spaces) and a set of properties or cardinal functions
of interest, and trying to determine the full set of possible combinations given those conditions.
Typically most of the table is straightforward or requires only moderately clever reasoning,
leaving a hard core of remaining conjectures — a systematic way to surface genuinely new
[open problems](problems/index.md), and a foundation for interactive tools (such as the site's
first-order **Find & query** engine) that let mathematicians explore what is possible and discover
new research directions.

Our approach is built on a core formalisation in Lean (every formal theorem and example on the
site is checked by the Lean 4 kernel), and most of it has been produced by LLMs working under
human direction. Much of the work formalises existing literature, and we aim to credit it
accurately (please [file an issue or open a pull request](https://github.com/DRMacIver/topology-by-example)
if you spot a missing citation or a formalisation that does not faithfully match its source).
Some of it is novel discovery by LLMs — through both working through pre-existing open problems
and asking questions nobody bothered to ask before — with standalone, human-readable proofs of
flagship results published in the site's **Journal**.

If you want to contribute, you can browse or point an agent at the
[open problems](problems/index.md), audit formal statements or citations, or explore the
possibility space with **Find & query**. Suggestions, corrections, new features, and monographs
are all welcome.
