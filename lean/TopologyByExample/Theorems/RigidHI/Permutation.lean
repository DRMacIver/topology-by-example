/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidHI.Spotting

/-!
# The induced permutation of marked fibres

The exceptional fibres are proper pure subcontinua. Under the
purity criterion, a homeomorphism must send each such fibre into
another. The inverse homeomorphism gives the reverse containment.
The permutation preserves the relation of sharing a composant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

open scoped unitInterval
open Filter

namespace Condensation

variable {B C : Type*} [MetricSpace B] [TopologicalSpace C] (D : Condensation Index B C)

/-- Effect on the exceptional fibres of a homeomorphism. -/
def Shifts (h : D.Space ≃ₜ D.Space) (g : Index → Index) : Prop :=
  ∀ i x, D.p x = D.a i → D.p (h x) = D.a (g i)

theorem inverse_shifts [Nonempty C] {h : D.Space ≃ₜ D.Space} {f g : Index → Index}
    (hf : D.Shifts h f) (hg : D.Shifts h.symm g) : LeftInverse g f := by
  obtain ⟨c⟩ := (inferInstance : Nonempty C)
  intro i
  have e := hg (f i) _ (hf i (D.mark i c) rfl)
  rw [h.symm_apply_apply, p_mark] at e
  exact D.inj e.symm

omit [MetricSpace B] in
private theorem image_proper {T : Type*} [TopologicalSpace T] (h : T ≃ₜ T)
    {F : Set T} (he : F ≠ univ) : h '' F ≠ univ := by
  intro e
  exact he (eq_univ_of_forall fun x ↦ h.injective.mem_set_image.mp (e.ge (mem_univ (h x))))

variable [Nontrivial B] [ConnectedSpace B] [CompactSpace C] [ConnectedSpace C]

theorem shifts (ha : Pattern D.a) (hb : CoveringDimLe B 1) (hc : Pure C)
    (h : D.Space ≃ₜ D.Space) : ∃ g, D.Shifts h g := by
  have hproper (i : Index) : range (h ∘ D.mark i) ≠ univ := by
    rw [range_comp]
    apply image_proper
    intro e
    obtain ⟨b, he⟩ := exists_ne (D.a i)
    obtain ⟨x, hx⟩ := D.surjective b
    rw [← D.fibre_mark] at e
    exact he (hx.symm.trans (e.ge (mem_univ x)))
  have : T2Space C := D.embedding.t2Space
  choose g hg using fun i ↦ D.pure_in_fibre ha hb hc
    (h.continuous.comp (D.mark_continuous i)) (h.injective.comp (D.mark_inj i)) (hproper i)
  refine ⟨g, fun i x hx ↦ ?_⟩
  have he : x ∈ range (D.mark i) := (D.fibre_mark i).le hx
  obtain ⟨c, rfl⟩ := he
  exact hg i c

variable [CompactSpace B]

theorem same_composant (ha : Pattern D.a) {h : D.Space ≃ₜ D.Space} {g : Index → Index}
    (hg : D.Shifts h g) {i j : Index} (e : i.1 = j.1) : (g i).1 = (g j).1 := by
  obtain ⟨K, hk, hc, hp, hi, hj⟩ := (ha.same i j).mpr e
  have he : D.p ⁻¹' K ≠ univ := by
    rw [Ne, preimage_eq_univ_iff, D.surjective.range_eq]
    exact fun hh ↦ hp (Subset.antisymm (subset_univ _) hh)
  have hk' := ((hk.isClosed.preimage D.p.continuous).isCompact).image h.continuous
  have hc' := (D.preconnected_preimage hc).image h h.continuous.continuousOn
  have hm (k : Index) (hk : D.a k ∈ K) : D.a (g k) ∈ D.p '' (h '' (D.p ⁻¹' K)) := by
    obtain ⟨x, hx⟩ := D.surjective (D.a k)
    exact ⟨h x, ⟨x, show D.p x ∈ K from hx.symm ▸ hk, rfl⟩, hg k x hx⟩
  exact (ha.same (g i) (g j)).mp ⟨_, hk'.image D.p.continuous,
    hc'.image _ D.p.continuous.continuousOn, D.proper_image hk' (image_proper h he),
    hm i hi, hm j hj⟩

end Condensation

end TopologyByExample.RigidHI
