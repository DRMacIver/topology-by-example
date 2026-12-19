/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CoherentTotallyDisconnected
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Topology.Compactness.Paracompact

/-!
# A homogeneous hereditarily paracompact noncoherent space

Replace every point of the real line by two points. A neighbourhood of either
one contains both points over every sufficiently close, distinct coordinate.
Both copies have the same status. Base translations and permutations of the
two labels act transitively, and every section of the projection is continuous.

To refine a cover on any subspace, refine first on its projection. A selected
cover member suffices for all nearby fibres except possibly the centre, where
at most two members are needed. The second copy only doubles local multiplicity.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SymmetricDoubleLine

open FrontierMined

private structure Point where
  coord : ℝ
  label : Bool

private instance : TopologicalSpace Point where
  IsOpen U := ∀ p ∈ U, ∃ V : Set ℝ, IsOpen V ∧ p.coord ∈ V ∧
    ∀ q : Point, q.coord ∈ V → q.coord ≠ p.coord → q ∈ U
  isOpen_univ p _ := ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter U V hu hv p hp := by
    obtain ⟨A, ha, hpa, hu'⟩ := hu p hp.1
    obtain ⟨B, hb, hpb, hv'⟩ := hv p hp.2
    exact ⟨A ∩ B, ha.inter hb, ⟨hpa, hpb⟩, fun q hq hn ↦ ⟨hu' q hq.1 hn, hv' q hq.2 hn⟩⟩
  isOpen_sUnion S hs p hp := by
    obtain ⟨U, hu, hp⟩ := hp
    obtain ⟨V, hv, hx, h⟩ := hs U hu p hp
    exact ⟨V, hv, hx, fun q hq hn ↦ ⟨U, hu, h q hq hn⟩⟩

private theorem continuous_coord : Continuous Point.coord := by
  refine continuous_def.mpr fun V hv p hp ↦ ?_
  exact ⟨V, hv, hp, fun _ h _ ↦ h⟩

private theorem t1 : T1Space Point := by
  refine ⟨fun p ↦ isOpen_compl_iff.mp ?_⟩
  intro q _
  by_cases h : q.coord = p.coord
  · refine ⟨univ, isOpen_univ, mem_univ _, ?_⟩
    rintro _ _ hn rfl
    exact hn h.symm
  refine ⟨{p.coord}ᶜ, isOpen_compl_singleton, h, ?_⟩
  rintro _ hs _ rfl
  exact hs rfl

private theorem continuous_section (f : ℝ → Bool) :
    Continuous (fun x ↦ Point.mk x (f x)) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨V, hv, hV, h⟩ := hu _ hx
  refine Filter.mem_of_superset (hv.mem_nhds hV) ?_
  intro y hy
  by_cases e : y = x
  · exact e.symm ▸ hx
  exact h _ hy e

private theorem continuous_action (e : ℝ ≃ₜ ℝ) (σ : Bool ≃ Bool) :
    Continuous (fun p : Point ↦ Point.mk (e p.coord) (σ p.label)) := by
  refine continuous_def.mpr fun U hu p hp ↦ ?_
  obtain ⟨V, hv, hV, h⟩ := hu _ hp
  exact ⟨_, hv.preimage e.continuous, hV, fun q hq hn ↦
    h ⟨_, σ q.label⟩ hq (e.injective.ne hn)⟩

private theorem homogeneous : HomogeneousSpace Point := by
  refine ⟨fun p q ↦ ?_⟩
  let e := Homeomorph.addLeft (q.coord - p.coord)
  let σ := Equiv.swap p.label q.label
  refine ⟨{
    toFun := fun x ↦ ⟨e x.coord, σ x.label⟩
    invFun := fun x ↦ ⟨e.symm x.coord, σ.symm x.label⟩
    left_inv := fun x ↦ by simp
    right_inv := fun x ↦ by simp
    continuous_toFun := continuous_action e σ
    continuous_invFun := continuous_action e.symm σ.symm }, ?_⟩
  change Point.mk (q.coord - p.coord + p.coord) (σ p.label) = q
  simp [σ]

private theorem paracompact : HereditarilyParacompactSpace Point := by
  classical
  refine ⟨fun S ↦ ⟨fun α U ho hc ↦ ?_⟩⟩
  let f : S → ℝ := fun x ↦ x.val.coord
  let Y := range f
  let g : S → Y := rangeFactorization f
  have hg : Continuous g :=
    (continuous_coord.comp continuous_subtypeVal).subtype_mk _
  have surj : Function.Surjective g := rangeFactorization_surjective
  choose pick hp using iUnion_eq_univ_iff.mp hc
  have around (x : S) : ∃ W : Set Y, IsOpen W ∧ g x ∈ W ∧
      ∀ z : S, g z ∈ W → g z ≠ g x → z ∈ U (pick x) := by
    obtain ⟨V, hv, he⟩ := IsEmbedding.subtypeVal.isInducing.isOpen_iff.mp (ho (pick x))
    have hx : x.val ∈ V := by
      change x ∈ Subtype.val ⁻¹' V
      rw [he]
      exact hp x
    obtain ⟨A, ha, hxa, h⟩ := hv x.val hx
    refine ⟨_, ha.preimage continuous_subtypeVal, hxa, ?_⟩
    intro z hz hn
    rw [← he]
    exact h _ hz (fun he ↦ hn (Subtype.ext he))
  choose W hw hx hnear using around
  choose rep hrep using surj
  have hcover : ⋃ y : Y, W (rep y) = univ :=
    iUnion_eq_univ_iff.mpr fun y ↦ ⟨y, by simpa only [hrep] using hx (rep y)⟩
  obtain ⟨V, hv, hvc, hlf, hsub⟩ :=
    precise_refinement (fun y ↦ W (rep y)) (fun y ↦ hw _) hcover
  let B (x : S) := (g ⁻¹' V (g x)) ∩ U (pick x)
  refine ⟨S, B, fun x ↦ ((hv _).preimage hg).inter (ho _), ?_, ?_,
    fun x ↦ ⟨pick x, inter_subset_right⟩⟩
  · apply iUnion_eq_univ_iff.mpr
    intro z
    obtain ⟨y, hy⟩ := iUnion_eq_univ_iff.mp hvc (g z)
    by_cases he : g z = y
    · subst y
      exact ⟨z, hy, hp z⟩
    exact ⟨rep y, show g z ∈ V (g (rep y)) by rwa [hrep],
      hnear _ z (hsub y hy) (by rwa [hrep])⟩
  · intro z
    obtain ⟨A, hz, ha⟩ := hlf (g z)
    refine ⟨g ⁻¹' A, hg.continuousAt hz, ?_⟩
    let code : S → Y × Bool := fun x ↦ (g x, x.val.label)
    have hi : Function.Injective code := by
      rintro ⟨⟨x, i⟩, _⟩ ⟨⟨y, j⟩, _⟩ he
      have hxy : x = y := congrArg Subtype.val (congrArg Prod.fst he)
      have hij : i = j := congrArg Prod.snd he
      subst y j
      rfl
    refine ((ha.prod (finite_univ : (univ : Set Bool).Finite)).preimage hi.injOn).subset ?_
    rintro x ⟨w, ⟨hw, _⟩, hw'⟩
    exact ⟨⟨g w, hw, hw'⟩, mem_univ _⟩

private theorem noncoherent : ¬ CoherentSpace Point := by
  intro h
  have := t1
  let f : ℝ → Point := fun x ↦ ⟨x, false⟩
  let g : ℝ → Point := fun x ↦ ⟨x, decide (x = 0)⟩
  have hf : Continuous f := continuous_section _
  have hg : Continuous g := continuous_section _
  have hk : IsCompact (Icc (0 : ℝ) 1) := isCompact_Icc
  have hm := h.isCompact_inter _ _ (hk.image hf) (CoherentTotallyDisconnected.isSaturated_of_t1 _)
    (hk.image hg) (CoherentTotallyDisconnected.isSaturated_of_t1 _)
  have he : Point.coord '' (f '' Icc 0 1 ∩ g '' Icc 0 1) = Ioc 0 1 := by
    ext x
    constructor
    · rintro ⟨_, ⟨⟨y, hy, rfl⟩, ⟨z, _, hz⟩⟩, rfl⟩
      have e : z = y := congrArg Point.coord hz
      subst z
      have hn : y ≠ 0 := by
        intro he
        subst y
        simp [f, g] at hz
      exact ⟨lt_of_le_of_ne hy.1 hn.symm, hy.2⟩
    · intro hx
      have hu : x ∈ Icc 0 1 := ⟨hx.1.le, hx.2⟩
      exact ⟨f x, ⟨⟨x, hu, rfl⟩, ⟨x, hu, by simp [f, g, hx.1.ne']⟩⟩, rfl⟩
  have hc := (hm.image continuous_coord).isClosed
  rw [he] at hc
  have hm : (0 : ℝ) ∈ Ioc 0 1 := by
    rw [← hc.closure_eq, closure_Ioc zero_ne_one]
    exact ⟨le_rfl, zero_le_one⟩
  exact lt_irrefl _ hm.1

/-- TBE-OP-11136. Double each real symmetrically. -/
public theorem op11136 : Curated100Frontier11136 :=
  ⟨Point, inferInstance, paracompact, homogeneous, noncoherent⟩

assert_standard_axioms op11136

end TopologyByExample.OpenProblems.Solutions.SymmetricDoubleLine
