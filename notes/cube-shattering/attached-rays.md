# Signed triples witnessed by rays of compact complexes

We tested all $8\binom{20}{3}=9,120$ signed triples on the properties below.
The baseline is `5fac2c6ac`. A **gap** means that
[`pair_coverage`](../../src/topology_by_example/pair_coverage.py) found
neither a witness nor an exclusion, even conditionally. The count of gaps
there was 717. Another 63 triples had only conditional evidence.

## The spaces

Write $R(B)$ for the [ray with a copy of $B$ at each nonnegative integer](../../content/families/attached-rays/index.md).
We used the existing [binary icosahedral complex](../../content/spaces/poincare-homology-sphere-minus-open-ball/index.md)
$K$ and the [suspended projective plane](../../content/spaces/suspended-projective-plane/index.md)
$M$. Put $X=R(K)$, $P=R(M)$ and $W=R((K\vee K)\vee M)$.

The presentation $x^2=y^3=(xy^{-1})^5$ has an elementary check.
The exponent sums of $x^2y^{-3}$ and $y^3(xy^{-1})^{-5}$ are
$(2,-3)$ and $(-5,8)$. The determinant is $16-15=1$, so the cellular
boundary from degree two to degree one is an isomorphism.
With permutations composed from right to left, $x=(12)(34)$ and $y=(235)$
give $xy^{-1}=(12543)$, so all three powers are the identity and the
image is nontrivial. The common power $x^2=y^3$ is central and
$y^{-1}x$ is conjugate to $xy^{-1}$. This explains the alternative
word order in the presentation used for $K$. The formal proofs use the
verified acyclicity and fundamental group properties of $K$ directly.

Every finite list of loops stays below some height. Retraction to a
higher copy kills those loops and surjects on fundamental groups.
This proves failure of finite generation for $X$ and $W$ without needing
a free product computation. For $P$ and $W$, retractions distinguish
the order-two homology classes of the successive copies. In the other
direction, vanishing in any positive degree passes from an attachment
to its ray by [Mayer–Vietoris and compact support](../../content/theorems/ray-homology-vanishing.md).

The [product $Y=X\times S^3$](../../content/spaces/icosahedral-ray-cross-three-sphere/index.md)
has integral homology $\mathbb Z$ in degrees zero and three and zero
elsewhere. All 20 signs in the expected profile of $Y$ hold.
Of the 20 properties, only the five shown here vary across the seven
spaces. A plus sign means that the property holds.
The property count is out of 305 in the catalogue.
The last column counts gaps witnessed by each space separately, with overlaps.

| Space | $\chi=0$ | $\pi_1$ finitely generated | Total homology finitely generated | Homology torsion-free | $H_1=0$ | Properties determined | Gaps witnessed |
| --- | --- | --- | --- | --- | --- | ---: | ---: |
| $X$ | − | − | + | + | + | 298 | 30 |
| $Y$ | + | − | + | + | + | 291 | 45 |
| $X\times S^1$ | + | − | + | + | − | 291 | 29 |
| $P$ | − | + | − | − | + | 297 | 3 |
| $P\times S^3$ | + | + | − | − | + | 289 | 17 |
| $W$ | − | − | − | − | + | 298 | 20 |
| $W\times S^3$ | + | − | − | − | + | 291 | 45 |

## Which constructions help?

Projecting the 8,340 triples with unconditional witnesses at baseline onto pairs covers
all $4\binom{20}{2}=760$ signed pairs. For triples the seven spaces
together fill **64** distinct gaps. With the extra recipes
the gain is **221** of the 717 gaps (30.8%).
The [witness table](attached-ray-witnesses.csv) lists one unconditional
example for each improved triple. Its choice among overlapping witnesses
follows the order in the coverage calculation. The last column gives
all other matches among the seven named spaces.

| Evidence | Baseline | With seven spaces | With spaces and extra recipes |
| --- | ---: | ---: | ---: |
| Unconditional witness | 8,340 | 8,404 | 8,564 |
| Conditional witness only | 62 | 62 | 59 |
| Conditional witness and conditional exclusion | 1 | 1 | 1 |
| Gap | 717 | 653 | 496 |

Three further triples previously had witnesses only under the continuum
hypothesis. All three require a closed discrete subset of cardinality
$\mathfrak c$ and failure of finite generation of the fundamental group.
The sum of $W$ and the Michael line witnesses the triple in which
the compact-open homeomorphism group fails to be a topological group.
The product of $W\times S^3$ with the continuum power of the line
witnesses both the failure of countable $\pi$-character and the failure
of pseudoradiality. Including these three, **224** more triples have
unconditional witnesses.

The search tested 17,864 expressions. For each of the seven spaces it
tried the 83 unary operators and sums, products and wedges with one
unconditional named space for each of 823 distinct partial profiles on
the 20 properties. The representative was the shortest identifier,
breaking ties lexicographically. Two spaces with the same 20 signs
can behave differently under an operator, since transfer rules can use
other properties. The search therefore gives a lower bound on the
available witnesses. It selected an expression covering the most remaining
gaps at each step. The resulting 16 sums and 14 products were replayed
together with the earlier recipes, using all the transfer rules.

The largest contribution in the search came from
$(W\times S^3)\times\mathbb R^{[0,1]}$, which covers 38 further gaps.
The [continuum power of the line](../../content/spaces/reals-continuum-power/index.md)
is contractible, so multiplication by it preserves the homotopy type
while making the product nowhere locally compact. For a different example,
the disjoint sum of $X$ and
[real projective three-space with an interval attached](../../content/spaces/rp3-stick/index.md)
has finitely generated homology with torsion and a fundamental group that
fails finite generation at basepoints in $X$.

## Replaying the count

Run this from the repository root with the project's Python environment.
For the baseline use `5fac2c6ac`. For the seven spaces alone use `6ad487435`.
For the full result include the changes to the
[additional recipes](../pair-completion/recipes.txt). Each run also
uses the sparse study recipes. A tilde negates a property in the
expected profile of $Y$.

```python
from collections import Counter
from itertools import combinations, product
from pathlib import Path

from topology_by_example.content import load_content
from topology_by_example.pair_coverage import coverage

target = """
~abelian-homeomorphism-group coherent compact-open-homeo-group
countable-dimensional cozero-complemented euler-characteristic-zero
~finitely-generated-fundamental-group finitely-generated-homology
~pseudocompact pseudoradial t-d torsion-free-homology
~torsion-homeomorphism-group trivial-first-homology countable-pi-character
van-douwen-d-space ~closed-discrete-continuum weakly-lindelof
~countable-homeomorphism-group ~nowhere-locally-compact
""".split()
signs = {p.removeprefix("~"): not p.startswith("~") for p in target}
queries = [
    tuple(zip(group, values, strict=True))
    for group in combinations(sorted(signs), 3)
    for values in product((True, False), repeat=3)
]
content = load_content()
assert not content.problems
extra = Path("notes/pair-completion/recipes.txt").read_text().splitlines()
answers = coverage(content, extra=extra, queries=queries)
print(Counter(a.status for a in answers.values()))
print(sum(a.unresolved and all(signs[p] == v for p, v in q)
          for q, a in answers.items()))
```

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
