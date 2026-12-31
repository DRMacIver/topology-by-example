/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Moves

/-!
# Fusion on free strips

Once a strip is active, later assignments there can only give
high values on the ladder. The assignments already made have a
bound strictly below the height of the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open Filter PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}}
variable {Q X I K θ F H p U : ZFSet.{u}}

/-- Requirements on a fusion sequence, expressed using just its range. -/
structure Fusion (D : Edges.{u}) (V : Set ZFSet.{u}) [TransitiveModel V]
    (Q I K p U : ZFSet.{u}) : Prop where
  /-- The set of conditions is in the model. -/
  mem : U ∈ V
  /-- It is countable there. -/
  count : IsCountableIn V U
  /-- All its conditions belong to K. -/
  sub : U ⊆ Q ∩ K
  /-- It includes the starting condition. -/
  start : p ∈ U
  /-- Every two conditions have a common extension. -/
  directed : ∀ r ∈ U, ∀ s ∈ U, ∃ t ∈ U, r ⊆ t ∧ s ⊆ t
  /-- All dense requests in K are met. -/
  meets : ∀ A ∈ K, DenseFor Q A → ∃ q ∈ U, q ∈ A
  /-- Eventually all the assigned ladder values on a free strip are high. -/
  high : Model.height V K ∈ D.E → ∀ c ∈ I, c ∈ K → ∀ᶠ n in atTop,
    ∀ v ∈ ZFSet.omega, mark c (D.tip (Model.height V K) (zfNat n)) v ∈ ZFSet.sUnion U →
      D.cut (Model.height V K) (zfNat n) ∈ v

theorem FreeOn.fusion (h : FreeOn V Q X I) (hv : D.Valid V)
    (hf : Offers V Q F) (hh : Heights V Q X I F H)
    (hK : Model V θ K) (hF : F ∈ K) (hH : H ∈ K) (hQ : Q ∈ K)
    (hp : p ∈ Q ∩ K) : ∃ U, Fusion D V Q I K p U := by
  obtain ⟨U, hu, r, s, z, hur, hr, hr0, hm, hz⟩ := h.play hv hf hh hK hF hH hQ hp
  have hs : U ⊆ Q ∩ K := by
    intro q hq
    obtain ⟨n, rfl⟩ := (hur _).mp hq
    exact hr n
  have hrU (n) : r n ∈ U := (hur _).mpr ⟨n, rfl⟩
  have mono {i j : ℕ} (hij : i ≤ j) : r i ⊆ r j ∧ s i ⊆ s j := by
    induction j, hij using Nat.le_induction with
    | base => exact ⟨fun _ hx ↦ hx, fun _ hx ↦ hx⟩
    | succ j _ ih =>
      exact ⟨fun _ hx ↦ (hm j).1 (ih.1 hx), fun _ hx ↦ (hm j).2.1 (ih.2 hx)⟩
  refine ⟨U, hu, isCountableIn_of_subset hu hK.elem.1
      (fun _ hx ↦ (ZFSet.mem_inter.mp (hs hx)).2) hK.elem.2.1, hs, hr0 ▸ hrU 0, ?_, ?_, ?_⟩
  · intro a ha b hb
    obtain ⟨i, rfl⟩ := (hur _).mp ha
    obtain ⟨j, rfl⟩ := (hur _).mp hb
    exact ⟨_, hrU (max i j), (mono (le_max_left _ _)).1, (mono (le_max_right _ _)).1⟩
  · intro A hA hd
    obtain ⟨n, rfl⟩ := hz A hA
    exact ⟨_, hrU (n+1), (hm n).2.2.2.1 hd⟩
  intro he c hc hck
  obtain ⟨m, hmc⟩ := hz c hck
  have hcs : c ∈ s (m+1) := by
    have h' := (hm m).2.2.1
    rw [hmc] at h'
    exact h' hc
  obtain ⟨β, hb, hbelow⟩ := (hm m).2.2.2.2.1
  filter_upwards [hv.cofinal he hb] with i hi v hv hx
  obtain ⟨q, hq, hx⟩ := ZFSet.mem_sUnion.mp hx
  obtain ⟨n, rfl⟩ := (hur _).mp hq
  have aux (k : ℕ) (hk : m+1 ≤ k)
      (hval : mark c (D.tip (Model.height V K) (zfNat i)) v ∈ r k) :
      D.cut (Model.height V K) (zfNat i) ∈ v := by
    induction k, hk using Nat.le_induction with
    | base =>
      exact (ZFSet.mem_asymm hi
        (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hbelow hval)).1).2).elim
    | succ k hk ih =>
      exact ((hm k).2.2.2.2.2 he _ ((mono hk).2 hcs) _ (zfNat_mem_omega i) _ hv hval).elim ih id
  exact aux (max (m+1) n) (le_max_left _ _) ((mono (le_max_right _ _)).1 hx)

end TopologyByExample.Forcing.VariableLadders
