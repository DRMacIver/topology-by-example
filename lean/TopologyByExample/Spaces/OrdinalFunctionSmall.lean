/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionLarge

/-!
# The embedding below the second uncountable cardinal

Retain the value at the last point and subtract it everywhere else.
This gives countable support for domains of size at most ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal _root_.OnePoint

variable {α : Ordinal.{0}} {G : Type} [TopologicalSpace G]

/-- At the top of the small closed ordinals every neighbourhood
has countable complement. -/
theorem countable_complement (h : α ≤ 1) {V : Set (Domain α)} (hv : V ∈ 𝓝 ∞) :
    Vᶜ.Countable := by
  obtain ⟨K, ⟨-, hk⟩, hs⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp hv
  have : Nonempty (Index α) := by
    have : Infinite (Index α) :=
      infinite_iff.mpr (InitialOrdinal.cardinality.symm ▸ aleph0_le_aleph _)
    infer_instance
  obtain ⟨a, ha⟩ := hk.bddAbove
  have hc : (Iic a).Countable :=
    le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp
      ((InitialOrdinal.mk_Iic_lt (aleph0_le_aleph _) a).trans_le (aleph_le_aleph.mpr h)))
  refine (hc.image ((↑) : Index α → Domain α)).mono ?_
  intro x hx
  obtain ⟨i, rfl⟩ := OnePoint.ne_infty_iff_exists.mp
    (show x ≠ ∞ from fun he ↦ hx (he.symm ▸ mem_of_mem_nhds hv))
  exact ⟨i, ha (Classical.byContradiction fun hn ↦ hx (hs (Or.inl ⟨i, hn, rfl⟩))), rfl⟩

theorem countable_deviation [T1Space G] [FirstCountableTopology G]
    (h : α ≤ 1) (f : Space α G) : {x | f.toFun x ≠ f.toFun ∞}.Countable := by
  obtain ⟨B, hb⟩ := (𝓝 (f.toFun ∞)).exists_antitone_basis
  refine (countable_iUnion fun j ↦ countable_complement h
    (f.toContinuousMap.continuous.continuousAt.preimage_mem_nhds (hb.mem j))).mono ?_
  intro x hx
  obtain ⟨j, hj⟩ := hb.mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds
    (show f.toFun ∞ ∈ ({f.toFun x}ᶜ : Set G) from Ne.symm hx))
  exact mem_iUnion.mpr ⟨j, fun he ↦ hj he rfl⟩

variable [AddGroup G] [IsTopologicalAddGroup G]

open Classical in
/-- Keep the last coordinate and normalise every other one. -/
def encode (f : Space α G) (x : Domain α) : G :=
  if x = ∞ then f.toFun ∞ else f.toFun x - f.toFun ∞

theorem embedding_encode : IsEmbedding (encode (α := α) (G := G)) := by
  classical
  let d (g : Domain α → G) (x : Domain α) := if x = ∞ then g ∞ else g x + g ∞
  have hc : Continuous (encode (α := α) (G := G)) := by
    refine continuous_pi fun x ↦ ?_
    by_cases hx : x = ∞
    · simpa only [encode, ite_eq_left hx] using
        (PointwiseFunctionSpace.continuous_eval (Y := G) (∞ : Domain α))
    simpa only [encode, ite_eq_right hx] using!
      (PointwiseFunctionSpace.continuous_eval (Y := G) x).sub
        (PointwiseFunctionSpace.continuous_eval ∞)
  have hd : Continuous d := by
    refine continuous_pi fun x ↦ ?_
    by_cases hx : x = ∞
    · simpa only [d, ite_eq_left hx] using
        (continuous_apply ∞ : Continuous (fun g : Domain α → G ↦ g ∞))
    simpa only [d, ite_eq_right hx] using!
      ((continuous_apply x).add (continuous_apply ∞) :
        Continuous (fun g : Domain α → G ↦ g x + g ∞))
  have he : d ∘ encode = PointwiseFunctionSpace.toFun (X := Domain α) (Y := G) := by
    funext f x
    by_cases hx : x = ∞ <;> simp [d, encode, hx]
  exact IsEmbedding.of_comp hc hd (he ▸ PointwiseFunctionSpace.isEmbedding_toFun)

theorem sigma_iff [MetrizableSpace G] [Nontrivial G] :
    SigmaEmbedding (Space α G) ↔ α ≤ 1 := by
  refine ⟨fun h ↦ le_of_not_gt fun hα ↦ not_sigma G hα h, fun h ↦ ?_⟩
  refine ⟨Domain α, fun _ ↦ G, fun _ ↦ inferInstance, fun _ ↦ 0, encode,
    fun _ ↦ inferInstance, embedding_encode, fun f ↦ ?_⟩
  refine ((countable_deviation h f).insert ∞).mono ?_
  intro x hx
  by_cases he : x = ∞
  · exact Or.inl he
  exact Or.inr fun hn ↦ hx (by simp [encode, he, hn])

end TopologyByExample.OrdinalFunction
