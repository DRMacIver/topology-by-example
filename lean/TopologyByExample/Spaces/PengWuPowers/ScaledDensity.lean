/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Words

/-!
# Dense families of scaled columns

The first column in each block eventually lies above any prescribed finite set of rows.
It is nonzero on those rows. Varying countably many multipliers independently gives dense
tuples in the ambient product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

namespace Blocks

variable {n k : ℕ} (B : Blocks n)

/-- The first column from each block. -/
def heads : Set B.group := range fun ξ ↦ B.point ξ 0

/-- Scale a chosen column by a tuple of multipliers. -/
def scale (v : Fin k → coeff) (x : B.heads) : Fin k → B.group := fun i ↦
  ⟨fun a ↦ x.val.val a * (v i).val a, by
    obtain ⟨ξ, he⟩ := x.property
    rw [← show B.point ξ 0 = x.val from he]
    simp_rw [point_apply]
    exact (B.scaled ξ 0 (v i)).property⟩

theorem continuous_scale (v : Fin k → coeff) : Continuous (B.scale v) := by
  refine continuous_pi fun i ↦ Continuous.subtype_mk (continuous_pi fun a ↦ ?_) _
  exact ((continuous_apply a).comp (continuous_subtypeVal.comp continuous_subtypeVal)).mul
    continuous_const

theorem scaled_hits (U : Set (Ω → Fin k → ℝ)) (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ v : Fin k → coeff, ∃ x : B.heads, rows (B.scale v x) ∈ U := by
  obtain ⟨y, hy⟩ := hu
  obtain ⟨s, V, hv, hs⟩ := isOpen_pi_iff.mp ho y hy
  let ξ := s.sup id
  let b := B.idx ξ 0
  let g (w : Fin k → Ω → ℝ) : Ω → Fin k → ℝ := fun a i ↦ column n b a * w i a
  have hg : Continuous g := continuous_pi fun a ↦ continuous_pi fun i ↦
    continuous_const.mul ((continuous_apply a).comp (continuous_apply i))
  have hn : (g ⁻¹' U).Nonempty := by
    refine ⟨fun i a ↦ y a i / column n b a, hs ?_⟩
    intro a ha
    have hlt : a < b :=
      (show a ≤ ξ from Finset.le_sup (f := id) ha).trans_lt ((B.high ξ).trans (B.lt ξ 0))
    have eq : g (fun i a ↦ y a i / column n b a) a = y a :=
      funext fun i ↦ mul_div_cancel₀ _ (column_ne _ hlt)
    rw [eq]
    exact (hv a ha).2
  have hd : Dense ((univ : Set (Fin k)).pi fun _ ↦ (coeff : Set (Ω → ℝ))) :=
    dense_pi _ fun _ _ ↦ coeff_dense
  obtain ⟨w, hw, hw'⟩ := hd.inter_open_nonempty _ (ho.preimage hg) hn
  let v : Fin k → coeff := fun i ↦ ⟨w i, hw' i trivial⟩
  let x : B.heads := ⟨B.point ξ 0, mem_range_self ξ⟩
  have he : rows (B.scale v x) = g w := by
    funext a i
    change (B.point ξ 0).val a * w i a = _
    rw [point_apply]
  exact ⟨v, x, he.symm ▸ (show g w ∈ U from hw)⟩

theorem dense_rows : DenseRange (rows (B := B) (k := k)) := by
  refine dense_iff_inter_open.mpr fun U ho hu ↦ ?_
  obtain ⟨v, x, hx⟩ := B.scaled_hits U ho hu
  exact ⟨_, hx, mem_range_self (B.scale v x)⟩

theorem scale_hits (U : Set (Fin k → B.group)) (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ v : Fin k → coeff, ∃ x : B.heads, B.scale v x ∈ U := by
  obtain ⟨W, hw, rfl⟩ := rows_embedding.toIsInducing.isOpen_iff.mp ho
  obtain ⟨y, hy⟩ := hu
  exact B.scaled_hits W hw ⟨_, hy⟩

end Blocks

end TopologyByExample.PengWuPowers
