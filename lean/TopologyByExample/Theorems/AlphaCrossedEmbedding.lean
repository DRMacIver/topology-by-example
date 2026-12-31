/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCrossedPsi
public import TopologyByExample.Theorems.AlphaCrossedSquare
import all TopologyByExample.Spaces.LeafBundle013

/-!
# The countable matrices as subspaces of compactified Ψ-spaces

Replace the corner of each matrix by the point at infinity and embed
the other cells among the isolated integers. The Fréchet test at
infinity ensures that this reflects neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.Alpha.Crossed.Labels

open MADSlicing TopologyByExample.Alpha.Matrix

variable (i : Bool)

/-- Replace one isolated integer of the encoded matrix by infinity. -/
def intoCompact (z : Side incompatible i) : CompactSide i := by
  classical
  exact if (z : D) = (0, 0) then ∞ else Psi.ground (side i) (code z)

private theorem continuous_into : Continuous (intoCompact i) := by
  refine continuous_def.mpr fun U hu ho A ha ↦ ?_
  have hm : ∞ ∈ U := by
    change intoCompact i (cell incompatible i 0 0) ∈ U at ho
    rw [intoCompact, ite_eq_left (by rfl)] at ho
    exact ho
  have hc : Converges ∞ (Psi.ground (side i) '' (code '' A)) := by
    rw [Psi.converges (ad i), preimage_image_eq _ (Psi.injective _)]
    exact avoids_iff.mp ha
  have hj := (Psi.injective (side i)).comp code_inj
  refine ((hc U (hu.mem_nhds hm)).preimage hj.injOn).subset ?_
  rintro z ⟨hz, hn⟩
  refine ⟨mem_image_of_mem _ (mem_image_of_mem _ hz), fun h ↦ hn ?_⟩
  change intoCompact i z ∈ U
  dsimp only [intoCompact]
  split
  · exact hm
  exact h

private theorem outside {U : Set (Side incompatible i)} (hu : IsOpen U)
    (ho : cell incompatible i 0 0 ∈ U) :
    ∞ ∉ closure (Psi.ground (side i) '' (code '' Uᶜ)) := by
  apply (Psi.bounded_iff (ad i)).mp
  by_contra hn
  obtain ⟨S, hs, hi, ha⟩ := (Psi.frechet_iff (ad i)).mp (frechet i) _ hn
  have he : code '' (code ⁻¹' S) = S :=
    image_preimage_eq_of_subset (hs.trans (image_subset_range _ _))
  have h : Avoids (tests i) (code ⁻¹' S) := avoids_iff.mpr (he.symm ▸ ha)
  have hf := hu ho _ h
  apply hi
  refine (hf.image code).subset fun x hx ↦ ?_
  obtain ⟨z, hz, rfl⟩ := hs hx
  exact ⟨z, ⟨hx, hz⟩, rfl⟩

/-- The matrix and the trace of the compactification agree at all points. -/
theorem embedding : IsEmbedding (intoCompact i) := by
  have hj : Injective (intoCompact i) := by
    intro x y he
    unfold intoCompact at he
    split at he <;> split at he
    · exact ‹(x : D) = (0, 0)›.trans ‹(y : D) = (0, 0)›.symm
    · exact (coe_ne_infty _ he.symm).elim
    · exact (coe_ne_infty _ he).elim
    exact code_inj (Psi.injective _ he)
  refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    (tendsto_iff_comap.mp ((continuous_into i).tendsto x)) (fun U hU ↦ ?_), hj⟩
  obtain ⟨V, hv, hv', hx⟩ := mem_nhds_iff.mp hU
  by_cases he : (x : D) = (0, 0)
  · have hm : cell incompatible i 0 0 ∈ V := by
      change x = cell incompatible i 0 0 at he
      exact he ▸ hx
    refine mem_comap.mpr ⟨(closure (Psi.ground (side i) '' (code '' Vᶜ)))ᶜ,
      isClosed_closure.isOpen_compl.mem_nhds ?_, ?_⟩
    · rw [intoCompact, ite_eq_left he]
      exact outside i hv' hm
    intro z hz
    apply hv
    by_contra hn
    have ht : (z : D) ≠ (0, 0) := fun h ↦
      hn (show z ∈ V from (show z = cell incompatible i 0 0 from h).symm ▸ hm)
    apply hz
    rw [intoCompact, ite_eq_right ht]
    exact subset_closure (mem_image_of_mem _ (mem_image_of_mem _ hn))
  have ho : IsOpen {intoCompact i x} := by
    rw [intoCompact, ite_eq_right he]
    simpa only [Psi.ground, image_singleton] using
      (isOpenEmbedding_coe.isOpenMap _
        (PsiSpace.isOpen_singleton_nat (𝒜 := side i) (code x)))
  refine mem_comap.mpr ⟨_, ho.mem_nhds (mem_singleton _), fun z hz ↦ ?_⟩
  exact (hj hz).symm ▸ hv hx

end TopologyByExample.Alpha.Crossed.Labels
