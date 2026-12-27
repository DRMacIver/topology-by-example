/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Iterands.LimitNames
public import TopologyByExample.Forcing.Cichon.Preparation.Generic
import Mathlib.Data.Fintype.EquivFin

/-!
# Ultrafilter limits for the eventually different forcing

Use common colors for a fixed stem and a fixed number of guards. Enumerating
the guards and taking limits slot by slot produces a condition. A strengthening
of this condition can be amalgamated with many of the original labels by
taking unions of guard sets. Only finitely many slots and coordinates matter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.Preparation.Stem

variable {B : Type u} [CompleteBooleanAlgebra B] {s : Set (RealName B)}

/-- If the longer stem obeys the shorter condition's guards then they are compatible. -/
theorem compatible (a b : Label 3 s) (h : a.stem <+: b.stem) {v : B}
    (hv : ∀ n, a.stem.length ≤ n → n < b.stem.length →
      ∀ x ∈ a.guards, v ≤ allowed 3 n (b.entry n) (x.val n)) :
    v ≤ ⨆ c : Label 3 s, c.compare b ⊓ c.compare a := by
  classical
  let c : Label 3 s := ⟨b.stem, b.guards ∪ a.guards, by omega⟩
  refine le_iSup_of_le c (le_inf ?_ ?_)
  · exact le_trans le_top
      (Label.compare_of_same_stem (a := c) (b := b) rfl Finset.subset_union_left).ge
  · exact Label.le_compare ⟨h, Finset.subset_union_right⟩ hv

/-- Form a limit guard by taking a limit in each coordinate. -/
def limitReal (T : BoundedLatticeHom (ℕ → B) B) (x : ℕ → RealName B) : RealName B :=
  fun n => limitNat T (fun m => x m n)

theorem exists_limit (T : BoundedLatticeHom (ℕ → B) B) (a : ℕ → Label 3 s)
    (hs : ∀ m, (a m).stem = (a 0).stem) {k : ℕ} (x : Fin k → ℕ → s)
    (hx : ∀ m y, y ∈ (a m).guards → ∃ j, x j m = y)
    (hl : ∀ j, limitReal T (fun m => (x j m).val) ∈ s) :
    ∃ l : Label 3 s, ∀ b : Label 3 s, b.compare l ≤
      T (fun m => ⨆ c : Label 3 s, c.compare b ⊓ c.compare (a m)) := by
  classical
  let g (j : Fin k) : s := ⟨limitReal T (fun m => (x j m).val), hl j⟩
  let l : Label 3 s := ⟨(a 0).stem, Finset.univ.image g, by omega⟩
  refine ⟨l, fun b => ?_⟩
  by_cases hb : b.Extends l
  swap
  · rw [Label.compare_of_not_extends hb]
    exact bot_le
  let r := Finset.Ico l.stem.length b.stem.length
  let w (n : ℕ) (j : Fin k) (m : ℕ) := allowed 3 n (b.entry n) ((x j m).val n)
  refine le_trans (b := T fun m => ⨅ n ∈ r, ⨅ j ∈ Finset.univ, w n j m) ?_ ?_
  · rw [map_finite T r (fun n m => ⨅ j ∈ Finset.univ, w n j m)]
    refine le_iInf₂ fun n hn => ?_
    rw [map_finite T Finset.univ (w n)]
    refine le_iInf₂ fun j hj => ?_
    have hgj : g j ∈ l.guards := Finset.mem_image_of_mem g hj
    exact (Label.compare_le (Finset.mem_Ico.mp hn).1 (Finset.mem_Ico.mp hn).2 hgj).trans
      (allowed_limit T (fun m => (x j m).val n) n (b.entry n))
  · refine OrderHomClass.mono T fun m => compatible (a m) b (by rw [hs m]; exact hb.1) ?_
    intro n hn hn' y hy
    obtain ⟨j, rfl⟩ := hx m y hy
    rw [hs m] at hn
    have hnr : n ∈ r := Finset.mem_Ico.mpr ⟨hn, hn'⟩
    exact (iInf₂_le n hnr).trans (iInf₂_le j (Finset.mem_univ j))

/-- A family closed under the indicated limits suffices for the argument. -/
theorem limits_of_closed (s : Set (RealName B))
    (h : ∀ T : BoundedLatticeHom (ℕ → B) B, (∀ b, T (fun _ => b) = b) →
      ∀ x : ℕ → RealName B, (∀ m, x m ∈ s) → limitReal T x ∈ s) :
    (step 3 s).Limits := by
  obtain ⟨code, hcode⟩ := exists_injective_nat (List ℕ × ℕ)
  refine ⟨fun a => code (a.stem, a.guards.card), ?_⟩
  intro T hT a ha
  have hs (m : ℕ) : (a m).stem = (a 0).stem := congrArg Prod.fst (hcode (ha m 0))
  have hk (m : ℕ) : (a m).guards.card = (a 0).guards.card :=
    congrArg Prod.snd (hcode (ha m 0))
  let e (m : ℕ) := Finset.equivFinOfCardEq (hk m)
  let x (j : Fin (a 0).guards.card) (m : ℕ) := ((e m).symm j).val
  refine exists_limit T a hs x ?_ (fun j => h T hT _ (fun m => (x j m).property))
  intro m y hy
  exact ⟨e m ⟨y, hy⟩, congrArg Subtype.val ((e m).symm_apply_apply ⟨y, hy⟩)⟩

/-- The full eventually different forcing admits limits in countably many classes. -/
theorem limits (B : Type u) [CompleteBooleanAlgebra B] :
    (step 3 (Set.univ : Set (RealName B))).Limits :=
  limits_of_closed _ (fun _ _ _ _ => Set.mem_univ _)

end TopologyByExample.Forcing.Preparation.Stem
