/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestPowers
public import TopologyByExample.Spaces.PsiBranches
public import TopologyByExample.Spaces.OmegaOne

/-!
# Using a dominating family to read cuts of a Q-set

Tall's Question D7 concerns pointwise domination of functions on ω₁.
Together with an uncountable Q-set, its positive side would give even
the stronger version of Question D3.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests

open Set Cardinal PsiPartitions Filter Ellentuck

/-- Pointwise bounds on functions from the first uncountable ordinal. -/
def Dominating (κ : Cardinal.{0}) : Prop :=
  ∃ F : Set (OmegaOne → ℕ), #F < κ ∧
    ∀ g : OmegaOne → ℕ, ∃ f ∈ F, ∀ y, g y ≤ f y

theorem omega_size : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1).ToType = ℵ₁
  rw [mk_toType, Ordinal.card_omega]

theorem strong_of_domination {κ : Cardinal.{0}} {T : Set Bits}
    (ht : ¬ T.Countable) (hq : QSet T) (hd : Dominating κ) : StrongObstruction κ := by
  obtain ⟨F, hf, hdom⟩ := hd
  obtain ⟨r⟩ : Nonempty (OmegaOne ↪ T) := by
    change #OmegaOne ≤ #T
    rw [omega_size, aleph_one_le_iff]
    exact lt_of_not_ge fun h ↦ ht (le_aleph0_iff_set_countable.mp h)
  let p (f : F) (y : OmegaOne) := prefixCode (r y).val (f.val y)
  refine strong_iff.mpr ⟨OmegaOne, F, p, omega_size, hf, fun A ↦ ?_⟩
  let S := r '' A
  obtain ⟨Z, hz⟩ := branches.exists_partitioner (hq S) (hq Sᶜ)
  have h := (branches T).eventually_of_partitions
    (u := fun x ↦ prefixCode x.val) (fun _ ↦ rfl) (fun _ ↦ prefixCode_injective _) hz
  choose g hg using fun y ↦ eventually_atTop.1 (h (r y))
  obtain ⟨f, hF, he⟩ := hdom g
  refine ⟨⟨f, hF⟩, fun y hy z hz heq ↦ ?_⟩
  have hm : prefixCode (r y).val (f y) ∈ Z := (hg y _ (he y)).mpr (mem_image_of_mem r hy)
  have hn : prefixCode (r z).val (f z) ∈ Z := (show prefixCode (r y).val (f y) =
    prefixCode (r z).val (f z) from heq) ▸ hm
  exact hz ((r.injective.mem_set_image).mp ((hg z _ (he z)).mp hn))

end TopologyByExample.FiniteTests
