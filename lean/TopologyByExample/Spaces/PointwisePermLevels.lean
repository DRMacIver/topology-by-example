/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermMovement
public import TopologyByExample.Spaces.PointwisePermFence

/-!
# Finite support levels in shift-invariant topologies

In any Hausdorff topology with continuous translations, the sets of
permutations moving at most n points are closed. Permutations moving
exactly n points form a discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

theorem level_discrete {X : Type*} [TopologicalSpace X] [T1Space X] {f : X → d.Space}
    (hi : Function.Injective f)
    (ho : ∀ s, s * s = 1 → IsOpen (f ⁻¹' (d.central s)ᶜ)) (n : ℕ) :
    IsDiscrete (f ⁻¹' d.exactLevel n) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro a ha
  let S := moved (d.act (f a))
  have he : S.encard = n := ha
  have hs := finite_of_encard_eq_coe he
  have h := d.force_set ho n (a := a) hs Subset.rfl
  obtain ⟨U, hu, ho, ha'⟩ := mem_nhds_iff.mp h
  let A := f ⁻¹' d.confined S
  have hf : A.Finite := (d.finite_confined hs).preimage hi.injOn
  refine ⟨U ∩ (A \ {a})ᶜ, ho.inter (hf.sdiff.isClosed.isOpen_compl), ?_⟩
  apply eq_singleton_iff_unique_mem.mpr
  refine ⟨⟨⟨ha', fun h ↦ h.2 rfl⟩, ha⟩, ?_⟩
  rintro b ⟨⟨hb, hn⟩, hb'⟩
  have he' : (moved (d.act (f b))).encard = n := hb'
  have hsub : S ⊆ moved (d.act (f b)) := hu hb he'.le
  have heq := hs.eq_of_subset_of_encard_le hsub (he'.trans he.symm).le
  exact not_not.mp (fun hne ↦ hn ⟨heq.symm.subset, hne⟩)

theorem shift_levels {G : Type*} [Group G] [TopologicalSpace G] [T2Space G]
    [SeparatelyContinuousMul G] (e : G ≃* d.Space) (n : ℕ) :
    IsClosed (e ⁻¹' d.level n) ∧ IsDiscrete (e ⁻¹' d.exactLevel n) := by
  have ho (s : d.Space) (_ : s * s = 1) : IsOpen (e ⁻¹' (d.central s)ᶜ) := by
    have he : e ⁻¹' d.central s = {g : G | g * e.symm s = e.symm s * g} := by
      ext g
      change e g * s = s * e g ↔ _
      rw [← e.symm.injective.eq_iff]
      simp
    rw [preimage_compl, he]
    exact (isClosed_eq (continuous_mul_const _) (continuous_const_mul _)).isOpen_compl
  exact ⟨d.level_closed ho n, d.level_discrete e.injective ho n⟩

theorem levels (n : ℕ) : IsClosed (d.level n) ∧ IsDiscrete (d.exactLevel n) :=
  d.shift_levels (MulEquiv.refl d.Space) n

theorem finitePart_eq : d.finitePart = ⋃ n, d.exactLevel n := by
  ext g
  rw [mem_iUnion]
  exact ⟨fun h ↦ (show (moved (d.act g)).Finite from h).exists_encard_eq_coe, by
    rintro ⟨n, hn⟩
    exact finite_of_encard_eq_coe (k := n) hn⟩

end Data

end TopologyByExample.PointwisePerm
