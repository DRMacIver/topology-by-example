/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OscillatingSupports
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Spaces.OscillatingSupportOpens
import all TopologyByExample.Spaces.OscillatingSupports
import TopologyByExample.Theorems.UltrametricPairs

/-!
# Separable subspaces of the oscillating supports

All the rows of such a subspace vanish above some fixed rank.
The countable family of finite tests on clopen sets of codes below
that bound gives a network for its subspace topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Cardinal
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample

/-- Every T₁ space with a countable network is a D-space. -/
theorem vanDouwenDSpace_of_countableNetwork {X : Type*} [TopologicalSpace X]
    [T1Space X] [CountableNetwork X] : VanDouwenDSpace X := by
  have : SigmaLocallyFiniteNetwork X := SigmaLocallyFiniteNetwork.of_countable
  exact vanDouwen_of_t1_sigmaLocallyFiniteNetwork

namespace OscillatingSupports

open Cardinals

/-- The countably many tests at each countable bound give a network of size at most ℵ₁. -/
theorem networkWeight_le : networkWeight Space ≤ ℵ₁ := by
  have hr : #Ω = ℵ₁ := by
    change #(Ordinal.ToType (Ordinal.omega 1)) = ℵ₁
    rw [mk_toType, Ordinal.card_omega]
  apply (networkWeight_le_iff aleph0_lt_aleph_one.le).mpr
  refine ⟨Set.preimage rep '' (⋃ β, windows β), fun x V ho hx ↦ ?_, ?_⟩
  · obtain ⟨K, hk, hv, h⟩ := basic_at ho _ (rep_valid x) (by rw [rep_eq]; exact hx)
    obtain ⟨β, hb⟩ := OmegaOne.bddAbove_of_countable (hk.countable.image Prod.fst)
    obtain ⟨P, hp, hxP, he⟩ := window_at _ (rep_valid x) β K hk hv
      (fun _ hd ↦ hb (mem_image_of_mem _ hd))
    refine ⟨_, mem_image_of_mem _ (mem_iUnion.mpr ⟨β, hp⟩), hxP, fun y hy ↦ ?_⟩
    rw [← rep_eq y]
    exact h _ (rep_valid y) (he _ hy)
  exact mk_image_le.trans ((mk_iUnion_le _).trans (mul_le_of_le aleph0_lt_aleph_one.le hr.le
    (ciSup_le' fun β ↦ (le_aleph0_iff_set_countable.mpr (countable_windows β)).trans
      aleph0_lt_aleph_one.le)))

/-- The density and the network weight are both ℵ₁. -/
theorem density_networkWeight : density Space = ℵ₁ ∧ networkWeight Space = ℵ₁ := by
  have h : ℵ₁ ≤ density Space := aleph_one_le_iff.mpr
    (lt_of_le_of_ne (aleph0_le_density _) fun e ↦
      not_separable (density_eq_aleph0_iff.mp e.symm))
  exact ⟨le_antisymm ((density_le_networkWeight _).trans networkWeight_le) h,
    le_antisymm networkWeight_le (h.trans (density_le_networkWeight _))⟩

variable (S : Set Space) [SeparableSpace S]

private theorem common_bound :
    ∃ β : Ω, ∀ y : S, ∀ d, Valid d → β < d.1 → raw (rep y.val) d = false := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense S
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (hc.image fun x ↦ (rep x.val).1)
  refine ⟨β, fun y d hv h ↦ ?_⟩
  have hcont : Continuous (fun z : S ↦ z.val.val d) :=
    (continuous_apply d).comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have hr (z : S) : raw (rep z.val) d = z.val.val d := by
    have he : row (rep z.val) = z.val.val := congrArg Subtype.val (rep_eq z.val)
    simpa only [row, hv, ↓reduceIte] using congrFun he d
  rw [hr]
  exact (isClosed_eq hcont (continuous_const (y := false))).closure_subset_iff.mpr
    (show D ⊆ {z : S | z.val.val d = false} from fun z hz ↦ (hr z).symm.trans
      (above ((hβ (mem_image_of_mem _ hz)).trans h.le))) (hd y)

/-- On a separable subspace, finite tests on the code space form a countable network. -/
theorem countableNetwork : CountableNetwork S := by
  obtain ⟨β, hb⟩ := common_bound S
  let f : S → Label := fun x ↦ rep x.val
  refine ⟨(fun P ↦ f ⁻¹' P) '' windows β, (countable_windows β).image _,
    fun x U ho hx ↦ ?_⟩
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨K, hk, hk', h⟩ := basic_at hv (rep x.val) (rep_valid x.val)
    (by rw [rep_eq]; exact hx)
  let J := {d ∈ K | d.1 ≤ β}
  obtain ⟨P, hp, hxP, he⟩ := window_at _ (rep_valid x.val) β J
    (hk.sep _) (fun d hd ↦ hk' d hd.1) (fun _ hd ↦ hd.2)
  refine ⟨f ⁻¹' P, mem_image_of_mem _ hp, hxP, fun y hy ↦ ?_⟩
  change y.val ∈ V
  rw [← rep_eq y.val]
  apply h
  intro d hd
  by_cases hle : d.1 ≤ β
  · exact he (rep y.val) hy ⟨hd, hle⟩
  rw [hb y _ (hk' d hd) (not_le.mp hle), hb x _ (hk' d hd) (not_le.mp hle)]

/-- The D-space obstruction disappears on every separable subspace. -/
theorem separable_d : VanDouwenDSpace S := by
  have := countableNetwork S
  exact vanDouwenDSpace_of_countableNetwork

end OscillatingSupports

end TopologyByExample
