/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerWitness

/-!
# Open copies in split Cantor powers

Prefixing a binary string preserves the distinction between split
and unsplit bases. Use it on the finitely many restricted factors
of a product neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open OpenProblems.Solutions.TbeOp0149 PiNat

/-- Every nonempty open subset contains the open image of a copy of the whole space. -/
def HasCopies (X : Type) [TopologicalSpace X] : Prop :=
  ∀ U : Set X, IsOpen U → U.Nonempty → ∃ f : X → X, IsOpenEmbedding f ∧ range f ⊆ U

theorem HasCopies.power {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (h : HasCopies X) (I : Type) : HasCopies (I → X) := by
  rintro W hw ⟨x, hx⟩
  obtain ⟨s, U, hu, hs⟩ := isOpen_pi_iff.mp hw x hx
  have hf (i : I) : ∃ f : X → X, IsOpenEmbedding f ∧
      (i ∈ s → range f ⊆ U i) ∧ (i ∉ s → f = id) := by
    by_cases hi : i ∈ s
    · obtain ⟨f, he, hm⟩ := h _ (hu i hi).1 ⟨_, (hu i hi).2⟩
      exact ⟨f, he, fun _ ↦ hm, fun hn ↦ (hn hi).elim⟩
    exact ⟨id, .id, fun h ↦ (hi h).elim, fun _ ↦ rfl⟩
  choose f he hm hi using hf
  let g (z : I → X) (i : I) := f i (z i)
  have hc : Continuous g := continuous_pi fun i ↦
    (he i).continuous.comp (continuous_apply i)
  have hin : Injective g :=
    fun _ _ h ↦ funext fun i ↦ (he i).injective (congrFun h i)
  have hr : range g = (s : Set I).pi (fun i ↦ range (f i)) := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨z, rfl⟩ i _
      exact mem_range_self _
    intro z hz
    have hh (i : I) : ∃ a, f i a = z i := by
      by_cases h : i ∈ s
      · exact hz i h
      exact ⟨z i, by rw [hi i h]; rfl⟩
    choose a ha using hh
    exact ⟨a, funext ha⟩
  refine ⟨g, ⟨(hc.isClosedEmbedding hin).isEmbedding, ?_⟩, ?_⟩
  · rw [hr]
    exact isOpen_set_pi s.finite_toSet (fun i _ ↦ (he i).isOpen_range)
  rw [hr]
  exact (pi_mono fun i hi ↦ hm i hi).trans hs

theorem factor_copy {Y : Set Cantor} (hs : TailSaturated Y) (hy : NoEventuallyConst Y) :
    HasCopies (Space Y) := by
  rintro U ho ⟨x, hx⟩
  obtain ⟨p, j, hp⟩ := exists_coneSet_subset hy (ho.mem_nhds hx)
  let s := base p
  let t := flip (base p) j
  let f : Space Y → Space Y := R 0 t (j + 1)
  have hz (z : Space Y) : base z ∈ cylinder s 0 := fun _ h ↦ (Nat.not_lt_zero _ h).elim
  have hc : Continuous f :=
    continuous_iff_continuousAt.mpr fun z ↦ continuousAt_R hs t (j + 1) (hz z)
  have hi : LeftInverse (R (j + 1) s 0) f := fun z ↦ R_R hs t (j + 1) (hz z)
  have he : range f = coneSet p j := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨z, rfl⟩
      change repl 0 t (j + 1) (base z) ∈ cone (base p) j
      rw [cone_eq_cylinder]
      exact repl_mem_cylinder _ _ _ _
    intro z hz'
    change base z ∈ cone (base p) j at hz'
    rw [cone_eq_cylinder] at hz'
    exact ⟨R (j + 1) s 0 z, R_R hs s 0 hz'⟩
  exact ⟨f, ⟨(hc.isClosedEmbedding hi.injective).isEmbedding, he.symm ▸ isOpen_coneSet p j⟩,
    he.symm ▸ hp⟩

theorem SplitSet.copies (A : SplitSet) (I : Type) : HasCopies (I → A.Point) :=
  (factor_copy A.saturated A.oscillates).power I

end TopologyByExample.SplitPower
