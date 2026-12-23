# Check of perfect-normality-11.md (part A) and of weak-diamond-more.md (part B)

Independent reading, 23 December 2026. The first `date` of this session is 03:36:22 UTC. Nothing was compiled. "Read" = the source was read here; "from memory" = not looked up; "notes" = I rely on an earlier report of this project.
Sentences of the two papers that are not named below were not checked.

# Part A. perfect-normality-11.md

## A0. Errors and repairs first
No checked statement is false and no gap remains. Repairs:
1. **1.1, the sets A_g are not shown to be Borel.** A code b contains an arbitrary countable ordinal g0 together with g|g0. The set of codes of well-orders is not Borel, and "g < g0" and "g0 <= g" have to be decided for all b at once. Repair in A2: code the countable exceptional part by a countable set of *reals*, with no ordinals.
2. **1.2(c), last clause.** For the finite support iteration add "of ccc posets, each nontrivial". This keeps w1 and makes each real appear at an earlier stage.
3. **4.1, (★)**, for use with the library: capture has to hold for all n, not almost all, and the class of widths must be closed under fourth roots. Both are easy (A5).

| Item | Verdict |
|---|---|
| 1.1 | CORRECT AFTER REPAIR (A2) |
| 1.2(a), (b), (d), (e) | CORRECT |
| 1.2(c) | CORRECT, with the word "ccc" in the last clause |
| 1.4(f) | CORRECT |
| 1.4(g) | CORRECT, given the published theorem (MHD; from memory and notes) |
| 1.3 | CORRECT as a statement on the methods listed in the notes; (g) is cited, not proved |
| 2.1 | CORRECT, with the repair of 1.1 for "Borel on each level" |
| 3, "N fails", power T and plain T | CORRECT |
| 3, "N fails", power S and plain S | CORRECT, given Moore's Theorem 5.2 (notes: read with proof by two earlier readers; not read by me) |
| 4.1 with (★) and s=b=aleph1 | CORRECT |
| "WB is strictly stronger than E" (Miller) | NOT CHECKED: the published statement was not looked up. Nothing above uses it |

## A1. Search for contradictions: none found
* *1.1.* It would be refuted by a model of N, T and WB. The recorded models of N with a Souslin tree are t>aleph1, and 1, 2B, 3, 5, 6B with a Q-set, or with E undecided. t>aleph1 gives uncountable Q-sets (from memory), so WB fails by 1.2(b), and so it does in every model with a Q-set. For the two models with E undecided (part 9b, 7.2; part 10, 1.7) 1.1 says that WB fails. The published diamond does not contradict this: the posets M(H(v)), L(H(v)) have non-Borel parameters.
* *1.2(d) with PFA(S)[S].* There N is reported (Dow and Tall; notes), and WB holds by (d). So 1.1 requires that no Souslin tree is left. That is so (from memory).
* *1.2(c).* Adding aleph1 Cohen reals to a model of MA gives WB, so no uncountable Q-set. This agrees with method 1 of the notes and with non(M)=aleph1 there.
* *2.1.* The diamond for d gives d=aleph1. All recorded models of N with T have d>aleph1.
* *4.1.* N is refuted in ZFC by CH with T, by WB with T, and by diamond-like guesses. Here SH holds. The values file has N false in both rows, in the models with many random reals at the end; Moore's theorem needs a nonseparable measure algebra, and here none is used. N is recorded true in 9 Q S, so s=b=cov(M)=aleph1<d, non(M) does not refute N. K fails by b=aleph1, as entered.
* *A second proof.* `weak-diamond-more.md`, 1.2, gets the same two rows from another iteration (part B). Both proofs stand.

## A2. Theorem 1.1
*The argument.* If g(c)=i, the set Q_0=O^i_c together with the first new point is compact. So if B, contained in Y_c, has no accumulation point, then B∩O^{g(c)}_c is finite and the other part is infinite. So for all limits c>=c0: g(c)=1 iff B∩O^1_c is finite. Both directions are right. The limits are to be renumbered by w1.
*The construction is Borel.* I went through the construction in its Lean form (`SubOstaszewski/TreeStage.lean`, `WeakDiamond/TwoRows.lean`, read). At a point d every choice which depends on the earlier rows is a choice of natural numbers: the index n_j of a small neighbourhood of the j-th earlier point, and the least j>=m with "piece j meets the h-th listed set". The enumeration of the earlier points, of the level, and of the listed cones does not depend on the rows.
All conditions quantify over countable sets. So with "least number" as the rule the rows at d are Borel functions of the rows below d.

*Repair (replaces the last two paragraphs of the proof).* Fix different reals x_c (c<w1) and different reals y_p (p a point; there are aleph1). A code is b=(u,v,z), where u, z are sequences of reals and v:w→2. It gives the countable set of points D_b={p : y_p=z_n for some n}, and g_b:w1→2 by recursion:
 g_b(c)=1 iff, in case x_c is a member of u, some n has u_n=x_c and v_n=1; and in the other case, D_b∩O^1_c is finite, O^1_c being computed from g_b|c.
Then {b : g_b(c)=1} is Borel for each c, by induction: "x_c is a member of u" is a countable union of closed conditions; for each point p the set {b : p in D_b} is Borel; b↦g_b|c is Borel into 2^c, as each coordinate is; O^1_c is a Borel function of it; and "finite" for subsets of the countable set Y_{c+w} is a Borel condition.
Given g and an infinite countable B without accumulation point in X_g, B⊆Y_{c0}, let u list {x_c : c<c0} (if c0=0, a real different from all x_c), v_n=g(c) for u_n=x_c, and let z list {y_p : p in B}. By induction g_b=g. So the sequence A_c={b : g_b(c)=1} contradicts WB. QED

*A form worth stating separately.* **WB implies WB+: g can be chosen such that for each b the equation g(c)=[b in A_c] fails for uncountably many c.** Proof: replace b by (u,v,b) as above.

## A3. Generalising the Lean proof
Files read: `Theorems/WeakDiamond/{Guess,TwoRows,Space}.lean`, `Theorems/SubOstaszewski/{System,Stage,TreeStage}.lean`, `UniverseProperties/WeakDiamondRule.lean`, `UniverseProperties/Definitions.lean` (N, X, O, E), `Translations.lean` (X_iff, O_iff, E_iff). I wrote no Lean; the signatures are proposals.

**(1) The principle.** With the Borel sigma-algebra of `ℕ → Bool`:
```
def BorelWeakDiamond : Prop := ∀ A : OmegaOne → Set (ℕ → Bool), (∀ γ, MeasurableSet (A γ)) →
  ∃ g : OmegaOne → Bool, ∀ b, ∃ γ, ¬ (b ∈ A γ ↔ g γ = true)
```
So no codes of Borel sets are needed: "Borel" is `MeasurableSet`. For universes of a model (`...In M`) codes are needed; that is a separate task, not needed for the rule.

**(2) The lemma which replaces Lemma W** (`WeakDiamond.exists_guess`). R is a standard Borel space, for instance `ℕ → ℕ → Bool`.
```
theorem exists_guess_of_borel (h : BorelWeakDiamond) {R : Type} [MeasurableSpace R] [StandardBorelSpace R]
  (F : OmegaOne → (OmegaOne → Bool) → R → Prop)
  (hm : ∀ δ, MeasurableSet {p : (OmegaOne → Bool) × R | F δ p.1 p.2})
  (hF : ∀ δ g g' r, (∀ β < δ, g β = g' β) → (F δ g r ↔ F δ g' r)) :
  ∃ g, ∀ r b, ∃ δ, b < δ ∧ (F δ g r ↔ g δ = true)
```
Proof. Otherwise each g has r, b with g δ = true ↔ ¬F δ g r for δ>b. Fix an injection x : OmegaOne → (ℕ → Bool). For a code k=(u,v,r) define G k : OmegaOne → Bool by well-founded recursion: G k δ is "∃ n, u n = x δ ∧ v n" if ∃ n, u n = x δ, and "¬F δ (G k) r" otherwise, where above δ the function is set to false (hF makes this harmless). By induction {k | G k δ = true} is measurable, from hm and `measurable_pi_iff`.
The space of codes is uncountable and standard Borel, so `PolishSpace.measurableEquivNatBoolOfNotCountable` moves the sets to `ℕ → Bool`. For g with r, b take u listing x '' Iic b and v the values; then G k = g. This contradicts h.
The difference from Lemma W: g is an argument of F on its own, and f with values in Bool × Set ℕ disappears. There is no counting.

**(3) Codes of countable sets of nodes.** `T.Listed` has size ℵ₁ ≤ 𝔠: fix an injection y : T.Listed → (ℕ → Bool); r : ℕ → ℕ → Bool codes D r = {t | ∃ n, r n = y t}. {r | t ∈ D r} is measurable. This replaces `num` and `B f γ`. Take F δ g r to be "∀ n, (N (update (bit g) (d δ) true) (d δ) n ∩ D r ∩ Iio (d δ)).Infinite".
For hm: Iio (d δ) is countable, and Infinite is "for each finite s ⊆ Iio (d δ) some member is outside s". `bit` is measurable in g coordinatewise. hF is the present `hF`. The end of `exists_countablyCompact_system` is unchanged, with an arbitrary r coding the infinite set D of that proof.

**(4) The real work: measurable rows.** `exists_isSystem_bool` needs a fifth conclusion
```
∀ d n y, MeasurableSet {g : X → Bool | y ∈ N g d n}
```
It cannot be got from the present proof, which uses `Exists.choose` on whole rows. Replace `exists_isTwoRows` by a step *function*:
```
theorem exists_measurable_step : ∃ S : (X → ℕ → Set X) → Bool → ℕ → Set X,
  (∀ i n y, MeasurableSet {N | y ∈ S N i n}) ∧
  ∀ N, IsSystem N → (∀ x < d, IsTreeStage P lev (fun _ ↦ ∅) N x (N x)) → IsTwoRows P lev N d (S N)
```
`Set X` carries Mathlib's product sigma-algebra (`Set.instMeasurableSpace`, `measurable_set_iff`). The parts:
 * x, w, V, the first point, and the case split on `lev d` do not depend on N.
 * n_j(N) = the least n with "∀ i ≤ j+1, ¬P (x j) (V i) → ∀ p ∈ N (x j) n, ¬P p (V i)"; 0 if there is none. p may be restricted to Iio d, which is countable; for a system this is the same. Use `measurable_find` after adding a default.
 * `piece N c j` and `splitRow N c a d` are Boolean in the atoms y ∈ N x m. At a limit level a = {j | ∃ q < d, q ∈ piece N c j ∧ P q d}.
 * At other levels `exists_split` must be made explicit: g i m = the least j ≥ m in J i (default m), and f by recursion on ℕ, so f(k) is a measurable natural number. With E = ∅ the index type is the countable set of cones up to d and is independent of N; the second part of `I` (which depends on N) is empty and should be dropped.
 * `coRow` is Boolean in the atoms.
Then N g d := S (rows below d, singletons above) (g d) by `wellFounded_lt.fix` as now. Locality and the measurability of g ↦ N g d follow, the latter by induction on d and composition.
The proofs of `exists_isTreeStage` and `exists_isTwoRows` can be kept: state their inner constructions as lemmas on given n, a. *This refactoring is the main cost.* An alternative with less change of existing files is a second copy of the step with E = ∅, but it duplicates about 150 lines.

**(5) Rules.** `WB, ~O => ~N` as in `WeakDiamondRule.lean`. `X => WB`: `OmegaOne → Bool` has 2^ℵ₁ > 𝔠 members, so b ↦ (γ ↦ [b ∈ A γ]) is not onto. `WB => E`: by `E_iff`; `codedSet` in `Forcing/Universe/OpenCells.lean` codes countable unions of closed sets, and {d | x ∈ codedSet d} is measurable. `X, ~O => ~N` then becomes a corollary, and `Guess.lean` can be retired if nothing else imports it (I did not search for all uses).

## A4. 1.2, 1.4, 1.3 and section 2.1
* **1.2(a)** each b excludes at most one g. **(b)** a subset of size aleph1 of a Q-set is a Q-set. For every g some F_sigma set has the trace {x_c : g(c)=1}. **(e)** the sequence, b and w1 are in the old model.
* **(c)** "b in the Borel set with code c" is hyperarithmetical in b⊕c, uniformly. a_ξ and b lie in R_{ζ(ξ)}, so r_ξ does. Correct. For λ>=w1 Cohen or random reals reorder the index set as λ+w1; each real has countable support.
* **(d)** ρ(c)=ρ depends on b|ρ only, by recursion on c. No reals are added, so x may be decided by s. ρ is strictly increasing, so ρ(c)>=c>=length(s), and s' extends s. [x in A_c] is decided by s', as c_c and x are. Pruned is needed for "splitting nodes are dense"; it is assumed.
* **1.4(f)** P_{S∪S_c} is a complete suborder, and the truth of b∈A_c is absolute between its extension and the full one, so some p in it decides. The coordinate β_c is outside its support, and either value of the bit may be added. This uses that all iterands are defined from ground model parameters. Correct.
* **1.4(g)** F(f)=[f|w in A_c] is Borel on 2^c. The diamond gives F(f|c)≠g(c) for stationarily many c, for each f. Correct. That it holds in the usual models is MHD 6.6 (notes).
* **1.3** I compared the list with "Removing Q-sets" and the T columns of the table in `universe-combinations.md` (read): product of Cohen or random reals, length w1, Suslin iterations, last step with a Souslin tree, countable supports by MHD, collapse from a power row. Each is covered: (c), (c), (f), (d), (g), (a) with (e). The special methods for cells 5 and 7 plain S concern rows without a Souslin tree, and are not claimed.
  In the last step with a tree the notes force with one member of a pair, so a Souslin tree is left, as 1.1 needs.
* **2.1.** If B has no accumulation point in Y_{c+w}, it has finitely many points in each W_k, so it meets infinitely many, and φ_B is defined. If φ_B(n_i)<=h(n_i)=n_{i+1}, some k in [n_i,n_{i+1}) has a point of B among the first n_{i+1} points of W_k; so B meets E_i for almost all i. (h may be increased to be strictly increasing with h(n)>n.)
  The set I exists: each block meets infinitely many W_k, and there are countably many blocks, so choose I thin. Q_0 contains the E_i for i in I. The conditions on the Q_l are those of theorem S(a). f codes the pair (g,B), and F decodes g from f, so F is fixed before g. "Borel on each level" is A2. Correct.
  The remarks after the proof of 2.1 were not checked.

## A5. Section 3 and theorem 4.1
**Cell 6, N fails.** Power T: compiled rule. Plain T: the notes' model adds random reals and then forces with one of two trees, so 1.2(d) and 1.1 apply; 1.2(c) applies already to the random reals. Power S and plain S: nothing is forced after the measure algebra, and it is homogeneous and nonseparable, as Moore's theorem asks. That N cannot hold in power T is the compiled rule.

**4.1.**
*The poset.* log_{b_n} h(n)=n+1, so the full tree is a condition. If the successors of a node are divided into at most b_n>=2 classes, one class loses at most 1 in the norm. So the usual pure decision ("nodes above which a tree with norms >=K decides τ") and the fusion work, with finite fronts: proper and bounding, of size aleph1 under CH. Removing one successor at each node makes y eventually different from a given old x. The set of x eventually different from y is meagre, so the old reals become meagre.
**(★).** Let all nodes of length m_n decide x(n). Go down from length l+1 to l. A node of length l+1 has the values x(n), j<=n<=l<m_n, if the upper levels are already thinned. The number of such tuples is at most the product of E_j(n), n<=l, which is <=E_j(l)^{l+1}<=E_l(l)^{l+1}=b_l, as E_j increases in both arguments and j<=l. So each node is thinned once and loses 1.
Afterwards x(n) is decided by the nodes of length n (or by the stem). There are at most N_n of them, and N_n<=g(n)^{1/k} for n+1>=k. The condition for the bound L, restricted to a smaller level L', is one for L'; so König's lemma gives one tree. S is computed from the condition and the name, so it is old. **Correct.** The argument works over each intermediate model, since h, g, E_j are fixed in the ground model.
*Transitivity.* S(n)⊆E_j(n) is a number below E_{j+1}(n). Correct.
*Form for `localizesIn_iteration` (read: `Class.lean`, `ClassIterate.lean`).* Let the wide widths be the c with (c(n)+1)^k>=g(n) for all n, for some k. If e is wide and e>=1, let r be the integer part of the fourth root; then r>=1, r^4<=e<(r+1)^4, so (r+1)^{4k}>=(e+1)^k>=g, and r is wide. For n+1>=k we get c(n)>=N_n+1. For the finitely many smaller n decide x(n) first.
The bounds are the functions below some E_j; they are closed under b↦2^b. Miller forcing localizes by the Laver property, and posets without new reals trivially.
*cov(M).* |S(n)|<=g(n)<2^{g(n)}/2, as g>=3. The sets {x : x(n) in S(n) for almost all n} are meagre, and by CH there are aleph1. Correct.
*s=b=aleph1.* Read: `ProperPreservation/Intervals.lean`, `CreatureModel/LocalTests.lean`, `CreatureModel/Iteration.lean` (`last_model`), and the statement of `rowPreserving_miller`. Property kept, for a real a and countable N: each set D in N[G] of pairs ([l,m),c) with unbounded l contains a pair such that a has the constant value c on [l,m).
It gives s=aleph1 (intervals of one point) and b=aleph1 (intervals [n,f(n))). *Bounding steps:* one value c occurs with unbounded l. Let f(n) bound the right end of the first such interval beyond n, and let F>=f be in the smaller model. a is constant with value c on [n,F(n)) for infinitely many n, so on an interval of D. This needs only "proper and bounding", which PT_h and P(𝒳) satisfy.
Miller forcing is the compiled theorem; the limit is `csIter_bounding_splitting`, whose hypothesis is the one-step property for each iterand. So nothing special to the coding posets of 9 with a Q-set is used. **Correct.**
*Other values.* d>aleph1 by Miller reals. A set of aleph1 reals lies in an intermediate model, so non(M)>aleph1. c=aleph2; 2^{aleph1}=aleph3 stays by the aleph2-c.c. d>aleph1 excludes a partition; b=aleph1 refutes the Borel conjecture; hence also t=aleph1.
N and SH: part 3, 4.1 (checked in `perfect-normality-check-5.md`) asks for proper iterands with the aleph2-p.i.c. and P(𝒳) at the stages of cofinality w1. This holds. Plain row: part 3, 4.2, plain rows. Its proof uses only 4.1's hypotheses and c=aleph2. The collapse adds no sequences of length w1, so there is still no uncountable Q-set. **Correct.**

# Part B. weak-diamond-more.md, sections 2.2, 2.3, 3.2, 1.2

## B0. Errors and repairs first
No checked statement is false, and no gap remains.
1. **2.2, hypothesis missing: |X|=aleph1.** It is used for "F has a decreasing base of length w1", for the count of the sets [q]\[p] in (2), and in (4) ("points are ordinals <w1"). HS and regular alone are not shown to give |X|<=aleph1. In 2.3 it holds: E_a and Z are subsets of the model M_a of size aleph1, and they are uncountable or compact.
2. **2.2(4), one sentence to add.** The choice of the guessed names X and F must be made so that they lie in N_0∩N_1; then h fixes them. As in ENS the clause "h is the identity on N_0∩N_1" is needed.

| Item | Verdict |
|---|---|
| 2.2 (1), (2), (5) | CORRECT with |X|=aleph1 |
| 2.2 (3) | CORRECT |
| 2.2 (4) | CORRECT AFTER REPAIR (items 1, 2) |
| 2.3 Reflection (i)-(iii), (a), (b), and K | CORRECT, given Shapirovskii's theorem (from memory) and part 4, 7.1-7.3 (`perfect-normality-check-7.md`) |
| 2.3 for the rows 2B Q S and 6B Q S | CORRECT, given the iterations of part 3, 4.2 (checked in check-5) |
| 2.3, "Plain rows" | NOT CHECKED |
| 3.2 | CORRECT; the consequence on data with (M), (O) uses part 8, 2.3 and 3.3 |
| 1.2 | CORRECT, a second proof of part A's theorem 4.1 |

## B1. Search for contradictions: none found
* K is refuted in ZFC by b=aleph1 and by a Souslin tree. Both rows of 2.3 have b>aleph1 and SH.
* The values file has K false in universes of both rows (`full-qset-borel-nosouslin`, `full-qset-measured-nosouslin`). These are other universes, in which a guessed space is protected.
* Part 4, 7.6 shows that property (P) with b>aleph1 gives cov(M)>aleph1, so sequences of open sets cannot be used in 2B, 6B. The new proof uses a pi-base of one point in the one closed set A_N, and no property (P). Points of countable character come from CH in V[G_a] and Cech-Pospisil, not from cov(M)>aleph1. No conflict.
* Compact S-spaces exist under CH, so at each stage there are K counterexamples. The posets kill only the noncompact countably compact pieces found in them; new spaces appear later. No conflict, as CH fails in the last model.
* 3.2 does not say that L holds, so it does not conflict with L false in 11 power S (part 12). The space there must have uncountable traces.
* 1.2 uses single random reals, not a nonseparable algebra at the end; Moore's theorem does not apply.

## B2. 2.2, steps (3) and (4)
*Preliminaries.* 𝓕 is closed under countable intersections by countable compactness and maximality; so the small sets are a sigma-ideal containing the points, and the closure of a large set is in 𝓕. By HS closed sets are closures of countable sets, so with |X|=aleph1 and CH |𝓕|<=aleph1.
**(3).** ban(f) is small and in N, so a member of 𝓕∩N, hence A_N, misses it. x in V∩A_N lies in f(y) for a large set of y. V∩f(y)∩A_N is a neighbourhood of x in A_N, so it contains a member of the countable pi-base; one member V_m∩A_N serves a large set, by the sigma-ideal. A V' with closure in V∩V_m which meets A_N exists by regularity. cl(V')∩A_N⊆V_m∩A_N⊆f(y), and A_N is the intersection of the A_k, so by countable compactness cl(V')∩A_k⊆f(y) for some k; one k serves a large set. Correct. V, V' need not be in N, and N does not know the pi-base; neither is needed.
**(4).** *What h fixes.* A countable set of ordinals <w1 in N_0 is a subset of N_0, so h fixes it. A member of 𝓕∩N_0 is the closure of such a set, so h fixes it, 𝓕∩N_0=𝓕∩N_1, and A_N and (A_k) are common. For a condition p in N_0, h(p) has the same s and A, and other promises. (3) may be used for promises of N_1, by elementarity of N_1.
*Step n.* The restricted promise belongs to p_n or h(p_n), so its domain is large. (2) is applied in N_0 to p_n with A_{p_n}∩A_k. The member A of 𝓕 found there is in N_0, so contains A_N, and V_{n+1} is a neighbourhood of a point of V_{n+1}∩A_N. The countable set Q is in N_0, so q is in N_0. All later points are in V_{n+1} and in A_{p_{n+1}}⊆A_k. Correct.
*Lower bound.* s=∪s_{p_n}; cl[s]⊆cl[p_0]∪cl(V_0) is small; A=A_N∩A_z for a suitable z; the promises are those of all p_n, h(p_n) and their restrictions. For f in p_i the set {y : all points after p_i lie in f(y)} contains the large set found when f was treated. The bound is below all p_n and h(p_n), so it decides G∩N_0 and G∩N_1=h''(G∩N_0). So total properness and the aleph2-p.i.c. hold.
**(1), (2), (5)** were read as well. In (2) the set {x_z} is large since x_z is in A_z, and a large set is not countable. If [q]\[p] is empty nothing has to be shown. In (5) a point is chosen in the given member of 𝓕 outside the countably many small sets ban(f). Correct.

## B3. 2.3
*Guessing.* The posets have size <=aleph2 and the aleph2-c.c. For a club of a the antichains which decide the first a bits of a name are coded below a and lie in P_a. So Diamond on cofinality w1 guesses subsets of w2, though P_a may have size aleph2.
**(i)** A countable infinite subset of E_a in V[G_a] is in M_a. E is compact, so M_a contains a limit point. Correct.
**(ii)** A left-separated w1-sequence, with basic neighbourhoods, remains one. Correct.
**(iii)** For compact spaces the pi-character is at most the tightness (Shapirovskii, from memory). For any Y⊆E pass to the compact set cl(Y): a pi-base at y in cl(Y) has nonempty traces on the dense set Y. So all subspaces of E have countable pi-character. Y_0 is a countable set of ordinals <a, so in M_a. The indices are countable ordinals, so the countable set of indices is in M_a and in V[G_a].
If O is a neighbourhood of y, take O' with cl(O')⊆O and B_n∩Y_0⊆O'; then B_n∩Y⊆cl(B_n∩Y_0)⊆O. Correct.
*Compactness of E_a.* Otherwise E_a satisfies all hypotheses of 2.2 (size aleph1: a countable, countably compact regular space is compact). The discrete subspace is witnessed by basic open sets and stays uncountable, against HS of E. Correct.
**(a)** E_a is compact of size <=aleph1<2^{aleph1}, so Cech and Pospisil give z of countable character in E_a. The countable family of basic sets is in M_a, and M_a believes that the closures meet in {z}; by elementarity this is true in W. A G_delta point of a compact space has countable character. For a closed G_delta set H⊆E use the statement for H, which is again compact and HS, with its own guess. There is no circle: (a) is proved for all E from the first use of 2.2, before K is considered.
**(b)** The proof of part 4, 7.1(b) needs a point of countable character in the compact HS set C'. (a) gives it. Correct.
**K.** Part 4, 7.3 uses b>aleph1 in W (for the P-ideal and for the function r; both are reflected to V[G_a], where b=aleph1), and 7.1(b). It does not use cov(M). P(𝓘) adds no countable sets, so (iii) holds for Z⊆X_a in V1, with the same M_a. Z is HS since a left-separated sequence would persist to W, regular, countably compact, not compact, of size aleph1. CH holds in V1. So 2.2 applies, and X is not HS in W. Contradiction. Correct.
**The rows.** The new posets are totally proper with the p.i.c., and come before the iterands that add reals. The preserved properties of both iterations speak of reals of N[G], and V1 has the reals of V[G_a]. P(𝒳) still works: a relevant space of V[G_a] stays relevant when no countable sets are added. So N, SH, the Q-set and the cardinals are as in part 3, 4.2.

## B4. 3.2
**Extension step.** As in part 8, 3.1(1): if some p' excluded a restriction of t, one in M would, and t would be free for it. Several K in one tuple make no difference; C(s_j) is computed in K_j. Finitely many tuples are treated as one.
**Lower bounds.** Each promise has an unbounded node t^U at level δ, among countably many; it is kept free. Correct. S^K is among the promises, and a new K may be added to every condition.
**Z^K can be made smaller.** If no extension has a smaller Z^K, then for each basic V meeting Z^K the condition with Z^K\V fails for all large e, so one U in G fails for unboundedly many e. V is determined by fewer than w1 coordinates, so C(s|e) either misses V or lies in it, and only members of s which belong to K can lie in V in the relevant sense. So V belongs to U in the sense of the text.
Compactness of a finite power of Z^K gives x^U; the countably many entries are dense in Z^K. A separable closed subset of K lies in some cl{x_c : c<d}, against C(s)⊆Z^K for an unbounded s. Correct.
**p.i.c.** If K in N_0 and h(K')=K for some K' in N_0, then K is in N_0∩N_1, so K'=K. So a coordinate is shared only if it is fixed. Z^K is coded by a countable set of basic open sets, as K is HL; so h fixes it. Freeness for a promise depends only on its own coordinates. So the union of p_w and h(p_w) is a condition. Correct.
**Iteration.** K and (x_d) are coded by aleph1 reals. "Countable" and "left-separated" are absolute as w1 is kept, and "not HL" goes up. Total properness keeps d=aleph1 and all values of the row. Correct.
*For the consequence:* with x_d=q_d⌢1⌢0… the open set {z : z(d)=1} separates x_d from the earlier points, so the sequence is left-separated, and its traces are countable (part 8, 3.3).

## B5. 1.2
Read: section 5 of `axioms-check-10.md`, and the summary of `axioms-check-13.md`, which confirms it. I checked again: existence of good functions, the two consequences, the step for random forcing (Markov and Borel-Cantelli), the step for Miller forcing (the three parts of the sum add up to at most 11/12 of δ), and fairness for both. For P(𝒳) only "totally proper" is used. non(M)>=cov(N)=aleph2 by random reals added cofinally.
Both posets are proper of size aleph1 at their stages, so part 3, 4.1 applies. Correct.

## C. Values
Set to `checked: true`: `gently-miller-wide-notree-power`, `gently-miller-wide-notree`. Added, as the file had no entries for 2.3: `pi-character-qset-borel-nosouslin` (2B Q S) and `pi-character-qset-measured-nosouslin` (6B Q S), with N and K true.
Not changed: the comment at the end of the yaml which lists 'WB, ~O => ~N', 'X => WB', 'WB => E' as not checked. All three stand and may be moved to `rules:`. 3.2 is not a value of a property, and has no entry.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.

*Note on tools.* `tools/universe_rows.py` reads the copies under `notes/forcing/universe-principles/`. If the working file has not been copied there, its counts say nothing about the four entries above. I compared these by hand with the entries of the same rows and with the rules on N and K in the working file, and found no conflict.
