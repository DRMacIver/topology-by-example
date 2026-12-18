/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles

/-!
# Lipham-space profile theorems for ultrafilter bridge trees

Establishes the remaining Lipham-space coordinates generically for `BiconnectedBridgeTree B`:

* `hasCountableDispersionSet`: the countable set `range apex` is a dispersion set whenever `B` is
  totally disconnected.
* `not_lindelofSpace`: an uncountable closed discrete subset of depth-2 children obstructs
  Lindelöfness.
* `not_separableSpace`: uncountably many pairwise disjoint nonempty open subtrees obstruct
  separability.
* `not_baireSpace`: the countable union of closed nowhere-dense depth levels `{x | depth x ≤ d}`
  covers the space.
* `not_homogeneousSpace_of_isolated`: whenever `B` has an isolated point `b`, `base b` is not the
  limit of any injective sequence, whereas depth-1 children admit injective convergent sequences.

Instantiates these across six ZFC separation/paracompactness strata: `Corkscrew` ($T_3$),
`DeletedPlank` ($T_{3\frac12}$), `OrdinalSeed` ($T_4 \land \neg\mathrm{Para}$),
`Plank` ($T_4 \land \mathrm{Para}$), `BingH` ($T_6 \land \neg\mathrm{Para}$), and
`Point` ($T_6 \land \mathrm{Para}$).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.BiconnectedBridge
open TopologyByExample.UltrafilterCorkscrew

namespace TopologyByExample.BiconnectedBridgeTree

/-! ### Auxiliary facts on `BiconnectedBridge.Ord` -/

/-- A fixed ordinary bridge point: the foot `p` on row `0`. -/
def ordZero : BiconnectedBridge.Ord :=
  ⟨slice 0 p,
    fun h ↦ UltrafilterNat.ofNat_ne_infty 0
      (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.2) h),
    fun _ h ↦ p_ne_q (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.1) h)⟩

/-- `BiconnectedBridge.Ord` is uncountable (it contains all irrational heights over a non-endpoint
of the Cantor set on row `0`). -/
theorem not_countable_ord : ¬ Countable BiconnectedBridge.Ord := by
  intro hcnt
  obtain ⟨c, hcC, hcE, _⟩ := KnasterKuratowski.exists_not_mem_endpoints zero_mem_cantorSet one_pos
  -- Every irrational t ∈ (0, 1/2) yields a distinct point of `BiconnectedBridge.Ord` on row 0.
  let S : Set ℝ := {t : ℝ | t ∈ Set.Ioo (0 : ℝ) (1 / 2) ∧ t ∉ Set.range ((↑) : ℚ → ℝ)}
  let g : S → BiconnectedBridge.Ord := fun ⟨t, ht01, htir⟩ ↦
    let z : Z := ⟨(c, t), hcC, ⟨ht01.1.le, ht01.2⟩, iff_of_false hcE htir⟩
    ⟨slice 0 z,
      fun h ↦ UltrafilterNat.ofNat_ne_infty 0
        (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.2) h),
      fun _ h ↦ by
        have hzq : z = q := congrArg (fun x : BiconnectedBridge.Space ↦ x.val.1) h
        have htq : t = 1 / 4 := congrArg (fun w : Z ↦ w.val.2) hzq
        exact htir ⟨(1 / 4 : ℚ), by push_cast; exact htq.symm⟩⟩
  have hg_inj : Function.Injective g := by
    rintro ⟨t₁, _⟩ ⟨t₂, _⟩ h
    apply Subtype.ext
    have h1 := congrArg (fun r : BiconnectedBridge.Ord ↦ r.val.val.1.val.2) h
    exact h1
  have hS_cnt : S.Countable := hg_inj.countable.to_set
  have hIoo_sub : Set.Ioo (0 : ℝ) (1 / 2) ⊆ S ∪ Set.range ((↑) : ℚ → ℝ) := fun t ht ↦ by
    by_cases hq : t ∈ Set.range ((↑) : ℚ → ℝ)
    · exact Or.inr hq
    · exact Or.inl ⟨ht, hq⟩
  have hIoo_cnt : (Set.Ioo (0 : ℝ) (1 / 2)).Countable :=
    (hS_cnt.union (Set.countable_range _)).mono hIoo_sub
  have hcard : Cardinal.mk (Set.Ioo (0 : ℝ) (1 / 2)) ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.mpr hIoo_cnt.to_subtype
  rw [Cardinal.mk_Ioo_real (by norm_num : (0 : ℝ) < 1 / 2)] at hcard
  exact not_le_of_gt Cardinal.aleph0_lt_continuum hcard

/-! ### Generic properties of `BiconnectedBridgeTree B` -/

section Generic

variable {B : Type*} [TopologicalSpace B]

/-- Over a totally disconnected seed, `BiconnectedBridgeTree B` has a countable dispersion set
(namely the countable set of global apexes `range apex`). -/
theorem hasCountableDispersionSet [TotallyDisconnectedSpace B] :
    HasCountableDispersionSet (BiconnectedBridgeTree B) := by
  refine ⟨Set.range apex, Set.countable_range apex, ?_⟩
  have h := isTotallyDisconnected_compl_apex (B := B) (D := Set.univ) Filter.univ_mem
  simpa only [Set.image_univ] using h

/-- `BiconnectedBridgeTree B` is not Lindelöf: `{child (child (apex 0) r) ordZero | r : Ord}` is
an uncountable closed discrete subset. -/
theorem not_lindelofSpace : ¬ LindelofSpace (BiconnectedBridgeTree B) := by
  intro hlind
  let f : BiconnectedBridge.Ord → BiconnectedBridgeTree B :=
    fun r ↦ child (child (apex 0) r) ordZero
  have hf_inj : Function.Injective f := by
    intro r₁ r₂ h
    cases h
    rfl
  have hclosed_sub : ∀ s : Set BiconnectedBridge.Ord, IsClosed (f '' s) := by
    intro s
    rw [isClosed_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : base ⁻¹' (f '' s) = ∅ := by
        ext b
        simp only [mem_preimage, mem_image, reduceCtorEq, and_false, exists_false,
            mem_empty_iff_false, f]
      rw [this]
      exact isClosed_empty
    · have hfin : (copy w ⁻¹' (f '' s)).Finite := by
        refine ((Set.finite_singleton BiconnectedBridge.neg).union
          (Set.finite_singleton ordZero.val)).subset ?_
        intro x hx
        rw [mem_copy_preimage] at hx
        rcases hx with ⟨rfl, _⟩ | ⟨n, _, ⟨r, _, hr⟩⟩ | ⟨p, rfl, ⟨r, _, hr⟩⟩
        · exact Or.inl rfl
        · cases hr
        · cases hr
          exact Or.inr rfl
      exact hfin.isClosed
  -- Cover the space by the open complements of `f '' {r}ᶜ` (each containing at most one `f r`),
  -- plus `(range f)ᶜ`.
  have hrange_closed : IsClosed (Set.range f) := by
    simpa only [Set.image_univ] using hclosed_sub Set.univ
  have hcov : Set.univ ⊆ (Set.range f)ᶜ ∪ ⋃ r : BiconnectedBridge.Ord, (f '' {r}ᶜ)ᶜ := by
    intro x _
    by_cases hx : x ∈ Set.range f
    · obtain ⟨r, rfl⟩ := hx
      right
      refine Set.mem_iUnion.mpr ⟨r, ?_⟩
      rintro ⟨r', hr', heq⟩
      exact hr' (hf_inj heq)
    · exact Or.inl hx
  let U : Option BiconnectedBridge.Ord → Set (BiconnectedBridgeTree B)
    | none => (Set.range f)ᶜ
    | some r => (f '' {r}ᶜ)ᶜ
  have hU_open : ∀ i, IsOpen (U i)
    | none => hrange_closed.isOpen_compl
    | some r => (hclosed_sub {r}ᶜ).isOpen_compl
  have hU_cov : Set.univ ⊆ ⋃ i, U i := by
    intro x hx
    rcases hcov hx with h0 | h1
    · exact Set.mem_iUnion.mpr ⟨none, h0⟩
    · obtain ⟨r, hr⟩ := Set.mem_iUnion.mp h1
      exact Set.mem_iUnion.mpr ⟨some r, hr⟩
  obtain ⟨t, ht_cnt, ht_cov⟩ :=
    (isLindelof_univ (X := BiconnectedBridgeTree B)).elim_countable_subcover U hU_open hU_cov
  -- Every `r : Ord` must have `some r ∈ t` since `f r` belongs to no other `U i`.
  have hsub_t :
      Set.range (Option.some : BiconnectedBridge.Ord → Option BiconnectedBridge.Ord) ⊆ t := by
    rintro _ ⟨r, rfl⟩
    obtain ⟨i, hit, hfr⟩ := Set.mem_iUnion₂.mp (ht_cov (Set.mem_univ (f r)))
    cases i with
    | none => exact (hfr ⟨r, rfl⟩).elim
    | some r' =>
      have hrr' : r = r' := by
        by_contra hne
        exact hfr ⟨r, hne, rfl⟩
      rwa [← hrr'] at hit
  have hcnt_univ : (Set.univ : Set BiconnectedBridge.Ord).Countable := by
    have hpre := (ht_cnt.mono hsub_t).preimage (Option.some_injective BiconnectedBridge.Ord)
    simpa only [Set.preimage_range] using hpre
  exact not_countable_ord (Set.countable_univ_iff.mp hcnt_univ)

/-- Predicate saying `x` is a descendant of `child (apex 0) r` whose first step below
`child (apex 0) r` lies in `row 0 \ {topPt 0}`. -/
private def inOpenBranch (r : BiconnectedBridge.Ord) : BiconnectedBridgeTree B → Prop
  | .apex _ => False
  | .base _ => False
  | .child w p =>
      (w = child (apex 0) r ∧ p.val ∈ row 0) ∨ inOpenBranch r w

private theorem isOpen_inOpenBranch (r : BiconnectedBridge.Ord) :
    IsOpen {x : BiconnectedBridgeTree B | inOpenBranch r x} := by
  rw [isOpen_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · have : base ⁻¹' {x : BiconnectedBridgeTree B | inOpenBranch r x} = ∅ := by
      ext b; simp only [preimage_ofPred_eq, inOpenBranch, ofPred_false, mem_empty_iff_false]
    rw [this]
    exact isOpen_empty
  · by_cases hw_in : inOpenBranch r w
    · have heq : copy w ⁻¹' {x : BiconnectedBridgeTree B | inOpenBranch r x} =
          (Set.range topPt)ᶜ := by
        ext y
        rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
        · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_neg, hw_in, mem_compl_iff, mem_range,
            topPt_ne_neg, exists_const, not_false_eq_true]
        · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_topPt, inOpenBranch, mem_compl_iff,
            mem_range, exists_apply_eq_apply, not_true_eq_false]
        · simp only [mem_preimage, mem_ofPred_eq, copy_ord, mem_compl_iff, mem_range]
          exact iff_of_true (Or.inr hw_in) fun ⟨n, hn⟩ ↦ p.property.2 n hn.symm
      rw [heq]
      have hcl : IsClosed (Set.range topPt) := by
        simpa only [Set.image_univ] using isClosed_topPts Set.univ
      exact hcl.isOpen_compl
    · by_cases hw_eq : w = child (apex 0) r
      · subst hw_eq
        have heq : copy (child (apex 0) r) ⁻¹'
            {x : BiconnectedBridgeTree B | inOpenBranch r x} = row 0 \ {topPt 0} := by
          ext y
          rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_neg, hw_in, Set.mem_sdiff,
              neg_notMem_row, mem_singleton_iff, false_and]
          · simp only [mem_preimage, mem_ofPred_eq, copy_topPt, inOpenBranch, Set.mem_sdiff,
              topPt_mem_row, mem_singleton_iff, false_iff, not_and, not_not]
            rintro rfl
            rfl
          · simp only [mem_preimage, mem_ofPred_eq, copy_ord, Set.mem_sdiff, mem_singleton_iff]
            change (child (apex 0) r = child (apex 0) r ∧ p.val ∈ row 0) ∨
                inOpenBranch r (child (apex 0) r) ↔ p.val ∈ row 0 ∧ p.val ≠ topPt 0
            simp only [true_and, hw_in, or_false]
            exact ⟨fun h ↦ ⟨h, p.property.2 0⟩, fun h ↦ h.1⟩
        rw [heq]
        exact (isClopen_row 0).isOpen.sdiff isClosed_singleton
      · have heq : copy w ⁻¹' {x : BiconnectedBridgeTree B | inOpenBranch r x} = ∅ := by
          ext y
          rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_neg, hw_in, mem_empty_iff_false]
          · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_topPt, inOpenBranch,
              mem_empty_iff_false]
          · simp only [preimage_ofPred_eq, ne_eq, mem_ofPred_eq, copy_ord, inOpenBranch, hw_eq,
              false_and, hw_in, or_self, mem_empty_iff_false]
        rw [heq]
        exact isOpen_empty

omit [TopologicalSpace B] in
private theorem inOpenBranch_disjoint {r₁ r₂ : BiconnectedBridge.Ord} (hne : r₁ ≠ r₂) :
    Disjoint {x : BiconnectedBridgeTree B | inOpenBranch r₁ x}
      {x : BiconnectedBridgeTree B | inOpenBranch r₂ x} := by
  rw [Set.disjoint_left]
  intro x h1 h2
  induction x with
  | apex _ => exact h1
  | base _ => exact h1
  | child w p ih =>
    rcases h1 with ⟨rfl, _⟩ | h1'
    · rcases h2 with ⟨heq, _⟩ | h2'
      · cases heq; exact hne rfl
      · exact h2'.elim (by rintro ⟨h, _⟩; cases h) (by simp [inOpenBranch])
    · rcases h2 with ⟨rfl, _⟩ | h2'
      · exact h1'.elim (by rintro ⟨h, _⟩; cases h) (by simp [inOpenBranch])
      · exact ih h1' h2'

/-- `BiconnectedBridgeTree B` is not separable: it contains uncountably many pairwise disjoint
nonempty open subtrees. -/
theorem not_separableSpace : ¬ SeparableSpace (BiconnectedBridgeTree B) := by
  intro hsep
  obtain ⟨D, hD_cnt, hD_dense⟩ := exists_countable_dense (BiconnectedBridgeTree B)
  have hpick : ∀ r : BiconnectedBridge.Ord,
      ∃ d ∈ D, inOpenBranch r d := fun r ↦
    dense_iff_inter_open.mp hD_dense {x | inOpenBranch r x} (isOpen_inOpenBranch r)
      ⟨child (child (apex 0) r) ordZero, Or.inl ⟨rfl, rfl⟩⟩ |>.elim fun d ⟨hd1, hd2⟩ ↦
        ⟨d, hd2, hd1⟩
  let g : BiconnectedBridge.Ord → D := fun r ↦ ⟨(hpick r).choose, (hpick r).choose_spec.1⟩
  have hg_inj : Function.Injective g := by
    intro r₁ r₂ h
    by_contra hne
    have h1 : inOpenBranch r₁ (g r₁).val := (hpick r₁).choose_spec.2
    have h2 : inOpenBranch r₂ (g r₁).val := by
      have hval : (g r₁).val = (g r₂).val := congrArg Subtype.val h
      rw [hval]
      exact (hpick r₂).choose_spec.2
    exact Set.disjoint_left.mp (inOpenBranch_disjoint (B := B) hne) h1 h2
  have : Countable D := hD_cnt.to_subtype
  exact not_countable_ord hg_inj.countable

/-- `BiconnectedBridgeTree B` is not Baire: it is covered by the countable family of closed
nowhere-dense depth levels `{x | depth x ≤ d}`. -/
theorem not_baireSpace : ¬ BaireSpace (BiconnectedBridgeTree B) := by
  intro hbaire
  let F (d : ℕ) : Set (BiconnectedBridgeTree B) := {x | depth x ≤ d}
  have hF_closed : ∀ d, IsClosed (F d) := by
    intro d
    rw [isClosed_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : base ⁻¹' F d = Set.univ := by ext b; simp only [preimage_ofPred_eq, depth, zero_le,
        ofPred_true, mem_univ, F]
      rw [this]
      exact isClosed_univ
    · by_cases hw : depth w < d
      · have : copy w ⁻¹' F d = Set.univ := by
          ext y
          rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_neg, hw.le, mem_univ, F]
          · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_topPt, depth, zero_le, mem_univ, F]
          · simp [F, copy_ord, depth]; omega
        rw [this]
        exact isClosed_univ
      · apply isClosed_of_subset_ports
        intro y hy
        rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
        · exact mem_insert _ _
        · exact mem_insert_of_mem _ (mem_range_self n)
        · simp only [mem_preimage, mem_ofPred_eq, F, copy_ord, depth] at hy
          omega
  have hF_empty_int : ∀ d, interior (F d) = ∅ := by
    intro d
    by_contra hne
    obtain ⟨w₀, hw₀⟩ := Set.ne_empty_iff_nonempty.mp hne
    -- Starting from any point in an open set U = interior (F d), we can step to a child in U!
    have hstep : ∀ w ∈ interior (F d), ∃ p : BiconnectedBridge.Ord, child w p ∈ interior (F d) := by
      intro w hw
      have hopen_pre : IsOpen (copy w ⁻¹' interior (F d)) :=
        isOpen_interior.preimage (continuous_copy w)
      have hneg_pre : neg ∈ copy w ⁻¹' interior (F d) := by
        simpa only [mem_preimage, copy_neg] using hw
      have htrace := UltrafilterNat.isOpen_iff.mp (hopen_pre.preimage continuous_spine) hneg_pre
      obtain ⟨n, hn⟩ := freeU.nonempty_of_mem htrace
      let p₀ : BiconnectedBridge.Ord :=
        ⟨slice n p,
          fun h ↦ UltrafilterNat.ofNat_ne_infty n
            (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.2) h),
          fun _ h ↦ p_ne_q (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.1) h)⟩
      refine ⟨p₀, ?_⟩
      rw [← copy_ord w p₀]
      exact hn
    have hclimb : ∀ k : ℕ, ∃ w ∈ interior (F d), depth w₀ + k ≤ depth w := by
      intro k
      induction k with
      | zero => exact ⟨w₀, hw₀, by omega⟩
      | succ k ih =>
        obtain ⟨w, hw, hdw⟩ := ih
        obtain ⟨p, hp⟩ := hstep w hw
        exact ⟨child w p, hp, by simp [depth]; omega⟩
    obtain ⟨w, hw, hdw⟩ := hclimb (d + 1)
    have hle : depth w ≤ d := interior_subset hw
    omega
  have hdense : ∀ d, Dense (F d)ᶜ := fun d ↦ by
    rw [dense_iff_inter_open]
    intro U hU hUne
    by_contra hdisj
    have hsub : U ⊆ F d := fun x hx ↦ by
      by_contra hnot
      exact hdisj ⟨x, hx, hnot⟩
    have hsub_int : U ⊆ interior (F d) := interior_maximal hsub hU
    rw [hF_empty_int d] at hsub_int
    obtain ⟨x, hx⟩ := hUne
    exact hsub_int hx
  have hcov : (⋂ d, (F d)ᶜ) = ∅ := by
    ext x
    simp only [mem_iInter, mem_compl_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_forall,
      not_not, F]
    exact ⟨depth x, le_rfl⟩
  have hdense_inter : Dense (⋂ d, (F d)ᶜ) :=
    BaireSpace.baire_property (fun d ↦ (F d)ᶜ) (fun d ↦ (hF_closed d).isOpen_compl) hdense
  rw [hcov] at hdense_inter
  exact dense_iff_inter_open.mp hdense_inter Set.univ isOpen_univ ⟨apex 0, trivial⟩ |>.elim
    fun _ h ↦ h.2

/-- Descendant tube below `base b` whose depth-1 step lies in `lower D`. -/
private def openTube (b : B) (D : Set ℕ) : BiconnectedBridgeTree B → Prop
  | .apex _ => False
  | .base b' => b' = b
  | .child w p =>
      (w = base b ∧ p.val ∈ BiconnectedBridge.lower D) ∨ (w ≠ base b ∧ openTube b D w)

private theorem isOpen_openTube {b : B} (hb : IsOpen ({b} : Set B)) {D : Set ℕ} (hD : D ∈ freeU) :
    IsOpen {x : BiconnectedBridgeTree B | openTube b D x} := by
  rw [isOpen_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · have : base ⁻¹' {x : BiconnectedBridgeTree B | openTube b D x} = {b} := by
      ext b'; simp only [preimage_ofPred_eq, openTube, ofPred_eq_eq_singleton, mem_singleton_iff]
    rw [this]
    exact hb
  · by_cases hwb : w = base b
    · subst hwb
      have heq : copy (base b) ⁻¹' {x : BiconnectedBridgeTree B | openTube b D x} =
          BiconnectedBridge.lower D := by
        ext y
        rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
        · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_neg, openTube, neg_mem_lower]
        · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_topPt, openTube, topPt_notMem_lower]
        · simp only [preimage_ofPred_eq, ne_eq, mem_ofPred_eq, copy_ord, openTube, true_and,
            not_true_eq_false, and_true, or_false]
      rw [heq]
      exact isOpen_lower hD
    · by_cases hw : openTube b D w
      · have heq : copy w ⁻¹' {x : BiconnectedBridgeTree B | openTube b D x} =
            (Set.range topPt)ᶜ := by
          ext y
          rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_neg, hw, mem_compl_iff, mem_range,
              topPt_ne_neg, exists_const, not_false_eq_true]
          · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_topPt, openTube, mem_compl_iff,
              mem_range, exists_apply_eq_apply, not_true_eq_false]
          · simp only [mem_preimage, mem_ofPred_eq, copy_ord, openTube, hwb, false_and, false_or,
              hw, mem_compl_iff, mem_range]
            exact iff_of_true ⟨hwb, trivial⟩ fun ⟨n, hn⟩ ↦ p.property.2 n hn.symm
        rw [heq]
        have hcl : IsClosed (Set.range topPt) := by
          simpa only [Set.image_univ] using isClosed_topPts Set.univ
        exact hcl.isOpen_compl
      · have heq : copy w ⁻¹' {x : BiconnectedBridgeTree B | openTube b D x} = ∅ := by
          ext y
          rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_neg, hw, mem_empty_iff_false]
          · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_topPt, openTube, mem_empty_iff_false]
          · simp only [preimage_ofPred_eq, ne_eq, mem_ofPred_eq, copy_ord, openTube, hwb,
              false_and, not_false_eq_true, hw, and_false, or_self, mem_empty_iff_false]
        rw [heq]
        exact isOpen_empty

open Classical in
/-- Depth-1 row index of a node in `openTube b univ \ {base b}`. -/
private def tubeRow (b : B) : BiconnectedBridgeTree B → Option ℕ
  | .apex _ => none
  | .base _ => none
  | .child w p =>
      if w = base b then
        match p.val.val.2 with
        | .infty => none
        | .ofNat n => some n
      else tubeRow b w

omit [TopologicalSpace B] in
private theorem mem_openTube_iff_tubeRow {b : B} {D : Set ℕ} {x : BiconnectedBridgeTree B}
    (hx : x ≠ base b) :
    openTube b D x ↔ ∃ n ∈ D, tubeRow b x = some n := by
  induction x with
  | apex _ => simp only [openTube, tubeRow, reduceCtorEq, and_false, exists_const]
  | base b' =>
    have hne : b' ≠ b := fun h ↦ hx (congrArg base h)
    simp only [openTube, hne, tubeRow, reduceCtorEq, and_false, exists_const]
  | child w p ih =>
    by_cases hwb : w = base b
    · subst hwb
      simp only [openTube, ne_eq, not_true_eq_false, false_and, or_false, true_and, tubeRow,
        ↓reduceIte]
      rcases eq_neg_or_slice p.val with hneg | ⟨n, z, hslice⟩
      · exact (p.property.1 hneg).elim
      · have h2 : p.val.val.2 = UltrafilterNat.ofNat n := by rw [hslice]; rfl
        rw [h2]
        constructor
        · intro hlow
          have hkeep := hlow.1
          rw [hslice] at hkeep
          exact ⟨n, hkeep, rfl⟩
        · rintro ⟨m, hmD, hmn⟩
          cases hmn
          refine ⟨?_, fun ⟨i, _, hi⟩ ↦ p.property.2 i hi.symm⟩
          rw [hslice]
          exact hmD
    · simp only [openTube, hwb, ne_eq, false_and, false_or, not_false_eq_true, true_and, tubeRow,
        ↓reduceIte]
      exact ih hwb

/-- If `b : B` is isolated, then `base b` is not the limit of any sequence avoiding `base b`. -/
private theorem not_tendsto_base_of_isolated {b : B} (hb : IsOpen ({b} : Set B))
    (seq : ℕ → BiconnectedBridgeTree B) (hne : ∀ k, seq k ≠ base b) :
    ¬ Tendsto seq atTop (𝓝 (base b)) := by
  intro htend
  have hU_all : IsOpen {x : BiconnectedBridgeTree B | openTube b Set.univ x} :=
    isOpen_openTube hb Filter.univ_mem
  have hbase_mem : base b ∈ {x : BiconnectedBridgeTree B | openTube b Set.univ x} := rfl
  have hev_all : ∀ᶠ k in atTop, openTube b Set.univ (seq k) :=
    htend (hU_all.mem_nhds hbase_mem)
  obtain ⟨N₀, hN₀⟩ := Filter.eventually_atTop.mp hev_all
  -- Define row indices `r k` for `k ≥ N₀`.
  have hrow : ∀ k ≥ N₀, ∃ n : ℕ, tubeRow b (seq k) = some n := fun k hk ↦ by
    obtain ⟨n, _, hn⟩ := (mem_openTube_iff_tubeRow (hne k)).mp (hN₀ k hk)
    exact ⟨n, hn⟩
  let r (k : ℕ) : ℕ := if hk : k ≥ N₀ then (hrow k hk).choose else 0
  have hr_eq : ∀ k ≥ N₀, tubeRow b (seq k) = some (r k) := fun k hk ↦ by
    simp only [r, dite_eq_left hk]
    exact (hrow k hk).choose_spec
  by_cases hfin : (r '' Set.Ici N₀).Finite
  · -- Only finitely many rows occur; omit them all using a cofinite set in `freeU`.
    let D : Set ℕ := (r '' Set.Ici N₀)ᶜ
    have hD : D ∈ freeU := mem_freeU_of_cofinite (by simpa [D] using hfin)
    have hev_D := htend ((isOpen_openTube hb hD).mem_nhds rfl)
    obtain ⟨N₁, hN₁⟩ := Filter.eventually_atTop.mp hev_D
    let k := max N₀ N₁
    have hk0 : k ≥ N₀ := le_max_left _ _
    have hk1 : k ≥ N₁ := le_max_right _ _
    obtain ⟨n, hnD, htn⟩ := (mem_openTube_iff_tubeRow (hne k)).mp (hN₁ k hk1)
    rw [hr_eq k hk0] at htn
    cases htn
    exact hnD ⟨k, hk0, rfl⟩
  · -- Infinitely many rows occur; pick a strictly increasing subsequence and split even/odd.
    have hinf : ∀ M : ℕ, ∃ k ≥ N₀, M < r k := by
      intro M
      by_contra! hle
      apply hfin
      exact (Set.finite_Iic M).subset (by rintro _ ⟨k, hk, rfl⟩; exact hle k hk)
    let idx : ℕ → ℕ := Nat.rec (hinf 0).choose fun _ prev ↦ (hinf (r prev)).choose
    have hidx_ge : ∀ j, idx j ≥ N₀ := by
      intro j; cases j with
      | zero => exact (hinf 0).choose_spec.1
      | succ j => exact (hinf (r (idx j))).choose_spec.1
    have hidx_strict : ∀ j, r (idx j) < r (idx (j + 1)) := fun j ↦
      (hinf (r (idx j))).choose_spec.2
    have hr_inj : Function.Injective (fun j ↦ r (idx j)) :=
      (strictMono_nat_of_lt_succ hidx_strict).injective
    let evens : Set ℕ := {m | ∃ j, r (idx (2 * j)) = m}
    let odds : Set ℕ := {m | ∃ j, r (idx (2 * j + 1)) = m}
    have hdisj : Disjoint evens odds := by
      rw [Set.disjoint_left]
      rintro m ⟨j₁, rfl⟩ ⟨j₂, h2⟩
      have := hr_inj (a₁ := 2 * j₂ + 1) (a₂ := 2 * j₁) h2
      omega
    have hpick : ∃ A : Set ℕ, A ∉ freeU ∧ (∀ N, ∃ k ≥ N, k ≥ N₀ ∧ r k ∈ A) := by
      -- At least one of `evens` or `odds` is not in `freeU` since they are disjoint.
      have hidx_inj : Function.Injective idx := fun a b hab ↦ hr_inj (congrArg r hab)
      by_cases hev : evens ∈ freeU
      · refine ⟨odds, fun hodd ↦ ?_, fun N ↦ ?_⟩
        · obtain ⟨m, hm1, hm2⟩ := freeU.nonempty_of_mem (freeU.inter_mem hev hodd)
          exact Set.disjoint_left.mp hdisj hm1 hm2
        · have hinf_odd : (Set.range (fun j ↦ idx (2 * j + 1))).Infinite :=
            Set.infinite_range_of_injective (fun a b hab ↦ by
              have h := hidx_inj (a₁ := 2 * a + 1) (a₂ := 2 * b + 1) hab; omega)
          obtain ⟨k, ⟨j, rfl⟩, hkN⟩ :=
            (hinf_odd.sdiff (Set.finite_Iio N)).nonempty
          exact ⟨idx (2 * j + 1), Nat.le_of_not_lt hkN, hidx_ge (2 * j + 1), ⟨j, rfl⟩⟩
      · refine ⟨evens, hev, fun N ↦ ?_⟩
        have hinf_ev : (Set.range (fun j ↦ idx (2 * j))).Infinite :=
          Set.infinite_range_of_injective (fun a b hab ↦ by
            have h := hidx_inj (a₁ := 2 * a) (a₂ := 2 * b) hab; omega)
        obtain ⟨k, ⟨j, rfl⟩, hkN⟩ :=
          (hinf_ev.sdiff (Set.finite_Iio N)).nonempty
        exact ⟨idx (2 * j), Nat.le_of_not_lt hkN, hidx_ge (2 * j), ⟨j, rfl⟩⟩
    obtain ⟨A, hA_not, hA_freq⟩ := hpick
    have hAc : Aᶜ ∈ freeU := freeU.compl_mem_iff_notMem.mpr hA_not
    have hev_Ac := htend ((isOpen_openTube hb hAc).mem_nhds rfl)
    obtain ⟨N₁, hN₁⟩ := Filter.eventually_atTop.mp hev_Ac
    obtain ⟨k, hkN₁, hkN₀, hrkA⟩ := hA_freq N₁
    obtain ⟨n, hnAc, htn⟩ := (mem_openTube_iff_tubeRow (hne k)).mp (hN₁ k hkN₁)
    rw [hr_eq k hkN₀] at htn
    cases htn
    exact hnAc hrkA

/-- Whenever `B` has an isolated point `b`, `BiconnectedBridgeTree B` is not homogeneous:
`base b` is not the limit of any sequence avoiding `base b`, whereas `child (apex 0) ordZero`
is the limit of an injective sequence inside row `0` of `copy (apex 0)`. -/
theorem not_homogeneousSpace_of_isolated (b : B) (hb : IsOpen ({b} : Set B)) :
    ¬ HomogeneousSpace (BiconnectedBridgeTree B) := by
  intro hhom
  obtain ⟨h, hmap⟩ := hhom.out (child (apex 0) ordZero) (base b)
  -- Build a sequence in `Z` converging to `p = (someEndpoint, 0)` with heights `1 / (k + 5)`.
  let zSeq (k : ℕ) : Z :=
    ⟨(KnasterKuratowski.someEndpoint, 1 / ((k : ℝ) + 5)),
      KnasterKuratowski.someEndpoint_mem.1,
      ⟨by positivity, by
        have hkpos : (0 : ℝ) < (k : ℝ) + 5 := by positivity
        rw [div_lt_div_iff₀ hkpos two_pos]
        linarith⟩,
      iff_of_true KnasterKuratowski.someEndpoint_mem
        ⟨1 / ((k : ℚ) + 5), by push_cast; rfl⟩⟩
  have hz_tend : Tendsto zSeq atTop (𝓝 p) := by
    rw [tendsto_subtype_rng]
    change Tendsto (fun k : ℕ ↦ (KnasterKuratowski.someEndpoint, 1 / ((k : ℝ) + 5)))
      atTop (𝓝 (KnasterKuratowski.someEndpoint, (0 : ℝ)))
    refine tendsto_const_nhds.prodMk_nhds ?_
    have h1 : Tendsto (fun k : ℕ ↦ (k : ℝ) + 5) atTop atTop :=
      tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
    exact tendsto_const_nhds.div_atTop h1
  let sSeq (k : ℕ) : BiconnectedBridge.Space := slice 0 (zSeq k)
  have hs_tend : Tendsto sSeq atTop (𝓝 ordZero.val) :=
    (continuous_slice 0).continuousAt.tendsto.comp hz_tend
  let xSeq (k : ℕ) : BiconnectedBridgeTree B := copy (apex 0) (sSeq k)
  have hx_tend : Tendsto xSeq atTop (𝓝 (child (apex 0) ordZero)) := by
    have := (continuous_copy (B := B) (apex 0)).continuousAt.tendsto.comp hs_tend
    simpa only [xSeq, Function.comp_def, copy_ord] using this
  have hx_ne : ∀ k, xSeq k ≠ child (apex 0) ordZero := by
    intro k heq
    have hz_ne_q : zSeq k ≠ q := by
      intro hzq
      have h2 := congrArg (fun z : Z ↦ z.val.2) hzq
      change (1 : ℝ) / ((k : ℝ) + 5) = 1 / 4 at h2
      have hkpos : (0 : ℝ) < (k : ℝ) + 5 := by positivity
      have : (4 : ℝ) = (k : ℝ) + 5 := by
        field_simp at h2
        linarith
      linarith
    let ordk : BiconnectedBridge.Ord :=
      ⟨sSeq k,
        fun h ↦ UltrafilterNat.ofNat_ne_infty 0
          (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.2) h),
        fun _ h ↦ hz_ne_q (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.1) h)⟩
    have hck : xSeq k = child (apex 0) ordk := copy_ord (apex 0) ordk
    rw [hck] at heq
    have hord : ordk = ordZero := (BiconnectedBridgeTree.child.inj heq).2
    have h2 := congrArg (fun r : BiconnectedBridge.Ord ↦ r.val.val.1.val.2) hord
    change (1 : ℝ) / ((k : ℝ) + 5) = 0 at h2
    have hpos : (0 : ℝ) < (1 : ℝ) / ((k : ℝ) + 5) := by positivity
    linarith
  have hfx_tend : Tendsto (fun k ↦ h (xSeq k)) atTop (𝓝 (base b)) := by
    rw [← hmap]
    exact h.continuous.continuousAt.tendsto.comp hx_tend
  have hfx_ne : ∀ k, h (xSeq k) ≠ base b := fun k heq ↦
    hx_ne k (h.injective (heq.trans hmap.symm))
  exact not_tendsto_base_of_isolated hb (fun k ↦ h (xSeq k)) hfx_ne hfx_tend

/-- Whenever `B` is nonempty and scattered, it has an isolated point, so `BiconnectedBridgeTree B`
is not homogeneous. -/
theorem not_homogeneousSpace_of_scattered [Nonempty B] [ScatteredSpace B] :
    ¬ HomogeneousSpace (BiconnectedBridgeTree B) := by
  obtain ⟨b, -, U, hU, hUsub⟩ :=
    scatteredSpace_iff_exists_isolated.mp (inferInstance : ScatteredSpace B)
      Set.univ Set.univ_nonempty
  have hb : IsOpen ({b} : Set B) := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    rw [mem_singleton_iff] at hx
    subst hx
    exact mem_of_superset hU (by simpa only [inter_univ] using hUsub)
  exact not_homogeneousSpace_of_isolated b hb

end Generic

end TopologyByExample.BiconnectedBridgeTree

namespace TopologyByExample.BridgeProfiles

open TopologyByExample.BiconnectedBridgeTree

/-! ### Instantiations for the six ZFC Lipham-space strata -/

private theorem isOpen_singleton_zero_omegaOne : IsOpen ({(⊥ : OmegaOne)} : Set OmegaOne) := by
  have heq : ({(⊥ : OmegaOne)} : Set OmegaOne) = Set.Iio (Order.succ (⊥ : OmegaOne)) := by
    ext x
    simp only [Set.mem_singleton_iff, Set.mem_Iio, Order.lt_succ_iff, le_bot_iff]
  rw [heq]
  exact isOpen_Iio

private theorem isOpen_singleton_plankZero :
    IsOpen ({(((⊥ : OmegaOne) : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ))} :
      Set (OnePoint OmegaOne × OnePoint ℕ)) := by
  have h1 : IsOpen ({((⊥ : OmegaOne) : OnePoint OmegaOne)} : Set (OnePoint OmegaOne)) := by
    simpa only [Set.image_singleton] using
      (OnePoint.isOpenEmbedding_coe (X := OmegaOne)).isOpenMap
        ({(⊥ : OmegaOne)} : Set OmegaOne) isOpen_singleton_zero_omegaOne
  have h2 : IsOpen ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
    simpa only [Set.image_singleton] using
      (OnePoint.isOpenEmbedding_coe (X := ℕ)).isOpenMap ({(0 : ℕ)} : Set ℕ) (isOpen_discrete _)
  rw [← Set.singleton_prod_singleton]
  exact h1.prod h2

private instance : TotallyDisconnectedSpace (OnePoint OmegaOne × OnePoint ℕ) := by
  let : TotallySeparatedSpace (OnePoint OmegaOne) :=
    (Homeomorph.totallySeparatedSpace_iff (onePointHomeomorphWithTop OmegaOne)).2
      totallySeparatedSpace_of_wellFoundedLT
  let : TotallySeparatedSpace (OnePoint ℕ) :=
    (Homeomorph.totallySeparatedSpace_iff (onePointHomeomorphWithTop ℕ)).2
      totallySeparatedSpace_of_wellFoundedLT
  infer_instance

namespace Corkscrew

/-- The bridge tree over the Tychonoff corkscrew is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology Corkscrew :=
  BiconnectedBridgeTree.not_firstCountableTopology

/-- The bridge tree over the Tychonoff corkscrew is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace Corkscrew :=
  BiconnectedBridgeTree.not_separableSpace

/-- The bridge tree over the Tychonoff corkscrew is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace Corkscrew :=
  BiconnectedBridgeTree.not_baireSpace

/-- The bridge tree over the Tychonoff corkscrew has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Corkscrew := by
  let : ScatteredSpace TychonoffCorkscrew.Space := TychonoffCorkscrew.scatteredSpace
  exact BiconnectedBridgeTree.hasCountableDispersionSet

/-- The bridge tree over the Tychonoff corkscrew is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace Corkscrew := by
  let : ScatteredSpace TychonoffCorkscrew.Space := TychonoffCorkscrew.scatteredSpace
  exact BiconnectedBridgeTree.not_homogeneousSpace_of_scattered

end Corkscrew

namespace DeletedPlank

/-- The bridge tree over the deleted Tychonoff plank is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology DeletedPlank :=
  BiconnectedBridgeTree.not_firstCountableTopology

/-- The bridge tree over the deleted Tychonoff plank is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace DeletedPlank :=
  BiconnectedBridgeTree.not_separableSpace

/-- The bridge tree over the deleted Tychonoff plank is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace DeletedPlank :=
  BiconnectedBridgeTree.not_baireSpace

/-- The bridge tree over the deleted Tychonoff plank has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet DeletedPlank :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The bridge tree over the deleted Tychonoff plank is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace DeletedPlank := by
  let b : DeletedTychonoffPlank :=
    ⟨(((⊥ : OmegaOne) : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ)),
      fun h ↦ OnePoint.coe_ne_infty (⊥ : OmegaOne) (congrArg Prod.fst h)⟩
  have hb : IsOpen ({b} : Set DeletedTychonoffPlank) := by
    have heq : ({b} : Set DeletedTychonoffPlank) =
        Subtype.val ⁻¹' {(((⊥ : OmegaOne) : OnePoint OmegaOne),
          ((0 : ℕ) : OnePoint ℕ))} := by
      ext x
      simp only [mem_singleton_iff, Subtype.ext_iff, mem_preimage, b]
    rw [heq]
    exact isOpen_singleton_plankZero.preimage continuous_subtypeVal
  exact BiconnectedBridgeTree.not_homogeneousSpace_of_isolated b hb

end DeletedPlank

namespace OrdinalSeed

/-- The bridge tree over `ω₁` is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology OrdinalSeed :=
  BiconnectedBridgeTree.not_firstCountableTopology

/-- The bridge tree over `ω₁` is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace OrdinalSeed :=
  BiconnectedBridgeTree.not_separableSpace

/-- The bridge tree over `ω₁` is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace OrdinalSeed :=
  BiconnectedBridgeTree.not_baireSpace

/-- The bridge tree over `ω₁` has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet OrdinalSeed :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The bridge tree over `ω₁` is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace OrdinalSeed :=
  BiconnectedBridgeTree.not_homogeneousSpace_of_isolated ⊥ isOpen_singleton_zero_omegaOne

end OrdinalSeed

namespace Plank

/-- The bridge tree over the compact Tychonoff plank is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology Plank :=
  BiconnectedBridgeTree.not_firstCountableTopology

/-- The bridge tree over the compact Tychonoff plank is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace Plank :=
  BiconnectedBridgeTree.not_separableSpace

/-- The bridge tree over the compact Tychonoff plank is not Lindelöf. -/
theorem not_lindelofSpace : ¬ LindelofSpace Plank :=
  BiconnectedBridgeTree.not_lindelofSpace

/-- The bridge tree over the compact Tychonoff plank is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace Plank :=
  BiconnectedBridgeTree.not_baireSpace

/-- The bridge tree over the compact Tychonoff plank has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Plank :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The bridge tree over the compact Tychonoff plank is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace Plank :=
  BiconnectedBridgeTree.not_homogeneousSpace_of_isolated
    (((⊥ : OmegaOne) : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ)) isOpen_singleton_plankZero

end Plank

namespace BingH

/-- The bridge tree over Bing's Example H is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology BingH :=
  BiconnectedBridgeTree.not_firstCountableTopology

/-- The bridge tree over Bing's Example H is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace BingH :=
  BiconnectedBridgeTree.not_separableSpace

/-- The bridge tree over Bing's Example H is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace BingH :=
  BiconnectedBridgeTree.not_baireSpace

/-- The bridge tree over Bing's Example H has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet BingH :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The bridge tree over Bing's Example H is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace BingH :=
  BiconnectedBridgeTree.not_homogeneousSpace_of_isolated
    (BingExampleH.liftBinary ∅ 0)
    (BingExampleH.isOpen_singleton_of_not_principal (BingExampleH.liftBinary_not_principal ∅ 0))

end BingH

namespace Point

/-- The bridge tree over a point is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology Point :=
  BiconnectedBridgeTree.not_firstCountableTopology

/-- The bridge tree over a point is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace Point :=
  BiconnectedBridgeTree.not_separableSpace

/-- The bridge tree over a point is not Lindelöf. -/
theorem not_lindelofSpace : ¬ LindelofSpace Point :=
  BiconnectedBridgeTree.not_lindelofSpace

/-- The bridge tree over a point is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace Point :=
  BiconnectedBridgeTree.not_baireSpace

/-- The bridge tree over a point has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Point :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The bridge tree over a point is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace Point :=
  BiconnectedBridgeTree.not_homogeneousSpace_of_isolated () (isOpen_discrete _)

end Point

end TopologyByExample.BridgeProfiles
