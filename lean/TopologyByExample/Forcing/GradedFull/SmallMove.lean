/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.SmallPoset
public import TopologyByExample.Forcing.TreePoset.Main
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.SymmetricSystems.Operations

/-!
# Isomorphisms of submodels and small conditions

Let `h : K₁ ≅ K₂` be an isomorphism of countable elementary submodels which fixes the set of nodes.
Then `h` maps small conditions in `K₁` to small conditions in `K₂`. Hence the fusion for the poset
of all conditions applies to the poset of small conditions as well.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.SmallTrees

open TransitiveModel PPointLimit ProperIteration TreePoset
open SymmetricSystems (hered_of_countable)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {θ K₁ K₂ h Z : ZFSet.{u}}

/-- An isomorphism of submodels which fixes the set of nodes maps small promises to small
promises. -/
theorem map_small (H : IsoPair V θ K₁ K₂ h) (hP : nodes V ∈ K₁)
    (hh : apply h (nodes V) = nodes V) (hZ : Z ∈ proms V) (hZs : Z ∈ Small V) (hZK : Z ∈ K₁) :
    apply h Z ∈ Small V := by
  have hK := H.model₁
  have hK' := H.model₂
  have h1K := hK.aleph1 hZK
  have h1 := map_aleph1 H hZK
  have hZV := (mem_proms.mp hZ).1
  obtain ⟨hV, hW', -⟩ := mem_proms.mp (map_promise H hP hh hZ hZK)
  have hi : HasInjectionIn V Z (aleph1In V) := by
    obtain ⟨e, he, hei⟩ := small_size hZs
    exact hasInjectionIn_trans hZV (tc_mem hZV) aleph1In_mem
      (hasInjectionIn_of_subset hZV (subset_tc Z)) ⟨e, he, hei⟩
  obtain ⟨f, hf, hfi⟩ := hi
  have hfH : f ∈ heredCardLtIn V θ := subset_mem_heredCardLtIn_of_mem H.mem H.regular.1 hf
    (prod_mem_heredCardLtIn H.mem H.regular H.omega (hK.hered hZK) (hK.hered h1K)) hfi.1.1
  have hS : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ 1) (ρ 2) (ρ 0)) :=
    ((PureDelta0.isFunc 1 2 0).and (PureDelta0.ball 1 (PureDelta0.ball 2 (PureDelta0.ball 4
      ((PureDelta0.pair_mem 2 0 3).imp ((PureDelta0.pair_mem 1 0 3).imp
        (PureDelta0.eq 2 1))))))).of_iff fun _ ↦ Iff.rfl
  obtain ⟨φ, hφ', hφ⟩ := hS
  let ρ : ℕ → ZFSet.{u} := fun | 0 => Z | _ => aleph1In V
  have hρ (i) : ρ i ∈ K₁ := by cases i <;> assumption
  obtain ⟨g, hg, hr⟩ := elemSubmodel_witness H.left.2.2 hρ (φ := φ) ⟨f, hfH,
    (hφ _ H.trans_hered _ fun i ↦ by
      rcases i with _ | i
      · exact hfH
      · exact H.left.2.2.1 (hρ i)).mpr hfi⟩
  have hg' : IsInjection Z (aleph1In V) g := (hφ _ H.trans_hered _ fun i ↦ by
    rcases i with _ | i
    · exact H.left.2.2.1 hg
    · exact H.left.2.2.1 (hρ i)).mp hr
  have ht := (H.transfer_list ⟨φ, hφ', hφ⟩ [g, Z, aleph1In V] (by simp [hg, hZK, h1K]) hZK).mp hg'
  simp only [List.map_cons, List.map_nil, h1] at ht
  refine small_of_subset hV (fun z hz ↦ ?_) ⟨_, hK'.trans (H.image hg), ht⟩
  obtain ⟨β, hβ, s, hs, rfl⟩ := ZFSet.mem_prod.mp (hW' hz)
  refine small_pair (ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hβ)) ?_
  have hsV := trans fins_mem hs
  exact hered_of_countable hsV (fun c hc ↦ node_small ((mem_fins.mp hs).1 hc))
    (isCountableIn_of_isFiniteIn hsV (CohenSymmetry.finite_in hsV (mem_fins.mp hs).2))

/-- The poset of small conditions is closed under the operations of the fusion for the poset of all
conditions. -/
theorem fusable_smallPoset : Fusable (smallPoset V) where
  subset := fun _ h ↦ (ZFSet.mem_inter.mp h).1
  le_iff := small_le_iff
  insert := fun {a F Z} hp hp' ↦ by
    obtain ⟨G, hG, hsm, hthin⟩ := exists_thin hp'
    exact ⟨G, hG, fun Y hY ↦ hsm Y (ZFSet.mem_insert_of_mem _ hY) ((pair_mem_conds'.mp hp).2 Y hY),
      hthin _ (ZFSet.mem_insert _ _)⟩
  map := fun {θ K₁ K₂ h a F} H hP hh hp hpK ↦ by
    obtain ⟨hp, hs⟩ := pair_mem_conds'.mp hp
    obtain ⟨-, ⟨-, hFp, hFc⟩, -⟩ := pair_mem_conds.mp hp
    have hF := (H.model₁.unpair hpK).2
    refine pair_mem_conds'.mpr ⟨(map_cond H hP hh hp hpK).2.1, fun Z hZ ↦ ?_⟩
    obtain ⟨Y, hY, rfl⟩ := (H.mem_image hF hFc).mp hZ
    exact map_small H hP hh (hFp hY) (hs Y hY) (H.model₁.countable_subset hF hFc hY)
  closed := fun hp h ↦ pair_mem_conds'.mpr ⟨hp, fun Z hZ ↦ by
    obtain ⟨b, G, hb, hZG⟩ := h Z hZ
    exact (pair_mem_conds'.mp hb).2 Z hZG⟩

end TopologyByExample.Forcing.PartitionForcing.SmallTrees
