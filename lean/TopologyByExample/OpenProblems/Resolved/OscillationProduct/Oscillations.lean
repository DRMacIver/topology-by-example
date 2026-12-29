/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Lucas Wiman
-/
module

public import TopologyByExample.Theorems.Consolidated.GeneralLayer023
import all TopologyByExample.Theorems.Consolidated.GeneralLayer023

/-!
# Reflected oscillations starting from a prescribed pair

Given two tuples above a reflection ordinal we can prescribe the offset of every
entry from the trace of that pair. Two preparatory steps add one everywhere and
produce the terminal inequalities needed for the synchronized chain.

The proof adapts the chain argument of Evgenii Pavlov and Lucas Wiman in the
formalization of Shani's oscillation theorem, written using Codex (OpenAI) and
Claude (Anthropic).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.OscillationProduct

open TopologicalSpace

open Order Solutions.MooreLSpace Solutions.Shani

variable {k l : ℕ} {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω}

/-- Oscillation on a prefix is unchanged when the appended block consists of equalities. -/
private theorem append_equal (s t : Ω → ℕ) (u v : List Ω) (h : ∀ x ∈ v, s x = t x) :
    oscList s t (u ++ v) = oscList s t u := by
  cases v with
  | nil => simp
  | cons y v =>
    rw [oscList_append, oscList_eq_zero_of_le (l := y :: v) (fun x hx ↦ (h x hx).le)]
    cases u.getLast? <;> simp [h y (List.mem_cons_self)]

private theorem prepare {A : Set (Tup k)} {B : Set (Tup l)} {δ : Ω}
    (heq : Step e L A B Eq δ) (hgt : Step e L A B (· > ·) δ)
    {a : Tup k} (ha : a ∈ A) (haa : Above δ a) {b : Tup l} (hb : b ∈ B) (hbb : Above δ b) :
    ∃ a' b', Good e L A B δ a' b' ∧
      ∀ i j, count e L δ a' b' i j = count e L δ a b i j + 1 := by
  obtain ⟨a₁, ha₁, haa₁, b₁, hb₁, hbb₁, P, hp, E⟩ := heq a ha haa b hb hbb
  obtain ⟨a₂, ha₂, haa₂, b₂, hb₂, hbb₂, Q, hq, G⟩ := hgt a₁ ha₁ haa₁ b₁ hb₁ hbb₁
  refine ⟨a₂, b₂, ⟨ha₂, haa₂, hb₂, hbb₂, fun j ↦ ?_⟩, fun i j ↦ ?_⟩
  · obtain ⟨_, _, hsep, ht, hg⟩ := G j
    exact exists_max_of_gt e L hq hsep ht hg
  obtain ⟨hae, hbe, hs, hu, hie⟩ := E j
  obtain ⟨hag, hbg, ht, hv, hig⟩ := G j
  have hsub : L δ (b j) ⊆ L δ (b₁ j) := hu ▸ Finset.subset_union_left
  have hsub' : P ⊆ L δ (b₁ j) := hu ▸ Finset.subset_union_right
  have hen : ∀ x ∈ P.sort (· ≤ ·), e (a₂ i) x = e (b₂ j) x := by
    intro x hx
    have hx' := (Finset.mem_sort _).mp hx
    rw [(hag i).of_mem (hsub' hx'), hbg.of_mem (hsub' hx'), hie x hx' i]
  have hr : ∀ x ∈ (L δ (b j)).sort (· ≤ ·), e (a₂ i) x = e (a i) x := by
    intro x hx
    exact ((hae i).trans ((hag i).mono hsub)).of_mem ((Finset.mem_sort _).mp hx)
  have hr' : ∀ x ∈ (L δ (b j)).sort (· ≤ ·), e (b₂ j) x = e (b j) x := by
    intro x hx
    exact (hbe.trans (hbg.mono hsub)).of_mem ((Finset.mem_sort _).mp hx)
  obtain ⟨y, ys, hy⟩ := List.exists_cons_of_ne_nil (sort_ne_nil hq)
  obtain ⟨x, hx⟩ : ∃ x, (P.sort (· ≤ ·)).getLast? = some x :=
    Option.ne_none_iff_exists'.mp (fun h ↦ sort_ne_nil hp (List.getLast?_eq_none_iff.mp h))
  have hy' : y ∈ Q := by rw [← Finset.mem_sort (· ≤ ·), hy]; exact List.mem_cons_self
  have hyzero : oscList (e (a₂ i)) (e (b₂ j)) (y :: ys) = 0 := by
    rw [← hy]
    exact oscList_eq_zero_of_lt fun z hz ↦ hig z ((Finset.mem_sort _).mp hz) i
  unfold count
  rw [hv, sort_union_of_lt _ _ ht, hu, sort_union_of_lt _ _ hs, hy,
    oscList_append_of_last_le ys (x := x) (by simp [hx])
      (hen x (List.mem_of_getLast? hx)).le (hig y hy' i), hyzero, Nat.add_zero,
    append_equal _ _ _ _ hen, oscList_congr hr hr']

/-- The oscillation conclusion for each initial pair at a single ordinal. -/
def Matches (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (δ : Ω) (A : Set (Tup k))
    (B : Set (Tup l)) : Prop :=
  ∀ a ∈ A, Above δ a → ∀ b ∈ B, Above δ b → ∀ N : ℕ,
    ∃ a' ∈ A, ∃ b' : Fin (N + 1) → Tup l, (∀ m, b' m ∈ B) ∧
      (∀ i m j, a' i < b' m j) ∧ ∃ t : Fin k → ℕ, ∀ i m j,
        osc e L (a' i) (b' m j) = t i + (count e L δ a b i j + 1) + (m : ℕ)

private theorem match_operation (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (A : Set (Tup k)) (B : Set (Tup l)) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧ ∀ δ, IsSuccLimit δ → ClosedUnder F δ →
      (∀ β < δ, ∃ δ', β < δ' ∧ δ' < δ ∧ IsSuccLimit δ' ∧ ClosedUnder F δ') →
      Matches e L δ A B := by
  obtain ⟨F, hF, hr⟩ := Solutions.Shani.operation e L A B he hL
  refine ⟨F, hF, fun δ hd hcl hcof a ha haa b hb hbb N ↦ ?_⟩
  have h := hr δ hd hcl hcof
  obtain ⟨a₀, b₀, hg, hc⟩ := prepare h.1 h.2.1 ha haa hb hbb
  obtain ⟨a', ha', b', hb', hab, t, ht⟩ := Solutions.Shani.realize e L A B he hL hd h hg N
  exact ⟨a', ha', b', hb', hab, t, fun i m j ↦ (ht i m j).trans (by rw [hc])⟩

/-- One ordinal suffices for any family with countably many tests at each earlier rank. -/
theorem simultaneous (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (P : Ω → Type) [∀ r, Countable (P r)] (size : ∀ r, P r → ℕ)
    (left : ∀ r, (p : P r) → Set (Tup (size r p))) (right : ∀ r, P r → Set (Tup l)) :
    ∃ δ, IsSuccLimit δ ∧ ∀ r < δ, ∀ p, Matches e L δ (left r p) (right r p) := by
  choose F hF hm using fun r p ↦ match_operation he hL (left r p) (right r p)
  let G (ν : Ω) := ⋃ r ∈ Iic ν, ⋃ p, ⋃ μ ∈ Iic ν, F r p μ
  have hc (ν) : (G ν).Countable :=
    (OmegaOne.countable_Iic ν).biUnion fun r _ ↦ countable_iUnion fun p ↦
      (OmegaOne.countable_Iic ν).biUnion fun μ _ ↦ hF r p μ
  obtain ⟨δ, -, hd, hcl, hcof⟩ := exists_closedUnder G hc ⊥
  refine ⟨δ, hd, fun r hr p ↦ ?_⟩
  have sub (η) (hη : r < η) (h : ClosedUnder G η) : ClosedUnder (F r p) η := by
    intro μ hμ z hz
    exact h (max r μ) (max_lt hη hμ) z (mem_iUnion₂.mpr
      ⟨r, mem_Iic.mpr (le_max_left r μ), mem_iUnion.mpr
        ⟨p, mem_iUnion₂.mpr ⟨μ, mem_Iic.mpr (le_max_right r μ), hz⟩⟩⟩)
  apply hm r p δ hd (sub _ hr hcl)
  intro β hβ
  obtain ⟨η, hη, hη', hηl, hηc⟩ := hcof (max r β) (max_lt hr hβ)
  exact ⟨η, (le_max_right _ _).trans_lt hη, hη', hηl,
    sub η ((le_max_left _ _).trans_lt hη) hηc⟩

end TopologyByExample.OpenProblems.Resolved.OscillationProduct
