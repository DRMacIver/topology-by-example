# Individual exclusions with at least one per cent estimated impact

The [ranking](targets.csv) freezes the 258 distinct candidates meeting
the cut on the joint scenario of the
[theorem-family screen](https://github.com/DRMacIver/topology-by-example/tree/3d25284a6/notes/theorem-families).
The score of a signed conjunction is the fraction of the remaining
sample that satisfies **all** its signs. A tilde negates a property.
For example, rank 1 asks whether every compactly coherent $k$-Menger
space is $\sigma$-compact. A proof would exclude 5,981 of the 53,232
remaining draws. A counterexample contributes no reduction.

## Method

Use the same 24 pools, minimal gaps, example exclusions and held-out
draws as the screen. Of 167,232 draws, 54,475 survive the batch and
the 104 preview clauses, and 53,232 also survive the two subsequent
proofs. Score every still eligible conjunction on those same draws.
Keep at least 533 hits, deduplicate by signed set and sort by decreasing
hits, breaking ties by the printed conjunction. A single counterexample
can cover several ranks. The estimates overlap and should not be added.
Close to the threshold, exact counting could change membership.

To reproduce, follow the linked screen's reproduction steps through
the mining step at commit 3d25284a6. From the directory containing
the resulting work/triples and work/families directories, run the
following command with the path to that checkout as the argument.

~~~sh
uv run python notes/one-percent/rank.py /path/to/screen-checkout
~~~

## Outcomes

The [resolutions](resolutions.csv) give one source for each of the 258
ranked conjunctions. For a witness, the evidence is the space identifier.
For an exclusion, it is the theorem identifier. The assumptions column
is empty for ZFC and otherwise gives the axiom literals used in the
check. The source links include pull requests still under review at the
time of the audit. The checks used their combined catalogue with
[main at b4d66956a](https://github.com/DRMacIver/topology-by-example/tree/b4d66956a1fd14652cf3bf6fdfe169134fb5f9fc).

| Assumptions | Witnesses | Exclusions |
| --- | ---: | ---: |
| ZFC alone | 214 | 2 |
| Diamond | 31 | 0 |
| Continuum hypothesis (CH) | 5 | 1 |
| Martin's axiom for $\sigma$-centred orders and failure of CH | 5 | 0 |
| **Total** | **255** | **3** |

We counted the 42 conditional answers as resolved for this experiment.
Each uses only the assumptions in its own row. Whether ZFC alone gives
the same answer is a separate question. For instance, rank 1 offered
a potential gain of 11.24%, but the diamond ladder fan witnesses that
conjunction under diamond.

Ranks 195 and 196 exclude the **same 673 draws** (1.26%). Every locally
injectively path connected space is locally path connected, so the
theorem for rank 196 also settles rank 195. Under CH, rank 147 excludes
847 draws on its own.

## Effect on the sample

The proofs also yielded implications outside the ranking. For each of
the seven direct implications below, count draws satisfying all the
hypotheses and falsifying the conclusion. The last column counts only
draws missed by every preceding implication.

| Assumptions | Implication | Individually | Additional |
| --- | --- | ---: | ---: |
| ZFC | [Compact with $G_\delta$ points implies cardinality at most $\mathfrak c$](https://github.com/DRMacIver/topology-by-example/pull/1341) | 1 | 1 |
| ZFC | [Locally path connected and weak Hausdorff implies locally arc connected](https://github.com/DRMacIver/topology-by-example/pull/1316) | 673 | 673 |
| ZFC | [No closed point implies countable extent](https://github.com/DRMacIver/topology-by-example/pull/1233) | 0 | 0 |
| ZFC | [$\sigma$-compact Scott spaces are hemicompact](https://github.com/DRMacIver/topology-by-example/pull/1276) | 359 | 359 |
| CH | [Compact with $G_\delta$ points implies sequentially compact](https://github.com/DRMacIver/topology-by-example/pull/1341) | 5 | 4 |
| CH | [Regular sequentially compact spaces of weight at most $\mathfrak c$ are pseudoradial](https://github.com/DRMacIver/topology-by-example/pull/1231) | 1 | 1 |
| CH | [Unique sequential limits and $G_\delta$ points imply coherence](https://github.com/DRMacIver/topology-by-example/pull/1341) | 847 | 799 |

Together the ZFC implications exclude **1,033 of 53,232 draws (1.94%)**.
Applying the three CH implications as well brings the union to
**1,837 draws (3.45%)**. Both calculations use the same frozen sample
without conditioning the draws on CH. These estimates measure direct
exclusions only. Measuring the exact change in the current upper bound
requires a fresh model count.

## Counterexamples

The [diamond ladder fan](../../content/spaces/ladder-fan/index.md)
witnesses ranks 1–7, 9–13, 16, 20–21, 33–34, 43, 66–67 and 229
under [diamond](../../content/axioms/diamond.md). It is Fréchet–Urysohn
and $k$-Rothberger, yet all compact subsets are countable and the
space is uncountable. This rules out the proposed implications as
ZFC theorems relative to the consistency of ZFC. It leaves open
whether ZFC alone supplies such a space.

Run the following command to check a witness against every signed
conjunction using the current catalogue. Supply any needed axiom
literals after the space identifier.

~~~sh
uv run python notes/one-percent/witness.py ladder-fan diamond
~~~

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
