/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.UltrafilterIncidence
public import TopologyByExample.Theorems.IncidenceExtensionActions

/-!
# Recovering the translation action from the closed blocks

Each original point is absent from some block. The points added to the space
are in every block. A homeomorphism therefore preserves the two parts. Since
it permutes the blocks, its restriction to the core is a homeomorphism for
the cofinite-on-blocks topology, where the translation action is already known.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.Spaces.Incidence.Model

variable (M : Model) (I : Type)

private theorem missing_block (x : M.Y) : ∃ i, x ∉ M.B i := by
  have hn : ¬ ∀ a : M.G, a ∈ M.S := by
    intro h
    obtain ⟨a, ha⟩ := exists_ne (1 : M.G)
    apply ha
    apply block_injective M.labels M.fc
    ext y
    exact iff_of_true (h _) (h _)
  obtain ⟨a, ha⟩ := not_forall.mp hn
  refine ⟨(M.old x).val * a⁻¹, ?_⟩
  change ((M.old x).val * a⁻¹)⁻¹ * (M.old x).val ∉ M.S
  simpa [mul_assoc] using ha

/-- A permutation of the core carrying each block to a block is continuous
for the cofinite-on-blocks topology. -/
private theorem block_cont (f : M.Y → M.Y) (hf : Function.Injective f)
    (hb : ∀ i, ∃ j, MapsTo f (M.B i) (M.B j)) : Continuous f := by
  rw [continuous_def]
  intro U hu i x hx hi
  obtain ⟨j, hj⟩ := hb i
  exact ((hu j (f x) hx (hj hi)).preimage hf.injOn).subset
    fun y hy ↦ ⟨hj hy.1, hy.2⟩


private theorem preserves_coreW (e : M.W I ≃ₜ M.W I) (x : M.Y) :
    ∃ y, e (M.coreW I x) = M.coreW I y := by
  rcases M.casesW I (e (M.coreW I x)) with h | ⟨i, hi⟩
  · exact h
  obtain ⟨a, ha⟩ := M.missing_block x
  obtain ⟨b, hb⟩ := M.map_blockW I e a
  have hm := M.extraW_mem I i b
  rw [← hi, ← hb, e.injective.mem_set_image, M.coreW_mem] at hm
  exact (ha hm).elim

private theorem preserves_extraW (e : M.W I ≃ₜ M.W I) (i : I) :
    ∃ j, e (M.extraW I i) = M.extraW I j := by
  rcases M.casesW I (e (M.extraW I i)) with ⟨x, hx⟩ | h
  · obtain ⟨z, hz⟩ := M.preserves_coreW I e.symm x
    exact (M.coreW_ne_extraW I z i (hz.symm.trans (e.symm_apply_eq.mpr hx.symm))).elim
  exact h

private theorem cont_coreW {f : M.Y → M.Y} {e : M.W I ≃ₜ M.W I}
    (hf : ∀ y, e (M.coreW I y) = M.coreW I (f y)) : Continuous f := by
  refine M.block_cont f (fun x y h ↦ M.coreW_inj I (e.injective ?_)) ?_
  · rw [hf, hf, h]
  intro i
  obtain ⟨j, hj⟩ := M.map_blockW I e i
  refine ⟨j, fun x hx ↦ ?_⟩
  rw [← M.coreW_mem I, ← hf, ← hj, e.injective.mem_set_image, M.coreW_mem]
  exact hx

/-- The labelled blocks determine the original translation action on the core.
Every permutation of the additional points is possible independently. -/
public theorem exists_liftW (e : M.W I ≃ₜ M.W I) : ∃ f σ, e = M.liftW I f σ := by
  choose f hf using M.preserves_coreW I e
  choose g hg using M.preserves_coreW I e.symm
  choose σ hσ using M.preserves_extraW I e
  choose τ hτ using M.preserves_extraW I e.symm
  let F : M.Y ≃ₜ M.Y :=
    { toFun := f
      invFun := g
      left_inv y := M.coreW_inj I (by rw [← hg, ← hf, e.symm_apply_apply])
      right_inv y := M.coreW_inj I (by rw [← hf, ← hg, e.apply_symm_apply])
      continuous_toFun := M.cont_coreW I hf
      continuous_invFun := M.cont_coreW I hg }
  let s : Equiv.Perm I :=
    { toFun := σ
      invFun := τ
      left_inv i := M.extraW_inj I (by rw [← hτ, ← hσ, e.symm_apply_apply])
      right_inv i := M.extraW_inj I (by rw [← hσ, ← hτ, e.apply_symm_apply]) }
  refine ⟨F, s, Homeomorph.ext fun z ↦ ?_⟩
  rcases M.casesW I z with ⟨y, rfl⟩ | ⟨i, rfl⟩
  · exact (hf y).trans (M.liftW_core I F s y).symm
  exact (hσ i).trans (M.liftW_extra I F s i).symm

end TopologyByExample.Spaces.Incidence.Model

namespace TopologyByExample.Spaces.Incidence.Model

/-- The ultrafilter construction has the full action by translations and permutations. -/
@[expose] public noncomputable def actionW (M : Model) (I : Type) :
    M.TranslationAction I (M.W I) where
  core := M.coreW I
  extra := M.extraW I
  core_inj := M.coreW_inj I
  extra_inj := M.extraW_inj I
  cases := M.casesW I
  lift := M.liftW I
  lift_core := M.liftW_core I
  lift_extra := M.liftW_extra I
  exists_lift := M.exists_liftW I

end TopologyByExample.Spaces.Incidence.Model
