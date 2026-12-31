/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Induced
public import TopologyByExample.Forcing.RandomAutomorphisms.Lifts

/-!
# Passing from a character to a relation on the natural numbers

Reading from a tail leaves out a fixed finite number of digits. We account for them in the
map of coordinates and use the singletons to show that its fibres are finite. The graph of
the map in the reverse direction is then a relation inducing the automorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Filter Finset

/-- Insert `k` zeroes at the start of a binary sequence. -/
def pad (k : ℕ) (A : Set ℕ) : Set ℕ := {n | ∃ m, n = k + m ∧ m ∈ A}

theorem mem_pad {m k : ℕ} {A : Set ℕ} : k + m ∈ pad k A ↔ m ∈ A := by
  simp [pad]

variable {N : Set ZFSet.{u}} [TransitiveModel N] {F : ZFSet.{u}} {k : ℕ}

theorem real_pad {A : Set ℕ} (hA : Real N A) (k : ℕ) : Real N (pad k A) :=
  STerm.real (.setOf (by rdef))

private theorem real_univ : Real N (Set.univ : Set ℕ) := by
  change Set.univ ∈ realsIn N
  simpa using compl_mem_realsIn (finset_mem_realsIn (N := N) ∅)

private theorem eventually_pad {A : Set ℕ} (k : ℕ) :
    pad k {i | k + i ∈ A} =ᶠ[atTop] A := by
  refine eventuallyEqSet_iff.mpr ?_
  filter_upwards [eventually_ge_atTop k] with n hn
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
  exact mem_pad

open scoped Classical in
/-- The digits of the image of a padded set. -/
def output (Φ : Set ℕ → Set ℕ) (k : ℕ) (C : ℕ → ZMod 2) (n : ℕ) : ZMod 2 :=
  if n ∈ Φ (pad k {i | C i = 1}) then 1 else 0

theorem output_one {Φ : Set ℕ → Set ℕ} {C : ℕ → ZMod 2} {n : ℕ} :
    output Φ k C n = 1 ↔ n ∈ Φ (pad k {i | C i = 1}) := by simp [output]

private theorem one_of_padded {Φ : Set ℕ → Set ℕ} (h : ModLift (realsIn N) Φ) :
    ∀ᶠ n in atTop, output Φ k 1 n = 1 := by
  have hp : pad k Set.univ =ᶠ[atTop] (Set.univ : Set ℕ) := by
    simpa using eventually_pad (A := Set.univ) k
  have he := ((h.congr_iff (real_pad real_univ k) real_univ).mp hp).trans h.univ
  filter_upwards [eventuallyEqSet_iff.mp he] with n hn
  simpa [output_one] using hn

private theorem single_of_padded {Φ : Set ℕ → Set ℕ} (h : ModLift (realsIn N) Φ) (m : ℕ) :
    ∀ᶠ n in atTop, output Φ k (Pi.single m 1) n = 0 := by
  have hs : pad k {i | (Pi.single m (1 : ZMod 2) : ℕ → ZMod 2) i = 1} = {k + m} := by
    ext i
    simp [pad, Pi.single_apply]
  have hm : Real N ({k + m} : Set ℕ) := by
    change ({k + m} : Set ℕ) ∈ realsIn N
    simpa using finset_mem_realsIn (N := N) {k + m}
  have he := (h.empty_iff _ hm).mp (eventuallyEqSet_iff.mpr
    ((eventually_gt_atTop (k + m)).mono fun i hi ↦ by simp [hi.ne']))
  filter_upwards [eventuallyEqSet_iff.mp he] with n hn
  simp [output, hs, hn]

private theorem mul_of_padded {Φ : Set ℕ → Set ℕ} (h : ModLift (realsIn N) Φ)
    (C : ℕ → ZMod 2) (hC : C ∈ seqsIn N) (D : ℕ → ZMod 2) (hD : D ∈ seqsIn N) :
    ∀ᶠ n in atTop, output Φ k (C * D) n = output Φ k C n * output Φ k D n := by
  have hm : ∀ x y : ZMod 2, x * y = 1 ↔ x = 1 ∧ y = 1 := by decide
  have he : pad k {i | (C * D) i = 1} = pad k {i | C i = 1} ∩ pad k {i | D i = 1} := by
    ext i
    by_cases hi : k ≤ i
    · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hi
      simp only [mem_pad, Set.mem_inter_iff, Set.mem_ofPred_eq, Pi.mul_apply, hm]
    · have hn (m : ℕ) : i ≠ k + m := by omega
      simp [pad, hn]
  have ha := h.inter _ (real_pad (A := {i | C i = 1}) hC k) _
    (real_pad (A := {i | D i = 1}) hD k)
  filter_upwards [eventuallyEqSet_iff.mp ha] with n hn
  have hu : ∀ x y : ZMod 2, (x = 1 ↔ y = 1) → x = y := by decide
  apply hu
  simp only [output_one, hm, he, hn, Set.mem_inter_iff]

/-- A function on the natural numbers in the model which induces the automorphism by
inverse image gives an inducing relation with finite rows. -/
theorem exists_inducesMap_of_index {i : ℕ → ℕ}
    (hF : ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F)
    (hl : ModLift (realsIn N) (mapOf F)) (hi : Real N {p : ℕ × ℕ | p.2 = i p.1})
    (h : ∀ A ∈ realsIn N, ∀ᶠ n in atTop, n ∈ mapOf F A ↔ k + i n ∈ A) :
    ∃ G ∈ N, G ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
      InducesMap (powersetIn N ZFSet.omega) ZFSet.omega F G := by
  let R (a b : ZFSet.{u}) : Prop := de ℕ a = k + i (de ℕ b)
  let G := ZFSet.pairSep R ZFSet.omega ZFSet.omega
  have hv : Term N (fun ρ ↦ i (de ℕ (ρ 1))) := Term.app hi (.ofDef (.var 1))
  have hR : Definable2 N R := by
    change DefinablePred N (fun ρ ↦ de ℕ (ρ 0) = k + i (de ℕ (ρ 1)))
    rdef [hv]
  have hG (m n : ℕ) : ZFSet.pair (zfNat m) (zfNat n) ∈ G ↔ m = k + i n := by
    have ht (x : ℕ) : de ℕ (zfNat.{u} x) = x := nt_zfNat x
    simp only [G, pair_mem_pairSep, R, zfNat_mem_omega, ht, true_and]
  refine ⟨G, pairSep_mem hR omega_mem omega_mem, fun p hp ↦ ?_, fun m hm ↦ ?_,
    fun x hx x' hx' hp ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    have h1 : ({m} : Set ℕ) ∈ realsIn N := by simpa using finset_mem_realsIn (N := N) {m}
    have he := (hl.empty_iff _ h1).mp (eventuallyEqSet_iff.mpr
      ((eventually_gt_atTop m).mono fun n hn ↦ by simp [hn.ne']))
    refine eventually_iff_omega.mpr ?_
    filter_upwards [eventuallyEqSet_iff.mp he, h _ h1] with n hn hn'
    simpa [hG, eq_comm] using hn'.symm.trans hn
  · obtain ⟨A, hA, rfl⟩ := exists_st hx
    obtain ⟨B, -, rfl⟩ := exists_st hx'
    obtain rfl := (pair_mem_iff hF hA).mp hp
    refine eventually_iff_omega.mpr ?_
    filter_upwards [h A hA] with n hn
    rw [zfNat_mem_st, hn]
    constructor
    · rintro ⟨m, hm, hmn⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (st_subset A hm)
      exact (hG m n).mp hmn ▸ zfNat_mem_st.mp hm
    · exact fun ha ↦ ⟨_, zfNat_mem_st.mpr ha, (hG _ n).mpr rfl⟩

/-- The counting criterion for an automorphism to be induced. -/
theorem exists_inducesMap_of_counting {d : ℕ → ℕ} {f : ℕ → Set (Finset ℕ)}
    (hF : ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F)
    (hl : ModLift (realsIn N) (mapOf F))
    (hd : Real N {p : ℕ × ℕ | p.2 = d p.1}) (hf : Real N {p : ℕ × Finset ℕ | p.2 ∈ f p.1})
    (h : ∀ C ∈ seqsIn N, ∀ᶠ n in atTop, 10 * #{r |
      indicator (d n) (f n) (r + digits (d n) C) ≠
        output (mapOf F) k C n + indicator (d n) (f n) r} ≤ Fintype.card (Fin (d n) → ZMod 2)) :
    ∃ G ∈ N, G ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
      InducesMap (powersetIn N ZFSet.omega) ZFSet.omega F G := by
  classical
  have hs := eventually_eq_index hd hf _ h (one_of_padded hl) (single_of_padded hl)
    (mul_of_padded hl)
  refine exists_inducesMap_of_index (k := k) hF hl (real_index hd hf) fun A hA ↦ ?_
  let C : ℕ → ZMod 2 := fun m ↦ if k + m ∈ A then 1 else 0
  have he : {m | C m = 1} = {m | k + m ∈ A} := by ext m; simp [C]
  have hC : C ∈ seqsIn N := by
    change Real N {m | C m = 1}
    rw [he]
    have : Real N A := hA
    exact STerm.real (.setOf (by rdef))
  have hP : pad k {m | C m = 1} =ᶠ[atTop] A := he.symm ▸ eventually_pad k
  have hp := (hl.congr_iff (real_pad (A := {m | C m = 1}) hC k) hA).mp hP
  filter_upwards [hs C hC, eventuallyEqSet_iff.mp hp] with n hn hpn
  rw [← hpn, ← output_one, hn]
  simp [C]

end TopologyByExample.RandomAutomorphisms
