/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Iterand
public import TopologyByExample.Forcing.LadderRows.OffIteration
public import TopologyByExample.Forcing.LadderRows.Pic
public import TopologyByExample.Forcing.ProperIteration.Alternate
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep

/-!
# Properties of the iterand uniformising a ladder system

For a ladder system of the ground model, the iterand is totally proper in every extension of the
ground model and satisfies the isomorphism condition for submodels whose height is a countable
ordinal of the ground model outside `E`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel PPointLimit ProperIteration RowHitting

section Model

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N] {E L w p : ZFSet.{u}}

/-- Ladder systems persist in larger models with the same `ω₁`. -/
theorem System.up (S : System V E L) (hVN : V ⊆ N) (h1 : aleph1In N = aleph1In V) :
    System N E L :=
  { S with
    index_mem := hVN S.index_mem
    ladder_mem := hVN S.ladder_mem
    sub := h1 ▸ S.sub }

private theorem eq_empty (hw : w ≠ aleph1In V) (hp : p ∈ conds V (param w E L)) : p = ∅ := by
  rcases (mem_conds.mp hp).2 with h | ⟨-, ⟨_, _, h, -⟩, -⟩
  exacts [h, (hw (ZFSet.pair_inj.mp h).1).elim]

private theorem empty_mem_dense (hw : w ≠ aleph1In V) {D : ZFSet.{u}}
    (hs : D ⊆ conds V (param w E L)) (hd : (ladderPoset V (param w E L)).IsDense D) : ∅ ∈ D := by
  obtain ⟨d, hd, -⟩ := hd ∅ empty_mem_conds
  exact eq_empty hw (hs hd) ▸ hd

/-- The poset for a ladder system of a smaller model is totally proper. -/
theorem System.totallyProper (S : System V E L) (hVN : V ⊆ N) :
    TotallyProper N (ladderPoset N (param (aleph1In V) E L)) := by
  intro θ hθ hr h1 _ K hK hP _ p hp hpK
  by_cases he : aleph1In N = aleph1In V
  · rw [← he] at hP hp ⊢
    exact (S.up hVN he).exists_lower ⟨hθ, hr, h1, hK⟩ hP hp hpK
  · have he := Ne.symm he
    obtain rfl := eq_empty he hp
    exact ⟨∅, (ladderPoset N _).le_refl _ hp, fun D _ hs hd ↦
      ⟨∅, empty_mem_dense he hs hd, hpK, (ladderPoset N _).le_refl _ hp⟩⟩

/-- The isomorphism condition for the poset of a ladder system of a smaller model. -/
theorem System.isPicOff (S : System V E L) (hVN : V ⊆ N) {T x : ZFSet.{u}}
    (hT : ∀ δ ∈ T, δ ∉ E) :
    IsPicOff N (aleph1In V \ T) x (ladderPoset N (param (aleph1In V) E L)) := by
  intro θ K₁ K₂ h H _ _ hδ
  by_cases he : aleph1In N = aleph1In V
  · rw [← he] at hδ ⊢
    refine (S.up hVN he).picFor H fun hE ↦ ?_
    exact hδ (ZFSet.mem_sdiff.mpr ⟨H.model₁.height_mem, fun h ↦ hT _ h hE⟩)
  · have he := Ne.symm he
    intro _ hP hL hhP hhL p hp hpK
    have hr := (ladderPoset N (param (aleph1In V) E L)).le_refl _ hp
    obtain rfl := eq_empty he hp
    have hF (D) (_ : D ∈ K₁) (hs : D ⊆ (ladderPoset N (param (aleph1In V) E L)).P)
        (hd : (ladderPoset N (param (aleph1In V) E L)).IsDense D) :
        ∃ p ∈ ({∅} : Set ZFSet.{u}), p ∈ D ∧ p ∈ K₁ := ⟨∅, rfl, empty_mem_dense he hs hd, hpK⟩
    have h0 : apply h (∅ : ZFSet.{u}) = ∅ := H.fix hpK
      (empty_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In omega_mem_aleph1In)
    refine ⟨∅, hr, generic_of_filter hp hF ?_, moves_of_filter H hP hL hhL hF ?_ ?_⟩
    · rintro _ rfl; exact hr
    · rintro _ rfl; exact hr
    · rintro _ rfl; rw [h0]; exact hr

end Model

section Iterand

variable {M : CTM.{u}} {κ E L : ZFSet.{u}} (S : System M.carrier E L) (hκ : κ ∈ M.carrier)
  (ho : ZFSet.IsOrdinal κ)

/-- The iteration of the poset for a ladder system. -/
noncomputable abbrev System.spec : CSIterSpec M κ :=
  iterSpec M hκ ho S.param_mem ⟨E, L, rfl⟩

/-- In every extension the iterand is the poset for the ladder system. -/
theorem System.supplies {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ N : CTM.{u}, M.carrier ⊆ N.carrier →
      Φ N (ladderPoset N.carrier (param (aleph1In M.carrier) E L))) :
    Supplies (S.spec hκ ho) Φ := fun β _ P hP Q h₁ h₂ h₃ K hK ↦ by
  rw [eval_eq_ladderPoset hP S.param_mem ⟨E, L, rfl⟩ Q h₁ h₂ h₃ hK]
  exact h _ (subset_genericExtension _ hK.one_mem)

/-- The iterand is totally proper. -/
theorem System.supplies_totallyProper :
    Supplies (S.spec hκ ho) fun N Q ↦ TotallyProper N.carrier Q :=
  S.supplies hκ ho fun _ h ↦ S.totallyProper h

/-- The iterand satisfies the isomorphism condition at heights outside `E`. -/
theorem System.supplies_isPicOff {T : ZFSet.{u}} (hT : ∀ δ ∈ T, δ ∉ E) (x : ZFSet.{u}) :
    Supplies (S.spec hκ ho) fun N Q ↦
      IsPicOff N.carrier (aleph1In M.carrier \ T) x Q :=
  S.supplies hκ ho fun _ h ↦ S.isPicOff h hT

end Iterand

end TopologyByExample.Forcing.LadderPoset
