/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.BinaryLifting
public import TopologyByExample.Forcing.Internal.Cube.PatternReflect

/-!
# A closure dichotomy for the predicted families

After projecting onto suitable countably many coordinates, a point has either
a cylinder meeting the predicted family in at most one point, or belongs to
the closure of every subfamily realizing the same projected patterns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube.Binary

open TransitiveModel
open Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Γ Y Z δ F G x D r A : ZFSet.{u}}

/-- Restrict any point to the support when indexing its pattern. -/
theorem finite_restrict (hδ : δ ∈ M) (hF : F ∈ finSubsetsIn M δ) (x : ZFSet.{u}) :
    x ∩ F ∈ finSubsetsIn M δ :=
  mem_finSubsetsIn_of_subset hδ hF fun _ hi ↦ (ZFSet.mem_inter.mp hi).2

/-- If no small cylinder sees only one point, each has a witness with a different
projection. -/
private theorem Projection.different (h : Projection M Γ Y Z δ) (hF : F ∈ finSubsetsIn M δ)
    (hn : ¬ Alone M δ Y Z F x) : ∃ y ∈ Y, Agrees F y x ∧ ¬ Agrees δ y x := by
  have he := Agrees.inter F x
  rcases h.reflects F hF _ (finite_restrict (trans aleph1In_mem h.countable) hF x) with
    ⟨y, hy, ha, z, hz, hb, hd⟩ | hs
  · by_cases hm : Agrees δ y x
    · exact ⟨z, hz, hb.trans he.symm, fun h ↦ hd (hm.trans h.symm)⟩
    · exact ⟨y, hy, ha.trans he.symm, hm⟩
  · refine (hn (fun y hy ha ↦ ?_)).elim
    obtain ⟨h₁, h₂⟩ := hs y hy (ha.trans he)
    exact ⟨fun z hz hb ↦ h₁ z hz (hb.trans he), h₂⟩

/-- Either there is an isolating pattern or the whole point is reached. -/
theorem Projection.dichotomy (h : Projection M Γ Y Z δ) (hr : Run M Γ D r)
    (d : Rows M r) (hx : x ∈ d.compactum.val) :
    (∃ E ∈ finSubsetsIn M δ, Alone M δ Y Z E x) ∨ Reaches M Γ δ (aleph1In M) r x := by
  apply or_iff_not_imp_left.mpr
  intro hn
  refine hr.reaches d hx h.countable h.large fun E hE ↦ ?_
  obtain ⟨y, hy, ha, hd⟩ := h.different hE (fun he ↦ hn ⟨E, hE, he⟩)
  obtain ⟨i, hi, hne⟩ := exists_difference hd
  have hδM := trans aleph1In_mem h.countable
  have hF := insert_mem_finSubsetsIn hδM hi hE
  have hG := finite_restrict hδM hF y
  have he := Agrees.inter (insert i E) y
  refine ⟨_, hF, _, hG, ⟨(h.accurate _ hF _ hG).mpr ⟨y, hy, he⟩,
    fun h ↦ hne ((he.trans h) i (ZFSet.mem_insert _ _))⟩, fun _ _ h ↦ ?_⟩
  exact ((h.trans he.symm).mono (fun _ hi ↦ ZFSet.mem_insert_of_mem _ hi)).trans ha

/-- Adherence in the row closure is tested on finite patterns. -/
theorem Rows.adherent_iff (d : Rows M r) (hx : x ∈ d.compactum.val)
    (hs : A ⊆ d.compactum.val) :
    Adherent d.compactum.traces A x ↔ ∀ F ∈ finSubsetsIn M (aleph1In M), Hit A F x := by
  rw [d.compactum.adherent_iff hs hx]
  have hx' : x ∈ powersetIn M (aleph1In M) := d.compactum.subset hx
  constructor
  · intro h F hF
    obtain ⟨y, hy, ha⟩ := h _ (cylinder_open aleph1In_mem hF hx') (self_mem_cylinder _ hx')
    exact ⟨y, hy, (mem_cylinder.mp ha).2⟩
  · intro h U hu hxu
    obtain ⟨F, hF, ho⟩ := ((mem_opens aleph1In_mem).mp hu).2 x hxu
    obtain ⟨y, hy, ha⟩ := h F hF
    exact ⟨y, hy, ho _ (d.compactum.subset (hs hy)) ha⟩

/-- The subfamily `A` realizes all patterns on the selected coordinates met by `Y`. -/
def Matches (M : Set ZFSet.{u}) [TransitiveModel M] (δ Y A : ZFSet.{u}) : Prop :=
  ∀ F ∈ finSubsetsIn M δ, ∀ G ∈ finSubsetsIn M δ, Hit Y F G → Hit A F G

/-- In the nonisolated case, any family realizing the projected patterns suffices. -/
theorem Projection.adherent (h : Projection M Γ Y Z δ) (d : Rows M r)
    (hx : x ∈ d.compactum.val) (hr : Reaches M Γ δ (aleph1In M) r x)
    (hs : A ⊆ d.compactum.val) (hm : Matches M δ Y A) : Adherent d.compactum.traces A x := by
  refine (d.adherent_iff hx hs).mpr fun E hE ↦ ?_
  obtain ⟨F, hF, G, hG, hpos, hf⟩ := hr E hE
  obtain ⟨y, hy, ha⟩ := hm F hF G hG ((h.accurate F hF G hG).mp hpos.1)
  have hF' := finSubsets_mono (trans aleph1In_mem h.countable) aleph1In_mem
    (isOrdinal_aleph1In.subset_of_mem h.countable) hF
  exact ⟨y, hy, d.implies (hs hy) hF' hE hf ha⟩

end TopologyByExample.Forcing.InternalCube.Binary
