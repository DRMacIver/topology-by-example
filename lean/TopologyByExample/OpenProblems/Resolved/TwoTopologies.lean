/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.Spaces.OmegaOnePlusOne

/-!
# Countable ordinals with two topologies, and a point at infinity

Let `j` be an injection of the countable ordinals into the real line. On `ω₁ + 1` call a set open if
it is open in the order topology and its trace on `ω₁` is the preimage of an open set of reals. The
preimages of rational intervals and the last point form a countable network. A set is open if its
preimage under the identity of the compact space `ω₁ + 1` and under each convergent sequence of
reals in the range of `j` is open, so the space is compactly generated. A sequence of countable
ordinals has a subsequence that converges to some `γ` in `ω₁`, and whose images converge in the
extended real line. Its terms, with `γ` and at most one further point, form a set that is closed in
both topologies, so no sequence in `ω₁` converges to the last point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TwoTopologies

private theorem exists_injection : ∃ j : OmegaOne → ℝ, Function.Injective j := by
  have : #OmegaOne ≤ #ℝ := by
    rw [Cardinal.mk_real]
    refine le_trans (le_of_eq ?_) Cardinal.aleph_one_le_continuum
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  obtain ⟨j⟩ := Cardinal.le_def _ _ |>.1 this
  exact ⟨j, j.injective⟩

private noncomputable def j : OmegaOne → ℝ := exists_injection.choose

private theorem j_injective : Function.Injective j := exists_injection.choose_spec

/-- The countable ordinals with the topology of the real line. -/
private noncomputable abbrev realTopology : TopologicalSpace OmegaOne := induced j inferInstance

/-- The countable ordinals and one more point. -/
private def Space : Type := OnePoint OmegaOne

private def some (x : OmegaOne) : Space := (x : OnePoint OmegaOne)

private def top : Space := (OnePoint.infty : OnePoint OmegaOne)

private noncomputable instance : TopologicalSpace Space where
  IsOpen U := IsOpen (X := OnePoint OmegaOne) U ∧ ∃ V : Set ℝ, IsOpen V ∧ some ⁻¹' U = j ⁻¹' V
  isOpen_univ := ⟨isOpen_univ, univ, isOpen_univ, rfl⟩
  isOpen_inter := by
    rintro U U' ⟨hU, V, hV, h⟩ ⟨hU', V', hV', h'⟩
    exact ⟨hU.inter hU', V ∩ V', hV.inter hV', by rw [preimage_inter, h, h', preimage_inter]⟩
  isOpen_sUnion S hS := by
    refine ⟨isOpen_sUnion fun U hU ↦ (hS U hU).1, ?_⟩
    choose! V hV h using fun U hU ↦ (hS U hU).2
    refine ⟨⋃ U ∈ S, V U, isOpen_biUnion hV, ?_⟩
    simp only [preimage_iUnion]
    ext x
    simp only [mem_preimage, mem_sUnion, mem_iUnion, exists_prop]
    exact exists_congr fun U ↦ and_congr_right fun hU ↦ (Set.ext_iff.1 (h U hU) x)

private theorem isOpen_iff {U : Set Space} : IsOpen U ↔ IsOpen (X := OnePoint OmegaOne) U ∧
    ∃ V : Set ℝ, IsOpen V ∧ some ⁻¹' U = j ⁻¹' V := Iff.rfl

private theorem cases' (x : Space) : x = top ∨ ∃ a, x = some a := by
  induction x using OnePoint.rec with
  | infty => exact Or.inl rfl
  | coe a => exact Or.inr ⟨a, rfl⟩

private theorem some_injective : Function.Injective some := OnePoint.coe_injective

private theorem top_ne_some (a : OmegaOne) : top ≠ some a := OnePoint.infty_ne_coe a

/-- Convergence of the real numbers gives convergence in the space. -/
private theorem tendsto_some {u : ℕ → OmegaOne} {a : OmegaOne}
    (h : Tendsto (fun n ↦ j (u n)) atTop (𝓝 (j a))) :
    Tendsto (fun n ↦ some (u n)) atTop (𝓝 (some a)) := by
  refine tendsto_nhds.2 fun U hU ha ↦ ?_
  obtain ⟨-, V, hV, hUV⟩ := isOpen_iff.1 hU
  have haV : a ∈ j ⁻¹' V := hUV ▸ ha
  filter_upwards [h.eventually (hV.mem_nhds haV)] with n hn
  have : u n ∈ some ⁻¹' U := hUV ▸ hn
  exact this

private theorem compactlyGenerated : CompactlyGeneratedSpace Space := by
  refine compactlyGeneratedSpace_of_isOpen fun W hW ↦ isOpen_iff.2 ⟨?_, ?_⟩
  · exact hW (OnePoint OmegaOne) id (continuous_def.2 fun U hU ↦ (isOpen_iff.1 hU).1)
  · suffices h : IsOpen[realTopology] (some ⁻¹' W) by
      obtain ⟨V, hV, h⟩ := isOpen_induced_iff.1 h
      exact ⟨V, hV, h.symm⟩
    let : TopologicalSpace OmegaOne := realTopology
    have : FirstCountableTopology OmegaOne := firstCountableTopology_induced _ _ j
    rw [← isClosed_compl_iff]
    refine IsSeqClosed.isClosed fun u a hu ha haW ↦ ?_
    have ht : Tendsto (fun n ↦ some (u n)) atTop (𝓝 (some a)) :=
      tendsto_some ((continuous_induced_dom.tendsto a).comp ha)
    let f : C(OnePoint ℕ, Space) := OnePoint.continuousMapMkNat (fun n ↦ some (u n)) (some a) ht
    have ho := hW (OnePoint ℕ) f f.continuous
    have hev := (OnePoint.tendsto_nhds_infty (f := id)).1 tendsto_id _
      (ho.mem_nhds (show f OnePoint.infty ∈ W from haW))
    obtain ⟨-, s, -, hs, hsW⟩ := hev
    obtain ⟨n, hn⟩ := (isCompact_iff_finite.1 hs).infinite_compl.nonempty
    exact hu n (hsW hn)

private theorem network : SigmaLocallyFiniteNetwork Space := by
  let T : Set (Set Space) := insert {top} ((fun V ↦ some '' (j ⁻¹' V)) '' countableBasis ℝ)
  have hT : T.Countable := ((countable_countableBasis ℝ).image _).insert _
  obtain ⟨f, hf⟩ := hT.exists_eq_range ⟨_, mem_insert _ _⟩
  have hmem (t : Set Space) (ht : t ∈ T) : t ∈ ⋃ n, ({f n} : Set (Set Space)) := by
    rw [hf] at ht
    obtain ⟨n, rfl⟩ := ht
    exact mem_iUnion.2 ⟨n, rfl⟩
  refine ⟨fun n ↦ {f n}, fun x U hU hx ↦ ?_, fun n ↦ locallyFinite_of_finite _⟩
  rcases cases' x with rfl | ⟨a, rfl⟩
  · exact ⟨{top}, hmem _ (mem_insert _ _), rfl, singleton_subset_iff.2 hx⟩
  · obtain ⟨-, V, hV, hUV⟩ := isOpen_iff.1 hU
    have haV : a ∈ j ⁻¹' V := hUV ▸ hx
    obtain ⟨B, hB, haB, hBV⟩ :=
      (isBasis_countableBasis ℝ).exists_subset_of_mem_open haV hV
    refine ⟨some '' (j ⁻¹' B), hmem _ (Or.inr ⟨B, hB, rfl⟩), ⟨a, haB, rfl⟩, ?_⟩
    rintro _ ⟨b, hb, rfl⟩
    exact (hUV.symm.subset (hBV hb) : b ∈ some ⁻¹' U)

private theorem not_sequential : ¬SequentialSpace Space := by
  intro h
  have hs : IsSeqClosed (range some) := by
    intro u x hu hx
    rcases cases' x with rfl | ⟨a, rfl⟩
    swap
    · exact mem_range_self a
    choose α hα using hu
    obtain ⟨γ, -, φ, hφ, hγ⟩ := (isSeqCompact_univ (X := OmegaOne)) (x := α) fun _ ↦ mem_univ _
    obtain ⟨r, -, ψ, hψ, hr⟩ := (isCompact_univ (X := EReal)).isSeqCompact
      (x := fun n ↦ (j (α (φ n)) : EReal)) fun _ ↦ mem_univ _
    let β : ℕ → OmegaOne := α ∘ φ ∘ ψ
    have hβ : Tendsto β atTop (𝓝 γ) := hγ.comp hψ.tendsto_atTop
    let C : Set ℝ := (fun x : ℝ ↦ (x : EReal)) ⁻¹' insert r (range fun n ↦ (j (β n) : EReal)) ∪
      {j γ}
    have hC : IsClosed C := (hr.isCompact_insert_range.isClosed.preimage
      continuous_coe_real_ereal).union isClosed_singleton
    have hF : j ⁻¹' C = insert γ (range β) ∪ {δ | (j δ : EReal) = r} := by
      ext δ
      simp only [C, mem_preimage, mem_union, mem_insert_iff, mem_range, mem_singleton_iff,
        mem_ofPred_eq, EReal.coe_eq_coe_iff, j_injective.eq_iff]
      tauto
    have hfin : {δ : OmegaOne | (j δ : EReal) = r}.Subsingleton := fun δ hδ δ' hδ' ↦
      j_injective (EReal.coe_injective (Eq.trans hδ (Eq.symm hδ')))
    have hFc : IsCompact (j ⁻¹' C) := by
      rw [hF]
      exact hβ.isCompact_insert_range.union hfin.finite.isCompact
    have ho : IsOpen (some '' (j ⁻¹' C))ᶜ := by
      refine isOpen_iff.2 ⟨OnePoint.isOpen_compl_image_coe.2 ⟨hFc.isClosed, hFc⟩, Cᶜ,
        hC.isOpen_compl, ?_⟩
      rw [preimage_compl, some_injective.preimage_image, preimage_compl]
    have hev := (hx.comp (hφ.comp hψ).tendsto_atTop).eventually
      (ho.mem_nhds fun ⟨a, _, h⟩ ↦ top_ne_some a h.symm)
    obtain ⟨n, hn⟩ := hev.exists
    refine (hn ⟨β n, ?_, hα _⟩).elim
    rw [hF]
    exact Or.inl (Or.inr (mem_range_self n))
  have hcl := hs.isClosed
  have ho : IsOpen (X := OnePoint OmegaOne) (range some)ᶜ := (isOpen_iff.1 hcl.isOpen_compl).1
  have ho : IsOpen (((↑) : OmegaOne → OnePoint OmegaOne) '' univ)ᶜ := by
    rw [image_univ]
    exact ho
  exact OmegaOne.not_compactSpace ⟨(OnePoint.isOpen_compl_image_coe.1 ho).2⟩

open FrontierMined in
/-- A compactly generated space with a σ-locally finite network need not be sequential. -/
theorem op11279 : RankedTriple0087 :=
  ⟨Space, inferInstance, compactlyGenerated, not_sequential, network⟩

end TopologyByExample.OpenProblems.Resolved.TwoTopologies
