/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import Mathlib.Tactic
import Mathlib.Topology.NoetherianSpace
import TopologyByExample.Spaces.AlmostDisjointMotion.Extend
import TopologyByExample.Spaces.AlmostDisjointMotion.Rigid

/-!
# A countable space whose homeomorphism group is infinite and locally finite

Under the Continuum Hypothesis there is a countable Noetherian `T₁` space `X` with the following
properties. The homeomorphism group of `X` is countably infinite and every homeomorphism of `X` has
finite order. The homeomorphism group is a topological group in the compact-open topology. The space
is strongly locally homogeneous: every open neighbourhood of a point contains an open neighbourhood
`U` such that any two points of `U` can be interchanged by a homeomorphism that is the identity
outside `U`.

The proper closed subsets of `X` are the unions of finitely many points and finitely many members of
an almost disjoint system of infinite subsets of `X`. A closed set in such a space is mapped onto
itself by every homeomorphism that maps it to a superset. This implies that inversion is continuous
in the compact-open topology.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.Motion

open TopologyByExample.AlmostDisjointMotion

/-- The homeomorphism group of a space all of whose subsets are compact is a topological group. -/
theorem compactOpenHomeoGroup {X : Type*} [TopologicalSpace X] (hX : ∀ K : Set X, IsCompact K) :
    CompactOpenHomeoGroup X := by
  have h0 : LocallyCompactSpace X := ⟨fun _ V hV ↦ ⟨V, hV, subset_rfl, hX V⟩⟩
  have key (U : Set X) (hU : IsOpen U) (q : X ≃ₜ X) (hq : MapsTo q U U) (y : X) (hy : q y ∈ U) :
      y ∈ U := by
    let V (n : ℕ) : Set X := q^[n] ⁻¹' U
    have hV (n : ℕ) : IsOpen (V n) := hU.preimage (q.continuous.iterate n)
    have hm : Monotone V := monotone_nat_of_le_succ fun n x hx ↦ by
      change q^[n + 1] x ∈ U
      rw [iterate_succ_apply']
      exact hq hx
    obtain ⟨n, hn⟩ := (hX (⋃ n, V n)).elim_directed_cover V hV subset_rfl hm.directed_le
    obtain ⟨x, rfl⟩ := q.surjective.iterate n y
    refine hn (mem_iUnion.2 ⟨n + 1, ?_⟩)
    change q^[n + 1] x ∈ U
    rwa [iterate_succ_apply']
  let t : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hc : Continuous fun h : X ≃ₜ X ↦ h.toContinuousMap := continuous_induced_dom
  refine ⟨continuous_induced_rng.2 ?_, continuous_induced_rng.2 ?_⟩
  · exact (hc.comp continuous_snd).compCM (hc.comp continuous_fst)
  · refine ContinuousMap.continuous_compactOpen.2 fun C _ U hU ↦ ?_
    refine isOpen_iff_mem_nhds.2 fun f hf ↦ ?_
    have h1 : {g : X ≃ₜ X | MapsTo g U (f '' U)} ∈ 𝓝 f :=
      ((ContinuousMap.isOpen_setOfPred_mapsTo (hX U) (f.isOpenMap U hU)).preimage hc).mem_nhds
        (mapsTo_image f U)
    refine Filter.mem_of_superset h1 fun g hg x hx ↦ ?_
    refine key U hU (g.trans f.symm) (fun y hy ↦ ?_) _ ?_
    · obtain ⟨z, hz, h3⟩ := hg hy
      change f.symm (g y) ∈ U
      rwa [← h3, f.symm_apply_apply]
    · change f.symm (g (g.symm x)) ∈ U
      rw [g.apply_symm_apply]
      exact hf hx

variable {G X : Type} [Group G] [MulAction G X] {Φ : Frame G X} {𝒟 : Set (Set X)}

/-- The topology whose proper closed sets are the small sets. -/
@[instance_reducible]
def smallTopology (𝒟 : Set (Set X)) : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ C, Small 𝒟 C ∧ x ∉ C ∧ Cᶜ ⊆ U
  isOpen_univ _ _ := ⟨∅, small_of_finite 𝒟 finite_empty, notMem_empty _, subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨C, h1, h2, h3⟩ := hU x hx.1
    obtain ⟨C', h4, h5, h6⟩ := hV x hx.2
    exact ⟨C ∪ C', h1.union h4, fun h ↦ h.elim h2 h5, fun y hy ↦
      ⟨h3 fun h ↦ hy (.inl h), h6 fun h ↦ hy (.inr h)⟩⟩
  isOpen_sUnion 𝒰 h𝒰 x := by
    rintro ⟨U, hU, hx⟩
    obtain ⟨C, h1, h2, h3⟩ := h𝒰 U hU x hx
    exact ⟨C, h1, h2, h3.trans (subset_sUnion_of_mem hU)⟩

theorem Small.smul (h𝒟 : System Φ 𝒟) {C : Set X} (hC : Small 𝒟 C) (g : G) : Small 𝒟 (g • C) := by
  obtain ⟨F, 𝓕, hF, h𝓕, h1, rfl⟩ := hC
  refine ⟨g • F, (g • ·) '' 𝓕, hF.smul_set, h𝓕.image _, ?_, ?_⟩
  · rintro _ ⟨D, hD, rfl⟩
    exact h𝒟.inv g D (h1 hD)
  · rw [smul_set_union, sUnion_image, sUnion_eq_biUnion, smul_set_iUnion₂]

theorem finite_inter (h𝒟 : System Φ 𝒟) {C D : Set X} (hC : Small 𝒟 C) (hD : D ∈ 𝒟) {x : X}
    (hx : x ∈ D) (hxC : x ∉ C) : (D ∩ C).Finite := by
  obtain ⟨F, 𝓕, hF, h𝓕, h1, rfl⟩ := hC
  rw [inter_union_distrib_left, sUnion_eq_biUnion, inter_iUnion₂]
  refine (hF.inter_of_right D).union (h𝓕.biUnion fun D' hD' ↦ h𝒟.ad D hD D' (h1 hD') ?_)
  rintro rfl
  exact hxC (.inr ⟨D, hD', hx⟩)

section Topology

variable [t : TopologicalSpace X]

theorem isClosed_small (ht : t = smallTopology 𝒟) {C : Set X} (hC : Small 𝒟 C) : IsClosed C := by
  subst ht
  exact @IsClosed.mk X (smallTopology 𝒟) C fun x hx ↦ ⟨C, hC, hx, subset_rfl⟩

theorem exists_small (ht : t = smallTopology 𝒟) {A : Set X} (hA : IsClosed A) {x : X}
    (hx : x ∉ A) : ∃ C, Small 𝒟 C ∧ x ∉ C ∧ A ⊆ C := by
  subst ht
  obtain ⟨C, h1, h2, h3⟩ := hA.isOpen_compl x hx
  exact ⟨C, h1, h2, compl_subset_compl.1 h3⟩

theorem isCompact_all (h𝒟 : System Φ 𝒟) (ht : t = smallTopology 𝒟) (K : Set X) :
    IsCompact K := by
  have step (K : Set X) (hK : ∀ x ∈ K, ∀ C, Small 𝒟 C → x ∉ C → ∀ K' ⊆ K ∩ C, IsCompact K') :
      IsCompact K := by
    rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact isCompact_empty
    refine isCompact_of_finite_subcover fun {ι} U hU hKU ↦ ?_
    classical
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hKU hx)
    obtain ⟨C, hC, hxC, h1⟩ := exists_small ht (hU i).isClosed_compl (notMem_compl_iff.2 hi)
    obtain ⟨s, hs⟩ := (hK x hx C hC hxC (K \ U i) fun y hy ↦ ⟨hy.1, h1 hy.2⟩).elim_finite_subcover
      U hU (sdiff_subset.trans hKU)
    refine ⟨insert i s, fun y hy ↦ ?_⟩
    by_cases h2 : y ∈ U i
    · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self i s, h2⟩
    · obtain ⟨j, hj, h3⟩ := mem_iUnion₂.1 (hs ⟨hy, h2⟩)
      exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, h3⟩
  have h1 (D : Set X) (hD : D ∈ 𝒟) (K : Set X) (hK : K ⊆ D) : IsCompact K :=
    step K fun x hx C hC hxC K' hK' ↦ ((finite_inter h𝒟 hC hD (hK hx) hxC).subset
      (hK'.trans (inter_subset_inter_left C hK))).isCompact
  refine step K fun x _ C hC _ K' hK' ↦ ?_
  obtain ⟨F, 𝓕, hF, h𝓕, h2, rfl⟩ := hC
  have h3 : K' = (K' ∩ F) ∪ ⋃ D ∈ 𝓕, K' ∩ D := by
    rw [← inter_iUnion₂, ← inter_union_distrib_left, ← sUnion_eq_biUnion]
    exact (inter_eq_left.2 (hK'.trans inter_subset_right)).symm
  rw [h3]
  exact (hF.inter_of_right K').isCompact.union
    (h𝓕.isCompact_biUnion fun D hD ↦ h1 D (h2 hD) _ inter_subset_right)

/-- The homeomorphism given by an element of the group. -/
def motion (h𝒟 : System Φ 𝒟) (ht : t = smallTopology 𝒟) (g : G) : X ≃ₜ X where
  toEquiv := MulAction.toPerm g
  continuous_toFun := by
    refine continuous_def.2 fun U hU ↦ ?_
    subst ht
    intro x hx
    obtain ⟨C, h1, h2, h3⟩ := hU _ hx
    refine ⟨g⁻¹ • C, Small.smul h𝒟 h1 g⁻¹, fun h ↦ h2 ?_, fun y hy ↦ h3 fun h ↦ hy ?_⟩
    · rwa [mem_smul_set_iff_inv_smul_mem, inv_inv] at h
    · rwa [mem_smul_set_iff_inv_smul_mem, inv_inv]
  continuous_invFun := by
    refine continuous_def.2 fun U hU ↦ ?_
    subst ht
    intro x hx
    obtain ⟨C, h1, h2, h3⟩ := hU _ hx
    exact ⟨g • C, Small.smul h𝒟 h1 g, fun h ↦ h2 (mem_smul_set_iff_inv_smul_mem.1 h),
      fun y hy ↦ h3 fun h ↦ hy (mem_smul_set_iff_inv_smul_mem.2 h)⟩

theorem subset_of_infinite (h𝒟 : System Φ 𝒟) (ht : t = smallTopology 𝒟) {A D : Set X}
    (hD : D ∈ 𝒟) (hA : IsClosed A) (h : (D ∩ A).Infinite) : D ⊆ A := by
  intro x hx
  by_contra hxA
  obtain ⟨C, hC, hxC, hAC⟩ := exists_small ht hA hxA
  exact h ((finite_inter h𝒟 hC hD hx hxC).subset (inter_subset_inter_right D hAC))

/-- Homeomorphisms map the members of the system onto members of the system. -/
theorem image_mem (h𝒟 : System Φ 𝒟) (ht : t = smallTopology 𝒟) (h : X ≃ₜ X) {D : Set X}
    (hD : D ∈ 𝒟) : h '' D ∈ 𝒟 := by
  have hDc := isClosed_small ht (small_of_mem hD)
  have hhD : IsClosed (h '' D) := h.isClosedMap D hDc
  obtain ⟨a, ha, -⟩ := h𝒟.co D (small_of_mem hD)
  obtain ⟨C, ⟨F, 𝓕, hF, h𝓕, h1, rfl⟩, -, h2⟩ :=
    exists_small ht hhD (x := h a) fun ⟨b, hb, hba⟩ ↦ ha (h.injective hba ▸ hb)
  have hinf : (h '' D).Infinite := (h𝒟.inf D hD).image h.injective.injOn
  obtain ⟨D', hD', h3⟩ : ∃ D' ∈ 𝓕, (h '' D ∩ D').Infinite := by
    by_contra! hno
    refine hinf (((hF.inter_of_right (h '' D)).union
      (h𝓕.biUnion fun D' hD' ↦ hno D' hD')).subset fun x hx ↦ ?_)
    rcases h2 hx with h4 | ⟨D', hD', h4⟩
    · exact .inl ⟨hx, h4⟩
    · exact .inr (mem_biUnion hD' ⟨hx, h4⟩)
  have h4 : D' ⊆ h '' D := subset_of_infinite h𝒟 ht (h1 hD') hhD (inter_comm _ _ ▸ h3)
  have h5 : D ⊆ h ⁻¹' D' := by
    refine subset_of_infinite h𝒟 ht hD
      ((isClosed_small ht (small_of_mem (h1 hD'))).preimage h.continuous) ?_
    refine Infinite.of_image h (h3.mono ?_)
    rintro _ ⟨⟨x, hx, rfl⟩, h6⟩
    exact ⟨x, ⟨hx, h6⟩, rfl⟩
  rw [(image_subset_iff.2 h5).antisymm h4]
  exact h1 hD'

end Topology

open Cardinal

/-- The properties of the space. -/
theorem exists_space (hCH : continuum.{0} = aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧ ¬FiniteHomeomorphismGroup X ∧ CountableHomeomorphismGroup X ∧
      TorsionHomeomorphismGroup X ∧ CompactOpenHomeoGroup X ∧
        StronglyLocallyHomogeneousSpace X := by
  obtain ⟨G, X, _, _, Φ, 𝒟, hX, h𝒟, hrig⟩ := exists_rigid_system hCH
  let t := smallTopology 𝒟
  have ht : t = smallTopology 𝒟 := rfl
  have hhom (h : X ≃ₜ X) : ∃ g : G, ∀ p, h p = g • p :=
    hrig h.toEquiv fun D hD ↦ image_mem h𝒟 ht h hD
  have hT1 : T1Space X := ⟨fun x ↦ isClosed_small ht (small_of_finite 𝒟 (finite_singleton x))⟩
  have hinf : Infinite X := infinite_univ_iff.1 fun h ↦ by
    obtain ⟨a, ha, -⟩ := h𝒟.co _ (small_of_finite 𝒟 h)
    exact ha (mem_univ a)
  refine ⟨X, t, inferInstance, fun ⟨h⟩ ↦ ?_, ⟨?_⟩, ⟨fun h ↦ ?_⟩,
    compactOpenHomeoGroup (isCompact_all h𝒟 ht), ⟨fun x W hW hx ↦ ?_⟩⟩
  · obtain ⟨a⟩ := hinf.nonempty
    refine not_injective_infinite_finite (β := X ≃ₜ X)
      (fun b : X ↦ motion h𝒟 ht (h𝒟.move ∅ (small_of_finite 𝒟 finite_empty) a (notMem_empty a) b
        (notMem_empty b) 0).choose) fun b c hbc ↦ ?_
    have h1 (b : X) := (h𝒟.move ∅ (small_of_finite 𝒟 finite_empty) a (notMem_empty a) b
        (notMem_empty b) 0).choose_spec.2.2
    exact (h1 b).symm.trans ((congrArg (fun k : X ≃ₜ X ↦ k a) hbc).trans (h1 c))
  · have := Φ.countable
    choose g hg using hhom
    refine Injective.countable (f := g) fun h k hhk ↦ Homeomorph.ext fun p ↦ ?_
    rw [hg h, hg k, hhk]
  · obtain ⟨g, hg⟩ := hhom h
    obtain ⟨n, hn⟩ := Φ.exh g
    have hfin : Finite (Φ.lev n) := (Φ.fin n).to_subtype
    obtain ⟨m, hm, h1⟩ := (isOfFinOrder_of_finite (⟨g, hn⟩ : Φ.lev n)).exists_pow_eq_one
    refine ⟨m, hm, funext fun p ↦ ?_⟩
    have h2 : (h : X → X) = (g • ·) := funext hg
    rw [h2, smul_iterate_apply, show g ^ m = 1 from congrArg Subtype.val h1, one_smul]
    rfl
  · obtain ⟨C, hC, hxC, h1⟩ := exists_small ht hW.isClosed_compl (notMem_compl_iff.2 hx)
    refine ⟨Cᶜ, (isClosed_small ht hC).isOpen_compl, hxC, compl_subset_comm.1 h1,
      fun a ha b hb ↦ ?_⟩
    obtain ⟨g, -, hg, hgab⟩ := h𝒟.move C hC a ha b hb 0
    exact ⟨motion h𝒟 ht g, hgab, fun z hz ↦ hg z (notMem_compl_iff.1 hz)⟩

/-- **TBE-OP-11501.** Under the Continuum Hypothesis there is a strongly locally homogeneous `T₀`
space with a countably infinite homeomorphism group. -/
public theorem op11501 : continuum.{0} = aleph 1 →
    FrontierMined.HomeomorphismObstructionRowMUA11501 := fun hCH ↦ by
  obtain ⟨X, t, h1, h2, h3, -, -, h4⟩ := exists_space hCH
  exact ⟨X, t, h1, h2, h3, h4⟩

/-- **TBE-OP-11646.** Under the Continuum Hypothesis there is a strongly locally homogeneous `T₀`
space whose homeomorphism group is infinite, has only elements of finite order and is a topological
group in the compact-open topology. -/
public theorem op11646 : continuum.{0} = aleph 1 →
    FrontierMined.HomeomorphismObstructionRowMUA11646 := fun hCH ↦ by
  obtain ⟨X, t, h1, h2, -, h3, h4, h5⟩ := exists_space hCH
  exact ⟨X, t, h1, h2, h3, h4, h5⟩

end TopologyByExample.OpenProblems.Resolved.Motion
