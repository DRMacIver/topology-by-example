/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DiscreteProductTransfers

/-!
# Homeomorphisms realising all permutations on an infinite subset

It suffices for each permutation to be realised separately. The
witnessing homeomorphisms need not be chosen compatibly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FullPermutationActions

open Function

/-- A family of distinct points on which all permutations are realised
by self-homeomorphisms of the ambient space. -/
def Realises (I X : Type*) [TopologicalSpace X] : Prop :=
  ∃ j : I ↪ X, ∀ σ : Equiv.Perm I, ∃ h : X ≃ₜ X, ∀ i, h (j i) = j (σ i)

variable {I X : Type*} [Infinite I] [TopologicalSpace X]

theorem not_countable (h : Realises I X) : ¬ CountableHomeomorphismGroup X := by
  obtain ⟨j, hj⟩ := h
  choose f hf using hj
  have hi : Injective f := by
    intro σ τ hστ
    ext i
    exact j.injective ((hf σ i).symm.trans (hστ.symm ▸ hf τ i))
  rintro ⟨_⟩
  exact HomeoGroups.Copies.not_countable_perm I hi.countable

theorem not_abelian (h : Realises I X) : ¬ AbelianHomeomorphismGroup X := by
  classical
  obtain ⟨j, hj⟩ := h
  obtain ⟨a, b, hab⟩ := exists_pair_ne I
  obtain ⟨c, hc⟩ := Infinite.exists_notMem_finset ({a, b} : Finset I)
  have hca : c ≠ a := fun he ↦ hc (by simp [he])
  have hcb : c ≠ b := fun he ↦ hc (by simp [he])
  obtain ⟨f, hf⟩ := hj (Equiv.swap a b)
  obtain ⟨g, hg⟩ := hj (Equiv.swap b c)
  intro ha
  have he := DFunLike.congr_fun (ha.out f g) (j a)
  simp only [Homeomorph.trans_apply, hf, hg, Equiv.swap_apply_left,
    Equiv.swap_apply_of_ne_of_ne hab hca.symm] at he
  exact hcb (j.injective he)

theorem not_torsion (h : Realises I X) : ¬ TorsionHomeomorphismGroup X := by
  obtain ⟨j, hj⟩ := h
  obtain ⟨σ, hσ⟩ := exists_perm_iterate_ne_id I
  obtain ⟨f, hf⟩ := hj σ
  intro ht
  obtain ⟨n, hn, hid⟩ := ht.out f
  have hm : Semiconj j σ f := fun i ↦ (hf i).symm
  exact hσ n hn (funext fun i ↦ j.injective
    (((hm.iterate_right n) i).trans (congrFun hid (j i))))

omit [Infinite I] in
theorem power [Nontrivial X] : Realises I (I → X) := by
  classical
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let z (i k : I) := if k = i then a else b
  have hz : Injective z := by
    intro i j he
    by_contra hij
    exact hab (by simpa [z, hij] using congrFun he i)
  refine ⟨⟨z, hz⟩, fun σ ↦ ⟨{
    toFun := fun x ↦ x ∘ σ.symm
    invFun := fun x ↦ x ∘ σ
    left_inv := fun x ↦ by ext; simp
    right_inv := fun x ↦ by ext; simp
    continuous_toFun := continuous_pi fun i ↦ continuous_apply (σ.symm i)
    continuous_invFun := continuous_pi fun i ↦ continuous_apply (σ i) }, ?_⟩⟩
  intro i
  funext k
  change z i (σ.symm k) = z (σ i) k
  simp [z, Equiv.symm_apply_eq]

end TopologyByExample.FullPermutationActions
