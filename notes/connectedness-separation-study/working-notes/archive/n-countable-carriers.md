# The countable carrier lookup and the sequential obstruction

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

The narrowly requested literature lookup found an exact countable Hausdorff carrier, but its first example cannot be a nonconstant continuous image of a connected first-countable space. The lookup is stopped here. The sequential obstruction below is a direct proof from an explicit recoding of the first construction; it is not stated as a theorem quoted from the paper.

## Checked primary source and definition

V. Tzannes, *Two countable, biconnected, not widely connected Hausdorff spaces*, International Journal of Mathematics and Mathematical Sciences 22 (1999), 251–258, DOI 10.1155/S016117129922251X.

Primary published PDF: https://www.maths.tcd.ie/EMIS/journals/HOA/IJMMS/Volume22_2/687091.pdf

Proposition 1 constructs a countable Hausdorff space T without a dispersion point; Proposition 2 gives a Urysohn almost regular example S. The construction uses a free ultrafilter, with no CH or MA hypothesis. Its partition-based definition on p.251 agrees with the repository definition; the equivalent arbitrary-disjoint-connected-subsets consequence is proved in `Theorems/BiconnectedObstructions.lean`. In addition, the proof of Corollary 1 on p.255 gives the stronger core-intersection property used in the double construction: any two nondegenerate connected subsets have intersection containing a member of the fixed free ultrafilter on the core N.

No first-countability or sequentiality claim is supplied for these examples. The second construction invokes an external Jones construction rather than spelling out its full neighborhood system. No conclusion about continuous Polish images into S is asserted here.

## A finite-word model for the first example

Let F be a free ultrafilter on the positive integers N. Take disjoint sets of core points N and finite words

    W=(N times N)^(<omega),

including the empty word. Write a word as ((r_1,i_1),...,(r_m,i_m)). The first coordinate is called its row coordinate.

For a word w and U in F, let B_U(w) consist of w and all its descendants whose newly appended row coordinates belong to U.

For a core point k and U in F, let B_U(k) contain k and exactly the nonempty words for which some position j satisfies

    r_j=k,    i_j in U,    and r_l in U for every l>j.

These neighborhood formulas give the first construction after identifying the initial distinguished point with the empty word, its isolated row-column points with words of length one, and each subsequently attached copy with the children of its attachment word. Every new point has a unique parent, while all copies of the core N are identified. The possible position j in the core formula records the stage at which that shared core first enters the ancestor chain. This is a direct unrolling of the recursive formulas (2.2)–(2.14), not an additional quotient or a different topology.

## No ordinary sequence follows a free ultrafilter

There is no numerical sequence n_j which is eventually in every member of F. If some number occurs infinitely often, its cofinite complement disproves that property. Otherwise choose a subsequence of distinct values and split it into its even and odd subsequences. The ultrafilter contains either the set of even-subsequence values or its complement; in either case infinitely many sequence terms lie outside that member.

## Every convergent sequence in T is eventually constant

First suppose x_j converges to a word w, and pass to a subsequence of terms different from w. The neighborhood B_N(w) forces those terms eventually to be strict descendants of w. Let r_j be the first newly appended row coordinate. For every U in F, eventual membership in B_U(w) implies r_j is eventually in U. This contradicts the preceding numerical lemma.

Now suppose x_j converges to a core point k, again with all terms different from k. Restrict the neighborhood base to U in F with k not in U; this is cofinal because F is free. Eventual membership in B_(N minus {k})(k) forces x_j eventually to be words having a row-k occurrence.

For each such word, inspect its LAST row-k occurrence and let c_j be the column coordinate at that occurrence. When k is not in U, no earlier row-k occurrence can witness membership in B_U(k), because a subsequent row k would violate the required membership of all later rows in U. Consequently

    x_j in B_U(k) implies c_j in U.

Convergence therefore makes c_j eventually belong to every member of F (replace an arbitrary member by its intersection with N minus {k}). Again the numerical lemma gives a contradiction.

Thus T is sequentially discrete. In particular it is not first countable and not sequential, since it is nontrivial and connected.

## Consequence for the proposed light resolution

Every continuous map from a connected first-countable space X to T is constant. If the fiber through x were not a neighborhood of x, a decreasing countable neighborhood base would give x_j->x with f(x_j) different from f(x). Continuity would produce a non-eventually-constant convergent sequence in T. Hence every fiber is open, and connectedness forces a single fiber.

The same conclusion holds when X is merely sequential: every fiber is sequentially open, hence open. In particular no nontrivial connected Polish space has T as a continuous image, irrespective of whether the map is quotient, light, or has closed fibers.

This excludes the explicitly analyzed countable carrier from the Polish resolution route. It is not a theorem about all countable Hausdorff biconnected carriers, and the Urysohn example S remains unexamined at the necessary neighborhood level.

This notebook was written by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
