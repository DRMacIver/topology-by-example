/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LabelObstruction
public import TopologyByExample.Theorems.CellLike.StarSelection

/-!
# An open cover which does not shrink to low order

Pull back the coordinate stars by the geometric map. If a
shrinking had multiplicity at most m, one could label the
vertices of a sufficiently fine subdivision by the shrinking.
At each face barycentre all the corresponding labels would
occur in the same collection of at most m sets.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Sphere

variable {P Q : Type} [PartialOrder P] [PartialOrder Q] {m : ℕ}

open Poly Set

/-- The cover pulled back from the open vertex stars of the simplex. -/
def cover {X : Type*} (A : X → Geo (m + 2)) (i : Fin (m + 2)) : Set X :=
  {x | 0 < (A x).weight i}

theorem open_cover {X : Type*} [TopologicalSpace X] {A : X → Geo (m + 2)}
    (h : Continuous A) (i : Fin (m + 2)) : IsOpen (cover A i) :=
  isOpen_lt continuous_const ((McCord.Realization.continuous_weight i).comp h)

theorem cover_all {X : Type*} (A : X → Geo (m + 2)) : (⋃ i, cover A i) = univ :=
  eq_univ_of_forall fun x ↦ mem_iUnion.mpr (A x).exists_pos_weight

namespace Visible

variable [Fintype P] {T : Adams.Tower m} {f : Flags P ⟶ Sphere m}
  {A : Poly P → Geo (m + 2)}

theorem no_cover (h : Visible f A) (hm : 2 ≤ m) (hf : T.Essential f)
    (U : Fin (m + 2) → Set (Poly P)) (ho : ∀ i, IsOpen (U i))
    (hu : ∀ i, U i ⊆ cover A i) (hc : ⋃ i, U i = univ)
    (hn : ∀ x, {i | x ∈ U i}.ncard ≤ m) : False := by
  classical
  have : Nonempty P := hf.nonempty
  have : CompactSpace (Poly P) := McCord.compactSpace_realization
  obtain ⟨Q, _, _, D, l, _, hl⟩ := select_stars isCompact_univ ho hc.ge
  have hv := h.pre D.order D.homeo.continuous D.inside
  have he := D.test hm hf
  have e (B : Faces Q) (i : Q) (hi : i ∈ vset B) : D.homeo (center B) ∈ U (l i) :=
    hl _ (mem_univ _) _ (center_pos.mpr hi)
  refine hv.no_few hm he l (fun B i hi ↦ hu _ (e B i hi)) ?_
  intro B
  let y := D.homeo (center B)
  let s := Finset.univ.filter fun i ↦ y ∈ U i
  have hs : (s : Set (Fin (m + 2))) = {i | y ∈ U i} := by ext i; simp [s]
  refine ⟨s, ?_, fun i hi ↦ Finset.mem_filter.mpr ⟨Finset.mem_univ _, e B i hi⟩⟩
  rw [← ncard_coe_finset, hs]
  exact hn y

end Visible

end Sphere

end TopologyByExample.CellLike
