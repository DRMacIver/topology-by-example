/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalGroupTrapping
public import TopologyByExample.Theorems.LocalGroupLimits
import Mathlib.Algebra.Group.Subgroup.Pointwise

/-!
# Trapping near a compact subgroup

Finite trapping can be arranged inside a prescribed neighbourhood of any compact
subgroup. This lets us apply the compact limit argument a second time, shrinking
the neighbourhood in which products of short words live.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Filter
open scoped Pointwise

namespace TopologyByExample.LocalGroup

/-- A neighbourhood in which only the identity can keep all its nonnegative powers.
This gives the no-small-subgroups condition used in the dimension argument. -/
@[expose] public def NoSmallPowers (G : Type*) [Group G] [TopologicalSpace G] : Prop :=
  ∃ W ∈ 𝓝 (1 : G), ∀ x : G, (∀ j : ℕ, x ^ j ∈ W) → x = 1

/-- Elements whose powers through exponent n stay in V. -/
@[expose] public def powerSet {G : Type*} [Group G] (V : Set G) (n : ℕ) : Set G :=
  {x | ∀ j : ℕ, j ≤ n → x ^ j ∈ V}

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] [LocallyCompactSpace G]

omit [T2Space G] in
/-- Every open neighbourhood of a compact subgroup contains a compact neighbourhood
whose threefold products, allowing inverses in the last two positions, still lie there. -/
public theorem exists_buffer {N : Subgroup G} (hn : IsCompact (N : Set G))
    {U : Set G} (ho : IsOpen U) (hs : (N : Set G) ⊆ U) :
    ∃ R : Set G, IsCompact R ∧ (N : Set G) ⊆ interior R ∧ R * (R * R)⁻¹ ⊆ U := by
  let T := {p : G × G × G | p.1 * (p.2.1 * p.2.2)⁻¹ ∈ U}
  have ht : IsOpen T :=
    ho.preimage (continuous_fst.mul (continuous_snd.fst.mul continuous_snd.snd).inv)
  have hp : (N : Set G) ×ˢ ((N : Set G) ×ˢ (N : Set G)) ⊆ T :=
    fun _ h ↦ hs (N.mul_mem h.1 (N.inv_mem (N.mul_mem h.2.1 h.2.2)))
  obtain ⟨V, W, hv, hw, hnV, hnW, hVW⟩ := generalized_tube_lemma hn (hn.prod hn) ht hp
  obtain ⟨X, Y, hx, hy, hnX, hnY, hXY⟩ := generalized_tube_lemma hn hn hw hnW
  obtain ⟨R, hr, _, hni, hR⟩ := exists_compact_closed_between hn (hv.inter (hx.inter hy))
    (subset_inter hnV (subset_inter hnX hnY))
  refine ⟨R, hr, hni, ?_⟩
  rintro _ ⟨a, ha, d, hd, rfl⟩
  obtain ⟨b, hb, c, hc, he⟩ := Set.mem_inv.mp hd
  have h : (a, b, c) ∈ T := hVW ⟨(hR ha).1, hXY ⟨(hR hb).2.1, (hR hc).2.2⟩⟩
  change b * c = d⁻¹ at he
  change a * (b * c)⁻¹ ∈ U at h
  rwa [he, inv_inv] at h

omit [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G] in
private theorem closure_subset_of_words {V B : Set G} (hs : ∀ q ∈ V, q⁻¹ ∈ V)
    (h : ∀ n : ℕ, V ^ n ⊆ B) : (Subgroup.closure V : Set G) ⊆ B := by
  intro x hx
  have hp : ∃ n : ℕ, x ∈ V ^ n := by
    induction hx using Subgroup.closure_induction'' with
    | mem y hy => exact ⟨1, by rwa [pow_one]⟩
    | inv_mem y hy => exact ⟨1, by rw [pow_one]; exact hs y hy⟩
    | one => exact ⟨0, by rw [pow_zero]; rfl⟩
    | mul a b _ _ ha hb =>
      obtain ⟨r, hr⟩ := ha
      obtain ⟨s, hs⟩ := hb
      exact ⟨r + s, by rw [pow_add]; exact mul_mem_mul hr hs⟩
  obtain ⟨n, hn⟩ := hp
  exact h n hn

omit [LocallyCompactSpace G] in
/-- If no compact subgroup traps all elements whose powers stay in a neighbourhood,
words in arbitrarily small subgroups escape every compact set. -/
public theorem exists_escaping_set
    (h : ¬∃ H : Subgroup G, IsCompact (H : Set G) ∧ ∃ W ∈ 𝓝 (1 : G),
      ∀ x : G, (∀ j : ℕ, x ^ j ∈ W) → x ∈ H)
    {B : Set G} (hc : IsCompact B) {V : Set G} (hv : V ∈ 𝓝 (1 : G)) :
    ∃ Q : Set G, 1 ∈ Q ∧ (∀ q ∈ Q, q⁻¹ ∈ Q) ∧ (∀ q ∈ Q, ∀ j : ℕ, q ^ j ∈ V) ∧
      ∃ n : ℕ, ¬ Q ^ n ⊆ B := by
  let Q := {x : G | ∀ j : ℕ, x ^ j ∈ V ∩ V⁻¹}
  have hW := inter_mem hv (inv_mem_nhds_one G hv)
  have h1 : 1 ∈ Q := fun j ↦ by rw [one_pow]; exact mem_of_mem_nhds hW
  have hsym (q : G) (hq : q ∈ Q) : q⁻¹ ∈ Q := by
    intro j
    rw [inv_pow]
    exact ⟨(hq j).2, inv_mem_inv.mpr (hq j).1⟩
  refine ⟨Q, h1, hsym, fun q hq j ↦ (hq j).1, ?_⟩
  by_contra! hpow
  exact h ⟨(Subgroup.closure Q).topologicalClosure, hc.of_isClosed_subset
    (Subgroup.isClosed_topologicalClosure _) (closure_minimal
      (closure_subset_of_words hsym hpow) hc.isClosed), _, hW, fun x hx ↦
        Subgroup.le_topologicalClosure _ (Subgroup.subset_closure (show x ∈ Q from hx))⟩

variable {ι : Type*}

/-- The first word length at which the products leave B. -/
public noncomputable def exitTime (Q B : Set G) (h : ∃ n : ℕ, ¬ Q ^ n ⊆ B) : ℕ := by
  classical
  exact Nat.find h

omit [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G] in
/-- At the exit time some word is outside B. -/
public theorem exitTime_spec {Q B : Set G} (h : ∃ n : ℕ, ¬ Q ^ n ⊆ B) :
    ¬ Q ^ exitTime Q B h ⊆ B := by
  classical
  exact Nat.find_spec h

omit [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G] in
/-- Shrinking the target set cannot delay the first exit. -/
public theorem exitTime_le {Q B C : Set G} (hs : C ⊆ B)
    (h : ∃ n : ℕ, ¬ Q ^ n ⊆ B) (h' : ∃ n : ℕ, ¬ Q ^ n ⊆ C) :
    exitTime Q C h' ≤ exitTime Q B h := by
  classical
  exact Nat.find_min' h' fun hsub ↦ exitTime_spec h (hsub.trans hs)

omit [LocallyCompactSpace G] [T2Space G] [IsTopologicalGroup G] in
/-- For shrinking generators with shrinking cyclic subgroups, finite trapping controls
any fixed multiple of the exit time. -/
public theorem exitTime_trapped (u : Ultrafilter ι) (Q : ι → Set G)
    (h1 : ∀ i, 1 ∈ Q i) (hs : ∀ i, ∀ q ∈ Q i, q⁻¹ ∈ Q i)
    (hsmall : ∀ V ∈ 𝓝 (1 : G), ∀ᶠ i in u, ∀ q ∈ Q i, ∀ j : ℕ, q ^ j ∈ V)
    {B K : Set G} (hb : B ∈ 𝓝 (1 : G)) (he : ∀ i, ∃ n : ℕ, ¬ Q i ^ n ⊆ B)
    (htrap : ∀ m : ℕ, ∃ V ∈ 𝓝 (1 : G), ∀ Q : Set G, 1 ∈ Q → (∀ q ∈ Q, q⁻¹ ∈ Q) →
      (∀ q ∈ Q, ∀ j : ℕ, q ^ j ∈ V) → ∀ n : ℕ, Q ^ n ⊆ B → Q ^ (m * n) ⊆ K)
    (m : ℕ) : ∀ᶠ i in u, Q i ^ (m * exitTime (Q i) B (he i)) ⊆ K := by
  classical
  obtain ⟨V, hv, ht⟩ := htrap (m * 2)
  filter_upwards [hsmall V hv, hsmall B hb] with i hi hi'
  let r := exitTime (Q i) B (he i)
  have hr : 1 < r := by
    by_contra! hn
    apply exitTime_spec (he i)
    apply (pow_subset_pow_right (h1 i) hn).trans
    rw [pow_one]
    exact fun x hx ↦ by simpa only [pow_one] using hi' x hx 1
  have hle : m * r ≤ m * 2 * (r - 1) := by
    rw [mul_assoc]
    exact Nat.mul_le_mul_left m (by omega)
  exact (pow_subset_pow_right (h1 i) hle).trans
    (ht _ (h1 i) (hs i) hi _ (not_not.mp (Nat.find_min (he i) (show r - 1 < r by omega))))

end TopologyByExample.LocalGroup
