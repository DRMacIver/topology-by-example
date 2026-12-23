# Referee report on `perfect-normality-6.md`

Read: sections 0-3 of part 6, with parts 1-5 and `perfect-normality-check-7.md` as background; the Lean files named in section 7. No Lean was compiled.

## 1. Verdicts (errors first)

| Item | Verdict |
|---|---|
| 3.1(c), Lemma 3.1 | **GAP as stated** (hypothesis cov(N)>aleph1). **CORRECT AFTER REPAIR** with cov(N_{w1})>aleph1, N_{w1} the null ideal of 2^{w1}. The two hypotheses are not equivalent (Kunen and van Mill). Section 4 |
| 3.1, last sentence ("fails in the models of 11 and 11P with cov(N)=aleph2") | **GAP**, same cause: needs cov(N_{w1})=aleph2 in the model |
| 3.1(a), "heuristic" | the conclusion is right; full proof in section 5. If d=aleph1, there are aleph1 lists as in 2.2 iff non(M)=aleph1 |
| 2.2 lists | CORRECT |
| 2.3 existence of N_d | CORRECT; simpler process of length w in section 2 |
| 2.4 main property | CORRECT |
| 2.5 not HS | CORRECT |
| 2.6 HL | CORRECT |
| 2.7, Theorem 2.1 | **CORRECT**. 2.7 can be dropped: K itself is not separable (section 3) |
| 2.8 consequences | CORRECT (rule ~M => ~L). More is true: **~M => LC** |
| Lemma 3.2 | CORRECT for zero-dimensional Z; one definition to add (section 4) |
| Lemmas 1.1, 1.2 | CORRECT |
| 3.1(b) | correct as a remark (Fubini, for jointly measurable N) |
| Section 0 | (K => (a)) correct. The converse rests on part 4, 7.4, which I did not read again |

I could not refute Theorem 2.1. The proof is complete and elementary.

## 2. Reconstruction of 2.2-2.4

**2.2.** For fixed (Y,m), Clop(Y) is countable. Let G be nonmeagre in Clop(Y)^w, |G|=aleph1. For closed F pick f(j) clopen, F⊆f(j), m(f(j)\F)<2^{-j} (F is a decreasing intersection of clopen sets). {g : g(j)≠f(j) for almost all j} is a countable union of closed nowhere dense sets, so some g in G equals f infinitely often. OK.

**Objection 1: coding across all stages at once.** The attack would be: a nonmeagre set gives, for each closed set, *one* good index, but HL needs good behaviour at *almost all* stages (this is what stopped part 5, 1.3).
It fails, for this reason. The lists for K_e are chosen when K_e exists, from the same nonmeagre set transported by an enumeration of Clop(K_e). They are aleph1 lists l^e_a, and no list has to know a later stage. A closed F⊆K_e is captured by one l^e_a. *Every* d>max(e,a) has (e,a) among its countably many requirements, so *every* such N_d respects l^e_a. The quantifier "all but countably many d" comes from the bookkeeping, not from genericity. Nothing is assumed about sets coded later: a closed subset of K_d, d>e, is served by the lists of K_d.
No list for the limit K is needed, because in 2.6 only closed subsets of the K_e are used.

**Objection 2: capturing happens only infinitely often.** This is enough: (Reg) holds for almost all j, so some j has both.

**2.3, N_d.** The requirements are countably many: e<=d, a<max(d,1), U in Clop(K_d). Every list is summable, so the n_t exist. A *simplification, also better for Lean*: enumerate the pairs (t,j), j>=n_t, as i -> p_i with every pair occurring infinitely often. Put P_0=K_d; P_{i+1}=P_i\A_{p_i} if m(P_i∩A_{p_i})<r_{p_i}, else P_{i+1}=P_i; N=∩P_i.
- N is closed. A pair removes positive measure at most once, as afterwards P_i∩A_p is empty. So the measure removed is at most the sum of all r_p, which is <1/2 by choice of the n_t.
- If N∩A_p is not empty, p was never removed, so m(P_i∩A_p)>=r_p for infinitely many i, hence m(N∩A_p)>=r_p (continuity from above). QED
The factor 2 in (Reg) is not needed; r_j suffices in 2.4 (below).

**2.4.** Let l^e_a capture F, d>max(e,a), U in Clop(K_d). Then e<=d and a<max(d,1). Let A_j=U∩p^{-1}(C_j). Choose j with F⊆C_j, m_e(C_j\F)<r_j and (Reg). If N_d∩U∩p^{-1}(F) is not empty, neither is N_d∩A_j, so
r_j <= m_d(N_d∩A_j) <= m_d(N_d∩U∩p^{-1}(F)) + m_d(p^{-1}(C_j\F)), and the last term is m_e(C_j\F)<r_j. So the middle term is positive. QED

**Limit stages.** For a limit d, K_d is the inverse limit of a countable system of compact metrizable spaces with surjective maps (surjective because K_c×{0}⊆K_{c+1}); each clopen set comes from an earlier stage, so the m_c define a finitely additive measure on Clop(K_d), which extends uniquely to a Borel probability. At d=w1 the same gives a Radon measure m on K; it is not used in 2.6.

**Strict positivity.** The list l^0_0 (C_j=K_0) is among the requirements of every d>=0, because a<max(d,1) allows a=0 at d=0. By 2.4 with F=K_0, N_d∩U is empty or of positive measure for all d and all clopen U. Induction as in 2.6(i) with S=K_0 shows that every nonempty open subset of K has positive measure. Correct. HL does not need this.

## 3. Reconstruction of 2.5-2.7

**2.6.** F⊆K closed, F_d=p_d[F].
- F_{d'}⊆p^{-1}(F_d) for d<d', so m_d(F_d) decreases and is constant from some e0 on. x=F_{e0}, x_d its preimage; F_d⊆x_d and the measures are equal.
- e1>=e0 is such that 2.4 holds for x for all d>=e1. S = support of m_{e1} restricted to x: S⊆x, m(x\S)=0, nonempty relatively open subsets of S have positive measure.
- (i) Successor: W=V×{0} ∪ (V'∩N_d)×{1} clopen in K_{d+1}. If (V×{0})∩S_{d+1} is not empty, V∩S_d is not empty, so has positive measure, and the copy 0 carries at least half of it. If (V'×{1})∩S_{d+1} is not empty, V'∩N_d∩x_d is not empty (S_d⊆x_d), so has positive measure by 2.4; x_d\S_d is null (preimage of x\S), so m_d(V'∩N_d∩S_d)>0, and half of it lies in copy 1. Limit: a clopen set comes from an earlier stage. OK.
- (ii) If z in P\F, take a clopen b∋z of a stage d>=e1 disjoint from F. Its image b' meets S_d and misses F_d. So m_d(F_d) <= m_d(x_d)-m_d(b'∩S_d) < m_d(x_d), against d>=e0. OK.
- (iii) x\S is relatively open in x, so a countable union of closed null sets Z_n. By 2.4 with U=K_d there is e>=e1 such that N_d misses the preimage of every Z_n for all d>=e. A point over Z_n is therefore never split after e. If z in K, p_e(z) in F_e: either p_e(z) in S_e and z in P⊆F; or p_e(z) in x_e\S_e lies over some Z_n, z is the only point of K over p_e(z), and F contains a point over p_e(z). So F=p_e^{-1}(F_e) is a G_delta. OK.
- All closed sets are G_delta, so all open sets are sigma-compact, so K is HL and perfectly normal.

**2.5** is correct (q_d exists since N_d is not empty; an initial segment of a left-separated sequence is relatively closed).

**2.7** is correct, but unnecessary. *K is not separable:* let D⊆K be countable. For z in D the point p_0(z) is a closed null subset of K_0, so by 2.4 N_d misses its preimage for all but countably many d. So there is e such that all members of D have coordinate 0 at every d>=e. The nonempty clopen set "coordinate e is 1" misses D. QED
The same argument shows that every point of K has only countably many coordinates 1. So **K is a Corson compactum**, and the clopen sets U_d="coordinate d is 1" are aleph1 distinct nonempty clopen sets, point-countable, which with the clopen sets of 2^w separate the points. This is a space of Lindelöf cones in the sense of the library. Hence:

**Theorem 2.1'. If non(M)=aleph1 then LC holds (`ConeSpaces.LindelofCones`).** So ~M => LC, and LC => ~L, ~Co are already proved in Lean. The finite selections of the strong form are *not* obtained.
Weight: K⊆2^w×2^{w1}, so weight <=aleph1, and not aleph0, since K is not HS.

## 4. Lemmas 3.1, 3.2, 1.1, 1.2

**Lemma 3.1, the error.** The proof uses "V_a is not covered by aleph1 null sets, as cov(N)>aleph1 (for a measure of type <=aleph1)". For a measure of Maharam type aleph1 what is needed is that 2^{w1} is not covered by aleph1 null sets, cov(N_{w1})>aleph1. Always cov(N_{w1})<=cov(N), but the converse fails: Kunen and van Mill, *Measures on Corson compact spaces*, Fund. Math. 147 (1995), p. 63 (read): if 2^w is the union of aleph1 null sets so is 2^{w1}, "but the converse need not hold; for example, it fails in the model obtained by iterating, with finite support, adding single random reals". The spaces concerned are of this type: in section 2 the sets U_d have measure >=1/4 and each new one is far from all earlier ones, so m has type aleph1.
*Whether the statement itself fails in such a model I did not decide.* Kunen and van Mill say (p. 62) that they do not know whether failure of MA(aleph1) for measure algebras, i.e. cov(N_{w1})=aleph1, gives a Corson L-space with a nonseparable measure.

**Repair. Lemma 3.1'.** *If cov(N_{w1})>aleph1, every compact HL space K of weight <=aleph1 with a strictly positive Borel probability m is separable.*
Proof. (1) *Let (B_c : c<w1) be measurable sets of positive measure in 2^k with the product measure, and let aleph1 null sets be given. Some point outside these null sets is in uncountably many B_c.* Shrink the B_c to Baire sets and enlarge the null sets to Baire null sets; each depends on countably many coordinates, so we may take k=w1.
For b<w1 choose a countable set I_b of indices >b such that A_b=∪{B_c : c in I_b} has the largest possible measure v_b. By maximality A_{b'}\A_b is null for b<b'. The v_b are positive and do not increase, so they are constant from some b0 on. So A_{b0}\A_b is null for all b>=b0.
A Baire set A of positive measure is not covered by aleph1 null sets: A depends on a countable set J of coordinates. The union of its translates by the countably many points of 2^{w1} which are 1 at finitely many places, all in J, has measure 1 by the zero-one law. So a cover of A by aleph1 null sets would give, by translation and one more null set, such a cover of 2^{w1}.
Apply this to A=A_{b0}, the given null sets and the sets A_{b0}\A_b, b>=b0. There is a point outside the given null sets which is in A_b for all b>=b0, so in uncountably many B_c.
(2) *Any aleph1 sets of positive m-measure have an uncountable subfamily all of whose finite intersections have positive measure.* By Maharam's theorem the measure algebra of m is, up to the values of the measure, that of a countable sum of points and spaces 2^k. Uncountably many of the sets have positive trace on one summand; a point is trivial. For 2^k apply (1) to representatives, the given null sets being the finite intersections which are null.
(3) Let {y_d : d<w1} be dense, E_d=cl{y_c : c<d}, V_d=K\E_d. If K is not separable all V_d are nonempty and open. Choose nonempty open W_d with cl(W_d)⊆V_d. m(W_d)>0, so there is an uncountable I such that {W_d : d in I} has the finite intersection property. By compactness there is z in all cl(W_d), d in I, so in all V_d, as the V_d decrease. But K is first countable, so the union of the E_d is closed and dense, so it contains z. Contradiction. QED
The measure of V_d and atoms play no part. The result is a special case of Borodulin-Nadzieja and Plebanek, *Measures on Suslinean spaces* (arXiv 1511.04979, read: Theorems 4.2, 4.4, attributed there to Fremlin, Cichoń and Kamburelis): cov(N_{w1})>w1 implies that every compact space supporting a measure, of pi-weight <=w1, is separable.
If m has countable type, cov(N)>aleph1 is enough (Fremlin, *Measure Theory* 5, 525X(b), read: w1 is a precaliber of a measurable algebra of countable type if cov(N_w)>w1).
*Consequence for part 6:* replace "cov(N)=aleph2" by "cov(N_{w1})=aleph2". This holds after adding aleph2 random reals with the product measure algebra. For countable-support iterations of single random forcing it must be proved; an iterand which adds aleph1 random reals at once (the measure algebra of 2^{w1}) gives it by reflection.

**Lemma 3.2.** Correct. Add: in the extension Z means the Stone space of the ground model algebra Clop(Z) (for general Z the closure in the cube). Details: HL gives ccc. A nonempty open subset of a separable set is separable, so each E_d is closed nowhere dense. The generic filter contains a clopen b disjoint from E_d, and "b is disjoint from {y_c : c<d}" is absolute, so z is not in the closure of {y_c : c<d} computed in the extension. {y_d} is still dense. If Z is HL in V[G], z has a countable base, so z is in the closure of a countable subset, which by ccc lies in some {y_c : c<d}. Contradiction. Weight aleph1 is used only for the dense set of size aleph1.

**Lemma 1.1.** Correct. In (1): the sets B_e are among countably many at each earlier stage, so pressing down applies; thin so that W_e is from a stage below the next member. By induction each nonempty clopen C⊆B from a stage <=e meets both W_e and its complement, since p_e(C) is a nonempty open subset of both images. So B maps onto 2^{w1}, which is not countably tight. (2) is correct.
**Lemma 1.2.** Correct.

## 5. The bound for the method (proof of 3.1(a))

**Proposition.** *Suppose there are aleph1 lists on 2^w (usual measure m) such that every closed set is captured by one. Then for every H:w->w\{0} there are aleph1 functions g in the product of the H(n) such that each f in it agrees infinitely often with one of them. If moreover d=aleph1, then non(M)=aleph1.*
Proof. Partition w into intervals J_k with |J_k|=4^k. Let A_k be disjoint clopen sets with m(A_k)=2^{-k-1}, and for s in Q_k=∏_{n∈J_k}H(n) let D_{k,s}⊆A_k be clopen, of relative measure 1/2 and independent for different s. For f let F_f be the complement of ∪_k (A_k\D_{k,f|J_k}), a closed set. If C contains F_f and m(C\F_f)<2^{-k-3}, then f|J_k is the only s with D_{k,s}⊆C, because m(D_{k,s}\D_{k,f|J_k})=2^{-k-3} for the others.
Let (C_j,r_j) be a list with sum R. For almost all j let k(j) be the largest k with r_j<=2^{-k-3}; so k(j)->infinity and r_j>2^{-k(j)-4}, and at most R·2^{k+4} many j have k(j)=k, which is <=4^k for k>=k0. If there is a unique s with D_{k(j),s}⊆C_j, call it s_j. For k>=k0 give the j with k(j)=k different places n_j in J_k, and let g(n_j)=s_j(n_j), g=0 elsewhere. If the list captures F_f, then for infinitely many j s_j=f|J_{k(j)}, so g(n_j)=f(n_j).
If d=aleph1, take aleph1 functions H which dominate everything; together we get aleph1 functions such that every f in w^w agrees infinitely often with one. By Bartoszyński's theorem non(M)=aleph1. QED
So in cells 11 and 11P there are never aleph1 lists for all closed sets; 2.1 cannot be weakened there without changing (Reg). In general the least number of lists lies between cov(N) and non(M): from lists capturing the points, the sets limsup{C_j : m(C_j)<2r_j} are null and cover.

## 6. Test against models and literature

1. **MA(aleph1)**: non(M)>aleph1. Consistent.
2. **cov(N) and cov(N_{w1})**: K is a Corson compactum with a strictly positive nonseparable measure. By Kunen-van Mill, Theorem 1.1 (read) such a space exists iff cov(N_{w1})=aleph1. Rothberger: cov(N_{w1})<=cov(N)<=non(M). So 2.1 predicts nothing false.
3. **Kunen-van Mill, Theorem 4.4** (read): an L-space with a measure for which every closed nowhere dense G_delta is null and second countable gives cof(N)=aleph1. The present K need not have this property: closed null sets are metrizable, but closed nowhere dense sets may have positive measure. No contradiction with non(M)=aleph1<cof(N).
4. **Random reals over MA(aleph1)**: non(M)>=b>aleph1 there (measure algebras are bounding, so b stays large). L holds in this model by part 1, theorem 9.2; the source is Todorčević, *Random set-mappings and separability of compacta* (Topology Appl. 74 (1996) 265-274). **I could read only search extracts of it**, not the paper (403): its set-mapping principle SM~_{w1} implies that every perfectly normal compact space is separable, and it answers Arhangel'skii's Problem 17 (can a Luzin *space* be used to construct a nonseparable perfectly normal compactum?) negatively, with a Sierpiński set as Luzin space in the density topology. A Sierpiński set gives non(N)=aleph1, not non(M)=aleph1. By contrast a Luzin set of *reals* gives non(M)=aleph1, so by 2.1 it does refute L. This is no contradiction, but the wording should be kept apart in any write-up.
5. **Cohen model**, and any extension by Cohen reals: there is a Souslin tree, so ~L anyway.
6. **Miller model**: non(M)=aleph1, 2.1 gives ~L also in the SH version (cell 10 S).
7. **PFA(S)[S]**: b=aleph2 (from memory), so non(M)>aleph1. Consistent.
8. **s, b <= non(M)**: the L-models of cells 3 Q S (s>aleph1), 7, 9 (cov(N) or non(M) large) have M. I ran the author's script (`val6.py`, read-only): "models with L and ~M: []". The cells with ~M are 8, 10, 12, 12P (and CH), as he says; the 12 new rows are their S rows.
9. **Is 2.1 known?** Read: Plebanek, arXiv 2012.01849 (introduction; hypothesis cof(N)=aleph1, credited to Kunen-van Mill, Theorem 1.2); Kunen-van Mill (whole paper; they ask what follows from cov(N_{w1})=aleph1 alone); Borodulin-Nadzieja-Plebanek (sections 1, 4); Gruenhage's two-manifolds paper (introduction: a Luzin set of reals gives a perfectly normal nonmetrizable *manifold*); Fremlin 523F. Four searches for compact L-spaces with non(M), Luzin sets or nonmeagre sets. No source with hypothesis non(M)=aleph1 was found, and none contradicting it. This does not show that the theorem is new.

## 7. Order of lemmas for Lean

The library space `Twisted K` with the measure `mass K` (`Theorems/LindelofCones/{Coordinates,Tower}.lean`, `OpenProblems/Resolved/LindelofCones/Space.lean`) is the same construction with N_a = `K a`, a closed set depending on the coordinates below a. No inverse limits are needed. Only the choice of `K a` and the use of `avoid` change. All below in namespace `ConeSpaces`; `Pt`, `Det`, `Clop`, `cyl`, `mass`, `trunc` as there. Statements are not compiled.

**L1. Lists.**
```lean
/-- ℵ₁ summable lists of clopen sets capture all closed sets. -/
structure CapturesClosed (μ : Measure Pt) (s : Set OmegaOne) (r : ℕ → ℝ≥0∞)
    (C : OmegaOne → ℕ → Set Pt) : Prop where
  clop : ∀ ξ j, C ξ j ∈ Clop s
  capture : ∀ F, IsClosed F → Det s F → ∃ ξ, ∃ᶠ j in atTop, F ⊆ C ξ j ∧ μ (C ξ j \ F) < r j

def ClosedLists : Prop := ∀ r : ℕ → ℝ≥0∞, (∀ j, 0 < r j) → ∀ (μ : Measure Pt) (s : Set OmegaOne),
  IsProbabilityMeasure μ → s.Countable → ∃ C, CapturesClosed μ s r C

theorem closedLists_of_nonmeagre (h : meagreUniformityNumber = ℵ₁) : ClosedLists
```
Reuse: `countable_clop`, `exists_exhaustion` (applied to Fᶜ, then complements), `Clop.compl`, `measurableSet_of_isClosed`, `RearrangementNumber.exists_frequently_eq_of_not_isMeagre` (`Theorems/LeafBundle030.lean`), `mk_omegaOne`. The nonmeagre set of size ℵ₁ comes from `csInf_mem` as in the proof of `boundingNumber_le_meagreUniformityNumber` (`Axioms/CichonDiagram.lean`). One fixed summable `r` serves for all lists.

**L2. Existence of N (section 2, process of length ω).**
```lean
theorem exists_regular (μ : Measure Pt) [IsProbabilityMeasure μ] {s : Set OmegaOne}
    {ι : Type*} [Countable ι] (A : ι → ℕ → Set Pt) (hA : ∀ i j, A i j ∈ Clop s)
    {r : ℕ → ℝ≥0∞} (hr : ∑' j, r j ≠ ∞) :
    ∃ L : Set Pt, IsClosed L ∧ Det s L ∧ μ L ≠ 0 ∧
      ∀ i, ∀ᶠ j in atTop, (A i j ∩ L).Nonempty → r j ≤ μ (A i j ∩ L)
```
Reuse: `ENNReal.exists_pos_sum_of_countable'`, `ENNReal.tendsto_sum_nat_add`, `isClopen_of_mem_clop`, `measurableSet_of_mem_clop`, `tendsto_measure_iInter_atTop`, `Nat.unpair` for an enumeration in which every pair recurs. This is the only new combinatorial proof.

**L3. The tower.**
```lean
structure ListTower (K : OmegaOne → Set Pt) : Prop where
  closed : ∀ a, IsClosed (K a)
  det : ∀ a, Det (Iio a) (K a)
  ne_zero : ∀ a, mass K (K a) ≠ 0
  pos : ∀ b F, IsClosed F → Det (Iio b) F → ∃ a' ≥ b, ∀ a ≥ a', ∀ c ∈ Clop (Iio a),
    (c ∩ K a ∩ F).Nonempty → mass K (c ∩ K a ∩ F) ≠ 0

theorem ClosedLists.exists_listTower (h : ClosedLists) : ∃ K, ListTower K
```
Copy of `SmallCovers.exists_tower`: `exists_rec`, `trunc`, `trunc_congr`, `mass_congr`; at stage a apply L2 with ι = `Iic a × Iic a × Clop (Iio a)` and `A (b, ξ, c) j = c ∩ C (mass (trunc b K)) b ξ j` (countable by `OmegaOne.countable_Iic`, `countable_clop`). `pos` is 2.4: combine `∃ᶠ` with `∀ᶠ`, then r j ≤ mass(c∩C∩K a) ≤ mass(c∩K a∩F)+mass(C\F).

**L4. Point-countable cones.**
`theorem ListTower.exists_mem_cone`, `ListTower.cone_injective`, `ListTower.isClosed_twisted`: the proofs for `Tower` use only `closed`, `det`, `ne_zero`; copy them or restate them for a common weaker structure.
`theorem ListTower.countable_cone (h : ListTower K) (y : Twisted K) : {a | y ∈ cone K a}.Countable`. As in the library take e strictly increasing with y (e n) = true and U n = `cyl (e '' Iio n) y`; mass (U n) ≤ 2⁻ⁿ by `two_mul_mass_le`. New end: F = ⋂ n, U n is closed, of mass 0, and depends on `Iio (succ b)`; `pos` with c = univ gives K a ∩ F = ∅ for late a, but y lies in it when y a = true.

**L5. Positive measure above a closed set (2.6(i)).**
```lean
theorem ListTower.mass_cyl_ne_zero (h : ListTower K) {G : Set Pt} {b : OmegaOne}
    (hG : IsClosed G) (hGd : Det (Iio b) G)
    (hR : ∀ a ≥ b, ∀ c ∈ Clop (Iio a), (c ∩ K a ∩ G).Nonempty → mass K (c ∩ K a ∩ G) ≠ 0)
    (y : Twisted K) (hy : y.val ∈ G) (F : Finset OmegaOne) :
    (∃ e ∈ F, b ≤ e ∧ y.val e = true) → mass K (cyl F y.val ∩ G) ≠ 0
```
Same induction as `Tower.mass_cyl_ne_zero`, shorter: in the case y e = true use `hR` and `mass_true_ne_zero`; in the case false `mass_false_ne_zero`.

**L6. HL.** `theorem ListTower.hereditarilyLindelofSpace (h : ListTower K) : HereditarilyLindelofSpace (Twisted K)`. `exists_countable_essential` is reused unchanged. In `Tower.exists_countable_subfamily` replace the use of `avoid` by `pos` for G = (⋃₀ V)ᶜ and L5. The proof of `Tower.hereditarilyLindelofSpace` then carries over word for word. This replaces 2.6(ii),(iii).

**L7. Conclusion.**
```lean
theorem ListTower.isConeSpace (h : ListTower K) : IsConeSpace (Twisted K) (cone K) fun _ ↦ univ
theorem ClosedLists.lindelofCones (h : ClosedLists) : LindelofCones
theorem UniversePrinciple.LC_of_not_M (h : ¬ UniverseProperty.M) : LC
theorem UniversePrinciple.L_imp_M (h : UniverseProperty.L) : UniverseProperty.M
```
Reuse: `M_iff` with `aleph_one_le_meagreUniformityNumber`, or `not_meagreUniformityNumber_eq_imp_M`; `LC_imp_not_L`; `LindelofCones.exists_not_separableSpace` and `IsConeSpace.not_separableSpace` (`ConesNotSeparable.lean`). `L_imp_M` is `by_contra fun hm ↦ LC_imp_not_L (LC_of_not_M hm) h`.

*Economy.* A lemma `Tower.listTower : Tower K → ListTower K` (from `avoid`, `support` and `exists_exhaustion`: for late a, K a ∩ F = K a ∩ R with R in Clop) would let L4-L6 replace the old proofs; `Tower` is then needed only for the finite selections. Since `CN => ~M` is proved (`CN_imp_not_M`), `CN => LC` also follows from L7.

## 8. Changes wanted in part 6
1. Lemma 3.1 and the sentence after it: cov(N_{w1}) in place of cov(N) (section 4).
2. 3.1(a): replace the heuristic by the Proposition of section 5.
3. 2.8: state ~M => LC; ~M => ~L is then a consequence, and `values-normality.yaml` can use it for LC in the rows with ~M.
4. Optional: r_j for 2r_j, N_d in w steps, and nonseparability of K itself in place of 2.7.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
