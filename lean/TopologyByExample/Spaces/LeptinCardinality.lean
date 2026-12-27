/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinNetwork
public import TopologyByExample.Spaces.LeptinTightness
public import TopologyByExample.Cardinals.Inequalities

/-!
# Counting finite-support arrays and their networks

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open Cardinals

variable {I J : Type}

theorem summand_size (I : Type) [Infinite I] : #(SumSpace I) = #I := by
  let code (x : SumSpace I) := (finite x).toFinset
  have hinj : Function.Injective code := by
    intro x y h
    apply RankedP.Row.ext
    simpa only [code, Set.Finite.coe_toFinset] using congrArg (fun t : Finset I ↦ (t : Set I)) h
  refine le_antisymm ((mk_le_of_injective hinj).trans_eq (mk_finset_of_infinite I)) ?_
  let singleton (i : I) : SumSpace I := ⟨{i}, finite_singleton i⟩
  exact mk_le_of_injective (f := singleton) fun i j h ↦
    singleton_injective (congrArg RankedP.Row.val h)

theorem size (I J : Type) [Infinite I] : #(Power I J) = #I ^ #J := by
  rw [Power, mk_arrow, lift_id, lift_id, summand_size]

theorem network_upper [Infinite I] [Countable J] : networkWeight (Power I J) ≤ #I := by
  have hk := aleph0_le_mk I
  obtain ⟨B, hb, hc⟩ := (networkWeight_le_iff hk).mp
    (network_columns J hk (mk_univ (α := I)).le)
  let q : Power I J → onColumns J (Set.univ : Set I) :=
    fun x ↦ ⟨x, fun _ ↦ subset_univ _⟩
  refine (networkWeight_le_iff hk).mpr ⟨(fun V ↦ q ⁻¹' V) '' B, ?_, mk_image_le.trans hc⟩
  intro x U ho hu
  obtain ⟨V, hv, hq, hs⟩ := hb (q x) _ (ho.preimage continuous_subtypeVal) hu
  exact ⟨_, mem_image_of_mem _ hv, hq, fun _ h ↦ hs h⟩

theorem density_lower [Nonempty J] : #I ≤ density (Power I J) := by
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density (Power I J)
  let j := Classical.arbitrary J
  have hs : (Set.univ : Set I) ⊆ ⋃ x : D, (x.val j).val := by
    intro i _
    have h := (RankedP.test_clopen (F := {s : Set I | s.Finite}) i).isOpen
    obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp (hd (singletonRows J i)) _
      (h.preimage (continuous_apply j)) (mem_singleton _)
    exact mem_iUnion.mpr ⟨⟨x, hx'⟩, hx⟩
  refine (mk_univ (α := I)).symm.trans_le
    ((mk_le_mk_of_subset hs).trans ((mk_iUnion_le _).trans ?_))
  have hk := aleph0_le_density (Power I J)
  exact mul_le_of_le hk hc (ciSup_le' fun x ↦ (finite (x.val j)).lt_aleph0.le.trans hk)

theorem size_profile (I J : Type) [Infinite I] [Countable J] [Nonempty J] :
    #(Power I J) = #I ^ #J ∧ density (Power I J) = #I ∧ networkWeight (Power I J) = #I := by
  have h := density_le_networkWeight (Power I J)
  exact ⟨size I J, le_antisymm (h.trans network_upper) density_lower,
    le_antisymm network_upper (density_lower.trans h)⟩

end TopologyByExample.Leptin
