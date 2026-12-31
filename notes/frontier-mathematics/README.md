# Examples, implications and working proofs

[Library guide](library.md) · [Arguments by subject](arguments/README.md) · [Index by property](properties.md) · [Longer arguments](studies/README.md) · [Saved Lean proofs](terms/README.md)

Which combinations of topological properties can occur together? Two useful outcomes of asking this question are a space that separates several properties at once and a theorem that rules out a whole family of combinations. The [library guide](library.md) links the results integrated into the project to their proofs. The rest of these notes preserve arguments from the investigation, including unsuccessful approaches and subsequent corrections.

## Starting points in the library

* **How large can a space be if it looks locally like the real line?** A [connected Hausdorff space with Euclidean half-space charts](../../content/theorems/connected-locally-euclidean-half-space-t2-implies-cardinality-at-most-c.md) has cardinality at most the continuum. Drop Hausdorffness and [bridge different one-sided intervals](../../content/spaces/dense-bridged-real-line/index.md). The resulting space looks locally like the real line and is separable, yet has cardinality $2^{\mathfrak c}$. [Bridges between many lines](../../content/spaces/huge-bridged-real-lines/index.md) give a path-connected example larger still.
* **What survives deletion of a point?** The [punctured $\Sigma$-product](../../content/spaces/punctured-sigma-cube/index.md) is locally path connected and pseudocompact, with countable strong fan tightness. Its [failure of countable paracompactness](../../content/spaces/punctured-sigma-cube/countably-paracompact.md) is a useful counterweight to those properties.
* **How much can homology say about the open sets?** A clopen set cannot separate points of a path component. With a clopen base, every open set is therefore a union of path components. The [degree-zero argument](../../content/theorems/zero-dimensional-finitely-generated-homology-implies-finitely-many-open-sets.md) gives a finite topology from finite generation, even without a separation assumption.
* **Do fixed points survive a symmetric square?** [A space of size ten](../../content/theorems/symmetric-square-fixed-point-property.md) has the fixed point property. Its symmetric square retracts onto a six-point space with a fixed-point-free self-map. Compare the [formal proof](../../lean/TopologyByExample/Theorems/SymmetricSquareFixedPoints.lean) with the [search for small examples](appendix/arguments/102.md#102-search). Only the search concerns minimality.

## Using the working proofs

The early investigation asked for spaces satisfying several properties and failing several others. Each short label refers to a particular argument. There may be more than one argument about the same space or obstruction. To start from a mathematical condition, use the [index by property](properties.md). To start from a construction, try the [subject guide](arguments/README.md).

| Material | What it can be used for |
| --- | --- |
| [840 short arguments](arguments/README.md) | Examples, obstructions, set-theoretic reductions and partial results. A proposed answer can be wrong. Follow the checks and related arguments. |
| [79 saved proof terms](terms/README.md) | Exact statements and Lean terms for 66 examples and 13 impossibility results. The [replay script](terms/replay.py) checks them against the compiled library. They do not enter the published catalogue. |
| [Longer investigations](studies/README.md) | More sustained attempts, often with weaker results or an extra set-theoretic hypothesis. Each begins with a review of what the argument supplies. |
| [Further arguments](appendix/README.md) | A separate collection of calculations, counterexamples and objections, including excursions into dynamics and geometry. The [illustrated accounts](appendix/illustrated/README.md) and [finite checks](appendix/checks/README.md) can be built separately. |

Three examples illustrate why the distinctions matter.

1. [O037](arguments/paths.md#o037) and [O042](arguments/dense.md#o042) have gaps in their original arguments. In each case a later proof supplies the required example. Compare the correction with the exact terms for [O037](terms/o034.md#o037) and [O042](terms/o034.md#o042).
2. For [F054](arguments/diagonal.md#f054), a short argument with a punctured closed neighbourhood dispenses with most of the hypotheses. The same obstruction can also be read off from two implications about countable networks and closed pseudocharacter.
3. The [Boolean group constructions](studies/boolean-group.md) separate what the matrix argument gives in ZFC from the stronger conclusion proposed under CH. For a geometric example, compare the [accumulating flaps](studies/interval-fibres.md) with the [further construction using strips](appendix/arguments/136.md#136-strips).

## Scope of the investigation

The search began by looking for missing examples and implications in the library. Six rounds supplied much of the mathematics in the [guide](library.md). Later attempts produced useful proofs even when the original combination of properties looked difficult. A missing implication can be an immediate consequence of a more general observation. Equally, failure to find an example in a short attempt says little about how hard it is to construct one. Giving a single problem sustained attention changed several conclusions.

The broader investigation eventually moved away from the project's questions about simultaneous properties of spaces. That is why its mathematics is in an appendix. No question set or difficulty ranking is maintained here. Nothing in the working notes establishes that a question is open in the literature. The [published articles](../../content/README.md) and their Lean declarations remain the reference for results in the project.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
