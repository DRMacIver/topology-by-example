/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import TopologyByExample.Theorems.TinyBundle023

/-!
# Removing a finite set from a sequentially discrete compact space

An infinite sequentially discrete compact space has a chain of closed infinite
sets whose total intersection is finite. Remove it, giving the remainder
the topology in which every nonempty open set comes from an open neighbourhood
of the removed set. The remaining parts of the chain are compact, and witness
failure of well-filteredness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology Filter

namespace TopologyByExample

variable {X : Type}

/-- A point outside a set, with a topology coarser than the subspace topology. -/
public structure Puncture (E : Set X) where
  /-- The underlying point. -/
  val : X
  /-- The point survives deletion. -/
  out : val ∉ E

namespace Puncture

variable {E : Set X}

/-- Send every deleted point to the chosen surviving point. -/
public noncomputable def collapse (a : Puncture E) (x : X) : Puncture E := by
  classical
  exact if h : x ∈ E then a else ⟨x, h⟩

private theorem collapse_val (a y : Puncture E) : collapse a y.val = y := by
  simp [collapse, y.out]

private theorem val_injective : Function.Injective (val : Puncture E → X) := by
  intro a b h
  simpa only [collapse_val] using congrArg (collapse a) h

variable [TopologicalSpace X]

/-- The finest topology for which collapsing the deleted set onto any surviving
point is continuous. -/
public instance : TopologicalSpace (Puncture E) where
  IsOpen U := ∀ a, IsOpen (collapse a ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ h g a := (h a).inter (g a)
  isOpen_sUnion S h a := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ h U hu a

private theorem continuous_collapse (a : Puncture E) : Continuous (collapse a) :=
  continuous_def.mpr fun _ h ↦ h a

/-- Deleting a set preserves hereditary separability, since every subspace is a continuous image
of a subspace of the original space. -/
public theorem hereditarilySeparable [HereditarilySeparableSpace X] :
    HereditarilySeparableSpace (Puncture E) := by
  refine ⟨fun S ↦ ?_⟩
  rcases S.eq_empty_or_nonempty with rfl | ⟨a, _⟩
  · infer_instance
  have : TopologicalSpace.SeparableSpace (collapse a ⁻¹' S) := HereditarilySeparableSpace.out _
  let g : (collapse a ⁻¹' S) → S := fun x ↦ ⟨collapse a x.val, x.prop⟩
  have hg : Function.Surjective g := by
    rintro ⟨y, hy⟩
    exact ⟨⟨y.val, show collapse a y.val ∈ S by rwa [collapse_val]⟩,
      Subtype.ext (collapse_val a y)⟩
  exact hg.denseRange.separableSpace
    (((continuous_collapse a).comp continuous_subtypeVal).subtype_mk _)

private theorem open_of_superset (he : E.Finite) {U : Set X} (ho : IsOpen U) (hu : E ⊆ U)
    [T1Space X] : IsOpen ((val : Puncture E → X) ⁻¹' U) := by
  intro a
  by_cases ha : a.val ∈ U
  · convert ho using 1
    ext x
    by_cases hx : x ∈ E
    · simp [collapse, hx, ha, hu hx]
    · simp [collapse, hx]
  · convert ho.sdiff he.isClosed using 1
    ext x
    by_cases hx : x ∈ E <;> simp [collapse, hx, ha]

omit [TopologicalSpace X] in
private theorem deleted_subset {a : Puncture E} {V : Set (Puncture E)} (ha : a ∈ V) :
    E ⊆ collapse a ⁻¹' V := fun x hx ↦ by simp [collapse, hx, ha]

private theorem t1 [T1Space X] (he : E.Finite) : T1Space (Puncture E) := by
  constructor
  intro a
  rw [← isOpen_compl_iff]
  have h : E ⊆ ({a.val} : Set X)ᶜ := by
    rintro _ hx rfl
    exact a.out hx
  have hval : (val : Puncture E → X) ⁻¹' {a.val} = {a} := by
    ext y
    exact val_injective.eq_iff
  simpa only [preimage_compl, hval] using open_of_superset he isClosed_singleton.isOpen_compl h

/-- Deleting a finite set preserves sequential discreteness. -/
public theorem sequentiallyDiscrete [SequentiallyDiscreteSpace X] (he : E.Finite) :
    SequentiallyDiscreteSpace (Puncture E) := by
  have : T1Space X := SequentiallyDiscreteSpace.t1Space
  have := t1 he
  apply CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
  rintro ⟨⟨f, a, hi, ht⟩⟩
  let g := val ∘ f
  obtain ⟨U, ho, hu, hdiff⟩ :=
    SequentiallyDiscreteSpace.exists_isOpen_superset_infinite_diff
      (infinite_range_of_injective (val_injective.comp hi)) (he.insert a.val)
  obtain ⟨N, hn⟩ := eventually_atTop.mp (ht.eventually
    ((open_of_superset he ho ((subset_insert _ _).trans hu)).eventually_mem
      (show a ∈ val ⁻¹' U from hu (mem_insert _ _))))
  apply hdiff
  apply ((finite_Iio N).image g).subset
  rintro _ ⟨⟨n, rfl⟩, h⟩
  exact ⟨n, lt_of_not_ge fun hge ↦ h (hn n hge), rfl⟩

private theorem mem_closure_iff_original [T1Space X] (he : E.Finite) {a : Puncture E}
    {A : Set (Puncture E)} :
    a ∈ closure A ↔ ∃ x ∈ insert a.val E, x ∈ closure (val '' A) := by
  constructor
  · intro ha
    by_contra! h
    have ho := open_of_superset he isClosed_closure.isOpen_compl
      (fun x hx ↦ h x (mem_insert_of_mem a.val hx))
    obtain ⟨y, hy, hA⟩ := mem_closure_iff.mp ha _ ho (h _ (mem_insert _ _))
    exact hy (subset_closure (mem_image_of_mem val hA))
  · rintro ⟨x, hx, hm⟩
    have hc : collapse a x = a := by
      rcases hx with rfl | hx
      · exact collapse_val _ _
      · simp [collapse, hx]
    rw [← hc]
    apply closure_mono _ (image_closure_subset_closure_image (continuous_collapse a)
      (mem_image_of_mem _ hm))
    rintro _ ⟨_, ⟨y, hy, rfl⟩, rfl⟩
    rwa [collapse_val]

/-- A closure point can be witnessed at a single original point. -/
public theorem countablyTight [T1Space X] [CountablyTightSpace X] (he : E.Finite) :
    CountablyTightSpace (Puncture E) := by
  refine ⟨fun A a ha ↦ ?_⟩
  obtain ⟨x, hx, hm⟩ := (mem_closure_iff_original he).mp ha
  obtain ⟨B, hb, hc, hm⟩ := CountablyTightSpace.out _ x hm
  refine ⟨val ⁻¹' B, (preimage_mono hb).trans (preimage_image_eq _ val_injective).le,
    hc.preimage val_injective, (mem_closure_iff_original he).mpr ⟨x, hx, ?_⟩⟩
  rwa [image_preimage_eq_of_subset (hb.trans (image_subset_range _ _))]

private theorem exists_chain [SequentiallyDiscreteSpace X] [Infinite X] :
    ∃ C : Set (Set X), C.Nonempty ∧ IsChain (· ⊆ ·) C ∧
      (∀ K ∈ C, IsClosed K ∧ K.Infinite) ∧ (⋂₀ C).Finite := by
  by_contra! h
  let S := {K : Set X | IsClosed K ∧ K.Infinite}
  have lower : ∀ C ⊆ S, IsChain (· ⊆ ·) C → C.Nonempty → ∃ K ∈ S, ∀ A ∈ C, K ⊆ A := by
    intro C hc hchain hne
    exact ⟨⋂₀ C, ⟨isClosed_sInter fun K hk ↦ (hc hk).1, h C hne hchain fun _ hk ↦ hc hk⟩,
      fun _ ↦ sInter_subset_of_mem⟩
  obtain ⟨K, -, hk, hmin⟩ :=
    zorn_superset_nonempty S lower univ ⟨isClosed_univ, infinite_univ⟩
  obtain ⟨x, hx⟩ := hk.2.nonempty
  obtain ⟨U, ho, hu, hdiff⟩ :=
    SequentiallyDiscreteSpace.exists_isOpen_infinite_diff hk.2 x
  exact (hmin ⟨hk.1.sdiff ho, hdiff⟩ sdiff_subset hx).2 hu

omit [TopologicalSpace X] in
private theorem nonempty_preimage (he : E.Finite) {K : Set X} (hi : K.Infinite) :
    ((val : Puncture E → X) ⁻¹' K).Nonempty := by
  obtain ⟨x, hx, hx'⟩ := (hi.sdiff he).nonempty
  exact ⟨⟨x, hx'⟩, hx⟩

private theorem compact_preimage (he : E.Finite) {K : Set X} (hk : IsCompact K)
    (hi : K.Infinite) : IsCompact ((val : Puncture E → X) ⁻¹' K) := by
  obtain ⟨a, ha⟩ := nonempty_preimage he hi
  have heq : val ⁻¹' K = collapse a '' K := by
    ext y
    constructor
    · exact fun hy ↦ ⟨y.val, hy, collapse_val a y⟩
    · rintro ⟨x, hx, rfl⟩
      by_cases h : x ∈ E
      · simpa only [collapse, dite_eq_left h] using ha
      · simpa only [mem_preimage, collapse, dite_eq_right h] using hx
  rw [heq]
  exact hk.image (continuous_collapse a)

private theorem saturated [T1Space X] (K : Set X) : IsSaturated K := by
  refine Subset.antisymm (fun x hx ↦ ?_) (subset_saturation K)
  by_contra hn
  exact hx {x}ᶜ ⟨isClosed_singleton.isOpen_compl, fun y hy he ↦ hn (he ▸ hy)⟩ rfl

private theorem lift_continuous [T1Space X] (he : E.Finite)
    {Z : Type} [TopologicalSpace Z] {g : Z → Puncture E} (hg : Continuous g)
    {V : Set (Puncture E)} (ho : IsOpen V) {a : Puncture E} (ha : a ∈ V)
    (hd : ∀ z, g z ∉ V) : Continuous (val ∘ g) := by
  rw [continuous_def]
  intro U hu
  have h : (val ∘ g) ⁻¹' U = g ⁻¹' (val ⁻¹' (U ∪ collapse a ⁻¹' V)) := by
    ext z
    simp only [mem_preimage, Function.comp_apply, mem_union, collapse_val, hd, or_false]
  rw [h]
  exact (open_of_superset he (hu.union (ho a))
    ((deleted_subset ha).trans subset_union_right)).preimage hg

/-- If the punctured space contains βℕ, the original space does too. A closed
copy of βℕ inside βℕ missing one principal point lifts to the original space. -/
public theorem containsBetaNat [T1Space X] (he : E.Finite)
    (h : ContainsBetaNat (Puncture E)) : ContainsBetaNat X := by
  obtain ⟨f, hf⟩ := h.out
  let s := Ultrafilter.map Nat.succ
  have left : Function.LeftInverse (Ultrafilter.map Nat.pred) s := fun u ↦ by
    rw [show s = Ultrafilter.map Nat.succ from rfl, Ultrafilter.map_map]
    exact Ultrafilter.map_id u
  have hs : IsClosedEmbedding s :=
    (StoneCechNaturals.continuous_map_nat _).isClosedEmbedding left.injective
  have hzero : (pure 0 : Ultrafilter ℕ) ∉ range s := by
    rintro ⟨u, hu⟩
    have h : u = pure 0 := by rw [← left u, hu, Ultrafilter.map_pure]; rfl
    rw [h] at hu
    exact Nat.one_ne_zero (Ultrafilter.pure_injective ((Ultrafilter.map_pure _ _).symm.trans hu))
  obtain ⟨V, ho, hv⟩ := hf.isInducing.isOpen_iff.mp hs.isClosed_range.isOpen_compl
  have ha : f (pure 0) ∈ V := show pure 0 ∈ f ⁻¹' V by rwa [hv]
  have hd : ∀ u, (f ∘ s) u ∉ V := by
    intro u
    change s u ∉ f ⁻¹' V
    rw [hv]
    exact not_not.mpr (mem_range_self u)
  have hg := hf.comp hs.isEmbedding
  refine ⟨⟨val ∘ (f ∘ s), IsEmbedding.of_comp (lift_continuous he hg.continuous ho ha hd)
    (continuous_collapse (f (pure 0))) ?_⟩⟩
  simpa only [Function.comp_def, collapse_val] using hg

/-- Delete the total intersection of a chain of infinite closed sets chosen
so that this intersection is finite. The resulting space fails well-filteredness. -/
public theorem exists_not_wellFiltered [Infinite X] [CompactSpace X] [SequentiallyDiscreteSpace X] :
    ∃ E : Set X, E.Finite ∧ ¬ WellFilteredSpace (Puncture E) := by
  obtain ⟨C, hn, hc, hk, he⟩ := exists_chain (X := X)
  let E := ⋂₀ C
  refine ⟨E, he, fun _ ↦ ?_⟩
  have : T1Space X := SequentiallyDiscreteSpace.t1Space
  have := t1 he
  let f : Set X → Set (Puncture E) := fun K ↦ val ⁻¹' K
  have hd : DirectedOn (· ⊇ ·) (f '' C) := by
    rintro _ ⟨A, ha, rfl⟩ _ ⟨B, hb, rfl⟩
    rcases hc.total ha hb with h | h
    · exact ⟨f A, mem_image_of_mem _ ha, Subset.rfl, preimage_mono h⟩
    · exact ⟨f B, mem_image_of_mem _ hb, preimage_mono h, Subset.rfl⟩
  have hcs : ∀ D ∈ f '' C, IsCompact D ∧ IsSaturated D := by
    rintro _ ⟨K, hK, rfl⟩
    exact ⟨compact_preimage he (hk K hK).1.isCompact (hk K hK).2, saturated _⟩
  have hi : ⋂₀ (f '' C) ⊆ ∅ := fun a ha ↦
    (a.out (mem_sInter.mpr fun K hK ↦ mem_sInter.mp ha (f K) (mem_image_of_mem _ hK))).elim
  obtain ⟨_, ⟨K, hK, rfl⟩, hsub⟩ :=
    WellFilteredSpace.exists_subset_of_sInter_subset _ (hn.image f) hd hcs ∅ isOpen_empty hi
  exact (nonempty_preimage he (hk K hK).2).not_subset_empty hsub

end Puncture

end TopologyByExample
