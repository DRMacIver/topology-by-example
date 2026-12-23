# FG without Souslin trees: settled NEGATIVELY

Question: does the fan guessing principle FG hold in the Miller and Sacks rows without Souslin trees (O holds)?
Answer: no, in no model. **FG => there is a Souslin tree**, in ZFC (rule `FG => ~O`). So the wanted condition for
countably many isomorphisms cannot exist for these iterations, for any choice of the poset which destroys the trees.
Written by Claude (Anthropic's AI model). Related published fact (statement read in arXiv math/0608641, Theorem 4.7):
the parametrised diamond for non(M) gives a Souslin tree (Moore, Hrusak, Dzamonja 2004). FG is not literally that principle, see 2.1.

## Approach 1: the condition for countably many isomorphisms. 2026-12-23 03:46 - 03:52 UTC. STOPPED by section 2.
Statement wanted: N countable elementary, delta = N cap omega1, gamma = e(delta), N' countable with N, delta, gamma in N'. A condition
q below p, N-generic, such that for every G with q in G and every involution F in N' at gamma: G^F cap N = G cap N.
(Countably many F suffice, because the wanted guess and hence F lies in N'[..] if q is N'-generic.)
* Miller and Sacks coordinates: no difficulty; conditions are subsets of a countable set, so membership of a condition of N in G^F
  is decided by reals of names in N.
* Tree coordinate: the antichain part a is a set of nodes of N and causes no difficulty. A promise Z in N has two values Z^G, Z^(G^F), which
  agree below delta and may differ at height delta. A lower bound of the generic sequence must respect both, for all F.
  Two values are compatible (this is what `exists_master` proves); for countably many F a fusion with bookkeeping could be tried at ONE
  coordinate, but the isomorphism condition for pairs does not give it formally, and in the iteration N' grows.
* Without symmetry: choose the guess c at gamma first, then a generic condition which does not mention gamma and forces the names of N into c.
  For Miller and Sacks coordinates the fusion takes place in N. For the tree coordinates the generic sequence depends on the promises
  at height delta, which are known only later than c. This is the exact point at which the argument breaks.
Test of this point: could a clever generic antichain always escape c? A Souslin tree built against the guesses says yes: section 2.

## Approach 2: FG => a Souslin tree. 2026-12-23 03:52 - 04:04 UTC. PROVED, ALSO IN LEAN.
Lean: `Capturing.FanGuessing.existsBinarySouslinTree` (Wip/FanGuessing/SouslinTree; also Scheduling = 2.2, TreeLevels, CountableAntichains = 2.3),
no sorry, standard axioms. The rule `FG => ~O` follows with `UniverseProperty.SouslinTree_imp_not_O`; checked in a scratch file.
### 2.1 What has to be done
As under diamond, build a normal binary tree of height omega1 with countable levels; at a limit delta choose for each node s below delta
a cofinal branch t_s through s, using the guess (S,V) at delta. Let y be a subset of the tree below delta which is *dense*: each node has an extension above a
member of y. Wanted: if the guess is correct at delta for the code of y, then each t_s is above a member of y.
S alone is not enough for the obvious argument: S agrees infinitely often with what y asks for, but the lengths of the wrong proposals are not bounded
(an infinitely often equal real need not give a Cohen real). The sets V repair this.
### 2.2 Scheduling lemma
Let the nodes below delta be listed by e : N -> T_delta; index of a node = its number. For n < m say y *steps from n to m* if each e(u), u < n, has
an extension e(v), v < m, which is above some e(a), a in y, a < m, and whose level is at least that of e(0..n-1).
A proposal at k is a number N and a chain k <= c_0 < ... < c_k = N. y *accepts* it if y steps from c_i to c_(i+1) for all i < k. This depends only on y cap N,
and a dense y accepts some proposal at each k. So it is an event of the kind allowed in FG (size N, code r).
Let C = {y : y cap n in V(n) for all n}. *Lemma.* For each start there is an increasing cofinal sequence of nodes which passes above a member of each
y in C that accepts the proposal at infinitely many k with |V(N_k)| < k.
*Proof.* A state is a pair (l,p), p < l: a time and the index of the node reached. y is *served* if p is above e(a) for some a in y, a < l.
A *wish* at (l,p) is a triple (k,i,y): y in C accepts the proposal of k, i < k, l <= c_i, y not served. Among the wishes take one with the least
end c_(i+1), and move to l' = c_(i+1) and a node p' as in the definition of a step; then y is served. If there is no wish, just climb.
Suppose y accepts at k, k >= the first time, |V(N_k)| < k, and y is never served. Induction on j <= k: the j-th time is at most c_j. For j < k the triple
(k,j,y) is a wish, so the next end is at most c_(j+1). So the first k moves all serve a wish and end at a time <= N_k. Being served at a time <= N_k depends
only on y' cap N_k. So move j serves some y' whose class y' cap N_k in V(N_k) had not been served before. That gives k classes in V(N_k). Contradiction.
### 2.3 The tree
FG with f = x = the code of y; the third clause of FG with d = delta gives |V(N_k)| < k for almost all k (as k <= N_k). Let A be an antichain and y the set of all nodes
which are above a member of A or comparable with no member of A. y is dense. On a club of delta, y below delta is dense below delta (countably many nodes at each level).
For a correct delta each node t of level delta is above a member z of y of level < delta. If a in A had level >= delta, let t be its part of level delta: z above some a' in A gives a' < a; otherwise
z is comparable with a. Both are impossible. So A is countable. The task at delta depends only on the tree below delta, hence on the earlier guesses. QED
### 2.4 Which clauses are used
All three: event, parts, narrow (only d = delta).

## Point (2): what is known against it
Now consistent: A and B hold in some models without Souslin trees, and FG refutes both. FG fails in ALL of them. So FG says nothing about A and B in
`realised_miller_noTree(_power)`, `realised_sacks_noTree(_power)`; these remain open. The answer does not depend on the iteration.

## Point (3): other ways to destroy the trees
No separate approach was needed. Excluded by section 2 for every method: specialising with countable or finite conditions, NNR iterations, branches, a ground model without Souslin trees.
What remains for not A, not B in the noTree rows is a principle weaker than FG: capturing (`CapturingPrinciple`) or the splitting diamond DP. The proof above does not refute these.

# Without Souslin trees: DP, tree splitting, capturing (started 2026-12-23 04:05:14 UTC)
Marks: LEAN; PROVED HERE (informal, not yet checked by a second agent); OUTLINE; OPEN.

## Approach 3: does DP, LS, TreeSplitting or capturing give a Souslin tree? 04:05:14 - 04:16 UTC
**3.1 DP does not (LEAN).** `realised_random_martin_splittingDiamond`, `realised_random_martin_power_splittingDiamond`,
`realised_random_keeping_splittingDiamond`, `realised_random_keeping_power_splittingDiamond` (Forcing/OstaszewskiFull/RandomRows) are models of
`withoutTree ..` with `SplittingDiamondIn`. Cells 6 S and 9 S, plain and power: random reals over MA or over a restricted MA. Axioms: standard, checked.
The same four rows have LS in Lean (`.._splitting`), hence A, B false. So LS does not give a tree either. In all of them non(M) > aleph1.
**3.2 LS and DP with CH and no tree (relative to Hirschorn, *Random trees under CH*, not read).** Add omega1 random reals to a model of CH in which Souslin's
hypothesis holds after every measure algebra. CH stays, so there are c many random reals and LS holds. DP holds by 3.4. Moore, Hrusak, Dzamonja, Theorem 6.2,
is the same model for diamond(non(N)). So non(M) = aleph1 together with LS or DP does not give a tree.
**3.3 TreeSplitting.** The space of [9] 1.4-1.7 (cells 8 S Q and 7 S Q) points to: no tree. I did not check the clauses of `IsCohesive` for that system. OPEN here.
**3.4 Lemma (PROVED HERE).** *DP holds after adding omega1 random reals (measure algebra) to any model W.* Let F_d (d < omega1) be the given open maps. Each is coded
by a real, so F_d is in W[G|h(d)] for some h(d) >= d. Read g_d from the random real at h(d). For f in 2^omega1, f|d is in W[G|d] for a club of d.
Then F_d(f|d) is in W[G|h(d)], and g_d splits it if it is infinite. QED

## Approach 4: cells 10, 12, 12P S. 04:16 - 04:21 UTC
**4.1 Correction to property-B-8, second point at the top.** It says that a last step of aleph1 or more random reals gives only rows with M. Its 1.3 argues only for aleph2 or more.
With exactly omega1 random reals non(M) can stay aleph1:
**4.2 Lemma (PROVED HERE).** *If cof(N) = aleph1 in W, then cof(N) = aleph1 in W[B(omega1)].* A null set there has a name using a countable J in omega1, and is a section of a
null Borel set in 2^J x 2^omega of W. For each J, aleph1 null sets are cofinal. The countable J have a cofinal family of size aleph1 (the initial segments). QED
So non(M) = cov(M) = d = aleph1 there, for every size of c.
**4.3 Theorem (PROVED HERE, relative to [9] 4.4, 4.5, 5.3). Cell 12 S plain: DP, so ~A and ~N, without Souslin trees.** Ground: CH and 2^aleph1 = aleph2.
Iterate with countable supports, length omega2, the poset with promises and the posets R(I) of [9] 4.5, as in [9] 5.5. Let W be the last model. Then add exactly omega1 random reals.
* W has the slalom (Sacks) property over the ground model: the poset with promises has it (LEAN, `slalom_iteration`), R(I) adds no reals, and countable support iterations of
  proper posets keep it (standard; in Lean only for the library's iterations). So cof(N) = aleph1 in W, and 4.2 gives ~Me, ~M, ~R.
* DP by 3.4, so ~A, ~N, D (LEAN rules). No uncountable Q-set by [8] 1.2. c = 2^aleph1 = aleph2.
* No partition of 2^omega into aleph1 closed sets by [9] 5.3, which is stated for every number k of random reals.
* No Souslin tree: a name for one is a B(omega1)-name in some V_a and was treated; [9] 4.4. QED
**4.4 What stops the other rows.**
* *12 S power:* R(I) treats one name at a time, so 2^aleph1 = aleph2 is used. Missing: one poset for all names of trees, as the library's tree poset is for trees of the model.
* *12P S plain:* the same with Sacks forcing gives everything except Pa. Missing: a partition into aleph1 closed sets after omega1 random reals.
* *10 S plain:* the same with Miller forcing; d = aleph2 stays, as random reals are bounding, and cov(M) <= non(N) = aleph1. Missing: non(M) = aleph1 in W, that is, R(I) keeps
  the ground reals non-meagre. (That non(M) = aleph1 passes from W to W[B(omega1)]: OUTLINE. Guess the approximations of a name by clopen-valued functions infinitely often; Borel-Cantelli.)
* *B in 12 S plain:* LS as stated needs c many reals and there are only aleph1. Using one real at many nodes fails: with one real r at all nodes of level omega, a perfect set of branches
  whose first differences all lie where r = 0 gives an uncountable discrete set. So B is OPEN there.
* *The models of the library* (`realised_miller_noTree` etc.): DP not known at level lean in any row of cells 10-12P S. 4.3 gives other models, so in cell 12 S plain A can fail.
  In the models of the library A and B remain open.

## Approach 5: capturing. 04:16 - 04:21 UTC
**5.1 Theorem (PROVED HERE, uses Shapirovskii).** *CapturingPrinciple => cov(M) = aleph1, so ~R.* K is compact and hereditarily separable, so countably tight, so of countable pi-character
at each point (Shapirovskii); it is separable, so it has a countable pi-base of boxes, with coordinates below some d0. So the restriction maps from K_a = K|a to K_d0 are irreducible for
d0 < a < omega1. K_d0 has no isolated point, since such a point would give an isolated point of K, against the clause split. By irreducibility the points of K_d0 with one preimage in K_a
contain a dense G_delta set. If cov(M) > aleph1, some point has one preimage in all K_a, hence one in K: it is determined by its restriction to d0, against split. QED
Hence capturing fails in every row with R. LS holds after adding aleph2 Cohen reals, where R is true; so LS does not imply capturing. For TreeSplitting I did not check this.
**5.2 Does capturing give a Souslin tree?** Expected: no. In the model of 3.2 the LS space has weight aleph1 by CH, and its restrictions to a club of countable sets of nodes should capture. OUTLINE only:
nodes outside the countable set need `exists_countable_adherent` inside an elementary submodel. With ~CH and ~R: OPEN.

## Approach 6: a weakening of FG for ~B only. 04:16 - 04:21 UTC
**6.1 In the power rows there is none.** LEAN rules: X => J (`X_imp_J`) and A, J => B (`A_and_J_imp_B`). So X and ~B give ~A. The same holds in every row with J.
A principle for ~B with A true must refute J: it must give a separable completely normal compactum which is not countably tight.
**6.2 The converse direction is the cheap one:** DP gives ~A without a tree (LEAN) and says nothing known about B.
**6.3 What in FG makes the tree:** 2.4 uses the clause event for arbitrary closed collections. `Capture.lean` uses it only for the collections "this fan has k^k levels at every limit
point". Restricting FG to these collections still gives capturing, so ~A and ~B, by the same proof. Whether the restricted principle gives a tree, or holds in a row of 10-12P S: OPEN.

| Approach | start | end | result |
|---|---|---|---|
| 3 | 04:05:14 | 04:16 | DP, LS: no tree (Lean); with CH relative to Hirschorn |
| 4 | 04:16 | 04:21 | ~A in 12 S plain; missing lemmas for the others |
| 5, 6 | 04:16 | 04:21 | capturing => ~R; no principle for ~B only in the power rows |
(End of writing: 04:21:38 UTC. The bounds 04:16 and 04:21 are readings of `date` between approaches 3 and 4-6; 4, 5, 6 were done together.)
