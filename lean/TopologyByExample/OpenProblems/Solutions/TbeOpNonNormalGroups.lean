/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08

/-!
# Solutions to 8 frontier open problems on non-normal topological groups

We prove 8 frontier-mined open problems on non-normal topological groups in ZFC using two
constructions. Four are recorded from this module (`TBE-OP-10266`, `10541`, `9964` and `10644`);
`TBE-OP-9748`, `9773`, `10542` and `10647` are alternative proofs of problems already recorded
from other proofs.

1. `SigmaZMod2 × (ℝ → ZMod 2)` (4 problems: `TBE-OP-10266`, `10541`, `9964`, `10644`):
   the product of the `Σ`-product `Σ(ℝ → ZMod 2)` (countably supported functions `ℝ → ZMod 2`)
   with the compact cube `ℝ → ZMod 2`. It is a countably compact (hence pseudocompact, countably
   paracompact, and countably metacompact) topological abelian group, yet not normal (witnessed by
   the diagonal `{(x, x)}` and `Σ × {const 1}`, following Tamano's theorem).
2. `CountableSupportPiReal` (`Set ℝ → ℝ` with the countable-support P-space topology; 4 problems:
   `TBE-OP-9748`, `9773`, `10542`, `10647`): a T₁ P-space topological additive group (hence
   sequentially discrete, without nontrivial convergent sequences, and anticompact) that is not
   normal by a cardinal-shifted version of A. H. Stone's 1948 proof on `ω₁` recursion steps.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions

namespace NonNormalGroups

/-! ### Part 1: `SigmaZMod2 × (ℝ → ZMod 2)` -/

/-- Discrete topology on `ZMod 2`. -/
private local instance instTopZMod2 : TopologicalSpace (ZMod 2) := ⊥
private local instance : DiscreteTopology (ZMod 2) := ⟨rfl⟩

/-- The `Σ`-product of `ℝ`-many copies of `ZMod 2`: functions `ℝ → ZMod 2` with countable
support. -/
private def sigmaZMod2Subgroup : AddSubgroup (ℝ → ZMod 2) where
  carrier := {f : ℝ → ZMod 2 | {r : ℝ | f r ≠ 0}.Countable}
  add_mem' {f g} hf hg := by
    refine (hf.union hg).mono fun r hr ↦ ?_
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or, not_ne_iff] at h
    exact hr (by simp [h.1, h.2])
  zero_mem' := by simp
  neg_mem' {f} hf := by simpa using hf

private abbrev SigmaZMod2 : Type := sigmaZMod2Subgroup

private abbrev SigmaTimesCube : Type := SigmaZMod2 × (ℝ → ZMod 2)

private theorem admitsTopologicalGroupStructure_sigmaTimesCube :
    AdmitsTopologicalGroupStructure SigmaTimesCube := by
  let g : Group SigmaTimesCube := inferInstanceAs (Group (Multiplicative SigmaTimesCube))
  exact ⟨g, @IsTopologicalGroup.mk _ _ g
    (@ContinuousMul.mk _ _ g.toMul continuous_add)
    (@ContinuousInv.mk _ _ g.toInv continuous_neg)⟩

private theorem seqCompactSpace_sigmaZMod2 : SeqCompactSpace SigmaZMod2 := by
  classical
  refine ⟨fun u _ ↦ ?_⟩
  let C : Set ℝ := ⋃ n : ℕ, {r : ℝ | (u n).val r ≠ 0}
  have hC : C.Countable := countable_iUnion fun n ↦ (u n).property
  have : Countable C := hC.to_subtype
  let v : ℕ → (C → ZMod 2) := fun n c ↦ (u n).val c.val
  obtain ⟨limC, -, φ, hφ_mono, hφ_lim⟩ :=
    isSeqCompact_univ (x := v) (fun _ ↦ trivial)
  let x : ℝ → ZMod 2 := fun r ↦ if hr : r ∈ C then limC ⟨r, hr⟩ else 0
  have hx_mem : x ∈ sigmaZMod2Subgroup :=
    hC.mono fun r hr ↦ by
      by_contra hnr
      exact hr (by simp [x, hnr])
  refine ⟨⟨x, hx_mem⟩, trivial, φ, hφ_mono, ?_⟩
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro r
  by_cases hr : r ∈ C
  · have hcoord := (tendsto_pi_nhds.1 hφ_lim) ⟨r, hr⟩
    simpa [x, hr, v, Function.comp] using hcoord
  · have hzero : ∀ n : ℕ, (u (φ n)).val r = 0 := fun n ↦ by
      by_contra hne
      exact hr (mem_iUnion.2 ⟨φ n, hne⟩)
    simp [x, hr, hzero]

private theorem countablyCompactSpace_sigmaTimesCube :
    CountablyCompactSpace SigmaTimesCube := by
  have : SeqCompactSpace SigmaZMod2 := seqCompactSpace_sigmaZMod2
  have : CountablyCompactSpace SigmaZMod2 := inferInstance
  refine ⟨isCountablyCompact_iff_countable_open_cover.2 fun U hUo hcov ↦ ?_⟩
  let W : Finset ℕ → Set SigmaZMod2 := fun F ↦
    {x | ∃ V : Set SigmaZMod2, IsOpen V ∧ x ∈ V ∧
      V ×ˢ (Set.univ : Set (ℝ → ZMod 2)) ⊆ ⋃ i ∈ F, U i}
  have hWo : ∀ F : Finset ℕ, IsOpen (W F) := fun F ↦ by
    rw [isOpen_iff_forall_mem_open]
    rintro x ⟨V, hVo, hxV, hVsub⟩
    exact ⟨V, fun y hy ↦ ⟨V, hVo, hy, hVsub⟩, hVo, hxV⟩
  have hWcov : (Set.univ : Set SigmaZMod2) ⊆ ⋃ F : Finset ℕ, W F := by
    intro x _
    have hslice : IsCompact (({x} : Set SigmaZMod2) ×ˢ (Set.univ : Set (ℝ → ZMod 2))) :=
      isCompact_singleton.prod isCompact_univ
    obtain ⟨F, hF⟩ := hslice.elim_finite_subcover U hUo fun p _ ↦ hcov trivial
    have hUopen : IsOpen (⋃ i ∈ F, U i) := isOpen_biUnion fun i _ ↦ hUo i
    obtain ⟨V, V', hVo, _, hxV, hV'univ, hprod⟩ :=
      generalized_tube_lemma isCompact_singleton isCompact_univ hUopen hF
    refine mem_iUnion.2 ⟨F, V, hVo, hxV rfl, ?_⟩
    exact (Set.prod_mono Subset.rfl hV'univ).trans hprod
  obtain ⟨𝒯, h𝒯⟩ :=
    (CountablyCompactSpace.isCountablyCompact_univ (E := SigmaZMod2)).elim_finite_subcover hWo hWcov
  classical
  refine ⟨𝒯.biUnion id, fun ⟨x, z⟩ _ ↦ ?_⟩
  obtain ⟨F, hF𝒯, V, _, hxV, hVsub⟩ := mem_iUnion₂.1 (h𝒯 (mem_univ x))
  obtain ⟨i, hiF, hxz⟩ := mem_iUnion₂.1 (hVsub (show (x, z) ∈ V ×ˢ Set.univ from ⟨hxV, trivial⟩))
  exact mem_iUnion₂.2 ⟨i, Finset.mem_biUnion.2 ⟨F, hF𝒯, hiF⟩, hxz⟩

private theorem not_normalSpace_sigmaTimesCube : ¬ NormalSpace SigmaTimesCube := by
  classical
  intro hnorm
  let A : Set SigmaTimesCube := {p | p.1.val = p.2}
  let c1 : ℝ → ZMod 2 := fun _ ↦ 1
  let B : Set SigmaTimesCube := Set.univ ×ˢ {c1}
  have hAcl : IsClosed A := isClosed_eq continuous_subtypeVal.fst' continuous_snd
  have hBcl : IsClosed B := isClosed_univ.prod isClosed_singleton
  have hdisj : Disjoint A B := by
    rw [disjoint_left]
    rintro ⟨x, z⟩ hxA ⟨_, hzB⟩
    have hx1 : x.val = c1 := hxA.trans hzB
    have hsupp : {r : ℝ | x.val r ≠ 0} = Set.univ := by
      ext r; simp [hx1, c1]
    have hcount : {r : ℝ | x.val r ≠ 0}.Countable := x.property
    rw [hsupp] at hcount
    exact Cardinal.not_countable_real (by simpa using hcount)
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ := normal_separation hAcl hBcl hdisj
  -- For each `x : SigmaZMod2`, pick finite sets `Fx x` and `Gx x`.
  have hpickV : ∀ x : SigmaZMod2, ∃ F : Finset ℝ,
      {y : SigmaZMod2 | ∀ r ∈ F, y.val r = x.val r} ×ˢ
        {z : ℝ → ZMod 2 | ∀ r ∈ F, z r = 1} ⊆ V := by
    intro x
    have hmem : (x, c1) ∈ V := hBV ⟨trivial, rfl⟩
    rw [isOpen_prod_iff] at hVo
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hxU₁, hc1U₂, hprod⟩ := hVo x c1 hmem
    obtain ⟨W₁, hW₁o, hW₁eq⟩ := isOpen_induced_iff.1 hU₁o
    rw [isOpen_pi_iff] at hW₁o hU₂o
    obtain ⟨F₁, u₁, hu₁, hF₁⟩ := hW₁o x.val (by rwa [← hW₁eq] at hxU₁)
    obtain ⟨F₂, u₂, hu₂, hF₂⟩ := hU₂o c1 hc1U₂
    refine ⟨F₁ ∪ F₂, fun ⟨y, z⟩ ⟨hy, hz⟩ ↦ hprod ⟨?_, ?_⟩⟩
    · rw [← hW₁eq]
      exact hF₁ fun r hr ↦ by rw [hy r (Finset.mem_union_left _ hr)]; exact (hu₁ r hr).2
    · exact hF₂ fun r hr ↦ by rw [hz r (Finset.mem_union_right _ hr)]; exact (hu₂ r hr).2
  have hpickU : ∀ x : SigmaZMod2, ∃ G : Finset ℝ,
      {y : SigmaZMod2 | ∀ r ∈ G, y.val r = x.val r} ×ˢ
        {z : ℝ → ZMod 2 | ∀ r ∈ G, z r = x.val r} ⊆ U := by
    intro x
    have hmem : (x, x.val) ∈ U := hAU rfl
    rw [isOpen_prod_iff] at hUo
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hxU₁, hxU₂, hprod⟩ := hUo x x.val hmem
    obtain ⟨W₁, hW₁o, hW₁eq⟩ := isOpen_induced_iff.1 hU₁o
    rw [isOpen_pi_iff] at hW₁o hU₂o
    obtain ⟨G₁, u₁, hu₁, hG₁⟩ := hW₁o x.val (by rwa [← hW₁eq] at hxU₁)
    obtain ⟨G₂, u₂, hu₂, hG₂⟩ := hU₂o x.val hxU₂
    refine ⟨G₁ ∪ G₂, fun ⟨y, z⟩ ⟨hy, hz⟩ ↦ hprod ⟨?_, ?_⟩⟩
    · rw [← hW₁eq]
      exact hG₁ fun r hr ↦ by rw [hy r (Finset.mem_union_left _ hr)]; exact (hu₁ r hr).2
    · exact hG₂ fun r hr ↦ by rw [hz r (Finset.mem_union_right _ hr)]; exact (hu₂ r hr).2
  choose Fx hFx using hpickV
  choose Gx hGx using hpickU
  -- Helper: indicator of a countable set `S ⊆ ℝ` lies in `SigmaZMod2`.
  let ind : ∀ S : Set ℝ, S.Countable → SigmaZMod2 := fun S hS ↦
    ⟨fun r ↦ if r ∈ S then 1 else 0, hS.mono fun r hr ↦ by
      by_contra hnr; exact hr (by simp [hnr])⟩
  -- Recursively build an increasing chain of countable sets `C n`.
  let step : {S : Set ℝ // S.Countable} → {S : Set ℝ // S.Countable} := fun ⟨S, hS⟩ ↦
    let x := ind S hS
    ⟨S ∪ (Fx x : Set ℝ) ∪ (Gx x : Set ℝ),
      (hS.union (Fx x).countable_toSet).union (Gx x).countable_toSet⟩
  let seq : ℕ → {S : Set ℝ // S.Countable} := Nat.rec ⟨∅, countable_empty⟩ (fun _ prev ↦ step prev)
  have hseq_mono : ∀ {m n : ℕ}, m ≤ n → (seq m).val ⊆ (seq n).val := by
    intro m n hmn
    induction hmn with
    | refl => exact Subset.rfl
    | @step k _ ih =>
      exact ih.trans (fun r hr ↦ Or.inl (Or.inl hr))
  let C : Set ℝ := ⋃ n : ℕ, (seq n).val
  have hC : C.Countable := countable_iUnion fun n ↦ (seq n).property
  let x : SigmaZMod2 := ind C hC
  -- Since `Gx x` is finite, `Gx x ∩ C ⊆ (seq N).val` for some `N : ℕ`.
  have hchooseN : ∀ r : {r : ℝ // r ∈ Gx x ∧ r ∈ C}, ∃ n : ℕ, r.val ∈ (seq n).val := fun r ↦
    mem_iUnion.1 r.property.2
  choose idx hidx using hchooseN
  have hfin_inter : ({r : ℝ | r ∈ Gx x ∧ r ∈ C}).Finite :=
    (Gx x).finite_toSet.subset fun _ h ↦ h.1
  let : Fintype {r : ℝ // r ∈ Gx x ∧ r ∈ C} := hfin_inter.fintype
  let N : ℕ := Finset.univ.sup idx
  have hGxC : ∀ r ∈ Gx x, r ∈ C → r ∈ (seq N).val := fun r hrG hrC ↦
    hseq_mono (Finset.le_sup (f := idx) (Finset.mem_univ ⟨r, hrG, hrC⟩)) (hidx ⟨r, hrG, hrC⟩)
  let xN : SigmaZMod2 := ind (seq N).val (seq N).property
  have hFxN_sub : (Fx xN : Set ℝ) ⊆ C := fun r hr ↦
    mem_iUnion.2 ⟨N + 1, Or.inl (Or.inr hr)⟩
  -- Build `(y, z) ∈ U ∩ V`:
  -- `y` agrees with `xN` on `Fx xN` and with `x` on `Gx x`;
  -- `z` agrees with `1` on `Fx xN` and with `x` on `Gx x`.
  let yfun : ℝ → ZMod 2 := fun r ↦ if r ∈ Fx xN then xN.val r else if r ∈ Gx x then x.val r else 0
  have hy_mem : yfun ∈ sigmaZMod2Subgroup :=
    ((Fx xN).countable_toSet.union (Gx x).countable_toSet).mono fun r hr ↦ by
      by_contra hnr
      simp only [mem_union, Finset.mem_coe, not_or] at hnr
      exact hr (by simp [yfun, hnr.1, hnr.2])
  let y : SigmaZMod2 := ⟨yfun, hy_mem⟩
  let z : ℝ → ZMod 2 := fun r ↦ if r ∈ Fx xN then 1 else if r ∈ Gx x then x.val r else 0
  have hy_V : (y, z) ∈ V := by
    apply hFx xN
    exact ⟨fun r hr ↦ by simp [y, yfun, hr], fun r hr ↦ by simp [z, hr]⟩
  have hy_U : (y, z) ∈ U := by
    apply hGx x
    refine ⟨fun r hrG ↦ ?_, fun r hrG ↦ ?_⟩
    · by_cases hrF : r ∈ Fx xN
      · have hrC : r ∈ C := hFxN_sub hrF
        have hrN : r ∈ (seq N).val := hGxC r hrG hrC
        simp [y, yfun, hrF, xN, x, ind, hrN, hrC]
      · simp [y, yfun, hrF, hrG]
    · by_cases hrF : r ∈ Fx xN
      · have hrC : r ∈ C := hFxN_sub hrF
        simp [z, hrF, x, ind, hrC]
      · simp [z, hrF, hrG]
  exact Set.disjoint_left.1 hUV hy_U hy_V

/-! ### Part 2: `CountableSupportPiReal` (`Set ℝ → ℝ` with countable-support P-space topology) -/

/-- `Set ℝ → ℝ` equipped with the countable-support P-space topology: a subset `U` is open iff
every `f ∈ U` has a countable set `C ⊆ Set ℝ` such that all `g` agreeing with `f` on `C` lie in
`U`. -/
private structure CountableSupportPiReal : Type where
  toFun : Set ℝ → ℝ

private def csPiRealEquiv : CountableSupportPiReal ≃ (Set ℝ → ℝ) where
  toFun := CountableSupportPiReal.toFun
  invFun := CountableSupportPiReal.mk
  left_inv _ := rfl
  right_inv _ := rfl

private instance : AddCommGroup CountableSupportPiReal :=
  csPiRealEquiv.addCommGroup

private instance : TopologicalSpace CountableSupportPiReal where
  IsOpen U := ∀ f ∈ U, ∃ C : Set (Set ℝ), C.Countable ∧
    ∀ g : CountableSupportPiReal, (∀ A ∈ C, g.toFun A = f.toFun A) → g ∈ U
  isOpen_univ _ _ := ⟨∅, countable_empty, fun _ _ ↦ trivial⟩
  isOpen_inter s t hs ht f hf := by
    obtain ⟨C₁, hC₁, hs₁⟩ := hs f hf.1
    obtain ⟨C₂, hC₂, ht₂⟩ := ht f hf.2
    exact ⟨C₁ ∪ C₂, hC₁.union hC₂, fun g hg ↦
      ⟨hs₁ g fun A hA ↦ hg A (Or.inl hA), ht₂ g fun A hA ↦ hg A (Or.inr hA)⟩⟩
  isOpen_sUnion S hS f hf := by
    obtain ⟨U, hUS, hfU⟩ := mem_sUnion.1 hf
    obtain ⟨C, hC, hCU⟩ := hS U hUS f hfU
    exact ⟨C, hC, fun g hg ↦ mem_sUnion.2 ⟨U, hUS, hCU g hg⟩⟩

private instance : IsTopologicalAddGroup CountableSupportPiReal where
  continuous_add := by
    rw [continuous_def]
    intro U hUo
    rw [isOpen_prod_iff]
    intro f g hfg
    obtain ⟨C, hC, hCU⟩ := hUo (f + g) hfg
    let U₁ : Set CountableSupportPiReal := {f' | ∀ A ∈ C, f'.toFun A = f.toFun A}
    let U₂ : Set CountableSupportPiReal := {g' | ∀ A ∈ C, g'.toFun A = g.toFun A}
    have hU₁o : IsOpen U₁ := fun f' hf' ↦ ⟨C, hC, fun h hh A hA ↦ (hh A hA).trans (hf' A hA)⟩
    have hU₂o : IsOpen U₂ := fun g' hg' ↦ ⟨C, hC, fun h hh A hA ↦ (hh A hA).trans (hg' A hA)⟩
    refine ⟨U₁, U₂, hU₁o, hU₂o, fun _ _ ↦ rfl, fun _ _ ↦ rfl, ?_⟩
    rintro ⟨f', g'⟩ ⟨hf', hg'⟩
    exact hCU (f' + g') fun A hA ↦ by
      change f'.toFun A + g'.toFun A = f.toFun A + g.toFun A
      rw [hf' A hA, hg' A hA]
  continuous_neg := by
    rw [continuous_def]
    intro U hUo f hf
    obtain ⟨C, hC, hCU⟩ := hUo (-f) hf
    exact ⟨C, hC, fun g hg ↦ hCU (-g) fun A hA ↦ by
      change -g.toFun A = -f.toFun A
      rw [hg A hA]⟩

private theorem admitsTopologicalGroupStructure_csPiReal :
    AdmitsTopologicalGroupStructure CountableSupportPiReal := by
  let g : Group CountableSupportPiReal :=
    inferInstanceAs (Group (Multiplicative CountableSupportPiReal))
  exact ⟨g, @IsTopologicalGroup.mk _ _ g
    (@ContinuousMul.mk _ _ g.toMul continuous_add)
    (@ContinuousInv.mk _ _ g.toInv continuous_neg)⟩

private instance : PSpace CountableSupportPiReal where
  isOpen_of_isGδ s hs := by
    obtain ⟨𝒰, h𝒰o, h𝒰c, rfl⟩ := hs
    intro f hf
    have hchoose : ∀ U : 𝒰, ∃ C : Set (Set ℝ), C.Countable ∧
        ∀ g : CountableSupportPiReal, (∀ A ∈ C, g.toFun A = f.toFun A) → g ∈ U.val :=
      fun U ↦ h𝒰o U.val U.property f (mem_sInter.1 hf U.val U.property)
    choose C hCc hCU using hchoose
    have : Countable 𝒰 := h𝒰c.to_subtype
    refine ⟨⋃ U : 𝒰, C U, countable_iUnion hCc, fun g hg U hU𝒰 ↦ ?_⟩
    exact hCU ⟨U, hU𝒰⟩ g fun A hA ↦ hg A (mem_iUnion.2 ⟨⟨U, hU𝒰⟩, hA⟩)

private instance : SequentiallyDiscreteSpace CountableSupportPiReal where
  eventually_eq_of_tendsto u f hu := by
    have hpick : ∀ n : ℕ, ∃ A : Set ℝ, u n ≠ f → (u n).toFun A ≠ f.toFun A := fun n ↦ by
      by_cases h : u n = f
      · exact ⟨∅, fun hc ↦ (hc h).elim⟩
      · have hne : ∃ A : Set ℝ, (u n).toFun A ≠ f.toFun A := by
          by_contra hall
          push Not at hall
          apply h
          cases h1 : u n
          cases f
          congr 1
          ext A
          simpa [h1] using hall A
        obtain ⟨A, hA⟩ := hne
        exact ⟨A, fun _ ↦ hA⟩
    choose As hAs using hpick
    let C : Set (Set ℝ) := range As
    have hC : C.Countable := countable_range As
    let U : Set CountableSupportPiReal := {g | ∀ A ∈ C, g.toFun A = f.toFun A}
    have hUo : IsOpen U := fun g hg ↦ ⟨C, hC, fun h hh A hA ↦ (hh A hA).trans (hg A hA)⟩
    filter_upwards [hu.eventually (hUo.mem_nhds fun _ _ ↦ rfl)] with n hn
    by_contra hne
    exact hAs n hne (hn (As n) ⟨n, rfl⟩)

private theorem not_hasNontrivialConvergentSequence_csPiReal :
    ¬ HasNontrivialConvergentSequence CountableSupportPiReal := by
  rintro ⟨f, x, hinj, hlim⟩
  have hev := SequentiallyDiscreteSpace.eventually_eq_of_tendsto f x hlim
  rw [Filter.eventually_atTop] at hev
  obtain ⟨N, hN⟩ := hev
  exact Nat.ne_of_lt (Nat.lt_succ_self N)
    (hinj ((hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm))

private theorem anticompactSpace_csPiReal : AnticompactSpace CountableSupportPiReal := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  have : Infinite K := Set.infinite_coe_iff.2 hinf
  let y : ℕ ↪ K := Infinite.natEmbedding K
  -- `CountableSupportPiReal` is T₁, so every countable set is closed; hence `y '' univ` is a
  -- closed discrete infinite subset of `K`.
  have hT1 : ∀ a : CountableSupportPiReal, IsClosed ({a} : Set CountableSupportPiReal) := fun a ↦ by
    rw [← isOpen_compl_iff]
    intro b hb
    have hne : ∃ A : Set ℝ, b.toFun A ≠ a.toFun A := by
      by_contra h
      push Not at h
      exact hb (by cases b; cases a; congr 1; exact funext h)
    obtain ⟨A, hA⟩ := hne
    exact ⟨{A}, countable_singleton A, fun g hg heq ↦
      hA (by rw [← hg A rfl, congrArg CountableSupportPiReal.toFun heq])⟩
  let C : ℕ → Set CountableSupportPiReal := fun n ↦ ⋃ k : {k : ℕ // n ≤ k}, {(y k.val).val}
  have hC_cl : ∀ n, IsClosed (C n) := fun n ↦ by
    rw [← isOpen_compl_iff]
    have heq : (C n)ᶜ =
        ⋂ k : {k : ℕ // n ≤ k}, ({(y k.val).val} : Set CountableSupportPiReal)ᶜ := by
      ext z; simp [C, eq_comm]
    rw [heq]
    exact PSpace.isOpen_iInter _ fun k ↦ (hT1 _).isOpen_compl
  have hcov : K ⊆ ⋃ n : ℕ, (C n)ᶜ := by
    intro z _
    by_cases hz : ∃ m : ℕ, (y m).val = z
    · obtain ⟨m, rfl⟩ := hz
      refine mem_iUnion.2 ⟨m + 1, ?_⟩
      rintro hmem
      obtain ⟨⟨k, hk⟩, hkeq⟩ := mem_iUnion.1 hmem
      have : k = m := y.injective (Subtype.ext hkeq.symm)
      omega
    · refine mem_iUnion.2 ⟨0, ?_⟩
      rintro hmem
      obtain ⟨⟨k, _⟩, hkeq⟩ := mem_iUnion.1 hmem
      exact hz ⟨k, hkeq.symm⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun n ↦ (C n)ᶜ)
    (fun n ↦ (hC_cl n).isOpen_compl) hcov
  let N : ℕ := t.sup id + 1
  obtain ⟨n, hnt, hyN⟩ := mem_iUnion₂.1 (ht (y N).property)
  have hn_le : n ≤ N := le_trans (Finset.le_sup (f := id) hnt) (Nat.le_succ _)
  exact hyN (mem_iUnion.2 ⟨⟨N, hn_le⟩, rfl⟩)

/-- For any `c : ℝ`, the set of functions taking every value other than `c` at most once is closed
in `CountableSupportPiReal`. -/
private theorem isClosed_subsingleton_ne (c : ℝ) :
    IsClosed {f : CountableSupportPiReal | ∀ r : ℝ, r ≠ c → (f.toFun ⁻¹' {r}).Subsingleton} := by
  rw [← isOpen_compl_iff]
  intro f hf
  simp only [mem_compl_iff, mem_ofPred_eq, not_forall] at hf
  obtain ⟨r, hrc, hnot⟩ := hf
  rw [Set.Subsingleton] at hnot
  push Not at hnot
  obtain ⟨X₁, hX₁, X₂, hX₂, hne⟩ := hnot
  refine ⟨{X₁, X₂}, (countable_singleton X₂).insert X₁, fun g hg hgA ↦ hne ?_⟩
  exact hgA r hrc
    (show g.toFun X₁ = r by rw [hg X₁ (Or.inl rfl)]; exact hX₁)
    (show g.toFun X₂ = r by rw [hg X₂ (Or.inr rfl)]; exact hX₂)

/-- There is an injection `OmegaOne × ℕ → ℝ` taking values at least `2`. -/
private theorem exists_omegaOne_nat_code :
    ∃ code : OmegaOne × ℕ → ℝ, Function.Injective code ∧ ∀ p, 2 ≤ code p := by
  have hcard : #(OmegaOne × ℕ) ≤ #ℝ := by
    have h1 : #OmegaOne = Cardinal.aleph 1 := by
      change #(Ordinal.omega 1).ToType = Cardinal.aleph 1
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, h1, Cardinal.mk_nat, Cardinal.mk_real]
    calc Cardinal.aleph 1 * ℵ₀ ≤ Cardinal.aleph 1 * Cardinal.aleph 1 := by
            gcongr; exact Cardinal.aleph0_le_aleph 1
      _ = Cardinal.aleph 1 := Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1)
      _ ≤ 𝔠 := by
            rw [← Cardinal.succ_aleph0]
            exact Order.succ_le_of_lt Cardinal.aleph0_lt_continuum
  obtain ⟨⟨rawCode, hrawInj⟩⟩ := (Cardinal.le_def _ _).1 hcard
  refine ⟨fun p ↦ Real.exp (rawCode p) + 2,
    fun p q h ↦ hrawInj (Real.exp_injective (by linarith)),
    fun p ↦ by linarith [Real.exp_pos (rawCode p)]⟩

/-- Canonical enumeration of a countable set of subsets of `ℝ`. -/
private noncomputable def csStepEnum (S : {S : Set (Set ℝ) // S.Countable}) (x : S.val) : ℕ :=
  let : Countable S.val := S.property.to_subtype
  @Encodable.encode _ (Encodable.ofCountable _) x

private theorem csStepEnum_injective (S : {S : Set (Set ℝ) // S.Countable}) :
    Function.Injective (csStepEnum S) := fun x y h ↦ by
  let : Countable S.val := S.property.to_subtype
  exact @Encodable.encode_injective _ (Encodable.ofCountable _) x y h

private theorem csPiReal_disjoint_subsingleton :
    Disjoint
      {f : CountableSupportPiReal | ∀ r : ℝ, r ≠ 0 → (f.toFun ⁻¹' {r}).Subsingleton}
      {f : CountableSupportPiReal | ∀ r : ℝ, r ≠ 1 → (f.toFun ⁻¹' {r}).Subsingleton} := by
  rw [disjoint_left]
  intro f hf₀ hf₁
  have hinj : Function.Injective f.toFun := fun X₁ X₂ hEq ↦ by
    by_cases h0 : f.toFun X₁ = 0
    · exact hf₁ 0 (by norm_num) h0 (hEq.symm.trans h0)
    · exact hf₀ (f.toFun X₁) h0 rfl hEq.symm
  have hle : #(Set ℝ) ≤ #ℝ := Cardinal.mk_le_of_injective hinj
  rw [Cardinal.mk_set, Cardinal.mk_real] at hle
  exact not_lt_of_ge hle (Cardinal.cantor 𝔠)

/-- `CountableSupportPiReal` is not normal (cardinal-shifted A. H. Stone 1948 theorem). -/
private theorem not_normalSpace_csPiReal : ¬ NormalSpace CountableSupportPiReal := by
  classical
  intro hnorm
  let A₀ : Set CountableSupportPiReal :=
    {f | ∀ r : ℝ, r ≠ 0 → (f.toFun ⁻¹' {r}).Subsingleton}
  let A₁ : Set CountableSupportPiReal :=
    {f | ∀ r : ℝ, r ≠ 1 → (f.toFun ⁻¹' {r}).Subsingleton}
  obtain ⟨U, V, hUo, hVo, hA₀U, hA₁V, hUV⟩ :=
    normal_separation (isClosed_subsingleton_ne 0) (isClosed_subsingleton_ne 1)
      csPiReal_disjoint_subsingleton
  have hpickU : ∀ f : CountableSupportPiReal, ∃ C : Set (Set ℝ), C.Countable ∧
      (f ∈ A₀ → ∀ g : CountableSupportPiReal,
        (∀ A ∈ C, g.toFun A = f.toFun A) → g ∈ U) := fun f ↦ by
    by_cases hf : f ∈ A₀
    · obtain ⟨C, hC, hCU⟩ := hUo f (hA₀U hf)
      exact ⟨C, hC, fun _ ↦ hCU⟩
    · exact ⟨∅, countable_empty, fun h ↦ (hf h).elim⟩
  choose CU hCU_count hCU_sub using hpickU
  obtain ⟨code, hcode_inj, hcode_ge2⟩ := exists_omegaOne_nat_code
  let StepData := {S : Set (Set ℝ) // S.Countable}
  let enumData := csStepEnum
  have henumData_inj := csStepEnum_injective
  let recStep : ∀ (α : OmegaOne), (∀ β < α, StepData) → StepData := fun α prev ↦
    let prevU : Set (Set ℝ) := ⋃ β : {β : OmegaOne // β < α}, (prev β.val β.property).val
    let fFun : Set ℝ → ℝ := fun X ↦
      if hX : X ∈ prevU then
        let S_X : Set OmegaOne := {β : OmegaOne | ∃ h : β < α, X ∈ (prev β h).val}
        have hS_ne : S_X.Nonempty := by
          obtain ⟨⟨β, hβα⟩, hXβ⟩ := mem_iUnion.1 hX
          exact ⟨β, hβα, hXβ⟩
        let β₀ : OmegaOne := (wellFounded_lt (α := OmegaOne)).min S_X hS_ne
        have hβ₀ : β₀ ∈ S_X := (wellFounded_lt (α := OmegaOne)).min_mem S_X hS_ne
        code (β₀, enumData (prev β₀ hβ₀.1) ⟨X, hβ₀.2⟩)
      else 0
    have hprevCount : prevU.Countable := by
      have : Countable {β : OmegaOne // β < α} := OmegaOne.countable_Iio α
      exact countable_iUnion fun β ↦ (prev β.val β.property).property
    ⟨prevU ∪ CU ⟨fFun⟩, hprevCount.union (hCU_count ⟨fFun⟩)⟩
  let F : OmegaOne → StepData := WellFounded.fix (wellFounded_lt (α := OmegaOne)) recStep
  have hF_eq : ∀ α : OmegaOne, F α = recStep α (fun β _ ↦ F β) := fun α ↦
    WellFounded.fix_eq (wellFounded_lt (α := OmegaOne)) recStep α
  have hF_mono : ∀ {β α : OmegaOne}, β ≤ α → (F β).val ⊆ (F α).val := by
    intro β α hle
    rcases eq_or_lt_of_le hle with rfl | hlt
    · exact Subset.rfl
    · intro X hX
      rw [hF_eq α]
      exact Or.inl (mem_iUnion.2 ⟨⟨β, hlt⟩, hX⟩)
  -- Define the global function `h : CountableSupportPiReal` using the global minimum `β_min(X)`.
  let Uall : Set (Set ℝ) := ⋃ α : OmegaOne, (F α).val
  let hFun : Set ℝ → ℝ := fun X ↦
    if hX : X ∈ Uall then
      let S_X : Set OmegaOne := {β : OmegaOne | X ∈ (F β).val}
      have hS_ne : S_X.Nonempty := mem_iUnion.1 hX
      let β₀ : OmegaOne := (wellFounded_lt (α := OmegaOne)).min S_X hS_ne
      have hβ₀ : X ∈ (F β₀).val := (wellFounded_lt (α := OmegaOne)).min_mem S_X hS_ne
      code (β₀, enumData (F β₀) ⟨X, hβ₀⟩)
    else 1
  -- Show `hFun` is injective on `Uall` and takes values `≥ 2` on `Uall`.
  have hhFun_ge2 : ∀ X ∈ Uall, 2 ≤ hFun X := fun X hX ↦ by
    simp only [hFun, hX, ↓reduceDIte]
    exact hcode_ge2 _
  have hhFun_inj : ∀ X₁ ∈ Uall, ∀ X₂ ∈ Uall, hFun X₁ = hFun X₂ → X₁ = X₂ := by
    have henum_eq : ∀ {β₁ β₂ : OmegaOne}, β₁ = β₂ →
        ∀ {x₁ : (F β₁).val} {x₂ : (F β₂).val},
          enumData (F β₁) x₁ = enumData (F β₂) x₂ → x₁.val = x₂.val := by
      rintro β _ rfl x₁ x₂ h
      exact congrArg Subtype.val (henumData_inj (F β) h)
    intro X₁ hX₁ X₂ hX₂ hEq
    simp only [hFun, hX₁, hX₂, ↓reduceDIte] at hEq
    have hpair := hcode_inj hEq
    exact henum_eq (congrArg Prod.fst hpair) (congrArg Prod.snd hpair)
  -- Therefore `h := ⟨hFun⟩ ∈ A₁`.
  have hh_mem : (⟨hFun⟩ : CountableSupportPiReal) ∈ A₁ := by
    intro r hr1 X₁ hX₁ X₂ hX₂
    have hX₁U : X₁ ∈ Uall := by
      by_contra hnot
      have : hFun X₁ = 1 := by simp [hFun, hnot]
      exact hr1 (hX₁.symm.trans this)
    have hX₂U : X₂ ∈ Uall := by
      by_contra hnot
      have : hFun X₂ = 1 := by simp [hFun, hnot]
      exact hr1 (hX₂.symm.trans this)
    exact hhFun_inj X₁ hX₁U X₂ hX₂U (hX₁.trans hX₂.symm)
  -- Since `⟨hFun⟩ ∈ A₁ ⊆ V`, pick a countable cylinder `G` around `⟨hFun⟩` inside `V`.
  obtain ⟨G, hGc, hGV⟩ := hVo ⟨hFun⟩ (hA₁V hh_mem)
  -- Since `G` is countable, `G ∩ Uall` is bounded below some `α₀ : OmegaOne`.
  have hpickα : ∀ X : Set ℝ, ∃ α : OmegaOne, X ∈ Uall → X ∈ (F α).val := fun X ↦ by
    by_cases hX : X ∈ Uall
    · obtain ⟨α, hα⟩ := mem_iUnion.1 hX
      exact ⟨α, fun _ ↦ hα⟩
    · exact ⟨⊥, fun h ↦ (hX h).elim⟩
  choose αOf hαOf using hpickα
  have hImg_count : (αOf '' G).Countable := hGc.image αOf
  have hexists_gt : ∃ α₀ : OmegaOne, ∀ β ∈ αOf '' G, β < α₀ := by
    by_contra h
    push Not at h
    have hcov : (Set.univ : Set OmegaOne) ⊆ ⋃ β ∈ αOf '' G, Iic β := by
      intro α _
      obtain ⟨β, hβmem, hαβ⟩ := h α
      exact mem_biUnion hβmem hαβ
    have hcount_univ : (Set.univ : Set OmegaOne).Countable := by
      refine (hImg_count.biUnion fun β _ ↦ ?_).mono hcov
      have hIio : (Iio β).Countable := (OmegaOne.countable_Iio β).to_set
      have heq : Iic β = insert β (Iio β) := by ext x; simp [le_iff_eq_or_lt]
      rw [heq]
      exact hIio.insert β
    have hle : #OmegaOne ≤ ℵ₀ := by
      rw [← Cardinal.mk_univ]
      exact Cardinal.le_aleph0_iff_set_countable.2 hcount_univ
    have h1 : #OmegaOne = Cardinal.aleph 1 := by
      change #(Ordinal.omega 1).ToType = Cardinal.aleph 1
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    rw [h1] at hle
    exact not_lt_of_ge hle (Cardinal.aleph0_lt_aleph_one)
  obtain ⟨α₀, hα₀⟩ := hexists_gt
  -- Let `α₁ := Order.succ α₀` (so `α₀ < α₁`), and examine `f_{α₁}`!
  let α₁ : OmegaOne := Order.succ α₀
  have hα₀₁ : α₀ < α₁ := Order.lt_succ α₀
  let prevU₁ : Set (Set ℝ) := ⋃ β : {β : OmegaOne // β < α₁}, (F β.val).val
  have hprevU₁_eq : prevU₁ = (F α₀).val := by
    ext X
    simp only [prevU₁, mem_iUnion]
    constructor
    · rintro ⟨⟨β, hβα₁⟩, hXβ⟩
      exact hF_mono (Order.lt_succ_iff.1 hβα₁) hXβ
    · intro hX
      exact ⟨⟨α₀, hα₀₁⟩, hX⟩
  let f₁Fun : Set ℝ → ℝ := fun X ↦
    if hX : X ∈ prevU₁ then
      let S_X : Set OmegaOne := {β : OmegaOne | ∃ h : β < α₁, X ∈ (F β).val}
      have hS_ne : S_X.Nonempty := by
        obtain ⟨⟨β, hβα₁⟩, hXβ⟩ := mem_iUnion.1 hX
        exact ⟨β, hβα₁, hXβ⟩
      let β₀ : OmegaOne := (wellFounded_lt (α := OmegaOne)).min S_X hS_ne
      have hβ₀ : β₀ ∈ S_X := (wellFounded_lt (α := OmegaOne)).min_mem S_X hS_ne
      code (β₀, enumData (F β₀) ⟨X, hβ₀.2⟩)
    else 0
  -- On `prevU₁`, `f₁Fun X = hFun X`!
  have hf₁_eq_h : ∀ X ∈ prevU₁, f₁Fun X = hFun X := by
    intro X hX
    have hXU : X ∈ Uall := by
      obtain ⟨⟨β, _⟩, hXβ⟩ := mem_iUnion.1 hX
      exact mem_iUnion.2 ⟨β, hXβ⟩
    have hcode_eq : ∀ {β₁ β₂ : OmegaOne}, β₁ = β₂ →
        ∀ (h1 : X ∈ (F β₁).val) (h2 : X ∈ (F β₂).val),
          code (β₁, enumData (F β₁) ⟨X, h1⟩) = code (β₂, enumData (F β₂) ⟨X, h2⟩) := by
      rintro β _ rfl _ _
      rfl
    simp only [f₁Fun, hFun, hX, hXU, ↓reduceDIte]
    refine hcode_eq ?_ _ _
    set S₁ : Set OmegaOne := {β : OmegaOne | ∃ _ : β < α₁, X ∈ (F β).val}
    set S₂ : Set OmegaOne := {β : OmegaOne | X ∈ (F β).val}
    have hS₁ : S₁.Nonempty := by
      obtain ⟨⟨β, hβα₁⟩, hXβ⟩ := mem_iUnion.1 hX
      exact ⟨β, hβα₁, hXβ⟩
    have hS₂ : S₂.Nonempty := mem_iUnion.1 hXU
    set m₁ := (wellFounded_lt (α := OmegaOne)).min S₁ hS₁
    set m₂ := (wellFounded_lt (α := OmegaOne)).min S₂ hS₂
    have hm₁ : m₁ ∈ S₁ := (wellFounded_lt (α := OmegaOne)).min_mem S₁ hS₁
    have hm₂ : m₂ ∈ S₂ := (wellFounded_lt (α := OmegaOne)).min_mem S₂ hS₂
    have hle1 : m₂ ≤ m₁ := not_lt.1 ((wellFounded_lt (α := OmegaOne)).not_lt_min S₂ hm₁.2)
    have hle2 : m₁ ≤ m₂ :=
      not_lt.1 ((wellFounded_lt (α := OmegaOne)).not_lt_min S₁ ⟨lt_of_le_of_lt hle1 hm₁.1, hm₂⟩)
    exact le_antisymm hle2 hle1
  have hf₁_mem : (⟨f₁Fun⟩ : CountableSupportPiReal) ∈ A₀ := by
    intro r hr0 X₁ hX₁ X₂ hX₂
    have hmem : ∀ X, f₁Fun X = r → X ∈ prevU₁ := fun X hX ↦ by
      by_contra hnot; exact hr0 (hX.symm.trans (by simp [f₁Fun, hnot]))
    have hX₁p := hmem X₁ hX₁
    have hX₂p := hmem X₂ hX₂
    have hsub : ∀ X ∈ prevU₁, X ∈ Uall := fun X hX ↦ by
      obtain ⟨⟨β, _⟩, hXβ⟩ := mem_iUnion.1 hX; exact mem_iUnion.2 ⟨β, hXβ⟩
    exact hhFun_inj X₁ (hsub X₁ hX₁p) X₂ (hsub X₂ hX₂p)
      (((hf₁_eq_h X₁ hX₁p).symm.trans hX₁).trans ((hf₁_eq_h X₂ hX₂p).symm.trans hX₂).symm)
  have hCU₁_sub : CU ⟨f₁Fun⟩ ⊆ (F α₁).val := by rw [hF_eq α₁]; exact subset_union_right
  -- Define `p` agreeing with `hFun` on `prevU₁ = (F α₀).val`, `0` on `(F α₁).val \ prevU₁`, and `1`
  -- outside `(F α₁).val`.
  let pFun : Set ℝ → ℝ := fun X ↦
    if X ∈ prevU₁ then hFun X else if X ∈ (F α₁).val then 0 else 1
  have hp_U : (⟨pFun⟩ : CountableSupportPiReal) ∈ U := by
    apply hCU_sub ⟨f₁Fun⟩ hf₁_mem
    intro X hXC
    have hXF₁ : X ∈ (F α₁).val := hCU₁_sub hXC
    by_cases hXp : X ∈ prevU₁
    · simp only [pFun, hXp, ↓reduceIte]
      exact (hf₁_eq_h X hXp).symm
    · simp [pFun, f₁Fun, hXp, hXF₁]
  have hp_V : (⟨pFun⟩ : CountableSupportPiReal) ∈ V := by
    apply hGV
    intro X hXG
    by_cases hXp : X ∈ prevU₁
    · simp [pFun, hXp]
    · have hXnotU : X ∉ Uall := by
        intro hXU
        have hlt : αOf X < α₀ := hα₀ (αOf X) ⟨X, hXG, rfl⟩
        have hXα₀ : X ∈ (F α₀).val := hF_mono hlt.le (hαOf X hXU)
        exact hXp (hprevU₁_eq.symm ▸ hXα₀)
      have hXnotF₁ : X ∉ (F α₁).val := fun h ↦ hXnotU (mem_iUnion.2 ⟨α₁, h⟩)
      simp [pFun, hFun, hXp, hXnotF₁, hXnotU]
  exact Set.disjoint_left.1 hUV hp_U hp_V

end NonNormalGroups

open NonNormalGroups

/-- Discrete topology on `ZMod 2`. -/
private local instance instTopZMod2 : TopologicalSpace (ZMod 2) := ⊥
private local instance : DiscreteTopology (ZMod 2) := ⟨rfl⟩

/-- `TBE-OP-10266`: `SigmaTimesCube` admits a topological group structure, is countably compact,
and is not normal. -/
theorem tbe_op_10266 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10266 :=
  ⟨SigmaTimesCube, inferInstance,
    admitsTopologicalGroupStructure_sigmaTimesCube,
    countablyCompactSpace_sigmaTimesCube,
    not_normalSpace_sigmaTimesCube⟩

/-- `TBE-OP-10541`: `SigmaTimesCube` admits a topological group structure, is pseudocompact, and
is not normal. -/
theorem tbe_op_10541 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10541 :=
  have : CountablyCompactSpace SigmaTimesCube := countablyCompactSpace_sigmaTimesCube
  ⟨SigmaTimesCube, inferInstance,
    admitsTopologicalGroupStructure_sigmaTimesCube,
    inferInstance,
    not_normalSpace_sigmaTimesCube⟩

/-- `TBE-OP-9964`: `SigmaTimesCube` admits a topological group structure, is countably
metacompact, and is not normal. -/
theorem tbe_op_9964 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9964 :=
  have : CountablyCompactSpace SigmaTimesCube := countablyCompactSpace_sigmaTimesCube
  ⟨SigmaTimesCube, inferInstance,
    admitsTopologicalGroupStructure_sigmaTimesCube,
    inferInstance,
    not_normalSpace_sigmaTimesCube⟩

/-- `TBE-OP-10644`: `SigmaTimesCube` admits a topological group structure, is countably
paracompact, and is not normal. -/
theorem tbe_op_10644 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10644 :=
  have : CountablyCompactSpace SigmaTimesCube := countablyCompactSpace_sigmaTimesCube
  ⟨SigmaTimesCube, inferInstance,
    admitsTopologicalGroupStructure_sigmaTimesCube,
    inferInstance,
    not_normalSpace_sigmaTimesCube⟩

/-- `TBE-OP-9748`: `CountableSupportPiReal` admits a topological group structure, is a P-space,
and is not normal. -/
theorem tbe_op_9748 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9748 :=
  ⟨CountableSupportPiReal, inferInstance,
    admitsTopologicalGroupStructure_csPiReal,
    inferInstance,
    not_normalSpace_csPiReal⟩

/-- `TBE-OP-9773`: `CountableSupportPiReal` admits a topological group structure, is anticompact,
and is not normal. -/
theorem tbe_op_9773 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9773 :=
  ⟨CountableSupportPiReal, inferInstance,
    admitsTopologicalGroupStructure_csPiReal,
    anticompactSpace_csPiReal,
    not_normalSpace_csPiReal⟩

/-- `TBE-OP-10542`: `CountableSupportPiReal` admits a topological group structure, is sequentially
discrete, and is not normal. -/
theorem tbe_op_10542 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10542 :=
  ⟨CountableSupportPiReal, inferInstance,
    admitsTopologicalGroupStructure_csPiReal,
    inferInstance,
    not_normalSpace_csPiReal⟩

/-- `TBE-OP-10647`: `CountableSupportPiReal` admits a topological group structure, has no
nontrivial convergent sequence, and is not normal. -/
theorem tbe_op_10647 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10647 :=
  ⟨CountableSupportPiReal, inferInstance,
    admitsTopologicalGroupStructure_csPiReal,
    not_hasNontrivialConvergentSequence_csPiReal,
    not_normalSpace_csPiReal⟩

end TopologyByExample.OpenProblems.Solutions

