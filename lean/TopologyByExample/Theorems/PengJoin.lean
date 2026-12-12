/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PengReflect
public import TopologyByExample.Theorems.PengThin

/-!
# A common oscillation increment after a cut

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

variable {k l : ℕ} {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω}
  {γ θ δ τ : Ω} {a : Fin k → Ω} {b : Fin l → Ω}

/-- The last comparison in each column has a prescribed truth value. -/
def Aligned (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (δ : Ω)
    (a : Fin k → Ω) (b : Fin l → Ω) : Prop :=
  ∀ i, ∃ P : Prop, ∀ j, ∃ x ∈ L δ (b j), (∀ y ∈ L δ (b j), y ≤ x) ∧
    (e (a i) x ≤ e (b j) x ↔ P)

theorem Cut.join (h : Cut e L γ θ τ b) (hL : LowerTraceAxioms L)
    {α : Ω} (ha : θ < α) (ht : α < τ) (j : Fin l) :
    L α (b j) = L τ (b j) ∪ L α τ := by
  rw [hL.concat α τ _ ht.le (h.above j) (fun x hx y hy ↦
    (h.early j x hx).trans (h.late α ha ht y hy)), Finset.union_comm]

/-- Repeating a cut once gives all columns the same last point with the same value. -/
theorem align (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    {A : Set (Fin k → Ω)} {B : Set (Fin l → Ω)} (hd : IsSuccLimit δ)
    (hr : Reflects e L A B δ) (a : Fin k → Ω) (hb : b ∈ B) (hu : ∀ j, δ ≤ b j) :
    ∃ b' ∈ B, (∀ j, δ ≤ b' j) ∧ Aligned e L δ a b' := by
  obtain ⟨γ, hg, θ, ht, h⟩ := cut_exists he hL hd hu
  obtain ⟨τ, hτ, b', hb', h', -, -⟩ := (hr γ hg θ ht).2 b hb h δ
  have hn := hL.nonempty δ τ hd.bot_lt hτ
  let x := (L δ τ).max' hn
  have hx : x ∈ L δ τ := Finset.max'_mem _ _
  have hxg := h'.late δ ht hτ x hx
  refine ⟨b', hb', fun j ↦ hτ.le.trans (h'.above j), fun i ↦
    ⟨e (a i) x ≤ e τ x, fun j ↦ ?_⟩⟩
  rw [h'.join hL ht hτ]
  refine ⟨x, Finset.mem_union_right _ hx, ?_, ?_⟩
  · intro y hy
    rcases Finset.mem_union.mp hy with h₁ | h₂
    · exact ((h'.early j y h₁).trans hxg).le
    exact Finset.le_max' _ _ h₂
  rw [h'.agree j x hxg ((hL.lt_of_mem hd.bot_lt hx).trans hτ)]



/-- The number of crossings before the common tail. -/
def initial (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (δ a b : Ω) :=
  oscList (e a) (e b) ((L δ b).sort (· ≤ ·))

private theorem increment (hL : LowerTraceAxioms L) {a' : Fin k → Ω} {b' : Fin l → Ω}
    (hc : Cut e L γ θ τ b') (hal : Aligned e L δ a b)
    (ht : ∀ j, L τ (b' j) = L δ (b j))
    (ha : ∀ i x, x < γ → e (a' i) x = e (a i) x)
    (hb : ∀ j x, x < γ → e (b' j) x = e (b j) x)
    (i : Fin k) (hs : θ < a' i) (hu : a' i < τ) :
    ∃ n, ∀ j, osc e L (a' i) (b' j) = initial e L δ (a i) (b j) + n := by
  classical
  obtain ⟨P, hp⟩ := hal i
  obtain ⟨y, ys, hy⟩ := List.exists_cons_of_ne_nil
    (sort_ne_nil (hL.nonempty _ _ (bot_le.trans_lt hs) hu))
  let n := oscList (e (a' i)) (e τ) (y :: ys) + if P ∧ e τ y < e (a' i) y then 1 else 0
  refine ⟨n, fun j ↦ ?_⟩
  have sep : ∀ x ∈ L τ (b' j), ∀ z ∈ L (a' i) τ, x < z := fun x hx z hz ↦
    (hc.early j x hx).trans (hc.late _ hs hu z hz)
  have he (x : Ω) (hx : x ∈ (L δ (b j)).sort (· ≤ ·)) : x < γ :=
    hc.early j x (by rw [ht]; exact (Finset.mem_sort _).mp hx)
  have hr (z : Ω) (hz : z ∈ y :: ys) : e (b' j) z = e τ z := by
    rw [← hy] at hz
    have hmem := (Finset.mem_sort _).mp hz
    exact hc.agree j z (hc.late _ hs hu z hmem)
      ((hL.lt_of_mem (bot_le.trans_lt hs) hmem).trans hu)
  obtain ⟨x, hx, hmax, htest⟩ := hp j
  have ht' := List.getLast?_eq_getLast_of_ne_nil
    (sort_ne_nil (show (L δ (b j)).Nonempty from ⟨x, hx⟩))
  obtain ⟨hm, hle⟩ := getLast?_sort ht'
  have hlast : ((L δ (b j)).sort (· ≤ ·)).getLast? = some x :=
    ht'.trans (congrArg some (le_antisymm (hmax _ hm) (hle _ hx)))
  have hxg := hc.early j x (by rwa [ht])
  unfold osc initial
  rw [hc.join hL hs hu, sort_union_of_lt _ _ sep, ht, hy, oscList_append, hlast,
    oscList_congr (fun z hz ↦ ha i z (he z hz)) (fun z hz ↦ hb j z (he z hz)),
    oscList_congr (fun _ _ ↦ rfl) hr]
  simp only [ha i x hxg, hb j x hxg, hr y (by simp), htest, n, add_assoc]


/-- Replicate an aligned finite array on cofinal subfamilies. Each row of the
array acquires one common summand, independent of the column. -/
theorem replicate (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    {A : Set (Fin k → Ω)} {B : Set (Fin l → Ω)} (hd : IsSuccLimit δ)
    (hr : Reflects e L A B δ) (ha : a ∈ A) (hu : ∀ i, δ ≤ a i)
    (hb : b ∈ B) (hv : ∀ j, δ ≤ b j) (hal : Aligned e L δ a b) (hl : 0 < l) :
    ∃ A' ⊆ A, ∃ B' ⊆ B, (∀ γ, ∃ a ∈ A', ∀ i, γ < a i) ∧
      (∀ γ, ∃ b ∈ B', ∀ j, γ < b j) ∧
      ∀ a' ∈ A', ∀ b' ∈ B', (∀ i j, a' i < b' j) → ∀ i, ∃ n, ∀ j,
        osc e L (a' i) (b' j) = initial e L δ (a i) (b j) + n := by
  obtain ⟨γ, hg, θ, ht, h⟩ := cut_exists he hL hd hv
  let R := {r ∈ A | (∀ i, θ < r i) ∧ ∀ i x, x < γ → e (r i) x = e (a i) x}
  let T := {p : Ω × (Fin l → Ω) | p.2 ∈ B ∧ Cut e L γ θ p.1 p.2 ∧
    (∀ j, L p.1 (p.2 j) = L δ (b j)) ∧ ∀ j x, x < γ → e (p.2 j) x = e (b j) x}
  have hr' (ν : Ω) : ∃ r ∈ R, ∀ i, ν < r i := by
    obtain ⟨r, hm, hn, hs⟩ := (hr γ hg θ ht).1 a ha hu (max ν θ)
    exact ⟨r, ⟨hm, fun i ↦ (max_lt_iff.mp (hn i)).2, hs⟩, fun i ↦ (max_lt_iff.mp (hn i)).1⟩
  have ht' (ν : Ω) : ∃ p ∈ T, ν < p.1 := by
    obtain ⟨τ, hn, u, hm, hu, hl, he⟩ := (hr γ hg θ ht).2 b hb h ν
    exact ⟨(τ, u), ⟨hm, hu, hl, he⟩, hn⟩
  obtain ⟨A', ha', T', ht'', hA, hT, hsep⟩ :=
    thin_pairs R T hr' ht' (fun _ h ↦ h.2.1.above) hl
  refine ⟨A', fun _ h ↦ (ha' h).1, Prod.snd '' T', ?_, hA, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact (ht'' hp).1
  · intro ν
    obtain ⟨p, hp, hn⟩ := hT ν
    exact ⟨_, mem_image_of_mem _ hp, fun j ↦ hn.trans_le ((ht'' hp).2.1.above j)⟩
  rintro r hm _ ⟨p, hp, rfl⟩ hs i
  obtain ⟨-, hc, htr, he⟩ := ht'' hp
  exact increment hL hc hal htr (ha' hm).2.2 he i ((ha' hm).2.1 i) (hsep r hm p hp hs i)

end TopologyByExample.PengWu
