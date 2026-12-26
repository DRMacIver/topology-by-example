/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericIsometry.Basic
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Tactic.Linarith

/-!
# Countably many colouring tests

An isometry preserves the error in replacing a test point by a nearby point of a dense set.
Thus separability reduces the family of open tests to a countable family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.GenericIsometry

variable {U G : Type} [MetricSpace U] [Group G] [TopologicalSpace G]

namespace Model

variable (P : Model U G)

private theorem full_of_dense {D : Set U} (hD : Dense D) (g : G)
    (h : ∀ (E : Finset D) (m r : ℕ), P.Good g (E.map (Embedding.subtype _)) (1 / (m + 1 : ℝ)) r) :
    P.Full g := by
  classical
  intro F δ hδ r
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt (show 0 < δ / 3 by linarith)
  have happ (x : U) : ∃ y : D, dist x y.val < δ / 3 := by
    obtain ⟨y, hy, hd⟩ := hD.exists_dist_lt x (show 0 < δ / 3 by linarith)
    exact ⟨⟨y, hy⟩, hd⟩
  choose b hb using happ
  obtain ⟨I, hI, k, hk⟩ := h (F.image b) m r
  refine ⟨I, hI, k, fun c ↦ ?_⟩
  obtain ⟨i, j, hij, hd⟩ := hk c
  refine ⟨i, j, hij, fun x hx ↦ ?_⟩
  have he := hd (b x) (Finset.mem_map.mpr ⟨b x, Finset.mem_image_of_mem b hx, rfl⟩)
  refine lt_of_le_of_lt (dist_triangle4 _ (P.act (g ^ (k i + 1)) (b x))
    (P.act (g ^ k j) (b x)) _) ?_
  rw [(P.iso _).dist_eq, (P.iso _).dist_eq, dist_comm (b x).val x]
  linarith [hb x]

/-- If the tests are dense, those isometries failing at least one test are meagre. -/
theorem isMeagre_not_full [IsTopologicalGroup G] [SeparableSpace U]
    (h : ∀ (F : Finset U) (δ : ℝ), 0 < δ → ∀ r, Dense {g | P.Good g F δ r}) :
    IsMeagre {g | ¬ P.Full g} := by
  obtain ⟨D, hD, hd⟩ := exists_countable_dense U
  have : Countable D := hD.to_subtype
  let T (E : Finset D) (m r : ℕ) := {g | P.Good g (E.map (Embedding.subtype _)) (1 / (m + 1 : ℝ)) r}
  have ht : IsMeagre (⋃ (E : Finset D) (m : ℕ) (r : ℕ), (T E m r)ᶜ) := by
    refine isMeagre_iUnion fun E ↦ isMeagre_iUnion fun m ↦ isMeagre_iUnion fun r ↦ ?_
    apply IsNowhereDense.isMeagre
    exact (isClosed_compl_and_isNowhereDense_compl.mpr
      ⟨P.isOpen_good _ _ _, h _ _ (by positivity) _⟩).2
  apply ht.mono
  intro g hg
  by_contra hn
  exact hg (P.full_of_dense hd g fun E m r ↦ by
    by_contra hfail
    exact hn (mem_iUnion.mpr ⟨E, mem_iUnion.mpr ⟨m, mem_iUnion.mpr ⟨r, hfail⟩⟩⟩))

end Model

end TopologyByExample.GenericIsometry
