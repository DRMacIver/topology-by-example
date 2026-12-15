# SAT-sampling batch 1: triage of the ledger

Machine-readable version: `triage.yaml` (every entry, with its ledger id). The comparison is against the published content (`content/`, no staged theory; `staging/` holds no spaces and no extra theorems): a ledger literal is *missing* when the derived row of the recorded space, or the evaluation of the operator expression, has no value for it, and a *conflict* when it has the opposite value. Helper scripts are under `work/sat-sampling/` (untracked).

## Counts

- Ledger: 258 entries (93 theorems, 113 spaces, 52 open).
- Spaces (113): 20 are recorded spaces, 53 are operator expressions over recorded spaces (3 of these, K#8, L#8 and N#22, need an argument that is itself new), 40 are new; the new ones are 40 distinct constructions (no space is reached twice).
- Of the 70 recorded or constructed entries that could be evaluated, 24 are fully derived already (every ledger literal follows from our theorems) and 46 have at least one missing literal.
- Conflicts between a ledger literal and a derived value: 0.
- Theorems (93): 57 distinct statements to record, 31 corollaries that need no record (recorded implications chain to them from the statements), 5 already recorded or derived by recorded theorems, and 1 duplicate pair (C-dieudonne-realcompact#3 = D-generalized-metric#1; counted among the corollaries).

## Conflicts

None. Two ledger notes use the words "closed extension" for what the repository calls the *open extension* (the new point lies only in the whole space), so they were compared against the open extension, where every literal matches or is missing and none conflicts. For N#7 the closed-extension reading would contradict the ledger (compact, countably compact, sequentially compact, omega-bounded and sigma-locally compact would be derived false); for J#7 it only derives fewer values.
- `R2-N-tightness-networks#7`: "closed extension of the countable ultrafilter space" = `open-extension(free-ultrafilter-topology)`.
- `R2-J-locally-relatively-compact#7`: "closed extension of the rationals" = `rationals-open-extension` (the note also cites `rationals-closed-extension`).
The wording in those two result files should be corrected when they are formalised (the other "closed extension" entries, B#5 and E#8, and the "open extension" entry Q#6 use the repository convention).

## Missing (operator, property) pairs

Counted over the operator-expression entries only, by the outermost operator, one per missing ledger literal. Some of these reflect a value of an argument space that is itself unsettled rather than a missing transfer theorem; the transfer theorems to add are the ones where the argument values are known.

| count | operator | missing literal |
|---|---|---|
| 3 | product | pseudonormal |
| 3 | product | sigma-locally-finite-k-network |
| 3 | product | semimetrizable |
| 3 | wedge | has-isolated-point |
| 3 | wedge | simply-connected |
| 2 | product | limit-point-compact |
| 2 | wedge | contractible |
| 2 | product | gdelta-diagonal |
| 1 | uniform-cone | markov-menger |
| 1 | uniform-cone | menger |
| 1 | uniform-cone | sigma-relatively-compact |
| 1 | closed-extension | markov-menger |
| 1 | closed-extension | markov-rothberger |
| 1 | closed-extension | menger |
| 1 | closed-extension | rothberger |
| 1 | closed-extension | sigma-relatively-compact |
| 1 | closed-extension | strategically-rothberger |
| 1 | product | markov-menger |
| 1 | product | sigma-relatively-compact |
| 1 | product | k2-hausdorff |
| 1 | product | weak-hausdorff |
| 1 | sum | k2-hausdorff |
| 1 | sum | weak-hausdorff |
| 1 | sum | locally-orderable |
| 1 | sum | moore-space |
| 1 | sum | open-path-components |
| 1 | wedge | acyclic |
| 1 | wedge | aspherical |
| 1 | wedge | baire |
| 1 | product | developable |
| 1 | product | symmetrizable |
| 1 | sum | developable |
| 1 | sum | sigma-locally-finite-k-network |
| 1 | product | cgwh |
| 1 | one-point-compactification | k1-hausdorff |
| 1 | one-point-compactification | k2-hausdorff |
| 1 | one-point-compactification | locally-arc-connected |
| 1 | one-point-compactification | locally-embedded-arc-connected |
| 1 | one-point-compactification | locally-path-connected |
| 1 | product | quasi-sober |
| 1 | sum | hereditarily-collectionwise-normal |
| 1 | sum | k-omega-1-space |
| 1 | sum | k1-space |
| 1 | open-extension | countable-pi-weight |
| 1 | open-extension | sigma-locally-finite-k-network |
| 1 | cofinite-point | k2-hausdorff |
| 1 | cofinite-point | weak-hausdorff |

Totals by operator: product 21, wedge 11, sum 10, closed-extension 6, one-point-compactification 5, uniform-cone 3, open-extension 2, cofinite-point 2.

## Recorded spaces and their missing values

| ledger id | space | matched | missing |
|---|---|---|---|
| B-core-compact#6 | `hofmann-lawson-space` | 8 of 12 | `~locally-relatively-compact`, `menger`, `~sigma-compact`, `~weakly-locally-compact` |
| G-lpc-gdelta#9 | `knaster-kuratowski-fan` | 5 of 7 | `strongly-paracompact`, `~ultraparacompact` |
| G-lpc-gdelta#10 | `sorgenfrey-line` | 3 of 4 | `~linearly-orderable` |
| G-lpc-gdelta#11 | `circle` | 4 of 5 | `~go-space` |
| F-compact-open-basis#15 | `double-ultrafilter` | 3 of 7 | `~cgwh`, `compact-open-basis`, `~k2-hausdorff`, `~weak-hausdorff` |
| C-dieudonne-realcompact#4 | `omega-one` | 4 of 9 | `collectionwise-normal`, `~dieudonne-complete`, `hereditarily-collectionwise-normal`, `monotonically-normal`, `shrinking` |
| C-dieudonne-realcompact#8 | `niemytzki-plane` | 3 of 8 | `hereditarily-realcompact`, `~meta-lindelof`, `~para-lindelof`, `submetacompact`, `subparacompact` |
| C-dieudonne-realcompact#9 | `bing-example-g` | 2 of 3 | `shrinking` |
| D-generalized-metric#8 | `butterfly-space` | 23 of 29 | `~aleph-space`, `~embeds-in-w-group`, `monotonically-normal`, `semimetrizable`, `~sigma-locally-finite-k-network`, `symmetrizable` |
| D-generalized-metric#9 | `sorgenfrey-line` | 6 of 9 | `~embeds-in-w-group`, `monotonically-normal`, `~symmetrizable` |
| D-generalized-metric#10 | `michael-line` | 2 of 4 | `monotonically-normal`, `~symmetrizable` |
| H-homotopy#3 | `warsaw-circle` | 3 of 9 | `acyclic`, `aspherical`, `finitely-generated-homology`, `rationally-acyclic`, `torsion-free-homology`, `~weakly-locally-contractible` |
| H-homotopy#4 | `circle` | 3 of 4 | `weakly-locally-contractible` |
| H-homotopy#9 | `closed-topologists-sine-curve` | 1 of 5 | `finitely-generated-homology`, `~open-path-components`, `torsion-free-homology`, `trivial-first-homology` |
| R2-K-locally-metrizable#2 | `omega-one` | 1 of 6 | `~developable`, `~locally-one-euclidean`, `~semimetrizable`, `~symmetrizable`, `weakly-infinite-dimensional` |
| R2-M-strongly-connected#4 | `left-ray-omega-one` | 4 of 10 | `collectionwise-normal`, `hereditarily-collectionwise-normal`, `~k-omega-1-space`, `~shrinking`, `strongly-collectionwise-normal`, `ultranormal` |
| R2-M-strongly-connected#11 | `pol-space` | 1 of 2 | `hereditarily-realcompact` |
| R2-M-strongly-connected#12 | `discrete-reals-closed-extension` | 1 of 2 | `~submetacompact` |
| R2-N-tightness-networks#18 | `uniform-cone-cocountable-reals` | 1 of 4 | `~countable-tightness`, `embedded-arc-connected`, `hereditarily-lindelof` |
| R2-P-k2h-compact-open#2 | `double-ultrafilter` | 5 of 8 | `compact-open-basis`, `~k2-hausdorff`, `~weak-hausdorff` |

## Operator expressions

| ledger id | expression | matched | missing |
|---|---|---|---|
| A-cech-hemicompact#7 | `product(rationals, indiscrete-pair)` | 18 of 18 | none |
| E-menger#7 | `uniform-cone(fortissimo-uncountable)` | 7 of 10 | `~markov-menger`, `menger`, `~sigma-relatively-compact` |
| E-menger#8 | `closed-extension(fortissimo-uncountable)` | 11 of 17 | `~markov-menger`, `~markov-rothberger`, `menger`, `rothberger`, `~sigma-relatively-compact`, `strategically-rothberger` |
| E-menger#9 | `product(fortissimo-uncountable, rationals)` | 6 of 8 | `~markov-menger`, `~sigma-relatively-compact` |
| E-menger#11 | `sum(countable-successor-ordinal, sierpinski-space)` | 8 of 8 | none |
| B-core-compact#5 | `closed-extension(coded-cylinder-space)` | 16 of 16 | none |
| B-core-compact#7 | `product(cofinite-naturals, real-line)` | 11 of 11 | none |
| G-lpc-gdelta#0 | `product(indiscrete-pair, niemytzki-plane)` | 11 of 14 | `limit-point-compact`, `~pseudonormal`, `~sigma-locally-finite-k-network` |
| G-lpc-gdelta#1 | `product(indiscrete-pair, arens-fort-space)` | 9 of 10 | `limit-point-compact` |
| G-lpc-gdelta#2 | `product(indiscrete-pair, stone-cech-naturals)` | 3 of 3 | none |
| G-lpc-gdelta#5 | `product(stone-cech-naturals, discrete-naturals)` | 10 of 10 | none |
| F-compact-open-basis#12 | `product(cofinite-naturals, cantor-set)` | 6 of 6 | none |
| F-compact-open-basis#13 | `sum(stone-cech-naturals, sum(discrete-naturals, deleted-tychonoff-plank))` | 5 of 5 | none |
| F-compact-open-basis#16 | `product(reals-cocountable-point, rationals)` | 1 of 3 | `k2-hausdorff`, `~weak-hausdorff` |
| F-compact-open-basis#17 | `sum(reals-cocountable-point, discrete-reals)` | 1 of 3 | `k2-hausdorff`, `~weak-hausdorff` |
| C-dieudonne-realcompact#14 | `product(rationals, indiscrete-pair)` | 8 of 8 | none |
| C-dieudonne-realcompact#15 | `sum(mad-psi-space, plane)` | 2 of 4 | `~locally-orderable`, `moore-space` |
| D-generalized-metric#12 | `product(butterfly-space, rationals)` | 5 of 7 | `semimetrizable`, `~sigma-locally-finite-k-network` |
| D-generalized-metric#13 | `product(butterfly-space, discrete-supercontinuum)` | 3 of 5 | `semimetrizable`, `~sigma-locally-finite-k-network` |
| H-homotopy#5 | `sum(real-projective-plane, arens-fort-space)` | 9 of 10 | `~open-path-components` |
| H-homotopy#14 | `wedge(real-line, sierpinski-space)` | 4 of 7 | `contractible`, `has-isolated-point`, `simply-connected` |
| H-homotopy#15 | `wedge(sphere, sierpinski-space)` | 3 of 7 | `~acyclic`, `~aspherical`, `has-isolated-point`, `simply-connected` |
| H-homotopy#16 | `wedge(real-direct-sum, sierpinski-space)` | 2 of 6 | `~baire`, `contractible`, `has-isolated-point`, `simply-connected` |
| H-homotopy#17 | `product(sphere, particular-point-finite)` | 5 of 6 | `~pseudonormal` |
| H-homotopy#18 | `sum(closed-square, carvalho-rodrigues-dowker-p-space)` | 7 of 7 | none |
| R2-J-locally-relatively-compact#7 | `product(diagonal-sequence-line, rationals-open-extension)` | 11 of 11 | none |
| R2-J-locally-relatively-compact#9 | `product(cofinite-naturals, discrete-reals)` | 12 of 12 | none |
| R2-J-locally-relatively-compact#10 | `sum(particular-point-countable, one-point-space)` | 13 of 13 | none |
| R2-Q-core-compact-normal#6 | `open-extension(coded-cylinder-space)` | 13 of 13 | none |
| R2-K-locally-metrizable#6 | `product(rationals, omega-one)` | 6 of 9 | `~developable`, `~semimetrizable`, `~symmetrizable` |
| R2-K-locally-metrizable#8 | `product(line-with-doubled-rationals, indiscrete-pair)` | not evaluated | argument(s) not recorded: line-with-doubled-rationals |
| R2-K-locally-metrizable#16 | `sum(niemytzki-plane, discrete-supercontinuum)` | 1 of 3 | `developable`, `~sigma-locally-finite-k-network` |
| R2-L-weak-separation#2 | `product(two-limit-lattice, omega-one-plus-one)` | 5 of 6 | `~gdelta-diagonal` |
| R2-L-weak-separation#3 | `product(converging-sequence-non-hausdorff, omega-one-plus-one)` | 3 of 4 | `~gdelta-diagonal` |
| R2-L-weak-separation#4 | `product(converging-sequence-non-hausdorff, arens-fort-space)` | 2 of 3 | `~cgwh` |
| R2-L-weak-separation#5 | `product(converging-sequence-non-hausdorff, rationals)` | 3 of 3 | none |
| R2-L-weak-separation#6 | `product(converging-sequence-non-hausdorff, discrete-supercontinuum)` | 3 of 3 | none |
| R2-L-weak-separation#8 | `one-point-compactification(product(l2, cocountable-hedgehog-omega-one))` | not evaluated | argument(s) not recorded: l2 (norm topology; real-power by Anderson-Kadec), cocountable-hedgehog-omega-one |
| R2-L-weak-separation#9 | `one-point-compactification(real-power)` | 5 of 10 | `~k1-hausdorff`, `k2-hausdorff`, `locally-arc-connected`, `locally-embedded-arc-connected`, `locally-path-connected` |
| R2-L-weak-separation#15 | `product(arens-space, indiscrete-pair)` | 3 of 3 | none |
| R2-L-weak-separation#16 | `product(baire-space, indiscrete-pair)` | 5 of 5 | none |
| R2-L-weak-separation#17 | `product(real-projective-plane, indiscrete-pair)` | 4 of 5 | `quasi-sober` |
| R2-L-weak-separation#18 | `product(cofinite-reals, indiscrete-reals)` | 8 of 9 | `pseudonormal` |
| R2-L-weak-separation#21 | `product(cofinite-naturals, indiscrete-pair)` | 3 of 3 | none |
| R2-M-strongly-connected#7 | `sum(sierpinski-space, sum(indiscrete-pair, arens-fort-space))` | 8 of 11 | `hereditarily-collectionwise-normal`, `~k-omega-1-space`, `~k1-space` |
| R2-M-strongly-connected#9 | `sum(sierpinski-space, stone-cech-naturals)` | 5 of 5 | none |
| R2-N-tightness-networks#7 | `open-extension(free-ultrafilter-topology)` | 8 of 10 | `~countable-pi-weight`, `sigma-locally-finite-k-network` |
| R2-N-tightness-networks#15 | `product(countable-branch-space, closed-ordinal-c-plus)` | 7 of 7 | none |
| R2-N-tightness-networks#17 | `sum(omega-one-plus-one, discrete-naturals)` | 6 of 6 | none |
| R2-N-tightness-networks#22 | `product(infinite-real-projective-space, indiscrete-supercontinuum)` | not evaluated | argument(s) not recorded: infinite-real-projective-space |
| R2-N-tightness-networks#24 | `product(sphere, real-power)` | 7 of 7 | none |
| R2-N-tightness-networks#25 | `sum(circle, sum(real-projective-plane, arens-fort-space))` | 4 of 4 | none |
| R2-P-k2h-compact-open#3 | `cofinite-point(cocountable-reals)` | 4 of 6 | `k2-hausdorff`, `~weak-hausdorff` |

Arguments that are not recorded, needed by constructions above: `line-with-doubled-rationals` (K#8), `infinite-real-projective-space` (N#22), `l2` (norm topology; recorded `real-power` stands in for it by Anderson-Kadec, no record) and `cocountable-hedgehog-omega-one` (L#8, L#9). The discrete space of size 2^c is `discrete-supercontinuum` and the indiscrete space of size 2^c is `indiscrete-supercontinuum`, both recorded; `indiscrete-pair` and `discrete-reals` are the families of indiscrete spaces with at least two points and uncountable discrete spaces. J#9 (discrete space of size aleph_1) and F#17 use `discrete-reals`, and P#3 uses the cocountable family `cocountable-reals`; the compared literals do not depend on the cardinality.

## New constructions

| name | ledger id | description | defined in |
|---|---|---|---|
| `countable-wedge-omega-one-plus-one` | A-cech-hemicompact#6 | Countable wedge of copies of [0, omega_1] glued at omega_1 (quotient of omega x [0, omega_1] collapsing omega x {omega_1}); `wedge` is binary, so not an operator expression. | A "Settled lines" 5b (line 109) (results file named by the ledger id) |
| `menger-non-sigma-compact-real-set-size-d` | E-menger#4 | A Menger, non-sigma-compact set of reals of cardinality d (ZFC), the set whose existence is the recorded theorem menger-not-hurewicz-real-example; no space record yet. (special-luzin-set also works under CH.) | E "menger + not-strategically-menger: space (ZFC)" (line 123) (results file named by the ledger id) |
| `fortissimo-two-to-c` | E-menger#10 | Fortissimo space on a set of cardinality 2^c (a further member of the fortissimo-spaces family; recorded members fortissimo-aleph-one / fortissimo-aleph-two give it under not-CH / CH respectively, but the ledger needs cardinality-c false in ZFC). | E "rothberger + not-cardinality-c" (line 209) (results file named by the ledger id) |
| `scott-power-set-omega-one` | F-compact-open-basis#10 | The power set of omega_1 with the Scott topology of inclusion (recorded power-nat-scott is P(omega); omega-one-succ-scott is omega_1+1). | F section A, "Space A5" (line 46) (results file named by the ledger id) |
| `cantor-set-cofinite-arcs-x2` | F-compact-open-basis#11 | Cantor set with a cofinite-topology arc of size c attached across each dyadic gap (called X2 in the note). | F section B, "Space B1" (line 65) (results file named by the ledger id) |
| `stone-cech-naturals-cofinite-arcs-x4` | F-compact-open-basis#14 | beta N with a cofinite arc of size c attached between every pair of points (X4 in the note). | F section C, "Space C2" (line 113) (results file named by the ledger id) |
| `omega-times-omega-one-plus-infinity-point` | D-generalized-metric#11 | Y = (omega x omega_1) with one point (omega, infinity) added: the subspace of (omega+1) x A(omega_1), A(omega_1) the one-point compactification of the discrete omega_1. | D section 5 (F5, line 141) (results file named by the ledger id) |
| `countable-wedge-real-projective-planes` | H-homotopy#1 | Countable CW wedge of real projective planes (W_infty). | H section 2 (line 40) (results file named by the ledger id) |
| `wedge-two-acyclic-icosahedral-complexes` | H-homotopy#2 | Wedge K v K of two copies of an acyclic 2-complex whose pi_1 is the binary icosahedral group (punctured Poincare sphere model). | H section 3 (line 55) (results file named by the ledger id) |
| `mccord-six-point-two-sphere` | H-homotopy#6 | McCord's 6-point finite model of S^2 (iterated non-Hausdorff suspension of S^0). | H section 7 (line 144) (results file named by the ledger id) |
| `sum-of-euclidean-spaces` | H-homotopy#10 | Disjoint sum of R^n over all n >= 1 (a countable sum; `sum` is binary). | H section 10 (line 189) (results file named by the ledger id) |
| `arrow-point-real-line` | H-homotopy#13 | R with two extra points c+ and c- having one-sided neighbourhoods (retracts by a homotopy onto R). | H section 13 (line 239) (results file named by the ledger id) |
| `sequence-line-preimage-in-beta-d` | R2-J-locally-relatively-compact#6 | Space E: the preimage of the diagonal sequence line under the extension beta D -> one-point compactification of D (open in beta D, perfect onto the line). | J "Space E" (line 117) (results file named by the ledger id) |
| `khalimsky-omega-one-open` | R2-J-locally-relatively-compact#8 | Khalimsky topology on omega_1 (open subspace omega_1 of khalimsky-omega-one, which is omega_1 + 1). | J "Space KL" (line 192) (results file named by the ledger id) |
| `levelled-finite-set-hull-coded-cylinder` | R2-Q-core-compact-normal#0 | Levelled finite-set hull X(H) of the coded cylinder space H: points H x (0,1) plus z_{G,t} (G finite nonempty, t in (0,1)). | Q "S1" (line 25) (results file named by the ledger id) |
| `line-with-doubled-rationals` | R2-K-locally-metrizable#0 | X_Q = R + Q': the real line with each rational doubled (a subspace of everywhere-doubled-line). | K section 1 (line 51) (results file named by the ledger id) |
| `rational-k-topology` | R2-K-locally-metrizable#1 | R_Q: the real line with the Euclidean opens minus sets of rationals (k-topology with Q in place of {1/n}). | K section 2 (line 128) (results file named by the ledger id) |
| `omega-one-doubled-limits` | R2-K-locally-metrizable#7 | omega_1 with every countable limit ordinal omega-fold doubled (doubled points have punctured interval neighbourhoods). | K section 5(a) (line 261) (results file named by the ledger id) |
| `infinite-simplex-weak-topology-a-infinity` | R2-I-arcs-rothberger#2 | A_infinity: the infinite simplex (weak topology) in which every neighbourhood of the n-th vertex contains all but finitely many points of the previous face. | I section 1 (line 59) (results file named by the ledger id) |
| `hilbert-space-countable-complement-topology` | R2-I-arcs-rothberger#8 | X_l: the Hilbert space l^2 whose nonempty open sets are the norm-open sets with countable complement. | I section 2 (line 149) (results file named by the ledger id) |
| `interval-with-absorbing-tails-xq` | R2-I-arcs-rothberger#9 | X_q: [-1,1] where each m_n = 2*3^-n absorbs a right tail (p_n, p_n + delta) at p_n = 3^-n. | I section 6 (line 178) (results file named by the ledger id) |
| `circle-half-plane-cluster-sequence` | R2-I-arcs-rothberger#10 | Y_D(S^1): the circle wedge a half-plane, with a closed discrete sequence D in the half-plane carrying the cofinite cluster condition. | I "The spaces Y_D(G) and Y_{D,z}(G)" (line 230) (results file named by the ledger id) |
| `circle-line-half-plane-cluster-sequence` | R2-I-arcs-rothberger#11 | Y_D(G_infinity): as Y_D(S^1) with the circle replaced by the line with a circle tangent at every integer. | I (line 230) (results file named by the ledger id) |
| `circle-half-plane-cluster-sequence-with-segment-point` | R2-I-arcs-rothberger#12 | Y_{D,z}(S^1): Y_D(S^1) with a point z of the half-plane whose neighbourhoods contain all but finitely many points of a boundary segment B. | I (line 230) (results file named by the ledger id) |
| `two-ended-quadrant` | R2-L-weak-separation#0 | Q: the quadrant [0,inf)^2 with two ends c (x -> inf) and r (y -> inf). | L "Q" (line 60) (results file named by the ledger id) |
| `walled-two-ended-quadrant` | R2-L-weak-separation#1 | W: the walled quadrant (ends c and r whose neighbourhoods avoid thick vertical, resp. horizontal, walls). | L "W" (line 102) (results file named by the ledger id) |
| `spine-of-two-ended-quadrants` | R2-L-weak-separation#7 | Z: copies Q_k of the two-ended quadrant attached at 1/k to [0,1], shrinking to 0. | L "Z" (line 131) (results file named by the ledger id) |
| `cocountable-column-space` | R2-L-weak-separation#11 | Y: an uncountable cocountable space F with an isolated column converging to each point. | L "Y" (line 149) (results file named by the ledger id) |
| `psi-two-limit` | R2-L-weak-separation#13 | Psi_2: columns and rows with private points and own limits, plus limits c and r. | L "Psi_2" (line 283) (results file named by the ledger id) |
| `upper-topology-lex-direct-sum-omega-one-z` | R2-L-weak-separation#22 | Upper topology on the lexicographically ordered direct sum of omega_1 copies of Z (countable sets are bounded below). | L "Indiscrete products and two small examples" (line 214) (results file named by the ledger id) |
| `sum-of-indiscrete-spaces-of-all-finite-sizes` | R2-L-weak-separation#23 | Disjoint sum of indiscrete spaces of sizes 1, 2, 3, ... (countable sum). | L (line 214) (results file named by the ledger id) |
| `khalimsky-hedgehog-omega-one` | R2-M-strongly-connected#1 | H_{omega_1}: aleph_1 Khalimsky rays joined at a point c whose neighbourhoods contain a tail of every ray. | M section 1b (line 71) (results file named by the ledger id) |
| `khalimsky-baire-tree` | R2-M-strongly-connected#2 | T_B: Khalimsky graph space of a degree-3 tree coding omega^{<omega} with the Baire space of branches attached. | M section 1c (line 103) (results file named by the ledger id) |
| `beta-n-with-open-point-over-two-ultrafilters` | R2-M-strongly-connected#10 | beta N with an added open point r lying in every neighbourhood of two free ultrafilters p, q. | M section 7 (line 216/227) (results file named by the ledger id) |
| `countable-dense-extension-bing-example-h` | R2-N-tightness-networks#0 | X(Z): bing-example-h Z plus a countable set D of isolated points, open sets V u E with E cofinite in D when V is nonempty. | N section N1a (line 13) (results file named by the ledger id) |
| `long-rational-ray` | R2-N-tightness-networks#10 | omega_1 x ([0,1) cap Q) in the lexicographic order topology. | N section N4b (line 169) (results file named by the ledger id) |
| `khalimsky-fan` | R2-N-tightness-networks#19 | Countably many Khalimsky rays converging to a common point, with sequential-fan neighbourhoods. | N section N9 (line 302) (results file named by the ledger id) |
| `poincare-homology-sphere-minus-open-ball` | R2-N-tightness-networks#20 | Poincare homology sphere minus an open ball (pi_1 the binary icosahedral group). | N section N10a (line 334) (results file named by the ledger id) |
| `infinite-real-projective-space` | R2-N-tightness-networks#21 | RP^infinity. | N section N10b (line 348) (results file named by the ledger id) |
| `countable-wedge-moore-spaces-z2-2` | R2-N-tightness-networks#23 | Countable CW wedge of Moore spaces M(Z/2,2) = S^2 u_2 e^3. | N section N10c (line 359) (results file named by the ledger id) |

## Theorems

### Statements to record (one implication each)

| proposed record id | ledger ids covered | hypotheses | conclusion |
|---|---|---|---|
| `cech-complete-hemicompact-implies-weakly-locally-compact` | A-cech-hemicompact#0 | cech-complete, hemicompact | weakly-locally-compact |
| `hemicompact-w-space-implies-weakly-locally-compact` | A-cech-hemicompact#1 | hemicompact, w-space | weakly-locally-compact |
| `regular-k-omega-1-space-implies-hemicompact` | A-cech-hemicompact#2 | k-omega-1-space, regular | hemicompact |
| `k-omega-3-space-implies-t2` | A-cech-hemicompact#3 | k-omega-3-space | t2 |
| `sequential-t2-implies-strongly-kc` | A-cech-hemicompact#4, A-cech-hemicompact#5 | sequential, t2 | strongly-kc |
| `core-compact-lindelof-implies-sigma-relatively-compact` | E-menger#0 | core-compact, lindelof | sigma-relatively-compact |
| `regular-gdelta-space-strategically-menger-implies-sigma-compact` | E-menger#1 | gdelta-space, regular, strategically-menger | sigma-compact |
| `strategically-rothberger-gdelta-points-implies-countable` | E-menger#2 | gdelta-points, strategically-rothberger | countable |
| `regular-sigma-relatively-compact-implies-sigma-compact` | E-menger#3 | regular, sigma-relatively-compact | sigma-compact |
| `quasi-sober-implies-well-filtered` | B-core-compact#0, B-core-compact#1, B-core-compact#2, B-core-compact#3, B-core-compact#4, F-compact-open-basis#9 | quasi-sober | well-filtered |
| `gdelta-diagonal-t2-implies-strongly-kc` | G-lpc-gdelta#3 | gdelta-diagonal, t2 | strongly-kc |
| `gdelta-diagonal-k2-space-implies-sequential` | G-lpc-gdelta#4 | gdelta-diagonal, k2-space | sequential |
| `countable-spread-sigma-locally-finite-network-implies-hereditarily-separable` | G-lpc-gdelta#6 | countable-spread, sigma-locally-finite-network | hereditarily-separable |
| `countable-spread-locally-countable-implies-hereditarily-separable` | G-lpc-gdelta#7 | countable-spread, locally-countable | hereditarily-separable |
| `ccc-hereditarily-paracompact-implies-countable-spread` | G-lpc-gdelta#8 | countable-chain-condition, hereditarily-paracompact | countable-spread |
| `c-space-implies-basically-disconnected` | F-compact-open-basis#0, F-compact-open-basis#1, F-compact-open-basis#2 | c-space | basically-disconnected |
| `scott-implies-basically-disconnected` | F-compact-open-basis#3, F-compact-open-basis#4 | scott | basically-disconnected |
| `scott-implies-open-components` | F-compact-open-basis#6 | scott | open-components |
| `c-space-implies-locally-connected` | F-compact-open-basis#5, F-compact-open-basis#8 | c-space | locally-connected |
| `compact-open-basis-k2-hausdorff-locally-hausdorff-implies-t2` | F-compact-open-basis#18 | compact-open-basis, k2-hausdorff, locally-hausdorff | t2 |
| `paracompact-t2-implies-dieudonne-complete` | C-dieudonne-realcompact#0, C-dieudonne-realcompact#1 | paracompact, t2 | dieudonne-complete |
| `semimetrizable-implies-subparacompact` | C-dieudonne-realcompact#2 | semimetrizable | subparacompact |
| `hereditarily-realcompact-implies-strongly-kc` | C-dieudonne-realcompact#7 | hereditarily-realcompact | strongly-kc |
| `basically-disconnected-completely-regular-implies-zero-dimensional` | C-dieudonne-realcompact#16, C-dieudonne-realcompact#17, C-dieudonne-realcompact#18 | basically-disconnected, completely-regular | zero-dimensional |
| `semimetrizable-normal-implies-perfectly-normal` | D-generalized-metric#0, D-generalized-metric#2 | normal, semimetrizable | perfectly-normal |
| `semimetrizable-collectionwise-normal-implies-paracompact` | C-dieudonne-realcompact#3, D-generalized-metric#1, D-generalized-metric#2 | collectionwise-normal, semimetrizable | paracompact |
| `frechet-urysohn-t2-symmetrizable-implies-semimetrizable` | D-generalized-metric#4 | frechet-urysohn, symmetrizable, t2 | semimetrizable |
| `embeds-in-w-group-separable-implies-pseudometrizable` | D-generalized-metric#5 | embeds-in-w-group, separable | pseudometrizable |
| `well-based-gdelta-points-implies-first-countable` | D-generalized-metric#7 | gdelta-points, well-based | first-countable |
| `rationally-acyclic-implies-path-connected` | H-homotopy#0 | rationally-acyclic | path-connected |
| `finitely-generated-homology-implies-open-components` | H-homotopy#7, H-homotopy#8 | finitely-generated-homology | open-components |
| `basically-disconnected-connected-implies-strongly-connected` | H-homotopy#11 | basically-disconnected, connected | strongly-connected |
| `f-space-path-connected-implies-strongly-connected` | H-homotopy#12 | f-space, path-connected | strongly-connected |
| `unique-sequential-limits-cardinality-less-than-c-implies-totally-path-disconnected` | H-homotopy#20, H-homotopy#21 | cardinality-less-than-c, unique-sequential-limits | totally-path-disconnected |
| `weak-hausdorff-cardinality-less-than-c-implies-totally-path-disconnected` | H-homotopy#22 | cardinality-less-than-c, weak-hausdorff | totally-path-disconnected |
| `lindelof-locally-relatively-compact-implies-strongly-paracompact` | R2-J-locally-relatively-compact#0, R2-J-locally-relatively-compact#1, R2-J-locally-relatively-compact#2, R2-J-locally-relatively-compact#3, R2-J-locally-relatively-compact#4 | lindelof, locally-relatively-compact | strongly-paracompact |
| `completely-normal-core-compact-implies-weakly-locally-compact` | R2-Q-core-compact-normal#1 | completely-normal, core-compact | weakly-locally-compact |
| `core-compact-shrinking-implies-locally-relatively-compact` | R2-Q-core-compact-normal#2, R2-Q-core-compact-normal#4 | core-compact, shrinking | locally-relatively-compact |
| `core-compact-paracompact-implies-locally-relatively-compact` | R2-Q-core-compact-normal#3 | core-compact, paracompact | locally-relatively-compact |
| `core-compact-hereditarily-paracompact-implies-locally-compact` | R2-Q-core-compact-normal#5 | core-compact, hereditarily-paracompact | locally-compact |
| `locally-pseudometrizable-weakly-locally-compact-implies-baire` | R2-K-locally-metrizable#3, R2-K-locally-metrizable#4 | locally-pseudometrizable, weakly-locally-compact | baire |
| `k-omega-1-space-locally-pseudometrizable-implies-baire` | R2-K-locally-metrizable#5 | k-omega-1-space, locally-pseudometrizable | baire |
| `collectionwise-normal-developable-implies-sigma-locally-finite-base` | R2-K-locally-metrizable#14, R2-K-locally-metrizable#15 | collectionwise-normal, developable | sigma-locally-finite-base |
| `arc-connected-rothberger-weak-hausdorff-implies-subsingleton` | R2-I-arcs-rothberger#0 | arc-connected, rothberger, weak-hausdorff | ~nondegenerate |
| `arc-connected-locally-countable-implies-subsingleton` | R2-I-arcs-rothberger#3, R2-I-arcs-rothberger#4, R2-I-arcs-rothberger#5, R2-I-arcs-rothberger#6, R2-I-arcs-rothberger#7 | arc-connected, locally-countable | ~nondegenerate |
| `connected-strongly-paracompact-implies-lindelof` | R2-M-strongly-connected#0 | connected, strongly-paracompact | lindelof |
| `shrinking-strongly-connected-implies-compact` | R2-M-strongly-connected#3 | shrinking, strongly-connected | compact |
| `normal-strongly-connected-implies-ultranormal` | R2-M-strongly-connected#6 | normal, strongly-connected | ultranormal |
| `ccc-hereditarily-collectionwise-normal-implies-countable-spread` | R2-M-strongly-connected#8 | countable-chain-condition, hereditarily-collectionwise-normal | countable-spread |
| `compact-open-basis-quasi-sober-implies-strongly-choquet` | R2-M-strongly-connected#13 | compact-open-basis, quasi-sober | strongly-choquet |
| `scott-implies-k1-space` | R2-M-strongly-connected#14 | scott | k1-space |
| `c-space-implies-open-path-components` | F-compact-open-basis#7, R2-M-strongly-connected#16 | c-space | open-path-components |
| `hereditarily-lindelof-no-nontrivial-convergent-sequence-implies-anticompact` | R2-N-tightness-networks#4 | ~has-nontrivial-convergent-sequence, hereditarily-lindelof | anticompact |
| `sigma-locally-finite-network-no-nontrivial-convergent-sequence-implies-anticompact` | R2-N-tightness-networks#16, R2-N-tightness-networks#5 | ~has-nontrivial-convergent-sequence, sigma-locally-finite-network | anticompact |
| `locally-countable-no-nontrivial-convergent-sequence-implies-anticompact` | R2-N-tightness-networks#6 | ~has-nontrivial-convergent-sequence, locally-countable | anticompact |
| `locally-countable-paracompact-implies-sigma-locally-finite-network` | R2-N-tightness-networks#8, R2-N-tightness-networks#9 | locally-countable, paracompact | sigma-locally-finite-network |
| `locally-countable-countable-spread-implies-cardinality-at-most-c` | R2-N-tightness-networks#14 | countable-spread, locally-countable | cardinality-at-most-c |

The `covers` lists contain the statement itself and the corollaries that follow from it and recorded implications. Related recorded theorems and a few notes are in `triage.yaml` (`related_existing`, `existing_general`, `note`). The conclusion is the negation of the one literal of the forbidden combination that the ledger statement singles out.

### Corollaries that need no record

- `A-cech-hemicompact#5` follows from A-cech-hemicompact#4 through recorded theorems: proximal-implies-w-space, w-space-implies-frechet-urysohn, frechet-urysohn-implies-sequential, proximal-implies-completely-regular, completely-regular-t0-implies-functionally-hausdorff, functionally-hausdorff-implies-urysohn, urysohn-implies-t2.
- `B-core-compact#0` follows from F-compact-open-basis#9 through recorded theorems: well-filtered-core-compact-implies-locally-compact.
- `B-core-compact#1` follows from F-compact-open-basis#9 through recorded theorems: locally-compact-implies-weakly-locally-compact, well-filtered-core-compact-implies-locally-compact.
- `B-core-compact#2` follows from F-compact-open-basis#9 through recorded theorems: locally-compact-well-filtered-implies-baire.
- `B-core-compact#3` follows from F-compact-open-basis#9 through recorded theorems: locally-compact-well-filtered-implies-baire, well-filtered-core-compact-implies-locally-compact.
- `B-core-compact#4` follows from F-compact-open-basis#9 through recorded theorems: compact-open-basis-implies-locally-compact, locally-compact-well-filtered-implies-baire.
- `C-dieudonne-realcompact#0` follows from C-dieudonne-realcompact#1 through recorded theorems: fully-t4-implies-normal, normal-implies-pseudonormal, t1-pseudonormal-implies-regular, t1-implies-t0, fully-t4-implies-paracompact, r1-t0-implies-t2, regular-implies-r1.
- `C-dieudonne-realcompact#17` follows from C-dieudonne-realcompact#16 through recorded theorems: totally-separated-implies-totally-disconnected, zero-dimensional-t0-implies-totally-separated.
- `C-dieudonne-realcompact#18` follows from C-dieudonne-realcompact#16 through recorded theorems: totally-disconnected-implies-punctiform, totally-separated-implies-totally-disconnected, zero-dimensional-t0-implies-totally-separated.
- `C-dieudonne-realcompact#3` follows from D-generalized-metric#1 through recorded theorems: none.
- `D-generalized-metric#2` follows from D-generalized-metric#0, D-generalized-metric#1 through recorded theorems: hereditarily-collectionwise-normal-implies-collectionwise-normal, collectionwise-normal-implies-normal, paracompact-perfectly-normal-implies-hereditarily-paracompact.
- `F-compact-open-basis#0` follows from F-compact-open-basis#1 through recorded theorems: zero-set-f-space-implies-f-space, basically-disconnected-implies-zero-set-f-space.
- `F-compact-open-basis#2` follows from F-compact-open-basis#1 through recorded theorems: basically-disconnected-implies-zero-set-f-space.
- `F-compact-open-basis#3` follows from F-compact-open-basis#4 through recorded theorems: zero-set-f-space-implies-f-space, basically-disconnected-implies-zero-set-f-space.
- `F-compact-open-basis#5` follows from F-compact-open-basis#8 through recorded theorems: locally-connected-implies-open-components.
- `F-compact-open-basis#7` follows from R2-M-strongly-connected#16 through recorded theorems: open-components-implies-connected-quasicomponents, open-path-components-implies-open-components.
- `H-homotopy#20` follows from H-homotopy#21 through recorded theorems: k2-hausdorff-implies-unique-sequential-limits.
- `H-homotopy#8` follows from H-homotopy#7 through recorded theorems: open-components-implies-connected-quasicomponents.
- `R2-I-arcs-rothberger#4` follows from R2-I-arcs-rothberger#3 through recorded theorems: simply-connected-implies-unique-path-class, contractible-implies-simply-connected, nonempty-subsingleton-implies-contractible, not-subsingleton-implies-nondegenerate.
- `R2-I-arcs-rothberger#5` follows from R2-I-arcs-rothberger#3 through recorded theorems: subsingleton-implies-finite-homeomorphism-group, not-subsingleton-implies-nondegenerate.
- `R2-I-arcs-rothberger#6` follows from R2-I-arcs-rothberger#3 through recorded theorems: subsingleton-implies-countable-homeomorphism-group, not-subsingleton-implies-nondegenerate.
- `R2-I-arcs-rothberger#7` follows from R2-I-arcs-rothberger#3 through recorded theorems: subsingleton-implies-abelian-homeomorphism-group, not-subsingleton-implies-nondegenerate.
- `R2-J-locally-relatively-compact#0` follows from R2-J-locally-relatively-compact#3 through recorded theorems: countably-paracompact-implies-countably-metacompact, paracompact-implies-countably-paracompact, strongly-paracompact-implies-paracompact.
- `R2-J-locally-relatively-compact#1` follows from R2-J-locally-relatively-compact#3 through recorded theorems: paracompact-implies-metacompact, strongly-paracompact-implies-paracompact.
- `R2-J-locally-relatively-compact#2` follows from R2-J-locally-relatively-compact#3 through recorded theorems: strongly-paracompact-implies-paracompact.
- `R2-J-locally-relatively-compact#4` follows from R2-J-locally-relatively-compact#3 through recorded theorems: paracompact-implies-countably-paracompact, strongly-paracompact-implies-paracompact.
- `R2-K-locally-metrizable#15` follows from R2-K-locally-metrizable#14 through recorded theorems: sigma-locally-finite-base-implies-sigma-locally-finite-k-network.
- `R2-K-locally-metrizable#4` follows from R2-K-locally-metrizable#3 through recorded theorems: locally-pseudometrizable-implies-first-countable, first-countable-hemicompact-implies-weakly-locally-compact.
- `R2-N-tightness-networks#16` follows from R2-N-tightness-networks#5 through recorded theorems: anticompact-sigma-locally-finite-network-implies-sigma-locally-finite-k-network.
- `R2-N-tightness-networks#9` follows from R2-N-tightness-networks#8 through recorded theorems: strongly-paracompact-implies-paracompact.
- `R2-Q-core-compact-normal#4` follows from R2-Q-core-compact-normal#2 through recorded theorems: fully-t4-implies-normal, fully-t4-implies-paracompact, normal-paracompact-implies-shrinking.

### Already recorded, or derived by recorded theorems alone

- `D-generalized-metric#6`: chain countable-implies-locally-countable, w-space-locally-countable-implies-first-countable.
- `R2-J-locally-relatively-compact#5`: chain locally-relatively-compact-implies-weakly-locally-compact, weakly-locally-compact-sigma-compact-implies-hemicompact, lindelof-weakly-locally-compact-implies-sigma-compact.
- `R2-P-k2h-compact-open#0`: chain kc-implies-unique-sequential-limits, kc-implies-well-filtered, kc-implies-coherent, compact-open-basis-implies-locally-compact, t1-well-filtered-coherent-locally-compact-implies-t2, unique-sequential-limits-implies-t1.
- `R2-P-k2h-compact-open#1`: chain kc-implies-unique-sequential-limits, kc-implies-well-filtered, kc-implies-coherent, t1-well-filtered-coherent-locally-compact-implies-t2, unique-sequential-limits-implies-t1.
- `R2-I-arcs-rothberger#1`: recorded as `embedded-arc-connected-implies-t1`; chain embedded-arc-connected-implies-t1.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
