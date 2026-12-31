/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DSeven.Card
import all TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart02
import Mathlib.SetTheory.Cardinal.Pigeonhole

/-!
# Large discrete subspaces and uniform pair bounds

Two applications of the end-homogeneous Erdős–Rado steps give a long
sequence homogeneous for a four-colouring of triples. We use this both for
the Hajnal–Juhász spread bound and for bounding a countable colouring of
pairs on a large subset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.DSeven

open Set Filter Topology Cardinal Function

open Order Solutions.AgySetTheoryWave12A

variable {μ : Cardinal.{0}} {X : Type}

/-- The first ordinal of the successor cardinal. -/
abbrev Index (μ : Cardinal.{0}) := (succ μ).ord.ToType

theorem triples (hm : ℵ₀ ≤ μ)
    (hX : (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ μ) < #X)
    (f : X → X → X → Fin 4) :
    ∃ (x : Index μ → X) (k : Fin 4), Injective x ∧
      ∀ i j l, i < j → j < l → f (x i) (x j) (x l) = k := by
  let K := (succ ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ μ))).out
  have hK : #K = succ (2 ^ ((2 : Cardinal.{0}) ^ μ)) := mk_out _
  obtain ⟨e⟩ := (show #K ≤ #X from hK.trans_le
    (succ_le_of_lt hX))
  obtain ⟨r, hr, ht⟩ := Cardinal.exists_ord_eq K
  have : IsWellOrder K r := hr
  obtain ⟨L, u, hu, htu, hL, y, c, hy, hc⟩ :=
    erdos_rado_step_triples (2 ^ μ) (hm.trans (cantor μ).le) hr ht hK
      (fun a b d => f (e a) (e b) (e d))
  obtain ⟨M, v, hv, -, hM, z, d, hz, hd⟩ := erdos_rado_step_pairs μ hm hu htu hL c
  have : IsWellOrder M v := hv
  obtain ⟨k, hk⟩ := infinite_pigeonhole_card d (succ μ) hM.ge (hm.trans (le_succ _))
    (by rw [(isRegular_succ hm).cof_ord]
        exact (lt_aleph0_of_finite _).trans_le (hm.trans (le_succ _)))
  let H := d ⁻¹' {k}
  let w := Subrel v (· ∈ H)
  have : IsWellOrder H w := inferInstanceAs (IsWellOrder H (Subrel v (· ∈ H)))
  have ht' : (succ μ).ord ≤ Ordinal.type w := by
    rw [ord_le, Ordinal.card_type]
    exact hk
  let q (i : Index μ) : H := Ordinal.enum w
    ⟨Ordinal.typein LT.lt i, (Ordinal.typein_lt_self i).trans_le ht'⟩
  have hq {i j} (hij : i < j) : v (q i).val (q j).val :=
    (Ordinal.enum_lt_enum (r := w)).mpr ((Ordinal.typein_lt_typein LT.lt).mpr hij)
  let b (i : Index μ) := y (z (q i).val)
  have hb {i j} (hij : i < j) : r (b i) (b j) := hy _ _ (hz _ _ (hq hij))
  refine ⟨e ∘ b, k, e.injective.comp ?_, fun i j l hij hjl => ?_⟩
  · intro i j he
    rcases lt_trichotomy i j with h | h | h
    · exact (irrefl_of r _ (he ▸ hb h)).elim
    · exact h
    · exact (irrefl_of r _ (he ▸ hb h)).elim
  · exact (hc _ _ _ (hz _ _ (hq hij)) (hz _ _ (hq hjl))).trans
      ((hd _ _ (hq hij)).trans (q i).property)

/-- On a large subset the colour of each ordered pair is a fixed natural number. -/
theorem pairs (hm : ℵ₀ ≤ μ)
    (hX : (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ μ) < #X)
    (c : X → X → ℕ) :
    ∃ (A : Set X) (n : ℕ), μ < #A ∧ ∀ a ∈ A, ∀ b ∈ A, a ≠ b → c a b = n ∨ c b a = n := by
  let f (a b d : X) : Fin 4 := if c a b = c a d then 0 else 1
  obtain ⟨x, k, hx, hf⟩ := triples hm hX f
  have : NoMaxOrder (Index μ) := Cardinal.noMaxOrder (hm.trans (le_succ _))
  have hI : #(Index μ) = succ μ := by simp [Index]
  have hgt : ℵ₀ < #(Index μ) := hI ▸ hm.trans_lt (lt_succ _)
  have : Nonempty (Index μ) := mk_ne_zero_iff.mp (aleph0_pos.trans hgt).ne'
  let i := Classical.arbitrary (Index μ)
  have htail : ℵ₀ < #(Ioi i) := by
    by_contra! hle
    have he := mk_union_le (Iic i) (Ioi i)
    rw [Iic_union_Ioi, mk_univ, hI] at he
    have hs : #(Iic i) ≤ μ := lt_succ_iff.mp (segment_lt (hm.trans (le_succ _)) i)
    exact (lt_succ μ).not_ge (he.trans
      ((add_le_add hs (hle.trans hm)).trans_eq (add_eq_self hm)))
  have hni : ¬ Injective (fun j : Ioi i => c (x i) (x j)) :=
    fun h => htail.not_ge ((mk_le_of_injective h).trans_eq mk_nat)
  have hk : k = 0 := by
    rw [Injective] at hni
    push Not at hni
    obtain ⟨a, b, he, hn⟩ := hni
    rcases lt_or_gt_of_ne hn with h | h
    · simpa [f, he] using (hf _ _ _ a.property h).symm
    · simpa [f, he] using (hf _ _ _ b.property h).symm
  have hrow {a b : Index μ} (hab : a < b) : c (x a) (x b) = c (x a) (x (succ a)) := by
    rcases (succ_le_of_lt hab).eq_or_lt with he | he
    · rw [he]
    · have hh := (hf _ _ _ (lt_succ a) he).trans hk
      simpa [f, eq_comm] using hh
  obtain ⟨n, hn⟩ := infinite_pigeonhole_card (fun a => c (x a) (x (succ a))) (succ μ)
    hI.ge (hm.trans (le_succ _))
    (by rw [(isRegular_succ hm).cof_ord, mk_nat]; exact hm.trans_lt (lt_succ _))
  let B := (fun a => c (x a) (x (succ a))) ⁻¹' {n}
  refine ⟨x '' B, n, ?_, ?_⟩
  · rw [mk_image_eq_of_injOn _ _ hx.injOn]
    exact (lt_succ _).trans_le hn
  · rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hne
    rcases lt_or_gt_of_ne (ne_of_apply_ne x hne) with h | h
    · exact Or.inl ((hrow h).trans ha)
    · exact Or.inr ((hrow h).trans hb)

end TopologyByExample.OpenProblems.Resolved.DSeven
