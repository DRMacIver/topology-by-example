/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Theorems.CompactGameBounds
public import TopologyByExample.Theorems.CoverPairs
public import TopologyByExample.Theorems.LeafBundle025
public import TopologyByExample.Theorems.SmallCoverStrategies
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Cocountable refinement of the unit interval and selection games

This file formalises the non-regular selection-game results around Questions 6.2 and 6.5 of
Caruvana, Clontz, and Holshouser (2024):

1. `CocountableUnitInterval`, the cocountable refinement of `[0, 1]`, is functionally Hausdorff
   (`T25Space`), submetrizable, hereditarily Lindelöf, anticompact, non-regular, **strategically
   `k`-Menger**, and **not `k`-Rothberger** (hence not strategically `k`-Rothberger).
2. Below the continuum, for anticompact spaces that are countably paracompact or collectionwise
   Hausdorff D-spaces, strategically `k`-Menger implies strategically `k`-Rothberger (using the
   small-cardinality strategic selection results).
3. Markov `k`-Menger implies hemicompactness and Markov `k`-Rothberger for every countably
   paracompact space (with no separation axiom) and every collectionwise Hausdorff D-space (with
   no `T₁` axiom).
4. Two obstructions to Markov `k`-Menger counterexamples: no ideal-tip space `I ⊕ ℕ` on an
   infinite set `I` is both anticompact and has `I` relatively compact; and in the upper Vietoris
   hyperspace `CompactUpper X` of compact subsets, every nonempty open set contains `∅` and is
   therefore dense.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace MeasureTheory
open scoped Cardinal ENNReal

namespace TopologyByExample.CocountableIntervalSelection

/-! ### 1. The cocountable refinement of the unit interval -/

/-- The cocountable refinement of the Euclidean unit interval `[0, 1]`. -/
abbrev CocountableUnitInterval : Type :=
  CocountableRefinement (Set.Icc (0 : ℝ) 1)

namespace CocountableUnitInterval

/-- Open sets in `CocountableUnitInterval` are precisely the sets of the form `U \ C` with `U`
Euclidean-open in `[0, 1]` and `C` countable. -/
theorem isOpen_iff_exists_sdiff_countable {W : Set CocountableUnitInterval} :
    IsOpen W ↔ ∃ U : Set (Set.Icc (0 : ℝ) 1), IsOpen U ∧
      ∃ C : Set (Set.Icc (0 : ℝ) 1), C.Countable ∧
        W = {x : CocountableUnitInterval | x.val ∈ U \ C} := by
  constructor
  · intro hW
    let 𝒰 : Set (Set (Set.Icc (0 : ℝ) 1)) :=
      {U | IsOpen U ∧ ∃ C : Set (Set.Icc (0 : ℝ) 1), C.Countable ∧
        ∀ y : CocountableUnitInterval, y.val ∈ U \ C → y ∈ W}
    have h𝒰o : ∀ U ∈ 𝒰, IsOpen U := fun _ h ↦ h.1
    have hWsub : CocountableRefinement.toOrig '' W ⊆ ⋃₀ 𝒰 := by
      rintro _ ⟨x, hxW, rfl⟩
      obtain ⟨U, hUo, C, hCc, ⟨hxU, _⟩, hsub⟩ :=
        CocountableRefinement.isOpen_iff.mp hW x hxW
      exact mem_sUnion.mpr ⟨U, ⟨hUo, C, hCc, hsub⟩, hxU⟩
    have hLind : IsLindelof (⋃₀ 𝒰) := isLindelof_iff_lindelofSpace.mpr inferInstance
    obtain ⟨𝒱, h𝒱sub, h𝒱cnt, h𝒱cov⟩ :=
      hLind.elim_countable_subcover_image h𝒰o (by rw [sUnion_eq_biUnion])
    have hUeq : ⋃ U ∈ 𝒱, U = ⋃₀ 𝒰 :=
      subset_antisymm (iUnion₂_subset fun U hU ↦ subset_sUnion_of_mem (h𝒱sub hU))
        (by simpa only [sUnion_eq_biUnion] using h𝒱cov)
    choose C hCc hCsub using fun U : 𝒱 ↦ (h𝒱sub U.property).2
    have hV_sub_cnt : Countable 𝒱 := h𝒱cnt.to_subtype
    let Uall : Set (Set.Icc (0 : ℝ) 1) := ⋃₀ 𝒰
    have hUall_o : IsOpen Uall := isOpen_sUnion h𝒰o
    let Call : Set (Set.Icc (0 : ℝ) 1) := Uall \ (CocountableRefinement.toOrig '' W)
    have hCall_sub : Call ⊆ ⋃ U : 𝒱, C U := by
      intro x ⟨hxU, hxnot⟩
      have hxbi : x ∈ ⋃ U ∈ 𝒱, U := hUeq.symm ▸ hxU
      obtain ⟨U, hU𝒱, hxU'⟩ := mem_iUnion₂.mp hxbi
      by_contra hnot
      have hxnotC : x ∉ C ⟨U, hU𝒱⟩ :=
        fun h ↦ hnot (mem_iUnion.mpr ⟨⟨U, hU𝒱⟩, h⟩)
      exact hxnot ⟨CocountableRefinement.ofOrig x,
        hCsub ⟨U, hU𝒱⟩ (CocountableRefinement.ofOrig x) ⟨hxU', hxnotC⟩, rfl⟩
    refine ⟨Uall, hUall_o, Call, (countable_iUnion hCc).mono hCall_sub, ?_⟩
    ext x
    simp only [mem_ofPred_eq, Set.mem_sdiff, Call]
    constructor
    · intro hxW
      refine ⟨hWsub ⟨x, hxW, rfl⟩, fun h ↦ h.2 ⟨x, hxW, rfl⟩⟩
    · rintro ⟨hxU, hxnot⟩
      by_contra hxnotW
      exact hxnot ⟨hxU, fun ⟨y, hyW, hyx⟩ ↦
        hxnotW (CocountableRefinement.toOrig_injective hyx ▸ hyW)⟩
  · rintro ⟨U, hUo, C, hCc, rfl⟩
    exact CocountableRefinement.isOpen_sdiff_countable hUo hCc

/-- `CocountableUnitInterval` is submetrizable. -/
instance instSubmetrizableSpace : SubmetrizableSpace CocountableUnitInterval :=
  CocountableRefinement.submetrizableSpace

/-- `CocountableUnitInterval` is functionally Hausdorff. -/
instance instFunctionallyHausdorffSpace : FunctionallyHausdorffSpace CocountableUnitInterval :=
  inferInstance

/-- `CocountableUnitInterval` is `T₂½` (Urysohn). -/
instance instT25Space : T25Space CocountableUnitInterval :=
  inferInstance

/-- `CocountableUnitInterval` is Hausdorff (`T₂`). -/
instance instT2Space : T2Space CocountableUnitInterval :=
  inferInstance

/-- `CocountableUnitInterval` is hereditarily Lindelöf. -/
instance instHereditarilyLindelofSpace : HereditarilyLindelofSpace CocountableUnitInterval := by
  classical
  refine ⟨fun S _ ↦ isLindelof_of_countable_subcover fun {ι} W hWo hWcov ↦ ?_⟩
  choose U hUo C hCc hWeq using fun i : ι ↦ isOpen_iff_exists_sdiff_countable.mp (hWo i)
  have hS_lind : IsLindelof (CocountableRefinement.toOrig '' S) :=
    isLindelof_iff_lindelofSpace.mpr inferInstance
  have hUcov : CocountableRefinement.toOrig '' S ⊆ ⋃ i, U i := by
    rintro _ ⟨x, hxS, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hWcov hxS)
    rw [hWeq i] at hi
    exact mem_iUnion.mpr ⟨i, hi.1⟩
  obtain ⟨J, hJcnt, hJcov⟩ := hS_lind.elim_countable_subcover U hUo hUcov
  let R : Set CocountableUnitInterval := S \ ⋃ i ∈ J, W i
  have hRcnt : R.Countable := by
    have hRsub : CocountableRefinement.toOrig '' R ⊆ ⋃ i ∈ J, C i := by
      rintro _ ⟨x, ⟨hxS, hxnot⟩, rfl⟩
      obtain ⟨i, hiJ, hxi⟩ := mem_iUnion₂.mp (hJcov ⟨x, hxS, rfl⟩)
      refine mem_iUnion₂.mpr ⟨i, hiJ, ?_⟩
      by_contra hnotC
      apply hxnot
      refine mem_iUnion₂.mpr ⟨i, hiJ, ?_⟩
      rw [hWeq i]
      exact ⟨hxi, hnotC⟩
    have hCcnt : (⋃ i ∈ J, C i).Countable := hJcnt.biUnion fun i _ ↦ hCc i
    exact (hCcnt.mono hRsub).preimage CocountableRefinement.toOrig_injective |> fun h ↦
      h.mono (subset_preimage_image _ _)
  choose f hf using fun x : R ↦ mem_iUnion.mp (hWcov x.property.1)
  have hR_sub_cnt : Countable R := hRcnt.to_subtype
  refine ⟨J ∪ range f, hJcnt.union (countable_range f), fun x hxS ↦ ?_⟩
  by_cases hx : x ∈ ⋃ i ∈ J, W i
  · obtain ⟨i, hiJ, hxi⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨i, Or.inl hiJ, hxi⟩
  · exact mem_iUnion₂.mpr
      ⟨f ⟨x, hxS, hx⟩, Or.inr ⟨⟨x, hxS, hx⟩, rfl⟩, hf ⟨x, hxS, hx⟩⟩

/-- `CocountableUnitInterval` is anticompact: every compact subset is finite. -/
instance instAnticompactSpace : AnticompactSpace CocountableUnitInterval := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  obtain ⟨A, hAK, hAcnt, hAinf⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  let U : Option A → Set CocountableUnitInterval
    | none => Aᶜ
    | some a => (A \ {a.val})ᶜ
  have hUo : ∀ i, IsOpen (U i) := by
    intro i
    cases i with
    | none => exact (CocountableRefinement.isClosed_of_countable hAcnt).isOpen_compl
    | some a =>
      exact (CocountableRefinement.isClosed_of_countable (hAcnt.mono sdiff_subset)).isOpen_compl
  have hUcov : K ⊆ ⋃ i, U i := by
    intro x _
    by_cases hxA : x ∈ A
    · exact mem_iUnion.mpr ⟨some ⟨x, hxA⟩, fun h ↦ h.2 rfl⟩
    · exact mem_iUnion.mpr ⟨none, hxA⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo hUcov
  have hAsub : A ⊆ {x | ∃ a : A, some a ∈ t ∧ a.val = x} := by
    intro x hxA
    obtain ⟨i, hit, hxi⟩ := mem_iUnion₂.mp (ht (hAK hxA))
    cases i with
    | none => exact (hxi hxA).elim
    | some a =>
      by_cases hxa : x = a.val
      · exact ⟨a, hit, hxa.symm⟩
      · exact (hxi ⟨hxA, hxa⟩).elim
  have hfin : {x | ∃ a : A, some a ∈ t ∧ a.val = x}.Finite := by
    refine (t.finite_toSet.preimage (Option.some_injective A).injOn).image Subtype.val |>.subset ?_
    rintro x ⟨a, ha, rfl⟩
    exact ⟨a, ha, rfl⟩
  exact hAinf (hfin.subset hAsub)

/-- A subset of `CocountableUnitInterval` is compact if and only if it is finite. -/
theorem isCompact_iff_finite {K : Set CocountableUnitInterval} : IsCompact K ↔ K.Finite :=
  ⟨AnticompactSpace.finite_of_isCompact K, Set.Finite.isCompact⟩

/-- `CocountableUnitInterval` is not regular (indeed, not semiregular). -/
theorem not_regularSpace : ¬RegularSpace CocountableUnitInterval := fun hreg ↦ by
  have : Nontrivial (Set.Icc (0 : ℝ) 1) :=
    ⟨⟨⟨0, by norm_num⟩, ⟨1, by norm_num⟩, by simp⟩⟩
  have : PreconnectedSpace (Set.Icc (0 : ℝ) 1) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
  exact CocountableRefinement.not_semiregularSpace (X := Set.Icc (0 : ℝ) 1) inferInstance

/-! #### Strategic `k`-Menger property of `CocountableUnitInterval` -/

private abbrev I01 : Type := Set.Icc (0 : ℝ) 1

open Classical in
private noncomputable def euclidOpen (W : Set CocountableUnitInterval) : Set I01 :=
  if h : IsOpen W then (isOpen_iff_exists_sdiff_countable.mp h).choose else ∅

open Classical in
private noncomputable def deletedSet (W : Set CocountableUnitInterval) : Set I01 :=
  if h : IsOpen W then (isOpen_iff_exists_sdiff_countable.mp h).choose_spec.2.choose else ∅

private theorem isOpen_euclidOpen {W : Set CocountableUnitInterval} (hW : IsOpen W) :
    IsOpen (euclidOpen W) := by
  simp only [euclidOpen, hW, ↓reduceDIte]
  exact (isOpen_iff_exists_sdiff_countable.mp hW).choose_spec.1

private theorem countable_deletedSet (W : Set CocountableUnitInterval) :
    (deletedSet W).Countable := by
  unfold deletedSet
  split_ifs with hW
  · exact (isOpen_iff_exists_sdiff_countable.mp hW).choose_spec.2.choose_spec.1
  · exact countable_empty

private theorem eq_sdiff_deletedSet {W : Set CocountableUnitInterval} (hW : IsOpen W) :
    W = {x : CocountableUnitInterval | x.val ∈ euclidOpen W \ deletedSet W} := by
  simp only [euclidOpen, deletedSet, hW, ↓reduceDIte]
  exact (isOpen_iff_exists_sdiff_countable.mp hW).choose_spec.2.choose_spec.2

private theorem exists_finite_tuple_cover (F : Set CocountableUnitInterval) (hF : F.Finite)
    (r : ℕ) (𝒲 : Set (Set CocountableUnitInterval)) (h𝒲 : CoverGames.Legal .compact 𝒲) :
    ∃ ℱ ⊆ 𝒲, ℱ.Finite ∧ (∀ W ∈ ℱ, F ⊆ W) ∧
      ∀ t : Fin r → I01, ∃ W ∈ ℱ, ∀ i : Fin r, t i ∈ euclidOpen W := by
  let 𝒲F : Set (Set CocountableUnitInterval) := {W ∈ 𝒲 | F ⊆ W}
  let box (W : 𝒲F) : Set (Fin r → I01) := {t | ∀ i : Fin r, t i ∈ euclidOpen W.val}
  have hbox_o (W : 𝒲F) : IsOpen (box W) := by
    have : box W = ⋂ i : Fin r, (fun t : Fin r → I01 ↦ t i) ⁻¹' euclidOpen W.val := by
      ext t; simp [box]
    rw [this]
    exact isOpen_iInter_of_finite fun i ↦
      (isOpen_euclidOpen (h𝒲.2.1 W.val W.property.1)).preimage (continuous_apply i)
  have hbox_cov : (univ : Set (Fin r → I01)) ⊆ ⋃ W : 𝒲F, box W := by
    intro t _
    let K : Set CocountableUnitInterval :=
      F ∪ range (fun i ↦ CocountableRefinement.ofOrig (t i))
    have hKfin : K.Finite := hF.union (finite_range _)
    obtain ⟨W, hW𝒲, hKW⟩ := h𝒲.2.2.2 K hKfin.isCompact
    have hFW : F ⊆ W := subset_union_left.trans hKW
    refine mem_iUnion.mpr ⟨⟨W, hW𝒲, hFW⟩, fun i ↦ ?_⟩
    have hmem : CocountableRefinement.ofOrig (t i) ∈ W := hKW (Or.inr ⟨i, rfl⟩)
    rw [eq_sdiff_deletedSet (h𝒲.2.1 W hW𝒲)] at hmem
    exact hmem.1
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover box hbox_o hbox_cov
  refine ⟨Subtype.val '' (s : Set 𝒲F), ?_, (s.finite_toSet).image _, ?_, fun t ↦ ?_⟩
  · rintro _ ⟨W, _, rfl⟩; exact W.property.1
  · rintro _ ⟨W, _, rfl⟩; exact W.property.2
  · obtain ⟨W, hWs, hWt⟩ := mem_iUnion₂.mp (hs (mem_univ t))
    exact ⟨W.val, ⟨W, hWs, rfl⟩, hWt⟩

private theorem exists_causal_schedule :
    ∃ sched : ℕ → ℕ × Finset (ℕ × ℕ),
      (∀ n p, p ∈ (sched n).2 → p.1 < n) ∧ Function.Surjective sched := by
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × Finset (ℕ × ℕ))
  let M (m : ℕ) : ℕ := (e m).2.sup Prod.fst + 1
  let idx : ℕ → ℕ := Nat.rec (M 0) fun m prev ↦ max (prev + 1) (M (m + 1))
  have hmono : StrictMono idx :=
    strictMono_nat_of_lt_succ fun m ↦ lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
  have hMle (m : ℕ) : M m ≤ idx m := by
    cases m with
    | zero => exact le_rfl
    | succ m => exact le_max_right _ _
  have hsched_ex (n : ℕ) :
      ∃ x : ℕ × Finset (ℕ × ℕ),
        (∀ p ∈ x.2, p.1 < n) ∧ ∀ m, idx m = n → x = e m := by
    rcases Classical.em (∃ m : ℕ, idx m = n) with ⟨m, hm⟩ | h
    · refine ⟨e m, fun p hp ↦ ?_, fun m' hm' ↦ by rw [hmono.injective (hm'.trans hm.symm)]⟩
      exact lt_of_lt_of_le (Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hp)) (hm ▸ hMle m)
    · exact ⟨(0, ∅), by simp, fun m hm ↦ (h ⟨m, hm⟩).elim⟩
  choose sched hlt heq using hsched_ex
  exact ⟨sched, hlt, fun target ↦
    let ⟨m, hm⟩ := he target
    ⟨idx m, (heq (idx m) m rfl).trans hm⟩⟩

/-- `CocountableUnitInterval` is strategically `k`-Menger. -/
theorem strategicKMenger : CoverGames.Wins .compact .fin .history CocountableUnitInterval := by
  classical
  obtain ⟨sched, hsched_lt, hsched_surj⟩ := exists_causal_schedule
  let zero01 : I01 := ⟨0, by norm_num⟩
  have hresp_ex (F : Set CocountableUnitInterval) (r : ℕ)
      (𝒲 : Set (Set CocountableUnitInterval)) :
      ∃ ℱ : Set (Set CocountableUnitInterval),
        F.Finite → CoverGames.Legal .compact 𝒲 →
          ℱ ⊆ 𝒲 ∧ ℱ.Finite ∧ (∀ W ∈ ℱ, F ⊆ W) ∧
            ∀ t : Fin r → I01, ∃ W ∈ ℱ, ∀ i : Fin r, t i ∈ euclidOpen W := by
    by_cases h : F.Finite ∧ CoverGames.Legal .compact 𝒲
    · obtain ⟨ℱ, h1, h2, h3, h4⟩ := exists_finite_tuple_cover F h.1 r 𝒲 h.2
      exact ⟨ℱ, fun _ _ ↦ ⟨h1, h2, h3, h4⟩⟩
    · exact ⟨∅, fun hF hW ↦ (h ⟨hF, hW⟩).elim⟩
  choose resp hresp using hresp_ex
  have henum_ex (ℱ : Set (Set CocountableUnitInterval)) :
      ∃ c : ℕ → I01, ℱ.Finite → ⋃ W ∈ ℱ, deletedSet W ⊆ range c := by
    by_cases hfin : ℱ.Finite
    · have hcnt : (⋃ W ∈ ℱ, deletedSet W).Countable :=
        hfin.countable.biUnion fun W _ ↦ countable_deletedSet W
      have : Nonempty I01 := ⟨zero01⟩
      obtain ⟨c, hc⟩ := countable_iff_exists_subset_range.mp hcnt
      exact ⟨c, fun _ ↦ hc⟩
    · exact ⟨fun _ ↦ zero01, fun h ↦ (hfin h).elim⟩
  choose enum henum using henum_ex
  let mkF (prev : ℕ → ℕ → I01) (n : ℕ) : Set CocountableUnitInterval :=
    CocountableRefinement.ofOrig '' ((sched n).2.image (fun p ↦ prev p.1 p.2) : Set I01)
  have hmkF_fin (prev : ℕ → ℕ → I01) (n : ℕ) : (mkF prev n).Finite :=
    (Finset.finite_toSet _).image _
  let state (𝒲 : ℕ → Set (Set CocountableUnitInterval)) : ℕ → (ℕ → ℕ → I01) :=
    Nat.rec (fun _ _ ↦ zero01) fun n prev ↦
      Function.update prev n (enum (resp (mkF prev n) (sched n).1 (𝒲 n)))
  let strat (𝒲 : ℕ → Set (Set CocountableUnitInterval)) (n : ℕ) :
      Set (Set CocountableUnitInterval) :=
    resp (mkF (state 𝒲 n) n) (sched n).1 (𝒲 n)
  have hstate_agree (U V : ℕ → Set (Set CocountableUnitInterval)) (n : ℕ)
      (he : ∀ i < n, U i = V i) : state U n = state V n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      have hprev : state U n = state V n := ih fun i hi ↦ he i (Nat.lt_succ_of_lt hi)
      have hUn : U n = V n := he n (Nat.lt_succ_self n)
      simp only [state, hprev, hUn]
  have hstate_val (𝒲 : ℕ → Set (Set CocountableUnitInterval)) (k m : ℕ) (hkm : k < m) :
      state 𝒲 m k = enum (strat 𝒲 k) := by
    induction m with
    | zero => exact (Nat.not_lt_zero k hkm).elim
    | succ m ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.mp hkm with hlt | rfl
      · change Function.update (state 𝒲 m) m (enum (strat 𝒲 m)) k = enum (strat 𝒲 k)
        rw [Function.update_of_ne (Nat.ne_of_lt hlt)]
        exact ih hlt
      · change Function.update (state 𝒲 k) k (enum (strat 𝒲 k)) k = enum (strat 𝒲 k)
        rw [Function.update_self]
  refine ⟨strat, ?_, ?_⟩
  · intro U V n he
    have hs : state U n = state V n := hstate_agree U V n fun i hi ↦ he i (Nat.le_of_lt hi)
    simp only [strat, hs, he n le_rfl]
  · intro 𝒲 h𝒲
    have hstep (n : ℕ) :=
      hresp (mkF (state 𝒲 n) n) (sched n).1 (𝒲 n) (hmkF_fin _ n) (h𝒲 n)
    refine ⟨fun n ↦ ⟨(hstep n).1, (hstep n).2.1⟩, ?_⟩
    intro K hK
    have hKfin : K.Finite := isCompact_iff_finite.mp hK
    let D : Set I01 := ⋃ k : ℕ, range (enum (strat 𝒲 k))
    let F : Set CocountableUnitInterval := K ∩ (CocountableRefinement.toOrig ⁻¹' D)
    let G : Set CocountableUnitInterval := K \ (CocountableRefinement.toOrig ⁻¹' D)
    have hFfin : F.Finite := hKfin.subset inter_subset_left
    have hGfin : G.Finite := hKfin.subset sdiff_subset
    have hFidx : ∀ x : F, ∃ p : ℕ × ℕ, enum (strat 𝒲 p.1) p.2 = x.val.val := by
      intro x
      obtain ⟨k, j, hkj⟩ := mem_iUnion.mp x.property.2
      exact ⟨(k, j), hkj⟩
    choose idx hidx using hFidx
    have : Fintype F := hFfin.fintype
    have : Fintype G := hGfin.fintype
    let S : Finset (ℕ × ℕ) := Finset.univ.image idx
    let r : ℕ := Fintype.card G
    obtain ⟨n, hn⟩ := hsched_surj (r, S)
    have hFn_eq : mkF (state 𝒲 n) n = F := by
      ext x
      simp only [mkF, hn, mem_image, Finset.mem_coe, Finset.mem_image, Finset.mem_univ, true_and,
        S]
      constructor
      · rintro ⟨_, ⟨p, ⟨y, rfl⟩, rfl⟩, rfl⟩
        have hlt : (idx y).1 < n := hsched_lt n (idx y)
          (by rw [hn]; exact Finset.mem_image_of_mem _ (Finset.mem_univ y))
        rw [hstate_val 𝒲 (idx y).1 n hlt, hidx y]
        exact y.property
      · intro hxF
        let y : F := ⟨x, hxF⟩
        have hlt : (idx y).1 < n := hsched_lt n (idx y)
          (by rw [hn]; exact Finset.mem_image_of_mem _ (Finset.mem_univ y))
        refine ⟨x.val, ⟨idx y, ⟨y, rfl⟩, ?_⟩, rfl⟩
        rw [hstate_val 𝒲 (idx y).1 n hlt, hidx y]
    let eG : G ≃ Fin r := Fintype.equivFin G
    have hr_eq : (sched n).1 = r := congrArg Prod.fst hn
    let t : Fin (sched n).1 → I01 := fun i ↦ (eG.symm (i.cast hr_eq)).val.val
    obtain ⟨W, hWmem, hWt⟩ := (hstep n).2.2.2 t
    refine ⟨W, mem_iUnion.mpr ⟨n, hWmem⟩, fun x hxK ↦ ?_⟩
    by_cases hxD : x.val ∈ D
    · exact (hstep n).2.2.1 W hWmem (hFn_eq.symm ▸ ⟨hxK, hxD⟩)
    · have hxG : x ∈ G := ⟨hxK, hxD⟩
      have hWo : IsOpen W := (h𝒲 n).2.1 W ((hstep n).1 hWmem)
      rw [eq_sdiff_deletedSet hWo]
      refine ⟨?_, ?_⟩
      · have hti := hWt ((eG ⟨x, hxG⟩).cast hr_eq.symm)
        simpa [t] using hti
      · intro hxdel
        apply hxD
        refine mem_iUnion.mpr ⟨n, ?_⟩
        exact henum (strat 𝒲 n) (hstep n).2.1 (mem_iUnion₂.mpr ⟨W, hWmem, hxdel⟩)

/-- `CocountableUnitInterval` is `k`-Menger. -/
theorem kMenger : CoverGames.Wins .compact .fin .sequence CocountableUnitInterval :=
  strategicKMenger.selection

/-- `CocountableUnitInterval` is not `k`-Rothberger. -/
theorem not_kRothberger : ¬CoverGames.Wins .compact .one .sequence CocountableUnitInterval := by
  classical
  intro h
  obtain ⟨F, -, hw⟩ := h.out
  let proj : CocountableUnitInterval → ℝ := fun x ↦ (x.val : ℝ)
  have hproj_cont : Continuous proj :=
    continuous_subtypeVal.comp CocountableRefinement.continuous_toOrig
  let 𝒲 (n : ℕ) : Set (Set CocountableUnitInterval) :=
    {W | ∃ U : Set ℝ, IsOpen U ∧ W = proj ⁻¹' U ∧
      volume U < (2⁻¹ : ℝ≥0∞) ^ (n + 2)}
  have hlegal (n : ℕ) : CoverGames.Legal .compact (𝒲 n) := by
    have hcov : CoverGames.Covers .compact (𝒲 n) := by
      intro K hK
      have hKfin : K.Finite := isCompact_iff_finite.mp hK
      let k : ℕ := hKfin.toFinset.card
      let ε : ℝ := (2⁻¹ : ℝ) ^ (n + 3) / ((k : ℝ) + 1)
      have hεpos : 0 < ε := by unfold ε; positivity
      let U : Set ℝ := ⋃ x ∈ hKfin.toFinset, Ioo (proj x - ε) (proj x + ε)
      have hUo : IsOpen U := isOpen_biUnion fun _ _ ↦ isOpen_Ioo
      have hKsub : K ⊆ proj ⁻¹' U := fun x hxK ↦
        mem_iUnion₂.mpr ⟨x, hKfin.mem_toFinset.mpr hxK,
          sub_lt_self _ hεpos, lt_add_of_pos_right _ hεpos⟩
      have hvol_le : volume U ≤ (k : ℝ≥0∞) * ENNReal.ofReal (2 * ε) := by
        calc volume U
            ≤ ∑ x ∈ hKfin.toFinset, volume (Ioo (proj x - ε) (proj x + ε)) :=
              measure_biUnion_finset_le _ _
          _ = ∑ _x ∈ hKfin.toFinset, ENNReal.ofReal (2 * ε) := by
              refine Finset.sum_congr rfl fun x _ ↦ ?_
              rw [Real.volume_Ioo, show proj x + ε - (proj x - ε) = 2 * ε by ring]
          _ = (k : ℝ≥0∞) * ENNReal.ofReal (2 * ε) := by
              rw [Finset.sum_const, nsmul_eq_mul]
      have hlt_real : (k : ℝ) * (2 * ε) < (2⁻¹ : ℝ) ^ (n + 2) := by
        have hk1 : (0 : ℝ) < (k : ℝ) + 1 := by positivity
        have h2 : (2 : ℝ) * (2⁻¹ : ℝ) ^ (n + 3) = (2⁻¹ : ℝ) ^ (n + 2) := by
          rw [pow_succ]
          ring
        calc (k : ℝ) * (2 * ε)
            = ((k : ℝ) / ((k : ℝ) + 1)) * (2 * (2⁻¹ : ℝ) ^ (n + 3)) := by unfold ε; ring
          _ = ((k : ℝ) / ((k : ℝ) + 1)) * (2⁻¹ : ℝ) ^ (n + 2) := by rw [h2]
          _ < 1 * (2⁻¹ : ℝ) ^ (n + 2) := by
              gcongr
              rw [div_lt_one hk1]
              linarith
          _ = (2⁻¹ : ℝ) ^ (n + 2) := one_mul _
      have hvol_lt : volume U < (2⁻¹ : ℝ≥0∞) ^ (n + 2) := by
        have hcast :
            (k : ℝ≥0∞) * ENNReal.ofReal (2 * ε) = ENNReal.ofReal ((k : ℝ) * (2 * ε)) := by
          rw [ENNReal.ofReal_mul (Nat.cast_nonneg k), ENNReal.ofReal_natCast]
        have hrhs :
            ENNReal.ofReal ((2⁻¹ : ℝ) ^ (n + 2)) = (2⁻¹ : ℝ≥0∞) ^ (n + 2) := by
          rw [ENNReal.ofReal_pow (by positivity), ENNReal.ofReal_inv_of_pos (by positivity)]
          simp
        calc volume U
            ≤ (k : ℝ≥0∞) * ENNReal.ofReal (2 * ε) := hvol_le
          _ = ENNReal.ofReal ((k : ℝ) * (2 * ε)) := hcast
          _ < ENNReal.ofReal ((2⁻¹ : ℝ) ^ (n + 2)) :=
              ENNReal.ofReal_lt_ofReal_iff (by positivity) |>.mpr hlt_real
          _ = (2⁻¹ : ℝ≥0∞) ^ (n + 2) := hrhs
      exact ⟨proj ⁻¹' U, ⟨U, hUo, rfl, hvol_lt⟩, hKsub⟩
    refine ⟨?_, ?_, ?_, hcov⟩
    · obtain ⟨W, hW, -⟩ := hcov ∅ isCompact_empty
      exact ⟨W, hW⟩
    · rintro _ ⟨U, hUo, rfl, -⟩
      exact hUo.preimage hproj_cont
    · rintro _ ⟨U, _, huniv, hvol⟩
      have hIcc : Set.Icc (0 : ℝ) 1 ⊆ U := fun r hr ↦ by
        have : CocountableRefinement.ofOrig ⟨r, hr⟩ ∈ proj ⁻¹' U := by
          rw [← huniv]; trivial
        exact this
      have h1 : (1 : ℝ≥0∞) ≤ volume U := by
        calc (1 : ℝ≥0∞) = volume (Set.Icc (0 : ℝ) 1) := by simp [Real.volume_Icc]
          _ ≤ volume U := measure_mono hIcc
      have hle : (2⁻¹ : ℝ≥0∞) ^ (n + 2) ≤ 1 :=
        pow_le_one₀ zero_le (ENNReal.inv_le_one.mpr (by norm_num))
      exact (lt_irrefl (1 : ℝ≥0∞)) ((h1.trans_lt hvol).trans_le hle)
  obtain ⟨hs, hcov⟩ := hw 𝒲 hlegal
  have hpick (n : ℕ) :
      ∃ U : Set ℝ, F 𝒲 n = {proj ⁻¹' U} ∧
        volume U < (2⁻¹ : ℝ≥0∞) ^ (n + 2) := by
    obtain ⟨W, hW⟩ := (hs n).2
    have hmem : W ∈ 𝒲 n := (hs n).1 (hW.symm ▸ mem_singleton W)
    obtain ⟨U, _, rfl, hvol⟩ := hmem
    exact ⟨U, hW, hvol⟩
  choose U hUeq hUvol using hpick
  have hIcc_cov : Set.Icc (0 : ℝ) 1 ⊆ ⋃ n, U n := by
    intro r hr
    let x : CocountableUnitInterval := CocountableRefinement.ofOrig ⟨r, hr⟩
    obtain ⟨W, hW, hxW⟩ := hcov {x} isCompact_singleton
    obtain ⟨n, hn⟩ := mem_iUnion.mp hW
    rw [hUeq n, mem_singleton_iff] at hn
    subst W
    exact mem_iUnion.mpr ⟨n, hxW rfl⟩
  have hbound : (1 : ℝ≥0∞) ≤ (2⁻¹ : ℝ≥0∞) := by
    calc (1 : ℝ≥0∞)
        = volume (Set.Icc (0 : ℝ) 1) := by simp [Real.volume_Icc]
      _ ≤ volume (⋃ n, U n) := measure_mono hIcc_cov
      _ ≤ ∑' n, volume (U n) := measure_iUnion_le _
      _ ≤ ∑' n, (2⁻¹ : ℝ≥0∞) ^ (n + 2) := tsum_le_tsum fun n ↦ (hUvol n).le
      _ = ∑' n, ((2⁻¹ : ℝ≥0∞) ^ 2) * (2⁻¹ : ℝ≥0∞) ^ n := by
          congr 1; ext n; rw [pow_add, mul_comm]
      _ = (2⁻¹ : ℝ≥0∞) ^ 2 * ∑' n, (2⁻¹ : ℝ≥0∞) ^ n := ENNReal.tsum_mul_left
      _ = (2⁻¹ : ℝ≥0∞) ^ 2 * 2 := by rw [ENNReal.tsum_geometric_two]
      _ = (2⁻¹ : ℝ≥0∞) := by
          rw [sq, mul_assoc, ENNReal.inv_mul_cancel (by norm_num) (by norm_num), mul_one]
  norm_num at hbound

/-- `CocountableUnitInterval` is not strategically `k`-Rothberger. -/
theorem not_strategicKRothberger :
    ¬CoverGames.Wins .compact .one .history CocountableUnitInterval :=
  fun h ↦ not_kRothberger h.selection

end CocountableUnitInterval

/-! ### 2. Positive partial converse below the continuum (Question 6.2) -/

section Question62PartialConverse

variable {X : Type*} [TopologicalSpace X]

/-- In an anticompact countably paracompact space of cardinality below the continuum,
strategically `k`-Menger implies strategically `k`-Rothberger. -/
theorem strategicKRothberger_of_anticompact_small_countablyParacompact
    [AnticompactSpace X] [CountablyParacompactSpace X]
    (hsize : #X < 𝔠) (hm : CoverGames.Wins .compact .fin .history X) :
    CoverGames.Wins .compact .one .history X :=
  CoverGames.strategicK_of_anticompact
    (CoverGames.strategic_one_of_small_countablyParacompact hsize hm.point_finite)

/-- In an anticompact collectionwise Hausdorff D-space of cardinality below the continuum,
strategically `k`-Menger implies strategically `k`-Rothberger. -/
theorem strategicKRothberger_of_anticompact_small_cwh
    [AnticompactSpace X] [CollectionwiseHausdorffSpace X]
    (hd : VanDouwenDSpace X) (hsize : #X < 𝔠)
    (hm : CoverGames.Wins .compact .fin .history X) :
    CoverGames.Wins .compact .one .history X :=
  CoverGames.strategicK_of_anticompact
    (CoverGames.strategic_one_of_small_cwh hd hsize hm.point_finite)

end Question62PartialConverse

/-! ### 3. Question 6.5 extensions: Markov `k`-Menger implies hemicompact -/

section Question65Extensions

variable {X : Type*} [TopologicalSpace X]

/-- Every hemicompact space is Markov `k`-Rothberger. -/
theorem markovKRothberger_of_hemicompact [h : CompactTests.Hemicompact X] :
    CoverGames.Wins .compact .one .current X := by
  classical
  obtain ⟨K, hK, hcov⟩ := h.out
  have hpick (n : ℕ) (U : Set (Set X)) : ∃ u : Set X, CoverGames.Legal .compact U →
      u ∈ U ∧ K n ⊆ u := by
    by_cases hl : CoverGames.Legal .compact U
    · obtain ⟨u, hu, hKu⟩ := hl.2.2.2 (K n) (hK n)
      exact ⟨u, fun _ ↦ ⟨hu, hKu⟩⟩
    · exact ⟨∅, fun h ↦ (hl h).elim⟩
  choose f hf using hpick
  refine ⟨fun U n ↦ {f n (U n)}, fun U V n he ↦ by simp [he n rfl],
    fun U hl ↦ ⟨fun n ↦ ?_, ?_⟩⟩
  · exact ⟨singleton_subset_iff.mpr (hf n (U n) (hl n)).1, _, rfl⟩
  · intro C hC
    obtain ⟨n, hn⟩ := hcov C hC
    exact ⟨f n (U n), mem_iUnion.mpr ⟨n, rfl⟩, hn.trans (hf n (U n) (hl n)).2⟩

/-- Every countably paracompact Markov `k`-Menger space is hemicompact (no separation axioms). -/
theorem hemicompact_of_countablyParacompact_markovKMenger [CountablyParacompactSpace X]
    (hm : CoverGames.Wins .compact .fin .current X) : CompactTests.Hemicompact X := by
  have : LindelofSpace X := CoverGames.menger_lindelof hm.strategic.selection.point_finite
  have : ParacompactSpace X := paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
  obtain ⟨A, hA, hcov⟩ := CoverGames.relative_cofinal hm
  refine ⟨fun n ↦ closure (A n), fun n ↦ ?_, fun K hK ↦ ?_⟩
  · refine SatE.isCompact_of_finite_dense_of_paracompact isClosed_closure fun U hU ↦ ?_
    have hUcov : (univ : Set X) ⊆ ⋃₀ U := fun x _ ↦ by
      obtain ⟨u, hu, hxu⟩ := hU.2.2.2 {x} ⟨x, rfl⟩
      exact mem_sUnion.mpr ⟨u, hu, hxu rfl⟩
    obtain ⟨D, hDU, hDfin, hAD⟩ := (hA n).2 U hU.2.1 hUcov
    exact ⟨D, hDU, hDfin, closure_minimal (hAD.trans subset_closure) isClosed_closure⟩
  · obtain ⟨n, hn⟩ := hcov K hK
    exact ⟨n, hn.trans subset_closure⟩

/-- Every countably paracompact Markov `k`-Menger space is Markov `k`-Rothberger. -/
theorem markovKRothberger_of_countablyParacompact_markovKMenger [CountablyParacompactSpace X]
    (hm : CoverGames.Wins .compact .fin .current X) :
    CoverGames.Wins .compact .one .current X := by
  have : CompactTests.Hemicompact X := hemicompact_of_countablyParacompact_markovKMenger hm
  exact markovKRothberger_of_hemicompact

/-- Every collectionwise Hausdorff D-space that is Markov `k`-Menger is hemicompact
(no `T₁` axiom). -/
theorem hemicompact_of_cwh_d_markovKMenger [CollectionwiseHausdorffSpace X]
    (hd : VanDouwenDSpace X) (hm : CoverGames.Wins .compact .fin .current X) :
    CompactTests.Hemicompact X := by
  obtain ⟨A, hA, hcov⟩ := CoverGames.relative_cofinal hm
  refine ⟨fun n ↦ closure (A n), fun n ↦ ?_, fun K hK ↦ ?_⟩
  · refine CoverGames.compact_of_finite_dense hd isClosed_closure fun U hU ↦ ?_
    have hUcov : (univ : Set X) ⊆ ⋃₀ U := fun x _ ↦ by
      obtain ⟨u, hu, hxu⟩ := hU.2.2.2 {x} ⟨x, rfl⟩
      exact mem_sUnion.mpr ⟨u, hu, hxu rfl⟩
    obtain ⟨D, hDU, hDfin, hAD⟩ := (hA n).2 U hU.2.1 hUcov
    exact ⟨D, hDU, hDfin, closure_minimal (hAD.trans subset_closure) isClosed_closure⟩
  · obtain ⟨n, hn⟩ := hcov K hK
    exact ⟨n, hn.trans subset_closure⟩

/-- Every collectionwise Hausdorff D-space that is Markov `k`-Menger is Markov `k`-Rothberger. -/
theorem markovKRothberger_of_cwh_d_markovKMenger [CollectionwiseHausdorffSpace X]
    (hd : VanDouwenDSpace X) (hm : CoverGames.Wins .compact .fin .current X) :
    CoverGames.Wins .compact .one .current X := by
  have : CompactTests.Hemicompact X := hemicompact_of_cwh_d_markovKMenger hd hm
  exact markovKRothberger_of_hemicompact

end Question65Extensions

/-! ### 4. Obstruction 1: Ideal-tip spaces `I ⊕ ℕ` -/

/-- A family of ideals on `I` indexed by `ℕ`, each containing `∅` and closed under finite
unions. -/
structure IdealFamily (I : Type*) where
  /-- The `n`-th ideal on `I`. -/
  ideal : ℕ → Set (Set I)
  /-- Each ideal contains the empty set. -/
  empty_mem : ∀ n, ∅ ∈ ideal n
  /-- Each ideal is closed under binary unions. -/
  union_mem : ∀ n {A B}, A ∈ ideal n → B ∈ ideal n → A ∪ B ∈ ideal n

/-- The ideal-tip space `I ⊕ ℕ` determined by a family of ideals `ℐ`: points of `I` are
isolated and basic neighbourhoods of `Sum.inr n` have the form `{Sum.inr n} ∪ Sum.inl '' Bᶜ` for
`B ∈ ℐ.ideal n`. -/
structure IdealTipSpace (I : Type*) (ℐ : IdealFamily I) where
  /-- The underlying point of `I ⊕ ℕ`. -/
  val : I ⊕ ℕ

namespace IdealTipSpace

variable {I : Type*} {ℐ : IdealFamily I}

/-- Embed `I` as the isolated layer of `IdealTipSpace I ℐ`. -/
def inl (a : I) : IdealTipSpace I ℐ := ⟨Sum.inl a⟩

/-- Embed `ℕ` as the countable tip layer of `IdealTipSpace I ℐ`. -/
def inr (n : ℕ) : IdealTipSpace I ℐ := ⟨Sum.inr n⟩

/-- The topology on `IdealTipSpace I ℐ`. -/
instance instTopologicalSpace : TopologicalSpace (IdealTipSpace I ℐ) where
  IsOpen U := ∀ n : ℕ, inr n ∈ U → ∃ B ∈ ℐ.ideal n, ∀ a : I, a ∉ B → inl a ∈ U
  isOpen_univ := fun n _ ↦ ⟨∅, ℐ.empty_mem n, fun _ _ ↦ trivial⟩
  isOpen_inter U V hU hV := by
    intro n ⟨hnU, hnV⟩
    obtain ⟨B₁, hB₁, hsub₁⟩ := hU n hnU
    obtain ⟨B₂, hB₂, hsub₂⟩ := hV n hnV
    exact ⟨B₁ ∪ B₂, ℐ.union_mem n hB₁ hB₂, fun a ha ↦
      ⟨hsub₁ a fun h ↦ ha (Or.inl h), hsub₂ a fun h ↦ ha (Or.inr h)⟩⟩
  isOpen_sUnion S hS := by
    intro n hn
    obtain ⟨U, hUS, hnU⟩ := mem_sUnion.mp hn
    obtain ⟨B, hB, hsub⟩ := hS U hUS n hnU
    exact ⟨B, hB, fun a ha ↦ mem_sUnion.mpr ⟨U, hUS, hsub a ha⟩⟩

/-- Obstruction 1: On an infinite set `I`, no ideal-tip space `I ⊕ ℕ` simultaneously satisfies
`range inl ≪ univ` and anticompactness. -/
theorem not_wayBelow_and_anticompact [Infinite I]
    (hrel : WayBelowOpen (range (inl (ℐ := ℐ))) univ)
    (hanti : AnticompactSpace (IdealTipSpace I ℐ)) : False := by
  classical
  have hstep (A : Set I) (hAinf : A.Infinite) (n : ℕ) :
      ∃ B ∈ ℐ.ideal n, (A ∩ B).Infinite := by
    by_contra hno
    push Not at hno
    let S : Set (IdealTipSpace I ℐ) := insert (inr n) (inl '' A)
    have hScomp : IsCompact S := by
      refine isCompact_of_finite_subcover fun {ι} U hUo hUcov ↦ ?_
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hUcov (mem_insert _ _))
      obtain ⟨B, hB, hBsub⟩ := hUo i₀ n hi₀
      have hfin : (A ∩ B).Finite := hno B hB
      have hmiss (a : ↥(A ∩ B)) : ∃ i : ι, inl a.val ∈ U i :=
        mem_iUnion.mp (hUcov (mem_insert_of_mem _ ⟨a.val, a.property.1, rfl⟩))
      choose idx hidx using hmiss
      have : Fintype ↥(A ∩ B) := hfin.fintype
      refine ⟨insert i₀ (Finset.univ.image idx), fun x hxS ↦ ?_⟩
      rcases hxS with rfl | ⟨a, haA, rfl⟩
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
      · by_cases haB : a ∈ B
        · exact mem_iUnion₂.mpr ⟨idx ⟨a, haA, haB⟩,
            Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (Finset.mem_univ _)),
            hidx ⟨a, haA, haB⟩⟩
        · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hBsub a haB⟩
    have hSfin : S.Finite := hanti.finite_of_isCompact S hScomp
    have hAfin : A.Finite := (hSfin.subset (subset_insert _ _)).of_finite_image
      (fun a _ b _ h ↦ by injection h with h'; exact Sum.inl.inj h')
    exact hAinf hAfin
  have hrec : ∃ seq : ℕ → {A : Set I // A.Infinite} × Set I,
      (seq 0).1.val = univ ∧
      ∀ n, (seq n).2 ∈ ℐ.ideal n ∧ (seq (n + 1)).1.val = (seq n).1.val ∩ (seq n).2 := by
    let stepFn (n : ℕ) (A : {S : Set I // S.Infinite}) : {S : Set I // S.Infinite} × Set I :=
      let h := hstep A.val A.property n
      (⟨A.val ∩ h.choose, h.choose_spec.2⟩, h.choose)
    let Aseq : ℕ → {S : Set I // S.Infinite} :=
      Nat.rec ⟨univ, infinite_univ⟩ fun n A ↦ (stepFn n A).1
    refine ⟨fun n ↦ (Aseq n, (stepFn n (Aseq n)).2), rfl, fun n ↦ ?_⟩
    exact ⟨(hstep (Aseq n).val (Aseq n).property n).choose_spec.1, rfl⟩
  obtain ⟨seq, hseq0, hseq_step⟩ := hrec
  let B (n : ℕ) : Set I := (seq n).2
  have hBmem (n : ℕ) : B n ∈ ℐ.ideal n := (hseq_step n).1
  have hAsub (k n : ℕ) (hkn : k < n) : (seq n).1.val ⊆ B k := by
    induction n with
    | zero => exact (Nat.not_lt_zero k hkn).elim
    | succ n ih =>
      rw [(hseq_step n).2]
      rcases Nat.lt_succ_iff_lt_or_eq.mp hkn with hlt | rfl
      · exact inter_subset_left.trans (ih hlt)
      · exact inter_subset_right
  let V_pt (a : I) : Set (IdealTipSpace I ℐ) := {inl a}
  let V_tip (n : ℕ) : Set (IdealTipSpace I ℐ) := insert (inr n) (inl '' (B n)ᶜ)
  let 𝒰 : Set (Set (IdealTipSpace I ℐ)) := range V_pt ∪ range V_tip
  have h𝒰o : ∀ U ∈ 𝒰, IsOpen U := by
    rintro U (⟨a, rfl⟩ | ⟨n, rfl⟩)
    · intro m hm
      exact (Sum.inr_ne_inl (congrArg IdealTipSpace.val hm)).elim
    · intro m hm
      rcases hm with hm | ⟨a, _, hm⟩
      · have hmn : m = n := Sum.inr.inj (congrArg IdealTipSpace.val hm)
        subst hmn
        exact ⟨B m, hBmem m, fun a ha ↦ Or.inr ⟨a, ha, rfl⟩⟩
      · exact (Sum.inl_ne_inr (congrArg IdealTipSpace.val hm)).elim
  have h𝒰cov : (univ : Set (IdealTipSpace I ℐ)) ⊆ ⋃₀ 𝒰 := by
    rintro ⟨a | n⟩ _
    · exact mem_sUnion.mpr ⟨V_pt a, Or.inl ⟨a, rfl⟩, rfl⟩
    · exact mem_sUnion.mpr ⟨V_tip n, Or.inr ⟨n, rfl⟩, Or.inl rfl⟩
  obtain ⟨𝒱, h𝒱sub, h𝒱fin, hIcov⟩ := hrel.2 𝒰 h𝒰o h𝒰cov
  let Fpt : Set I := {a : I | V_pt a ∈ 𝒱}
  let Ftip : Set ℕ := {n : ℕ | V_tip n ∈ 𝒱}
  have hFpt_fin : Fpt.Finite := by
    refine h𝒱fin.preimage fun a _ b _ h ↦ ?_
    have ha : inl a ∈ V_pt b := h ▸ mem_singleton (inl a)
    exact Sum.inl.inj (congrArg IdealTipSpace.val ha)
  have hFtip_fin : Ftip.Finite := by
    refine h𝒱fin.preimage fun n _ m _ h ↦ ?_
    have hn : inr n ∈ V_tip m := h ▸ Or.inl rfl
    rcases hn with hm | ⟨a, _, hm⟩
    · exact Sum.inr.inj (congrArg IdealTipSpace.val hm)
    · exact (Sum.inl_ne_inr (congrArg IdealTipSpace.val hm)).elim
  let m : ℕ := hFtip_fin.toFinset.sup id + 1
  have hsubFpt : (seq m).1.val ⊆ Fpt := by
    intro a ha
    obtain ⟨U, hU𝒱, haU⟩ := mem_sUnion.mp (hIcov ⟨a, rfl⟩)
    rcases h𝒱sub hU𝒱 with ⟨b, rfl⟩ | ⟨n, rfl⟩
    · have hab : a = b := Sum.inl.inj (congrArg IdealTipSpace.val haU)
      exact hab ▸ hU𝒱
    · rcases haU with h | ⟨b, hbnot, hab⟩
      · exact (Sum.inl_ne_inr (congrArg IdealTipSpace.val h)).elim
      · have hba : b = a := Sum.inl.inj (congrArg IdealTipSpace.val hab)
        subst hba
        have hnm : n < m := Nat.lt_succ_of_le
          (Finset.le_sup (f := id) (hFtip_fin.mem_toFinset.mpr hU𝒱))
        exact (hbnot (hAsub n m hnm ha)).elim
  exact (seq m).1.property (hFpt_fin.subset hsubFpt)

end IdealTipSpace

/-! ### 5. Obstruction 3: The upper Vietoris hyperspace of compact subsets -/

/-- The hyperspace `K(X)` of all compact subsets of `X` equipped with the upper Vietoris
topology. -/
@[ext] structure CompactUpper (X : Type*) [TopologicalSpace X] where
  /-- The underlying compact subset of `X`. -/
  val : Set X
  /-- Proof that `val` is compact. -/
  isCompact : IsCompact val

namespace CompactUpper

variable {X : Type*} [TopologicalSpace X]

/-- The empty compact subset `∅ ∈ K(X)`. -/
def empty : CompactUpper X := ⟨∅, isCompact_empty⟩

/-- The upper Vietoris basic open set `□ U = {K ∈ K(X) : K ⊆ U}`. -/
def box (U : Set X) : Set (CompactUpper X) := {K | K.val ⊆ U}

/-- The upper Vietoris topology on `CompactUpper X`. -/
instance instTopologicalSpace : TopologicalSpace (CompactUpper X) where
  IsOpen G := ∀ K ∈ G, ∃ U : Set X, IsOpen U ∧ K ∈ box U ∧ box U ⊆ G
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, subset_univ _, subset_univ _⟩
  isOpen_inter G₁ G₂ h₁ h₂ := by
    intro K ⟨hK₁, hK₂⟩
    obtain ⟨U₁, hU₁, hKU₁, hsub₁⟩ := h₁ K hK₁
    obtain ⟨U₂, hU₂, hKU₂, hsub₂⟩ := h₂ K hK₂
    exact ⟨U₁ ∩ U₂, hU₁.inter hU₂, subset_inter hKU₁ hKU₂, fun L hL ↦
      ⟨hsub₁ (hL.trans inter_subset_left), hsub₂ (hL.trans inter_subset_right)⟩⟩
  isOpen_sUnion S hS := by
    intro K hK
    obtain ⟨G, hGS, hKG⟩ := mem_sUnion.mp hK
    obtain ⟨U, hUo, hKU, hsub⟩ := hS G hGS K hKG
    exact ⟨U, hUo, hKU, hsub.trans (subset_sUnion_of_mem hGS)⟩

/-- Boxes of open sets are open in `CompactUpper X`. -/
theorem isOpen_box {U : Set X} (hU : IsOpen U) : IsOpen (box U) :=
  fun _ hK ↦ ⟨U, hU, hK, Subset.rfl⟩

/-- Obstruction 3 (membership of `∅`): Every nonempty open subset of `CompactUpper X` contains
the empty set `∅`. -/
theorem empty_mem_of_isOpen_nonempty {G : Set (CompactUpper X)}
    (hG : IsOpen G) (hne : G.Nonempty) : empty ∈ G := by
  obtain ⟨K, hKG⟩ := hne
  obtain ⟨U, _, _, hsub⟩ := hG K hKG
  exact hsub (empty_subset U)

/-- Obstruction 3 (density): Every nonempty open subset of `CompactUpper X` is dense. -/
theorem dense_of_isOpen_nonempty {G : Set (CompactUpper X)}
    (hG : IsOpen G) (hne : G.Nonempty) : Dense G := by
  rw [dense_iff_inter_open]
  intro H hH hHne
  exact ⟨empty, empty_mem_of_isOpen_nonempty hH hHne, empty_mem_of_isOpen_nonempty hG hne⟩

/-- Obstruction 3 (closure collapse): Every nonempty open subset of `CompactUpper X` has closure
equal to the entire space. -/
theorem closure_eq_univ_of_isOpen_nonempty {G : Set (CompactUpper X)}
    (hG : IsOpen G) (hne : G.Nonempty) : closure G = univ :=
  (dense_of_isOpen_nonempty hG hne).closure_eq

/-- Obstruction 3 (local finiteness collapse): Any locally finite family of nonempty open subsets
of `CompactUpper X` is finite. -/
theorem finite_of_locallyFinite_isOpen_nonempty {ι : Type*} {G : ι → Set (CompactUpper X)}
    (hlf : LocallyFinite G) (ho : ∀ i, IsOpen (G i)) (hne : ∀ i, (G i).Nonempty) :
    Finite ι := by
  obtain ⟨W, hWnhds, hWfin⟩ := hlf empty
  have hall : ∀ i : ι, (G i ∩ W).Nonempty := fun i ↦
    ⟨empty, empty_mem_of_isOpen_nonempty (ho i) (hne i), mem_of_mem_nhds hWnhds⟩
  have huniv : {i : ι | (G i ∩ W).Nonempty} = univ := eq_univ_of_forall hall
  rw [huniv] at hWfin
  exact finite_univ_iff.mp hWfin

/-- Obstruction 3 (non-`T₁`): Whenever `X` is nonempty, `CompactUpper X` is not `T₁`. -/
theorem not_t1Space_of_nonempty [Nonempty X] : ¬T1Space (CompactUpper X) := by
  intro hT1
  obtain ⟨x⟩ := ‹Nonempty X›
  let K : CompactUpper X := ⟨{x}, isCompact_singleton⟩
  have hne : K ≠ empty := fun h ↦ by
    have : ({x} : Set X) = ∅ := congrArg CompactUpper.val h
    exact (singleton_nonempty x).ne_empty this
  have hopen : IsOpen ({empty}ᶜ : Set (CompactUpper X)) := isClosed_singleton.isOpen_compl
  have hmem : empty ∈ ({empty}ᶜ : Set (CompactUpper X)) :=
    empty_mem_of_isOpen_nonempty hopen ⟨K, hne⟩
  exact hmem rfl

end CompactUpper

end TopologyByExample.CocountableIntervalSelection
