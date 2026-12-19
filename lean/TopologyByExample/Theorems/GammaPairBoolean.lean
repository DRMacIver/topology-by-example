/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaPairCardinal
public import TopologyByExample.Theorems.Consolidated.OkunevProduct

/-!
# Countable Fréchet Boolean groups from γ-sets

We use Okunev's subgroup of the product of two-point groups over a set
of binary sequences. A γ-set makes the subgroup Fréchet–Urysohn.
Uncountability prevents a countable local base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.GammaPair

open TopologicalSpace SelectionPrinciples OpenProblems.Solutions.OkunevProduct

variable {B : Set Bits}

private theorem continuous_member (f : Hgrp B) : Continuous (f.val : B → ZMod 2) := by
  obtain ⟨g, ⟨N, hg⟩, hgf⟩ := f.property
  rw [← hgf]
  have hc : Continuous fun x : B ↦ fun k : Fin N ↦ x.val k :=
    continuous_pi fun k ↦ (continuous_apply _).comp continuous_subtypeVal
  refine ((continuous_of_discreteTopology
    (f := fun σ : Fin N → Bool ↦ g (extend σ))).comp hc).congr fun x ↦ ?_
  exact hg _ _ fun k hk ↦ by simp only [extend, hk, ↓reduceDIte]

/-- On a γ-subspace of Cantor space, Okunev's group of restrictions of
finite-coordinate functions is Fréchet–Urysohn. -/
theorem frechet_boolean (hB : GerlitsNagy B) : FrechetUrysohnSpace (Hgrp B) := by
  let e (f : Hgrp B) : PointwiseFunctionSpace B (ZMod 2) := ⟨⟨f.val, continuous_member f⟩⟩
  have : FrechetUrysohnSpace (PointwiseFunctionSpace B (ZMod 2)) :=
    PointwiseFunctionSpace.frechet_of_gerlitsNagy hB
  have he : IsInducing e :=
    PointwiseFunctionSpace.isEmbedding_toFun.isInducing.of_comp_iff.mp IsInducing.subtypeVal
  exact he.frechetUrysohnSpace

private theorem separates_finite (F : Finset B) (b : B) (hb : b ∉ F) :
    ∃ g : Hgrp B, (∀ x ∈ F, g.val x = 0) ∧ g.val b = 1 := by
  classical
  let Q := F.image Subtype.val
  obtain ⟨N, S, hp, hq⟩ := exists_cyl (P := {b.val}) (Q := Q) fun x hx hxQ ↦ by
    obtain rfl := Finset.mem_singleton.mp hx
    obtain ⟨y, hy, he⟩ := Finset.mem_image.mp hxQ
    exact hb (Subtype.ext he ▸ hy)
  have hQ : (Q : Set Cantor) ⊆ B := by
    intro x hx
    obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hx
    exact y.property
  let i : Idx B := ⟨Q, hQ, N, S, hq⟩
  refine ⟨⟨resB B (indU i), AddSubgroup.mem_map_of_mem _ (indU_mem i)⟩, ?_, ?_⟩
  · intro x hx
    change indU i x.val = 0
    exact ite_eq_right (hq _ (Finset.mem_image_of_mem _ hx))
  change indU i b.val = 1
  exact ite_eq_left (hp _ (Finset.mem_singleton_self _))

private theorem controls_zero {U : Set (Hgrp B)} (hU : U ∈ 𝓝 (0 : Hgrp B)) :
    ∃ F : Finset B, ∀ g : Hgrp B, (∀ x ∈ F, g.val x = 0) → g ∈ U := by
  rw [nhds_subtype, mem_comap] at hU
  obtain ⟨N, hN, hs⟩ := hU
  obtain ⟨F, hF⟩ := exists_finset_of_mem_nhds hN
  exact ⟨F, fun g hg ↦ hs (hF g.val hg)⟩

/-- Every point of the indexing set must occur in the finite supports of
a local base at zero, so an uncountable set precludes first countability. -/
theorem not_firstCountable_boolean [Uncountable B] : ¬ FirstCountableTopology (Hgrp B) := by
  intro h
  obtain ⟨U, hU⟩ := (𝓝 (0 : Hgrp B)).exists_antitone_basis
  choose F hF using fun n ↦ controls_zero (hU.mem n)
  apply not_countable_univ (α := B)
  refine (countable_iUnion (fun n ↦ (F n).finite_toSet.countable)).mono fun b _ ↦ ?_
  have he : Continuous fun g : Hgrp B ↦ g.val b := (continuous_apply _).comp continuous_subtypeVal
  have ho : IsOpen {g : Hgrp B | g.val b = 0} := (isOpen_discrete {0}).preimage he
  obtain ⟨n, _, hn⟩ := hU.toHasBasis.mem_iff.mp (ho.mem_nhds (show (0 : Hgrp B).val b = 0 from rfl))
  refine mem_iUnion.mpr ⟨n, ?_⟩
  by_contra hb
  obtain ⟨g, hg, heq⟩ := separates_finite (F n) b hb
  exact one_ne_zero (heq.symm.trans (hn (hF n g hg)))

open Cardinal CardinalCharacteristics

/-- An uncountable γ-set gives a countably infinite Hausdorff Boolean topological
group which is Fréchet–Urysohn and has no countable local base. -/
theorem exists_boolean_of_gerlitsNagy [Uncountable B] (hB : GerlitsNagy B) :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      Countable G ∧ Infinite G ∧ (∀ g : G, g * g = 1) ∧ IsTopologicalGroup G ∧
      T2Space G ∧ FrechetUrysohnSpace G ∧ ¬ FirstCountableTopology G := by
  have hf : ¬ FirstCountableTopology (Hgrp B) := not_firstCountable_boolean
  have hi : Infinite (Hgrp B) := ⟨fun _ ↦ hf inferInstance⟩
  refine ⟨Multiplicative (Hgrp B), inferInstance, inferInstance, ?_, hi, ?_,
    inferInstance, ?_, frechet_boolean hB, hf⟩
  · exact inferInstanceAs (Countable (Hgrp B))
  · intro g
    change g.toAdd + g.toAdd = 0
    apply Subtype.ext
    exact funext fun b ↦ (by decide : ∀ z : ZMod 2, z + z = 0) (g.toAdd.val b)
  exact inferInstanceAs (T2Space (Hgrp B))

/-- Under CH there is a countably infinite Fréchet–Urysohn Hausdorff Boolean
topological group which is not first countable. -/
theorem exists_boolean (hCH : continuum.{0} = aleph 1) :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      Countable G ∧ Infinite G ∧ (∀ g : G, g * g = 1) ∧ IsTopologicalGroup G ∧
      T2Space G ∧ FrechetUrysohnSpace G ∧ ¬ FirstCountableTopology G := by
  obtain ⟨B, hB, hc⟩ := exists_gerlitsNagy_cardinal_p hCH
  have : Uncountable B := aleph0_lt_mk_iff.mp (aleph_one_le_iff.mp
    (hc.symm ▸ aleph_one_le_pseudoIntersectionNumber))
  exact exists_boolean_of_gerlitsNagy hB

end TopologyByExample.GammaPair
