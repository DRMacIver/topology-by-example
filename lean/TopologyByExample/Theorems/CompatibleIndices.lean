/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HaverSelections

/-!
# Compatible continuous choices for increasing covers

Each increasing open cover specifies how large a later label must be
if an earlier one is active. Compatible continuous choices exist on
normal paracompact spaces with Haver's property C and pull back under
proper maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample

/-- For any sequence of increasing open covers, choose continuous weights
taking value one arbitrarily late at each point. Simultaneously positive
indices must satisfy the compatibility condition given by the covers. -/
@[expose] def HasCompatibleIndices (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ E : ℕ → ℕ → Set X, (∀ i j, IsOpen (E i j)) → (∀ i x, ∃ j, x ∈ E i j) →
    (∀ i, Monotone (E i)) →
    ∃ u : ℕ → X → I, (∀ i, Continuous (u i)) ∧ (∀ x m, ∃ i ≥ m, u i x = 1) ∧
      ∀ x i j, i < j → u i x ≠ 0 → u j x ≠ 0 → x ∈ E i j

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Haver's property C gives the required choices on normal paracompact spaces. -/
theorem HasPropertyC.hasCompatibleIndices [NormalSpace X] [ParacompactSpace X]
    (h : HasPropertyC X) : HasCompatibleIndices X :=
  fun _ ↦ h.compatible_functions

/-- Under a proper map to a space admitting compatible choices, the choices
for a cover on the domain can be made simultaneously on each fibre. -/
theorem HasCompatibleIndices.on_fibres (h : HasCompatibleIndices X)
    {p : Y → X} (hp : IsProperMap p) {E : ℕ → ℕ → Set Y}
    (ho : ∀ i j, IsOpen (E i j)) (hc : ∀ i y, ∃ j, y ∈ E i j) (hm : ∀ i, Monotone (E i)) :
    ∃ u : ℕ → X → I, (∀ i, Continuous (u i)) ∧ (∀ x m, ∃ i ≥ m, u i x = 1) ∧
      ∀ y i j, i < j → u i (p y) ≠ 0 → u j (p y) ≠ 0 → y ∈ E i j := by
  let D (i j : ℕ) := (p '' (E i j)ᶜ)ᶜ
  have hd (i j) : IsOpen (D i j) :=
    (hp.isClosedMap _ (ho i j).isClosed_compl).isOpen_compl
  have hcov (i x) : ∃ j, x ∈ D i j := by
    have hk : IsCompact (p ⁻¹' {x}) := hp.isCompact_preimage isCompact_singleton
    obtain ⟨j, hj⟩ := hk.elim_directed_cover (E i) (ho i)
      (fun y _ ↦ mem_iUnion.mpr (hc i y)) (hm i).directed_le
    refine ⟨j, ?_⟩
    rintro ⟨y, hy, he⟩
    exact hy (hj he)
  have hmono (i) : Monotone (D i) :=
    fun _ _ hle ↦ compl_subset_compl.mpr (image_mono (compl_subset_compl.mpr (hm i hle)))
  obtain ⟨u, hu, he, hs⟩ := h D hd hcov hmono
  refine ⟨u, hu, he, fun y i j hij hi hj ↦ ?_⟩
  exact by_contra fun hy ↦ hs (p y) i j hij hi hj (mem_image_of_mem p hy)

/-- Compatible continuous choices pull back under proper maps. -/
theorem HasCompatibleIndices.of_proper (h : HasCompatibleIndices X)
    {p : Y → X} (hp : IsProperMap p) : HasCompatibleIndices Y := by
  intro E ho hc hm
  obtain ⟨u, hu, he, hs⟩ := h.on_fibres hp ho hc hm
  exact ⟨fun i ↦ u i ∘ p, fun i ↦ (hu i).comp hp.continuous,
    fun y ↦ he (p y), hs⟩

end TopologyByExample
