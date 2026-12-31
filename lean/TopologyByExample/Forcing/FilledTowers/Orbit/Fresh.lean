/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Changes
public import TopologyByExample.Forcing.FilledTowers.Orbit.Common
import TopologyByExample.Forcing.Model.Naturals

/-!
# A cofinite change avoiding a prescribed condition

Choose a finite initial segment of a block long enough to include every
early bit mentioned by the condition. Make it longer still so that the
last exception flag is fresh for every coding entry in the condition.
The change fixing that initial segment can be made on both sides of the
condition even at coding stages which distinguish the block.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open FSFrame

variable {O C E Y j a t r : ZFSet.{u}} {L : Layout.{u}}

private def flags (a : ZFSet.{u}) : Set ZFSet.{u} :=
  ⋃ x ∈ {x | x ∈ a}, {y | y ∈ pairFst x}

private theorem finite_flags (hc : Blocks O C) (hp : Part C Y a) : (flags a).Finite := by
  refine hp.2.biUnion fun x hx ↦ ?_
  obtain ⟨g, hg, i, -, rfl⟩ := ZFSet.mem_prod.mp (hp.1 hx)
  rw [pairFst_pair]
  exact (hc.mem.mp hg).2

private theorem fresh_of_notMem (ht : t ∉ flags a) : Fresh t a := by
  intro g i hp hg
  apply ht
  exact Set.mem_biUnion (x := ZFSet.pair g i) hp (by rwa [pairFst_pair])

/-- A block change with an unused flag and only finitely many exceptions. -/
theorem Table.exists_change (h : Table O C E) (hl : L.Valid O) (hj : j ∈ O)
    (hr : {β | β ∈ dom r}.Finite) (hm : ∀ β ∈ dom r, apply r β ∈ O) :
    ∃ g ∈ C, Only O j g ∅ ∧ (∀ β ∈ dom r, β ∉ changes O L.stage g) ∧
      (∃ k ∈ ZFSet.omega, ZFSet.pair j k ∈ g ∧ ∀ β ∈ dom r,
        Fresh (ZFSet.pair j k) (pos E (apply r β)) ∧ Fresh (ZFSet.pair j k) (neg E (apply r β))) ∧
      ∃ D : Set ZFSet.{u}, D.Finite ∧ ∀ n ∈ ZFSet.omega,
        apply L.stage (ZFSet.pair j n) ∉ D → Toggle g j n := by
  let U := ⋃ β ∈ {β | β ∈ dom r}, flags (pos E (apply r β)) ∪ flags (neg E (apply r β))
  have hu : U.Finite := hr.biUnion fun _ hb ↦
    (finite_flags h.blocks (h.left _ (hm _ hb))).union
      (finite_flags h.blocks (h.right _ (hm _ hb)))
  let d (n : ℕ) := apply L.stage (ZFSet.pair j (zfNat n))
  let t (n : ℕ) := ZFSet.pair j (zfNat (n + 1))
  have hv n := ZFSet.pair_mem_prod.mpr ⟨hj, zfNat_mem_omega n⟩
  have hd : Function.Injective d := fun m n e ↦
    zfNat_injective (ZFSet.pair_inj.mp (hl.stage.apply_inj (hv m) (hv n) e)).2
  have ht : Function.Injective t := fun _ _ e ↦
    Nat.succ.inj (zfNat_injective (ZFSet.pair_inj.mp e).2)
  obtain ⟨k, hk⟩ := ((hr.preimage hd.injOn).union (hu.preimage ht.injOn)).bddAbove
  let g := ZFSet.prod {j} (zfNat (k + 3))
  have h0 : ZFSet.pair j ∅ ∈ g :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, zfNat_mem_iff.mpr (Nat.zero_lt_succ _)⟩
  have he (n : ℕ) : ZFSet.pair j (insert (zfNat n) (zfNat n)) ∈ g ↔ n ≤ k + 1 := by
    change ZFSet.pair j (zfNat (n + 1)) ∈ g ↔ _
    rw [ZFSet.pair_mem_prod, and_iff_right (ZFSet.mem_singleton.mpr rfl), zfNat_mem_iff]
    omega
  have only : Only O j g ∅ := by
    intro i _ hi n _
    simp only [g, ZFSet.pair_mem_prod, ZFSet.mem_singleton, hi, false_and, ZFSet.notMem_empty]
  refine ⟨g, h.blocks.mem.mpr ⟨?_, ?_⟩, only, ?_,
    ⟨_, zfNat_mem_omega (k + 2), (he (k + 1)).mpr le_rfl, ?_⟩,
    _, (finite_zfNat (k + 2)).image (fun n ↦ apply L.stage (ZFSet.pair j n)), ?_⟩
  · intro x hx
    obtain ⟨i, hi, n, hn, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain rfl := ZFSet.mem_singleton.mp hi
    exact ZFSet.pair_mem_prod.mpr ⟨hj, isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hn⟩
  · refine ((finite_zfNat (k + 3)).image (ZFSet.pair j)).subset fun x hx ↦ ?_
    obtain ⟨i, hi, n, hn, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain rfl := ZFSet.mem_singleton.mp hi
    exact ⟨n, hn, rfl⟩
  · intro β hβ e
    obtain ⟨-, i, hi, n, hn, rfl, ht⟩ := ZFSet.mem_sep.mp e
    by_cases hij : i = j
    · subst i
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have hle : n ≤ k := hk (Or.inl hβ)
      exact ht (iff_of_true h0 ((he n).mpr (Nat.le_succ_of_le hle)))
    exact toggle_empty (((only _ hi hij).toggle hn).mp ht)
  · intro β hβ
    have hnot : t (k + 1) ∉ flags (pos E (apply r β)) ∪ flags (neg E (apply r β)) :=
      fun hx ↦ Nat.not_succ_le_self k (hk (Or.inr (Set.mem_biUnion (x := β) hβ hx)))
    exact ⟨fresh_of_notMem fun hx ↦ hnot (.inl hx), fresh_of_notMem fun hx ↦ hnot (.inr hx)⟩
  intro n hn hd ht
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact hd ⟨zfNat n, zfNat_mem_iff.mpr (Nat.lt_succ_of_le ((he n).mp (ht.mp h0))), rfl⟩

end TopologyByExample.Forcing.MixedTower.Orbit
