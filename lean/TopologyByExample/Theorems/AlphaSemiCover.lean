/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.Refinements
import Mathlib.Data.Nat.Pairing

/-!
# Local developments and submetacompactness

At a stage of finite order it suffices to control the stars in
finitely many patches. Taking successive finite intersections
makes one index work on all those patches.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Develop

variable {X : Type*} [TopologicalSpace X]

private theorem patch {V : Set X} (ho : IsOpen V) [Developable V] :
    ∃ D : ℕ → V → Set X,
      (∀ m y, IsOpen (D m y) ∧ y.val ∈ D m y ∧ D m y ⊆ V) ∧
      ∀ x ∈ V, ∀ U ∈ 𝓝 x, ∀ᶠ m in atTop, ∀ y, x ∈ D m y → D m y ⊆ U := by
  obtain ⟨W, hw, hs⟩ := Developable.out (X := V)
  let F (m : ℕ) (y : V) := ⋂ j ∈ Iic m, W j y
  refine ⟨fun m y ↦ Subtype.val '' (F m y), fun m y ↦ ?_, fun x hx U hu ↦ ?_⟩
  · refine ⟨ho.isOpenEmbedding_subtypeVal.isOpenMap _
      ((finite_Iic m).isOpen_biInter fun j _ ↦ (hw j y).1), ?_, ?_⟩
    · exact mem_image_of_mem _ (mem_iInter₂.mpr fun j _ ↦ (hw j y).2)
    exact image_subset_iff.mpr fun z _ ↦ z.property
  let p : V := ⟨x, hx⟩
  obtain ⟨k, hk⟩ := hs p (Subtype.val ⁻¹' U)
    (continuous_subtypeVal.continuousAt.preimage_mem_nhds hu)
  filter_upwards [eventually_ge_atTop k] with m hm
  rintro y ⟨z, hz, he⟩
  have hp : p = z := Subtype.ext he.symm
  have hF : F m y ⊆ W k y := fun _ ht ↦ mem_iInter₂.mp ht k hm
  exact image_subset_iff.mpr (hF.trans (hk y (hp.symm ▸ hF hz)))

variable [SubmetacompactSpace X]

/-- Local developability suffices for developability under submetacompactness. -/
theorem of_local_development (h : ∀ x : X, ∃ U ∈ 𝓝 x, Developable U) :
    Developable X := by
  choose U hu hd using h
  have hc : ⋃₀ range (fun x ↦ interior (U x)) = univ :=
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr
      ⟨_, mem_range_self x, mem_interior_iff_mem_nhds.mpr (hu x)⟩
  obtain ⟨V, hv, hf⟩ := (‹SubmetacompactSpace X›).refineCover _
    (forall_mem_range.mpr fun _ ↦ isOpen_interior) hc
  have hdev (n : ℕ) (v : V n) : Developable v.val := by
    obtain ⟨_, ⟨x, rfl⟩, hs⟩ := (hv n).refines _ v.property
    have := hd x
    exact embedding (IsEmbedding.inclusion (hs.trans interior_subset))
  choose D hD hsmall using fun n (v : V n) ↦
    @patch X _ v.val ((hv n).isOpen _ v.property) (hdev n v)
  have pick (n : ℕ) (y : X) : ∃ v : V n, y ∈ v.val := by
    obtain ⟨v, hv', hy⟩ := mem_sUnion.mp ((hv n).cover.symm ▸ mem_univ y : y ∈ ⋃₀ V n)
    exact ⟨⟨v, hv'⟩, hy⟩
  choose v hmem using pick
  let p (n : ℕ) (y : X) : (v n y).val := ⟨y, hmem n y⟩
  let A (n m : ℕ) (y : X) := D n (v n y) m (p n y)
  refine ⟨fun k ↦ A k.unpair.1 k.unpair.2, fun k y ↦ ?_, fun x T ht ↦ ?_⟩
  · have he := hD k.unpair.1 (v k.unpair.1 y) k.unpair.2 (p k.unpair.1 y)
    exact ⟨he.1, he.2.1⟩
  obtain ⟨n, hn⟩ := hf x
  have hfin : {w : V n | x ∈ w.val}.Finite :=
    (hn.preimage Subtype.val_injective.injOn).subset fun w hw ↦ ⟨w.property, hw⟩
  have he : ∀ᶠ m in atTop, ∀ w : V n, x ∈ w.val → ∀ z,
      x ∈ D n w m z → D n w m z ⊆ T :=
    (eventually_all_finite hfin).mpr fun w hw ↦ hsmall n w x hw T ht
  obtain ⟨m, hm⟩ := he.exists
  refine ⟨n.pair m, ?_⟩
  simp only [Nat.unpair_pair]
  exact fun y hy ↦ hm _ ((hD n _ m (p n y)).2.2 hy) _ hy

/-- Each pseudometrizable neighbourhood is developable. -/
theorem of_local_pseudometric [LocallyPseudoMetrizableSpace X] : Developable X := by
  apply of_local_development
  intro x
  obtain ⟨U, hu, hm⟩ := LocallyPseudoMetrizableSpace.out x
  exact ⟨U, hu, pseudometric⟩

end TopologyByExample.Develop
