/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Lift.Through

/-!
# The tagged two-step presentation in a countable model

The ordinary pairs are recovered by untagging. The parameters of
a model needed to work with this presentation are just the label,
the set of conditions and the comparison relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLift

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureStages

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier} {R : ForcedPosetData M P}
  {A B C D E F H I K L N Q T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}
  {Tg : Tags P (target R) i (first R)}

/-- A tagged pair represents a condition exactly when the pair is valid. -/
theorem tagged_iff (t : Presented R i) :
    ZFSet.pair i x ∈ t.poset.P ↔ x ∈ twoStepP M P R := by
  refine ⟨fun h ↦ ?_, t.tag⟩
  obtain ⟨a, ha, he⟩ := (Tags.mem_adjoin.mp h).resolve_left (t.fresh x)
  exact (ZFSet.pair_inj.mp he).2.symm ▸ ha

/-- A model containing the parameters of a tagged order. -/
structure Tagged (t : Presented R i) (θ K : ZFSet.{u}) : Prop where
  model : Model M.carrier θ K
  label : i ∈ K
  points : t.poset.P ∈ K
  relation : t.poset.le ∈ K

/-- The second coordinate of a pair in a set lies in its double union. -/
theorem second (h : ZFSet.pair a b ∈ A) : b ∈ ZFSet.sUnion (ZFSet.sUnion A) :=
  ZFSet.mem_sUnion.mpr ⟨{a, b}, ZFSet.mem_sUnion.mpr ⟨_, h, ZFSet.mem_pair.mpr
    (.inr rfl)⟩, ZFSet.mem_pair.mpr (.inr rfl)⟩

namespace Tagged

variable {t₀ : Presented R i} (h : Tagged t₀ θ K)
include h

/-- The set of ordinary pairs can be read off the tagged points. -/
theorem pairs : twoStepP M P R ∈ K := by
  have hs := h.model.sUnion_mem (h.model.sUnion_mem h.points)
  have he : ZFSet.sep (fun x ↦ ZFSet.pair i x ∈ t₀.poset.P)
      (ZFSet.sUnion (ZFSet.sUnion t₀.poset.P)) ∈ K :=
    h.model.sep hs (PureDelta0.pair_mem 1 0 2) [i, t₀.poset.P]
      (by simp [h.label, h.points]) fun _ _ ↦ Iff.rfl
  convert he using 1
  ext x
  rw [ZFSet.mem_sep, ← tagged_iff t₀]
  exact ⟨fun h ↦ ⟨second h, h⟩, And.right⟩

/-- Each condition in the model is refined by a tagged pair in the
model whose first component is a weakening of the given condition. -/
theorem anchor (hp : p ∈ t₀.poset.P) (hk : p ∈ K) :
    ∃ d ∈ K, ∃ σ ∈ K, ZFSet.pair d σ ∈ twoStepP M P R ∧ t₀.poset.Le p d ∧
      t₀.poset.Le (ZFSet.pair i (ZFSet.pair d σ)) p := by
  rcases Tags.mem_adjoin.mp hp with h' | ⟨a, ha, rfl⟩
  · have hs := h.model.sUnion_mem (h.model.sUnion_mem h.pairs)
    obtain ⟨σ, hσ, -, hh⟩ := h.model.witness hs (P := fun σ ↦
      ZFSet.pair p σ ∈ twoStepP M P R) (PureDelta0.pair_mem 1 0 2) [p, twoStepP M P R]
      (by simp [hk, h.pairs]) (fun _ _ ↦ Iff.rfl)
      ⟨_, second (pair_one_mem_twoStepP h'), pair_one_mem_twoStepP h'⟩
    exact ⟨_, hk, _, hσ, hh, .refl hp, tag_below t₀ hh⟩
  obtain ⟨d, -, σ, -, rfl⟩ := ZFSet.mem_prod.mp
    (ZFSet.sep_subset (show a ∈ twoStepP M P R from ha))
  obtain ⟨hd, hσ⟩ := h.model.unpair (h.model.unpair hk).2
  exact ⟨_, hd, _, hσ, ha, tag_below t₀ ha, .refl hp⟩

end Tagged

end TopologyByExample.Forcing.CaptureLift
