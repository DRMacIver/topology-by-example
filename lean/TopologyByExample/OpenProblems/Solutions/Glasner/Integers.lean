/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.FilterBasis
public import TopologyByExample.OpenProblems.Solutions.Glasner.Bohr
public import TopologyByExample.OpenProblems.Solutions.Glasner.Dynamics
public import TopologyByExample.OpenProblems.Solutions.Glasner.Reverse

/-!
# Integer sets witnessing failure of extreme amenability

Pull back a sequence of symmetric neighborhoods by the powers of a generator.
They can be chosen to exclude each nonzero exponent in turn. If a syndetic
difference set misses an open set, we can also arrange that a translate of
the first neighborhood misses that difference set.

Conversely these sets give a Hausdorff group topology on the integers. The
requirement that all their translates meet every Bohr neighborhood of zero
forces all continuous characters to be trivial.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology Filter TopologyByExample.OpenProblems.Opit2Ch38To55
open scoped Pointwise

namespace TopologyByExample.Glasner

/-- A countable neighborhood basis at zero for a Hausdorff group topology on the integers,
with every translate of each member meeting every Bohr neighborhood of zero. -/
structure IntegerBasis (U : ℕ → Set ℤ) : Prop where
  /-- Each set contains zero. -/
  zero : ∀ n, 0 ∈ U n
  /-- Each set is symmetric. -/
  neg : ∀ n x, x ∈ U n → -x ∈ U n
  /-- The sum of two elements lies in the preceding set. -/
  add : ∀ n x y, x ∈ U (n + 1) → y ∈ U (n + 1) → x + y ∈ U n
  /-- The intersection contains no nonzero integer. -/
  separates : ∀ x : ℤ, x ≠ 0 → ∃ n, x ∉ U n
  /-- The sets meet every translate of every Bohr neighborhood. -/
  meets : ∀ n d, ∀ D ∈ @nhds ℤ (addBohrTopology ℤ) 0, ∃ k ∈ D, k - d ∈ U n

/-- A syndetic set whose differences miss a translate of the first basis neighborhood. -/
def IntegerWitness : Prop :=
  ∃ (U : ℕ → Set ℤ) (S : Set ℤ) (d : ℤ), IntegerBasis U ∧
    (∃ F : Finset ℤ, ∀ n : ℤ, ∃ f ∈ F, n - f ∈ S) ∧
    ∀ x ∈ S, ∀ y ∈ S, x - y - d ∉ U 0

variable {G : Type} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]

private theorem injective_powers (a : G) (ha : Dense {g : G | ∃ k : ℤ, g = a ^ k})
    (hc : ∀ χ : G →* Circle, Continuous χ → ∀ g : G, χ g = 1)
    (hn : ¬ IsExtremelyAmenable G) : Function.Injective (fun n : ℤ ↦ a ^ n) := by
  apply injective_zpow_iff_not_isOfFinOrder.mpr
  intro h
  have hfin : (Subgroup.zpowers a : Set G).Finite := h.finite_zpowers
  have hd : Dense (Subgroup.zpowers a : Set G) := by
    apply ha.mono
    rintro _ ⟨k, rfl⟩
    exact Subgroup.mem_zpowers_iff.mpr ⟨k, rfl⟩
  have heq := hfin.isClosed.closure_eq.symm.trans hd.closure_eq
  have : CompactSpace G := ⟨heq ▸ hfin.isCompact⟩
  have htriv (g : G) : g = 1 := by
    by_contra hne
    obtain ⟨χ, _, hχ⟩ := OpenProblems.Solutions.TbeOp0898.exists_char_of_notMem
      (⊥ : Subgroup G) (show IsClosed ({1} : Set G) from isClosed_singleton) hne
    exact hχ (hc χ.toMonoidHom χ.continuous g)
  apply hn
  rintro X t act _ _ ⟨x⟩ hact
  exact ⟨x, fun g ↦ by rw [htriv g, hact.2.1]⟩

private theorem pullback_basis (a : G) (ha : Dense {g : G | ∃ k : ℤ, g = a ^ k})
    (hc : ∀ χ : G →* Circle, Continuous χ → ∀ g : G, χ g = 1)
    (hi : Function.Injective (fun n : ℤ ↦ a ^ n)) {W : Set G} (hw : W ∈ 𝓝 (1 : G)) :
    ∃ U, IntegerBasis U ∧ ∀ k ∈ U 0, a ^ k ∈ W := by
  have : Nonempty {x : ℤ // x ≠ 0} := ⟨1, one_ne_zero⟩
  obtain ⟨e, he⟩ := exists_surjective_nat {x : ℤ // x ≠ 0}
  let N := {V : Set G // V ∈ 𝓝 (1 : G) ∧ V⁻¹ = V}
  have shrink (V : Set G) (hv : V ∈ 𝓝 (1 : G)) : ∃ B : N, B.val * B.val ⊆ V := by
    obtain ⟨B, hb, _, hi, hs⟩ := exists_closed_nhds_one_inv_eq_mul_subset hv
    exact ⟨⟨B, hb, hi⟩, hs⟩
  obtain ⟨B, hb⟩ := shrink W hw
  have step (n : ℕ) (V : N) :
      ∃ B : N, B.val * B.val ⊆ V.val \ {a ^ (e n).val} := by
    have hn : (1 : G) ≠ a ^ (e n).val := fun h ↦
      (e n).property (hi (h.symm.trans (zpow_zero _).symm))
    exact shrink _ (inter_mem V.property.1 (isClosed_singleton.isOpen_compl.mem_nhds hn))
  choose next hn using step
  let V : ℕ → N := Nat.rec B next
  have sub (T : N) : T.val ⊆ T.val * T.val := subset_mul_left _ (mem_of_mem_nhds T.property.1)
  let U (n : ℕ) := {k : ℤ | a ^ k ∈ (V n).val}
  refine ⟨U, ⟨?_, ?_, ?_, ?_, ?_⟩, fun _ hk ↦ hb (sub B hk)⟩
  · intro n
    change a ^ (0 : ℤ) ∈ (V n).val
    rw [zpow_zero]
    exact mem_of_mem_nhds (V n).property.1
  · intro n x hx
    change a ^ (-x) ∈ (V n).val
    rw [zpow_neg, ← Set.mem_inv, (V n).property.2]
    exact hx
  · intro n x y hx hy
    exact (hn n (V n) (show a ^ (x + y) ∈ _ from ⟨_, hx, _, hy, (zpow_add a x y).symm⟩)).1
  · intro x hx
    obtain ⟨n, h⟩ := he ⟨x, hx⟩
    exact ⟨n + 1, fun hm ↦ (hn n (V n) (sub (V (n + 1)) hm)).2
      (show a ^ x = a ^ (e n).val by rw [h])⟩
  · intro n d D hD
    have hv : (fun g : G ↦ g / a ^ d) ⁻¹' (V n).val ∈ 𝓝 (a ^ d) :=
      (continuous_id.div_const _).continuousAt.preimage_mem_nhds
        (by simpa using (V n).property.1)
    obtain ⟨_, hk, k, hkd, rfl⟩ := mem_closure_iff_nhds.mp (dense_powers_of_bohr a ha hc hD
      (a ^ d)) _ hv
    exact ⟨k, hkd, show a ^ (k - d) ∈ (V n).val by rw [zpow_sub, ← div_eq_mul_inv]; exact hk⟩

/-- From a group counterexample, extract a countable family on the integers. -/
theorem witness_of_glasner (h : GlasnerMonotheticMapNotExtremelyAmenable) : IntegerWitness := by
  obtain ⟨G, g, t, a, ht, ht₂, ha, hc, hn⟩ := h
  have h := mt (extremely_of_dense_differences a) hn
  simp only [not_forall, exists_prop, dense_iff_inter_open] at h
  obtain ⟨S, hs, W, hw, hne, hmiss⟩ := h
  obtain ⟨_, ⟨d, rfl⟩, hd⟩ := ha.exists_mem_open hw hne
  have hv : (fun g : G ↦ g * a ^ d) ⁻¹' W ∈ 𝓝 1 :=
    (hw.preimage (continuous_mul_const _)).mem_nhds (by simpa using hd)
  obtain ⟨U, hu, hsub⟩ := pullback_basis a ha hc (injective_powers a ha hc hn) hv
  refine ⟨U, S, d, hu, hs, fun x hx y hy hxy ↦ hmiss ⟨a ^ (x - y), ?_, x - y,
    ⟨x, hx, y, hy, rfl⟩, rfl⟩⟩
  have hm : a ^ (x - y - d) * a ^ d ∈ W := hsub _ hxy
  rwa [← zpow_add, sub_add_cancel] at hm

end TopologyByExample.Glasner
