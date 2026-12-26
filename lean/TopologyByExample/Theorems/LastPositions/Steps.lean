/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LastPositions.Limits

/-!
# Preserving possible labels at each finite step

A closed set whose trace on the countable core is relatively open can be
imposed temporarily. Each sufficiently late choice preserves every free label
that is still attainable after these temporary cuts. The uniform patch lemma
handles all but finitely many labels at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LastPositions

/-- A closed subset is used to represent a clopen trace on the final subspace. -/
def Admissible (A : Set C) := IsClosed A ∧ ∀ x ∈ D, x ∈ A → A ∈ 𝓝 x

/-- A matrix of closed tests clopen along the core. -/
abbrev Matrix := ℕ → ℕ → {A : Set C // Admissible A}

/-- The rows are eventually satisfied throughout the currently eligible set. -/
def Active (G : Set Test) (M : Matrix) :=
  ∀ n x, Eligible G x → ∀ᶠ k in atTop, x ∈ (M n k).val

/-- Sets selected by one diagonal. -/
def selected (M : Matrix) (k : ℕ → ℕ) (n : ℕ) := (M n (k n)).val

/-- Points respecting the choices made between the cutoff and a finite stage. -/
def window (M : Matrix) (k : ℕ → ℕ) (N n : ℕ) : Set C :=
  {x | ∀ j, N ≤ j → j < n → x ∈ selected M k j}

private theorem prefix_nhds {M : Matrix} {k : ℕ → ℕ} {N n : ℕ} {x : C} (hx : x ∈ D)
    (hk : x ∈ window M k N n) : window M k N n ∈ 𝓝 x := by
  have hf : ∀ᶠ y in 𝓝 x, ∀ j ∈ Ico N n, y ∈ selected M k j :=
    (eventually_all_finite (finite_Ico N n)).mpr fun j hj ↦
      (M j (k j)).property.2 x hx (hk j hj.1 hj.2)
  exact hf.mono fun _ h j hj hl ↦ h j ⟨hj, hl⟩

variable {G : Set Test} {M : Matrix}

/-- Each sufficiently late choice preserves all free labels still attainable
by a point of a specified patch after a finite sequence of choices. -/
theorem preserve (hc : G.Countable) (hv : Valid G) (hr : Rich G) (hm : Active G M)
    (A : Set C) (hA : Patch G A) (s : Finset ℕ) (k : ℕ → ℕ) (N n : ℕ) :
    ∀ᶠ m in atTop, ∀ q, Fresh s q → Hits (core A s ∩ window M k N n) q →
      Hits ((core A s ∩ window M k N n) ∩ (M n m).val) q := by
  let B := core A s ∩ window M k N n
  rcases B.eq_empty_or_nonempty with he | ⟨x, ⟨hx, hxa, hxs⟩, hpre⟩
  · exact Eventually.of_forall fun _ q _ h ↦
      (show False by obtain ⟨y, hy, -⟩ := h; exact (he ▸ hy : y ∈ (∅ : Set C)).elim).elim
  obtain ⟨V, hvs, hvo, hxv⟩ := mem_nhds_iff.mp (prefix_nhds hx hpre)
  obtain ⟨U, hu, hxu, hus⟩ := exists_isClopen_mem_of_isOpen hvo hxv
  have hne : (core (A ∩ U) s).Nonempty := ⟨x, hx, ⟨hxa, hxu⟩, hxs⟩
  obtain ⟨E, he, hp, hne', ht⟩ := uniform_patch hc hv (hA.restrict hu) hne
    (o := fun m ↦ (M n m).val) (fun m ↦ (M n m).property.1) (hm n)
  obtain ⟨L, hL⟩ := eventually_atTop.mp (hr E hp s hne')
  have small (q : ℕ) : ∀ᶠ m in atTop, Hits B q → Hits (B ∩ (M n m).val) q := by
    by_cases h : Hits B q
    · obtain ⟨y, hy, hl⟩ := h
      have hel : Eligible G y := fun o ho ↦ (hv o ho).2 _ hy.1.1
      exact (hm n y hel).mono fun _ hm' _ ↦ ⟨y, ⟨hy, hm'⟩, hl⟩
    exact Eventually.of_forall fun _ h' ↦ (h h').elim
  filter_upwards [ht, (eventually_all_finite (finite_Iio L)).mpr
    (fun q _ ↦ small q)] with m hm' hs q hq hh
  rcases lt_or_ge q L with hlt | hge
  · exact hs q hlt hh
  obtain ⟨y, hy, hyl⟩ := hL q hge hq
  obtain ⟨hya, hyu⟩ := he hy.2.1
  exact ⟨y, ⟨⟨⟨hy.1, hya, hy.2.2⟩, hvs (hus hyu)⟩, hm' hy⟩, hyl⟩

end TopologyByExample.LastPositions
