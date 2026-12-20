/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPointExamples
import all TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.HomotopyMore
import TopologyByExample.Theorems.Door
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Tactic.TypeStar

/-!
# Local properties of a space with lines attached

At the zero section take an open set of the base and attach to each of
its points a short open interval. Off the section, one open interval in
one line suffices. This gives semiregularity for every base and local
contractibility for locally contractible bases.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.AttachedLines

variable {X : Type*} [TopologicalSpace X]

private theorem open_line_image (x : X) {I : Set ℝ} (ho : IsOpen I) (hz : 0 ∉ I) :
    IsOpen (line x '' I) := by
  have he : zeroSection ⁻¹' (line x '' I) = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr ?_
    rintro y ⟨t, ht, he⟩
    have : t = 0 := congrArg height he
    exact hz (this ▸ ht)
  refine open_iff.mpr ⟨he.symm ▸ isOpen_empty, fun y ↦ ?_⟩
  by_cases h : x = y
  · subst y
    rwa [preimage_image_eq _ (show Function.Injective (line x) from
      fun _ _ he ↦ congrArg height he)]
  have hy : line y ⁻¹' (line x '' I) = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr ?_
    rintro t ⟨s, _, he⟩
    exact h (congrArg base he)
  rw [hy]
  exact isOpen_empty

private theorem interval {W : Set ℝ} {t : ℝ} (ht : W ∈ 𝓝 t) :
    ∃ I : Set ℝ, t ∈ I ∧ IsOpen I ∧ Convex ℝ I ∧ closure I ⊆ W := by
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp ht
  exact ⟨ball t (r / 2), mem_ball_self (half_pos hr), isOpen_ball, convex_ball _ _,
    closure_ball_subset_closedBall.trans ((closedBall_subset_ball (half_lt_self hr)).trans hs)⟩

private theorem shrink_nonzero {x : X} {t : ℝ} (ht : t ≠ 0) {U : Set (AttachedLines X)}
    (hU : IsOpen U) (hm : line x t ∈ U) :
    ∃ I : Set ℝ, t ∈ I ∧ IsOpen I ∧ Convex ℝ I ∧ IsOpen (line x '' I) ∧
      ∀ y, closure (line y ⁻¹' (line x '' I)) ⊆ line y ⁻¹' U := by
  obtain ⟨I, hi, ho, hc, hs⟩ := interval
    (((hU.preimage (continuous_line x)).sdiff (isClosed_singleton (x := (0 : ℝ)))).mem_nhds
      (x := t) ⟨hm, ht⟩)
  refine ⟨I, hi, ho, hc, open_line_image x ho (fun h ↦ (hs (subset_closure h)).2 rfl), ?_⟩
  intro y
  by_cases h : x = y
  · subst y
    rw [preimage_image_eq _ (show Function.Injective (line x) from fun _ _ he ↦ congrArg height he)]
    exact hs.trans sdiff_subset
  have hy : line y ⁻¹' (line x '' I) = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr ?_
    rintro s ⟨r, _, he⟩
    exact h (congrArg base he)
  rw [hy, closure_empty]
  exact empty_subset _

/-- Away from the zero section, use an open interval on a single line. -/
theorem basic_of_nonzero {x : X} {t : ℝ} (ht : t ≠ 0) {U : Set (AttachedLines X)}
    (hU : IsOpen U) (hm : line x t ∈ U) :
    ∃ I : Set ℝ, t ∈ I ∧ IsOpen I ∧ Convex ℝ I ∧ IsOpen (line x '' I) ∧ line x '' I ⊆ U := by
  obtain ⟨I, hi, ho, hc, hv, hs⟩ := shrink_nonzero ht hU hm
  exact ⟨I, hi, ho, hc, hv, image_subset_iff.mpr fun r hr ↦
    hs x (subset_closure (mem_image_of_mem (line x) hr))⟩

private theorem shrink_zero {A : Set X} {U : Set (AttachedLines X)}
    (hA : IsOpen A) (hU : IsOpen U) (hs : A ⊆ zeroSection ⁻¹' U) :
    ∃ V, IsOpen V ∧ zeroSection ⁻¹' V = A ∧ (∀ p ∈ V, p.base ∈ A) ∧
      (∀ x, Convex ℝ (line x ⁻¹' V)) ∧ ∀ x, closure (line x ⁻¹' V) ⊆ line x ⁻¹' U := by
  have h (x : X) : ∃ I : Set ℝ, IsOpen I ∧ (0 ∈ I ↔ x ∈ A) ∧ (∀ t ∈ I, x ∈ A) ∧
      Convex ℝ I ∧ closure I ⊆ line x ⁻¹' U := by
    by_cases hx : x ∈ A
    · obtain ⟨I, hi, ho, hc, hsub⟩ := interval
        ((hU.preimage (continuous_line x)).mem_nhds (x := 0) (hs hx))
      exact ⟨I, ho, iff_of_true hi hx, fun _ _ ↦ hx, hc, hsub⟩
    exact ⟨∅, isOpen_empty, iff_of_false (notMem_empty _) hx, by simp, convex_empty,
      by simp⟩
  choose I ho hz ha hc hsub using h
  let V := {p : AttachedLines X | p.height ∈ I p.base}
  have he : zeroSection ⁻¹' V = A := Set.ext hz
  exact ⟨V, open_iff.mpr ⟨he.symm ▸ hA, ho⟩, he, fun p hp ↦ ha _ _ hp, hc, hsub⟩

/-- Realise an open part of the zero section with convex fibres inside a given open set. -/
theorem basic_of_zero {A : Set X} {U : Set (AttachedLines X)}
    (hA : IsOpen A) (hU : IsOpen U) (hs : A ⊆ zeroSection ⁻¹' U) :
    ∃ V, IsOpen V ∧ V ⊆ U ∧ zeroSection ⁻¹' V = A ∧ (∀ p ∈ V, p.base ∈ A) ∧
      ∀ x, Convex ℝ (line x ⁻¹' V) := by
  obtain ⟨V, hv, he, ha, hc, hvu⟩ := shrink_zero hA hU hs
  exact ⟨V, hv, fun p hp ↦ hvu p.base (subset_closure (a := p.height) hp), he, ha, hc⟩

/-! ### Semiregularity -/

private theorem trace_interior_closure (x : X) (V : Set (AttachedLines X)) :
    line x ⁻¹' interior (closure V) ⊆ closure (line x ⁻¹' V) := by
  refine ((dense_compl_singleton (0 : ℝ)).open_subset_closure_inter
    (isOpen_interior.preimage (continuous_line x))).trans (closure_minimal ?_ isClosed_closure)
  rintro t ⟨ht, hne⟩
  refine _root_.mem_closure_iff.mpr fun W ho hm ↦ ?_
  have h : line x t ∈ closure V := interior_subset ht
  obtain ⟨_, ⟨s, hs, rfl⟩, hV⟩ := _root_.mem_closure_iff.mp h _
    (open_line_image x (ho.sdiff (isClosed_singleton (x := (0 : ℝ)))) fun h ↦ h.2 rfl)
    (mem_image_of_mem _ ⟨hm, hne⟩)
  exact ⟨s, hs.1, hV⟩

/-- Attaching a line at every point gives a semiregular space, for any base. -/
theorem semiregular : SemiregularSpace (AttachedLines X) := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  rintro ⟨x, t⟩ U hm hU
  have h : ∃ V, IsOpen V ∧ line x t ∈ V ∧ ∀ y, closure (line y ⁻¹' V) ⊆ line y ⁻¹' U := by
    by_cases ht : t = 0
    · subst t
      obtain ⟨V, hv, he, _, _, hs⟩ := shrink_zero (hU.preimage continuous_zeroSection) hU
        Subset.rfl
      exact ⟨V, hv, show x ∈ zeroSection ⁻¹' V from he.symm ▸
        (show x ∈ zeroSection ⁻¹' U from hm), hs⟩
    obtain ⟨I, hi, _, _, ho, hs⟩ := shrink_nonzero ht hU hm
    exact ⟨_, ho, mem_image_of_mem _ hi, hs⟩
  obtain ⟨V, hv, hp, hs⟩ := h
  refine ⟨_, isRegularOpen_interior_closure V, interior_maximal subset_closure hv hp, ?_⟩
  rintro ⟨y, r⟩ hr
  exact hs y (trace_interior_closure y V (a := r) hr)

/-! ### Local contractibility -/

private theorem continuous_slide :
    Continuous (fun z : unitInterval × AttachedLines X ↦
      line z.2.base (z.1.val * z.2.height)) := by
  let H (p : AttachedLines X) : C(unitInterval, AttachedLines X) :=
    ⟨fun t ↦ line p.base (t.val * p.height), (continuous_line _).comp
      (continuous_subtypeVal.mul continuous_const)⟩
  have hc : Continuous H := by
    refine continuous_iff.mpr ⟨ContinuousMap.continuous_of_continuous_uncurry _ ?_,
      fun x ↦ ContinuousMap.continuous_of_continuous_uncurry _ ?_⟩
    · have he : Function.uncurry (fun x t ↦ (H ∘ zeroSection) x t) =
          fun z : X × unitInterval ↦ zeroSection z.1 := by
        ext ⟨x, t⟩
        simp [H, line, zeroSection]
      rw [he]
      exact continuous_zeroSection.comp continuous_fst
    exact (continuous_line x).comp
      ((continuous_subtypeVal.comp continuous_snd).mul continuous_fst)
  exact (ContinuousMap.continuous_uncurry_of_continuous
    (⟨H, hc⟩ : C(AttachedLines X, C(unitInterval, AttachedLines X)))).comp continuous_swap

private theorem contractible_of_convex {A : Set X} {V : Set (AttachedLines X)}
    (he : zeroSection ⁻¹' V = A) (ha : ∀ p ∈ V, p.base ∈ A)
    (hc : ∀ x, Convex ℝ (line x ⁻¹' V)) (hA : ContractibleSpace A) : ContractibleSpace V := by
  have hz (x : X) (hx : x ∈ A) : x ∈ zeroSection ⁻¹' V := he.symm ▸ hx
  let i : C(A, V) := ⟨fun x ↦ ⟨zeroSection x.val, hz _ x.property⟩,
    (continuous_zeroSection.comp continuous_subtypeVal).subtype_mk _⟩
  let r : C(V, A) := ⟨fun p ↦ ⟨p.val.base, ha _ p.property⟩,
    (continuous_base.comp continuous_subtypeVal).subtype_mk _⟩
  have hmem (z : unitInterval × V) :
      line z.2.val.base (z.1.val * z.2.val.height) ∈ V := by
    exact (hc z.2.val.base).smul_mem_of_zero_mem (x := z.2.val.height)
      (hz _ (ha _ z.2.property)) z.2.property z.1.property
  suffices h : Nonempty (ContinuousMap.HomotopyEquiv A V) from
    h.elim fun e ↦ e.contractibleSpace_iff.mp hA
  refine ⟨i, r, ContinuousMap.Homotopic.refl _, ⟨{
    toFun := fun z ↦ ⟨_, hmem z⟩
    continuous_toFun := (continuous_slide.comp
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
    map_zero_left := ?_
    map_one_left := ?_ }⟩⟩
  · intro p
    apply Subtype.ext
    change line p.val.base ((0 : unitInterval).val * p.val.height) = zeroSection p.val.base
    simp [line, zeroSection]
  · intro p
    apply Subtype.ext
    change line p.val.base ((1 : unitInterval).val * p.val.height) = p.val
    simp [line]

/-- Attaching a line at every point preserves local contractibility. -/
theorem localContractible (hX : LocalHomotopy.LocalContractible X) :
    LocalHomotopy.LocalContractible (AttachedLines X) := by
  rintro ⟨x, t⟩ W hw
  obtain ⟨U, hu, ho, hm⟩ := mem_nhds_iff.mp hw
  by_cases ht : t = 0
  · subst t
    obtain ⟨A, hmA, hA, ha, hc⟩ := hX x _ ((ho.preimage continuous_zeroSection).mem_nhds hm)
    obtain ⟨V, hv, hs, he, hb, hconv⟩ := basic_of_zero hA ho ha
    have hx : x ∈ zeroSection ⁻¹' V := he.symm ▸ mem_of_mem_nhds hmA
    exact ⟨V, hv.mem_nhds hx, hv, hs.trans hu, contractible_of_convex he hb hconv hc⟩
  obtain ⟨I, hi, _, hc, hv, hs⟩ := basic_of_nonzero ht ho hm
  have he : IsEmbedding (line x) :=
    IsEmbedding.of_leftInverse (fun _ ↦ rfl) continuous_height (continuous_line x)
  exact ⟨_, hv.mem_nhds (mem_image_of_mem _ hi), hv, hs.trans hu,
    (he.homeomorphImage I).contractibleSpace_iff.mp (hc.contractibleSpace ⟨t, hi⟩)⟩

end TopologyByExample.AttachedLines
