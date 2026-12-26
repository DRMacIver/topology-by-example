/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Twins.Move
public import TopologyByExample.Forcing.Capture.Mixed.Masters.Single

/-!
# Simultaneous runs in two isomorphic models

Pull back the product and reservation duties of the second model.
Fusion with both schedules gives corresponding traces in the two
models, each admitting a union condition.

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

variable {K₁ K₂ N N' Q Q₁ Q₂ : ZFSet.{u}}

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- All requirements for one model as a single schedule. -/
theorem Sound.schedule (hs : Sound P A) (hf : Quiet P) (hk : Model M.carrier θ K)
    (hp : Parameters P A K) :
    ∃ D, Schedule M.carrier (conditions P A ∩ K) (branches M.carrier A K) D ∧
      ∀ ⦃p Q⦄, Run M.carrier (conditions P A ∩ K) (branches M.carrier A K) D p ∅ Q →
        Single P hs.mem K p ∅ Q := by
  have hpool := pool P hs.mem hk
  have hx := branches_mem hs.mem hk
  obtain ⟨D, hd, hD⟩ := product_schedule hs hf hk hp hx fun _ hb ↦
    paths_of_branches hs.mem hk hb
  obtain ⟨U, hu⟩ := hpool.offers hs hf
  obtain ⟨E, he, hE⟩ := hu.book hpool hx (canopy_sub hk)
  refine ⟨_, hd.union he, fun p Q hQ ↦ ?_⟩
  have hd' := hD (hQ.restrict fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  have he' := hE (hQ.restrict fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
  have hr := hu.realize hpool (hQ.series hpool) hQ.sub he'
  have hs' : Q ⊆ K := fun _ h ↦ (ZFSet.mem_inter.mp (hQ.sub h)).2
  exact ⟨hr, hQ.start, hs', hQ.protects, hd'.full hk hp.order hs', hd'⟩

/-- A single fusion gives two generic series corresponding along the isomorphism. -/
theorem Twin.runs (J₀ : Twin P A θ K₁ K₂ h) (hs : Sound P A) (hf : Quiet P)
    (hp : p ∈ conditions P A) (hk : p ∈ K₁) :
    ∃ Q₁ Q₂, Mirrors h Q₁ Q₂ ∧ Single P hs.mem K₁ p ∅ Q₁ ∧
      Single P hs.mem K₂ (apply h p) ∅ Q₂ := by
  have hpar := parameters J₀.model₁ hp hk
  have hpar' := parameters J₀.model₂ ((J₀.condition hk).mpr hp) (J₀.image hk)
  obtain ⟨D, hd, hD⟩ := hs.schedule hf J₀.model₁ hpar
  obtain ⟨E, he, hE⟩ := hs.schedule hf J₀.model₂ hpar'
  obtain ⟨F, hf', hF⟩ := J₀.bridge.pull he
  have hx := J₀.bridge.source
  obtain ⟨Q₁, hQ⟩ := (hd.union hf').run J₀.bridge.left hx (ZFSet.mem_inter.mpr ⟨hp, hk⟩)
    ((mem_finSubsetsIn_iff hx).mpr ⟨ZFSet.empty_subset _, by simp⟩) (clear_empty hp)
  obtain ⟨Q₂, hm, hQ'⟩ := hF (hQ.restrict fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
  exact ⟨_, _, hm, hD (hQ.restrict fun _ h ↦ ZFSet.mem_union.mpr (.inl h)), hE hQ'⟩

end TopologyByExample.Forcing.CaptureMarks
