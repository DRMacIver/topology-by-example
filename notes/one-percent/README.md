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
