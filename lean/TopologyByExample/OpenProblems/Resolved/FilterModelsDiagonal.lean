/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsSkeleton
public import TopologyByExample.Forcing.FilterMiller.Windows

/-!
# Diagonal lower bounds for pairs with promises

A decreasing sequence of good pairs with one stem and with growing promises has a lower bound in
the following sense: the parts above nodes far from the stem are below later members. The
lower bound is wide for the union of the promises, since its blocks contain windows for the first
sets of a common test sequence.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel Filter

/-- Positivity follows from suitable windows. -/
theorem pos_of_windows {Z : Set (Finset ℕ)} {X : Set ℕ} (h : ∀ k m, ∃ Y j u v, k ≤ j ∧ m ≤ u ∧
    Window (inside Y X) j u v ∧ ∀ z ∈ Y, (∀ a ∈ z, u ≤ a ∧ a < v) → z ∈ Z) : Pos Z X :=
  big_of_windows fun k m ↦ by
    obtain ⟨Y, j, u, v, h1, h2, h3, h4⟩ := h k m
    exact ⟨_, j, u, v, h1, h2, h3, fun z hz hzu ↦ ⟨h4 z hz.1 hzu, hz.2⟩⟩

/-- Windows for smaller families are windows for larger ones. -/
theorem window_mono {Z Z' : Set (Finset ℕ)} {k u v : ℕ} (h : Window Z k u v) (hZ : Z ⊆ Z') :
    Window Z' k u v := by
  obtain ⟨F, hF, h⟩ := h
  exact ⟨F, hF, fun c hc ↦ ⟨hZ (h c hc).1, (h c hc).2⟩⟩

variable {V : Set ZFSet.{u}} [TransitiveModel V] {o : Finset ℕ}

/-- **Diagonal lower bounds.** -/
theorem exists_diagonal {P : ℕ → Pre} {B : ℕ → ZFSet.{u}}
    (hP : PTerm V (fun ρ ↦ P (de ℕ (ρ 0)))) (hB : DefTerm V fun ρ ↦ B (de ℕ (ρ 0)))
    (hG : ∀ n, Good V (P n) (B n)) (hPo : ∀ n, Cond (P n) o)
    (hle : ∀ n, Below' (P (n + 1)) (P n)) (hs : ∀ n, B n ⊆ B (n + 1)) :
    ∃ q ℰ, Good V q ℰ ∧ Cond q o ∧ Below' q (P 0) ∧ (∀ n, B n ⊆ ℰ) ∧
      ∀ m, ∃ k, ∀ t ∈ q.S, t ≠ o → (∀ a ∈ t, a ∉ o → k ≤ a) → Below' (above t q) (P m) := by
  have hmono {m n : ℕ} (h : m ≤ n) : Below' (P n) (P m) := by
    induction n, h using Nat.le_induction with
    | base => exact .refl _
    | succ n _ ih => exact (hle n).trans ih
  obtain ⟨ℰ, hℰ, hmem⟩ := exists_union hB fun n ↦ (hG n).rows
  have hsub (n : ℕ) : B n ⊆ ℰ := fun a ha ↦ (hmem a).mpr ⟨n, ha⟩
  have hfam : fam ℰ = ⋃ n, fam (B n) := Set.ext fun A ↦ by
    rw [mem_fam, hmem, Set.mem_iUnion]
    exact Iff.rfl
  have hwide (n : ℕ) : Wide (fam ℰ) (P n).Z := hfam ▸ wide_iUnion
    (monotone_nat_of_le_succ fun n ↦ fam_mono (hs n)) (fun n ↦ (hG n).wide)
    (fun n ↦ (hle n).refine) (fun n ↦ (hG n).nonempty) n
  obtain ⟨T, hT, hTP, hTA⟩ := hℰ.exists_tests (P := fun X ↦ ∀ n, Pos (P n).Z X)
    ⟨fun X Y h h' n ↦ (h n).mono h', fun X Y h ↦ by
      by_contra hn
      push Not at hn
      obtain ⟨⟨m, hm⟩, n, hn⟩ := hn
      rcases (h (max m n)).union (hG _).nonempty with h | h
      · exact hm (h.refine (hmono (le_max_left _ _)).refine (hG m).nonempty)
      · exact hn (h.refine (hmono (le_max_right _ _)).refine (hG n).nonempty),
      fun X h ↦ (h 0).infinite⟩
    (all_coded (P := fun n ρ ↦ Pos (P n).Z (rd ℕ (ρ 0)))
      (definable_pos hP.Z (.ofDef (.var 1)))) fun F hF hf n ↦ hwide n F hF hf
  have hTt : STerm V fun ρ ↦ T (de ℕ (ρ 0)) := hT
  obtain ⟨b, hb⟩ := exists_bound o
  obtain ⟨n, hn0, hn, hnt⟩ := exists_natSeq (V := V)
    (R := fun i u v ↦ u < v ∧ ∀ l, l ≤ i → Window (inside (P i).Z (T l)) i u v) (by
      have h1 : STerm V fun ρ ↦ T (de ℕ (ρ 0)) := hTt
      have h2 : STerm V fun ρ ↦ inside (P (de ℕ (ρ 1))).Z (T (de ℕ (ρ 0))) := by
        unfold inside
        pdef [PTerm.at hP, h1]
      pdef [STerm.window, h2]) b fun i u ↦ by
    have h := (eventually_gt_atTop u).and ((eventually_all_finset (Finset.range (i + 1))).mpr
      fun l _ ↦ eventually_atTop.mpr (Big.exists_window (hTP l i) i u))
    obtain ⟨v, h1, h2⟩ := h.exists
    exact ⟨v, h1, fun l hl ↦ h2 l (Finset.mem_range.mpr (by omega))⟩
  have hnm : StrictMono n := strictMono_nat_of_lt_succ fun i ↦ (hn i).1
  let q : Pre := ⟨{z | ∃ i, z ∈ (P i).Z ∧ ∀ a ∈ z, n i ≤ a ∧ a < n (i + 1)},
    {s | s = o ∨ ∃ i, s ∈ (P i).S ∧ (∃ b ∈ s, b ∉ o ∧ b < n (i + 1)) ∧
      ∀ b ∈ s, b ∉ o → n i ≤ b}⟩
  have hidx {i j a : ℕ} (h1 : n i ≤ a) (h2 : a < n (j + 1)) : i ≤ j :=
    Nat.lt_succ_iff.mp (hnm.lt_iff_lt.mp (h1.trans_lt h2))
  have hob {z : Finset ℕ} {i : ℕ} (hz : ∀ a ∈ z, n i ≤ a) : ∀ a ∈ z, a ∉ o := fun a ha hao ↦ by
    have h1 := hb a hao
    have h2 := hnm.monotone (Nat.zero_le i)
    have h3 := hz a ha
    omega
  have hne : ∀ z ∈ q.Z, z.Nonempty := fun z ⟨i, hz, _⟩ ↦ (hG i).nonempty z hz
  have hw : Wide (fam ℰ) q.Z := by
    refine wide_of_tests (T := T) hne (fun l ↦ pos_of_windows fun k m ↦ ?_) fun A hA ↦ ?_
    · exact ⟨_, max l (max k m), _, _, by omega, (by omega : m ≤ max l (max k m)).trans
        hnm.le_apply, (hn _).2 l (le_max_left _ _), fun z hz h ↦ ⟨_, hz, h⟩⟩
    · obtain ⟨k, hk⟩ := hTA A hA
      refine ⟨k, fun j hj hp ↦ hk j hj fun m ↦ ?_⟩
      refine (hp.tail (n m)).refine (fun z hz ↦ ?_) (hG m).nonempty
      obtain ⟨⟨i, hz, hzi⟩, hzm⟩ := hz
      obtain ⟨a, ha⟩ := (hG i).nonempty z hz
      exact (hmono (hidx (hzm a ha) (hzi a ha).2)).refine z hz
  have hc : Cond q o := by
    refine ⟨hw.big, .inl rfl, ?_, ?_⟩
    · rintro s (rfl | ⟨i, hs, -⟩)
      exacts [.refl _, (hPo i).ext s hs]
    · rintro s hs z ⟨j, hz, hzj⟩ hsz
      rcases hs with rfl | ⟨i, hs, ⟨b, hbs, hbo, hbi⟩, hsi⟩
      · obtain ⟨x, hx, ⟨a, ha⟩, hS⟩ := (hPo j).step s (hPo j).stem z hz hsz
        refine ⟨x, hx, ⟨a, ha⟩, .inr ⟨j, hS, ⟨a, Finset.mem_union_right _ ha,
          hob (fun a ha ↦ (hzj a ha).1) a (hx ha), (hzj a (hx ha)).2⟩, fun c hc hco ↦ ?_⟩⟩
        exact (hzj c (hx ((Finset.mem_union.mp hc).resolve_left hco))).1
      · obtain ⟨a, ha⟩ := (hPo j).nonempty z hz
        have hij : i ≤ j := hidx ((hsi b hbs hbo).trans (hsz b hbs a ha).le) (hzj a ha).2
        obtain ⟨y, hy, hyz⟩ := (hmono hij).refine z hz
        obtain ⟨x, hx, h0, hS⟩ := (hPo i).step s hs y hy (hsz.mono hyz)
        refine ⟨x, hx.trans hyz, h0, .inr ⟨i, hS, ⟨b, Finset.mem_union_left _ hbs, hbo, hbi⟩,
          fun c hc hco ↦ ?_⟩⟩
        rcases Finset.mem_union.mp hc with hc | hc
        · exact hsi c hc hco
        · exact (hsi b hbs hbo).trans (hsz b hbs c (hyz (hx hc))).le
  refine ⟨q, ℰ, ⟨?_, hℰ, hw, hne⟩, hc, ⟨fun z ⟨i, hz, _⟩ ↦
    (hmono (Nat.zero_le i)).refine z hz, ?_⟩, hsub, fun m ↦
      ⟨n m, fun t ht hto htm ↦ ⟨?_, ?_⟩⟩⟩
  · refine PTerm.real (P := fun _ ↦ q) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
    pdef [PTerm.at hP, Term.at hnt]
  · rintro s (rfl | ⟨i, hs, -⟩)
    exacts [(hPo 0).stem, (hmono (Nat.zero_le i)).sub hs]
  · rintro z ⟨⟨j, hz, hzj⟩, htz⟩
    obtain ⟨i, hs, ⟨b, hbs, hbo, hbi⟩, hsi⟩ := ht.resolve_left hto
    obtain ⟨a, ha⟩ := (hPo j).nonempty z hz
    exact (hmono (hidx ((htm b hbs hbo).trans (htz b hbs a ha).le) (hzj a ha).2)).refine z hz
  · rintro s ⟨hs, hts⟩
    obtain ⟨i, -, ⟨b, hbt, hbo, -⟩, -⟩ := ht.resolve_left hto
    obtain ⟨j, hs, ⟨c, hcs, hco, hcj⟩, hsj⟩ := hs.resolve_left fun h ↦ hbo (h ▸ hts.1 hbt)
    refine (hmono (?_ : m ≤ j)).sub hs
    by_cases hct : c ∈ t
    · exact hidx (htm c hct hco) hcj
    · exact hidx ((htm b hbt hbo).trans (hts.2 c hcs hct b hbt).le) hcj

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
