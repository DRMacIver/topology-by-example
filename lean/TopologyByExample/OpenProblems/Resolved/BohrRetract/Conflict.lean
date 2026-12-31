/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrRetract.Window

/-!
# The monochromatic square obstruction

Colour each pair by the slots giving a sum of two characters equal to
a lift. A monochromatic square forces two distinct parameters to have
lifts with equal doubles. This is impossible on the subgroup of doubles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrRetract

variable {D : Type} [AddCommGroup D] {H : AddSubgroup D} {r : D → H}

theorem patches (hD : ∀ x : D, 4 • x = 0) (hr : Tests r) :
    ∃ (m k : ℕ) (U : Set (Dual H)) (a : Dual H → Code m → Dual D)
      (W : Dual H → Fin k → Dual D), IsOpen U ∧ U.Nonempty ∧
      (∀ b ∈ U, ∀ i, (W b i).comp H.subtype = b) ∧
      ∀ c d : Dual H, c + d ∈ U → Persistent r m d →
        ∃ t : Code m × Code m × Fin k, a c t.1 + a d t.2.1 = W (c + d) t.2.2 := by
  classical
  obtain ⟨m, h⟩ := uniform hD hr
  choose y hy using h
  choose a ha using fun b ↦ annihilator hD (y b)
  obtain ⟨k, U, ho, hn, hw⟩ := list_bound hD hr m
  have hW (b : Dual H) : ∃ W, b ∈ U → (b, W) ∈ closure (Lists r m k) := by
    by_cases hb : b ∈ U
    · exact (hw b hb).imp fun _ h _ ↦ h
    exact ⟨0, fun h ↦ (hb h).elim⟩
  choose W hW using hW
  refine ⟨m, k, U, a, W, ho, hn, fun b hb ↦ still_lifts (hW _ hb), fun c d hcd hd ↦ ?_⟩
  obtain ⟨i, hi⟩ := still_covers (hW _ hcd) hd (hy c) (hy d)
  obtain ⟨u, v, hu, hv, he⟩ := split_character hi
  obtain ⟨j, rfl⟩ := ha c u hu
  obtain ⟨l, rfl⟩ := ha d v hv
  exact ⟨(j, l, i), he⟩

theorem equal_lifts (hh : ∀ v : H, ∃ x : D, 2 • x = v.val)
    {a b c d w z : Dual D} (h₁ : a + b = w) (h₂ : c + d = w)
    (h₃ : a + d = z) (h₄ : c + b = z) :
    w.comp H.subtype = z.comp H.subtype := by
  have he : w + w = z + z := by
    calc
      w + w = (a + b) + (c + d) := congrArg₂ (· + ·) h₁.symm h₂.symm
      _ = (a + d) + (c + b) := by abel
      _ = z + z := congrArg₂ (· + ·) h₃ h₄
  ext v
  obtain ⟨x, hx⟩ := hh v
  change w v.val = z v.val
  rw [← hx, two_smul, map_add, map_add]
  exact DFunLike.congr_fun he x

theorem conflict [Countable D] [Infinite H] (hD : ∀ x : D, 4 • x = 0)
    (hh : ∀ v : H, ∃ x : D, 2 • x = v.val) : ¬ Tests r := by
  intro hr
  have hH (v : H) : 2 • v = 0 := by
    obtain ⟨x, hx⟩ := hh v
    apply Subtype.ext
    change 2 • v.val = 0
    rw [← hx, ← mul_smul]
    exact hD _
  obtain ⟨m, k, U, a, W, ho, hn, he, hw⟩ := patches hD hr
  obtain ⟨I, hi, hI⟩ := square (Code m × Code m × Fin k)
  obtain ⟨x, y, hx, hu, hp, hs⟩ := grid hD hH r m ho hn I
  choose C hC using fun i j ↦ hw _ _ (hu i j) (hp j)
  obtain ⟨i, j, u, v, hne, h₁, h₂, h₃, h₄, h₅⟩ := hI C
  have huv := hC u v
  have hiv := hC i v
  have huj := hC u j
  rw [← h₃, ← hs i j u v h₁] at huv
  rw [← h₄] at hiv
  rw [← h₅, ← hs i v u j h₂] at huj
  have heq := equal_lifts hh (hC i j) huv hiv huj
  rw [he _ (hu i j), he _ (hu i v), hs i v u j h₂] at heq
  exact hne (hx (add_right_cancel heq))

end TopologyByExample.OpenProblems.Resolved.BohrRetract
