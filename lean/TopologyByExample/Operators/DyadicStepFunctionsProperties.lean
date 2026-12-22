/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DyadicStepFunctions
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Topology.ClopenBox

/-!
# Properties of spaces of dyadic step functions

## Main statements

* `TopologyByExample.DyadicSteps.isEmbedding_const`: `X` embeds as the constant functions.
* `t1Space_iff`, `t2Space_iff`, `t25Space_iff`, `functionallyHausdorffSpace_iff`,
  `regularSpace_iff`, `completelyRegularSpace_iff`, `semiregularSpace_iff`: separation axioms.
* `preconnectedSpace_iff`, `stronglyConnectedSpace_iff`: connectedness.
* `firstCountableTopology_iff`, `secondCountableTopology_iff`, `separableSpace`, `mk_le`:
  countability and cardinality.
* `isMeagre_univ`: over a Hausdorff space with two points, the step functions form a space of the
  first category.
* `not_sequentiallyDiscreteSpace`: over a space with two points there are nontrivial convergent
  sequences.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory Filter

namespace TopologyByExample.DyadicSteps

universe u

variable {X : Type u}

/-- The step function with prescribed values on the cylinders of level `n`. -/
def ofLevel (n : ℕ) (z : (Fin n → Bool) → X) : DyadicSteps X :=
  ⟨fun t ↦ z (initial n t), fun s ↦ (isClopen_cylinder n (z ⁻¹' s)).isOpen⟩

@[simp] theorem ofLevel_apply (n : ℕ) (z : (Fin n → Bool) → X) (t : ℕ → Bool) :
    ofLevel n z t = z (initial n t) := rfl

theorem exists_ofLevel (f : DyadicSteps X) : ∃ n z, ofLevel n z = f := by
  obtain ⟨n, hn⟩ := f.exists_level
  exact ⟨n, fun a ↦ f (extend a), ext fun t ↦ hn _ _ (by simp)⟩

theorem const_injective : Function.Injective (const : X → DyadicSteps X) := fun x y h ↦ by
  simpa using DFunLike.congr_fun h fun _ ↦ false

/-- Two different step functions take two different constant values on some nonempty clopen set. -/
theorem exists_clopen_ne {f g : DyadicSteps X} (h : f ≠ g) : ∃ x y, x ≠ y ∧
    ∃ C : Set (ℕ → Bool), IsClopen C ∧ C.Nonempty ∧ (∀ t ∈ C, f t = x) ∧ ∀ t ∈ C, g t = y := by
  obtain ⟨t, ht⟩ := DFunLike.ne_iff.mp h
  exact ⟨f t, g t, ht, f ⁻¹' {f t} ∩ g ⁻¹' {g t},
    (f.isClopen_preimage _).inter (g.isClopen_preimage _), ⟨t, rfl, rfl⟩,
    fun s hs ↦ hs.1, fun s hs ↦ hs.2⟩

/-- The set where a step function takes its values in one of two complementary sets. -/
theorem coins_inter_compl (C : Set (ℕ → Bool)) (g : DyadicSteps X) (U : Set X) :
    coins.real (C ∩ g ⁻¹' Uᶜ) = coins.real C - coins.real (C ∩ g ⁻¹' U) := by
  have h := measureReal_inter_add_sdiff (μ := coins) (s := C)
    (g.isClopen_preimage U).isOpen.measurableSet
  rw [preimage_compl, ← sdiff_eq]
  linarith

theorem coins_mem_compl (f g : DyadicSteps X) (U : X → Set X) :
    coins.real {t | g t ∈ (U (f t))ᶜ} = 1 - coins.real {t | g t ∈ U (f t)} :=
  probReal_compl_eq_one_sub (isClopen_mem f g U).isOpen.measurableSet

/-- The measure of a clopen set is a dyadic rational, hence is not `1/3`. -/
theorem coins_ne_third {A : Set (ℕ → Bool)} (hA : IsClopen A) : coins.real A ≠ 1 / 3 := by
  classical
  let f : DyadicSteps Prop := ⟨fun t ↦ t ∈ A, fun s ↦ by
    have : (fun t ↦ t ∈ A) ⁻¹' s = (A ∩ {_t | True ∈ s}) ∪ (Aᶜ ∩ {_t | False ∈ s}) := by
      ext t
      by_cases h : t ∈ A <;> simp [h]
    rw [this]
    exact (hA.isOpen.inter isOpen_const).union (hA.compl.isOpen.inter isOpen_const)⟩
  obtain ⟨n, hn⟩ := f.exists_level
  have hs : coins.real A = ∑ a : Fin n → Bool, if extend a ∈ A then (1 / 2 : ℝ) ^ n else 0 := by
    rw [coins_eq_sum n hA]
    refine Finset.sum_congr rfl fun a _ ↦ ?_
    have key : ∀ t ∈ initial n ⁻¹' {a}, (t ∈ A ↔ extend a ∈ A) := fun t ht ↦
      iff_of_eq (hn t (extend a) (by simpa using ht))
    split_ifs with h
    · rw [inter_eq_left.mpr fun t ht ↦ (key t ht).mpr h, coins_cylinder]
    · rw [show initial n ⁻¹' {a} ∩ A = ∅ from
        eq_empty_of_forall_notMem fun t ht ↦ h ((key t ht.1).mp ht.2), measureReal_empty]
  rw [hs, ← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
  generalize (Finset.univ.filter fun a : Fin n → Bool ↦ extend a ∈ A).card = k
  intro h
  have h1 : (3 * k : ℝ) = 2 ^ n := by
    rw [one_div, inv_pow] at h
    field_simp at h
    linarith
  have h2 : 3 * k = 2 ^ n := by exact_mod_cast h1
  exact absurd (Nat.prime_three.dvd_of_dvd_pow (Dvd.intro k h2)) (by norm_num)

variable [TopologicalSpace X]

/-- The constant functions form a copy of `X`. -/
theorem isEmbedding_const : IsEmbedding (const : X → DyadicSteps X) := by
  have hc : Continuous (const : X → DyadicSteps X) := by
    refine continuous_generateFrom_iff.mpr ?_
    rintro _ ⟨C, U, r, hC, hU, rfl⟩
    have h : const ⁻¹' many C U r = (U ∩ {_x | r < coins.real C}) ∪ {_x | r < 0} := by
      ext x
      have hC := measureReal_nonneg (μ := coins) (s := C)
      by_cases hx : x ∈ U
      · have : C ∩ const x ⁻¹' U = C := inter_eq_left.mpr fun t _ ↦ hx
        simp only [mem_preimage, many, mem_ofPred_eq, this, mem_union, mem_inter_iff, hx, true_and]
        exact ⟨Or.inl, fun h ↦ h.elim id fun h ↦ h.trans_le hC⟩
      · have : C ∩ const x ⁻¹' U = ∅ := eq_empty_of_forall_notMem fun t h ↦ hx h.2
        simp [many, this, hx]
    rw [h]
    exact (hU.inter isOpen_const).union isOpen_const
  refine ⟨⟨le_antisymm hc.le_induced fun U hU ↦ ?_⟩, const_injective⟩
  refine isOpen_induced_iff.mpr ⟨many univ U 0, isOpen_many isClopen_univ hU 0, ?_⟩
  ext x
  by_cases hx : x ∈ U
  · have : const x ⁻¹' U = univ := eq_univ_of_forall fun t ↦ hx
    simp [many, this, hx]
  · have : const x ⁻¹' U = ∅ := eq_empty_of_forall_notMem fun t h ↦ hx h
    simp [many, this, hx]

theorem near_mem_nhds (f : DyadicSteps X) {U : X → Set X} (hU : ∀ x, x ∈ U x ∧ IsOpen (U x))
    {r : ℝ} (hr : r < 1) : near f U r ∈ 𝓝 f :=
  (isOpen_near f (fun x ↦ (hU x).2) r).mem_nhds (mem_near f (fun x ↦ (hU x).1) hr)

omit [TopologicalSpace X] in
theorem near_subset (f : DyadicSteps X) {U V : X → Set X} (h : ∀ x, U x ⊆ V x) {r s : ℝ}
    (hr : s ≤ r) : near f U r ⊆ near f V s := fun _ hg ↦
  hr.trans_lt <| hg.trans_le <| measureReal_mono fun _ ht ↦ h _ ht

theorem closure_many_subset {C : Set (ℕ → Bool)} (hC : IsClopen C) (U : Set X) (r : ℝ) :
    closure (many C U r) ⊆ {g | r ≤ coins.real (C ∩ g ⁻¹' closure U)} := by
  have h : {g : DyadicSteps X | r ≤ coins.real (C ∩ g ⁻¹' closure U)}ᶜ =
      many C (closure U)ᶜ (coins.real C - r) := by
    ext g
    simp only [mem_compl_iff, mem_ofPred_eq, many, not_le, coins_inter_compl C]
    constructor <;> intro <;> linarith
  refine closure_minimal (fun g hg ↦ ?_) (isOpen_compl_iff.mp (h ▸ isOpen_many hC
    isClosed_closure.isOpen_compl _))
  exact (show r < _ from hg).le.trans
    (measureReal_mono (inter_subset_inter_right _ (preimage_mono subset_closure)))

theorem closure_near_subset (f : DyadicSteps X) (U : X → Set X) (r : ℝ) :
    closure (near f U r) ⊆ {g | r ≤ coins.real {t | g t ∈ closure (U (f t))}} := by
  have h : {g : DyadicSteps X | r ≤ coins.real {t | g t ∈ closure (U (f t))}}ᶜ =
      near f (fun x ↦ (closure (U x))ᶜ) (1 - r) := by
    ext g
    simp only [mem_compl_iff, mem_ofPred_eq, near, not_le]
    have h := coins_mem_compl f g fun x ↦ closure (U x)
    simp only [mem_compl_iff] at h
    rw [h]
    constructor <;> intro <;> linarith
  refine closure_minimal (fun g hg ↦ ?_) (isOpen_compl_iff.mp (h ▸ isOpen_near f
    (fun _ ↦ isClosed_closure.isOpen_compl) _))
  exact (show r < _ from hg).le.trans (measureReal_mono fun _ ht ↦ subset_closure ht)

omit [TopologicalSpace X] in
/-- Two disjoint sets cannot both contain two thirds of the values on a clopen set. -/
theorem disjoint_aux {C : Set (ℕ → Bool)} (hC : IsClopen C) (h : C.Nonempty) {U V : Set X}
    (hUV : Disjoint U V) (g : DyadicSteps X)
    (h1 : 2 / 3 * coins.real C ≤ coins.real (C ∩ g ⁻¹' U))
    (h2 : 2 / 3 * coins.real C ≤ coins.real (C ∩ g ⁻¹' V)) : False := by
  have h3 : coins.real (C ∩ g ⁻¹' V) ≤ coins.real (C ∩ g ⁻¹' Uᶜ) :=
    measureReal_mono (inter_subset_inter_right _
      (preimage_mono (subset_compl_iff_disjoint_left.mpr hUV)))
  rw [coins_inter_compl C] at h3
  linarith [coins_pos hC h]

omit [TopologicalSpace X] in
theorem mem_many_of_eq {C : Set (ℕ → Bool)} (hC : IsClopen C) (h : C.Nonempty) {U : Set X} {x : X}
    (hx : x ∈ U) {f : DyadicSteps X} (hf : ∀ t ∈ C, f t = x) :
    f ∈ many C U (2 / 3 * coins.real C) := by
  have : C ∩ f ⁻¹' U = C := inter_eq_left.mpr fun t ht ↦ by
    rw [mem_preimage, hf t ht]
    exact hx
  change _ < coins.real (C ∩ f ⁻¹' U)
  rw [this]
  linarith [coins_pos hC h]

theorem t1Space_iff : T1Space (DyadicSteps X) ↔ T1Space X := by
  refine ⟨fun _ ↦ isEmbedding_const.t1Space, fun _ ↦ t1Space_iff_exists_open.mpr fun f g h ↦ ?_⟩
  obtain ⟨x, y, hxy, C, hC, hn, hf, hg⟩ := exists_clopen_ne h
  refine ⟨_, isOpen_many hC (isOpen_compl_singleton (x := y)) _, mem_many_of_eq hC hn hxy hf,
    fun h ↦ ?_⟩
  have : C ∩ g ⁻¹' {y}ᶜ = ∅ := eq_empty_of_forall_notMem fun t ht ↦ ht.2 (hg t ht.1)
  have h : 2 / 3 * coins.real C < coins.real (C ∩ g ⁻¹' {y}ᶜ) := h
  rw [this, measureReal_empty] at h
  linarith [coins_pos hC hn]

theorem t2Space_iff : T2Space (DyadicSteps X) ↔ T2Space X := by
  refine ⟨fun _ ↦ isEmbedding_const.t2Space, fun _ ↦ ⟨fun f g h ↦ ?_⟩⟩
  obtain ⟨x, y, hxy, C, hC, hn, hf, hg⟩ := exists_clopen_ne h
  obtain ⟨U, V, hU, hV, hx, hy, hUV⟩ := t2_separation hxy
  exact ⟨_, _, isOpen_many hC hU _, isOpen_many hC hV _, mem_many_of_eq hC hn hx hf,
    mem_many_of_eq hC hn hy hg, disjoint_left.mpr fun k h1 h2 ↦
      disjoint_aux hC hn hUV k (show _ < _ from h1).le (show _ < _ from h2).le⟩

theorem t25Space_iff : T25Space (DyadicSteps X) ↔ T25Space X := by
  refine ⟨fun _ ↦ T25Space.of_injective_continuous const_injective isEmbedding_const.continuous,
    fun _ ↦ ⟨fun f g h ↦ ?_⟩⟩
  obtain ⟨x, y, hxy, C, hC, hn, hf, hg⟩ := exists_clopen_ne h
  obtain ⟨U, hx, hU, V, hy, hV, hUV⟩ := exists_open_nhds_disjoint_closure hxy
  refine disjoint_of_disjoint_of_mem (disjoint_left.mpr fun k h1 h2 ↦ ?_)
    (mem_lift' ((isOpen_many hC hU _).mem_nhds (mem_many_of_eq hC hn hx hf)))
    (mem_lift' ((isOpen_many hC hV _).mem_nhds (mem_many_of_eq hC hn hy hg)))
  exact disjoint_aux hC hn hUV k (closure_many_subset hC U _ h1) (closure_many_subset hC V _ h2)

theorem regularSpace_iff : RegularSpace (DyadicSteps X) ↔ RegularSpace X := by
  refine ⟨fun _ ↦ isEmbedding_const.isInducing.regularSpace,
    fun _ ↦ .of_exists_mem_nhds_isClosed_subset fun f W hW ↦ ?_⟩
  obtain ⟨U, r, hr, hU, h⟩ := exists_near_subset hW
  choose V hV hVU using fun x ↦ exists_mem_nhds_isClosed_subset ((hU x).2.mem_nhds (hU x).1)
  have hi (x) : x ∈ interior (V x) ∧ IsOpen (interior (V x)) :=
    ⟨mem_interior_iff_mem_nhds.mpr (hV x), isOpen_interior⟩
  refine ⟨closure (near f (fun x ↦ interior (V x)) ((r + 1) / 2)),
    mem_of_superset (near_mem_nhds f hi (by linarith)) subset_closure, isClosed_closure,
    fun g hg ↦ h ?_⟩
  have h1 := closure_near_subset _ _ _ hg
  refine lt_of_lt_of_le (show r < (r + 1) / 2 by linarith)
    (h1.trans (measureReal_mono fun t ht ↦ ?_))
  exact (hVU _).2 (closure_minimal interior_subset (hVU _).1 ht)

/-- Regular open sets form a base of the space of step functions if they do in `X`. -/
theorem semiregularSpace [SemiregularSpace X] : SemiregularSpace (DyadicSteps X) := by
  classical
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior) fun f W hf hW ↦ ?_⟩
  obtain ⟨U, r, hr, hU, h⟩ := exists_near_subset (hW.mem_nhds hf)
  choose V hV hx hVU using fun x ↦ SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open
    (hU x).1 (hU x).2
  have hVo (x) : IsOpen (V x) := (show interior (closure (V x)) = V x from hV x) ▸ isOpen_interior
  let q : ℝ := (r + 1) / 2
  have hq : near f V q ⊆ interior (closure (near f V q)) :=
    interior_maximal subset_closure (isOpen_near f hVo q)
  refine ⟨interior (closure (near f V q)), ?_, hq (mem_near f hx (by simp only [q]; linarith)),
    fun g hg ↦ h ?_⟩
  · change interior (closure (interior (closure (near f V q)))) = _
    exact subset_antisymm
      (interior_mono (closure_minimal interior_subset isClosed_closure))
      (interior_maximal subset_closure isOpen_interior)
  obtain ⟨N, s, hs, hN, hsub⟩ := exists_near_subset (isOpen_interior.mem_nhds hg)
  obtain ⟨n, _, hf', hg'⟩ := exists_common_level f g 0
  have hz (x y : X) : ∃ z ∈ N y, (z ∈ closure (V x) → y ∈ V x) := by
    by_cases hy : y ∈ V x
    · exact ⟨y, (hN y).1, fun _ ↦ hy⟩
    · rw [← show interior (closure (V x)) = V x from hV x, mem_interior] at hy
      push Not at hy
      obtain ⟨z, hz, hz'⟩ := not_subset.mp fun h ↦ hy _ h (hN y).2 (hN y).1
      exact ⟨z, hz, fun h ↦ (hz' h).elim⟩
  choose z hzN hzV using hz
  let k : DyadicSteps X := ofLevel n fun a ↦ z (f (extend a)) (g (extend a))
  have hk (t) : k t = z (f t) (g t) := by
    change z (f (extend (initial n t))) (g (extend (initial n t))) = _
    rw [hf' _ t (by simp), hg' _ t (by simp)]
  have h1 : k ∈ near g N s := by
    have : {t | k t ∈ N (g t)} = univ := eq_univ_of_forall fun t ↦ by
      rw [mem_ofPred_eq, hk]
      exact hzN _ _
    simpa [near, this]
  have h2 := closure_near_subset _ _ _ (interior_subset (hsub h1))
  refine lt_of_lt_of_le (show r < q by simp only [q]; linarith) (h2.trans (measureReal_mono ?_))
  intro t ht
  rw [mem_ofPred_eq, hk] at ht
  exact hVU _ (hzV _ _ ht)

/-- Values in the closures of the prescribed sets can be moved into the sets. -/
theorem near_closure_subset (f : DyadicSteps X) (V : X → Set X) (r : ℝ) :
    near f (fun x ↦ closure (V x)) r ⊆ closure (near f V r) := by
  classical
  refine fun g hg ↦ mem_closure_iff_nhds.mpr fun W hW ↦ ?_
  obtain ⟨N, s, hs, hN, hsub⟩ := exists_near_subset hW
  obtain ⟨n, _, hf', hg'⟩ := exists_common_level f g 0
  have hz (x y : X) : ∃ z ∈ N y, (y ∈ closure (V x) → z ∈ V x) := by
    by_cases hy : y ∈ closure (V x)
    · obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy _ (hN y).2 (hN y).1
      exact ⟨z, hz, fun _ ↦ hz'⟩
    · exact ⟨y, (hN y).1, fun h ↦ (hy h).elim⟩
  choose z hzN hzV using hz
  let k : DyadicSteps X := ofLevel n fun a ↦ z (f (extend a)) (g (extend a))
  have hk (t) : k t = z (f t) (g t) := by
    change z (f (extend (initial n t))) (g (extend (initial n t))) = _
    rw [hf' _ t (by simp), hg' _ t (by simp)]
  refine ⟨k, hsub ?_, (show r < _ from hg).trans_le (measureReal_mono fun t ht ↦ ?_)⟩
  · have : {t | k t ∈ N (g t)} = univ := eq_univ_of_forall fun t ↦ by
      rw [mem_ofPred_eq, hk]
      exact hzN _ _
    simpa [near, this]
  · rw [mem_ofPred_eq, hk]
    exact hzV _ _ ht

/-- The space of step functions is semiregular exactly when `X` is. -/
theorem semiregularSpace_iff : SemiregularSpace (DyadicSteps X) ↔ SemiregularSpace X := by
  refine ⟨fun h ↦ ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior)
    fun x U hx hU ↦ ?_⟩, fun _ ↦ semiregularSpace⟩
  have mem (y : X) {A : Set X} : const y ∈ many univ A 0 ↔ y ∈ A := by
    by_cases hy : y ∈ A
    · have : const y ⁻¹' A = univ := eq_univ_of_forall fun t ↦ hy
      simp [many, this, hy]
    · have : const y ⁻¹' A = ∅ := eq_empty_of_forall_notMem fun t h ↦ hy h
      simp [many, this, hy]
  obtain ⟨O, hO, hxO, hOU⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    ((mem x).mpr hx) (isOpen_many isClopen_univ hU 0)
  obtain ⟨V, r, hr, hV, hVO⟩ := exists_near_subset
    ((h.isTopologicalBasis.isOpen hO).mem_nhds hxO)
  refine ⟨interior (closure (V x)), ?_, interior_maximal subset_closure (hV x).2 (hV x).1,
    fun y hy ↦ (mem y).mp (hOU ?_)⟩
  · change interior (closure (interior (closure (V x)))) = _
    exact subset_antisymm
      (interior_mono (closure_minimal interior_subset isClosed_closure))
      (interior_maximal subset_closure isOpen_interior)
  · rw [← show interior (closure O) = O from hO]
    refine interior_maximal ?_
      (isOpen_near (const x) (U := fun x ↦ interior (closure (V x))) (fun _ ↦ isOpen_interior) r)
      ?_
    · exact (near_subset _ (fun _ ↦ interior_subset) le_rfl).trans
        ((near_closure_subset _ _ _).trans (closure_mono hVO))
    · have : {t | const y t ∈ interior (closure (V (const x t)))} = univ :=
        eq_univ_of_forall fun t ↦ hy
      change r < coins.real _
      rw [this, probReal_univ]
      exact hr

/-- The space of step functions is connected exactly when `X` is. -/
theorem preconnectedSpace_iff : PreconnectedSpace (DyadicSteps X) ↔ PreconnectedSpace X := by
  refine ⟨fun _ ↦ preconnectedSpace_iff_clopen.mpr fun A hA ↦ ?_, fun _ ↦ preconnectedSpace⟩
  have h : (many univ A (1 / 3))ᶜ = many univ Aᶜ (2 / 3) := by
    ext g
    have hu := coins_inter_compl univ g A
    simp only [univ_inter, probReal_univ] at hu
    simp only [many, mem_compl_iff, mem_ofPred_eq, univ_inter, not_lt, hu]
    refine ⟨fun h ↦ ?_, fun h ↦ by linarith⟩
    linarith [h.lt_of_ne (coins_ne_third (g.isClopen_preimage A))]
  have hc : IsClopen (many univ A (1 / 3) : Set (DyadicSteps X)) :=
    ⟨⟨h ▸ isOpen_many isClopen_univ hA.compl.isOpen _⟩, isOpen_many isClopen_univ hA.isOpen _⟩
  have key (x : X) : const x ∈ many univ A (1 / 3) ↔ x ∈ A := by
    by_cases hx : x ∈ A
    · have : const x ⁻¹' A = univ := eq_univ_of_forall fun t ↦ hx
      simp only [many, mem_ofPred_eq, univ_inter, this, probReal_univ, hx, iff_true]
      norm_num
    · have : const x ⁻¹' A = ∅ := eq_empty_of_forall_notMem fun t h ↦ hx h
      simp only [many, mem_ofPred_eq, univ_inter, this, measureReal_empty, hx, iff_false]
      norm_num
  refine (isClopen_iff.mp hc).imp (fun h ↦ ?_) fun h ↦ ?_
  · exact eq_empty_of_forall_notMem fun x hx ↦ (notMem_empty (const x) (h ▸ (key x).mpr hx)).elim
  · exact eq_univ_of_forall fun x ↦ (key x).mp (h ▸ mem_univ _)

/-- The integral of the values of a continuous function on `X` over a clopen set. -/
noncomputable def integral (C : Set (ℕ → Bool)) (φ : X → ℝ) (g : DyadicSteps X) : ℝ :=
  ∫ t in C, φ (g t) ∂coins

omit [TopologicalSpace X] in
theorem integrable (φ : X → ℝ) (g : DyadicSteps X) : Integrable (fun t ↦ φ (g t)) coins :=
  (((LocallyConstant.isLocallyConstant g).comp φ).continuous).integrable_of_hasCompactSupport
    (.of_compactSpace _)

theorem continuous_integral (C : Set (ℕ → Bool)) {φ : X → ℝ} (hφ : Continuous φ)
    (h01 : ∀ x, φ x ∈ Icc 0 1) : Continuous (integral C φ) := by
  refine continuous_iff_continuousAt.mpr fun f ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  let U : X → Set X := fun x ↦ φ ⁻¹' Metric.ball (φ x) (ε / 2)
  have hU (x) : x ∈ U x ∧ IsOpen (U x) :=
    ⟨Metric.mem_ball_self (half_pos hε), Metric.isOpen_ball.preimage hφ⟩
  filter_upwards [near_mem_nhds f hU (show 1 - ε / 2 < 1 by linarith)] with g hg
  let B : Set (ℕ → Bool) := {t | g t ∈ (U (f t))ᶜ}
  have hB : MeasurableSet B := (isClopen_mem f g fun x ↦ (U x)ᶜ).isOpen.measurableSet
  have h1 : coins.real B < ε / 2 := by
    rw [coins_mem_compl]
    linarith [show 1 - ε / 2 < _ from hg]
  rw [Real.dist_eq, integral, integral,
    ← integral_sub (integrable φ g).integrableOn (integrable φ f).integrableOn]
  have hi : Integrable (fun t ↦ ε / 2 + B.indicator (fun _ ↦ (1 : ℝ)) t) coins :=
    (integrable_const _).add ((integrable_const _).indicator hB)
  calc |∫ t in C, φ (g t) - φ (f t) ∂coins|
      ≤ ∫ t in C, |φ (g t) - φ (f t)| ∂coins := abs_integral_le_integral_abs
    _ ≤ ∫ t, |φ (g t) - φ (f t)| ∂coins := setIntegral_le_integral
        ((integrable φ g).sub (integrable φ f)).abs (.of_forall fun _ ↦ abs_nonneg _)
    _ ≤ ∫ t, (ε / 2 + B.indicator (fun _ ↦ (1 : ℝ)) t) ∂coins := by
        refine integral_mono ((integrable φ g).sub (integrable φ f)).abs hi fun t ↦ ?_
        by_cases ht : t ∈ B
        · have := h01 (g t)
          have := h01 (f t)
          simp only [mem_Icc] at *
          simp only [indicator_of_mem ht]
          exact (abs_le.mpr ⟨by linarith, by linarith⟩ : |φ (g t) - φ (f t)| ≤ 1).trans
            (by linarith)
        · simp only [indicator_of_notMem ht, add_zero]
          exact (show dist (φ (g t)) (φ (f t)) < ε / 2 from not_not.mp ht).le
    _ = ε / 2 + coins.real B := by
        rw [integral_add (integrable_const _) ((integrable_const _).indicator hB),
          integral_indicator hB]
        simp
    _ < ε := by linarith

omit [TopologicalSpace X] in
theorem integral_of_eq {C : Set (ℕ → Bool)} (hC : IsClopen C) {φ : X → ℝ} {g : DyadicSteps X}
    {x : X} (h : ∀ t ∈ C, g t = x) : integral C φ g = coins.real C * φ x := by
  rw [integral, setIntegral_congr_fun hC.isOpen.measurableSet fun t ht ↦ by
    rw [h t ht]]
  simp

/-- Distinct points are separated by continuous functions exactly when the same is true in `X`. -/
theorem functionallyHausdorffSpace_iff :
    FunctionallyHausdorffSpace (DyadicSteps X) ↔ FunctionallyHausdorffSpace X := by
  constructor
  · refine fun h ↦ ⟨fun x y hxy ↦ ?_⟩
    obtain ⟨φ, hx, hy⟩ := h.exists_continuousMap _ _ (const_injective.ne hxy)
    exact ⟨φ.comp ⟨const, isEmbedding_const.continuous⟩, hx, hy⟩
  · refine fun h ↦ functionallyHausdorffSpace_iff_real.mpr fun f g hfg ↦ ?_
    obtain ⟨x, y, hxy, C, hC, hn, hf, hg⟩ := exists_clopen_ne hfg
    obtain ⟨φ, hx, hy⟩ := h.exists_continuousMap _ _ hxy
    refine ⟨⟨integral C fun x ↦ (φ x : ℝ), continuous_integral C (by fun_prop)
      fun x ↦ (φ x).property⟩, ?_⟩
    rw [ContinuousMap.coe_mk]
    rw [integral_of_eq hC hf, integral_of_eq hC hg, hx, hy]
    simpa using (coins_pos hC hn).ne

/-- Every continuous real function on the space of step functions is constant exactly when the same
is true of `X`. -/
theorem stronglyConnectedSpace_iff :
    StronglyConnectedSpace (DyadicSteps X) ↔ StronglyConnectedSpace X := by
  constructor
  · refine fun h ↦ ⟨fun φ x y ↦ ?_⟩
    by_contra hxy
    have hd : φ y - φ x ≠ 0 := sub_ne_zero.mpr (Ne.symm hxy)
    let ψ : X → ℝ := fun z ↦ projIcc (0 : ℝ) 1 zero_le_one ((φ z - φ x) / (φ y - φ x))
    have hψ : Continuous ψ := by fun_prop
    have he := h.apply_eq_apply ⟨integral univ ψ, continuous_integral univ hψ
      fun z ↦ (projIcc (0 : ℝ) 1 _ _).property⟩ (const x) (const y)
    rw [ContinuousMap.coe_mk, integral_of_eq isClopen_univ (x := x) fun _ _ ↦ rfl,
      integral_of_eq isClopen_univ (x := y) fun _ _ ↦ rfl] at he
    simp [ψ, hd] at he
  · refine fun h ↦ ⟨fun F f g ↦ ?_⟩
    obtain ⟨n, _, hf, hg⟩ := exists_common_level f g 0
    refine mix_induction (p := fun k ↦ F k = F g) hf hg rfl fun k a _ x y hx ↦ ?_
    exact (h.apply_eq_apply (F.comp ⟨_, continuous_patch (isClopen_cylinder n {a}) k⟩) y x).trans hx

/-- The space of step functions is completely regular exactly when `X` is. -/
theorem completelyRegularSpace_iff :
    CompletelyRegularSpace (DyadicSteps X) ↔ CompletelyRegularSpace X := by
  refine ⟨fun _ ↦ isEmbedding_const.isInducing.completelyRegularSpace,
    fun _ ↦ ⟨fun f K hK hf ↦ ?_⟩⟩
  obtain ⟨U, r, hr, hU, h⟩ := exists_near_subset (hK.isOpen_compl.mem_nhds hf)
  choose φ hφ h0 h1 using fun x ↦ CompletelyRegularSpace.completely_regular x (U x)ᶜ
    (hU x).2.isClosed_compl fun h ↦ h (hU x).1
  obtain ⟨n, hn⟩ := f.exists_level
  let F : DyadicSteps X → ℝ := fun g ↦ ∑ a : Fin n → Bool,
    integral (initial n ⁻¹' {a}) (fun y ↦ (φ (f (extend a)) y : ℝ)) g
  have hF : Continuous F := continuous_finsetSum _ fun a _ ↦
    continuous_integral _ (continuous_subtypeVal.comp (hφ _)) fun x ↦ (φ _ x).property
  have hfa (a : Fin n → Bool) : ∀ t ∈ initial n ⁻¹' {a}, f t = f (extend a) :=
    fun t ht ↦ hn _ _ (by simpa using ht)
  have hF0 : F f = 0 := Finset.sum_eq_zero fun a _ ↦ by
    rw [integral_of_eq (isClopen_cylinder n _) (hfa a), h0]
    simp
  have hFK : ∀ g ∈ K, 1 - r ≤ F g := by
    intro g hg
    have hb : coins.real {t | g t ∈ U (f t)} ≤ r := not_lt.mp fun hlt ↦ h hlt hg
    have hb' := coins_mem_compl f g U
    have : coins.real {t | g t ∈ (U (f t))ᶜ} ≤ F g := by
      rw [coins_eq_sum n (isClopen_mem f g fun x ↦ (U x)ᶜ)]
      refine Finset.sum_le_sum fun a _ ↦ ?_
      have hm := (isClopen_mem f g fun x ↦ (U x)ᶜ).isOpen.measurableSet
      have hm' := (isClopen_cylinder n {a}).isOpen.measurableSet
      rw [inter_comm, ← measureReal_restrict_apply hm, ← integral_indicator_one hm]
      refine integral_mono_ae ((integrable_const _).indicator hm).integrableOn
        (integrable (fun y ↦ (φ (f (extend a)) y : ℝ)) g).integrableOn
        ((ae_restrict_mem hm').mono fun t ht ↦ ?_)
      by_cases hu : g t ∈ U (f t)
      · simpa [indicator, hu] using (φ _ _).property.1
      · have : φ (f (extend a)) (g t) = 1 := h1 _ (hfa a t ht ▸ hu)
        simp [indicator, hu, this]
    linarith
  have hr' : 0 < 1 - r := sub_pos.mpr hr
  refine ⟨fun g ↦ projIcc 0 1 zero_le_one (F g / (1 - r)),
    continuous_projIcc.comp (hF.div_const _), ?_, fun g hg ↦ ?_⟩
  · simp [hF0]
  · exact projIcc_of_right_le _ ((one_le_div hr').mpr (hFK g hg))

omit [TopologicalSpace X] in
/-- The space of step functions is at most as large as the larger of `X` and a countable set. -/
theorem mk_le : Cardinal.mk (DyadicSteps X) ≤ max (Cardinal.mk X) Cardinal.aleph0 := by
  have hs : Function.Surjective
      (fun p : Σ n : ℕ, (Fin n → Bool) → X ↦ (ofLevel p.1 p.2 : DyadicSteps X)) := fun f ↦ by
    obtain ⟨n, z, h⟩ := exists_ofLevel f
    exact ⟨⟨n, z⟩, h⟩
  refine (Cardinal.mk_le_of_surjective hs).trans ?_
  rw [Cardinal.mk_sigma]
  refine (Cardinal.sum_le_lift_mk_mul_iSup _).trans ?_
  have h1 : ⨆ n : ℕ, Cardinal.mk ((Fin n → Bool) → X) ≤ max (Cardinal.mk X) Cardinal.aleph0 := by
    refine ciSup_le' fun n ↦ ?_
    rw [Cardinal.mk_arrow, Cardinal.mk_fintype (Fin n → Bool), Cardinal.lift_natCast,
      Cardinal.lift_uzero]
    exact Cardinal.power_nat_le_max
  refine (mul_le_mul' (Cardinal.lift_le_aleph0.mpr Cardinal.mk_le_aleph0) h1).trans ?_
  rw [Cardinal.aleph0_mul_eq (le_max_right _ _)]

omit [TopologicalSpace X] in
theorem mk_ge : Cardinal.mk X ≤ Cardinal.mk (DyadicSteps X) :=
  Cardinal.mk_le_of_injective const_injective

omit [TopologicalSpace X] in
theorem countable_iff : Countable (DyadicSteps X) ↔ Countable X := by
  rw [← Cardinal.mk_le_aleph0_iff, ← Cardinal.mk_le_aleph0_iff]
  exact ⟨mk_ge.trans, fun h ↦ mk_le.trans (max_le h le_rfl)⟩

omit [TopologicalSpace X] in
theorem mk_eq_continuum_iff :
    Cardinal.mk (DyadicSteps X) = Cardinal.continuum ↔ Cardinal.mk X = Cardinal.continuum := by
  constructor
  · intro h
    refine le_antisymm (h ▸ mk_ge) (not_lt.mp fun hx ↦ ?_)
    exact (h ▸ mk_le (X := X)).not_gt (max_lt hx Cardinal.aleph0_lt_continuum)
  · intro h
    refine le_antisymm (mk_le.trans (max_le h.le Cardinal.aleph0_le_continuum)) (h ▸ mk_ge)

omit [TopologicalSpace X] in
theorem mk_lt_continuum_iff :
    Cardinal.mk (DyadicSteps X) < Cardinal.continuum ↔ Cardinal.mk X < Cardinal.continuum :=
  ⟨mk_ge.trans_lt, fun h ↦ mk_le.trans_lt (max_lt h Cardinal.aleph0_lt_continuum)⟩

omit [TopologicalSpace X] in
theorem mk_le_two_power_continuum_iff : Cardinal.mk (DyadicSteps X) ≤ 2 ^ Cardinal.continuum ↔
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
  ⟨mk_ge.trans, fun h ↦ mk_le.trans (max_le h
    (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor _).le))⟩

/-- Step functions with values in a countable dense set are dense. -/
theorem separableSpace [SeparableSpace X] : SeparableSpace (DyadicSteps X) := by
  classical
  let D := (exists_countable_dense X).choose
  have hD : D.Countable := (exists_countable_dense X).choose_spec.1
  have hd : Dense D := (exists_countable_dense X).choose_spec.2
  have := hD.to_subtype
  refine ⟨⟨range fun p : Σ n : ℕ, (Fin n → Bool) → D ↦ ofLevel p.1 fun a ↦ (p.2 a : X),
    countable_range _, fun f ↦ mem_closure_iff_nhds.mpr fun W hW ↦ ?_⟩⟩
  obtain ⟨U, r, hr, hU, h⟩ := exists_near_subset hW
  obtain ⟨n, hn⟩ := f.exists_level
  choose d hd' hdD using fun x ↦ hd.exists_mem_open (hU x).2 ⟨x, (hU x).1⟩
  refine ⟨_, h ?_, ⟨n, fun a ↦ ⟨d (f (extend a)), hd' _⟩⟩, rfl⟩
  have : {t | ofLevel n (fun a ↦ d (f (extend a))) t ∈ U (f t)} = univ :=
    eq_univ_of_forall fun t ↦ by
      rw [mem_ofPred_eq, ofLevel_apply, hn (extend (initial n t)) t (by simp)]
      exact hdD _
  change r < coins.real _
  rw [this, probReal_univ]
  exact hr

theorem firstCountableTopology_iff :
    FirstCountableTopology (DyadicSteps X) ↔ FirstCountableTopology X := by
  refine ⟨fun _ ↦ isEmbedding_const.isInducing.firstCountableTopology, fun _ ↦ ⟨fun f ↦ ?_⟩⟩
  choose V hV using fun x : X ↦ (𝓝 x).exists_antitone_basis
  have hi (k : ℕ) (x : X) : x ∈ interior (V x k) ∧ IsOpen (interior (V x k)) :=
    ⟨mem_interior_iff_mem_nhds.mpr ((hV x).mem k), isOpen_interior⟩
  have hb : (𝓝 f).HasBasis (fun _ : ℕ ↦ True)
      fun k ↦ near f (fun x ↦ interior (V x k)) (1 - 1 / (k + 1)) := by
    refine ⟨fun W ↦ ⟨fun hW ↦ ?_, fun ⟨k, _, h⟩ ↦ mem_of_superset
      (near_mem_nhds f (hi k) (sub_lt_self _ (by positivity))) h⟩⟩
    obtain ⟨U, r, hr, hU, h⟩ := exists_near_subset hW
    obtain ⟨n, hn⟩ := f.exists_level
    have h1 : ∀ᶠ k : ℕ in atTop, ∀ a : Fin n → Bool, V (f (extend a)) k ⊆ U (f (extend a)) :=
      eventually_all.mpr fun a ↦ (hV _).eventually_subset ((hU _).2.mem_nhds (hU _).1)
    have h2 : ∀ᶠ k : ℕ in atTop, r < 1 - 1 / ((k : ℝ) + 1) := by
      have := tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ).const_sub 1
      rw [sub_zero] at this
      exact this.eventually_const_lt hr
    obtain ⟨k, hk, hk'⟩ := (h1.and h2).exists
    refine ⟨k, trivial, fun g hg ↦ h <| hk'.trans <| lt_of_lt_of_le hg <| measureReal_mono ?_⟩
    intro t ht
    have := hk (initial n t)
    rw [hn (extend (initial n t)) t (by simp)] at this
    exact this (interior_subset ht)
  exact hb.isCountablyGenerated

theorem secondCountableTopology_iff :
    SecondCountableTopology (DyadicSteps X) ↔ SecondCountableTopology X := by
  refine ⟨fun _ ↦ isEmbedding_const.secondCountableTopology, fun _ ↦ ⟨?_⟩⟩
  have := Clopens.countable_iff_secondCountable (X := ℕ → Bool) |>.mpr inferInstance
  let b : Set (Set (DyadicSteps X)) :=
    range fun p : Clopens (ℕ → Bool) × Finset (countableBasis X) × ℚ ↦
      many (p.1 : Set (ℕ → Bool)) (⋃ B ∈ p.2.1, (B : Set X)) p.2.2
  refine ⟨b, countable_range _, le_antisymm (le_generateFrom ?_) (le_generateFrom ?_)⟩
  · rintro _ ⟨p, rfl⟩
    exact isOpen_many p.1.isClopen
      (isOpen_biUnion fun B _ ↦ isOpen_of_mem_countableBasis B.property) _
  · rintro _ ⟨C, U, r, hC, hU, rfl⟩
    refine (@isOpen_iff_forall_mem_open _ (generateFrom b) _).mpr fun g hg ↦ ?_
    obtain ⟨n, hn⟩ := g.exists_level
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (show r < _ from hg)
    have hB (a : Fin n → Bool) : ∃ T : Finset (countableBasis X), (⋃ B ∈ T, (B : Set X)) ⊆ U ∧
        (g (extend a) ∈ U → g (extend a) ∈ ⋃ B ∈ T, (B : Set X)) := by
      by_cases h : g (extend a) ∈ U
      · obtain ⟨B, hB, hx, hBU⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open h hU
        exact ⟨{⟨B, hB⟩}, by simpa using hBU, fun _ ↦ by simpa using hx⟩
      · exact ⟨∅, by simp, fun h' ↦ (h h').elim⟩
    classical
    choose T hTU hT using hB
    let S := Finset.univ.biUnion T
    have hS : (⋃ B ∈ S, (B : Set X)) ⊆ U := iUnion₂_subset fun B hB ↦ by
      obtain ⟨a, _, ha⟩ := Finset.mem_biUnion.mp hB
      exact (subset_biUnion_of_mem (u := fun B : countableBasis X ↦ (B : Set X)) ha).trans (hTU a)
    refine ⟨many C (⋃ B ∈ S, (B : Set X)) q, fun h hh ↦ ?_, .basic _ ⟨⟨⟨C, hC⟩, S, q⟩, rfl⟩, ?_⟩
    · exact (hq.trans hh).trans_le
        (measureReal_mono (inter_subset_inter_right _ (preimage_mono hS)))
    · refine hq'.trans_le (measureReal_mono fun t ht ↦ ⟨ht.1, ?_⟩)
      have he := hn (extend (initial n t)) t (by simp)
      have h1 := hT (initial n t) (by rw [he]; exact ht.2)
      rw [he] at h1
      obtain ⟨B, hB, hx⟩ := mem_iUnion₂.mp h1
      exact mem_iUnion₂.mpr ⟨B, Finset.mem_biUnion.mpr ⟨_, Finset.mem_univ _, hB⟩, hx⟩

/-- Changing the value on small cylinders gives a sequence that converges. -/
theorem tendsto_patch (f : DyadicSteps X) (y : X) :
    Tendsto (fun n ↦ patch (isClopen_cylinder n {fun _ ↦ false}) f y) atTop (𝓝 f) := by
  refine tendsto_def.mpr fun W hW ↦ ?_
  obtain ⟨U, r, hr, hU, h⟩ := exists_near_subset hW
  have hp : ∀ᶠ n : ℕ in atTop, (1 / 2 : ℝ) ^ n < 1 - r :=
    (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).eventually_lt_const
      (sub_pos.mpr hr)
  filter_upwards [hp] with n hn
  refine h ?_
  have hc : MeasurableSet (initial n ⁻¹' {fun _ ↦ false}) :=
    (isClopen_cylinder n _).isOpen.measurableSet
  have h1 := probReal_compl_eq_one_sub (μ := coins) hc
  rw [coins_cylinder] at h1
  refine lt_of_lt_of_le (show r < coins.real (initial n ⁻¹' {fun _ ↦ false})ᶜ by linarith)
    (measureReal_mono fun t ht ↦ ?_)
  rw [mem_ofPred_eq, patch_of_notMem _ _ _ ht]
  exact (hU _).1

/-- Over a space with two points there are nontrivial convergent sequences. -/
theorem not_sequentiallyDiscreteSpace [Nontrivial X] :
    ¬ SequentiallyDiscreteSpace (DyadicSteps X) := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨n, hn⟩ := (h.eventually_eq_of_tendsto _ _ (tendsto_patch (const x) y)).exists
  have := DFunLike.congr_fun hn fun _ ↦ false
  rw [patch_of_mem _ _ _ (show _ ∈ initial n ⁻¹' _ from rfl)] at this
  exact hxy this.symm

/-- Over a Hausdorff space with two points, the space of step functions is of first category. -/
theorem isMeagre_univ [T2Space X] [Nontrivial X] : IsMeagre (univ : Set (DyadicSteps X)) := by
  let A : ℕ → Set (DyadicSteps X) := fun n ↦ {f | ∀ s t, initial n s = initial n t → f s = f t}
  have hA : univ = ⋃ n, A n := (eq_univ_of_forall fun f ↦
    mem_iUnion.mpr f.exists_level).symm
  have hc (n) : IsClosed (A n) := by
    refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun f hf ↦ ?_)
    simp only [A, mem_compl_iff, mem_ofPred_eq, not_forall] at hf
    obtain ⟨s, t, hst, hf⟩ := hf
    obtain ⟨U, V, hU, hV, hx, hy, hUV⟩ := t2_separation hf
    let C : (ℕ → Bool) → Set (ℕ → Bool) := fun s ↦ initial n ⁻¹' {initial n s} ∩ f ⁻¹' {f s}
    have hC (s) : IsClopen (C s) := (isClopen_cylinder n _).inter (f.isClopen_preimage _)
    have hn (s) : (C s).Nonempty := ⟨s, rfl, rfl⟩
    have ex {g : DyadicSteps X} {s} {U : Set X}
        (h : g ∈ many (C s) U (2 / 3 * coins.real (C s))) : ∃ u ∈ C s, g u ∈ U := by
      by_contra hn'
      have he : C s ∩ g ⁻¹' U = ∅ := eq_empty_of_forall_notMem fun u hu ↦ hn' ⟨u, hu⟩
      have h : _ < coins.real (C s ∩ g ⁻¹' U) := h
      rw [he, measureReal_empty] at h
      linarith [coins_pos (hC s) (hn s)]
    refine ⟨_, fun g hg hgA ↦ ?_, (isOpen_many (hC s) hU _).inter (isOpen_many (hC t) hV _),
      mem_many_of_eq (hC s) (hn s) hx fun u hu ↦ hu.2,
      mem_many_of_eq (hC t) (hn t) hy fun u hu ↦ hu.2⟩
    obtain ⟨u, hu, hu'⟩ := ex hg.1
    obtain ⟨v, hv, hv'⟩ := ex hg.2
    have he : g u = g v := hgA u v (hu.1.trans (hst.trans hv.1.symm))
    exact disjoint_left.mp hUV hu' (he ▸ hv')
  rw [hA]
  refine isMeagre_iUnion fun n ↦ ((hc n).isNowhereDense_iff.mpr ?_).isMeagre
  refine eq_empty_of_forall_notMem fun f hf ↦ ?_
  obtain ⟨y, hy⟩ := exists_ne (f fun _ ↦ false)
  obtain ⟨m, hm, hnm⟩ := ((tendsto_patch f y).eventually
    (isOpen_interior.mem_nhds hf) |>.and (eventually_gt_atTop n)).exists
  have h := interior_subset hm (fun _ ↦ false) (fun i ↦ decide (n ≤ i)) (by
    ext i
    simp [initial])
  rw [patch_of_mem _ _ _ (show _ ∈ initial m ⁻¹' _ from rfl), patch_of_notMem _ _ _ fun h ↦ by
    simpa [initial] using congrFun (show initial m _ = _ from h) ⟨n, hnm⟩] at h
  have h' := interior_subset hf (fun _ ↦ false) (fun i ↦ decide (n ≤ i)) (by
    ext i
    simp [initial])
  exact hy (h.trans h'.symm)

end TopologyByExample.DyadicSteps
