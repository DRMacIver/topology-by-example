/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Tagged
public import TopologyByExample.Theorems.HereditaryNss.AvoidPower
public import TopologyByExample.Theorems.HereditaryNss.Escape
import Mathlib.Data.Nat.Pairing

/-!
# Lifting independent elements with arbitrary central factors

Use a pairing of the natural numbers to impose each central factor at
arbitrarily large lengths of power control. Baire gives one more generator
each time.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

variable [T2Space G] [ConnectedSpace G] [LocallyCompactSpace G]

/-- Construct two subgroups missing the kernel that contain arbitrarily
long initial segments of paired generators with each prescribed ratio. -/
theorem pair_generators (K : Subgroup G) [K.Normal] (hk : IsCompact (K : Set G))
    (hs : Small (G ⧸ K)) (hn : K ≠ ⊤) (hc : K ≤ Subgroup.center G)
    {V : Set G} (hv : V ∈ 𝓝 1) (t : ℕ → G) (ht : ∀ i, t i ∈ K) :
    ∃ D E : Subgroup G, (∀ y ∈ D, y ∈ K → y = 1) ∧ (∀ y ∈ E, y ∈ K → y = 1) ∧
      ∀ i n : ℕ, ∃ x, (∀ m ≤ n + 1, x ^ m ∈ V) ∧ x ∈ D ∧ x * t i ∈ E := by
  have : IsClosed (K : Set G) := hk.isClosed
  obtain ⟨A, ha, hcon, hcomm, b, hb, hb'⟩ := escape K hk hs hn
  let : CommGroup A := by open scoped IsMulCommutative in infer_instance
  have : LocallyCompactSpace A := ha.locallyCompactSpace
  have hA : (A : Set G) ⊆ Subgroup.centralizer (A : Set G) := by
    intro x hx
    exact Subgroup.mem_centralizer_iff.mpr fun y hy ↦
      congrArg Subtype.val (mul_comm (⟨y, hy⟩ : A) ⟨x, hx⟩)
  let q := QuotientGroup.mk' K
  let f := q.comp A.subtype
  have hf : Continuous f := QuotientGroup.continuous_mk.comp continuous_subtypeVal
  have he : f ⟨b, hb⟩ ≠ 1 := fun h ↦ hb' ((QuotientGroup.eq_one_iff b).mp h)
  let P (n : ℕ) (x : G) := ∀ m ≤ (Nat.unpair n).2 + 1, x ^ m ∈ V
  have hchoose (n : ℕ) (S : Set (G ⧸ K)) (hS : S.Countable) :
      ∃ x ∈ (A : Set G), P n x ∧ ∀ k : ℤ, k ≠ 0 → q x ^ k ∉ S := by
    have hw : {x : A | P n x} ∈ 𝓝 1 := by
      let J := Fin ((Nat.unpair n).2 + 2)
      have H (j : J) : {x : A | (x : G) ^ j.val ∈ V} ∈ 𝓝 1 :=
        (continuous_subtypeVal.pow j.val).continuousAt.preimage_mem_nhds
          (by change V ∈ 𝓝 ((1 : G) ^ j.val); rwa [one_pow])
      exact mem_of_superset (iInter_mem.mpr H) fun x hx m hm ↦
        mem_iInter.mp hx ⟨m, Nat.lt_succ_of_le hm⟩
    obtain ⟨x, hx, hp⟩ := avoid_powers hs hf he hS hw
    exact ⟨x, x.property, hx, hp⟩
  obtain ⟨D, E, hd, he, hp⟩ := tagged q _ hA (fun n ↦ t (Nat.unpair n).1)
    (fun _ ↦ hc (ht _)) (fun _ ↦ (QuotientGroup.eq_one_iff _).mpr (ht _)) P hchoose
  refine ⟨D, E, fun y hy hy' ↦ hd y hy ((QuotientGroup.eq_one_iff _).mpr hy'),
    fun y hy hy' ↦ he y hy ((QuotientGroup.eq_one_iff _).mpr hy'), fun i n ↦ ?_⟩
  simpa only [P, Nat.unpair_pair] using hp (Nat.pair i n)

end TopologyByExample.HereditaryNss
