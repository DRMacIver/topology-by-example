/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Masters.Reflection
public import TopologyByExample.Forcing.Capture.Mixed.Twins.Agreement

/-!
# The common lower bound aligns traces

Every common extension of a model condition and the lower bound
also extends the image condition. This holds in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open ProperIteration

variable {p' : ZFSet.{u}}

variable {K₁ K₂ N N' Q Q₁ Q₂ : ZFSet.{u}}

private def Relation (L C : ZFSet.{u}) :=
  (∀ z ∈ L, ∃ p ∈ C, ∃ q ∈ C, z = ZFSet.pair p q ∧ Further p q) ∧
    ∀ p ∈ C, ∀ q ∈ C, Further p q → ZFSet.pair p q ∈ L

private theorem relation_iff {ha : A ∈ V} :
    Relation L (conditions P A) ↔ L = (poset P ha).le := by
  constructor
  · intro h
    ext z
    exact ⟨fun hz ↦ ZFSet.mem_pairSep.mpr (h.1 _ hz), fun hz ↦ by
      obtain ⟨p, hp, q, hq, rfl, hh⟩ := ZFSet.mem_pairSep.mp hz
      exact h.2 _ hp _ hq hh⟩
  rintro rfl
  exact ⟨fun _ h ↦ ZFSet.mem_pairSep.mp h, fun _ hp _ hq hh ↦ pair_mem_sep.mpr ⟨hp, hq, hh⟩⟩

/-- An isomorphism fixing the order domain fixes the relation. -/
theorem Twin.fixed_rel (J₀ : Twin P A θ K₁ K₂ h) :
    apply h (poset P J₀.family).le = (poset P J₀.family).le := by
  have hl := relation_mem J₀.model₁ J₀.family J₀.cond
  have hr : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Relation (ρ 0) (ρ 1) :=
    ((PureDelta0.ball 0 (.bex 2 (.bex 3 ((PureDelta0.isPair 1 0 2).and
      (pure_further 1 0))))).and (.ball 1 (.ball 2
        ((pure_further 1 0).imp (PureDelta0.pair_mem 1 0 2))))).of_iff fun _ ↦ Iff.rfl
  have he := J₀.transfer_list hr [(poset P J₀.family).le, conditions P A]
    (by simp [hl, J₀.cond]) hl
  simp only [List.map_cons, List.map_nil, J₀.fixed] at he
  exact relation_iff.mp (he.mp (relation_iff.mpr rfl))

/-- A lower bound of corresponding series moves the generic trace. -/
theorem Twin.moves (J₀ : Twin P A θ K₁ K₂ h) (hm : Mirrors h Q₁ Q₂)
    (h₁ : Single P J₀.family K₁ p ∅ Q₁) (h₂ : Single P J₀.family K₂ p' ∅ Q₂)
    (hq : (poset P J₀.family).Le q (limit P A Q₁))
    (hq' : (poset P J₀.family).Le q (limit P A Q₂)) :
    Moves (poset P J₀.family) K₁ h q := by
  refine moves_of_filter (F := {x | x ∈ Q₁}) J₀.toIsoPair J₀.cond
    (relation_mem J₀.model₁ J₀.family J₀.cond) J₀.fixed_rel ?_ (fun _ h ↦
      hq.trans (h₁.below h)) (fun x hx ↦ hq'.trans (h₂.below ((hm _).mpr ⟨x, hx, rfl⟩)))
  intro D hd hs hd'
  obtain ⟨x, hx, hk, h⟩ := h₁.full _ hd hs hd'
  exact ⟨x, h, hx, hk⟩

/-- Every stronger condition makes identical decisions on the two traces. -/
theorem Twin.align (J₀ : Twin P A θ K₁ K₂ h) (hm : Mirrors h Q₁ Q₂)
    (h₁ : Single P J₀.family K₁ p ∅ Q₁) (h₂ : Single P J₀.family K₂ p' ∅ Q₂)
    (hq : (poset P J₀.family).Le q (limit P A Q₁))
    (hq' : (poset P J₀.family).Le q (limit P A Q₂))
    (ha : a ∈ K₁) (hc : a ∈ conditions P A) (hr : (poset P J₀.family).Le r q) :
    (poset P J₀.family).Le r a ↔ (poset P J₀.family).Le r (apply h a) := by
  obtain ⟨i, I, hi⟩ := J₀.inverse
  have hm' := hm.inverse h₁.model hi
  refine ⟨J₀.moves hm h₁ h₂ hq hq' a ha hc r hr, fun h ↦ ?_⟩
  have he := I.moves hm' h₂ h₁ hq' hq _ (J₀.image ha) ((J₀.condition ha).mpr hc) _ hr h
  rwa [hi a ha] at he

end TopologyByExample.Forcing.CaptureMarks
