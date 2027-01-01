/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ReadOpen

/-!
# Choosing and indexing names of points

A countable level suffices to make the choices simultaneously for
a ground relation which gives options densely.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises CoherentTree CohenSymmetry

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Reading

variable (D : Reading V) {M : CTM.{u}} (E : Reading M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- Under CH all the point names can be coded by countable ordinals. -/
theorem small (hch : CHIn V) (hx : SmallIn V D.X) : SmallIn V D.codes := by
  have ht := D.tree
  have hp := D.points
  have hu := prod_mem ht hp
  have hs : SmallIn V (ZFSet.prod D.T D.X) := hasInjectionIn_prod_of_bounds
    aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In ht hp
    (souslinTree_empty_and_inj ht D.souslin).2 hx
  apply hasInjectionIn_trans D.codes_mem (cntSubsetsIn_mem hu) aleph1In_mem _
    (smallIn_countable_subsets hs hu hch)
  apply hasInjectionIn_of_subset D.codes_mem
  intro y hy
  have h := (mem_powersetIn hu).mp (ZFSet.mem_sep.mp hy).1
  exact (mem_cntSubsetsIn hu).mpr ⟨h.1, h.2, D.countable_code hy⟩

/-- A predense supply of labels gives a single point name. -/
theorem choose {P : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V P)
    (hm : ∀ s ∈ D.T, ∀ t ∈ D.T, s ⊆ t → ∀ x ∈ D.X, P s x → P t x)
    (he : ∀ s ∈ D.T, ∃ t ∈ D.T, s ⊆ t ∧ ∃ x ∈ D.X, P t x) :
    ∃ y ∈ D.codes, ∀ G, IsGeneric D.poset G →
      ∃ s ∈ G, ∃ x ∈ D.X, Value G y x ∧ P s x := by
  have hx := D.points
  have hh : Definable1 V (fun t ↦ ∃ x ∈ D.X, P t x) := by zfdef [hd]
  obtain ⟨δ, hδ, h⟩ := D.souslin.exists_level D.tree hh (by
    rintro s hs t ht hst ⟨x, hx, hp⟩
    exact ⟨x, hx, hm s hs t ht hst x hx hp⟩) he
  obtain ⟨y, hy, hF, hp⟩ := Singular.select_rel (level_mem D.tree hδ) hx hd (by
    intro s hs
    obtain ⟨hs, he⟩ := ZFSet.mem_sep.mp hs
    exact h _ hs (by rw [he]))
  refine ⟨y, D.mem_codes.mpr ⟨hy, δ, hδ, hF⟩, fun G hg ↦ ?_⟩
  obtain ⟨s, hs, hsg⟩ := D.reaches hg hδ
  exact ⟨s, hsg, _, apply_mem_codomain hF hs, ⟨_, hsg, graph hF hs⟩, hp _ _ (graph hF hs)⟩

/-- A point has a constant name. -/
theorem constant (hx : x ∈ D.X) : ∃ y ∈ D.codes, ∀ G, IsGeneric D.poset G → Value G y x := by
  have hv := trans D.points hx
  obtain ⟨y, hy, h⟩ := D.choose (P := fun _ z ↦ z = x) (by zfdef)
    (fun _ _ _ _ _ _ _ h ↦ h) (fun t ht ↦ ⟨t, ht, fun _ h ↦ h, x, hx, rfl⟩)
  refine ⟨y, hy, fun G hg ↦ ?_⟩
  obtain ⟨_, _, _, _, he, rfl⟩ := h G hg
  exact he

/-- Extend far enough to read the code at an arbitrary prescribed level. -/
theorem longer (hs : s ∈ D.T) (hδ : δ ∈ aleph1In V) :
    ∃ r ∈ D.T, s ⊆ r ∧ ∃ t ∈ level D.T δ, t ⊆ r := by
  obtain ⟨r, hr, hd, hsr⟩ := D.souslin.2.2.2.2.1 s hs _
    (union_mem_of_isOrdinal isOrdinal_aleph1In (D.souslin.isOrdinal_dom hs) hδ)
    (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  obtain ⟨t, ht, he, htr⟩ := TreePoset.exists_restrict D.souslin hr hδ
    (by rw [hd]; exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
  exact ⟨r, hr, hsr, _, ZFSet.mem_sep.mpr ⟨ht, he⟩, htr⟩

end Reading

end TopologyByExample.Forcing.LevelSelection
