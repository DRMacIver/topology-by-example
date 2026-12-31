/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Rates.Frozen
public import TopologyByExample.Forcing.PartitionTight.Choose

/-!
# Reading finitely many rows at once

A reader remains a reader below any refinement. At the start of fusion
take a sequence of common readers below the interpreting conditions.
To continue, remember levels at which all early entries have been read.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess Filter
open SplittingTrees (str num str_num primrec_str)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N θ p q r : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V} {s : ℕ → ℕ → Prop} {t u : Str} {m a e : ℕ}
  {K : Rows N (measured hV) s}

theorem Rows.Decides.mono (h : K.Decides p t e m a) (hq : tree q ⊆ tree p) (ht : t <+: u) :
    K.Decides q u e m a := by
  obtain ⟨r, hr, ha, h⟩ := h
  exact ⟨_, hr, ha, fun _ hs h' ↦ h _ (ht.trans hs) (hq h')⟩

theorem Rows.Decides.unique {b : ℕ} (h : K.Decides p t e m a) (h' : K.Decides p t e m b)
    (hp : p ∈ (measured hV).P) (ht : t ∈ tree p) : a = b := by
  obtain ⟨r, hr, ha, h⟩ := h
  obtain ⟨u, hu, hb, h'⟩ := h'
  exact zfNat_injective (K.uniq ⟨_, (tree_cone hp ht).1.mem_left, h.le hp ht hr,
    h'.le hp ht hu⟩ ha hb)

theorem Rows.Reads.mono (h : K.Reads p) (hq : tree q ⊆ tree p) : K.Reads q := by
  intro e m
  obtain ⟨L, hL⟩ := h e m
  exact ⟨L, fun t ht hl ↦ (hL _ (hq ht) hl).imp fun _ hd ↦ hd.mono hq List.prefix_rfl⟩

namespace Rows

variable {S : ℕ → ℕ → ℕ → Prop} (R : ∀ j, Rows N (measured hV) (S j))

/-- Active rows paired with their cutoffs. -/
abbrev Marks := List (ℕ × ℕ)

/-- A condition reads the active rows. -/
def Ready (p : ZFSet.{u}) (F : Marks) := ∀ x ∈ F, (R x.1).Reads p

theorem Ready.mono {R : ∀ j, Rows N (measured hV) (S j)} {F : Marks}
    (h : Ready R p F) (hq : tree q ⊆ tree p) : Ready R q F :=
  fun x hx ↦ (h x hx).mono hq

theorem readers_many (h : ArithModel V θ N) (hp : (measured hV).P ∈ N) (F : Marks) :
    ∃ E ∈ N, ∀ p ∈ (measured hV).P, p ∈ E ↔ Ready R p F := by
  have hne := h.nonempty
  induction F with
  | nil => exact ⟨_, hp, fun p hp ↦ iff_of_true hp (by simp [Ready])⟩
  | cons x F ih =>
    obtain ⟨E, he, eE⟩ := ih
    obtain ⟨B, hb, -, eB⟩ := (R x.1).readers h hp
    refine ⟨_, sep_mem_model h.model he (R := fun p ↦ p ∈ B) (by bdef hne), fun p hp ↦ ?_⟩
    rw [ZFSet.mem_sep, eE _ hp, eB _ hp, and_comm]
    simp [Ready]

theorem reader_many (h : ArithModel V θ N) (hp : (measured hV).P ∈ N) (hl : (measured hV).le ∈ N)
    (F : Marks) (hn : p ∈ N) (hp' : p ∈ (measured hV).P) :
    ∃ q ∈ N, (measured hV).Le q p ∧ Ready R q F := by
  induction F with
  | nil => exact ⟨_, hn, .refl hp', by simp [Ready]⟩
  | cons x F ih =>
    obtain ⟨q, hn, hq, hqr⟩ := ih
    obtain ⟨u, hun, hu, hur⟩ := (R x.1).exists_reader h hp hl hn hq.mem_left
    refine ⟨_, hun, hu.trans hq, ?_⟩
    simpa [Ready] using And.intro hur (hqr.mono ((measured_le hV).mp hu).2.2)

theorem start_many (h : ArithModel V θ N) (hp : (measured hV).P ∈ N) (hl : (measured hV).le ∈ N)
    (hr : r ∈ N) (hf : ZFSet.IsFunc ZFSet.omega (measured hV).P r) (F : Marks) :
    ∃ f, Chosen N (measured hV).P f ∧ ∀ i, f i ∈ N ∧
      (measured hV).Le (f i) (apply r (zfNat i)) ∧ Ready R (f i) F := by
  obtain ⟨E, he, her⟩ := readers_many R h hp F
  exact select_below h hp hl hr hf he her (fun _ ↦ reader_many R h hp hl F)

/-- At level L all earlier entries of the active rows are decided. -/
def Early (p : ZFSet.{u}) (F : Marks) (i L : ℕ) :=
  ∀ x ∈ F, ∀ m < i, ∀ t ∈ tree p, L ≤ t.length → ∃ a, (R x.1).Decides p t 0 m a

theorem Ready.early {R : ∀ j, Rows N (measured hV) (S j)} {F : Marks}
    (hr : Ready R p F) (i : ℕ) : ∀ᶠ L in atTop, Early R p F i L := by
  have hx (x) (hx : x ∈ F) : ∀ᶠ L in atTop,
      ∀ m < i, ∀ t ∈ tree p, L ≤ t.length → ∃ a, (R x.1).Decides p t 0 m a := by
    refine (Filter.eventually_all_finite (Set.finite_Iio i)).mpr fun m hm ↦ ?_
    obtain ⟨l, hl⟩ := hr x hx 0 m
    exact (eventually_ge_atTop l).mono fun _ h t ht h' ↦ hl _ ht (h.trans h')
  exact (Filter.eventually_all_finite F.finite_toSet).mpr hx

theorem bounded_early (h : ArithModel V θ N) (hp : (measured hV).P ∈ N) (F : Marks) :
    ∃ B : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      (∀ i j k, BDef N fun ρ ↦ B (ρ i) (ρ j) (ρ k)) ∧
      ∀ p ∈ (measured hV).P, ∀ i L, B p (zfNat i) (zfNat L) ↔ Early R p F i L := by
  have hne := h.nonempty
  have ho := h.omega
  have ha := h.arithClosed
  have h0 := h.nat 0
  induction F with
  | nil => exact ⟨fun p _ _ ↦ p = p, fun _ _ _ ↦ by bdef hne, fun _ _ _ _ ↦ by simp [Early]⟩
  | cons x F ih =>
    obtain ⟨A, hA, eA⟩ := ih
    obtain ⟨B, hB, eB⟩ := (R x.1).bounded_decides h hp
    obtain ⟨U, hU, eU⟩ := bounded_visible h
    obtain ⟨C, hC, eC⟩ := bounded_two h (R := fun i j ↦ i < j) (by arith ha)
    obtain ⟨D, hD, eD⟩ := bounded_two h (R := fun i j ↦ i ≤ (str j).length)
      (by arith ha [primrec_str])
    refine ⟨fun p i l ↦ (∀ m ∈ ZFSet.omega, C m i → ∀ t ∈ ZFSet.omega, U p t → D l t →
      ∃ e ∈ ZFSet.omega, e = zfNat 0 ∧ ∃ a ∈ ZFSet.omega, B p t e m a) ∧ A p i l,
      fun _ _ _ ↦ by bdef hne [hC _ _, hU _ _, hD _ _, hB _ _ _ _ _, hA _ _ _],
      fun p h' i L ↦ ?_⟩
    simp only [forall_mem_omega, exists_mem_omega, eA _ h', eB _ h', eC, eD,
      eU _ ((mem_measured hV).mp h').2, zfNat_injective.eq_iff, exists_eq_left]
    simp only [Early, List.forall_mem_cons]
    exact and_congr_left' (forall_congr' fun _ ↦ imp_congr_right fun _ ↦
      ⟨fun h t ↦ by simpa only [str_num] using h (num t), fun h _ ↦ h _⟩)

end Rows

end TopologyByExample.MeasuredTrees
