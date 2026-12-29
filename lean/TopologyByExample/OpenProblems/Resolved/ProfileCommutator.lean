/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
import Mathlib.Tactic

/-!
# Partial products of coordinate commutators

In the restricted direct product of countably many copies of a group,
every homomorphism to a countably compact group makes the partial products
of a fixed commutator converge. A finite approximation argument uses
two disjoint blocks of earlier coordinates.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.TailCommutators


variable {A B : Type} [Group A] [Group B] [TopologicalSpace B]
    [IsTopologicalGroup B] [CountablyCompactSpace B]

omit [Group A] in
/-- Finite approximation in the image of a map into a countably compact group. -/
theorem approx (f : A → B) (D : Set A) {V : Set B} (hv : V ∈ 𝓝 1) :
    ∃ F : Finset A, (∀ x ∈ F, x ∈ D) ∧ ∀ y ∈ D, ∃ x ∈ F, f y * (f x)⁻¹ ∈ V := by
  by_contra! h
  obtain ⟨s, _, hs⟩ := exists_seq_of_forall_finset_exists (· ∈ D)
    (fun x y => f y * (f x)⁻¹ ∉ V) h
  obtain ⟨z, _, hz⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (f ∘ s) (by simp)
  have ht : Tendsto (fun p : B × B => p.1 * p.2⁻¹) (𝓝 z ×ˢ 𝓝 z) (𝓝 1) := by
    rw [← nhds_prod_eq]
    simpa using! (continuous_fst.mul continuous_snd.inv).tendsto (z, z)
  obtain ⟨U, hu, W, hw, hsub⟩ := Filter.mem_prod_iff.mp (ht hv)
  obtain ⟨i, hi⟩ := (mapClusterPt_iff_frequently.mp hz W hw).exists
  obtain ⟨j, hj, hij⟩ := ((mapClusterPt_iff_frequently.mp hz U hu).and_eventually
    (eventually_gt_atTop i)).exists
  exact hs i j hij (hsub (a := (f (s j), f (s i))) ⟨hj, hi⟩)

/-- The group commutator. -/
@[expose] public def comm (a b : A) := a * b * a⁻¹ * b⁻¹

/-- The subgroup of functions that are eventually the identity. -/
@[expose] public def restricted (A : Type) [Group A] : Subgroup (ℕ → A) where
  carrier := {u | ∀ᶠ n in atTop, u n = 1}
  one_mem' := Eventually.of_forall fun _ => rfl
  mul_mem' := fun hx hy => (hx.and hy).mono fun _ h => by simp [h.1, h.2]
  inv_mem' := fun hx => hx.mono fun _ h => by simp [h]

def tail (n : ℕ) : Set (restricted A) :=
  {x | ∀ i < n, x.val i = 1}

theorem finite_above (F : Finset (restricted A)) :
    ∃ k : ℕ, ∀ i ≥ k, ∀ x ∈ F, x.val i = 1 :=
  eventually_atTop.mp (F.eventually_all.mpr fun x _ => x.property)

theorem tail_small (f : restricted A →* B) {U : Set B} (hu : U ∈ 𝓝 1) :
    ∃ n, ∀ x ∈ tail n, ∀ y ∈ tail n, f (comm x y) ∈ U := by
  have hc : Tendsto (fun p : B × B => comm p.1 p.2) (𝓝 1 ×ˢ 𝓝 1) (𝓝 1) := by
    rw [← nhds_prod_eq]
    have h : Continuous fun p : B × B => comm p.1 p.2 := by unfold comm; fun_prop
    simpa [comm] using h.tendsto (1, 1)
  obtain ⟨V, hv, W, hw, hsub⟩ := Filter.mem_prod_iff.mp (hc hu)
  obtain ⟨F, _, hF⟩ := approx f univ hv
  obtain ⟨k, hk⟩ := finite_above F
  obtain ⟨E, he, hE⟩ := approx f (tail k) hw
  obtain ⟨l, hl⟩ := finite_above E
  refine ⟨max k l, ?_⟩
  intro x hx y hy
  obtain ⟨a, ha, hax⟩ := hF x (mem_univ _)
  obtain ⟨b, hb, hby⟩ := hE y fun i hi => hy i (hi.trans_le (le_max_left _ _))
  have eq : comm x y = comm (x * a⁻¹) (y * b⁻¹) := by
    apply Subtype.ext
    funext i
    by_cases h : i < k
    · have hx' := hx i (h.trans_le (le_max_left _ _))
      have hy' := hy i (h.trans_le (le_max_left _ _))
      simp [comm, hx', hy', he b hb i h]
    by_cases h' : i < max k l
    · simp [comm, hx i h', hy i h', hk i (le_of_not_gt h) a ha]
    · simp [comm, hk i (le_of_not_gt h) a ha, hl i (by omega) b hb]
  rw [eq]
  simpa only [comm, map_mul, map_inv, mem_preimage] using
    hsub (a := (f x * (f a)⁻¹, f y * (f b)⁻¹)) ⟨hax, hby⟩

def block (a b : A) (n m : ℕ) : restricted A :=
  ⟨fun i => if i < n then (if i < m then 1 else b) else (if i < m then a else 1), by
    refine (eventually_ge_atTop (max n m)).mono fun i hi => ?_
    simp [show ¬i < n by omega, show ¬i < m by omega]⟩

theorem block_tail (a b : A) {k n m : ℕ} (hn : k ≤ n) (hm : k ≤ m) :
    block a b n m ∈ tail k := fun i hi => by
  simp [block, hi.trans_le hn, hi.trans_le hm]

/-- A fixed commutator on the first n coordinates and the identity elsewhere. -/
@[expose] public def partials (a b : A) (n : ℕ) : restricted A :=
  ⟨fun i => if i < n then comm a b else 1, by
    refine (eventually_ge_atTop n).mono fun i hi => ?_
    simp [not_lt.mpr hi]⟩

theorem diff (a b : A) (n m : ℕ) :
    (partials a b n)⁻¹ * partials a b m = comm (block a b n m) (block b a n m) := by
  apply Subtype.ext
  funext i
  by_cases hn : i < n <;> by_cases hm : i < m <;>
    simp [partials, block, hn, hm, comm, mul_assoc]


/-- Every abstract homomorphism to a countably compact group makes the
partial products of coordinate commutators converge. -/
public theorem partials_converge (f : restricted A →* B) (a b : A) :
    ∃ z, Tendsto (f ∘ partials a b) atTop (𝓝 z) := by
  obtain ⟨z, _, hz⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (f ∘ partials a b) (by simp)
  refine ⟨z, tendsto_def.mpr ?_⟩
  intro W hw
  have hm : Tendsto (fun p : B × B => p.1 * p.2) (𝓝 z ×ˢ 𝓝 1) (𝓝 z) := by
    rw [← nhds_prod_eq]
    simpa using continuous_mul.tendsto (z, 1)
  obtain ⟨V, hv, U, hu, h⟩ := Filter.mem_prod_iff.mp (hm hw)
  obtain ⟨k, hk⟩ := tail_small f hu
  obtain ⟨n, hn, hkn⟩ := ((mapClusterPt_iff_frequently.mp hz V hv).and_eventually
    (eventually_ge_atTop k)).exists
  refine mem_of_superset (Ici_mem_atTop k) ?_
  intro m hkm
  have hd := hk _ (block_tail a b hkn hkm) _ (block_tail b a hkn hkm)
  rw [← diff, map_mul, map_inv] at hd
  have hm' : f (partials a b n) * ((f (partials a b n))⁻¹ * f (partials a b m)) ∈ W :=
    h (a := (f (partials a b n), _)) ⟨hn, hd⟩
  simpa only [mul_inv_cancel_left, mem_preimage, Function.comp_apply] using hm'

end TopologyByExample.OpenProblems.Resolved.TailCommutators
