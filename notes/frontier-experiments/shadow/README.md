# Experimental shadow theory, December 24

Frozen baseline 8b73cf96a, query KB 3ab54a95f1fae125. Everything added here is informal. No new Lean certification, publication, catalogue award or alteration of the verified library. The counts are conditional on the mathematical sketches below. A surviving question need not be difficult or new.

## Reuse

Run from the repository root using the existing work/pilot and work/replay caches.

```sh
P="$PWD/.venv/bin/python"
PYTHONPATH=src "$P" work/shadow/shadow.py 'exists(x, almost-discrete(x) & ~alpha-1(x) & ~k2-hausdorff(x))'
P="$P" bash work/shadow/run.sh
```

The first command queries the scratch layer. Without an argument it tests all ten. The second replays this experiment, including the two quadruple searches. The pre-existing analysis environment, compiled query extension, two native bitset libraries, frozen inputs, and a C++17 compiler are required. Use an isolated directory for a different experiment. The rule and witness inputs are in ideas.json. fan.py defines the additional parameterised constructor. run.sh and the comparisons name the sample IDs explicitly. This is a pilot harness, not a general benchmark service.

The adapter parses single-space existential conjunctions with the existing query language. It adds in-memory rules and experimental profiles without Lean declarations. It uses SAT for the shadow clauses, an index for measured triple hits, and the query engine for ordinary search. The indexed recipes are available for measured triples only. Changing ideas.json disables stale indexed hits until replay. No scratch answers should be exported as verified proofs.

## Results

The reserve comprises 207,847 screened triples. See impact.csv for each idea, and eliminations.csv for each removed query, local dataset IDs and the first recipe. NO denotes a refutation. In the six easy cases, 995 exclusions and 674 witnesses remove 1,669 triples. Of these 1,429 belong to the 9,929-question 80% pool. The three near-trivial cases alone remove 800 triples. With both moderate constructions, 995 exclusions and 4,992 witnesses remove 5,987. No two ideas individually removed the same reserve triple in this run. The 10,000-question portfolio loses 43 or 62, respectively, including one blind trial item. Preserve the original trial if using it for evaluation. The development examples make this experiment unsuitable as an independent difficulty estimate.

Each bare run adds only the seed's signed conjunction as an existential profile or its negation as a clause. Direct adds the general rules or further witness facts. We recomputed SAT consequences for affected old profiles. We tried one layer of standard unary operators and both argument orders against baseline profiles for binary operators involving a new or changed input. We closed the first successful operator recipes under SAT, and separately applied the compulsory-point operator to every eligible old profile. This is bounded search, not closure under arbitrary composition. In particular, a general rule could affect the output of an operator even if its inputs were unchanged. The bare, direct and extended counts are nested and must not be added together.

## Frontier accounting

For the comparable before/after test the old pool is the 19,894 closed profiles used to mine the original frontier. Each run adds strengthened profiles, closed witness rows, compulsory-point profiles, and the successful standard recipes above. Old profiles subsumed by stronger rows are harmless. expand.cpp enumerates all newly covered triples, tries every fourth sign and deduplicates by the first newly covered face. front.py rejects inconsistent assignments. No full old witness can exist because a face was previously missing. A full new witness is checked separately. All four deletions are now witnessed.

| Measurement | Six easy | All eight |
|---|---:|---:|
| Newly witnessed triples across the whole Boolean search | 2,215 | 8,753 |
| Newly witnessed in the screened reserve | 674 | 4,992 |
| New minimal quadruples after SAT | 138,410 | 839,023 |
| Of these, with no cached full witness and at least one face previously missing even in the extra pilot cache | 59,891 | 486,419 |
| Of these, with at least one face in the screened reserve | 26,872 | 446,686 |
| Surveyed after both textual and extra transfer search | 382/500 survive | 473/500 survive |

Only the last row is sampled. The sample files identify a previously unresolved face and its new witness. The sample query used the shadow implications and ordinary query search. The additional operator screen covers unary operations on the expanded pool and ordered binary pairs of named and new or strengthened profiles. It does not cover all anonymous binary pairs. The sample is uniform without replacement, seed 241226. The two populations are different and overlap. Counts do not measure independent problems. Scaled estimates for this last subset are about 20,500 and 422,600.

For losses, attrition.py tested the 343,783 distinct old minimal SAT-compatible quadruples encountered in 50 million uniform draws from the 6,276,676,640 signed quadruples. It found 1,931 witnesses and 273 exclusions with the easy additions, or 3,335 witnesses and 273 exclusions with all eight. Each quadruple has inclusion probability 0.00793435. Dividing by it gives estimated losses of 277,779 and 454,731 (approximate sampling standard errors 5,893 and 7,540). Against the exact first-stage gains this suggests net changes of about −139,000 and +384,000. These are baseline minimal-gap estimates only. No comparable net estimate after the full query screen is implied.

## Informal justifications to review

1. Start with an ordinary open real line. For every real x add a twin whose basic intervals replace x by its twin and otherwise contain ordinary points. The twins are closed discrete. This is a separable T1 non-Hausdorff one-manifold, path connected by the overlapping interval charts. Partition the real indices into countably many dense sets. Cover by the ordinary line together with each class of twins in turn. In a refinement the members covering twins of a given class have dense open union on the ordinary line. Baire gives an ordinary point in infinitely many distinct members since no member can cover twins of two classes. Take the product with a two-sphere. The same cover pulls back and restriction to a slice proves the failure of countable metacompactness. The sphere is a retract. The resulting three-manifold in the local sense has cardinality continuum, and retains an uncountable closed discrete subspace.

2. In a completely regular space, points indistinguishable by real-valued functions are topologically indistinguishable. The Kolmogorov quotient is completely regular Hausdorff, and the quotient map is open and pulls closures back exactly. It therefore preserves the F-space condition, and sequentiality passes to the quotient. A functionally Hausdorff F-space has no nontrivial convergent sequences. Thus the sequential quotient is discrete and the space has a partition topology. Topological groups are completely regular in this convention, and W-spaces are Fréchet–Urysohn, a hereditary property. This handles the embedding case.

3. Start with the real line. For each pair with disjoint chart neighbourhoods add a fresh real line. Glue open intervals on it tending to zero alternately to disjoint chart intervals tending to the first and second points. Keep zero and gaps unglued. Each attachment uses a homeomorphism of open subspaces. In simultaneous gluing all charts and the old space embed openly because the overlap maps are open and each new line identifies no two old points. Any continuous real function on the extension agrees at the two points by taking limits along the attached line. Pairs lacking disjoint neighbourhoods already agree. Repeat over all pairs at each of countably many stages and take the open union. Every pair occurs at some stage. The result is T1, path connected, locally a line, strongly connected and of size continuum. First-stage unglued open gaps give uncountably many pairwise disjoint open sets. Lindelöfness would imply second countability by the charts. A cover with no countable subcover yields a k-cover by finite unions with no countable subcover, ruling out k-Menger.

5. In a space with a clopen base a connected set lies in one indistinguishability class. A connected neighbourhood therefore makes that class open. This applies to either simply connected or contractible neighbourhoods. All unions of such classes are clopen.

6. Extremal disconnectedness passes to open subspaces. The metric quotient of an open pseudometric chart inherits extremal disconnectedness since its open sets and closures correspond to saturated sets upstairs. A nondiscrete metric space has disjoint open balls along a sequence converging to a nonisolated point, whose even and odd unions contradict extremal disconnectedness. Thus every chart is partitioned into open indiscrete blocks. These are globally indistinguishability classes since the chart is open.

7. Given a T1 almost discrete X with unique nonisolated point p, adjoin an isolated point q. An open set has open trace on X and contains q whenever it contains p. The pair p,q is Sierpiński, violating k₂-Hausdorffness by comparing a constant q map on a convergent sequence with the map sending its limit to p and all other points to q. The old space is closed. Failures of the alpha properties persist because convergence of subsets of X at old points is unchanged and the required amalgamation lies in their union. A countable sequential fan fails alpha-one by choosing one omitted diagonal point per branch from any proposed almost-amalgamation and deleting those selected points from an apex neighbourhood. It is Fréchet–Urysohn, and adding q preserves this. No apex neighbourhood is compact since one can select a closed discrete point per branch within it. Every such neighbourhood contains the Sierpiński pair. The general operator preserves the listed cardinal bounds and separability (all isolated points are compulsory in a dense set). First countability passes both ways by extending or restricting bases. For tightness, sequentiality and Fréchet–Urysohn, q already converges constantly to p, and the only other closure test is on X. Compactness, countable compactness and Lindelöfness pass by closed heredity and finite union.

9. Around each nonisolated point choose an ordered neighbourhood and a path connected neighbourhood inside its interior. Pick points on either available side close enough to span a neighbourhood, using an endpoint if the point has only one side there. The paths give a compact separable connected ordered interval containing a neighbourhood. This interval is metrizable by the order embedding in the real line. Isolated points need no argument. This strengthens the seed by using local orderability and local path connectivity.

10. Use a line with more than two-to-continuum many origins. All origins share the punctured line and have ordinary interval charts. The origins form a closed discrete set, are pairwise inseparable and are the only points with an inseparable partner. A countable dense subset of the punctured line and its extension by one origin cannot be carried to each other. The line is path connected and T1.

Questions 4 and 8 remain untreated. The two moderate constructions are 1 and 3.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
