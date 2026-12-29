/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.ServePoint
public import TopologyByExample.Forcing.PartitionTight.Select
import Mathlib.Tactic.Linarith

/-!
# Choosing large labelled domains in a submodel

Choose a closed domain and its reading level for each number n, then a
label for each node. The levels and the graph of labels can be recovered
in the submodel. A point random over that submodel belongs to all the late
domains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open Forcing.TrivialMiller MeasureTheory FairBits
open SplittingTrees (str num str_num primrec_str)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N Z : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V} {y : ℕ → Bool}

private theorem bounded_big (h : ArithModel V θ N) :
    ∃ R : ZFSet.{u} → ZFSet.{u} → Prop, (∀ i j, BDef N fun ρ ↦ R (ρ i) (ρ j)) ∧
      ∀ c, IsCond c → ∀ n, R c (zfNat n) ↔ mass c ≤ uniform ∧ 1 - 2⁻¹ ^ n ≤ mass c [] := by
  have hA := h.arithClosed
  have hne := h.nonempty
  have ho := h.omega
  have he := h.nat 0
  obtain ⟨P, hP, ep⟩ := bounded_two h (R := fun n j ↦ j = Nat.pair (2^n - 1) (2^n - 1))
    (by arith hA [Primrec₂.natPair, Primrec.nat_sub, primrec_two_pow])
  obtain ⟨B, hB, eb⟩ := bounded_fits h
  refine ⟨fun c n ↦ ∃ o ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, o = zfNat 0 ∧ P n j ∧ B c o j,
    fun _ _ ↦ by bdef hne [hP _ _, hB _ _ _], fun c hc n ↦ ?_⟩
  have em : mass (∅ : ZFSet.{u}) = uniform := by
    have h0 : nums (∅ : ZFSet.{u}) = ∅ := by ext; simp [nums]
    rw [mass, h0, massOf_empty]
  simp only [exists_mem_omega, zfNat_injective.eq_iff, ep]
  simp only [exists_and_left, exists_eq_left]
  rw [show zfNat.{u} 0 = ∅ from rfl, eb _ _ hc isCond_empty]
  simp [Fits, em, rat, Nat.cast_sub (Nat.one_le_two_pow (n := n)), uniform, inv_pow, sub_div]

private theorem frequent (h : ArithModel V θ N) {p : ℕ → ZFSet.{u}}
    (hp : ∀ i, IsCond (p i)) (hbig : ∀ i, 1 - 2⁻¹ ^ i ≤ mass (p i) [] ∧ mass (p i) ≤ uniform)
    (ha : Ar (reals N) fun w : ℕ × Str ↦ w.2 ∈ tree (p w.1))
    (hy : ∀ F : Set Str, (Ar (reals N) fun s ↦ s ∈ F) → weight F ≠ ⊤ → Passes y F) :
    ∃ k, ∀ n ≥ k, y ∈ body (tree (p n)) := by
  refine eventually_body h.arithClosed ha (fun n ↦ ?_) hy
  have hc : MeasuredTrees.Closed (tree (p n)) := (hp n).isSplitting.down
  have hm := (hp n).nearlyFair.toIsMass
  have h1 := (hbig n).1.trans ((hm.le_restrict uniform_nearlyFair.toIsMass hc (hbig n).2
    (Set.Subset.refl _) []).trans (restrict_le_bits hc))
  rw [← ofReal_measureReal (measure_ne_top _ _),
    probReal_compl_eq_one_sub (measurableSet_body (tree (p n)))]
  refine (ENNReal.ofReal_le_ofReal (show _ ≤ (2⁻¹ : ℝ) ^ n by linarith)).trans ?_
  rw [ENNReal.ofReal_pow (by norm_num), ENNReal.ofReal_inv_of_pos two_pos, ENNReal.ofReal_ofNat]

/-- The graph on number pairs belongs to the submodel even though the full
sequence of interpreting functions is used only externally. -/
theorem select_domains (h : ArithModel V θ N) (hp : (measured hV).P ∈ N) (hz : Z ∈ N)
    (hy : ∀ F : Set Str, (Ar (reals N) fun s ↦ s ∈ F) → weight F ≠ ⊤ → Passes y F)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : ∀ i j k l a, BDef N fun ρ ↦ R (ρ i) (ρ j) (ρ k) (ρ l) (ρ a))
    (he : ∀ n : ℕ, ∃ p ∈ (measured hV).P, mass p ≤ uniform ∧ 1 - 2⁻¹ ^ n ≤ mass p [] ∧
      ∃ L : ℕ, ∀ j : ℕ, ∃ z ∈ Z, R (zfNat n) p (zfNat L) (zfNat j) z) :
    ∃ (p : ℕ → ZFSet.{u}) (l : ℕ → ℕ) (g : ℕ → ℕ → ZFSet.{u}),
      (∀ n, p n ∈ (measured hV).P) ∧ (Ar (reals N) fun w : ℕ × ℕ ↦ l w.1 = w.2) ∧
      (∀ n j, g n j ∈ Z ∧ g n j ∈ N ∧ R (zfNat n) (p n) (zfNat (l n)) (zfNat j) (g n j)) ∧
      (∃ G ∈ N, ∀ n j, ∀ z ∈ Z, ZFSet.pair (ZFSet.pair (zfNat n) (zfNat j)) z ∈ G ↔ z = g n j) ∧
      ∃ k, ∀ n ≥ k, y ∈ body (tree (p n)) := by
  have hm := h.model
  have ho := h.omega
  have hne := h.nonempty
  have hA := h.arithClosed
  have hx : natPairs.{u} ∈ N := hm.prod_mem ho ho
  have hpL := hm.prod_mem hp ho
  obtain ⟨B, hB, eb⟩ := bounded_big h
  let P := (measured hV).P
  obtain ⟨F, hF, f, hf, ef⟩ := select_in_model hm ho hpL zfNat
    (fun n ↦ ⟨zfNat_mem_omega n, h.nat n⟩)
    (R := fun n x ↦ ∃ p ∈ P, ∃ L ∈ ZFSet.omega, x = ZFSet.pair p L ∧ B p n ∧
      ∀ j ∈ ZFSet.omega, ∃ z ∈ Z, R n p L j z)
    (fun _ _ ↦ by unfold P; bdef hne [hB _ _, hR _ _ _ _ _]) (fun n ↦ by
      obtain ⟨p, hp, hmu, h0, L, h'⟩ := he n
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hp, zfNat_mem_omega L⟩, _, hp, _, zfNat_mem_omega L,
        rfl, (eb _ ((mem_measured hV).mp hp).2 _).mpr ⟨hmu, h0⟩, forall_mem_omega.mpr h'⟩)
  have h1 (n) := (hf n).2.2
  simp only [exists_mem_omega, forall_mem_omega] at h1
  choose p hpn l ef' hb h1 using h1
  have hf' (n) {x L} (hx : x ∈ P) (hL : L ∈ ZFSet.omega) :
      ZFSet.pair (zfNat n) (ZFSet.pair x L) ∈ F ↔ x = p n ∧ L = zfNat (l n) := by
    rw [ef _ _ (ZFSet.pair_mem_prod.mpr ⟨hx, hL⟩), ef', ZFSet.pair_inj]
  have hpc (i) := ((mem_measured hV).mp (hpn i)).2
  obtain ⟨G, hG, g, hg, eg⟩ := select_in_model hm hx hz
    (fun w : ℕ × ℕ ↦ ZFSet.pair (zfNat w.1) (zfNat w.2))
    (fun _ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩,
      hm.pair (h.nat _) (h.nat _)⟩) (R := fun w z ↦ ∃ n ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega,
      w = ZFSet.pair n j ∧ ∃ p ∈ P, ∃ L ∈ ZFSet.omega,
        ZFSet.pair n (ZFSet.pair p L) ∈ F ∧ R n p L j z)
    (fun _ _ ↦ by unfold P; bdef hne [hR _ _ _ _ _]) (fun w ↦ by
      obtain ⟨z, hz, h'⟩ := h1 w.1 w.2
      exact ⟨_, hz, _, zfNat_mem_omega _, _, zfNat_mem_omega _, rfl, _, hpn _, _,
        zfNat_mem_omega _, (hf' _ (hpn _) (zfNat_mem_omega _)).mpr ⟨rfl, rfl⟩, h'⟩)
  refine ⟨p, l, fun n j ↦ g (n, j), hpn, ?_, fun n j ↦ ⟨(hg _).1, (hg _).2.1, ?_⟩,
    ⟨_, hG, fun n j ↦ eg (n, j)⟩, frequent h hpc (fun i ↦ ((eb _ (hpc i) _).mp (hb i)).symm) ?_ hy⟩
  · refine (ar_two h (R := fun n L ↦ ∃ a ∈ P, ZFSet.pair n (ZFSet.pair a L) ∈ F)
      (by unfold P; bdef hne)).of_iff fun w ↦ ?_
    exact ⟨fun ⟨_, hp, h⟩ ↦ zfNat_injective ((hf' _ hp (zfNat_mem_omega _)).mp h).2.symm,
      fun e ↦ ⟨_, hpn _, (hf' _ (hpn _) (zfNat_mem_omega _)).mpr ⟨rfl, by rw [e]⟩⟩⟩
  · obtain ⟨n', _, j', _, e, a, ha, L, hl, h', h''⟩ := (hg (n, j)).2.2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    obtain ⟨rfl, rfl⟩ := (hf' _ ha hl).mp h'
    exact h''
  obtain ⟨H, hH, eH⟩ := bounded_visible h
  obtain ⟨A, ha, ea⟩ : ∃ A, Ar (reals N) A ∧ ∀ n j, str j ∈ tree (p n) ↔ A (n, j) := by
    refine ⟨_, ar_two h (R := fun n j ↦ ∃ a ∈ P, ∃ L ∈ ZFSet.omega,
      ZFSet.pair n (ZFSet.pair a L) ∈ F ∧ H a j) (by unfold P; bdef hne [hH _ _]), fun n j ↦ ?_⟩
    rw [← eH _ (hpc n)]
    refine ⟨fun h ↦ ⟨_, hpn _, _, zfNat_mem_omega _,
      (hf' _ (hpn _) (zfNat_mem_omega _)).mpr ⟨rfl, rfl⟩, h⟩, ?_⟩
    rintro ⟨a, ha, L, hl, h', h⟩
    rw [((hf' _ ha hl).mp h').1] at h
    exact h
  refine Ar.of_iff (R := fun w : ℕ × Str ↦ ∃ j, str j = w.2 ∧ A (w.1, j))
    (by arith hA [primrec_str, ha]) fun w ↦ ?_
  simp only [← ea]
  exact ⟨fun ⟨_, e, h⟩ ↦ e ▸ h, fun h ↦ ⟨_, str_num _, by rwa [str_num]⟩⟩

end TopologyByExample.MeasuredTrees
