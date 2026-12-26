/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Jobs

/-!
# Protecting each entry through countably many tests

One may have to inspect a promise on every node at a countable height.
Each inspection shrinks only the bound on future entries. The tests at
the limit may allow an extra prescribed positive entry.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S : System V}
  {θ K L h U p q a b t w : ZFSet.{u}}
  {W : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Every inspection of each entry is protected by a bound containing
the final union. -/
def Guarded (U W : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (z : ZFSet.{u}) : Prop :=
  ∀ x ∈ z, ∀ i ∈ W, ∃ b ∈ U, z ⊆ b ∧ R x i b

/-- The conditions for protecting one inspection at a time. -/
structure Guards (S : System V) (K h U W : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The set of inspections per entry. -/
  mem : W ∈ V
  /-- The family per entry is countable. -/
  count : IsCountableIn V W
  /-- There is at least one inspection. -/
  start : ∃ i, i ∈ W
  /-- R x i b protects inspection i of x under bound b. -/
  formula : Definable3 V R
  /-- One can protect an inspection without changing the condition. -/
  shrink : ∀ p ∈ side S K, ∀ a ∈ U, both h p ⊆ a → ∀ x ∈ both h p, ∀ i ∈ W,
    ∃ b ∈ U, b ⊆ a ∧ both h p ⊆ b ∧ R x i b

namespace Frame

variable (B : Frame S θ K L h U)

include B

/-- All the inspections can be scheduled, including those of the
isomorphic copies of promises. -/
theorem protect (G : Guards S K h U W R) :
    Achievable S K h U (Guarded U W R) := by
  let D := K ∪ L
  have hk := B.iso.left
  have hl := B.iso.right
  have hd : D ∈ V := union_mem hk.1 hl.1
  have hc := isCountableIn_union hk.1 hl.1 hk.2.1 hl.2.1
  have hw := G.mem
  have hL := hl.1
  have hh := B.iso.map_mem
  have he : Definable2 V (Entry L h) := by unfold Entry; zfdef
  have heq {x p} (hp : p ∈ side S K) : Entry L h x p ↔ x ∈ both h p := by
    have hm := (ZFSet.mem_inter.mp hp).1
    rw [both, ZFSet.mem_union]
    refine or_congr Iff.rfl ⟨?_, fun ht ↦ ⟨_, B.iso.image hm, B.iso.pair_mem hm, ht⟩⟩
    rintro ⟨y, -, hy, hx⟩
    rwa [(B.iso.pair_mem_iff.mp hy).2]
  let F (j p a : ZFSet.{u}) := ∃ x ∈ D, ∃ i ∈ W,
    j = ZFSet.pair x i ∧ (Entry L h x p → R x i a)
  obtain ⟨i, hi⟩ := G.start
  have hD : S.poset.P ∈ D := ZFSet.mem_union.mpr (.inl B.left)
  refine ⟨ZFSet.prod D W, F, ⟨prod_mem hd hw, isCountableIn_prod hd hw hc G.count,
    ⟨_, ZFSet.pair_mem_prod.mpr ⟨hD, hi⟩⟩, ?_, ?_⟩, ?_⟩
  · unfold F
    zfdef [he, G.formula]
  · intro j hj p hp a ha hs
    obtain ⟨x, hx, k, hk, rfl⟩ := ZFSet.mem_prod.mp hj
    by_cases ht : x ∈ both h p
    · obtain ⟨b, hb, hba, hpb, hr⟩ := G.shrink p hp a ha hs x ht k hk
      exact ⟨p, hp, b, hb, hpb, fun _ h ↦ h, hba, x, hx, k, hk, rfl, fun _ ↦ hr⟩
    exact ⟨p, hp, a, ha, hs, fun _ h ↦ h, fun _ h ↦ h, x, hx, k, hk, rfl,
      fun h ↦ (ht ((heq hp).mp h)).elim⟩
  intro z hz x hx j hj
  obtain ⟨p, hp, -, -, -, -, hs, -⟩ := hz _ (ZFSet.pair_mem_prod.mpr ⟨hD, hi⟩) x
  have hxD : x ∈ D := B.within hp (hs hx)
  obtain ⟨q, hq, b, hb, -, hzb, ht, y, -, k, -, hy, hr⟩ :=
    hz _ (ZFSet.pair_mem_prod.mpr ⟨hxD, hj⟩) x
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hy
  exact ⟨_, hb, hzb, hr ((heq hq).mpr (ht hx))⟩

/-- Ordinary dense-set tasks. -/
theorem dense
    (he : ∀ p ∈ side S K, ∀ a ∈ U, both h p ⊆ a → ∀ D ∈ K, D ⊆ S.poset.P →
      S.poset.IsDense D → ∃ q ∈ side S K, p ⊆ q ∧ both h q ⊆ a ∧ q ∈ D) :
    Achievable S K h U (fun z ↦ ∀ D ∈ K, D ⊆ S.poset.P → S.poset.IsDense D →
      Attains S K h U z (fun p _ ↦ p ∈ D)) := by
  have hk := B.iso.left
  have hs := S.poset.P_mem
  have hd : Definable1 V S.poset.IsDense := by
    unfold ForcingPoset.IsDense
    zfdef [definable_le S.poset]
  refine ⟨K, fun i p _ ↦ Meet S K i p, ⟨hk.1, hk.2.1, ⟨_, B.left⟩, ?_, ?_⟩, ?_⟩
  · have hm := hk.1
    unfold Meet
    zfdef [hd]
  · intro i hi p hp a ha hs
    by_cases ht : i ⊆ S.poset.P ∧ S.poset.IsDense i
    · obtain ⟨q, hq, hu, hv, hw⟩ := he p hp a ha hs i hi ht.1 ht.2
      exact ⟨q, hq, a, ha, hv, hu, fun _ h ↦ h, fun _ _ _ ↦ hw⟩
    exact ⟨p, hp, a, ha, hs, fun _ h ↦ h, fun _ h ↦ h, fun _ h₁ h₂ ↦ (ht ⟨h₁, h₂⟩).elim⟩
  intro z hz D hd hs hden x
  obtain ⟨p, hp, a, ha, hu, hv, hw, hm⟩ := hz D hd x
  exact ⟨p, hp, a, ha, hu, hv, hw, hm hd hs hden⟩

end Frame

end TopologyByExample.Forcing.TreePromises
