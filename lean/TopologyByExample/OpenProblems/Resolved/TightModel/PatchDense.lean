/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.PasteTest

/-!
# Centredness of the pasted test

On positive cones a failure of density would be a new obstruction.
On negative cones add the chosen obstruction to the finite family.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

variable {F H J C d e v w : ZFSet.{u}}

/-- Extend high enough to select a member of the deciding level. -/
theorem longer (hs : s ∈ D.T) (hδ : δ ∈ aleph1In V) :
    ∃ r ∈ D.T, s ⊆ r ∧ ∃ t ∈ level D.T δ, t ⊆ r := by
  obtain ⟨r, hr, hd, hsr⟩ := D.souslin.2.2.2.2.1 s hs _
    (union_mem_of_isOrdinal isOrdinal_aleph1In (D.souslin.isOrdinal_dom hs) hδ)
    (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  obtain ⟨t, ht, he, htr⟩ := TreePoset.exists_restrict D.souslin hr hδ
    (by rw [hd]; exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
  exact ⟨r, hr, hsr, _, ZFSet.mem_sep.mpr ⟨ht, he⟩, htr⟩

/-- Apply centredness with the bound on the finite family given by H itself. -/
theorem full_frequent (hw : W ∈ V) (hb : b ∈ V) (hh : D.Full W b H)
    (hj : J ∈ b3FinSubsetsIn V H) : D.Frequent W b J := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff hh.mem).mp hj
  exact hh.safe J ((mem_finSubsetsIn_iff (D.tests_mem hw hb)).mpr
    ⟨fun _ h ↦ hh.sub (hs h), hf⟩) hs

/-- Any finite part can be met together with the new requirement. -/
theorem patch_joint (hw : W ∈ V) (hb : b ∈ V) (hh : D.Full W b H)
    (hδ : δ ∈ aleph1In V) (hF : ZFSet.IsFunc (level D.T δ) (b3FinSubsetsIn V H) f)
    (hj : J ∈ b3FinSubsetsIn V H) (ht : t ∈ D.T) (hbt : b ⊆ t) :
    ∃ d ∈ D.T, t ⊆ d ∧ ∃ z ∈ D.tuples W, Passes J d z ∧ D.Patch W H A δ f d z := by
  obtain ⟨r, hr, htr, s, hs, hsr⟩ := D.longer ht hδ
  by_cases hp : D.Positive W H A s
  · have hn : ¬ D.Blocks W A r J := fun h ↦ hp _ hr hsr ⟨J, hj, h⟩
    unfold Blocks at hn
    push Not at hn
    obtain ⟨d, hd, hrd, z, hz, hjz, hh⟩ := hn
    exact ⟨d, hd, fun _ h ↦ hrd (htr h), z, hz, hjz, s, hs, fun _ h ↦ hrd (hsr h),
      fun _ ↦ hh, fun h ↦ (h hp).elim⟩
  obtain ⟨hj', hjf⟩ := (mem_finSubsetsIn_iff hh.mem).mp hj
  obtain ⟨hi, hif⟩ := (mem_finSubsetsIn_iff hh.mem).mp (apply_mem_codomain hF hs)
  have hu : J ∪ apply f s ∈ b3FinSubsetsIn V H := by
    refine (mem_finSubsetsIn_iff hh.mem).mpr ⟨fun _ h ↦ ?_,
      (hjf.union hif).subset fun _ h ↦ ZFSet.mem_union.mp h⟩
    exact (ZFSet.mem_union.mp h).elim (fun h ↦ hj' h) (fun h ↦ hi h)
  obtain ⟨d, hd, hrd, z, hz, h⟩ := D.full_frequent hw hb hh hu r hr fun _ h ↦ htr (hbt h)
  exact ⟨d, hd, fun _ h ↦ hrd (htr h), z, hz, fun _ h' ↦ h _ (ZFSet.mem_union.mpr (.inl h')),
    s, hs, fun _ h ↦ hrd (hsr h), fun h ↦ (hp h).elim,
    fun _ _ h' ↦ h _ (ZFSet.mem_union.mpr (.inr h'))⟩

/-- Maximality forces the pasted test into the family. -/
theorem patch_in (hw : W ∈ V) (hb : b ∈ V) (hh : D.Full W b H)
    (ha : A ∈ V) (hi : D.Increasing W b A) (hδ : δ ∈ aleph1In V)
    (hf : f ∈ V) (hF : ZFSet.IsFunc (level D.T δ) (b3FinSubsetsIn V H) f) :
    D.patch W H A δ f ∈ H := by
  have hm := D.patch_mem hw hh.mem ha hδ hf
  have ht := prod_mem D.tree (funsIn_mem hw D.names)
  apply hh.max
  · exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn ht).mpr
      ⟨hm, by unfold patch relation; exact ZFSet.sep_subset⟩,
      D.patch_up hh hi hF, D.patch_sealed hh hF⟩
  intro J hj hsub t ht hbt
  have hu : J ∩ H ∈ b3FinSubsetsIn V H := by
    have hfin := ((mem_finSubsetsIn_iff (D.tests_mem hw hb)).mp hj).2
    exact (mem_finSubsetsIn_iff hh.mem).mpr ⟨fun _ h ↦ (ZFSet.mem_inter.mp h).2,
      hfin.subset fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩
  obtain ⟨d, hd, htd, z, hz, hp, he⟩ := D.patch_joint (A := A) hw hb hh hδ hF hu ht hbt
  refine ⟨d, hd, htd, z, hz, fun F h ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp (hsub h) with rfl | hf'
  · exact mem_relation.mpr ⟨hd, hz, he⟩
  exact hp F (ZFSet.mem_inter.mpr ⟨h, hf'⟩)

end Chart

end TopologyByExample.Forcing.LevelSelection
