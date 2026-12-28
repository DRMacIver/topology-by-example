/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShoreSets.Arms

/-!
# Hereditary unicoherence of the folded arms

For a fold at height `c` with radius `r`, the interval through `c` and the
remaining interval starting at `c+r` have injective images meeting at a single
point. This description includes the possibility of no fold.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ShoreSets

/-- A closed interval with one symmetric fold is hereditarily unicoherent. -/
theorem coherent_fold {X : Type*} [TopologicalSpace X] [T2Space X] {g : ℝ → X}
    (hg : Continuous g) {c r : ℝ} (hc : 1 ≤ c) (hc' : c ≤ 3) (hr : 0 ≤ r)
    (hr' : r ≤ 1 / 2)
    (he : ∀ t ∈ Parameter, ∀ u ∈ Parameter, g t = g u ↔
      t = u ∨ t + u = 2 * c ∧ |t - c| ≤ r) : Coherent (g '' Parameter) := by
  have hl : Icc 0 c ⊆ Parameter := fun _ h ↦ ⟨h.1, by linarith [h.2]⟩
  have hu : Icc (c + r) 4 ⊆ Parameter := fun _ h ↦ ⟨by linarith [h.1], h.2⟩
  have hil : InjOn g (Icc 0 c) := by
    intro t ht u hu' h
    rcases (he t (hl ht) u (hl hu')).mp h with h | ⟨h, -⟩
    · exact h
    · linarith [ht.2, hu'.2]
  have hiu : InjOn g (Icc (c + r) 4) := by
    intro t ht u hu' h
    rcases (he t (hu ht) u (hu hu')).mp h with h | ⟨h, -⟩
    · exact h
    · linarith [ht.1, hu'.1]
  have hcov : g '' Parameter = g '' Icc 0 c ∪ g '' Icc (c + r) 4 := by
    refine Subset.antisymm ?_ (union_subset (image_mono hl) (image_mono hu))
    rintro _ ⟨t, ht, rfl⟩
    rcases le_total t c with h | h
    · exact Or.inl ⟨t, ⟨ht.1, h⟩, rfl⟩
    rcases le_total (c + r) t with h' | h'
    · exact Or.inr ⟨t, ⟨h', ht.2⟩, rfl⟩
    have hmem : 2 * c - t ∈ Icc 0 c := ⟨by linarith, by linarith⟩
    exact Or.inl ⟨_, hmem, (he _ (hl hmem) t ht).mpr
      (Or.inr ⟨by ring, abs_le.mpr ⟨by linarith, by linarith⟩⟩)⟩
  have hpoint : ∀ y ∈ g '' Icc 0 c ∩ g '' Icc (c + r) 4, y = g (c + r) := by
    rintro _ ⟨⟨t, ht, rfl⟩, u, hu', h⟩
    have heq : u = c + r := by
      rcases (he u (hu hu') t (hl ht)).mp h with h | ⟨-, hd⟩
      · linarith [ht.2, hu'.1]
      · linarith [hu'.1, (abs_le.mp hd).2]
    exact h.symm.trans (congrArg g heq)
  rw [hcov]
  exact (coherent_interval_image hg hil).union (coherent_interval_image hg hiu)
    (isCompact_Icc.image hg).isClosed (isCompact_Icc.image hg).isClosed
    (fun _ hx _ hy ↦ (hpoint _ hx).trans (hpoint _ hy).symm)

/-- Each arm is an arc or a triod, with preconnected intersections of subcontinua. -/
theorem coherent_arm (s : Index) : Coherent (arm s) := by
  obtain ⟨c, r, hc, hc', hr, hr', he⟩ := exists_fold s
  refine coherent_fold (continuous_arm s) hc hc' hr hr' fun t ht u hu ↦ ?_
  rw [point_eq_iff ht hu, he]
  exact ⟨fun h ↦ h.elim (fun h ↦ Or.inl (h.1.trans h.2.symm)) And.right,
    fun h ↦ Or.inr ⟨rfl, h⟩⟩

/-- Every two subcontinua of the quotient have connected or empty intersection. -/
theorem hereditarilyUnicoherent {A B : Set Space} (ha : IsCompact A)
    (pa : IsPreconnected A) (hb : IsCompact B) (pb : IsPreconnected B) :
    IsPreconnected (A ∩ B) :=
  bouquet.coherent coherent_arm ha pa hb pb

end TopologyByExample.ShoreSets
