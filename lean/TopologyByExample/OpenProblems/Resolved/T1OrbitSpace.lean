/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import all TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups2Part02
import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants

/-!
# Compact spaces with a second countable `T₁` orbit space

Let a second countable Hausdorff topological group act continuously on a compact Hausdorff space
`X`, such that the orbit space `Q` is second countable and `T₁`. The proof in the library for
Hausdorff orbit spaces (TBE-OP-1957) gives a continuous map from `X` to a second countable Hausdorff
space `Y` that is injective on every orbit. So `X` has a continuous injection into the second
countable `T₁` space `Q × Y`.

A compact Hausdorff space with a continuous injection into a second countable `T₁` space has a
`G_δ` diagonal: take all finite covers by preimages of basic open sets. By Šneĭder's theorem it is
metrizable. This proves TBE-OP-11263, a form of Open Problem 10.3.2 of *Topological Groups and
Related Structures* by Arhangel'skii and Tkachenko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.OpenProblems.Solutions.TbeOp1957

namespace TopologyByExample.OpenProblems.Resolved.T1OrbitSpace

private theorem secondCountable_of_injective {X Z : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [TopologicalSpace Z] [T1Space Z] [SecondCountableTopology Z] {e : X → Z}
    (he : Continuous e) (hinj : Injective e) : SecondCountableTopology X := by
  let S : Set (Set (Set Z)) := {V | (V.Finite ∧ V ⊆ countableBasis Z) ∧ range e ⊆ ⋃₀ V}
  have hS : S.Countable :=
    (countable_ofPred_finite_subset (countable_countableBasis Z)).mono fun V hV ↦ hV.1
  have hopen {V} (hV : V ∈ S) {U} (hU : U ∈ V) : IsOpen U := isOpen_of_mem_countableBasis
    (hV.1.2 hU)
  have key : diagonal X = ⋂ V ∈ S, ⋃ U ∈ V, (e ⁻¹' U) ×ˢ (e ⁻¹' U) := by
    refine Subset.antisymm ?_ ?_
    · rintro ⟨x, y⟩ (rfl : x = y)
      refine mem_iInter₂.2 fun V hV ↦ ?_
      obtain ⟨U, hU, hxU⟩ := hV.2 ⟨x, rfl⟩
      exact mem_iUnion₂.2 ⟨U, hU, hxU, hxU⟩
    · rintro ⟨x, y⟩ hxy
      by_contra hne
      have hne' : e x ≠ e y := hinj.ne hne
      have h (z : X) : ∃ U ∈ countableBasis Z, e z ∈ U ∧ ¬ (e x ∈ U ∧ e y ∈ U) := by
        by_cases hz : e z = e x
        · obtain ⟨U, hU, hzU, hUy⟩ := (isBasis_countableBasis Z).exists_subset_of_mem_open
            (show e z ∈ ({e y} : Set Z)ᶜ from hz ▸ hne') isOpen_compl_singleton
          exact ⟨U, hU, hzU, fun h ↦ hUy h.2 rfl⟩
        · obtain ⟨U, hU, hzU, hUx⟩ := (isBasis_countableBasis Z).exists_subset_of_mem_open
            (show e z ∈ ({e x} : Set Z)ᶜ from hz) isOpen_compl_singleton
          exact ⟨U, hU, hzU, fun h ↦ hUx h.1 rfl⟩
      choose U hU hzU hxyU using h
      obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun z ↦ e ⁻¹' U z)
        (fun z ↦ (isOpen_of_mem_countableBasis (hU z)).preimage he)
        fun z _ ↦ mem_iUnion.2 ⟨z, hzU z⟩
      have hV : U '' t ∈ S := by
        refine ⟨⟨t.finite_toSet.image U, image_subset_iff.2 fun z _ ↦ hU z⟩, ?_⟩
        rintro _ ⟨z, rfl⟩
        obtain ⟨w, hw, hz⟩ := mem_iUnion₂.1 (ht (mem_univ z))
        exact ⟨U w, ⟨w, hw, rfl⟩, hz⟩
      obtain ⟨_, ⟨w, -, rfl⟩, h⟩ := mem_iUnion₂.1 (mem_iInter₂.1 hxy _ hV)
      exact hxyU w h
  have : IsGδ (diagonal X) := by
    rw [key]
    refine .biInter_of_isOpen hS fun V hV ↦ isOpen_biUnion fun U hU ↦ ?_
    exact ((hopen hV hU).preimage he).prod ((hopen hV hU).preimage he)
  have := CompactHausdorff.compact_t2_gDelta_diagonal_metrizable this
  let := metrizableSpaceMetric X
  infer_instance

private theorem action_space {G X Q : Type} [Group G] [TopologicalSpace G] [TopologicalSpace X]
    [IsTopologicalGroup G] [SecondCountableTopology G] [CompactSpace X]
    [T2Space X] [MulAction G X] [ContinuousSMul G X] [TopologicalSpace Q] [T1Space Q]
    [SecondCountableTopology Q] (q : X → Q) (hq : IsQuotientMap q)
    (ho : ∀ x y : X, q x = q y ↔ ∃ g : G, g • x = y) : SecondCountableTopology X := by
  have hopen : IsOpenMap q := by
    intro U hU
    apply hq.isOpen_preimage.mp
    have he : q ⁻¹' (q '' U) = ⋃ g : G, (fun z ↦ g • z) '' U := by
      ext x
      constructor
      · rintro ⟨y, hy, he⟩
        obtain ⟨g, hg⟩ := (ho y x).mp he
        exact mem_iUnion.mpr ⟨g, y, hy, hg⟩
      · intro hx
        obtain ⟨g, y, hy, hg⟩ := mem_iUnion.mp hx
        exact ⟨y, hy, (ho y x).mpr ⟨g, hg⟩⟩
    rw [he]
    exact isOpen_iUnion fun g ↦ (Homeomorph.smul g : X ≃ₜ X).isOpenMap U hU
  have horbit (x : X) : IsClosed (MulAction.orbit G x) := by
    have he : MulAction.orbit G x = q ⁻¹' {q x} := by
      ext a
      exact (ho x a).symm.trans eq_comm
    rw [he]
    exact isClosed_singleton.preimage hq.continuous
  obtain ⟨V, hV⟩ := (𝓝 (1 : G)).exists_antitone_basis
  let R (n : ℕ) := moveRelation (V n) X
  obtain ⟨Y, tY, _, _, f, hf, hact, htest⟩ :=
    countable_factor (G := G) q hopen R (fun _ ↦ isClosed_closure)
  refine secondCountable_of_injective (hq.continuous.prodMk hf) fun x y hxy ↦ ?_
  have hqxy : q x = q y := congrArg Prod.fst hxy
  have hfxy : f x = f y := congrArg Prod.snd hxy
  by_contra hne
  obtain ⟨N, hn, hN⟩ := separate_pair (G := G) hne
  obtain ⟨n, _, hVn⟩ := hV.toHasBasis.mem_iff.mp hn
  obtain ⟨W, hw, hwin⟩ := factor_window hf hact x (horbit x) (hV.mem n)
  obtain ⟨a, b, ha, hb, haw, hbw, hsep⟩ := htest n x y hqxy hfxy (hN _ hVn) W hw
  obtain ⟨u, hu, hua⟩ := hwin a ((ho x a).mp ha.symm) haw
  obtain ⟨v, hv, hvb⟩ := hwin b ((ho x b).mp hb.symm) hbw
  exact hsep u v hua hvb (pair_in_relation _ x hu hv)

/-- TBE-OP-11263: a compact Hausdorff space with a continuous action of a second countable
Hausdorff group and a second countable `T₁` orbit space is second countable. -/
public theorem op11263 : SecondCountableGroupActionCompactT1SecondCountableOrbitSpace := by
  intro G X Q _ _ _ _ act q hG _ _ _ _ ha hq ho _ _
  let : MulAction G X := { smul := act, one_smul := ha.2.1, mul_smul := ha.2.2 }
  have : ContinuousSMul G X := ⟨ha.1⟩
  exact action_space (G := G) q hq ho

end TopologyByExample.OpenProblems.Resolved.T1OrbitSpace
