# Banach spaces and their products

The [library guide](library.md) lists imports and theorem names. The
[space results](../../content/spaces/real-power/results/frechet-spaces.md)
give the proof for the countable power of the real line. For applications,
the last four digits below refer to TBE-OP numbers in the
[problem catalogue](../open-problems-survey/catalogue.json). The
[solution records](../../data/open-problems/solutions/) link each
conclusion to its Lean declaration and any consistency certificate.

## What was missing

At `bc1c08a36` the continuous function library already had Miljutin's
theorem for uncountable compact metrizable domains. The space studies
included the weak Hilbert space, its weak-star description, and copies
of the Hilbert cube. Three gaps recurred in the applications.

* **Homeomorphisms and products.** The real sequence space represented
  the separable examples. The [Anderson–Kadec proof](parcels/anderson-kadec.md)
  now justifies that identification, and [Keller's theorem](../../content/spaces/hilbert-cube/results/compact-convex.md)
  identifies entire positive-radius weak Hilbert balls with the cube.
  [Shrinking](parcels/torunczyk.md) and [the Fréchet construction](parcels/frechet.md)
  give the arbitrary-density classification. Cartesian powers have a
  separate index invariant. [Coordinate maps](parcels/sequence-spaces.md)
  preserve extra structure for sequence spaces.
* **Linear versus topological comparison.** The problems about almost
  disjoint families require bounded linear equivalences. Equal weights
  suffice for homeomorphisms of the function spaces on infinite compacta.
  The [operator comparison](parcels/continuous-functions.md) exhibits
  positive finite powers with different linear types even when they
  are bi-Lipschitz equivalent and their duals are linearly isometric.
* **Weak topology, selections and group actions.** The catalogue used
  several tests for reflexivity. [These tests agree](parcels/reflexivity.md).
  The same weak compactness arguments can be reused in representations,
  where one must also check continuity, injectivity and the topology
  induced by the action.

## Applications by subject

| Subject | Catalogue conclusions |
| --- | --- |
| Function spaces | 2188 follows from the example for 0752. Both 3417 and 3418 have positive CH and negative Cohen model certificates. |
| Selections | 0945 and 2620 give the property C test. 3087, 3487 and 4057 give positive selection results. 1380, 2088, 2530, 2940, 2942, 4242 and the corrected 11742 have counterexamples. 0800 has a CH counterexample. 3352 reduces to 2089 by proving sufficiency. |
| Basic homogeneity | 2843 follows from Deklan Webster's proof of 2193 by comparing the two basis conventions. The power theorems also construct bases using Banach factors. |
| [Unitary actions](parcels/unitary.md) | 0165 holds with a closed subgroup and a continuous section. The construction on generators proves 0675, 1445 and 2298. Changing scalars identifies 1446 with 0876. |
| Other group representations | 0637 and 0836 are negative. 1148, 1974, 2404, 2745, 3270 and 4391 are positive. 1546, 1549, 1577, 1976, 2406 and 2407 have counterexamples. 2839 gives a precompactness test. |
| Sphere actions | Finite oscillation stability refutes 0875 as stated. A periodic sequence construction refutes 4949, recovering the case p = 4 of a theorem of Ibarlucía and Megrelishvili. The [rotation argument](parcels/rotation.md) relates 4950 to the reflexive rotation problem. |

The equivalences already recorded for 0227, 1671, 1878, 1879, 2092,
2621 and 3893 carry the corresponding conclusions. Existing awards on
the main branch, including parallel solutions of selection and sequence
space questions, are unchanged. The follow-up 11742 has its points
waived because the corrected formulation was admitted in this batch.

## Limits of the applications

* The theorem for free groups applies when every continuous metrizable
  image of the Tychonoff generating space is separable. The unrestricted
  statements 0876 and 1548 are left open.
* The negative side of 0800 is relative to CH. The proof does not decide
  the assertion in ZFC. The necessity direction in 2089 also remains.
* Finite oscillation stability in 0875 leaves the left-completion
  distortion question in 11741. The equivalence in 4950 leaves the
  rotation problem open.
* The classification assumes completeness. In the pre-Hilbert questions
  the image must lie in the given subspace. Enlarging it to the Hilbert
  completion loses that requirement.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
