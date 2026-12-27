/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.InitialMatrix

/-!
# Simultaneous witnesses in all prescribed rows

Choose one coordinate that distinguishes the finitely many rows, and
another that distinguishes all labels involved. Read their exact incidence
and colour tables in a single fiber. This works even for countable κ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

namespace Rows

variable {κ : Cardinal.{0}} {I L C : Type} {H : Hat L C}
  {f : Index κ → I → ℕ} {g : Index κ → L → ℕ}

/-- A code for the tests with the selected row and label maps. -/
def encode (f : Index κ → I → ℕ) (g : Index κ → L → ℕ)
    (r z : Index κ) (F : Finset I) (v : I → Test H) : Code κ C :=
  ((r, z), incidence (f r) (g z) F v, table (f r) F fun i ↦ (v i).tag)

theorem compatible_encode {F : Finset I} {v : I → Test H} {r z : Index κ}
    (hf : InjOn (f r) (F : Set I)) (hg : InjOn (g z) (labels F v : Set L)) :
    compatible H g (encode f g r z F v) (labels F v) := by
  intro n q hq hn ht
  change ∀ a ∈ q, (n, g z a) ∈ incidence (f r) (g z) F v at ht
  obtain ⟨a, ha⟩ := hn
  obtain ⟨i, hi, rfl, _⟩ := mem_table.mp (ht a ha)
  change H q ⊆ row (table (f r) F fun i ↦ (v i).tag) (f r i)
  rw [row_table hf _ hi]
  exact (v i).valid q (fun _ h ↦ read_incidence hf hg hi (hq h) (ht _ h)) ⟨a, ha⟩

theorem large (hf : ∀ F : Finset I, ∃ r, InjOn (f r) (F : Set I))
    (hg : ∀ p : Finset L, ∃ z, InjOn (g z) (p : Set L))
    {A : L → Set (Points κ C)} (ha : Realizes κ (compatible H g) A)
    (F : Finset I) (v : I → Test H) :
    κ ≤ #((matrix f g A).box F v) := by
  obtain ⟨r, hr⟩ := hf F
  obtain ⟨z, hz⟩ := hg (labels F v)
  apply (ha.many _ _ (compatible_encode hr hz)).trans
  apply mk_le_mk_of_subset
  rintro x ⟨hx, ht⟩ i hi
  constructor
  · change row x.1.2.2 (f x.1.1.1 i) = (v i).tag
    rw [hx]
    exact row_table hr (fun i ↦ (v i).tag) hi
  · intro a ha
    refine ⟨ht a (mem_labels.mpr ⟨i, hi, ha⟩), ?_⟩
    rw [hx]
    exact mem_table.mpr ⟨i, hi, rfl, Finset.mem_image_of_mem (g z) ha⟩

end Rows

end TopologyByExample.WeakPPoints
