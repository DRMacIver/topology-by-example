/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Model

/-!
# Room at and above the model height

Reflect the common level of free witnesses and the finite sets of
roots. The tuples made available at a higher level use only trees
in the submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- A bounded formula for membership in a promise. -/
theorem pure_gives (Z p α s : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Gives (ρ Z) (ρ p) (ρ α) (ρ s) :=
  (PureDelta0.bex_pair_mem Z ((PureDelta0.eq 1 (p + 2)).and
    (PureDelta0.isPair (α + 2) (s + 2) 0))).of_iff fun ρ ↦ by
      change (∃ x y, ZFSet.pair x y ∈ ρ Z ∧ x = ρ p ∧ y = ZFSet.pair (ρ α) (ρ s)) ↔ _
      exact ⟨fun ⟨_, _, h, rfl, rfl⟩ ↦ h, fun h ↦ ⟨_, _, h, rfl, rfl⟩⟩

/-- The finite roots in the model ensure the same for every tree label. -/
theorem Promise.model (h : Promise P A Z) (hk : Model V θ K) (hP : Parameters P A K)
    (hz : Z ∈ K) (he : Gives Z p δ s) (hn : ZFSet.pair T x ∈ s) : T ∈ K := by
  have hr : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ p ∈ ρ 1, ∀ α ∈ ρ 2, ∀ t ∈ ρ 3,
      Gives (ρ 4) p α t → Above t (ρ 0)) :=
    .ball 1 (.ball 3 (.ball 5 ((pure_gives 7 2 1 0).imp (pureDelta0_above 0 3))))
  obtain ⟨r, hr', -, hh'⟩ := h.roots
  obtain ⟨r, hrk, hrf, hh⟩ := hk.witness hP.finite
    (P := fun r ↦ ∀ p ∈ P.P, ∀ α ∈ aleph1In V, ∀ t ∈ fins V,
      Gives Z p α t → Above t r) hr [P.P, aleph1In V, fins V, Z]
    (by simp [hP.order, hk.aleph1 hz, hP.finite, hz]) (fun _ _ ↦ Iff.rfl) ⟨r, hr', hh'⟩
  obtain ⟨hp, hδ, hs⟩ := h.parts he
  obtain ⟨c, hc, hle⟩ := hh _ hp _ hδ _ hs he _ hn
  obtain ⟨S, y, rfl, _, _, eq, rfl, -⟩ := hle
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
  exact (hk.unpair (fins_subset hk hrk hrf hc)).1

/-- The full requirements for room hold below the model height. -/
theorem Condition.model_room (h : Condition P A a F) (hk : Model V θ K)
    (hp : pack P A a F ∈ K) :
    ∃ α ∈ Model.height V K, Bound a α ∧ ∀ Z ∈ F, Room P Z a α := by
  have ht := hk.unpair (hk.unpair hp).1
  have hP := hk.unpair ht.1
  have hf := (hk.unpair ht.2).2
  have hpair := hk.unpair (hk.unpair hp).2
  have hr : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Bound (ρ 1) (ρ 0) ∧
      ∀ Z ∈ ρ 2, ∀ p ∈ ρ 3, ∃ q ∈ ρ 3, ZFSet.pair q p ∈ ρ 4 ∧
        ∃ s ∈ ρ 5, Gives Z q (ρ 0) s ∧ Free s (ρ 1)) :=
    (pure_bound 1 0).and (.ball 2 (.ball 4 (.bex 5 ((PureDelta0.pair_mem 0 1 7).and
      (.bex 8 ((pure_gives 3 1 4 0).and (pureDelta0_free 0 5)))))))
  obtain ⟨α, hα, hα', hh⟩ := hk.witness (hk.aleph1 hp)
    (P := fun α ↦ Bound a α ∧ ∀ Z ∈ F, Room P Z a α) hr [a, F, P.P, P.le, fins V]
    (by simp [hpair.1, hpair.2, hP.1, hP.2, hf]) (fun _ _ ↦ Iff.rfl) h.room
  exact ⟨α, mem_height hα hα', hh⟩

/-- All model conditions have room at any countable ceiling above the height. -/
theorem Condition.ceiling (h : Condition P A a F) (hk : Model V θ K)
    (hp : pack P A a F ∈ K) (hδ : δ ∈ aleph1In V) (hle : Model.height V K ⊆ δ) :
    Bound a δ ∧ ∀ Z ∈ F, Room P Z a δ := by
  obtain ⟨α, hα, hb, hh⟩ := h.model_room hk hp
  have hα' := (isOrdinal_aleph1In.mem hδ).isTransitive _ (hle hα)
  exact ⟨hb.raise hα', fun Z hz ↦ (hh Z hz).raise (h.promise hz) hb hδ hα'⟩

end TopologyByExample.Forcing.CaptureMarks
