# Property B: every completely normal compact Hausdorff space is sequentially compact (negation of TBE-OP-1343)

Status labels as in the brief: PROVED HERE, PUBLISHED (read), PUBLISHED (not read), LEAN, GUESS, HEURISTIC.
Work in progress; saved as I go.

## 0. Sources read so far
* Lean: `Spaces/CompactHausdorffFedorchuk.lean` (structure, `exists_fedorchukData`, `decodeSet`, `exists_stage_decode_pair`,
  `fiber_subset_closure_of_decode`, `disjoint_closure_proj_of_separated`, `completelyNormalSpace_XSet`), award file of 1343,
  `OpenProblems/Resolved/QueryEngineHalfAwardsDiamondA.lean` (`tbe_op_1343`).
* Dow, *Compact C-closed spaces need not be sequential* (webpages.charlotte.edu/~adow/Cclosed.pdf): sections 1-2 read (Props 2.1, 2.2, Cor 2.3 with proofs).
* Tall, *PFA(S)[S] and countably compact spaces* (arXiv 1607.04368): sections 1-4 read. Reports Nyikos' list (Nyikos, *Hereditary normality versus
  countable tightness in countably compact spaces*, Topology Appl. 44 (1992) 271-292; NOT read, only Tall's report): Nyikos' Statement 1 is exactly B;
  Tall proves it from PFA(S)[S] (supercompact); Nyikos 1.3(1) (free sequences in separable countably compact T5 spaces are countable) "follows from q = aleph1".
* Dow-Eisworth, *CH and the Moore-Mrowka problem* (arXiv 1409.0579): abstract read. CH is consistent with every regular space of hereditarily
  countable pi-character being C-closed; hence CH + A (no large cardinals).
* Second referee report `compact-convergence-check-2.md`, section 3 (principle LS), checked below.

## 1. How the diamond counterexample works, and where diamond is used (PROVED HERE, reading the Lean proof)
The space is an inverse limit X = lim X_a (a < omega1) of compact metrizable zero-dimensional X_a, X_{a+1} obtained by replacing one scheduled point
p_a of X_a by a Cantor set via a locally constant map on the complement of its fibre. Complete normality is proved from two facts:
(i) X is hereditarily separable; (ii) for every countable C and every bound mu there is a stage lam > mu such that the full lam-fibre over every
accumulation point (in X_lam) of pi_lam(C) lies in cl C. Given separated A, B with countable dense C, E, take lam above a stage separating C from E;
then pi_lam(A), pi_lam(B) are separated in the metrizable X_lam, and preimages of separating open sets separate A and B.

**Where diamond is used beyond CH.** CH gives the bookkeeping (`sched`, `enumProj`). Diamond is used once, in `exists_stage_decode_pair`: at a stage lam
the guess must equal the lam-projection of the given countable set C *exactly*, with no gap between the stage at which the set is known and the stage
at which it is handled. A CH enumeration of countable subsets of the X_b would handle a set S in X_b only at a later stage a > b; between b and a
accumulation points of S may already have been split, and the lifts of C may concentrate on part of a split fibre, so (ii) cannot be secured.
Diamond thus serves to guess, for an arbitrary subset of omega1 (the code of C), its initial segment at the stage itself.

**CH alone does not refute B (LEAD).** Dow-Eisworth give CH + A. CH gives 2^aleph1 > c, hence J (LEAN), and A, J => B (LEAN). So CH + B is
consistent, by a model not in the library (countable-support iteration of totally proper posets over a model of CH; no large cardinals).

## 2. Independent check of the referee's principle LS (section 3 of `compact-convergence-check-2.md`)

**Verdict: the theorem "LS implies a completely normal, hereditarily separable compactum which is not sequentially compact" is CORRECT
(PROVED HERE, reconstructed step by step). LS holds in 2, 5b, 9, 9a, 9c, 9e (product Cohen or measure algebra over a ground with k^omega = k),
in 3 (CORRECT, assuming ADS at aleph_omega in L, PUBLISHED not read: square implies ADS), in A and A1 (CORRECT AFTER REPAIR 1), and in 9b, 9d
(REPAIR 2: these models are random extensions followed by forcing with a Souslin tree, which the referee did not treat).**
So **B fails (and A fails) in 2, 3, 5b, 9, 9a-9e, A, A1** with the hypothesis LS.

Checks of the individual steps (notation of the report; X_g = omega u 2^g, levels g_s, sides C^i_s):
* *Compactness of X_{g+1}.* The map x -> (x|g, (1_{C^0_s}(x))_s) into X_g x 2^{2^g} is injective with closed image: at a limit point (t, sigma) with t a node,
  the coordinates s != t converge to c_s(g_s(t)) because g_s is locally constant on X_g \ {s} (the V^s_n are clopen), and sigma(t) chooses t0 or t1.
  A neighbourhood base of ti is p^{-1}(V^t_n) cap C^i_t: other constraints C^j_{s'} are locally constant near t and are absorbed. So X_{g+1} is first
  countable; X_g is first countable for g < omega1 (countable inverse limits). Correct.
* *Remark (levels depend only on s and o(x,s)).* For b < o the point x is in C^{s(b)}_{s|b}; at b = o it is not; for b > o membership is
  c_{s|b}(g_{s|b}(x|b)) = s(b), and by induction g_{s|b}(x|b) depends only on s|b and o. Correct, and the levels are computed in L[s, (c_{s|b}), (e_b)].
* *(a)* Correct: N = {g_{x|g}(k) : k in B} is infinite (B converges to x|g in X_g) and lies in M(B, x|g).
* *(b), (c)* Correct. In (c) the induction needs y|g in cl(Y0|g \ {y|g}) at every g >= g*, which holds at successors by the splitting of the level set
  (it lies in M(z, y|g) because o(x, y|g) = o(x|g0, y|g0) is computed from z), and at limits because no x in Y0 has x|g0 = y|g0.
* *(d)* Correct. A G_delta minus a countable set is G_delta (intersect with the open sets X \ {y}).
* *(e)* Correct. In the first subcase of "all Y|g countable", choose the subsequence with o(y,r) strictly increasing by recursion: the values attained
  below a given index are countable, so larger values occur at larger indices. In the second subcase the club is the set of closure points of
  w -> sup_y o(y, y_w) and of b -> (least index at which each value of Y|b first occurs). For the coding, let H(e) be the *indexed* sequence (y_w|e)_{w<e};
  then Y_d|d is computable from H|d, so M(Y_d|d, t) is contained in M(H|d, t) and E_{H|d} serves.
* *(f)* Correct. Points of P have no integer; distinct restrictions to g0 make p|g* a limit of the other points of H0|g*; X \ P is sigma-compact
  regular, hence normal.
* *LS in the product models.* Correct. Two details: the injection j is chosen by recursion with j(a) outside S_a u j[a] (|S_a u j[a]| < k for any k);
  a(t) is never an index of a restriction of t, since distinct nodes have distinct least indices. A random real over a model takes both values infinitely often on
  every infinite set of that model; for the measure algebra on k coordinates, r_i is random over V[G restricted to S] for i not in S.
* *LS in model 3.* The ADS argument and the pressing-down argument for the last clause are correct (two d < d' with i_d = i_{d'} is impossible since
  i_d is in W_d, a subset of W_{d'}, while i_{d'} is in no earlier W_e).
* **REPAIR 1 (models A, A1).** The report takes a(t) to be "a stage at which t and its restrictions have appeared". It must be an *injective* choice,
  for otherwise c_t = c_{t|b} when t and t|b appear together. Take a injective with w.a(t) above the stage at which t appears; there are aleph2 blocks
  and each stage has only aleph1 nodes (CH in the intermediate models), so recursion gives such an a. With this, the blocks of t and of all t|b are distinct, E_z
  (nodes whose block meets the countable stage set S of z) is countable, and the last clause goes through (block of t meets N implies a(t), hence t and |t|, in N).
* *Preservation through the stages of S (models A, A1), checked in detail.* Write c for the block real of t, Cohen over V[G_{S cap w.a(t)}]. The property
  "c contains infinitely many and misses infinitely many of the sets of any sequence of disjoint finite nonempty sets of M" passes to M[r] with r random over M[c]
  (the report's Borel-Cantelli argument, correct: distinct J_k give distinct I_j). At a limit stage of countable cofinality of the S-subiteration: given p and a name
  for (I_k), put p below some stage alpha of S; in V[G_{S cap alpha}] choose conditions r_n of the quotient deciding I_{k_n} = I'_n with I'_n disjoint from the earlier
  I'_m (possible because the I_k are disjoint); c contains infinitely many I'_n; P_S is a complete suborder of the full iteration, so r_n is compatible with the
  full generic below alpha and forces I_{k_n} inside c. Density gives the claim. So the report's limit step is correct.
* **REPAIR 2 (models 9b, 9d).** These add a further forcing with a Souslin tree. It adds no countable sets, so HC, the nodes 2^{<omega1}, the reals c_t, the
  models M(z,t) and the sets E_z are unchanged, and only the last clause (H from omega1 to HC is new) needs an argument. In the product models
  E_z = {t : j(a(t)) in supp z} is *additive*: with S_d = union of supp H(e), e < d, the function e -> l(e) = sup{|t| : j(a(t)) in supp H(e)} + 1 is a function
  from omega1 to omega1 in the final model, and at every limit closure point d of it every node of E_{H|d} has length below d. So LS holds in 9b, 9d.
  **General lemma (PROVED HERE): LS in this additive form is preserved by every forcing that adds no new countable sets of ordinals.**

**Corollary (PROVED HERE): B fails in 2, 3, 5b, 9, 9a, 9b, 9c, 9d, 9e, A, A1.** In the power models of this list (5b, 9a, 9c, 9e, A1) this is consistent
with Jones' lemma: the space is hereditarily separable.

## 3. Obstruction: ground-model Fedorchuk-type spaces gain convergent sequences when a real is added (PROVED HERE)
Approach (a) of the task: take the diamond compactum K of L and reinterpret it in an extension (Sacks, Miller, Laver over L).
**Lemma.** Let K = lim X_a (a < omega1) be an inverse limit in V of compact metrizable zero-dimensional X_a in which X_{a+1} differs from X_a only over one
point p_a (the bonding map is injective off the fibre of p_a, and the new coordinate is a locally constant function g_a on the complement of that fibre),
as in the Lean construction. In any extension V[r] by a new real, K (reinterpreted as the inverse limit of the reinterpreted X_a, equivalently the Stone space
of the same Boolean algebra) has a nontrivial convergent sequence.
*Proof.* The fibre of p_a in X_a consists of points whose stage-1 coordinate is a ground real; so a point z of X_1 whose coordinate is a new real is never in a
split fibre, and has a unique lift L(z) in K, defined stage by stage by the (absolute) locally constant g_a. Choose new reals z_n -> z in X_1 (flip bit n of
a new z). For each a, if pi_a L(z_n) -> pi_a L(z), then since pi_a L(z) is off the closed fibre of p_a and g_a is locally constant there,
pi_{a+1} L(z_n) -> pi_{a+1} L(z); limits are clear. So L(z_n) -> L(z) in the product topology. QED
**Consequence.** No countermodel to B can be obtained by reinterpreting a ground compactum built with countably many splittings per stage in a model
that adds reals. A counterexample built in the ground must split continuum many points at each stage (as the LS space does, which splits every node),
or be built in the final model. Together with Dow's Corollary 2.3 (ground countably tight compacta of weight < k become sequentially compact after k Cohen
reals), approach (a) is closed for Cohen reals by a theorem and for all real-adding forcings for Fedorchuk-type spaces. This is an obstruction, not a missing lemma.

## 4. What a counterexample must look like (ZFC, PROVED HERE unless marked)
**4.1 Reduction.** B fails iff there is a completely normal compactification bw of the countable discrete space w in which no sequence of w converges.
*Proof.* If K is completely normal compact and (d_n) has no convergent subsequence, pass to an infinite relatively discrete subset D of its range. D is open
in cl D: if U_d is open with U_d cap D = {d}, then U_d cap cl D lies in cl(U_d cap D) = {d}. So cl D is a compactification of the discrete D, completely normal
(a subspace), and no sequence of D converges. The converse is clear. QED
**4.2 Constraints on such K = w u R.** Every cl(a), a infinite in w, is again such a compactification, so each constraint holds for all of them.
1. *Character.* For x in R the trace filter {U cap w : U a neighbourhood of x} has no pseudo-intersection (it would converge to x). A filter with SFIP generated by
   fewer than p sets has one, so **chi(x, K) >= p for every x in R**, and w(K) >= p. Also **w(K) >= s** (LEAN, `seqCompactSpace_of_basis_lt_splittingNumber`),
   and **|K| >= 2^t** (Dow, Prop. 2.1 of *C-closed*, proof read), indeed |K| >= n(w*) (Dow's remark, not checked).
2. *Spread (Jones).* If F is a discrete subset of K, then Y = K \ (cl F \ F) is open (F is open in cl F), hence separable, and normal; F is closed discrete in Y.
   For S in F separate S and F \ S in Y by disjoint open U_S, V_S; then x in F lies in cl(U_S cap w) iff x in S. So S -> U_S cap w is injective and
   **2^|F| <= c**. Hence **2^aleph0 < 2^aleph1 implies that K has countable spread**, hence countable tightness (for compacta t = F <= s).
3. *Tightness.* Under J, K is countably tight (J is exactly the separable case).
4. *First countability.* If K were hereditarily Lindelof it would be perfectly normal, so first countable (points are G_delta in a compactum), so sequentially compact.
   So **K is not hereditarily Lindelof**; it has a right-separated omega1-sequence.
5. *MA(aleph1).* Szentmiklossy's theorem (PUBLISHED, not read; stated in Juhasz's surveys): under MA(aleph1) every compact countably tight space without uncountable
   discrete subspaces is hereditarily Lindelof. With 3 and 4: **under MA(aleph1) and J a counterexample contains an uncountable discrete subspace**, and
   by 2 this needs 2^aleph1 = c (true under MA(aleph1)).
**Rule (PROVED HERE from the cited theorem).** Let SPR say "every separable completely normal compactum has countable spread" and SZ say "every compact countably
tight space with countable spread is hereditarily Lindelof". **SPR and SZ imply B**: by 4.2.2-4 a counterexample would have countable spread, hence be countably
tight, hence (SZ) hereditarily Lindelof, a contradiction. SPR follows from 2^aleph0 < 2^aleph1 (4.2.2); SZ follows from MA(aleph1) (Szentmiklossy, not read).
SPR implies J. The LS space and the diamond space are compact S-spaces, so they violate SZ, as they must.

## 5. The remaining models: attempts and points of failure

### 5.1 Sacks (B, B1) and Miller (13, 13a): towards not B
*Attempt 1: LS itself.* Fails, and this is an obstruction for LS as stated: M(z,t) always contains L, and in these models some P-point U of L generates an ultrafilter
(Sacks and Miller forcing and their countable-support iterations preserve P-points; PUBLISHED, not read). Every real c contains or misses a member of U, so no c_t splits
all sets of M(z,t). (The referee's pigeonhole argument is a second form of the same obstruction.)
*Attempt 2: weaken LS to what the proof uses.* The proof never needs c_t to split all of M(z,t): (a) needs, for each B converging to a branch x, one node on x whose real
splits the level image N = g_{x|g}[B]; (b)-(f) need, for each countable z, that the real of every node s of length at least some g_z < omega1 splits the level set
N_s(z). Call this LS-. The pigeonhole obstruction does not apply, because N_s(z) depends on s through o(x,s) and the earlier reals c_{s|b}. *Missing lemma:* a choice of
c_s, s of length g, made by recursion on g in the final model, such that for every countable z only nodes of length below g_z fail. The difficulty is that the c-many
requirements at level g are indexed by c-many z, so the recursion must anticipate countable sets that are only coded later. I could not supply it; it is a missing lemma,
not a refutation.
*Attempt 3: c_t depending only on |t|, chosen by a parametrized diamond* (diamond(non(M)) and diamond(cof N) hold in these models, MHD 6.6). The referee reports that the points of a set of
branches that branch only at levels of one colour form an uncountable discrete subspace, so complete normality fails. I checked the idea but not the details. Obstruction for this
form; what to try next is c_t depending on |t| and on a countable amount of t (for example on t restricted to a club guessed by the diamond).
*Attempt 4: reinterpreting the diamond space of L.* Closed by the Lemma of section 3 (new reals give convergent sequences).

### 5.2 Sacks and Miller: towards B
*Attempt.* Reflection: a counterexample K in V[G_{omega2}] is the inverse limit of its traces K_a in V[G_a], a < omega2 of cofinality omega1, each of weight aleph1 in a model of CH.
A subsequence converging in K_a need not converge in K_b, b > a; repeating builds a tower of length omega2 in w, which needs pseudo-intersections at limits of cofinality omega1.
Here t = aleph1, so this fails unless the iteration adds a pseudo-intersection to these specific towers. *Missing:* a preservation theorem saying that a Sacks (or Miller) real
adds a sequence converging in a given ground compactum of this kind; Section 3 gives one for Fedorchuk-type spaces, but LS-type spaces split every point at every stage and the argument does not apply.
Also, B fails under diamond, and diamond and these models share u = r = s = aleph1 and the parametrized diamonds of MHD, so any positive proof must use c = aleph2 itself (HEURISTIC).

### 5.3 Laver (11, 11a)
Here b = aleph2, so r >= b gives r = u = aleph2 and the P-point obstruction of 5.1 is absent; s = aleph1 (Dow, *Laver forcing and converging sequences*, introduction, read).
*Attempt (not B).* A dominating real d over V[G_a] gives a real c splitting every infinite set of V[G_a] (cut w into the intervals [m_k, m_{k+1}), m_{k+1} = d(m_k) + 1,
and take the even ones; every ground set meets almost all intervals). Put c_t = the real obtained from the Laver real of a stage a(t) after the appearance of t. Then c_t splits
every set of M(z,t) whenever a(t) is later than the stage of z. *Failure:* the countable-support iteration has no analogue of removing a coordinate, so the exceptional set E_z is
the set of nodes with a(t) before the stage of z: aleph1 nodes, of unbounded lengths, and (c), (d) need all exceptional nodes below a fixed countable length. A missing lemma
(an iterable "splitting over everything except a bounded part"), not an obstruction.
*Attempt (B).* Dow's Theorem 12 (CH; Efimov space of weight aleph1 in the Laver model, statement read) shows that Laver reals do not add convergent sequences to the Stone space of
the ground Cohen algebra. That space is the Stone space of a ground algebra and is not known to be completely normal; it gives no information on B (it is a further reason why reflection
plus "new reals add convergent sequences" cannot work in general).

### 5.4 Models with t > aleph1 (4, 6, 6b, 7a, 8, 8a, 10) and model 7b
* LS fails: it implies s = aleph1 (the c_t split every set outside a countable exception, so aleph1 of them form a splitting family). In 7b s > aleph1 as well.
* Constraints (4.2): weight >= s = c in the models with c = aleph2; every remainder point has character >= p, which is c in 4, 6, 6b, 7a, 8, 8a.
* **8, 8a** (J holds by OCA(aleph1)): a counterexample is countably tight, of weight c, with all remainder points of character c, and (MA(aleph1), 4.2.5) with an uncountable
  discrete subspace F of size aleph1. With F one gets, for each S in omega1, d_S in w with x_a in cl(d_S) iff a in S (4.2.2). I tried to turn this into a Q-set or an OCA
  colouring as in J (compact-convergence 5.2-5.3); that argument needs the x_a to be limits of convergent sequences from w, which here is false by assumption. Missing lemma:
  an OCA(aleph1) or MA(aleph1) argument that refutes uncountable discrete subsets of separable completely normal compacta (that is, SPR). By the rule of section 4, SPR would give B in 4, 6, 6b, 7a, 8, 8a, 10.
* **6, 6b** (J fails by NSV towers): the known witnesses to not J are one-point compactifications of gamma(A), which are sequentially compact: a set a in w either meets some A_alpha
  infinitely (and then has a convergent subsequence in the metrizable compact part) or converges to the added point. So they give nothing for B.
* **7b** (p = aleph1 < b, s; 2^aleph1 > c): SPR holds (Jones), so a counterexample is countably tight with countable spread and weight >= s; by the rule, SZ in 7b would give B there. I could not decide SZ in 7b.
* **4, 7a, 10**: as 8 without J; nothing further.

## 6. Values and hypotheses

| Model | B | hypothesis | status |
|---|:-:|---|---|
| 1, 5a | - | diamond | LEAN |
| 2, 5b, 9, 9a, 9c, 9e | - | LS | PROVED HERE (check of the referee's proof) |
| 3 | - | LS (needs ADS at aleph_omega in L) | PROVED HERE modulo PUBLISHED (not read) |
| 9b, 9d | - | LS, preserved by Souslin tree forcing (repair 2) | PROVED HERE |
| A, A1 | - | LS (repair 1) | PROVED HERE |
| 12 | + | PFA, t = c, OCA(aleph1) | LEAN |
| B, B1, 13, 13a, 11, 11a | ? | attempts 5.1-5.3 | unsettled; four attempts for not B, two for B, failure points recorded |
| 4, 6, 6b, 7a, 7b, 8, 8a, 10 | ? | 5.4; B would follow from SPR (with SZ from MA(aleph1)); in 7b from SZ | unsettled |

**Rules (ZFC).** diamond => ~B (LEAN); LS => ~B, ~A (PROVED HERE); A, J => B (LEAN); SPR, SZ => B (PROVED HERE, SZ from MA(aleph1) PUBLISHED not read);
2^aleph0 < 2^aleph1 => SPR => J (PROVED HERE); a counterexample is never hereditarily Lindelof (4.2.4); under MA(aleph1) and J it has an uncountable discrete subspace (4.2.5).
**Candidate principles.** LS (in additive form, 2); SPR; SZ.
**Leads (not in the library).** CH + B: Dow-Eisworth (CH + A) with J from CH. B from PFA(S)[S] (Tall, arXiv 1607.04368, section 4, read; supercompact).

## 7. Literature searched
Web searches: compact hereditarily normal not sequentially compact with Cohen reals; Nyikos' problem on compact T5 spaces under PFA; Nyikos 1992 (only citations and a highlight list found:
"every separable, compact, hereditarily normal space is countably tight" is discussed there; full text not obtained); Dow-Eisworth (abstract); Dow-Fremlin (random reals, statement only;
PDF not readable); Koszmider, *Forcing minimal extensions of Boolean algebras* (abstract: consistent compact S-spaces all of whose infinite closed subspaces have weight lambda; complete normality
not stated); Juhasz-Szentmiklossy, *Convergent free sequences* (abstract). Read in full or in the sections named: Dow, *C-closed* (sections 1-2); Tall, arXiv 1607.04368 (sections 1-4);
Dow, *Generalized side-conditions and Moore-Mrowka* (Theorem 0.1, section 1.1); Dow, *Laver forcing and converging sequences* (introduction, statements of Theorems 11, 12).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
