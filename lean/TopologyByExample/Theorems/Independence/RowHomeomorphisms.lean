/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.Copies

/-!
# Homeomorphisms acting on rows of tagged supports

A tagged support is admissible exactly when the set of its nonempty
rows is homogeneous in the original complex. This allows independent
changes of coordinates on the rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

namespace Punctured

variable {E : Type} [DecidableEq E] {C : Set (Finset E)}

/-- A row is a point of Cantor space recording the tags at one vertex. -/
def row (x : Space (copies C)) (i : E) (n : ℕ) := bits x (i, n)

theorem continuous_row (i : E) : Continuous fun x : Space (copies C) ↦ row x i :=
  continuous_pi fun n ↦ (continuous_apply (i, n)).comp
    (continuous_subtypeVal.comp continuous_subtypeVal)

theorem row_ext {x y : Space (copies C)} (h : ∀ i, row x i = row y i) : x = y :=
  Subtype.ext (Subtype.ext (funext fun j ↦ congrFun (h j.1) j.2))

omit [DecidableEq E] in
private theorem projection (g : E → ℕ → Bool) :
    Prod.fst '' {p : E × ℕ | g p.1 p.2 = true} = {i | g i ≠ fun _ ↦ false} := by
  ext i
  constructor
  · rintro ⟨⟨j, n⟩, hn, rfl⟩ he
    exact Bool.false_ne_true ((congrFun he n).symm.trans hn)
  intro hi
  by_contra hn
  refine hi (funext fun n ↦ ?_)
  exact Bool.eq_false_iff.mpr fun h ↦ hn ⟨(i, n), h, rfl⟩

/-- A new array with the same nonempty rows as a point gives another point. -/
theorem replace_rows (x : Space (copies C)) (g : E → ℕ → Bool)
    (hg : ∀ i, g i = (fun _ ↦ false) ↔ row x i = (fun _ ↦ false)) :
    ∃ y : Space (copies C), row y = g := by
  let f (p : E × ℕ) := g p.1 p.2
  have he : Prod.fst '' {p | f p = true} = Prod.fst '' {p | bits x p = true} := by
    exact (projection g).trans ((Set.ext fun i ↦ not_congr (hg i)).trans
      (projection (row x)).symm)
  have hf : f ∈ CorsonCcc.cccComplexCarrier (copies C) := by
    intro T ht
    have hs : ((T.image Prod.fst : Finset E) : Set E) ⊆ Prod.fst '' {p | bits x p = true} := by
      rw [← he]
      exact Finset.subset_set_image_iff.mpr ⟨T, fun {i} hi ↦ ht i hi, rfl⟩
    obtain ⟨G, hG, heG⟩ := Finset.subset_set_image_iff.mp hs
    change T.image Prod.fst ∈ C
    rw [← heG]
    exact x.val.property G fun _ hi ↦ hG hi
  have hn : {p | f p = true}.Nonempty := image_nonempty.mp
    (he.symm ▸ image_nonempty.mpr (show {p | bits x p = true}.Nonempty from x.property))
  exact ⟨⟨⟨f, hf⟩, hn⟩, rfl⟩

/-- Apply a family of Cantor homeomorphisms fixing the empty row. -/
def transform (H : E → (ℕ → Bool) ≃ₜ (ℕ → Bool))
    (h : ∀ i, H i (fun _ ↦ false) = (fun _ ↦ false)) (x : Space (copies C)) :
    Space (copies C) :=
  Classical.choose (replace_rows x (fun i ↦ H i (row x i))
    fun i ↦ by rw [← h i, (H i).injective.eq_iff, h i])

theorem row_transform (H : E → (ℕ → Bool) ≃ₜ (ℕ → Bool))
    (h : ∀ i, H i (fun _ ↦ false) = (fun _ ↦ false))
    (x : Space (copies C)) (i : E) : row (transform H h x) i = H i (row x i) :=
  congrFun (Classical.choose_spec (replace_rows x (fun i ↦ H i (row x i))
    fun i ↦ by rw [← h i, (H i).injective.eq_iff, h i])) i

theorem continuous_transform (H : E → (ℕ → Bool) ≃ₜ (ℕ → Bool))
    (h : ∀ i, H i (fun _ ↦ false) = (fun _ ↦ false)) :
    Continuous (transform (C := C) H h) := by
  refine continuous_induced_rng.mpr (continuous_induced_rng.mpr (continuous_pi fun p ↦ ?_))
  change Continuous fun x : Space (copies C) ↦ row (transform H h x) p.1 p.2
  simp only [row_transform]
  exact (continuous_apply p.2).comp ((H p.1).continuous.comp (continuous_row p.1))

/-- Arbitrary homeomorphisms of the rows fixing the empty row lift
simultaneously to the punctured space. -/
def rowHomeomorph (H : E → (ℕ → Bool) ≃ₜ (ℕ → Bool))
    (h : ∀ i, H i (fun _ ↦ false) = (fun _ ↦ false)) :
    Space (copies C) ≃ₜ Space (copies C) where
  toFun := transform H h
  invFun := transform (fun i ↦ (H i).symm) fun i ↦ ((H i).symm_apply_eq.mpr (h i).symm)
  left_inv x := row_ext fun i ↦ by rw [row_transform, row_transform, Homeomorph.symm_apply_apply]
  right_inv x := row_ext fun i ↦ by rw [row_transform, row_transform, Homeomorph.apply_symm_apply]
  continuous_toFun := continuous_transform _ _
  continuous_invFun := continuous_transform _ _

theorem row_homeomorph_apply (H : E → (ℕ → Bool) ≃ₜ (ℕ → Bool))
    (h : ∀ i, H i (fun _ ↦ false) = (fun _ ↦ false))
    (x : Space (copies C)) (i : E) : row (rowHomeomorph H h x) i = H i (row x i) :=
  row_transform H h x i

end Punctured

end TopologyByExample.Independence
