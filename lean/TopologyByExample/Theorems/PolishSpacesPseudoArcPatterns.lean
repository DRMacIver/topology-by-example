/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesPseudoArcBase
import Mathlib.Tactic.TypeStar

/-!
# Polish study properties of the pseudo-arc: finite N-fold pattern realization

Establishes finite N-fold walk combinatorics and zero-error pattern realization
for taut covering chains in the pseudo-arc.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it. Codex (OpenAI's AI model)
generalized the endpoint and chain matching lemmas under the direction of Lucas Wiman.
It was split from `PolishSpacesPseudoArc.lean` by Antigravity (Google's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.PseudoArcChains

namespace TopologyByExample.PolishSpaces

/-! ### 4. Finite N-fold combinatorics and zero-error pattern realization -/

/-- The canonical 3-leg N-fold walk `0 → k → j → N` from `Fin (N + 2*(k-j) + 1)` to `Fin (N+1)`. -/
private def nFold (N k j : ℕ) (hjk : j < k) (hkN : k ≤ N) :
    Fin (N + 2 * (k - j) + 1) → Fin (N + 1) := fun s ↦
  if h1 : s.val ≤ k then ⟨s.val, by omega⟩
  else if h2 : s.val ≤ 2 * k - j then ⟨2 * k - s.val, by omega⟩
  else ⟨s.val - 2 * (k - j), by omega⟩

private theorem nFold_isWalk (N k j : ℕ) (hjk : j < k) (hkN : k ≤ N) :
    IsWalk (nFold N k j hjk hkN) := by
  intro i hi
  unfold nFold
  dsimp only
  split_ifs <;> dsimp only <;> omega

private theorem nFold_zero (N k j : ℕ) (hjk : j < k) (hkN : k ≤ N) :
    (nFold N k j hjk hkN ⟨0, by omega⟩).val = 0 := by
  unfold nFold; simp only [zero_le, ↓reduceDIte, Fin.zero_eta, Fin.coe_ofNat_eq_mod, Nat.zero_mod]

private theorem nFold_last (N k j : ℕ) (hjk : j < k) (hkN : k ≤ N) :
    (nFold N k j hjk hkN ⟨N + 2 * (k - j), by omega⟩).val = N := by
  unfold nFold
  dsimp only
  split_ifs <;> dsimp only <;> omega

/-- The first leg is clipped at its upper endpoint. -/
private theorem nFold_leg1 {N k j : ℕ} (hjk : j < k) (hkN : k ≤ N)
    (x : ℕ) {s : Fin (N + 2 * (k - j) + 1)} (hs : s.val = min x k) :
    (nFold N k j hjk hkN s).val = min x k := by
  unfold nFold
  split_ifs <;> dsimp only <;> omega

/-- The middle leg reflects the clipped coordinate. -/
private theorem nFold_leg2 {N k j : ℕ} (hjk : j < k) (hkN : k ≤ N)
    (x : ℕ) {s : Fin (N + 2 * (k - j) + 1)} (hs : s.val = 2 * k - max j (min x k)) :
    (nFold N k j hjk hkN s).val = max j (min x k) := by
  unfold nFold
  split_ifs <;> dsimp only <;> omega

/-- The final leg translates the coordinate clipped at its lower endpoint. -/
private theorem nFold_leg3 {N k j : ℕ} (hjk : j < k) (hkN : k ≤ N)
    (x : ℕ) {s : Fin (N + 2 * (k - j) + 1)} (hs : s.val = 2 * (k - j) + max j x) :
    (nFold N k j hjk hkN s).val = max j x := by
  unfold nFold
  split_ifs <;> dsimp only <;> omega

/-- A 1-Lipschitz walk hitting `0` and `M - 1` is surjective onto `Fin M`. -/
private theorem IsWalk.surjective_of_endpoints {L M : ℕ} (hL : 1 ≤ L) (hM : 1 ≤ M)
    {f : Fin L → Fin M} (hf : IsWalk f)
    (h0 : (f ⟨0, by omega⟩).val = 0) (h1 : (f ⟨L - 1, by omega⟩).val = M - 1) :
    Function.Surjective f := by
  intro y
  have hy0 : (f ⟨0, by omega⟩).val ≤ y.val := by omega
  have hy1 : y.val ≤ (f ⟨L - 1, by omega⟩).val := by have := y.isLt; omega
  obtain ⟨t, _, _, ht⟩ := hf.intermediate_up (a := ⟨0, by omega⟩) (b := ⟨L - 1, by omega⟩)
    (Nat.zero_le _) hy0 hy1
  exact ⟨t, Fin.ext ht⟩

/-- Gluing two functions on `[t₀, L - 1]` at a cut point `c` preserves the 1-Lipschitz step
condition whenever the two functions agree at `c`. -/
private theorem isWalk_glue {L M : ℕ} {t₀ c : Fin L} {f g : Fin L → Fin M}
    (hfg : f c = g c)
    (hf : ∀ i (hi : i + 1 < L), t₀.val ≤ i → i + 1 ≤ c.val →
      (f ⟨i, by omega⟩).val ≤ (f ⟨i + 1, hi⟩).val + 1 ∧
      (f ⟨i + 1, hi⟩).val ≤ (f ⟨i, by omega⟩).val + 1)
    (hg : ∀ i (hi : i + 1 < L), c.val ≤ i →
      (g ⟨i, by omega⟩).val ≤ (g ⟨i + 1, hi⟩).val + 1 ∧
      (g ⟨i + 1, hi⟩).val ≤ (g ⟨i, by omega⟩).val + 1) :
    ∀ i (hi : i + 1 < L), t₀.val ≤ i →
      ((if (⟨i, by omega⟩ : Fin L) ≤ c then f ⟨i, by omega⟩ else g ⟨i, by omega⟩).val ≤
       (if (⟨i + 1, hi⟩ : Fin L) ≤ c then f ⟨i + 1, hi⟩ else g ⟨i + 1, hi⟩).val + 1) ∧
      ((if (⟨i + 1, hi⟩ : Fin L) ≤ c then f ⟨i + 1, hi⟩ else g ⟨i + 1, hi⟩).val ≤
       (if (⟨i, by omega⟩ : Fin L) ≤ c then f ⟨i, by omega⟩ else g ⟨i, by omega⟩).val + 1) := by
  intro i hi ht₀i
  by_cases hB : (⟨i + 1, hi⟩ : Fin L) ≤ c
  · have hA : (⟨i, by omega⟩ : Fin L) ≤ c := le_trans (show i ≤ i + 1 by omega) hB
    simp only [hA, hB, ↓reduceIte]
    exact hf i hi ht₀i hB
  · by_cases hA : (⟨i, by omega⟩ : Fin L) ≤ c
    · have hAc : (⟨i, by omega⟩ : Fin L) = c := Fin.ext (by
        have h1 : i ≤ c.val := hA; have h2 : ¬(i + 1 ≤ c.val) := hB; dsimp only; omega)
      simp only [hA, hB, ↓reduceIte]
      rw [hAc, hfg, ← hAc]
      exact hg i hi (by have : i = c.val := congrArg Fin.val hAc; omega)
    · simp only [hA, hB, ↓reduceIte]
      exact hg i hi (by have : ¬(i ≤ c.val) := hA; omega)

/-- Helper: one upward-crossing step (`mode = false`) of lifting a 2-crooked walk through
`nFold N K J`. -/
private theorem nFold_lift_step_false {N K J L : ℕ} (hJ : 2 ≤ J) (hJK : J < K) (hKN : K + 2 ≤ N)
    (hL : 2 ≤ L) {w : Fin L → Fin (N + 1)} (hw : IsWalk w) (hcr : TwoCrooked w)
    (hw1 : (w ⟨L - 1, by omega⟩).val = N) (t₀ : Fin L) (ht₀A : (w t₀).val ≤ J - 2)
    (ih : ∀ (t₁ : Fin L), t₀.val < t₁.val → K + 2 ≤ (w t₁).val →
      ∃ Ψ : Fin L → Fin (N + 2 * (K - J) + 1),
        (Ψ t₁).val = 2 * (K - J) + (w t₁).val ∧
        (Ψ ⟨L - 1, by omega⟩).val = N + 2 * (K - J) ∧
        (∀ i (hi : i + 1 < L), t₁.val ≤ i →
          (Ψ ⟨i, by omega⟩).val ≤ (Ψ ⟨i + 1, hi⟩).val + 1 ∧
          (Ψ ⟨i + 1, hi⟩).val ≤ (Ψ ⟨i, by omega⟩).val + 1) ∧
        (∀ t : Fin L, t₁ ≤ t →
          (w t).val ≤ (nFold N K J hJK (by omega) (Ψ t)).val + 2 ∧
          (nFold N K J hJK (by omega) (Ψ t)).val ≤ (w t).val + 2)) :
    ∃ Ψ : Fin L → Fin (N + 2 * (K - J) + 1),
      (Ψ t₀).val = (w t₀).val ∧
      (Ψ ⟨L - 1, by omega⟩).val = N + 2 * (K - J) ∧
      (∀ i (hi : i + 1 < L), t₀.val ≤ i →
        (Ψ ⟨i, by omega⟩).val ≤ (Ψ ⟨i + 1, hi⟩).val + 1 ∧
        (Ψ ⟨i + 1, hi⟩).val ≤ (Ψ ⟨i, by omega⟩).val + 1) ∧
      (∀ t : Fin L, t₀ ≤ t →
        (w t).val ≤ (nFold N K J hJK (by omega) (Ψ t)).val + 2 ∧
        (nFold N K J hJK (by omega) (Ψ t)).val ≤ (w t).val + 2) := by
  let M : ℕ := N + 2 * (K - J) + 1
  let leg1 : Fin L → Fin M := fun t ↦ ⟨min (w t).val K, by omega⟩
  let leg2 : Fin L → Fin M := fun t ↦ ⟨2 * K - max J (min (w t).val K), by omega⟩
  let leg3 : Fin L → Fin M := fun t ↦ ⟨2 * (K - J) + max J (w t).val, by have := (w t).isLt; omega⟩
  let SB : Finset (Fin L) := Finset.univ.filter (fun t ↦ t₀ ≤ t ∧ K + 2 ≤ (w t).val)
  have hlastSB : (⟨L - 1, by omega⟩ : Fin L) ∈ SB := Finset.mem_filter.mpr
    ⟨Finset.mem_univ _, by change t₀.val ≤ L - 1; have := t₀.isLt; omega, by rw [hw1]; omega⟩
  let t₁ := SB.min' ⟨_, hlastSB⟩
  obtain ⟨_, ht₀t₁, hwt₁_ge⟩ := Finset.mem_filter.mp (Finset.min'_mem SB ⟨_, hlastSB⟩)
  have ht₀_lt_t₁ : t₀.val < t₁.val :=
    lt_of_le_of_ne ht₀t₁ (Fin.val_ne_of_ne fun h ↦ by
      have hge : K + 2 ≤ (w t₁).val := hwt₁_ge; rw [← h] at hge; omega)
  have hlt_B : ∀ t : Fin L, t₀ ≤ t → t < t₁ → (w t).val < K + 2 := by
    intro t h1 h2; by_contra hge
    have hle : t₁.val ≤ t.val := Finset.min'_le SB t
      (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h1, not_lt.mp hge⟩)
    have hlt' : t.val < t₁.val := h2; omega
  have hwt₁_eq : (w t₁).val = K + 2 := by
    let t1p : Fin L := ⟨t₁.val - 1, by have := t₁.isLt; omega⟩
    have hp := hlt_B t1p (by change t₀.val ≤ t₁.val - 1; omega)
      (by change t₁.val - 1 < t₁.val; omega)
    have hadj := hw.adj (i := t1p) (j := t₁) (by dsimp [t1p]; omega) (by dsimp [t1p]; omega)
    have h1 := hadj.1; have h2 := hadj.2; have hge : K + 2 ≤ (w t₁).val := hwt₁_ge; omega
  let SA : Finset (Fin L) := Finset.univ.filter (fun t ↦ t₀ ≤ t ∧ t ≤ t₁ ∧ (w t).val ≤ J - 2)
  have ht₀SA : t₀ ∈ SA := Finset.mem_filter.mpr ⟨Finset.mem_univ _, le_rfl, ht₀t₁, ht₀A⟩
  let a := SA.max' ⟨t₀, ht₀SA⟩
  obtain ⟨_, ht₀a, hat₁, hwa_le⟩ := Finset.mem_filter.mp (Finset.max'_mem SA ⟨t₀, ht₀SA⟩)
  have ha_lt_t₁ : a.val < t₁.val :=
    lt_of_le_of_ne hat₁ (Fin.val_ne_of_ne fun h ↦ by
      have hle : (w a).val ≤ J - 2 := hwa_le; rw [h, hwt₁_eq] at hle; omega)
  have hgt_A : ∀ t : Fin L, a < t → t ≤ t₁ → J - 2 < (w t).val := by
    intro t h1 h2; by_contra hle
    have hle' : t.val ≤ a.val := Finset.le_max' SA t
      (Finset.mem_filter.mpr ⟨Finset.mem_univ _, le_trans ht₀a h1.le, h2, not_lt.mp hle⟩)
    have hlt' : a.val < t.val := h1; omega
  have hwa_eq : (w a).val = J - 2 := by
    let an : Fin L := ⟨a.val + 1, by have := t₁.isLt; omega⟩
    have hn := hgt_A an (by change a.val < a.val + 1; omega) (by change a.val + 1 ≤ t₁.val; omega)
    have hadj := hw.adj (i := a) (j := an) (by dsimp only [an]; omega) (by dsimp only [an]; omega)
    have h1 := hadj.1; have h2 := hadj.2; have hle : (w a).val ≤ J - 2 := hwa_le; omega
  obtain ⟨u, v, hau, huv, hvt₁, hwu, hwv⟩ := (hcr a t₁ hat₁).1 (by rw [hwa_eq, hwt₁_eq]; omega)
  rw [hwt₁_eq] at hwu; rw [hwa_eq] at hwv
  have hu_lt_t₁ : u.val < t₁.val :=
    lt_of_le_of_ne (le_trans huv hvt₁) (Fin.val_ne_of_ne fun h ↦ by
      have hv_eq : v = t₁ := le_antisymm hvt₁ (h ▸ huv); rw [hv_eq, hwt₁_eq] at hwv; omega)
  have hv_lt_t₁ : v.val < t₁.val :=
    lt_of_le_of_ne hvt₁ (Fin.val_ne_of_ne fun h ↦ by rw [h, hwt₁_eq] at hwv; omega)
  obtain ⟨Ψ_rec, hrec0, hrecL, hrecW, hrecE⟩ := ih t₁ ht₀_lt_t₁ (by omega)
  let f34 : Fin L → Fin M := fun t ↦ if t ≤ t₁ then leg3 t else Ψ_rec t
  let f234 : Fin L → Fin M := fun t ↦ if t ≤ v then leg2 t else f34 t
  let Ψ : Fin L → Fin M := fun t ↦ if t ≤ u then leg1 t else f234 t
  have h34_walk : ∀ i (hi : i + 1 < L), t₀.val ≤ i →
      (f34 ⟨i, by omega⟩).val ≤ (f34 ⟨i + 1, hi⟩).val + 1 ∧
      (f34 ⟨i + 1, hi⟩).val ≤ (f34 ⟨i, by omega⟩).val + 1 :=
    isWalk_glue (f := leg3) (g := Ψ_rec) (c := t₁)
      (Fin.ext (by dsimp only [leg3]; rw [hrec0]; omega))
      (fun i hi _ _ ↦ by have ⟨h1, h2⟩ := hw i hi; dsimp only [leg3]; omega) hrecW
  have h234_walk : ∀ i (hi : i + 1 < L), t₀.val ≤ i →
      (f234 ⟨i, by omega⟩).val ≤ (f234 ⟨i + 1, hi⟩).val + 1 ∧
      (f234 ⟨i + 1, hi⟩).val ≤ (f234 ⟨i, by omega⟩).val + 1 :=
    isWalk_glue (f := leg2) (g := f34) (c := v)
      (Fin.ext (by dsimp only [f34]; simp only [hvt₁, ↓reduceIte]; dsimp only [leg2, leg3]; omega))
      (fun i hi _ _ ↦ by have ⟨h1, h2⟩ := hw i hi; dsimp only [leg2]; omega)
      (fun i hi hvi ↦ h34_walk i hi
        (by have : t₀.val ≤ v.val := le_trans ht₀a (le_trans hau huv); omega))
  have hΨ_walk : ∀ i (hi : i + 1 < L), t₀.val ≤ i →
      (Ψ ⟨i, by omega⟩).val ≤ (Ψ ⟨i + 1, hi⟩).val + 1 ∧
      (Ψ ⟨i + 1, hi⟩).val ≤ (Ψ ⟨i, by omega⟩).val + 1 :=
    isWalk_glue (f := leg1) (g := f234) (c := u)
      (Fin.ext (by dsimp only [f234]; simp only [huv, ↓reduceIte]; dsimp only [leg1, leg2]; omega))
      (fun i hi _ _ ↦ by have ⟨h1, h2⟩ := hw i hi; dsimp only [leg1]; omega)
      (fun i hi hui ↦ h234_walk i hi (by have : t₀.val ≤ u.val := le_trans ht₀a hau; omega))
  refine ⟨Ψ, ?_, ?_, hΨ_walk, ?_⟩
  · have ht₀u : t₀ ≤ u := le_trans ht₀a hau
    dsimp only [Ψ]; simp only [ht₀u, ↓reduceIte]; dsimp only [leg1]; omega
  · by_cases ht₁L : t₁.val = L - 1
    · have heq : (⟨L - 1, by omega⟩ : Fin L) = t₁ := Fin.ext ht₁L.symm
      rw [heq]; dsimp only [Std.le_refl, Ψ, f234, f34]
      have h1 : ¬(t₁ ≤ u) := not_le.mpr hu_lt_t₁
      have h2 : ¬(t₁ ≤ v) := not_le.mpr hv_lt_t₁
      simp only [h1, h2, le_rfl, ↓reduceIte]
      have hleg3 : (leg3 t₁).val = (Ψ_rec t₁).val := by dsimp only [leg3]; rw [hrec0]; omega
      rw [hleg3, ← heq, hrecL]
    · have ht₁lt : t₁.val < L - 1 := by have := t₁.isLt; omega
      have h1 : ¬((⟨L - 1, by omega⟩ : Fin L) ≤ u) := by change ¬(L - 1 ≤ u.val); omega
      have h2 : ¬((⟨L - 1, by omega⟩ : Fin L) ≤ v) := by change ¬(L - 1 ≤ v.val); omega
      have h3 : ¬((⟨L - 1, by omega⟩ : Fin L) ≤ t₁) := by change ¬(L - 1 ≤ t₁.val); omega
      dsimp only [Ψ, f234, f34]
      simp only [h1, h2, h3, ↓reduceIte, hrecL]
  · intro t ht₀t
    dsimp only [Ψ, f234, f34]
    by_cases htu : t ≤ u
    · simp only [htu, ↓reduceIte]
      have hval : (nFold N K J hJK (by omega) (leg1 t)).val = min (w t).val K := by
        exact nFold_leg1 hJK ((Nat.le_add_right K 2).trans hKN) (w t).val rfl
      rw [hval]; have := hlt_B t ht₀t (lt_of_le_of_lt htu hu_lt_t₁); omega
    · simp only [htu, ↓reduceIte]
      by_cases htv : t ≤ v
      · simp only [htv, ↓reduceIte]
        have hval : (nFold N K J hJK (by omega) (leg2 t)).val = max J (min (w t).val K) := by
          exact nFold_leg2 hJK ((Nat.le_add_right K 2).trans hKN) (w t).val rfl
        rw [hval]
        have hlt := hlt_B t ht₀t (lt_of_le_of_lt htv hv_lt_t₁)
        have hgt := hgt_A t (lt_of_le_of_lt hau (not_le.mp htu)) (le_trans htv hvt₁)
        omega
      · simp only [htv, ↓reduceIte]
        by_cases htt₁ : t ≤ t₁
        · simp only [htt₁, ↓reduceIte]
          have hval : (nFold N K J hJK (by omega) (leg3 t)).val = max J (w t).val := by
            exact nFold_leg3 hJK ((Nat.le_add_right K 2).trans hKN) (w t).val rfl
          rw [hval]
          have hgt := hgt_A t (lt_of_le_of_lt (le_trans hau huv) (not_le.mp htv)) htt₁
          omega
        · simp only [htt₁, ↓reduceIte]; exact hrecE t (not_le.mp htt₁).le

/-- Helper: one downward-crossing step (`mode = true`) of lifting a 2-crooked walk through
`nFold N K J`. -/
private theorem nFold_lift_step_true {N K J L : ℕ} (hJ : 2 ≤ J) (hJK : J < K) (hKN : K + 2 ≤ N)
    (hL : 2 ≤ L) {w : Fin L → Fin (N + 1)} (hw : IsWalk w) (hcr : TwoCrooked w)
    (hw1 : (w ⟨L - 1, by omega⟩).val = N) (t₀ : Fin L) (ht₀B : K + 2 ≤ (w t₀).val)
    (ih : ∀ (t₁ : Fin L), t₀.val < t₁.val → (w t₁).val ≤ J - 2 →
      ∃ Ψ : Fin L → Fin (N + 2 * (K - J) + 1),
        (Ψ t₁).val = (w t₁).val ∧
        (Ψ ⟨L - 1, by omega⟩).val = N + 2 * (K - J) ∧
        (∀ i (hi : i + 1 < L), t₁.val ≤ i →
          (Ψ ⟨i, by omega⟩).val ≤ (Ψ ⟨i + 1, hi⟩).val + 1 ∧
          (Ψ ⟨i + 1, hi⟩).val ≤ (Ψ ⟨i, by omega⟩).val + 1) ∧
        (∀ t : Fin L, t₁ ≤ t →
          (w t).val ≤ (nFold N K J hJK (by omega) (Ψ t)).val + 2 ∧
          (nFold N K J hJK (by omega) (Ψ t)).val ≤ (w t).val + 2)) :
    ∃ Ψ : Fin L → Fin (N + 2 * (K - J) + 1),
      (Ψ t₀).val = 2 * (K - J) + (w t₀).val ∧
      (Ψ ⟨L - 1, by omega⟩).val = N + 2 * (K - J) ∧
      (∀ i (hi : i + 1 < L), t₀.val ≤ i →
        (Ψ ⟨i, by omega⟩).val ≤ (Ψ ⟨i + 1, hi⟩).val + 1 ∧
        (Ψ ⟨i + 1, hi⟩).val ≤ (Ψ ⟨i, by omega⟩).val + 1) ∧
      (∀ t : Fin L, t₀ ≤ t →
        (w t).val ≤ (nFold N K J hJK (by omega) (Ψ t)).val + 2 ∧
        (nFold N K J hJK (by omega) (Ψ t)).val ≤ (w t).val + 2) := by
  let M : ℕ := N + 2 * (K - J) + 1
  let leg1 : Fin L → Fin M := fun t ↦ ⟨min (w t).val K, by omega⟩
  let leg2 : Fin L → Fin M := fun t ↦ ⟨2 * K - max J (min (w t).val K), by omega⟩
  let leg3 : Fin L → Fin M := fun t ↦ ⟨2 * (K - J) + max J (w t).val, by have := (w t).isLt; omega⟩
  let SA : Finset (Fin L) := Finset.univ.filter (fun t ↦ t₀ ≤ t ∧ (w t).val ≤ J - 2)
  by_cases hSA : SA.Nonempty
  · let t₁ := SA.min' hSA
    obtain ⟨_, ht₀t₁, hwt₁_le⟩ := Finset.mem_filter.mp (Finset.min'_mem SA hSA)
    have ht₀_lt_t₁ : t₀.val < t₁.val :=
      lt_of_le_of_ne ht₀t₁ (Fin.val_ne_of_ne fun h ↦ by
        have hle : (w t₁).val ≤ J - 2 := hwt₁_le; rw [← h] at hle; omega)
    have hgt_A : ∀ t : Fin L, t₀ ≤ t → t < t₁ → J - 2 < (w t).val := by
      intro t h1 h2; by_contra hle
      have hle' : t₁.val ≤ t.val := Finset.min'_le SA t
        (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h1, not_lt.mp hle⟩)
      have hlt' : t.val < t₁.val := h2; omega
    have hwt₁_eq : (w t₁).val = J - 2 := by
      let t1p : Fin L := ⟨t₁.val - 1, by have := t₁.isLt; omega⟩
      have hp := hgt_A t1p (by change t₀.val ≤ t₁.val - 1; omega)
        (by change t₁.val - 1 < t₁.val; omega)
      have hadj := hw.adj (i := t1p) (j := t₁) (by dsimp [t1p]; omega) (by dsimp [t1p]; omega)
      have h1 := hadj.1; have h2 := hadj.2; have hle : (w t₁).val ≤ J - 2 := hwt₁_le; omega
    let SB : Finset (Fin L) := Finset.univ.filter (fun t ↦ t₀ ≤ t ∧ t ≤ t₁ ∧ K + 2 ≤ (w t).val)
    have ht₀SB : t₀ ∈ SB := Finset.mem_filter.mpr ⟨Finset.mem_univ _, le_rfl, ht₀t₁, ht₀B⟩
    let b := SB.max' ⟨t₀, ht₀SB⟩
    obtain ⟨_, ht₀b, hbt₁, hwb_ge⟩ := Finset.mem_filter.mp (Finset.max'_mem SB ⟨t₀, ht₀SB⟩)
    have hb_lt_t₁ : b.val < t₁.val :=
      lt_of_le_of_ne hbt₁ (Fin.val_ne_of_ne fun h ↦ by
        have hge : K + 2 ≤ (w b).val := hwb_ge; rw [h, hwt₁_eq] at hge; omega)
    have hlt_B : ∀ t : Fin L, b < t → t ≤ t₁ → (w t).val < K + 2 := by
      intro t h1 h2; by_contra hge
      have hle' : t.val ≤ b.val := Finset.le_max' SB t
        (Finset.mem_filter.mpr ⟨Finset.mem_univ _, le_trans ht₀b h1.le, h2, not_lt.mp hge⟩)
      have hlt' : b.val < t.val := h1; omega
    have hwb_eq : (w b).val = K + 2 := by
      let bn : Fin L := ⟨b.val + 1, by have := t₁.isLt; omega⟩
      have hn := hlt_B bn (by change b.val < b.val + 1; omega) (by change b.val + 1 ≤ t₁.val; omega)
      have hadj := hw.adj (i := b) (j := bn) (by dsimp only [bn]; omega) (by dsimp only [bn]; omega)
      have h1 := hadj.1; have h2 := hadj.2; have hge : K + 2 ≤ (w b).val := hwb_ge; omega
    obtain ⟨u, v, hbu, huv, hvt₁, hwu, hwv⟩ := (hcr b t₁ hbt₁).2 (by rw [hwb_eq, hwt₁_eq]; omega)
    rw [hwt₁_eq] at hwu; rw [hwb_eq] at hwv
    have hu_lt_t₁ : u.val < t₁.val :=
      lt_of_le_of_ne (le_trans huv hvt₁) (Fin.val_ne_of_ne fun h ↦ by
        have hv_eq : v = t₁ := le_antisymm hvt₁ (h ▸ huv); rw [hv_eq, hwt₁_eq] at hwv; omega)
    have hv_lt_t₁ : v.val < t₁.val :=
      lt_of_le_of_ne hvt₁ (Fin.val_ne_of_ne fun h ↦ by rw [h, hwt₁_eq] at hwv; omega)
    obtain ⟨Ψ_rec, hrec0, hrecL, hrecW, hrecE⟩ := ih t₁ ht₀_lt_t₁ (by omega)
    let f14 : Fin L → Fin M := fun t ↦ if t ≤ t₁ then leg1 t else Ψ_rec t
    let f214 : Fin L → Fin M := fun t ↦ if t ≤ v then leg2 t else f14 t
    let Ψ : Fin L → Fin M := fun t ↦ if t ≤ u then leg3 t else f214 t
    have h14_walk : ∀ i (hi : i + 1 < L), t₀.val ≤ i →
        (f14 ⟨i, by omega⟩).val ≤ (f14 ⟨i + 1, hi⟩).val + 1 ∧
        (f14 ⟨i + 1, hi⟩).val ≤ (f14 ⟨i, by omega⟩).val + 1 :=
      isWalk_glue (f := leg1) (g := Ψ_rec) (c := t₁)
        (Fin.ext (by dsimp only [leg1]; rw [hrec0]; omega))
        (fun i hi _ _ ↦ by have ⟨h1, h2⟩ := hw i hi; dsimp only [leg1]; omega) hrecW
    have h214_walk : ∀ i (hi : i + 1 < L), t₀.val ≤ i →
        (f214 ⟨i, by omega⟩).val ≤ (f214 ⟨i + 1, hi⟩).val + 1 ∧
        (f214 ⟨i + 1, hi⟩).val ≤ (f214 ⟨i, by omega⟩).val + 1 :=
      isWalk_glue (f := leg2) (g := f14) (c := v)
        (Fin.ext (by dsimp [f14]; simp only [hvt₁, ↓reduceIte]; dsimp [leg2, leg1]; omega))
        (fun i hi _ _ ↦ by have ⟨h1, h2⟩ := hw i hi; dsimp only [leg2]; omega)
        (fun i hi hvi ↦ h14_walk i hi
          (by have : t₀.val ≤ v.val := le_trans ht₀b (le_trans hbu huv); omega))
    have hΨ_walk : ∀ i (hi : i + 1 < L), t₀.val ≤ i →
        (Ψ ⟨i, by omega⟩).val ≤ (Ψ ⟨i + 1, hi⟩).val + 1 ∧
        (Ψ ⟨i + 1, hi⟩).val ≤ (Ψ ⟨i, by omega⟩).val + 1 :=
      isWalk_glue (f := leg3) (g := f214) (c := u)
        (Fin.ext (by dsimp [f214]; simp only [huv, ↓reduceIte]; dsimp [leg3, leg2]; omega))
        (fun i hi _ _ ↦ by have ⟨h1, h2⟩ := hw i hi; dsimp only [leg3]; omega)
        (fun i hi hui ↦ h214_walk i hi (by have : t₀.val ≤ u.val := le_trans ht₀b hbu; omega))
    have ht₁_lt_L : t₁.val < L - 1 := by
      have hne : t₁ ≠ ⟨L - 1, by omega⟩ := fun h ↦ by rw [h, hw1] at hwt₁_eq; omega
      have := t₁.isLt; have := Fin.val_ne_of_ne hne; dsimp only at this; omega
    refine ⟨Ψ, ?_, ?_, hΨ_walk, ?_⟩
    · have ht₀u : t₀ ≤ u := le_trans ht₀b hbu
      dsimp only [Ψ]; simp only [ht₀u, ↓reduceIte]; dsimp only [leg3]; omega
    · have h1 : ¬((⟨L - 1, by omega⟩ : Fin L) ≤ u) := by change ¬(L - 1 ≤ u.val); omega
      have h2 : ¬((⟨L - 1, by omega⟩ : Fin L) ≤ v) := by change ¬(L - 1 ≤ v.val); omega
      have h3 : ¬((⟨L - 1, by omega⟩ : Fin L) ≤ t₁) := by change ¬(L - 1 ≤ t₁.val); omega
      dsimp only [Ψ, f214, f14]
      simp only [h1, h2, h3, ↓reduceIte, hrecL]
    · intro t ht₀t
      dsimp only [Ψ, f214, f14]
      by_cases htu : t ≤ u
      · simp only [htu, ↓reduceIte]
        have hval : (nFold N K J hJK (by omega) (leg3 t)).val = max J (w t).val := by
          exact nFold_leg3 hJK ((Nat.le_add_right K 2).trans hKN) (w t).val rfl
        rw [hval]; have := hgt_A t ht₀t (lt_of_le_of_lt htu hu_lt_t₁); omega
      · simp only [htu, ↓reduceIte]
        by_cases htv : t ≤ v
        · simp only [htv, ↓reduceIte]
          have hval : (nFold N K J hJK (by omega) (leg2 t)).val = max J (min (w t).val K) := by
            exact nFold_leg2 hJK ((Nat.le_add_right K 2).trans hKN) (w t).val rfl
          rw [hval]
          have hgt := hgt_A t ht₀t (lt_of_le_of_lt htv hv_lt_t₁)
          have hlt := hlt_B t (lt_of_le_of_lt hbu (not_le.mp htu)) (le_trans htv hvt₁)
          omega
        · simp only [htv, ↓reduceIte]
          by_cases htt₁ : t ≤ t₁
          · simp only [htt₁, ↓reduceIte]
            have hval : (nFold N K J hJK (by omega) (leg1 t)).val = min (w t).val K := by
              exact nFold_leg1 hJK ((Nat.le_add_right K 2).trans hKN) (w t).val rfl
            rw [hval]
            have hlt := hlt_B t (lt_of_le_of_lt (le_trans hbu huv) (not_le.mp htv)) htt₁
            omega
          · simp only [htt₁, ↓reduceIte]; exact hrecE t (not_le.mp htt₁).le
  · have hgt_A : ∀ t : Fin L, t₀ ≤ t → J - 2 < (w t).val := by
      intro t ht; by_contra hle
      exact hSA ⟨t, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ht, not_lt.mp hle⟩⟩
    refine ⟨leg3, ?_, ?_, fun i hi _ ↦ by have ⟨h1, h2⟩ := hw i hi; dsimp only [leg3]; omega,
      fun t ht ↦ ?_⟩
    · dsimp only [leg3]; omega
    · dsimp only [leg3]; rw [hw1]; omega
    · have hval : (nFold N K J hJK (by omega) (leg3 t)).val = max J (w t).val := by
        exact nFold_leg3 hJK ((Nat.le_add_right K 2).trans hKN) (w t).val rfl
      rw [hval]; have := hgt_A t ht; omega

/-- Helper for lifting a 2-crooked walk through `nFold N K J` on a suffix `[t₀, L - 1]`. -/
private theorem nFold_lift_suffix {N K J L : ℕ} (hJ : 2 ≤ J) (hJK : J < K) (hKN : K + 2 ≤ N)
    (hL : 2 ≤ L) {w : Fin L → Fin (N + 1)} (hw : IsWalk w) (hcr : TwoCrooked w)
    (hw1 : (w ⟨L - 1, by omega⟩).val = N) :
    ∀ (d : ℕ) (t₀ : Fin L) (mode : Bool), L - 1 - t₀.val = d →
      (mode = false → (w t₀).val ≤ J - 2) →
      (mode = true → K + 2 ≤ (w t₀).val) →
      ∃ Ψ : Fin L → Fin (N + 2 * (K - J) + 1),
        (Ψ t₀).val = (if mode then 2 * (K - J) + (w t₀).val else (w t₀).val) ∧
        (Ψ ⟨L - 1, by omega⟩).val = N + 2 * (K - J) ∧
        (∀ i (hi : i + 1 < L), t₀.val ≤ i →
          (Ψ ⟨i, by omega⟩).val ≤ (Ψ ⟨i + 1, hi⟩).val + 1 ∧
          (Ψ ⟨i + 1, hi⟩).val ≤ (Ψ ⟨i, by omega⟩).val + 1) ∧
        (∀ t : Fin L, t₀ ≤ t →
          (w t).val ≤ (nFold N K J hJK (by omega) (Ψ t)).val + 2 ∧
          (nFold N K J hJK (by omega) (Ψ t)).val ≤ (w t).val + 2) := by
  intro d
  induction d using Nat.strong_induction_on with
  | ind d ih =>
    intro t₀ mode hd hfalse htrue
    cases mode
    · exact nFold_lift_step_false hJ hJK hKN hL hw hcr hw1 t₀ (hfalse rfl) fun t₁ hlt hB ↦
        ih (L - 1 - t₁.val) (by have := t₁.isLt; omega) t₁ true rfl
          (fun h ↦ by cases h) (fun _ ↦ hB)
    · exact nFold_lift_step_true hJ hJK hKN hL hw hcr hw1 t₀ (htrue rfl) fun t₁ hlt hA ↦
        ih (L - 1 - t₁.val) (by have := t₁.isLt; omega) t₁ false rfl
          (fun _ ↦ hA) (fun h ↦ by cases h)

/-- Full lift of a 2-crooked walk from `0` to `N` through `nFold N K J` with error at most `2`. -/
private theorem nFold_lift_twoCrooked {N K J L : ℕ} (hJ : 2 ≤ J) (hJK : J < K) (hKN : K + 2 ≤ N)
    (hL : 2 ≤ L) {w : Fin L → Fin (N + 1)} (hw : IsWalk w) (hcr : TwoCrooked w)
    (hw0 : (w ⟨0, by omega⟩).val = 0) (hw1 : (w ⟨L - 1, by omega⟩).val = N) :
    ∃ Ψ : Fin L → Fin (N + 2 * (K - J) + 1),
      IsWalk Ψ ∧
      (Ψ ⟨0, by omega⟩).val = 0 ∧
      (Ψ ⟨L - 1, by omega⟩).val = N + 2 * (K - J) ∧
      (∀ t : Fin L,
        (w t).val ≤ (nFold N K J hJK (by omega) (Ψ t)).val + 2 ∧
        (nFold N K J hJK (by omega) (Ψ t)).val ≤ (w t).val + 2) := by
  obtain ⟨Ψ, h0, h1, hW, hE⟩ := nFold_lift_suffix hJ hJK hKN hL hw hcr hw1 (L - 1)
    ⟨0, by omega⟩ false (by simp only [tsub_zero]) (fun _ ↦ by rw [hw0]; omega) (fun h ↦ by cases h)
  refine ⟨Ψ, fun i hi ↦ hW i hi (Nat.zero_le _), ?_, h1, fun t ↦ hE t (Nat.zero_le _)⟩
  simpa only [Fin.val_eq_zero_iff, Bool.false_eq_true, ↓reduceIte, hw0] using h0

/-- Rounding projection from the factor-10 N-fold to the base N-fold, with error at most `5`. -/
private def roundNFoldProj (N k j : ℕ) (hjk : j < k) (hkN : k ≤ N) :
    Fin (10 * N + 2 * ((10 * k - 3) - (10 * j + 3)) + 1) → Fin (N + 2 * (k - j) + 1) :=
  let K := 10 * k - 3
  let J := 10 * j + 3
  fun s ↦
    if h1 : s.val ≤ K then ⟨(s.val + 5) / 10, by omega⟩
    else if h2 : s.val ≤ 2 * K - J then ⟨2 * k - (2 * K - s.val + 5) / 10, by omega⟩
    else ⟨2 * (k - j) + (s.val - 2 * (K - J) + 5) / 10, by omega⟩

private theorem roundNFoldProj_props (N k j : ℕ) (hjk : j < k) (hkN : k ≤ N) :
    let K := 10 * k - 3
    let J := 10 * j + 3
    let ρ := roundNFoldProj N k j hjk hkN
    IsWalk ρ ∧
    (ρ ⟨0, by omega⟩).val = 0 ∧
    (ρ ⟨10 * N + 2 * (K - J), by omega⟩).val = N + 2 * (k - j) ∧
    (∀ s : Fin (10 * N + 2 * (K - J) + 1),
      (nFold (10 * N) K J (by omega) (by omega) s).val ≤
        10 * (nFold N k j hjk hkN (ρ s)).val + 5 ∧
      10 * (nFold N k j hjk hkN (ρ s)).val ≤
        (nFold (10 * N) K J (by omega) (by omega) s).val + 5) := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro i hi
    simp only [roundNFoldProj]
    split_ifs <;> dsimp only <;> omega
  · simp only [roundNFoldProj]; split_ifs <;> dsimp only <;> omega
  · simp only [roundNFoldProj]; split_ifs <;> dsimp only <;> omega
  · intro s
    by_cases h1 : s.val ≤ 10 * k - 3
    · have hρs : roundNFoldProj N k j hjk hkN s = ⟨(s.val + 5) / 10, by omega⟩ := by
        unfold roundNFoldProj; simp only [h1, ↓reduceDIte]
      rw [hρs]; unfold nFold; dsimp only
      have h1' : (s.val + 5) / 10 ≤ k := by omega
      simp only [h1, h1', ↓reduceDIte]; omega
    · by_cases h2 : s.val ≤ 2 * (10 * k - 3) - (10 * j + 3)
      · have hρs : roundNFoldProj N k j hjk hkN s =
            ⟨2 * k - (2 * (10 * k - 3) - s.val + 5) / 10, by omega⟩ := by
          unfold roundNFoldProj; simp only [h1, h2, ↓reduceDIte]
        rw [hρs]; unfold nFold; dsimp only
        simp only [h1, h2, ↓reduceDIte]
        split_ifs <;> dsimp only <;> omega
      · have hρs : roundNFoldProj N k j hjk hkN s =
            ⟨2 * (k - j) + (s.val - 2 * (10 * k - 3 - (10 * j + 3)) + 5) / 10, by omega⟩ := by
          unfold roundNFoldProj; simp only [h1, h2, ↓reduceDIte]
        rw [hρs]; unfold nFold; dsimp only
        simp only [h1, h2, ↓reduceDIte]
        split_ifs <;> dsimp only <;> omega

/-- Universal N-fold decomposition: any non-monotone 1-Lipschitz walk from `0` to `N` factors
through a single N-fold `nFold N k j` with strictly smaller excess `M - N`. -/
private theorem exists_nFold_decomp {N M : ℕ} (_hN : 1 ≤ N) (hM : 1 ≤ M)
    {p : Fin (M + 1) → Fin (N + 1)} (hp : IsWalk p)
    (hp0 : (p ⟨0, by omega⟩).val = 0) (hpM : (p ⟨M, by omega⟩).val = N)
    (hnotMono : ¬Monotone p) :
    ∃ (j k : ℕ) (hjk : j < k) (hkN : k ≤ N),
      N + 2 * (k - j) ≤ M ∧
      ∃ p' : Fin (M + 1) → Fin (N + 2 * (k - j) + 1),
        IsWalk p' ∧
        (p' ⟨0, by omega⟩).val = 0 ∧
        (p' ⟨M, by omega⟩).val = N + 2 * (k - j) ∧
        (∀ t : Fin (M + 1), nFold N k j hjk hkN (p' t) = p t) := by
  let S : Finset (Fin (M + 1) × Fin (M + 1)) :=
    Finset.univ.filter (fun ab ↦ ab.1 < ab.2 ∧ (p ab.2).val < (p ab.1).val)
  have hS : S.Nonempty := by
    by_contra hne
    apply hnotMono
    intro a b hab
    by_contra hlt
    have hlt' : (p b).val < (p a).val := not_le.mp hlt
    have hab' : a < b := lt_of_le_of_ne hab (fun h ↦ by subst h; exact lt_irrefl _ hlt')
    exact hne ⟨(a, b), Finset.mem_filter.mpr ⟨Finset.mem_univ _, hab', hlt'⟩⟩
  obtain ⟨⟨t₁, t₂⟩, hmem, hmax⟩ :=
    Finset.exists_max_image S (fun ab ↦ (p ab.1).val - (p ab.2).val) hS
  obtain ⟨_, ht₁t₂, hpt₂t₁⟩ := Finset.mem_filter.mp hmem
  let k : ℕ := (p t₁).val
  let j : ℕ := (p t₂).val
  have hjk : j < k := hpt₂t₁
  have hkN : k ≤ N := by have := (p t₁).isLt; omega
  have hle_k : ∀ t : Fin (M + 1), t ≤ t₂ → (p t).val ≤ k := by
    intro t htt₂
    by_contra hgt
    have hlt' : t < t₂ := lt_of_le_of_ne htt₂ (fun h ↦ by subst h; omega)
    have htS : (t, t₂) ∈ S := Finset.mem_filter.mpr
      ⟨Finset.mem_univ _, hlt', by dsimp only; omega⟩
    have hle := hmax (t, t₂) htS
    dsimp only [k, j] at hle ⊢; omega
  have hge_j : ∀ t : Fin (M + 1), t₁ ≤ t → j ≤ (p t).val := by
    intro t ht₁t
    by_contra hlt
    have hlt' : t₁ < t := lt_of_le_of_ne ht₁t (fun h ↦ by subst h; omega)
    have htS : (t₁, t) ∈ S := Finset.mem_filter.mpr
      ⟨Finset.mem_univ _, hlt', by dsimp only; omega⟩
    have hle := hmax (t₁, t) htS
    dsimp only [k, j] at hle ⊢; omega
  have hwalk_dist : ∀ a b : Fin (M + 1), a ≤ b →
      (p a).val ≤ (p b).val + (b.val - a.val) ∧ (p b).val ≤ (p a).val + (b.val - a.val) := by
    intro a b hab
    have hstep : ∀ d : ℕ, (hd : a.val + d < M + 1) →
        (p a).val ≤ (p ⟨a.val + d, hd⟩).val + d ∧ (p ⟨a.val + d, hd⟩).val ≤ (p a).val + d := by
      intro d hd
      induction d with
      | zero => simp only [add_zero, Fin.eta, Std.le_refl, and_self]
      | succ d ih =>
        have ⟨h1, h2⟩ := ih (by omega)
        have ⟨h3, h4⟩ := hp (a.val + d) hd
        have heq : (⟨a.val + (d + 1), hd⟩ : Fin (M + 1)) = ⟨a.val + d + 1, by omega⟩ :=
          Fin.ext (by dsimp only; omega)
        rw [heq]; omega
    have := hstep (b.val - a.val) (by have := b.isLt; omega)
    have hbeq : (⟨a.val + (b.val - a.val), by have := b.isLt; omega⟩ : Fin (M + 1)) = b :=
      Fin.ext (by dsimp only; have : a.val ≤ b.val := hab; omega)
    simpa only [hbeq] using this
  have hM_ge : N + 2 * (k - j) ≤ M := by
    have h1 := (hwalk_dist ⟨0, by omega⟩ t₁ (Nat.zero_le _)).2
    have h2 := (hwalk_dist t₁ t₂ ht₁t₂.le).1
    have h3 := (hwalk_dist t₂ ⟨M, by omega⟩ (by change t₂.val ≤ M; have := t₂.isLt; omega)).2
    have hlt12 : t₁.val < t₂.val := ht₁t₂
    have ht2M : t₂.val ≤ M := by have := t₂.isLt; omega
    dsimp only at h1 h2 h3
    rw [hp0] at h1; rw [hpM] at h3
    have hk_eq : (p t₁).val = k := rfl
    have hj_eq : (p t₂).val = j := rfl
    omega
  let Klen : ℕ := N + 2 * (k - j) + 1
  let f1 : Fin (M + 1) → Fin Klen := fun t ↦ ⟨min (p t).val k, by omega⟩
  let f2 : Fin (M + 1) → Fin Klen := fun t ↦ ⟨2 * k - max j (min (p t).val k), by omega⟩
  let f3 : Fin (M + 1) → Fin Klen := fun t ↦
    ⟨2 * (k - j) + max j (p t).val, by have := (p t).isLt; omega⟩
  let f23 : Fin (M + 1) → Fin Klen := fun t ↦ if t ≤ t₂ then f2 t else f3 t
  let p' : Fin (M + 1) → Fin Klen := fun t ↦ if t ≤ t₁ then f1 t else f23 t
  have h23_walk : ∀ i (hi : i + 1 < M + 1), (0 : ℕ) ≤ i →
      (f23 ⟨i, by omega⟩).val ≤ (f23 ⟨i + 1, hi⟩).val + 1 ∧
      (f23 ⟨i + 1, hi⟩).val ≤ (f23 ⟨i, by omega⟩).val + 1 :=
    isWalk_glue (t₀ := ⟨0, by omega⟩) (f := f2) (g := f3) (c := t₂)
      (Fin.ext (by dsimp only [f2, j, f3]; omega))
      (fun i hi _ _ ↦ by have ⟨h1, h2⟩ := hp i hi; dsimp only [f2]; omega)
      (fun i hi _ ↦ by have ⟨h1, h2⟩ := hp i hi; dsimp only [f3]; omega)
  have hp'_walk : IsWalk p' := fun i hi ↦
    isWalk_glue (t₀ := ⟨0, by omega⟩) (f := f1) (g := f23) (c := t₁)
      (Fin.ext (by dsimp [f23]; simp only [ht₁t₂.le, ↓reduceIte]; dsimp [f1, f2, k]; omega))
      (fun i hi _ _ ↦ by have ⟨h1, h2⟩ := hp i hi; dsimp only [f1]; omega)
      (fun i hi _ ↦ h23_walk i hi (Nat.zero_le _)) i hi (Nat.zero_le _)
  refine ⟨j, k, hjk, hkN, hM_ge, p', hp'_walk, ?_, ?_, ?_⟩
  · have h0t₁ : (⟨0, by omega⟩ : Fin (M + 1)) ≤ t₁ := Nat.zero_le _
    change (if (⟨0, by omega⟩ : Fin (M + 1)) ≤ t₁
      then f1 ⟨0, by omega⟩ else f23 ⟨0, by omega⟩).val = 0
    simp only [h0t₁, ↓reduceIte, f1]; rw [hp0]; omega
  · dsimp only [p', f23]
    by_cases h1 : (⟨M, by omega⟩ : Fin (M + 1)) ≤ t₁
    · exfalso; have h1' : M ≤ t₁.val := h1; have h12 : t₁.val < t₂.val := ht₁t₂
      have h2' := t₂.isLt; omega
    · simp only [h1, ↓reduceIte]
      by_cases h2 : (⟨M, by omega⟩ : Fin (M + 1)) ≤ t₂
      · have heq : (⟨M, by omega⟩ : Fin (M + 1)) = t₂ :=
          le_antisymm h2 (by change t₂.val ≤ M; have := t₂.isLt; omega)
        have hjN : j = N := by dsimp only [j]; rw [← heq]; exact hpM
        omega
      · simp only [h2, ↓reduceIte]; dsimp only [f3]; rw [hpM]; omega
  · intro t
    apply Fin.ext
    dsimp only [p', f23]
    by_cases h1 : t ≤ t₁
    · simp only [h1, ↓reduceIte]
      have hle := hle_k t (le_trans h1 ht₁t₂.le)
      unfold nFold; dsimp [f1]; split_ifs <;> dsimp only <;> omega
    · simp only [h1, ↓reduceIte]
      by_cases h2 : t ≤ t₂
      · simp only [h2, ↓reduceIte]
        have hle := hle_k t h2
        have hge := hge_j t (not_le.mp h1).le
        unfold nFold; dsimp [f2]; split_ifs <;> dsimp only <;> omega
      · simp only [h2, ↓reduceIte]
        have hge := hge_j t (le_trans ht₁t₂.le (not_le.mp h2).le)
        unfold nFold; dsimp [f3]; split_ifs <;> dsimp only <;> omega

/-- One-step zero-error realization of `nFold N k j` inside a taut covering chain `D`. -/
private theorem TautCoverChain.exists_nFold_realization {X : Type*} [MetricSpace X]
    [CompactSpace X] [ConnectedSpace X] (hNest : HasNestedSubcontinua X)
    {x₀ x₁ : X}
    (hchain : ∀ ε > 0, ∃ E : TautCoverChain X, E.HasMesh ε ∧
      (∀ s : Fin E.length, x₀ ∈ E.link s → s.val = 0) ∧
      (∀ s : Fin E.length, x₁ ∈ E.link s → s.val = E.length - 1))
    (D : TautCoverChain X) (hD : 2 ≤ D.length)
    (hx₀ : ∀ s : Fin D.length, x₀ ∈ D.link s → s.val = 0)
    (hx₁ : ∀ s : Fin D.length, x₁ ∈ D.link s → s.val = D.length - 1)
    {j k : ℕ} (hjk : j < k) (hkN : k ≤ D.length - 1) :
    ∃ (C : TautCoverChain X) (hClen : C.length = D.length - 1 + 2 * (k - j) + 1),
      (∀ s : Fin C.length, x₀ ∈ C.link s → s.val = 0) ∧
      (∀ s : Fin C.length, x₁ ∈ C.link s → s.val = C.length - 1) ∧
      (∀ i : Fin C.length,
        closure (C.link i) ⊆ D.link ⟨(nFold (D.length - 1) k j hjk hkN
          ⟨i.val, by have := i.isLt; omega⟩).val,
          by have := (nFold (D.length - 1) k j hjk hkN
            ⟨i.val, by have := i.isLt; omega⟩).isLt; omega⟩) := by
  let N := D.length - 1
  obtain ⟨G, hGlen, hGx₀, hGx₁, hGcl⟩ := D.exists_factor10_subdivision hD hx₀ hx₁
  obtain ⟨δ₁, hδ₁, href⟩ := G.exists_fine_refinement_walk
  obtain ⟨δ₂, hδ₂, hcr⟩ := G.exists_twoCrooked_mesh hNest
  obtain ⟨E, hEmesh, hEx₀, hEx₁⟩ := hchain (min δ₁ δ₂) (lt_min hδ₁ hδ₂)
  have hE1 : E.HasMesh δ₁ := fun i x hx y hy ↦ (hEmesh i x hx y hy).trans_le (min_le_left _ _)
  have hE2 : E.HasMesh δ₂ := fun i x hx y hy ↦ (hEmesh i x hx y hy).trans_le (min_le_right _ _)
  obtain ⟨w0, hw0_walk, hw0_sub, hw0_uniq⟩ := href E hE1
  have hw0_cr : TwoCrooked w0 := hcr E w0 hE2 hw0_walk hw0_sub
  let castG : Fin G.length ≃ Fin (10 * N + 1) := finCongr hGlen
  let w : Fin E.length → Fin (10 * N + 1) := fun t ↦ castG (w0 t)
  have hw_val : ∀ t, (w t).val = (w0 t).val := fun _ ↦ rfl
  have hw_walk : IsWalk w := hw0_walk
  have hw_cr : TwoCrooked w := hw0_cr
  have hE_len2 : 2 ≤ E.length := by
    by_contra hlt
    have hE1' : E.length = 1 := by have := E.length_pos; omega
    obtain ⟨t₀, ht₀⟩ := E.exists_mem x₀
    obtain ⟨t₁, ht₁⟩ := E.exists_mem x₁
    have ht_eq : t₀ = t₁ := Fin.ext (by have := t₀.isLt; have := t₁.isLt; omega)
    have h0 : w0 t₀ = ⟨0, by omega⟩ := hw0_uniq x₀ t₀ ⟨0, by omega⟩ ht₀
      (fun s hs ↦ Fin.ext (hGx₀ s hs))
    have h1 : w0 t₁ = ⟨G.length - 1, by omega⟩ := hw0_uniq x₁ t₁ ⟨G.length - 1, by omega⟩ ht₁
      (fun s hs ↦ Fin.ext (hGx₁ s hs))
    rw [ht_eq] at h0
    have := congrArg Fin.val (h0.symm.trans h1)
    dsimp only at this; omega
  have hw_zero : (w ⟨0, by omega⟩).val = 0 := by
    obtain ⟨t₀, ht₀⟩ := E.exists_mem x₀
    have ht₀_eq : t₀ = ⟨0, by omega⟩ := Fin.ext (hEx₀ t₀ ht₀)
    have h0 : w0 t₀ = ⟨0, by omega⟩ := hw0_uniq x₀ t₀ ⟨0, by omega⟩ ht₀
      (fun s hs ↦ Fin.ext (hGx₀ s hs))
    rw [hw_val, ← ht₀_eq, h0]
  have hw_last : (w ⟨E.length - 1, by omega⟩).val = 10 * N := by
    obtain ⟨t₁, ht₁⟩ := E.exists_mem x₁
    have ht₁_eq : t₁ = ⟨E.length - 1, by omega⟩ := Fin.ext (hEx₁ t₁ ht₁)
    have h1 : w0 t₁ = ⟨G.length - 1, by omega⟩ := hw0_uniq x₁ t₁ ⟨G.length - 1, by omega⟩ ht₁
      (fun s hs ↦ Fin.ext (hGx₁ s hs))
    rw [hw_val, ← ht₁_eq, h1]; dsimp only; omega
  let K := 10 * k - 3
  let J := 10 * j + 3
  obtain ⟨Ψ, hΨ_walk, hΨ_0, hΨ_last, hΨ_err⟩ :=
    nFold_lift_twoCrooked (N := 10 * N) (K := K) (J := J)
      (by omega) (by omega) (by omega) hE_len2 hw_walk hw_cr hw_zero hw_last
  let ρ := roundNFoldProj N k j hjk hkN
  have ⟨hρ_walk, hρ_0, hρ_last, hρ_err⟩ := roundNFoldProj_props N k j hjk hkN
  let ψ : Fin E.length → Fin (N + 2 * (k - j) + 1) := ρ ∘ Ψ
  have hψ_walk : IsWalk ψ := hρ_walk.comp hΨ_walk
  have hψ_0 : (ψ ⟨0, by omega⟩).val = 0 := by
    dsimp only [comp_apply, ψ]
    have hEq : Ψ ⟨0, by omega⟩ = ⟨0, by omega⟩ := Fin.ext hΨ_0
    rw [hEq]; exact hρ_0
  have hψ_last : (ψ ⟨E.length - 1, by omega⟩).val = N + 2 * (k - j) := by
    dsimp only [comp_apply, ψ]
    have hEq : Ψ ⟨E.length - 1, by omega⟩ = ⟨10 * N + 2 * (K - J), by omega⟩ := Fin.ext hΨ_last
    rw [hEq]; exact hρ_last
  have hψ_surj : Function.Surjective ψ :=
    hψ_walk.surjective_of_endpoints (by omega) (by omega) hψ_0 hψ_last
  let C := E.consolidate (Nat.succ_pos _) ψ hψ_walk hψ_surj
  refine ⟨C, rfl, ?_, ?_, ?_⟩
  · intro s hs
    obtain ⟨t, rfl, hxt⟩ := mem_iUnion₂.mp hs
    have ht0 : t = ⟨0, by omega⟩ := Fin.ext (hEx₀ t hxt)
    rw [ht0]; exact hψ_0
  · intro s hs
    obtain ⟨t, rfl, hxt⟩ := mem_iUnion₂.mp hs
    have ht1 : t = ⟨E.length - 1, by omega⟩ := Fin.ext (hEx₁ t hxt)
    rw [ht1]; exact hψ_last
  · intro i x hx
    have hcl_eq : closure (C.link i) =
        ⋃ (t : Fin E.length), ⋃ (_ : ψ t = i), closure (E.link t) := by
      dsimp only [Nat.succ_eq_add_one, consolidate, C]
      rw [closure_iUnion_of_finite]
      congr 1; ext t
      by_cases ht : ψ t = i
      · simp only [ht, closure_iUnion_of_finite, mem_iUnion, exists_prop]
      · simp only [ht, iUnion_of_empty, finite_empty, Finite.isClosed, IsClosed.closure_eq,
          mem_empty_iff_false]
    rw [hcl_eq] at hx
    obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.mp hx
    have hxG : x ∈ closure (G.link (w0 t)) := subset_closure (hw0_sub t hxt)
    have h1 := hΨ_err t
    have h2 := hρ_err (Ψ t)
    dsimp only [K, J] at h1
    let r : Fin D.length := ⟨(nFold N k j hjk hkN i).val,
      by have := (nFold N k j hjk hkN i).isLt; omega⟩
    have hqt : r.val = (nFold N k j hjk hkN (roundNFoldProj N k j hjk hkN (Ψ t))).val := by
      dsimp only [r]; congr 2; exact ht.symm
    have hD_sub := hGcl (w0 t) r
      (by rw [hqt]; change 10 * _ ≤ (w t).val + 8; omega)
      (by rw [hqt]; change (w t).val ≤ 10 * _ + 8; omega)
    exact hD_sub hxG

/-- Zero-error pattern realization: any 1-Lipschitz walk `p : Fin M → Fin D.length` fixing the
endpoints is realized by a taut covering chain `C` whose link closures lie inside `D.link (p j)`. -/
theorem TautCoverChain.exists_pattern_realization {X : Type*} [MetricSpace X]
    [CompactSpace X] [ConnectedSpace X] (hNest : HasNestedSubcontinua X)
    {x₀ x₁ : X}
    (hchain : ∀ ε > 0, ∃ E : TautCoverChain X, E.HasMesh ε ∧
      (∀ s : Fin E.length, x₀ ∈ E.link s → s.val = 0) ∧
      (∀ s : Fin E.length, x₁ ∈ E.link s → s.val = E.length - 1)) :
    ∀ (d : ℕ) (D : TautCoverChain X), 2 ≤ D.length →
      (∀ s : Fin D.length, x₀ ∈ D.link s → s.val = 0) →
      (∀ s : Fin D.length, x₁ ∈ D.link s → s.val = D.length - 1) →
      ∀ {M : ℕ} (hM : 2 ≤ M) (p : Fin M → Fin D.length),
        M - D.length = d → IsWalk p →
        (p ⟨0, by omega⟩).val = 0 →
        (p ⟨M - 1, by omega⟩).val = D.length - 1 →
        ∃ (C : TautCoverChain X) (hClen : C.length = M),
          (∀ s : Fin C.length, x₀ ∈ C.link s → s.val = 0) ∧
          (∀ s : Fin C.length, x₁ ∈ C.link s → s.val = C.length - 1) ∧
          (∀ j : Fin C.length,
            closure (C.link j) ⊆ D.link (p ⟨j.val, by have := j.isLt; omega⟩)) := by
  intro d
  induction d using Nat.strong_induction_on with
  | ind d ih =>
    intro D hD hx₀ hx₁ M hM p hd hp hp0 hp1
    by_cases hmono : Monotone p
    · exact D.exists_monotone_subdivision hD hx₀ hx₁ hM p hmono hp hp0 hp1
    · let N := D.length - 1
      let M' := M - 1
      have hN1 : 1 ≤ N := by omega
      have hM'1 : 1 ≤ M' := by omega
      let castD : Fin D.length ≃ Fin (N + 1) := finCongr (by omega)
      let castM : Fin (M' + 1) ≃ Fin M := finCongr (by omega)
      let p1 : Fin (M' + 1) → Fin (N + 1) := fun t ↦ castD (p (castM t))
      have hp1_walk : IsWalk p1 := fun i hi ↦ hp i (by omega)
      have hp1_0 : (p1 ⟨0, by omega⟩).val = 0 := hp0
      have hp1_last : (p1 ⟨M', by omega⟩).val = N := hp1
      have hp1_notMono : ¬Monotone p1 := by
        intro hm; apply hmono; intro a b hab
        exact hm (a := castM.symm a) (b := castM.symm b) hab
      obtain ⟨j, k, hjk, hkN, hM_ge, p2, hp2_walk, hp2_0, hp2_last, hp2_comp⟩ :=
        exists_nFold_decomp hN1 hM'1 hp1_walk hp1_0 hp1_last hp1_notMono
      obtain ⟨D', hD'len, hD'x₀, hD'x₁, hD'sub⟩ :=
        D.exists_nFold_realization hNest hchain hD hx₀ hx₁ hjk hkN
      let castD' : Fin (N + 2 * (k - j) + 1) ≃ Fin D'.length := finCongr hD'len.symm
      let p' : Fin M → Fin D'.length := fun t ↦ castD' (p2 (castM.symm t))
      have hp'_walk : IsWalk p' := fun i hi ↦ hp2_walk i (by omega)
      have hp'_0 : (p' ⟨0, by omega⟩).val = 0 := hp2_0
      have hp'_1 : (p' ⟨M - 1, by omega⟩).val = D'.length - 1 := by
        change (p2 ⟨M', by omega⟩).val = D'.length - 1; omega
      obtain ⟨C, hClen, hCx₀, hCx₁, hCsub⟩ :=
        ih (M - D'.length) (by omega) D' (by omega) hD'x₀ hD'x₁ hM p' rfl hp'_walk hp'_0 hp'_1
      refine ⟨C, hClen, hCx₀, hCx₁, fun t ↦ ?_⟩
      let tM : Fin M := ⟨t.val, by have := t.isLt; omega⟩
      have h1 : closure (C.link t) ⊆ D'.link (p' tM) := hCsub t
      have h2 : D'.link (p' tM) ⊆ D.link (p tM) := by
        have hsub := hD'sub (p' tM)
        have heq : nFold N k j hjk hkN ⟨(p' tM).val, by have := (p' tM).isLt; omega⟩ =
            castD (p tM) := by
          have hfin : (⟨(p' tM).val, by have := (p' tM).isLt; omega⟩ :
              Fin (N + 2 * (k - j) + 1)) = p2 (castM.symm tM) := rfl
          rw [hfin, hp2_comp (castM.symm tM)]
          simp only [Equiv.apply_symm_apply, p1]
        have hfinD : (⟨(nFold (D.length - 1) k j hjk hkN ⟨(p' tM).val,
            by have := (p' tM).isLt; omega⟩).val,
            by have := (nFold (D.length - 1) k j hjk hkN ⟨(p' tM).val,
              by have := (p' tM).isLt; omega⟩).isLt; omega⟩ : Fin D.length) = p tM :=
          Fin.ext (by simpa [castD, N] using congrArg Fin.val heq)
        exact subset_closure.trans (hfinD ▸ hsub)
      exact h1.trans h2


end TopologyByExample.PolishSpaces
