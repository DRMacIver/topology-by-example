/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import Mathlib.Topology.Baire.Lemmas

/-!
# Local inverse branches of an exactly k-to-one map

Separate the points in a fiber by disjoint closures of members of a countable
basis. There are only countably many choices for the tuple of these closed
sets. Baire category supplies a nonempty open set over which one fixed tuple
works. Each of the closed sets then gives one continuous inverse branch.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0917

noncomputable section

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {k : ℕ}

/-- The local obstruction to an exactly k-to-one map. -/
def Twins (X : Type) [TopologicalSpace X] : Prop :=
  ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ U.Nonempty ∧ Disjoint U V ∧
    ∃ g h : X → X, ContinuousOn g U ∧ ContinuousOn h V ∧
      MapsTo g U V ∧ MapsTo h V U ∧ LeftInvOn h g U ∧ LeftInvOn g h V

variable [CompactSpace X] [T2Space X] [SecondCountableTopology X]
  [CompactSpace Y] [T2Space Y] [Nonempty Y] {f : X → Y}

/-- A single tuple of disjoint closed sets meets each fiber over an open set. -/
theorem closed_branches (hf : Continuous f) (hk : IsExactlyKToOne k f) :
    ∃ (W : Set Y) (C : Fin k → Set X), IsOpen W ∧ W.Nonempty ∧
      (∀ i, IsClosed (C i)) ∧ Pairwise (fun i j ↦ Disjoint (C i) (C j)) ∧
      ∀ y ∈ W, ∀ i, y ∈ f '' C i := by
  classical
  have : Countable (countableBasis X) := (countable_countableBasis X).to_subtype
  let I := {b : Fin k → countableBasis X //
    Pairwise fun i j ↦ Disjoint (closure (b i).val) (closure (b j).val)}
  let C (b : I) (i : Fin k) := closure (b.val i).val
  let F (b : I) := ⋂ i, f '' C b i
  have hF (b : I) : IsClosed (F b) :=
    isClosed_iInter fun i ↦ hf.isClosedMap _ isClosed_closure
  have cov : ⋃ b, F b = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨hfin, hc⟩ := hk y
    have : Finite (f ⁻¹' {y}) := hfin.to_subtype
    have he : Nat.card (f ⁻¹' {y}) = k := by simpa [Nat.card_coe_set_eq] using hc
    let e : Fin k ≃ (f ⁻¹' {y}) :=
      (finCongr he.symm).trans (Finite.equivFin _).symm
    obtain ⟨U, hu, hd⟩ := hfin.t2_separation
    choose B hb hx hs using fun i ↦ (isBasis_countableBasis X).exists_closure_subset
      ((hu (e i).val).2.mem_nhds (hu (e i).val).1)
    have h : Pairwise (fun i j ↦ Disjoint (closure (B i)) (closure (B j))) := by
      intro i j hij
      exact (hd (e i).property (e j).property
        (fun h ↦ hij (e.injective (Subtype.ext h)))).mono (hs i) (hs j)
    refine mem_iUnion.mpr ⟨⟨fun i ↦ ⟨B i, hb i⟩, h⟩, mem_iInter.mpr fun i ↦ ?_⟩
    exact ⟨(e i).val, subset_closure (hx i), (e i).property⟩
  obtain ⟨b, hb⟩ := nonempty_interior_of_iUnion_of_closed hF cov
  exact ⟨_, C b, isOpen_interior, hb, fun _ ↦ isClosed_closure, b.property,
    fun _ hy ↦ mem_iInter.mp (interior_subset hy)⟩

/-- A constant multiplicity of at least two forces disjoint homeomorphic opens. -/
theorem twins_of_exactly (hf : Continuous f) (hk : IsExactlyKToOne k f) (h2 : 2 ≤ k) :
    Twins X := by
  classical
  obtain ⟨W, C, ho, ⟨y, hy⟩, hc, hd, hm⟩ := closed_branches hf hk
  have : Nonempty X := by
    obtain ⟨x, -⟩ := hm y hy ⟨0, by omega⟩
    exact ⟨x⟩
  choose! s hs hfs using fun i z (hz : z ∈ W) ↦ hm z hz i
  have cover {x : X} (hx : f x ∈ W) : ∃ i, s i (f x) = x := by
    have hinj : Injective (fun i ↦ s i (f x)) := by
      intro i j hij
      change s i (f x) = s j (f x) at hij
      by_contra hn
      exact disjoint_left.mp (hd hn) (hs i _ hx) (hij.symm ▸ hs j _ hx)
    have he : range (fun i ↦ s i (f x)) = f ⁻¹' {f x} := by
      apply eq_of_subset_of_ncard_le _ _ (hk (f x)).1
      · rintro _ ⟨i, rfl⟩
        exact hfs i _ hx
      · rw [(hk _).2, ncard_range_of_injective hinj, Nat.card_fin]
    exact he.symm.subset (mem_preimage.mpr rfl)
  let U (i : Fin k) := C i ∩ f ⁻¹' W
  have heq (i : Fin k) {x} (hx : x ∈ U i) : s i (f x) = x := by
    obtain ⟨j, hj⟩ := cover hx.2
    by_cases hij : i = j
    · exact hij.symm ▸ hj
    exact (disjoint_left.mp (hd hij) hx.1 (hj ▸ hs j _ hx.2)).elim
  have hU (i : Fin k) : IsOpen (U i) := by
    have he : U i = (f ⁻¹' W) \ ⋃ j : {j // j ≠ i}, C j.val := by
      ext x
      constructor
      · rintro ⟨hx, hx'⟩
        refine ⟨hx', fun hm ↦ ?_⟩
        obtain ⟨j, hj⟩ := mem_iUnion.mp hm
        exact disjoint_left.mp (hd j.property) hj hx
      · rintro ⟨hx, hn⟩
        obtain ⟨j, hj⟩ := cover hx
        have hmem : x ∈ C j := hj ▸ hs j _ hx
        by_cases he : j = i
        · exact ⟨he ▸ hmem, hx⟩
        exact (hn (mem_iUnion.mpr ⟨⟨j, he⟩, hmem⟩)).elim
    rw [he]
    exact (ho.preimage hf).sdiff (isClosed_iUnion_of_finite fun _ ↦ hc _)
  have hcont (i : Fin k) : ContinuousOn (s i) W := by
    rw [continuousOn_iff_continuous_domRestrict, continuous_iff_isClosed]
    intro D hD
    have he : (W.domRestrict (s i)) ⁻¹' D = Subtype.val ⁻¹' (f '' (D ∩ C i)) := by
      ext z
      constructor
      · exact fun hz ↦ ⟨_, ⟨hz, hs i _ z.property⟩, hfs i _ z.property⟩
      · rintro ⟨x, ⟨hx, hx'⟩, hxz⟩
        change s i z.val ∈ D
        rw [← hxz, heq i ⟨hx', show f x ∈ W by rw [hxz]; exact z.property⟩]
        exact hx
    rw [he]
    exact (hf.isClosedMap _ (hD.inter (hc i))).preimage continuous_subtypeVal
  have hgo (i j : Fin k) : MapsTo (s i ∘ f) (U j) (U i) := by
    intro x hx
    exact ⟨hs i _ hx.2, show f (s i (f x)) ∈ W by rw [hfs i _ hx.2]; exact hx.2⟩
  have hback (i j : Fin k) : LeftInvOn (s i ∘ f) (s j ∘ f) (U i) := by
    intro x hx
    change s i (f (s j (f x))) = x
    rw [hfs j _ hx.2, heq i hx]
  let i : Fin k := ⟨0, by omega⟩
  let j : Fin k := ⟨1, by omega⟩
  refine ⟨U i, U j, hU i, hU j, ⟨s i y, hs i _ hy, ?_⟩,
    (hd (show i ≠ j by simp [i, j])).mono inter_subset_left inter_subset_left,
    s j ∘ f, s i ∘ f, (hcont j).comp hf.continuousOn (fun _ hx ↦ hx.2),
    (hcont i).comp hf.continuousOn (fun _ hx ↦ hx.2), hgo j i, hgo i j, hback i j, hback j i⟩
  change f (s i y) ∈ W
  rw [hfs i _ hy]
  exact hy

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0917
