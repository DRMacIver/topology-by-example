/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.Spaces.BingPart02

/-!
# TBE-OP-2915: a zero-dimensional metacompact normal space without property `C`

We disprove `Opit2Ch57To70.FedorchukMetacompactFiniteDimIsC`, Fedorchuk's question (*Open
Problems in Topology II*, Chapter 58, Question 10) whether every weakly paracompact
(metacompact) finite-dimensional space is a `C`-space.

The witness is Michael's subspace of Bing's Example G (`BingExampleG.Michael`), which is normal,
`T₁` and metacompact. Its finite open covers have finite disjoint open refinements, obtained by
recording the index assigned to each principal point (`michael_dim_zero`). Repeating the open
cover by sets containing at most one principal point in every inning obstructs property `C`
(`michael_not_c`): a bounded-size compatibility argument for the finite patterns of basic
neighbourhoods produces two principal points in one member of a disjoint refinement.

Every `C`-space is screenable; by classical theorems of Bing (normal screenable spaces are
collectionwise normal) and of Michael and Nagami (metacompact collectionwise normal spaces are
paracompact), which are not formalized here, any normal metacompact non-paracompact
finite-dimensional space answers the question. The answer is elementary for the question as
printed. No published source recording this answer was found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2915

open BingExampleG

private theorem isolated_open {S : Set Michael} (hS : ∀ r, mPoint r ∉ S) : IsOpen S := by
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  have hp : x.val ∉ range point := by
    rintro ⟨r, hr⟩
    exact hS r ((show x = mPoint r from Subtype.ext hr.symm) ▸ hx)
  exact ⟨Subtype.val ⁻¹' {x.val}, fun y hy ↦ (Subtype.ext hy : y = x) ▸ hx,
    (isOpen_singleton_of_not_principal hp).preimage continuous_subtypeVal, rfl⟩

/-- Every finite open cover of Michael's space has a finite disjoint open refinement. -/
theorem michael_dim_zero : OpenProblems.CoveringDimLe 0 Michael := by
  classical
  intro k U ho hc
  have hchoice (x : Michael) : ∃ i, x ∈ U i := mem_iUnion.mp (hc ▸ mem_univ x)
  choose idx hidx using hchoice
  let A (i : Fin k) : Coord := {r | idx (mPoint r) = i}
  let P (i : Fin k) := (Subtype.val ⁻¹' yes (A i) : Set Michael)
  have hP (i) : IsClopen (P i) := (isClopen_yes _).preimage continuous_subtypeVal
  let W (i : Fin k) := U i ∩ P i ∩ ⋂ j ∈ Finset.univ.erase i, (P j)ᶜ
  have hWo (i) : IsOpen (W i) := ((ho i).inter (hP i).isOpen).inter
    (isOpen_biInter_finset fun j _ ↦ (hP j).isClosed.isOpen_compl)
  have hw (r : ℝ) : mPoint r ∈ W (idx (mPoint r)) := by
    refine ⟨⟨hidx _, rfl⟩, mem_iInter₂.mpr fun j hj he ↦ ?_⟩
    exact Finset.ne_of_mem_erase hj (show idx (mPoint r) = j from he).symm
  have hpair {x : Michael} {i j} (hi : x ∈ W i) (hj : x ∈ W j) : i = j := by
    by_contra h
    exact mem_iInter₂.mp hi.2 j (Finset.mem_erase.mpr ⟨Ne.symm h, Finset.mem_univ _⟩) hj.1.2
  let E (i : Fin k) := {x | x ∉ ⋃ j, W j} ∩ {x | idx x = i}
  have hE (i) : IsOpen (E i) := isolated_open fun r hr ↦ hr.1 (mem_iUnion.mpr ⟨_, hw r⟩)
  refine ⟨k, fun i ↦ W i ∪ E i, fun i ↦ ⟨(hWo i).union (hE i), i, ?_⟩, ?_, ?_⟩
  · rintro x (hx | hx)
    · exact hx.1.1
    · exact (hx.2 : idx x = i) ▸ hidx x
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ ⋃ i, W i
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨i, Or.inl hi⟩
    · exact mem_iUnion.mpr ⟨idx x, Or.inr ⟨hx, rfl⟩⟩
  · intro x
    apply ncard_le_one_iff_subsingleton.mpr
    rintro i (hi | hi) j (hj | hj)
    · exact hpair hi hj
    · exact (hj.1 (mem_iUnion.mpr ⟨_, hi⟩)).elim
    · exact (hi.1 (mem_iUnion.mpr ⟨_, hj⟩)).elim
    · exact hi.2.symm.trans hj.2

/-- Repeating one open cover of Michael's space already obstructs property C. -/
theorem michael_not_c : ¬ Opit2Ch57To70.IsCSpace Michael := by
  classical
  let U := {V : Set Michael | IsOpen V ∧ (mPoint ⁻¹' V).Subsingleton}
  have hc : ⋃₀ U = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases h : x.val ∈ range point
    · obtain ⟨r, hr⟩ := h
      let V : Set Michael := Subtype.val ⁻¹' yes {r}
      have hV (s : ℝ) : mPoint s ∈ V ↔ s = r := Iff.rfl
      exact mem_sUnion.mpr ⟨V, ⟨(isClopen_yes _).isOpen.preimage continuous_subtypeVal,
        fun a ha b hb ↦ (hV a).mp ha |>.trans ((hV b).mp hb).symm⟩,
        (show mPoint r = x from Subtype.ext hr) ▸ (hV r).mpr rfl⟩
    · refine mem_sUnion.mpr ⟨Subtype.val ⁻¹' {x.val},
        ⟨(isOpen_singleton_of_not_principal h).preimage continuous_subtypeVal, ?_⟩, rfl⟩
      exact fun a ha _ _ ↦ (h ⟨a, ha⟩).elim
  intro hC
  obtain ⟨V, hV, hcov⟩ := Classical.not_not.mp
    (hC (fun _ ↦ U) (fun _ ↦ ⟨fun _ h ↦ h.1, hc⟩))
  have hchoose (r : ℝ) : ∃ n, ∃ W ∈ V n, mPoint r ∈ W := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov ▸ mem_univ (mPoint r))
    exact ⟨n, mem_sUnion.mp hn⟩
  choose n W hW hr using hchoose
  choose f _ hsub using fun r ↦ (nhds_mPoint r).mem_iff.mp
    (((hV (n r)).1 (W r) (hW r)).1.mem_nhds (hr r))
  let tag (r : ℝ) := (n r, (f r).card)
  obtain ⟨k, hk⟩ : ∃ k, {r | tag r = k}.Infinite := by
    by_contra! h
    apply not_countable_univ (α := ℝ)
    exact (countable_iUnion fun k ↦ (h k).countable).mono fun r _ ↦
      mem_iUnion.mpr ⟨tag r, rfl⟩
  obtain ⟨x, hx⟩ := compatible_of_bounded (fun r ↦ (point r).support) k.2 hk f
    (fun r h ↦ le_of_eq (congrArg Prod.snd h))
  obtain ⟨r, hrx, s, hsx, hrs⟩ := hx.nontrivial
  have hnr : n r = k.1 := congrArg Prod.fst hrx.1
  have hns : n s = k.1 := congrArg Prod.fst hsx.1
  let y := truncate ⟨x⟩ (f r ∪ f s)
  have hy₁ : y ∈ W r := hsub r <| cyl_trans hrx.2
    (truncate_mem_cyl (Space.mk x) Finset.subset_union_left)
  have hy₂ : y ∈ W s := hsub s <| cyl_trans hsx.2
    (truncate_mem_cyl (Space.mk x) Finset.subset_union_right)
  have he : W r = W s := by
    by_contra hn
    exact disjoint_left.mp ((hV k.1).2 (hnr ▸ hW r) (hns ▸ hW s) hn) hy₁ hy₂
  obtain ⟨Z, hZ, hWZ⟩ := ((hV (n r)).1 (W r) (hW r)).2
  exact hrs (hZ.2 (hWZ (hr r)) (hWZ (he.symm ▸ hr s)))

/-- Michael's metacompact normal T₁ space has covering dimension zero and fails property C. -/
theorem disproved : ¬ Opit2Ch57To70.FedorchukMetacompactFiniteDimIsC :=
  fun h ↦ michael_not_c (h Michael inferInstance inferInstance inferInstance ⟨0, michael_dim_zero⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp2915
