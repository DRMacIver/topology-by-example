/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Rays
import TopologyByExample.Theorems.Separation
import Mathlib.Topology.Separation.GDelta

/-!
# First countability of the space formed by attaching rays

If the endpoint labels separate the remainder, the original compactification
survives at height one. Over each spine point the fibre consists of the
height-zero slice over its label together with at most one vertical interval.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.GruenhageKoszmider.Rays

variable {X Y Γ : Type} [TopologicalSpace X] [TopologicalSpace Y] {i : X → Y}
  [T2Space Y] [CompactSpace Y] (D : Rays i Γ)

local notation "I" => unitInterval
local notation "T" => Set.Ioc (0 : ℝ) 1

/-- The positive ends of the rays and the boundary constitute the original
compactification when the endpoints separate the boundary. -/
theorem slice (h : InjOn D.j (range i)ᶜ) :
    IsEmbedding fun y ↦ D.F (y, 1) := by
  have hc := D.F_cont.comp (Continuous.prodMk_left (1 : I))
  refine (hc.isClosedEmbedding ?_).isEmbedding
  intro y z he
  let t : T := ⟨1, by norm_num, le_rfl⟩
  by_cases hy : y ∈ range i
  · obtain ⟨x, rfl⟩ := hy
    exact congrArg Prod.fst (D.old_eq (x, t) (z, 1) he)
  by_cases hz : z ∈ range i
  · obtain ⟨x, rfl⟩ := hz
    exact congrArg Prod.fst (D.old_eq (x, t) (y, 1) he.symm).symm
  exact h hy hz (Subtype.ext (congrFun (Subtype.ext_iff.mp he) none))

omit [CompactSpace Y] [T2Space Y] in
private theorem fibre (s : I) :
    D.F ⁻¹' {D.spine s} = ((D.j ∘ Prod.fst) ⁻¹' {s} ∩ Prod.snd ⁻¹' {0}) ∪
      Prod.fst ⁻¹' ((range i)ᶜ ∩ D.j ⁻¹' {s}) := by
  ext ⟨y, t⟩
  constructor
  · intro h
    have hj : D.j y = s := Subtype.ext (congrFun (Subtype.ext_iff.mp
      (show D.F (y, t) = D.spine s from h)) none)
    by_cases hy : y ∈ range i
    · obtain ⟨x, rfl⟩ := hy
      rcases t.property.1.eq_or_lt with ht | ht
      · exact Or.inl ⟨hj, Subtype.ext ht.symm⟩
      · exact (D.old_ne (x, ⟨t.val, ht, t.property.2⟩) s h).elim
    · exact Or.inr ⟨hy, hj⟩
  · rintro (⟨hj, ht⟩ | ⟨hy, hj⟩)
    · change t = 0 at ht
      change D.j y = s at hj
      subst t s
      exact D.zero y
    · change D.j y = s at hj
      subst s
      exact D.edge hy t

private theorem point_gdelta (z : D.K) (h : IsGδ (D.F ⁻¹' {z})) :
    IsGδ ({z} : Set D.K) := by
  obtain ⟨U, hu, he⟩ := h.eq_iInter_nat
  obtain ⟨V, hv, he'⟩ := ((isClosed_singleton (x := z)).preimage D.spine_cont).isGδ.eq_iInter_nat
  have hz : ({z} : Set D.K) =
      (⋂ n, (D.F '' (U n)ᶜ)ᶜ) ∩ ⋂ n, (D.spine '' (V n)ᶜ)ᶜ := by
    refine Subset.antisymm (singleton_subset_iff.2
      ⟨mem_iInter.2 fun n ↦ ?_, mem_iInter.2 fun n ↦ ?_⟩) ?_
    · rintro ⟨u, hn, hu⟩
      exact hn (mem_iInter.1 (he ▸ (show u ∈ D.F ⁻¹' {z} from hu)) n)
    · rintro ⟨u, hn, hu⟩
      exact hn (mem_iInter.1 (he' ▸ (show u ∈ D.spine ⁻¹' {z} from hu)) n)
    · rintro w ⟨hw, hw'⟩
      rcases (D.univ_eq ▸ mem_univ w : w ∈ range D.F ∪ range D.spine) with
        ⟨u, rfl⟩ | ⟨s, rfl⟩
      · change u ∈ D.F ⁻¹' {z}
        rw [he]
        exact mem_iInter.2 fun n ↦ by
          by_contra hn
          exact mem_iInter.1 hw n ⟨u, hn, rfl⟩
      · change s ∈ D.spine ⁻¹' {z}
        rw [he']
        exact mem_iInter.2 fun n ↦ by
          by_contra hn
          exact mem_iInter.1 hw' n ⟨s, hn, rfl⟩
  rw [hz]
  exact (IsGδ.iInter_of_isOpen fun n ↦
    ((hu n).isClosed_compl.isCompact.image D.F_cont).isClosed.isOpen_compl).inter
    (IsGδ.iInter_of_isOpen fun n ↦
      ((hv n).isClosed_compl.isCompact.image D.spine_cont).isClosed.isOpen_compl)

/-- A first-countable compactification gives a first-countable continuum if
the boundary labels are one-to-one. -/
theorem firstCountable [FirstCountableTopology Y] (h : InjOn D.j (range i)ᶜ) :
    FirstCountableTopology D.K := by
  refine firstCountableTopology_of_regularSpace_of_isGδ_closure (fun z ↦ ?_)
    fun _ ↦ ⟨univ, Filter.univ_mem, isCompact_univ.isCountablyCompact⟩
  rw [closure_singleton]
  apply D.point_gdelta
  rcases D.cases_K z with ⟨u, rfl⟩ | ⟨s, rfl⟩
  · have he : D.F ⁻¹' {D.old u} = {(i u.1, inc u.2)} :=
      Subset.antisymm (fun z hz ↦ (D.old_eq u z (Eq.symm hz)).symm)
        (singleton_subset_iff.2 rfl)
    rw [he]
    exact IsGδ.singleton _
  · rw [D.fibre]
    refine (((IsGδ.singleton s).preimage (D.cont.comp continuous_fst)).inter
      ((IsGδ.singleton _).preimage continuous_snd)).union
      (IsGδ.preimage continuous_fst ?_)
    let S := (range i)ᶜ ∩ D.j ⁻¹' {s}
    change IsGδ S
    rcases S.eq_empty_or_nonempty with he | ⟨y, hy⟩
    · rw [he]
      exact isOpen_empty.isGδ
    · have he : S = {y} := Subset.antisymm (fun z hz ↦ h hz.1 hy.1
        ((show D.j z = s from hz.2).trans (Eq.symm hy.2))) (singleton_subset_iff.2 hy)
      rw [he]
      exact IsGδ.singleton _

end TopologyByExample.GruenhageKoszmider.Rays
