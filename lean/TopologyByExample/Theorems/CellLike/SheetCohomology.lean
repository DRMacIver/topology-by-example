/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SheetCoordinates

/-!
# Cohomology of a double cover with contractible total space

The sheet differential identifies multiplication by the characteristic
class as the connecting map. It is surjective onto positive degrees and
injective in all degrees if the total space contracts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E : SSet.{0}} {n : ℕ} {f : E ⟶ B} {b : Co E} {a : Co B}

namespace TwoSheets

variable (h : TwoSheets f b) (hb : d b = pull f a) (ha : d a = 0)

include h hb ha

theorem onto (hc : PositiveAcyclic E) (x : H B) (hx : Pure (n + 1) x.val) :
    ∃ y : H B, Pure n y.val ∧ y * cl a = x := by
  obtain ⟨c, hd, he⟩ := hc (hx.pull f) (by rw [d_pull, x.d_val, map_zero])
  have h' := h.unique_components hb
    (show d (expand f b (h.read 0 c) (h.read 0 c + h.read 1 c)) = pull f x.val by
      rw [h.decompose, he])
  refine ⟨cl (h.read 0 c + h.read 1 c), ((h.read_pure hd 0).add (h.read_pure hd 1)).on_cl, ?_⟩
  have e := congrArg cl h'.1
  rw [map_add, cl_d, zero_add, H.cl_val_eq] at e
  rw [H.cl_mul h'.2 ha]
  exact e

theorem injective (hc : Surjective (act f)) (x : H B) (hx : x * cl a = 0) : x = 0 := by
  have hz : cl (cup x.val a) = 0 := by rw [← H.cl_mul x.d_val ha, H.cl_val_eq, hx]
  obtain ⟨u, hu⟩ := (cl_eq_zero_iff (cycle_cup x.d_val ha)).mp hz
  have hd : d (expand f b u x.val) = 0 := by
    rw [d_expand hb, x.d_val, hu, twice_zero, expand_zero, map_zero]
  obtain ⟨y, hy⟩ := hc (cl (expand f b u x.val))
  have hz' : cl (expand f b (u + y.val) x.val) = 0 := by
    rw [expand_add, map_add, ← act_def, hy, twice_zero]
  have hd' : d (expand f b (u + y.val) x.val) = 0 := by
    rw [expand_add, map_add, hd, d_pull, y.d_val, map_zero, add_zero]
  obtain ⟨c, he⟩ := (cl_eq_zero_iff hd').mp hz'
  rw [← h.decompose c, d_expand hb] at he
  have e := (h.expand_inj he).2
  rw [← x.cl_val_eq, e, cl_d]

end TwoSheets

namespace Classifier

variable {K : Type}

theorem surjective_act {g : K → ℕ} (f : Paths g ⟶ B) : Surjective (act f) := by
  obtain ⟨e, he⟩ := zero_map g False (Simplex 0)
  have h₀ : along (0 : Fin 2) _ ≫ contract g = toPoint _ ≫ e := by
    apply ext_paths
    intro k
    rw [pull_comp, pull_contract, interpolate_zero, pull_comp,
      show pull e (coord g k) = 0 from he k, map_zero]
  have h₁ : along (1 : Fin 2) _ ≫ contract g = 𝟙 _ := by
    apply ext_paths
    intro k
    rw [pull_comp, pull_contract, interpolate_one, pull_id]
  intro x
  have h := act_homotopy (contract g) x
  rw [h₀, h₁, act_id] at h
  exact ⟨act (toPoint B ≫ e) x, (act_comp f (toPoint B ≫ e) x).symm.trans h⟩

end Classifier

end TopologyByExample.CellLike
