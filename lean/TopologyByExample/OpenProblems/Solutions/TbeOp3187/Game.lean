/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# The picker wins the discrete selection game on `C_p(X, [0, 1])`

Let `X` be a compact Hausdorff space and `F ⊆ X` a set without isolated points (every
neighbourhood of a point of `F` contains another point of `F`) containing a point `p` with a
countable neighbourhood base. Then Player P has a winning strategy in V. V. Tkachuk's discrete
selection game `CD(C_p(X, [0, 1]))`: in round `n` Player O names a nonempty open set `Uₙ` and P
answers with a point `fₙ ∈ Uₙ`; P wins when `{fₙ}` is closed and discrete
(`isDiscretelyGSelective_of_crowded`).

The argument adapts the proof of Theorem 5.49 of V. V. Tkachuk, *`C_p`-theory in 2022*,
Questions and Answers in General Topology 41 (2023), which treats zero-dimensional crowded
pseudocompact `X`. The adequate-set bookkeeping, the enlargement step `(∗)` and the final
compactness argument follow that proof. The agents' own changes: the clopen pieces are replaced
by pairwise disjoint closed neighbourhoods `E m` of points of `F` converging to `p`
(`exists_blocks`), and the answers are built from Urysohn functions (`exists_cp_eqOn`) instead of
finite-valued locally constant functions, so zero-dimensionality is not needed. Not claimed as
new; not checked by a human.

Outline. Fix an antitone open base `V k` at `p`. A set `W` is *adequate* if it is open and every
`interior (E m) \ closure W` meets `F` (`Adequate`). Each round enlarges the adequate set
`W` to cover the finite support of a basic neighbourhood inside `Uₙ`
(`exists_adequate_union`), and answers with a function that agrees with a point of `Uₙ` on that
support, is `0` on `E (2j) \ W` and `1` on `E (2j+1) \ W` for `j ≤ n`. Given any `f`, compactness
yields `a ∈ E (2N)` and `b ∈ E (2N+1)` outside every `Wᵢ`, with `N` chosen so that `f` varies
little on `V N`; then all answers from round `N` on stay away from `f` at `a` or `b`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3187

open OpenProblems.QagtPartQ3 (CpUnitInterval IsDiscretelyGSelective)

variable {X : Type} [TopologicalSpace X]

/-! ### Facts about `C_p(X, [0, 1])` -/

/-- Every nonempty open subset of `C_p(X, [0, 1])` contains a point `g` and a finite set `Q` such
that every function agreeing with `g` on `Q` lies in the open set. -/
theorem exists_center (U : {U : Set (CpUnitInterval X) // IsOpen U ∧ U.Nonempty}) :
    ∃ g : CpUnitInterval X, ∃ Q : Set X, Q.Finite ∧
      ∀ h : CpUnitInterval X, (∀ i ∈ Q, h.val i = g.val i) → h ∈ U.val := by
  obtain ⟨g, hg⟩ := U.property.2
  have hU : U.val ∈ 𝓝 g := U.property.1.mem_nhds hg
  rw [nhds_induced, Filter.mem_comap] at hU
  obtain ⟨s, hs, hsU⟩ := hU
  rw [nhds_pi, Filter.mem_pi] at hs
  obtain ⟨Q, hQ, t, ht, hQt⟩ := hs
  refine ⟨g, Q, hQ, fun h hh ↦ hsU (hQt fun i hi ↦ ?_)⟩
  change h.val i ∈ t i
  rw [hh i hi]
  exact mem_of_mem_nhds (ht i)

/-- In a normal space, a member `g` of `C_p(X, [0, 1])` can be modified to be `0` on a closed set
`A` and `1` on a disjoint closed set `B`, keeping its values on a closed set `S` disjoint from
both. -/
theorem exists_cp_eqOn [NormalSpace X] (g : CpUnitInterval X) {A B S : Set X} (hA : IsClosed A)
    (hB : IsClosed B) (hS : IsClosed S) (hAB : Disjoint A B) (hSAB : Disjoint S (A ∪ B)) :
    ∃ h : CpUnitInterval X, (∀ x ∈ S, h.val x = g.val x) ∧ (∀ x ∈ A, (h.val x : ℝ) = 0) ∧
      ∀ x ∈ B, (h.val x : ℝ) = 1 := by
  obtain ⟨u, hu0, hu1, hu⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
  obtain ⟨v, hv0, hv1, hv⟩ := exists_continuous_zero_one_of_isClosed (hA.union hB) hS hSAB.symm
  set φ : X → ℝ := fun x ↦ v x * (g.val x : ℝ) + (1 - v x) * u x with hφ_def
  have hφ : ∀ x, φ x ∈ Icc (0 : ℝ) 1 := by
    intro x
    obtain ⟨hv0', hv1'⟩ := hv x
    obtain ⟨hu0', hu1'⟩ := hu x
    obtain ⟨hg0, hg1⟩ := (g.val x).property
    have h1 := mul_nonneg hv0' hg0
    have h2 := mul_nonneg (sub_nonneg.2 hv1') hu0'
    have h3 := mul_le_mul_of_nonneg_left hg1 hv0'
    have h4 := mul_le_mul_of_nonneg_left hu1' (sub_nonneg.2 hv1')
    constructor <;> nlinarith
  have hgc : Continuous fun x ↦ (g.val x : ℝ) := continuous_subtypeVal.comp g.property
  have hφc : Continuous φ := by
    simp only [hφ_def]
    fun_prop
  refine ⟨⟨fun x ↦ ⟨φ x, hφ x⟩, hφc.subtype_mk _⟩, fun x hx ↦ ?_, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · apply Subtype.ext
    simp [hφ_def, hv1 hx]
  · simp [hφ_def, hv0 (Or.inl hx), hu0 hx]
  · simp [hφ_def, hv0 (Or.inr hx), hu1 hx]

/-- In a `T₁` space, a set that meets some neighbourhood of every point in a finite set is closed
and discrete. -/
theorem isClosed_and_isDiscrete_of_finite {Z : Type*} [TopologicalSpace Z] [T1Space Z]
    {S : Set Z} (h : ∀ z, ∃ H ∈ 𝓝 z, (H ∩ S).Finite) : IsClosed S ∧ IsDiscrete S := by
  constructor
  · refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun z hz ↦ ?_)
    obtain ⟨H, hH, hfin⟩ := h z
    filter_upwards [hH, hfin.isClosed.isOpen_compl.mem_nhds fun hz' ↦ hz hz'.2] with y hy hy'
      hyS
    exact hy' ⟨hy, hyS⟩
  · refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun y hy ↦ ?_
    obtain ⟨H, hH, hfin⟩ := h y
    have hfin' : ((H ∩ S) \ {y}).Finite := hfin.sdiff
    have hmem : H ∩ ((H ∩ S) \ {y})ᶜ ∈ 𝓝 y :=
      inter_mem hH (hfin'.isClosed.isOpen_compl.mem_nhds fun h' ↦ h'.2 rfl)
    obtain ⟨u, hu, huo, hyu⟩ := mem_nhds_iff.1 hmem
    refine ⟨u, huo, Subset.antisymm (fun z ⟨hzu, hzS⟩ ↦ ?_) ?_⟩
    · by_contra hzy
      exact (hu hzu).2 ⟨⟨(hu hzu).1, hzS⟩, hzy⟩
    · exact singleton_subset_iff.2 ⟨hyu, hy⟩

/-! ### Recursion along histories -/

/-- The state reached by applying `step` successively to the moves `h 0, …, h n`. -/
def histState {α β : Type*} (s₀ : β) (step : β → α → β) : (n : ℕ) → (Fin (n + 1) → α) → β
  | 0, h => step s₀ (h (Fin.last 0))
  | n + 1, h => step (histState s₀ step n fun i ↦ h i.castSucc) (h (Fin.last (n + 1)))

/-- An invariant preserved by `step`, with a property of the last move, holds along every
history. -/
theorem histState_induction {α β : Type*} {s₀ : β} {step : β → α → β} (I : β → Prop)
    (R : α → β → Prop) (h₀ : I s₀) (hs : ∀ s a, I s → I (step s a) ∧ R a (step s a)) :
    ∀ n h, I (histState s₀ step n h) ∧ R (h (Fin.last n)) (histState s₀ step n h)
  | 0, _ => hs _ _ h₀
  | n + 1, _ => hs _ _ (histState_induction I R h₀ hs n _).1

/-! ### The blocks `E m` -/

/-- In a regular space, a point `p` with a countable neighbourhood base has an antitone base of
open sets. -/
theorem exists_open_antitone_basis (p : X) [(𝓝 p).IsCountablyGenerated] :
    ∃ V : ℕ → Set X, (∀ k, V k ∈ 𝓝 p) ∧ (∀ s ∈ 𝓝 p, ∃ k, V k ⊆ s) ∧ Antitone V ∧
      ∀ k, IsOpen (V k) := by
  obtain ⟨V, hV⟩ := (𝓝 p).exists_antitone_basis
  refine ⟨fun k ↦ interior (V k), fun k ↦ interior_mem_nhds.2 (hV.mem k), fun s hs ↦ ?_,
    fun i j hij ↦ interior_mono (hV.antitone hij), fun k ↦ isOpen_interior⟩
  obtain ⟨k, -, hk⟩ := hV.toHasBasis.mem_iff.1 hs
  exact ⟨k, interior_subset.trans hk⟩

variable {p : X} {F : Set X} {V : ℕ → Set X}

/-- Points other than `p` eventually leave the closures of a base at `p`. -/
theorem exists_notMem_closure [RegularSpace X] [T1Space X]
    (hVb : ∀ s ∈ 𝓝 p, ∃ k, V k ⊆ s) {y : X} (hy : y ≠ p) : ∃ k, y ∉ closure (V k) := by
  obtain ⟨t, ht, htc, hty⟩ :=
    exists_mem_nhds_isClosed_subset (isOpen_compl_singleton.mem_nhds hy.symm)
  obtain ⟨k, hk⟩ := hVb t ht
  exact ⟨k, fun h ↦ hty (closure_minimal hk htc h) rfl⟩

/-- A finite set avoiding `p` misses the closure of some member of an antitone base at `p`. -/
theorem exists_disjoint_closure [RegularSpace X] [T1Space X]
    (hVb : ∀ s ∈ 𝓝 p, ∃ k, V k ⊆ s) (hVa : Antitone V) {P : Set X} (hP : P.Finite)
    (hpP : p ∉ P) : ∃ K, ∀ y ∈ P, y ∉ closure (V K) := by
  have : ∀ y ∈ P, ∃ k, y ∉ closure (V k) := fun y hy ↦
    exists_notMem_closure hVb fun h ↦ hpP (h ▸ hy)
  choose! k hk using this
  obtain ⟨K, hK⟩ := (hP.image k).bddAbove
  exact ⟨K, fun y hy hyK ↦ hk y hy (closure_mono (hVa (hK ⟨y, hy, rfl⟩)) hyK)⟩

/-- Pairwise disjoint closed sets `E m ⊆ V m` avoiding `p`, each a neighbourhood of a point
of `F`. -/
theorem exists_blocks [RegularSpace X] [T1Space X] (hpF : p ∈ F)
    (hF : ∀ x ∈ F, ∀ U ∈ 𝓝 x, ∃ y ∈ U ∩ F, y ≠ x) (hVn : ∀ k, V k ∈ 𝓝 p)
    (hVb : ∀ s ∈ 𝓝 p, ∃ k, V k ⊆ s) (hVa : Antitone V) (hVo : ∀ k, IsOpen (V k)) :
    ∃ E : ℕ → Set X, (∀ m, IsClosed (E m)) ∧ (∀ m, (interior (E m) ∩ F).Nonempty) ∧
      (∀ m, E m ⊆ V m) ∧ (∀ m, p ∉ E m) ∧ Pairwise fun i j ↦ Disjoint (E i) (E j) := by
  have hc : ∀ k, ∃ c ∈ V k ∩ F, c ≠ p := fun k ↦ hF p hpF (V k) (hVn k)
  choose c hcF hcp using hc
  choose k' hk' using fun k ↦ exists_notMem_closure hVb (hcp k)
  set nxt : ℕ → ℕ := fun k ↦ max (k + 1) (k' k)
  set ks : ℕ → ℕ := fun m ↦ nxt^[m] 0 with hks_def
  have hks_succ : ∀ m, ks (m + 1) = nxt (ks m) := fun m ↦ Function.iterate_succ_apply' _ _ _
  have hks_mono : StrictMono ks := strictMono_nat_of_lt_succ fun m ↦ by
    rw [hks_succ]; exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
  have hks_ge : ∀ m, m ≤ ks m := fun m ↦ hks_mono.le_apply
  have hcm : ∀ m, c (ks m) ∉ closure (V (ks (m + 1))) := fun m h ↦
    hk' (ks m) (closure_mono (hVa (by rw [hks_succ]; exact le_max_right _ _)) h)
  have hO : ∀ m, V (ks m) \ closure (V (ks (m + 1))) ∈ 𝓝 (c (ks m)) := fun m ↦
    ((hVo _).sdiff isClosed_closure).mem_nhds ⟨(hcF _).1, hcm m⟩
  choose E hE hEc hEO using fun m ↦ exists_mem_nhds_isClosed_subset (hO m)
  refine ⟨E, hEc, fun m ↦ ⟨c (ks m), mem_interior_iff_mem_nhds.2 (hE m), (hcF _).2⟩,
    fun m ↦ (hEO m).trans (sdiff_subset.trans (hVa (hks_ge m))), fun m hpm ↦ ?_, ?_⟩
  · exact (hEO m hpm).2 (subset_closure (mem_of_mem_nhds (hVn _)))
  · refine (pairwise_disjoint_on E).2 fun i j hij ↦ disjoint_left.2 fun x hxi hxj ↦ ?_
    have : x ∈ V (ks (i + 1)) :=
      hVa (hks_mono.monotone (Nat.succ_le_of_lt hij)) ((hEO j hxj).1)
    exact (hEO i hxi).2 (subset_closure this)

/-! ### Adequate sets -/

/-- A set `W` is adequate (for the blocks `E` and the set `F`) if it is open and each
`interior (E m) \ closure W` meets `F`. -/
def Adequate (F : Set X) (E : ℕ → Set X) (W : Set X) : Prop :=
  IsOpen W ∧ ∀ m, ((interior (E m) \ closure W) ∩ F).Nonempty

/-- A nonempty open-in-`F` set of a set without isolated points is not contained in a finite
set. -/
theorem exists_mem_inter_notMem [T1Space X] (hF : ∀ x ∈ F, ∀ U ∈ 𝓝 x, ∃ y ∈ U ∩ F, y ≠ x)
    {O : Set X} (hO : IsOpen O) {x : X} (hx : x ∈ O ∩ F) {P : Set X} (hP : P.Finite) :
    ∃ y ∈ O ∩ F, y ∉ P := by
  have hfin : (P \ {x}).Finite := hP.sdiff
  obtain ⟨y, ⟨⟨hyO, hyP⟩, hyF⟩, hyx⟩ :=
    hF x hx.2 _ (inter_mem (hO.mem_nhds hx.1) (hfin.isClosed.isOpen_compl.mem_nhds
      fun h ↦ h.2 rfl))
  exact ⟨y, ⟨hyO, hyF⟩, fun hy ↦ hyP ⟨hy, hyx⟩⟩

/-- Tkachuk's step `(∗)`: an adequate set can be enlarged to an adequate set containing a given
finite set avoiding `p`. -/
theorem exists_adequate_union [RegularSpace X] [T2Space X]
    (hF : ∀ x ∈ F, ∀ U ∈ 𝓝 x, ∃ y ∈ U ∩ F, y ≠ x) (hVb : ∀ s ∈ 𝓝 p, ∃ k, V k ⊆ s)
    (hVa : Antitone V) (hVo : ∀ k, IsOpen (V k)) {E : ℕ → Set X} (hEV : ∀ m, E m ⊆ V m)
    {W : Set X} (hW : Adequate F E W) {P : Set X} (hP : P.Finite) (hpP : p ∉ P) :
    ∃ W', Adequate F E W' ∧ W ⊆ W' ∧ P ⊆ W' := by
  obtain ⟨K, hK⟩ := exists_disjoint_closure hVb hVa hP hpP
  have hc : ∀ m, ∃ y ∈ (interior (E m) \ closure W) ∩ F, y ∉ P := fun m ↦
    exists_mem_inter_notMem hF (isOpen_interior.sdiff isClosed_closure) (hW.2 m).some_mem hP
  choose c hcW hcP using hc
  have hCfin : (c '' Iio K).Finite := (finite_Iio K).image c
  have hdisj : Disjoint P (c '' Iio K) := by
    rw [disjoint_right]
    rintro _ ⟨m, -, rfl⟩
    exact hcP m
  obtain ⟨OP, OC, hOP, hOC, hPOP, hCOC, hOPC⟩ :=
    SeparatedNhds.of_isCompact_isCompact hP.isCompact hCfin.isCompact hdisj
  set W'' := (closure (V K))ᶜ ∩ OP with hW''
  have hcl : closure W'' ⊆ (V K)ᶜ ∩ OCᶜ := closure_minimal
    (inter_subset_inter (compl_subset_compl.2 subset_closure) (hOPC.subset_compl_right))
    ((hVo K).isClosed_compl.inter hOC.isClosed_compl)
  refine ⟨W ∪ W'', ⟨hW.1.union (isClosed_closure.isOpen_compl.inter hOP), fun m ↦ ?_⟩,
    subset_union_left, fun y hy ↦ Or.inr ⟨hK y hy, hPOP hy⟩⟩
  rw [closure_union]
  by_cases hm : m < K
  · obtain ⟨⟨hci, hcW'⟩, hcF⟩ := hcW m
    refine ⟨c m, ⟨hci, ?_⟩, hcF⟩
    rintro (h | h)
    · exact hcW' h
    · exact (hcl h).2 (hCOC ⟨m, hm, rfl⟩)
  · obtain ⟨x, ⟨hxi, hxW⟩, hxF⟩ := hW.2 m
    refine ⟨x, ⟨hxi, ?_⟩, hxF⟩
    rintro (h | h)
    · exact hxW h
    · exact (hcl h).1 (hVa (not_lt.1 hm) (hEV m (interior_subset hxi)))

/-- The union of the blocks `E (2j + r) \ W` over `j ≤ n`. -/
def blockUnion (E : ℕ → Set X) (r n : ℕ) (W : Set X) : Set X :=
  ⋃ j ∈ Finset.range (n + 1), E (2 * j + r) \ W

/-- `blockUnion E r n W` is closed when the blocks are closed and `W` is open. -/
theorem isClosed_blockUnion {E : ℕ → Set X} (hE : ∀ m, IsClosed (E m)) (r n : ℕ) {W : Set X}
    (hW : IsOpen W) : IsClosed (blockUnion E r n W) :=
  isClosed_biUnion_finset fun _ _ ↦ (hE _).sdiff hW

/-- Compactness: a closed set with nonempty differences from an increasing sequence of open
sets has a point outside all of them. -/
theorem exists_mem_forall_notMem [CompactSpace X] {A : Set X} (hA : IsClosed A)
    {W : ℕ → Set X} (hWm : Monotone W) (hWo : ∀ i, IsOpen (W i))
    (hne : ∀ i, (A \ W i).Nonempty) : ∃ a ∈ A, ∀ i, a ∉ W i := by
  obtain ⟨a, ha⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun i ↦ A \ W i) (fun i ↦ sdiff_subset_sdiff_right (hWm (Nat.le_succ i))) hne
    (hA.sdiff (hWo 0)).isCompact fun i ↦ hA.sdiff (hWo i)
  rw [mem_iInter] at ha
  exact ⟨a, (ha 0).1, fun i ↦ (ha i).2⟩

/-! ### The winning strategy -/

/-- **A compact variant of Tkachuk's Theorem 5.49**, proved by adapting its proof. If `X` is
compact Hausdorff and some point `p` with a countable neighbourhood base lies in a set `F` without
isolated points, then Player P wins the discrete selection game on `C_p(X, [0, 1])`. -/
theorem isDiscretelyGSelective_of_crowded [CompactSpace X] [T2Space X] {p : X}
    [(𝓝 p).IsCountablyGenerated] {F : Set X} (hpF : p ∈ F)
    (hF : ∀ x ∈ F, ∀ U ∈ 𝓝 x, ∃ y ∈ U ∩ F, y ≠ x) :
    IsDiscretelyGSelective (CpUnitInterval X) := by
  classical
  obtain ⟨V, hVn, hVb, hVa, hVo⟩ := exists_open_antitone_basis p
  obtain ⟨E, hEc, hEF, hEV, hpE, hEd⟩ := exists_blocks hpF hF hVn hVb hVa hVo
  choose g Q hQ hgQ using
    fun U : {U : Set (CpUnitInterval X) // IsOpen U ∧ U.Nonempty} ↦ exists_center U
  have hstep : ∀ (W : Set X) (U : {U : Set (CpUnitInterval X) // IsOpen U ∧ U.Nonempty}),
      ∃ W' : Set X, Adequate F E W → Adequate F E W' ∧ W ⊆ W' ∧ Q U \ {p} ⊆ W' := by
    intro W U
    by_cases hW : Adequate F E W
    · obtain ⟨W', h⟩ := exists_adequate_union hF hVb hVa hVo hEV hW (hQ U).sdiff
        fun h ↦ h.2 (mem_singleton _)
      exact ⟨W', fun _ ↦ h⟩
    · exact ⟨W, fun h ↦ absurd h hW⟩
  choose step hstep using hstep
  have hans : ∀ (n : ℕ) (W : Set X) (U : {U : Set (CpUnitInterval X) // IsOpen U ∧ U.Nonempty}),
      ∃ f : CpUnitInterval X, (Adequate F E W ∧ Q U \ {p} ⊆ W) → f ∈ U.val ∧
        (∀ x ∈ blockUnion E 0 n W, (f.val x : ℝ) = 0) ∧
        ∀ x ∈ blockUnion E 1 n W, (f.val x : ℝ) = 1 := by
    intro n W U
    by_cases hW : Adequate F E W ∧ Q U \ {p} ⊆ W
    · have hAB : Disjoint (blockUnion E 0 n W) (blockUnion E 1 n W) := by
        refine disjoint_left.2 fun x hx hx' ↦ ?_
        simp only [blockUnion, mem_iUnion] at hx hx'
        obtain ⟨i, -, hxi, -⟩ := hx
        obtain ⟨j, -, hxj, -⟩ := hx'
        exact disjoint_left.1 (hEd (show 2 * i + 0 ≠ 2 * j + 1 by omega)) hxi hxj
      have hS : Disjoint (Q U) (blockUnion E 0 n W ∪ blockUnion E 1 n W) := by
        refine disjoint_left.2 fun x hxQ hx ↦ ?_
        have hx' : ∃ m, x ∈ E m \ W := by
          simp only [blockUnion, mem_union, mem_iUnion] at hx
          rcases hx with ⟨j, -, h⟩ | ⟨j, -, h⟩ <;> exact ⟨_, h⟩
        obtain ⟨m, hxE, hxW⟩ := hx'
        by_cases hxp : x = p
        · exact hpE m (hxp ▸ hxE)
        · exact hxW (hW.2 ⟨hxQ, hxp⟩)
      obtain ⟨f, hfS, hf0, hf1⟩ := exists_cp_eqOn (g U) (isClosed_blockUnion hEc 0 n hW.1.1)
        (isClosed_blockUnion hEc 1 n hW.1.1) (hQ U).isClosed hAB hS
      exact ⟨f, fun _ ↦ ⟨hgQ U f hfS, hf0, hf1⟩⟩
    · exact ⟨g U, fun h ↦ absurd h hW⟩
  choose ans hans using hans
  have hinv := histState_induction (s₀ := (∅ : Set X)) (step := step) (Adequate F E)
    (fun U W ↦ Q U \ {p} ⊆ W)
    ⟨isOpen_empty, fun m ↦ by simpa using hEF m⟩
    fun W U hW ↦ ⟨(hstep W U hW).1, (hstep W U hW).2.2⟩
  refine ⟨fun n h ↦ ans n (histState ∅ step n h) (h (Fin.last n)),
    fun n h ↦ (hans _ _ _ (hinv n h)).1, fun U ↦ ?_⟩
  -- the play against `U`
  set W : ℕ → Set X := fun n ↦ histState ∅ step n fun i ↦ U i.val with hW_def
  have hWa : ∀ n, Adequate F E (W n) := fun n ↦ (hinv n _).1
  have hWm : Monotone W := monotone_nat_of_le_succ fun n ↦
    (hstep (W n) (U (n + 1)) (hWa n)).2.1
  have hans' : ∀ n, (∀ x ∈ blockUnion E 0 n (W n), ((ans n (W n) (U n)).val x : ℝ) = 0) ∧
      ∀ x ∈ blockUnion E 1 n (W n), ((ans n (W n) (U n)).val x : ℝ) = 1 := fun n ↦
    (hans n (W n) (U n) (hinv n _)).2
  have hnonempty : ∀ m i, (E m \ W i).Nonempty := fun m i ↦ by
    obtain ⟨x, ⟨hxi, hxW⟩, -⟩ := (hWa i).2 m
    exact ⟨x, interior_subset hxi, fun h ↦ hxW (subset_closure h)⟩
  refine isClosed_and_isDiscrete_of_finite fun f ↦ ?_
  have hfc : Continuous fun x ↦ (f.val x : ℝ) := continuous_subtypeVal.comp f.property
  obtain ⟨N, hN⟩ := hVb _ (hfc.continuousAt.preimage_mem_nhds
    (Metric.ball_mem_nhds ((f.val p : ℝ)) (by norm_num : (0 : ℝ) < 1 / 8)))
  obtain ⟨a, haE, haW⟩ :=
    exists_mem_forall_notMem (hEc (2 * N)) hWm (fun i ↦ (hWa i).1) (hnonempty _)
  obtain ⟨b, hbE, hbW⟩ :=
    exists_mem_forall_notMem (hEc (2 * N + 1)) hWm (fun i ↦ (hWa i).1) (hnonempty _)
  have ev : ∀ x : X, Continuous fun h : CpUnitInterval X ↦ (h.val x : ℝ) := fun x ↦
    continuous_subtypeVal.comp ((continuous_apply x).comp continuous_subtypeVal)
  refine ⟨{h | dist (h.val a : ℝ) (f.val a) < 1 / 4} ∩ {h | dist (h.val b : ℝ) (f.val b) < 1 / 4},
    inter_mem ((ev a).continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (by norm_num)))
      ((ev b).continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (by norm_num))), ?_⟩
  refine ((finite_Iio N).image fun n ↦ ans n (W n) (U n)).subset ?_
  rintro _ ⟨⟨ha, hb⟩, ⟨i, rfl⟩⟩
  refine ⟨i, ?_, rfl⟩
  by_contra hi
  have hNi : N ∈ Finset.range (i + 1) := Finset.mem_range.2 (by simp at hi; omega)
  have ha0 := (hans' i).1 a (mem_biUnion hNi ⟨by simpa using haE, haW i⟩)
  have hb1 := (hans' i).2 b (mem_biUnion hNi ⟨hbE, hbW i⟩)
  have hfa := hN (hEV _ haE |> hVa (by omega))
  have hfb := hN (hEV _ hbE |> hVa (by omega))
  simp only [mem_preimage, Metric.mem_ball, Real.dist_eq] at hfa hfb
  simp only [mem_ofPred_eq, Real.dist_eq] at ha hb
  change |((ans i (W i) (U i)).val a : ℝ) - _| < _ at ha
  change |((ans i (W i) (U i)).val b : ℝ) - _| < _ at hb
  rw [ha0] at ha
  rw [hb1] at hb
  rw [abs_lt] at ha hb hfa hfb
  linarith [ha.1, ha.2, hb.1, hb.2, hfa.1, hfa.2, hfb.1, hfb.2]

end TopologyByExample.OpenProblems.Solutions.TbeOp3187
