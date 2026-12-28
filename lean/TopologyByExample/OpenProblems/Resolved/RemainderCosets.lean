/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.EscapingFilters
import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups1Part02
import TopologyByExample.OpenProblems.Resolved.CosetSpace
import Mathlib.Topology.Algebra.Group.Quotient
import Mathlib.Topology.Algebra.IsUniformGroup.Defs
import Mathlib.Topology.UniformSpace.Uniformizable

/-!
# A perfect metrizable quotient from a σ-para-Lindelöf remainder

Shrink the complete sequence at the identity to closed symmetric
neighbourhoods whose intersection is a subgroup. Every proper filter
containing them clusters in the subgroup, so the subgroup is compact and
these neighbourhoods are cofinal among its open neighbourhoods.
Its coset space is therefore first countable at the identity coset.

Use the neighbourhood sequence of the solution of TBE-OP-4402 and
Deklan Webster's metrization theorem for compact cosets.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.GroupRemainders

open QagtPartQ2

open scoped Pointwise

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- A compact subgroup with a countable outer base at the identity coset. -/
theorem complete_subgroup {U : ℕ → Set G} (hu : CompleteAtOne U) :
    ∃ H : Subgroup G, IsCompact (H : Set G) ∧
      ∃ V : ℕ → Set G, (∀ n, V n ∈ 𝓝 (1 : G)) ∧
        ∀ W : Set G, IsOpen W → (H : Set G) ⊆ W → ∃ n, V n ⊆ W := by
  obtain ⟨V, hv, hc, hi, h0, hs⟩ := Solutions.TbeOp4402.exists_closed_seq U hu.1
  have h1 (n) : (1 : G) ∈ V n := mem_of_mem_nhds (hv n)
  have he (n) : V n ⊆ V n * V n := fun x hx ↦ ⟨x, hx, 1, h1 n, mul_one _⟩
  have hm : Antitone V := antitone_nat_of_succ_le fun n ↦
    (he (n+1)).trans ((hs n).trans inter_subset_left)
  have hvu (n) : V n ⊆ U n := by
    cases n with
    | zero => exact (he 0).trans h0
    | succ n => exact (he (n+1)).trans ((hs n).trans inter_subset_right)
  let H : Subgroup G :=
    { carrier := ⋂ n, V n
      one_mem' := mem_iInter.mpr h1
      mul_mem' := fun hx hy ↦ mem_iInter.mpr fun n ↦
        (hs n (mul_mem_mul (mem_iInter.mp hx (n+1)) (mem_iInter.mp hy (n+1)))).1
      inv_mem' := fun hx ↦ mem_iInter.mpr fun n ↦ by
        rw [← hi n]
        exact inv_mem_inv.mpr (mem_iInter.mp hx n) }
  have cluster (F : Filter G) [F.NeBot] (hF : ∀ n, V n ∈ F) : ∃ x ∈ H, ClusterPt x F := by
    obtain ⟨x, hx⟩ := hu.2 F inferInstance fun n ↦ mem_of_superset (hF n) (hvu n)
    refine ⟨x, mem_iInter.mpr fun n ↦ ?_, hx⟩
    exact (hc n).closure_eq.subset (hx.mem_closure_of_mem _ (hF n))
  refine ⟨H, ?_, V, hv, fun W ho hW ↦ ?_⟩
  · intro F _ hF
    exact cluster F fun n ↦ mem_of_superset (le_principal_iff.mp hF) (iInter_subset V n)
  · by_contra h
    choose g hg hg' using fun n ↦ not_subset.mp (show ¬ V n ⊆ W from fun hh ↦ h ⟨n, hh⟩)
    have hmem (n) : V n ∈ map g atTop := mem_map.mpr (mem_of_superset
      (Ici_mem_atTop n) fun m hm' ↦ hm hm' (hg m))
    obtain ⟨x, hx, hx'⟩ := cluster (map g atTop) hmem
    have hn : Wᶜ ∈ map g atTop := mem_map.mpr (Eventually.of_forall hg')
    exact (ho.isClosed_compl.closure_eq.subset (hx'.mem_closure_of_mem _ hn)) (hW hx)

/-- Cosets give a perfect map onto a metrizable space. -/
theorem pspace [T2Space G] {U : ℕ → Set G} (hu : CompleteAtOne U) :
    IsParacompactPSpace G := by
  obtain ⟨H, hc, V, hv, hs⟩ := complete_subgroup hu
  let q : G → G ⧸ H := QuotientGroup.mk
  have hq : IsQuotientMap q := QuotientGroup.isQuotientMap_mk H
  have he (x y : G) : q x = q y ↔ x⁻¹ * y ∈ H := QuotientGroup.eq
  have : T1Space (G ⧸ H) := QuotientGroup.t1Space_iff.mpr hc.isClosed
  have hb : (𝓝 (q 1)).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ q '' V n) := by
    rw [hasBasis_iff]
    intro W
    constructor
    · intro hw
      obtain ⟨O, how, ho, h1⟩ := mem_nhds_iff.mp hw
      have hho : (H : Set G) ⊆ q ⁻¹' O := by
        intro x hx
        have hx' : q 1 = q x := (he _ _).mpr (by simpa using hx)
        change q x ∈ O
        exact hx' ▸ h1
      obtain ⟨n, hn⟩ := hs _ (ho.preimage hq.continuous) hho
      exact ⟨n, trivial, (image_subset_iff.mpr hn).trans how⟩
    · rintro ⟨n, _, hn⟩
      change W ∈ 𝓝 ((1 : G) : G ⧸ H)
      rw [QuotientGroup.nhds_eq]
      exact mem_of_superset (image_mem_map (hv n)) hn
  have hcr : CompletelyRegularSpace G :=
    CompletelyRegularSpace.of_exists_uniformSpace ⟨IsTopologicalGroup.rightUniformSpace G, rfl⟩
  refine ⟨⟨⟩, G ⧸ H, inferInstance, q, CompactCosets.metrizableSpace hq he hc
    hb.isCountablyGenerated, hq.continuous, QuotientGroup.isClosedMap_coe hc, hq.surjective, ?_⟩
  intro z
  obtain ⟨x, rfl⟩ := hq.surjective z
  have hf : q ⁻¹' {q x} = (fun y ↦ x * y) '' (H : Set G) := by
    ext y
    constructor
    · intro hy
      exact ⟨x⁻¹ * y, (he x y).mp (mem_singleton_iff.mp hy).symm, mul_inv_cancel_left _ _⟩
    · rintro ⟨y, hy, rfl⟩
      exact mem_singleton_iff.mpr ((he _ _).mpr (by simpa using hy)).symm
  rw [hf]
  exact hc.image (continuous_const_mul x)

/-- TBE-OP-3580. A σ-para-Lindelöf remainder suffices. -/
theorem op3580 : ArhangelskiiTokgozGroupSigmaParaLindelofRemainderParacompactPSpace := by
  intro G Y g tG tY hg ht hr h
  obtain ⟨_, hu⟩ := complete_neighbourhoods hr h
  exact pspace hu

/-- TBE-OP-3278. Use the same locally countable family in every layer. -/
theorem op3278 : ArhangelskiiTokgozGroupParaLindelofRemainderParacompactPSpace := by
  intro G Y g tG tY hg ht hr h
  refine op3580 G Y hg ht hr (fun U ho hu ↦ ?_)
  obtain ⟨I, V, hl, hv, hc⟩ := h U ho hu
  refine ⟨fun _ ↦ I, fun _ ↦ V, fun _ ↦ ⟨hl, hv⟩, eq_univ_of_forall fun y ↦ ?_⟩
  exact mem_iUnion.mpr ⟨0, hc.ge (mem_univ y)⟩

end TopologyByExample.OpenProblems.Resolved.GroupRemainders
