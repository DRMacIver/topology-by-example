/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5ClosedCoreObstruction
public import Mathlib.SetTheory.Ordinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Aleph

/-!
# Transfinite quasicomponent descent and countable-separator obstructions

We analyze whether the canonical uncountable core `canonicalCore` (in a nontrivial
Polish biconnected space without a dispersion point and without any good Polish
subspace admitting a closed countable dispersion set) can survive transfinite
iteration of quasicomponents inside a totally disconnected complement `Dᶜ`.

Main results:

1. **Countable-boundary separation and clopen lifting:**
   * `exists_countable_separator_of_isRimCountable`: In a second-countable regular
     rim-countable (rational) space, any two disjoint closed sets are separated by
     a countable closed set (Kuratowski alternating disjointification).
   * `exists_clopen_extension_of_separated_compl`: If a closed subset `Q = A ∪ B`
     has open neighborhoods `W_A ⊇ A`, `W_B ⊇ B` with disjoint closures whose traces
     on `Qᶜ` are `IsCountablySeparated`, then `A` and `B` extend to a clopen
     partition of `T \ C` for a countable set `C ⊆ Qᶜ` disjoint from `W_A ∪ W_B`.
   * `isPreconnected_quasicomponent_of_stronglyZeroDim_compl`: As a special case
     (`C = ∅`), any quasicomponent of a normal space whose complement is strongly
     zero-dimensional is connected.

2. **Transfinite quasicomponent iteration below `ω₁`:**
   * `transfiniteQuasicomponent`: Iterating quasicomponents inside previous stages
     and intersecting at limits stabilizes below `ω₁` in any second-countable space
     (`exists_stabilizes_lt_omega_one`) at a connected set
     (`isPreconnected_of_quasicomponentIn_eq`).

3. **An obstruction on `canonicalCore`:**
   * `exists_first_splitting_stage_not_countably_separable`: Under `hno`, for countable `D`
     with `IsTotallyDisconnected Dᶜ`, there is a least ordinal `α < ω₁` with `1 ≤ α`
     where `canonicalCore \ D` splits inside `transfiniteQuasicomponent x₀ α`, and
     at that stage the open complement `(transfiniteQuasicomponent x₀ α)ᶜ` in `Dᶜ`
     must contain two disjoint relatively closed sets admitting no countable closed
     separator.
   * `not_isRimCountable_compl_canonicalCore_union` and
     `not_isRimCountable_compl_canonicalCore`: Consequently, neither
     `(canonicalCore ∪ D)ᶜ` nor `canonicalCoreᶜ` can be rim-countable by a refinement of
     `exists_good_closedCountableCore_of_rimCountable`.
   * `exists_infinitely_many_layers_not_countably_separable`: Representing the first
     quasicomponent `Q₁ = ⋂ n, H n` as a decreasing intersection of clopens of `Dᶜ`
     with clopen layers `L n = H n \ H (n + 1)`, if `Q₁` splits `canonicalCore \ D`
     then infinitely many layers `L n` must fail countable separation between the
     thickened sides.

This file was written by Gemini (Google's AI model) via Antigravity working
under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter
open TopologyByExample.Conj5Restoration
open TopologyByExample.Conj5ClosedCoreObstruction

namespace TopologyByExample.Conj5QuasicomponentDescent

section CountableSeparation

variable {L T : Type*} [TopologicalSpace L] [TopologicalSpace T]

/-- Two subsets `E, F` of `L` are separated by a countable closed set if there exist
disjoint open sets `G, H` containing `E, F` respectively whose union has countable
complement. -/
def IsCountablySeparated (E F : Set L) : Prop :=
  ∃ G H : Set L, IsOpen G ∧ IsOpen H ∧ Disjoint G H ∧ E ⊆ G ∧ F ⊆ H ∧ (G ∪ H)ᶜ.Countable

/-- Two subsets `E, F` of `L` are separated by a clopen set if there exist disjoint
open sets `G, H` covering `L` with `E ⊆ G` and `F ⊆ H`. -/
def IsClopenSeparated (E F : Set L) : Prop :=
  ∃ G H : Set L, IsOpen G ∧ IsOpen H ∧ Disjoint G H ∧ E ⊆ G ∧ F ⊆ H ∧ G ∪ H = Set.univ

/-- Any second-countable rim-countable space admits a countable basis of opens with
countable frontiers. -/
theorem exists_countable_basis_countable_frontier [SecondCountableTopology L]
    (hrim : IsRimCountable L) :
    ∃ ℬ : Set (Set L), ℬ.Countable ∧ IsTopologicalBasis ℬ ∧ ∀ U ∈ ℬ, (frontier U).Countable := by
  classical
  obtain ⟨ℬ₀, hℬ₀basis, hℬ₀fr⟩ := hrim
  obtain ⟨ℬ₁, hℬ₁c, _, hℬ₁basis⟩ := TopologicalSpace.exists_countable_basis L
  have hcover : ∀ V : ℬ₁, ∃ J : Set (Set L), J.Countable ∧ J ⊆ ℬ₀ ∧
      (∀ U ∈ J, U ⊆ V.val) ∧ ⋃ U ∈ J, U = V.val := by
    intro V
    let I := {U : Set L // U ∈ ℬ₀ ∧ U ⊆ V.val}
    obtain ⟨K, hKc, hKeq⟩ := isOpen_iUnion_countable (fun U : I ↦ U.val)
      (fun U ↦ hℬ₀basis.isOpen U.property.1)
    refine ⟨Subtype.val '' K, hKc.image _, ?_, ?_, ?_⟩
    · rintro _ ⟨U, _, rfl⟩
      exact U.property.1
    · rintro _ ⟨U, _, rfl⟩
      exact U.property.2
    · rw [biUnion_image, hKeq]
      apply Subset.antisymm
      · exact iUnion_subset fun U ↦ U.property.2
      · intro x hxV
        obtain ⟨U, hUℬ₀, hxU, hUV⟩ := hℬ₀basis.exists_subset_of_mem_open hxV
          (hℬ₁basis.isOpen V.property)
        exact mem_iUnion.mpr ⟨⟨U, hUℬ₀, hUV⟩, hxU⟩
  choose J hJc hJsub hJsubV hJeq using hcover
  have : Countable ℬ₁ := hℬ₁c.to_subtype
  let ℬ : Set (Set L) := ⋃ V : ℬ₁, J V
  have hℬc : ℬ.Countable := countable_iUnion hJc
  have hℬsub : ℬ ⊆ ℬ₀ := iUnion_subset hJsub
  refine ⟨ℬ, hℬc, ?_, fun U hU ↦ hℬ₀fr U (hℬsub hU)⟩
  refine isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hℬ₀basis.isOpen (hℬsub hU)) ?_
  intro x W hxW hWo
  obtain ⟨V, hVℬ₁, hxV, hVW⟩ := hℬ₁basis.exists_subset_of_mem_open hxW hWo
  have hxJ : x ∈ ⋃ U ∈ J ⟨V, hVℬ₁⟩, U := by
    rw [hJeq ⟨V, hVℬ₁⟩]
    exact hxV
  obtain ⟨U, hUJ, hxU⟩ := mem_iUnion₂.mp hxJ
  exact ⟨U, mem_iUnion.mpr ⟨⟨V, hVℬ₁⟩, hUJ⟩, hxU, (hJsubV ⟨V, hVℬ₁⟩ U hUJ).trans hVW⟩

/-- Rim-countability is preserved under topological embeddings. -/
theorem isRimCountable_of_isEmbedding {M : Type*} [TopologicalSpace M]
    (hrim : IsRimCountable L) {f : M → L} (hf : Topology.IsEmbedding f) :
    IsRimCountable M := by
  obtain ⟨ℬ, hℬbasis, hℬfr⟩ := hrim
  have hbasis : IsTopologicalBasis ((fun U : Set L ↦ f ⁻¹' U) '' ℬ) := by
    rw [hf.eq_induced]
    exact hℬbasis.induced f
  refine ⟨(fun U : Set L ↦ f ⁻¹' U) '' ℬ, hbasis, ?_⟩
  rintro _ ⟨U, hUℬ, rfl⟩
  have hsub : f '' frontier (f ⁻¹' U) ⊆ frontier U := by
    rintro _ ⟨x, hx, rfl⟩
    refine ⟨closure_mono (image_preimage_subset f U)
      (image_closure_subset_closure_image hf.continuous ⟨x, hx.1, rfl⟩), ?_⟩
    intro hxint
    have hUo : IsOpen U := hℬbasis.isOpen hUℬ
    have : x ∈ interior (f ⁻¹' U) := by
      rw [(hUo.preimage hf.continuous).interior_eq]
      exact interior_subset (s := U) hxint
    exact hx.2 this
  have himg : (f '' frontier (f ⁻¹' U)).Countable := (hℬfr U hUℬ).mono hsub
  have hpre : (f ⁻¹' (f '' frontier (f ⁻¹' U))).Countable := himg.preimage hf.injective
  exact hpre.mono (subset_preimage_image f _)

/-- Rim-countability is hereditary to subspaces. -/
theorem isRimCountable_subtype (hrim : IsRimCountable L) (s : Set L) :
    IsRimCountable s :=
  isRimCountable_of_isEmbedding hrim Topology.IsEmbedding.subtypeVal

/-- **Kuratowski Countable-Separator Theorem for Rim-Countable Spaces:**
in a second-countable regular rim-countable space, any two disjoint closed sets are
separated by a countable closed set. -/
theorem exists_countable_separator_of_isRimCountable [SecondCountableTopology L] [RegularSpace L]
    (hrim : IsRimCountable L) {E F : Set L} (hEc : IsClosed E) (hFc : IsClosed F)
    (hEF : Disjoint E F) : IsCountablySeparated E F := by
  classical
  obtain ⟨ℬ, hℬc, hℬbasis, hℬfr⟩ := exists_countable_basis_countable_frontier hrim
  let S₀ : Set (Set L) := {U ∈ ℬ | Disjoint (closure U) F}
  let S₁ : Set (Set L) := {U ∈ ℬ | Disjoint (closure U) E}
  let S : Set (Set L × Bool) := (fun U ↦ (U, false)) '' S₀ ∪ (fun U ↦ (U, true)) '' S₁
  have hSc : S.Countable :=
    ((hℬc.mono (fun _ (h : _ ∈ S₀) ↦ h.1)).image _).union
      ((hℬc.mono (fun _ (h : _ ∈ S₁) ↦ h.1)).image _)
  have hcover_all : ∀ x : L, ∃ p ∈ S, x ∈ p.1 := by
    intro x
    by_cases hxF : x ∈ F
    · have hxE : x ∉ E := fun hxE ↦ Set.disjoint_left.mp hEF hxE hxF
      obtain ⟨U, hUℬ, hxU, hclU⟩ := hℬbasis.exists_closure_subset
        (hEc.isOpen_compl.mem_nhds hxE)
      refine ⟨(U, true), Or.inr ⟨U, ⟨hUℬ, ?_⟩, rfl⟩, hxU⟩
      exact disjoint_compl_left.mono_left hclU
    · obtain ⟨U, hUℬ, hxU, hclU⟩ := hℬbasis.exists_closure_subset
        (hFc.isOpen_compl.mem_nhds hxF)
      refine ⟨(U, false), Or.inl ⟨U, ⟨hUℬ, ?_⟩, rfl⟩, hxU⟩
      exact disjoint_compl_left.mono_left hclU
  by_cases hSne : S.Nonempty
  case neg =>
    have hEmpty : IsEmpty L := ⟨fun x ↦ hSne (let ⟨p, hp, _⟩ := hcover_all x; ⟨p, hp⟩)⟩
    refine ⟨∅, ∅, isOpen_empty, isOpen_empty, disjoint_empty _, ?_, ?_, ?_⟩
    · intro x; exact (hEmpty.false x).elim
    · intro x; exact (hEmpty.false x).elim
    · exact (Set.countable_univ : (Set.univ : Set L).Countable).mono (subset_univ _)
  obtain ⟨f, hf⟩ := hSc.exists_eq_range hSne
  have hfmem : ∀ n : ℕ, f n ∈ S := fun n ↦ hf ▸ mem_range_self n
  have hfopen : ∀ n : ℕ, IsOpen (f n).1 := fun n ↦ by
    rcases hfmem n with ⟨U, hU, hEq⟩ | ⟨U, hU, hEq⟩ <;>
      · rw [← hEq]; exact hℬbasis.isOpen hU.1
  have hffr : ∀ n : ℕ, (frontier (f n).1).Countable := fun n ↦ by
    rcases hfmem n with ⟨U, hU, hEq⟩ | ⟨U, hU, hEq⟩ <;>
      · rw [← hEq]; exact hℬfr U hU.1
  have hdisjF : ∀ n : ℕ, (f n).2 = false → Disjoint (closure (f n).1) F := fun n hn ↦ by
    rcases hfmem n with ⟨U, hU, hEq⟩ | ⟨U, _, hEq⟩
    · rw [← hEq]; exact hU.2
    · exfalso; rw [← hEq] at hn; exact Bool.noConfusion hn
  have hdisjE : ∀ n : ℕ, (f n).2 = true → Disjoint (closure (f n).1) E := fun n hn ↦ by
    rcases hfmem n with ⟨U, _, hEq⟩ | ⟨U, hU, hEq⟩
    · exfalso; rw [← hEq] at hn; exact Bool.noConfusion hn
    · rw [← hEq]; exact hU.2
  let Gseq (n : ℕ) : Set L :=
    if (f n).2 = false then
      (f n).1 \ ⋃ j ∈ {j : ℕ | j < n ∧ (f j).2 = true}, closure (f j).1
    else ∅
  let Hseq (n : ℕ) : Set L :=
    if (f n).2 = true then
      (f n).1 \ ⋃ j ∈ {j : ℕ | j ≤ n ∧ (f j).2 = false}, closure (f j).1
    else ∅
  let G : Set L := ⋃ n, Gseq n
  let H : Set L := ⋃ n, Hseq n
  refine ⟨G, H, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine isOpen_iUnion fun n ↦ ?_
    dsimp only [Gseq]
    split_ifs
    · exact (hfopen n).sdiff
        (((Set.finite_lt_nat n).subset (t := {j : ℕ | j < n ∧ (f j).2 = true})
          fun _ h ↦ h.1).isClosed_biUnion fun _ _ ↦ isClosed_closure)
    · exact isOpen_empty
  · refine isOpen_iUnion fun n ↦ ?_
    dsimp only [Hseq]
    split_ifs
    · exact (hfopen n).sdiff
        (((Set.finite_le_nat n).subset (t := {j : ℕ | j ≤ n ∧ (f j).2 = false})
          fun _ h ↦ h.1).isClosed_biUnion fun _ _ ↦ isClosed_closure)
    · exact isOpen_empty
  · rw [disjoint_left]
    intro x hxG hxH
    obtain ⟨m, hxm⟩ := mem_iUnion.mp hxG
    obtain ⟨k, hxk⟩ := mem_iUnion.mp hxH
    dsimp only [Gseq] at hxm
    dsimp only [Hseq] at hxk
    split_ifs at hxm with hm
    · split_ifs at hxk with hk
      · rcases lt_or_ge k m with hlt | hle
        · exact hxm.2 (mem_iUnion₂.mpr ⟨k, ⟨hlt, hk⟩, subset_closure hxk.1⟩)
        · exact hxk.2 (mem_iUnion₂.mpr ⟨m, ⟨hle, hm⟩, subset_closure hxm.1⟩)
      · exact hxk
    · exact hxm
  · intro x hxE
    obtain ⟨p, hpS, hxp⟩ := hcover_all x
    obtain ⟨n, rfl⟩ : p ∈ range f := hf.symm ▸ hpS
    have hnf : (f n).2 = false := by
      cases h : (f n).2
      · rfl
      · exact (Set.disjoint_left.mp (hdisjE n h) (subset_closure hxp) hxE).elim
    refine mem_iUnion.mpr ⟨n, ?_⟩
    dsimp only [Gseq]
    simp only [hnf, ↓reduceIte]
    refine ⟨hxp, fun hmem ↦ ?_⟩
    obtain ⟨j, ⟨_, hj⟩, hxcl⟩ := mem_iUnion₂.mp hmem
    exact Set.disjoint_left.mp (hdisjE j hj) hxcl hxE
  · intro x hxF
    obtain ⟨p, hpS, hxp⟩ := hcover_all x
    obtain ⟨n, rfl⟩ : p ∈ range f := hf.symm ▸ hpS
    have hnt : (f n).2 = true := by
      cases h : (f n).2
      · exact (Set.disjoint_left.mp (hdisjF n h) (subset_closure hxp) hxF).elim
      · rfl
    refine mem_iUnion.mpr ⟨n, ?_⟩
    dsimp only [Hseq]
    simp only [hnt, ↓reduceIte]
    refine ⟨hxp, fun hmem ↦ ?_⟩
    obtain ⟨j, ⟨_, hj⟩, hxcl⟩ := mem_iUnion₂.mp hmem
    exact Set.disjoint_left.mp (hdisjF j hj) hxcl hxF
  · refine (countable_iUnion hffr).mono ?_
    intro x hxGH
    have hex : ∃ n : ℕ, x ∈ (f n).1 := by
      obtain ⟨p, hpS, hxp⟩ := hcover_all x
      obtain ⟨n, rfl⟩ : p ∈ range f := hf.symm ▸ hpS
      exact ⟨n, hxp⟩
    let n := Nat.find hex
    have hxn : x ∈ (f n).1 := Nat.find_spec hex
    have hmin : ∀ j < n, x ∉ (f j).1 := fun j hj ↦ Nat.find_min hex hj
    cases hfn : (f n).2
    · have hxnotG : x ∉ Gseq n := fun h ↦ hxGH (Or.inl (mem_iUnion.mpr ⟨n, h⟩))
      dsimp only [Gseq] at hxnotG
      simp only [hfn, ↓reduceIte] at hxnotG
      have hmem : x ∈ ⋃ j ∈ {j : ℕ | j < n ∧ (f j).2 = true}, closure (f j).1 := by
        by_contra h
        exact hxnotG ⟨hxn, h⟩
      obtain ⟨j, ⟨hjlt, _⟩, hxcl⟩ := mem_iUnion₂.mp hmem
      refine mem_iUnion.mpr ⟨j, hxcl, ?_⟩
      rw [(hfopen j).interior_eq]
      exact hmin j hjlt
    · have hxnotH : x ∉ Hseq n := fun h ↦ hxGH (Or.inr (mem_iUnion.mpr ⟨n, h⟩))
      dsimp only [Hseq] at hxnotH
      simp only [hfn, ↓reduceIte] at hxnotH
      have hmem : x ∈ ⋃ j ∈ {j : ℕ | j ≤ n ∧ (f j).2 = false}, closure (f j).1 := by
        by_contra h
        exact hxnotH ⟨hxn, h⟩
      obtain ⟨j, ⟨hjle, hjf⟩, hxcl⟩ := mem_iUnion₂.mp hmem
      have hjlt : j < n := lt_of_le_of_ne hjle fun hEq ↦ by
        rw [hEq, hfn] at hjf
        exact Bool.noConfusion hjf
      refine mem_iUnion.mpr ⟨j, hxcl, ?_⟩
      rw [(hfopen j).interior_eq]
      exact hmin j hjlt

/-- In a normal space, disjoint closed sets admit open neighborhoods with disjoint
closures. -/
theorem normal_separation_closure [NormalSpace T] {A B : Set T}
    (hAc : IsClosed A) (hBc : IsClosed B) (hAB : Disjoint A B) :
    ∃ W_A W_B : Set T, IsOpen W_A ∧ IsOpen W_B ∧ A ⊆ W_A ∧ B ⊆ W_B ∧
      Disjoint (closure W_A) (closure W_B) := by
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ := normal_separation hAc hBc hAB
  obtain ⟨W_A, W_A', hWAo, hWA'o, hAWA, hUcWA', hdisjA⟩ :=
    normal_separation hAc hUo.isClosed_compl
      (disjoint_compl_right.mono_right (compl_subset_compl.mpr hAU))
  obtain ⟨W_B, W_B', hWBo, hWB'o, hBWB, hVcWB', hdisjB⟩ :=
    normal_separation hBc hVo.isClosed_compl
      (disjoint_compl_right.mono_right (compl_subset_compl.mpr hBV))
  have hclA : closure W_A ⊆ U := by
    have hsub : W_A ⊆ W_A'ᶜ := hdisjA.subset_compl_right
    have hcl : closure W_A ⊆ W_A'ᶜ := closure_minimal hsub hWA'o.isClosed_compl
    exact hcl.trans (compl_subset_comm.mp hUcWA')
  have hclB : closure W_B ⊆ V := by
    have hsub : W_B ⊆ W_B'ᶜ := hdisjB.subset_compl_right
    have hcl : closure W_B ⊆ W_B'ᶜ := closure_minimal hsub hWB'o.isClosed_compl
    exact hcl.trans (compl_subset_comm.mp hVcWB')
  exact ⟨W_A, W_B, hWAo, hWBo, hAWA, hBWB, hUV.mono hclA hclB⟩

/-- **Countable-Boundary Clopen Extension Across `Qᶜ`:**
if a closed set `Q = A ∪ B` has open neighborhoods `W_A ⊇ A`, `W_B ⊇ B` with disjoint
closures whose traces on `Qᶜ` are separated by a countable closed set in `Qᶜ`, then
`A` and `B` extend to a clopen partition of `T \ C` for a countable set `C ⊆ Qᶜ`
disjoint from both `Q` and `W_A ∪ W_B`. -/
theorem exists_clopen_extension_of_separated_compl
    {Q A B W_A W_B : Set T} (hQc : IsClosed Q) (hQeq : A ∪ B = Q)
    (hWAo : IsOpen W_A) (hWBo : IsOpen W_B) (hAWA : A ⊆ W_A) (hBWB : B ⊆ W_B)
    (hdisjCl : Disjoint (closure W_A) (closure W_B))
    (hsep : IsCountablySeparated (Subtype.val ⁻¹' closure W_A : Set (Qᶜ : Set T))
      (Subtype.val ⁻¹' closure W_B : Set (Qᶜ : Set T))) :
    ∃ C : Set T, C.Countable ∧ Disjoint C Q ∧ Disjoint C (W_A ∪ W_B) ∧
      ∃ P : Set (Cᶜ : Set T), IsClopen P ∧ A ⊆ Subtype.val '' P ∧ B ⊆ Subtype.val '' Pᶜ := by
  obtain ⟨G, H, hGo, hHo, hGH, hEG, hFH, hCcount⟩ := hsep
  let C : Set T := Subtype.val '' (G ∪ H)ᶜ
  have hCc : C.Countable := hCcount.image _
  have hCQ : Disjoint C Q := by
    rw [disjoint_left]
    rintro _ ⟨x, _, rfl⟩ hxQ
    exact x.property hxQ
  have hCW : Disjoint C (W_A ∪ W_B) := by
    rw [disjoint_left]
    rintro _ ⟨x, hxnotGH, rfl⟩ (hxA | hxB)
    · exact hxnotGH (Or.inl (hEG (subset_closure hxA)))
    · exact hxnotGH (Or.inr (hFH (subset_closure hxB)))
  have hQo : IsOpen (Qᶜ : Set T) := hQc.isOpen_compl
  let P_amb : Set T := W_A ∪ Subtype.val '' G
  let R_amb : Set T := W_B ∪ Subtype.val '' H
  have hPo : IsOpen P_amb := hWAo.union (hQo.isOpenMap_subtypeVal G hGo)
  have hRo : IsOpen R_amb := hWBo.union (hQo.isOpenMap_subtypeVal H hHo)
  have hPR : Disjoint P_amb R_amb := by
    rw [disjoint_left]
    rintro x (hxA | ⟨y, hyG, rfl⟩) (hxB | ⟨z, hzH, hEq⟩)
    · exact Set.disjoint_left.mp hdisjCl (subset_closure hxA) (subset_closure hxB)
    · have hzG : z ∈ G := hEG (by change z.val ∈ closure W_A; exact hEq ▸ subset_closure hxA)
      exact Set.disjoint_left.mp hGH hzG hzH
    · have hyH : y ∈ H := hFH (by change y.val ∈ closure W_B; exact subset_closure hxB)
      exact Set.disjoint_left.mp hGH hyG hyH
    · have hzy : z = y := Subtype.ext hEq
      exact Set.disjoint_left.mp hGH hyG (hzy ▸ hzH)
  have hcov : Cᶜ ⊆ P_amb ∪ R_amb := by
    intro x hxC
    by_cases hxQ : x ∈ Q
    · rcases (hQeq.symm ▸ hxQ) with hxA | hxB
      · exact Or.inl (Or.inl (hAWA hxA))
      · exact Or.inr (Or.inl (hBWB hxB))
    · have hxGH : (⟨x, hxQ⟩ : (Qᶜ : Set T)) ∈ G ∪ H := by
        by_contra hnot
        exact hxC ⟨⟨x, hxQ⟩, hnot, rfl⟩
      rcases hxGH with hxG | hxH
      · exact Or.inl (Or.inr ⟨⟨x, hxQ⟩, hxG, rfl⟩)
      · exact Or.inr (Or.inr ⟨⟨x, hxQ⟩, hxH, rfl⟩)
  let P : Set (Cᶜ : Set T) := Subtype.val ⁻¹' P_amb
  have hPcompl : Pᶜ = Subtype.val ⁻¹' R_amb := by
    ext ⟨x, hxC⟩
    constructor
    · intro hxP
      exact (hcov hxC).resolve_left hxP
    · intro hxR hxP
      exact Set.disjoint_left.mp hPR hxP hxR
  have hPclopen : IsClopen P := by
    refine ⟨?_, hPo.preimage continuous_subtypeVal⟩
    rw [← isOpen_compl_iff, hPcompl]
    exact hRo.preimage continuous_subtypeVal
  refine ⟨C, hCc, hCQ, hCW, P, hPclopen, ?_, ?_⟩
  · intro x hxA
    have hxC : x ∈ Cᶜ := Set.disjoint_right.mp hCQ (hQeq ▸ Or.inl hxA)
    exact ⟨⟨x, hxC⟩, Or.inl (hAWA hxA), rfl⟩
  · intro x hxB
    have hxC : x ∈ Cᶜ := Set.disjoint_right.mp hCQ (hQeq ▸ Or.inr hxB)
    refine ⟨⟨x, hxC⟩, ?_, rfl⟩
    rw [hPcompl]
    exact Or.inl (hBWB hxB)

/-- Special case (`C = ∅`): if `Qᶜ` separates the thickened neighborhoods by a clopen
set of `Qᶜ`, then the clopen partition `Q = A ∪ B` extends to a clopen partition of `T`. -/
theorem exists_clopen_extension_of_clopen_separated_compl [NormalSpace T]
    {Q A B : Set T} (hQc : IsClosed Q) (hAc : IsClosed A) (hBc : IsClosed B)
    (hAB : Disjoint A B) (hQeq : A ∪ B = Q)
    (hsep : ∀ E F : Set (Qᶜ : Set T),
      IsClosed E → IsClosed F → Disjoint E F → IsClopenSeparated E F) :
    ∃ P : Set T, IsClopen P ∧ A ⊆ P ∧ B ⊆ Pᶜ := by
  obtain ⟨W_A, W_B, hWAo, hWBo, hAWA, hBWB, hdisjCl⟩ := normal_separation_closure hAc hBc hAB
  obtain ⟨G, H, hGo, hHo, hGH, hEG, hFH, hGHuniv⟩ := hsep
    (Subtype.val ⁻¹' closure W_A) (Subtype.val ⁻¹' closure W_B)
    (isClosed_closure.preimage continuous_subtypeVal)
    (isClosed_closure.preimage continuous_subtypeVal)
    (hdisjCl.preimage Subtype.val)
  have hQo : IsOpen (Qᶜ : Set T) := hQc.isOpen_compl
  let P : Set T := W_A ∪ Subtype.val '' G
  let R : Set T := W_B ∪ Subtype.val '' H
  have hPo : IsOpen P := hWAo.union (hQo.isOpenMap_subtypeVal G hGo)
  have hRo : IsOpen R := hWBo.union (hQo.isOpenMap_subtypeVal H hHo)
  have hPR : Disjoint P R := by
    rw [disjoint_left]
    rintro x (hxA | ⟨y, hyG, rfl⟩) (hxB | ⟨z, hzH, hEq⟩)
    · exact Set.disjoint_left.mp hdisjCl (subset_closure hxA) (subset_closure hxB)
    · exact Set.disjoint_left.mp hGH
        (hEG (by change z.val ∈ closure W_A; exact hEq ▸ subset_closure hxA)) hzH
    · exact Set.disjoint_left.mp hGH hyG
        (hFH (by change y.val ∈ closure W_B; exact subset_closure hxB))
    · exact Set.disjoint_left.mp hGH hyG ((Subtype.ext hEq) ▸ hzH)
  have hPcompl : Pᶜ = R := by
    ext x
    constructor
    · intro hxP
      by_cases hxQ : x ∈ Q
      · rcases (hQeq.symm ▸ hxQ) with hxA | hxB
        · exact (hxP (Or.inl (hAWA hxA))).elim
        · exact Or.inl (hBWB hxB)
      · have hxGH : (⟨x, hxQ⟩ : (Qᶜ : Set T)) ∈ G ∪ H := hGHuniv.symm ▸ mem_univ _
        rcases hxGH with hxG | hxH
        · exact (hxP (Or.inr ⟨⟨x, hxQ⟩, hxG, rfl⟩)).elim
        · exact Or.inr ⟨⟨x, hxQ⟩, hxH, rfl⟩
    · intro hxR hxP
      exact Set.disjoint_left.mp hPR hxP hxR
  refine ⟨P, ⟨?_, hPo⟩, subset_union_left.trans' hAWA, ?_⟩
  · rw [← isOpen_compl_iff, hPcompl]; exact hRo
  · rw [hPcompl]; exact subset_union_left.trans' hBWB

end CountableSeparation

section TransfiniteQuasicomponent

universe u
variable {T : Type u} [TopologicalSpace T]

/-- The quasicomponent of `x₀` inside a subset `S ⊆ T` (intersection of all clopen
subsets of `S` containing `x₀`). -/
def quasicomponentIn (S : Set T) (x₀ : T) : Set T :=
  {y ∈ S | ∀ P : Set S, IsClopen P →
    (∃ hx : x₀ ∈ S, ⟨x₀, hx⟩ ∈ P) → ∀ hy : y ∈ S, ⟨y, hy⟩ ∈ P}

theorem quasicomponentIn_subset (S : Set T) (x₀ : T) : quasicomponentIn S x₀ ⊆ S :=
  fun _ h ↦ h.1

theorem mem_quasicomponentIn {S : Set T} {x₀ : T} (hx₀ : x₀ ∈ S) :
    x₀ ∈ quasicomponentIn S x₀ :=
  ⟨hx₀, fun _ _ ⟨_, hP⟩ _ ↦ hP⟩

theorem isClosed_quasicomponentIn {S : Set T} (hSc : IsClosed S) (x₀ : T) :
    IsClosed (quasicomponentIn S x₀) := by
  by_cases hx₀ : x₀ ∈ S
  · have hEq : quasicomponentIn S x₀ =
        ⋂ P ∈ {P : Set S | IsClopen P ∧ ⟨x₀, hx₀⟩ ∈ P}, Subtype.val '' P := by
      ext y
      simp only [quasicomponentIn, mem_ofPred_eq, mem_iInter]
      constructor
      · intro ⟨hyS, hall⟩ P ⟨hPcl, hxP⟩
        exact ⟨⟨y, hyS⟩, hall P hPcl ⟨hx₀, hxP⟩ hyS, rfl⟩
      · intro hall
        have hyS : y ∈ S := by
          obtain ⟨z, _, hz⟩ := hall Set.univ ⟨isClopen_univ, mem_univ _⟩
          exact hz ▸ z.property
        refine ⟨hyS, fun P hPcl ⟨_, hxP⟩ hyS' ↦ ?_⟩
        obtain ⟨z, hzP, hzEq⟩ := hall P ⟨hPcl, hxP⟩
        have : z = ⟨y, hyS'⟩ := Subtype.ext hzEq
        exact this ▸ hzP
    rw [hEq]
    refine isClosed_biInter fun P hP ↦ ?_
    exact hSc.isClosedMap_subtypeVal P hP.1.isClosed
  · have hEq : quasicomponentIn S x₀ = S := by
      ext y
      simp only [quasicomponentIn, mem_ofPred_eq, and_iff_left_iff_imp]
      intro _ _ _ ⟨h, _⟩
      exact (hx₀ h).elim
    rw [hEq]
    exact hSc

/-- If `quasicomponentIn S x₀ = S` with `x₀ ∈ S`, then `S` is preconnected. -/
theorem isPreconnected_of_quasicomponentIn_eq {S : Set T} {x₀ : T} (hx₀ : x₀ ∈ S)
    (heq : quasicomponentIn S x₀ = S) : IsPreconnected S := by
  intro U V hUo hVo hcov ⟨a, haS, haU⟩ ⟨b, hbS, hbV⟩
  by_contra hEmpty
  have hUVdisj : ∀ z ∈ S, ¬(z ∈ U ∧ z ∈ V) := fun z hz ⟨hU, hV⟩ ↦
    hEmpty ⟨z, hz, hU, hV⟩
  let P : Set S := Subtype.val ⁻¹' U
  have hPcompl : Pᶜ = Subtype.val ⁻¹' V := by
    ext ⟨z, hzS⟩
    constructor
    · intro hzU
      exact (hcov hzS).resolve_left hzU
    · intro hzV hzU
      exact hUVdisj z hzS ⟨hzU, hzV⟩
  have hPclopen : IsClopen P := by
    refine ⟨?_, hUo.preimage continuous_subtypeVal⟩
    rw [← isOpen_compl_iff, hPcompl]
    exact hVo.preimage continuous_subtypeVal
  by_cases hxU : x₀ ∈ U
  · have hbQ : b ∈ quasicomponentIn S x₀ := heq.symm ▸ hbS
    have hbP : (⟨b, hbS⟩ : S) ∈ P := hbQ.2 P hPclopen ⟨hx₀, hxU⟩ hbS
    exact hUVdisj b hbS ⟨hbP, hbV⟩
  · have hxV : x₀ ∈ V := (hcov hx₀).resolve_left hxU
    have haQ : a ∈ quasicomponentIn S x₀ := heq.symm ▸ haS
    have haPc : (⟨a, haS⟩ : S) ∈ Pᶜ := haQ.2 Pᶜ hPclopen.compl ⟨hx₀, hPcompl.symm ▸ hxV⟩ haS
    exact haPc haU

/-- **Zero-Dimensional Complement ⇒ Connected Quasicomponent:**
in a normal space `T`, if `Q = quasicomponentIn univ x₀` has a strongly zero-dimensional
complement `Qᶜ` (every pair of disjoint closed sets of `Qᶜ` is separated by a clopen),
then `Q` is preconnected. -/
theorem isPreconnected_quasicomponent_of_stronglyZeroDim_compl [NormalSpace T] (x₀ : T)
    (hsep : ∀ E F : Set ((quasicomponentIn Set.univ x₀)ᶜ : Set T),
      IsClosed E → IsClosed F → Disjoint E F → IsClopenSeparated E F) :
    IsPreconnected (quasicomponentIn Set.univ x₀) := by
  set Q := quasicomponentIn Set.univ x₀
  have hQc : IsClosed Q := isClosed_quasicomponentIn isClosed_univ x₀
  have hx₀Q : x₀ ∈ Q := mem_quasicomponentIn (mem_univ x₀)
  refine isPreconnected_of_quasicomponentIn_eq hx₀Q ?_
  apply Subset.antisymm (quasicomponentIn_subset Q x₀)
  intro y hyQ
  refine ⟨hyQ, fun P hPcl ⟨_, hxP⟩ hyQ' ↦ ?_⟩
  by_contra hynotP
  let A : Set T := Subtype.val '' P
  let B : Set T := Subtype.val '' Pᶜ
  have hAc : IsClosed A := hQc.isClosedMap_subtypeVal P hPcl.isClosed
  have hBc : IsClosed B := hQc.isClosedMap_subtypeVal Pᶜ hPcl.compl.isClosed
  have hAB : Disjoint A B := by
    rw [disjoint_left]
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hEq⟩
    exact hb ((Subtype.ext hEq) ▸ ha)
  have hQeq : A ∪ B = Q := by
    rw [← image_union, union_compl_self, image_univ, Subtype.range_coe]
  obtain ⟨U, hUcl, hAU, hBUc⟩ :=
    exists_clopen_extension_of_clopen_separated_compl hQc hAc hBc hAB hQeq hsep
  have hxU : x₀ ∈ U := hAU ⟨⟨x₀, hx₀Q⟩, hxP, rfl⟩
  have hyU : y ∈ U := by
    have hUsub : IsClopen (Subtype.val ⁻¹' U : Set (Set.univ : Set T)) :=
      hUcl.preimage continuous_subtypeVal
    exact hyQ.2 (Subtype.val ⁻¹' U) hUsub ⟨mem_univ x₀, hxU⟩ (mem_univ y)
  exact hBUc ⟨⟨y, hyQ'⟩, hynotP, rfl⟩ hyU

/-- Transfinite iteration of quasicomponents at `x₀`:
`Q 0 = univ`, `Q (α + 1) = quasicomponentIn (Q α) x₀`, and at limits
`Q λ = ⋂ β < λ, Q β`. -/
def transfiniteQuasicomponent (x₀ : T) (α : Ordinal.{u}) : Set T :=
  Ordinal.limitRecOn α Set.univ
    (fun _ ih ↦ quasicomponentIn ih x₀)
    (fun _ _ ih ↦ ⋂ β : Set.Iio _, ih β.val β.property)

@[simp]
theorem transfiniteQuasicomponent_zero (x₀ : T) :
    transfiniteQuasicomponent x₀ 0 = Set.univ := by
  simp [transfiniteQuasicomponent]

@[simp]
theorem transfiniteQuasicomponent_add_one (x₀ : T) (α : Ordinal.{u}) :
    transfiniteQuasicomponent x₀ (α + 1) =
      quasicomponentIn (transfiniteQuasicomponent x₀ α) x₀ := by
  simp [transfiniteQuasicomponent]

theorem transfiniteQuasicomponent_limit (x₀ : T) {α : Ordinal.{u}} (hα : Order.IsSuccLimit α) :
    transfiniteQuasicomponent x₀ α = ⋂ β : Set.Iio α, transfiniteQuasicomponent x₀ β.val := by
  simp [transfiniteQuasicomponent, hα]

theorem mem_transfiniteQuasicomponent (x₀ : T) (α : Ordinal.{u}) :
    x₀ ∈ transfiniteQuasicomponent x₀ α := by
  induction α using Ordinal.limitRecOn with
  | zero => rw [transfiniteQuasicomponent_zero]; exact mem_univ x₀
  | add_one β ih => rw [transfiniteQuasicomponent_add_one]; exact mem_quasicomponentIn ih
  | limit β hlim ih =>
    rw [transfiniteQuasicomponent_limit x₀ hlim]
    exact mem_iInter.mpr fun γ ↦ ih γ.val γ.property

theorem isClosed_transfiniteQuasicomponent (x₀ : T) (α : Ordinal.{u}) :
    IsClosed (transfiniteQuasicomponent x₀ α) := by
  induction α using Ordinal.limitRecOn with
  | zero => rw [transfiniteQuasicomponent_zero]; exact isClosed_univ
  | add_one β ih => rw [transfiniteQuasicomponent_add_one]; exact isClosed_quasicomponentIn ih x₀
  | limit β hlim ih =>
    rw [transfiniteQuasicomponent_limit x₀ hlim]
    exact isClosed_iInter fun γ ↦ ih γ.val γ.property

theorem transfiniteQuasicomponent_anti (x₀ : T) : Antitone (transfiniteQuasicomponent x₀) := by
  intro α β hαβ
  induction β using Ordinal.limitRecOn with
  | zero =>
    have : α = 0 := le_antisymm hαβ zero_le
    subst this; exact Subset.rfl
  | add_one γ ih =>
    rcases eq_or_lt_of_le hαβ with rfl | hlt
    · exact Subset.rfl
    · have hle : α ≤ γ := Order.lt_add_one_iff.mp hlt
      rw [transfiniteQuasicomponent_add_one]
      exact (quasicomponentIn_subset _ x₀).trans (ih hle)
  | limit γ hlim ih =>
    rcases eq_or_lt_of_le hαβ with rfl | hlt
    · exact Subset.rfl
    · rw [transfiniteQuasicomponent_limit x₀ hlim]
      exact iInter_subset (fun δ : Set.Iio γ ↦ transfiniteQuasicomponent x₀ δ.val) ⟨α, hlt⟩

/-- **Countable-Ordinal Stabilization Below `ω₁`:**
in any second-countable space, the decreasing closed chain `transfiniteQuasicomponent x₀`
must stabilize at some ordinal `α < ω₁`. -/
theorem exists_stabilizes_lt_omega_one [SecondCountableTopology T] (x₀ : T) :
    ∃ α < Ordinal.omega 1,
      transfiniteQuasicomponent x₀ (α + 1) = transfiniteQuasicomponent x₀ α := by
  classical
  by_contra hno
  push Not at hno
  obtain ⟨ℬ, hℬc, _, hℬbasis⟩ := TopologicalSpace.exists_countable_basis T
  have hpick : ∀ α : Set.Iio (Ordinal.omega 1 : Ordinal.{u}),
      ∃ B : ℬ, (B.val ∩ transfiniteQuasicomponent x₀ α.val).Nonempty ∧
        Disjoint B.val (transfiniteQuasicomponent x₀ (α.val + 1)) := by
    intro α
    have hsub : transfiniteQuasicomponent x₀ (α.val + 1) ⊆ transfiniteQuasicomponent x₀ α.val := by
      rw [transfiniteQuasicomponent_add_one]
      exact quasicomponentIn_subset _ x₀
    have hne : transfiniteQuasicomponent x₀ (α.val + 1) ≠ transfiniteQuasicomponent x₀ α.val :=
      hno α.val α.property
    obtain ⟨y, hyα, hynot⟩ : ∃ y ∈ transfiniteQuasicomponent x₀ α.val,
        y ∉ transfiniteQuasicomponent x₀ (α.val + 1) := by
      by_contra hall
      push Not at hall
      exact hne (Subset.antisymm hsub hall)
    have hopen : IsOpen (transfiniteQuasicomponent x₀ (α.val + 1))ᶜ :=
      (isClosed_transfiniteQuasicomponent x₀ (α.val + 1)).isOpen_compl
    obtain ⟨B, hBℬ, hyB, hBsub⟩ := hℬbasis.exists_subset_of_mem_open hynot hopen
    exact ⟨⟨B, hBℬ⟩, ⟨y, hyB, hyα⟩, disjoint_compl_left.mono_left hBsub⟩
  choose B hBmeet hBdisj using hpick
  have hinj : Function.Injective B := by
    intro α β hEq
    by_contra hne
    rcases lt_or_gt_of_ne (Subtype.coe_ne_coe.mpr hne) with hlt | hgt
    · have hle : α.val + 1 ≤ β.val := Order.add_one_le_of_lt hlt
      obtain ⟨y, hyB, hyβ⟩ := hBmeet β
      have hyα1 : y ∈ transfiniteQuasicomponent x₀ (α.val + 1) :=
        transfiniteQuasicomponent_anti x₀ hle hyβ
      exact Set.disjoint_left.mp (hBdisj α) (hEq ▸ hyB) hyα1
    · have hle : β.val + 1 ≤ α.val := Order.add_one_le_of_lt hgt
      obtain ⟨y, hyB, hyα⟩ := hBmeet α
      have hyβ1 : y ∈ transfiniteQuasicomponent x₀ (β.val + 1) :=
        transfiniteQuasicomponent_anti x₀ hle hyα
      exact Set.disjoint_left.mp (hBdisj β) (hEq.symm ▸ hyB) hyβ1
  have : Countable ℬ := hℬc.to_subtype
  have hcntTo : Countable (Ordinal.omega 1 : Ordinal.{u}).ToType :=
    Function.Injective.countable
      (hinj.comp (Ordinal.ToType.mk (o := (Ordinal.omega 1 : Ordinal.{u}))).toEquiv.symm.injective)
  have hle : Cardinal.mk (Ordinal.omega 1 : Ordinal.{u}).ToType ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.mpr hcntTo
  rw [Cardinal.mk_toType, Ordinal.card_omega] at hle
  exact not_lt_of_ge hle Cardinal.aleph0_lt_aleph_one

/-- In a second-countable totally disconnected space, any nontrivial subset `K`
has a least ordinal `α < ω₁` such that `K ⊆ Q α` and `¬(K ⊆ Q (α + 1))`. -/
theorem exists_first_splitting_ordinal [SecondCountableTopology T]
    (hTd : TotallyDisconnectedSpace T) {K : Set T} (x₀ : T) (hK : K.Nontrivial) :
    ∃ α < Ordinal.omega 1,
      K ⊆ transfiniteQuasicomponent x₀ α ∧ ¬(K ⊆ transfiniteQuasicomponent x₀ (α + 1)) := by
  classical
  obtain ⟨α₀, hα₀lt, hstab⟩ := exists_stabilizes_lt_omega_one x₀
  have hconn : IsPreconnected (transfiniteQuasicomponent x₀ α₀) :=
    isPreconnected_of_quasicomponentIn_eq (mem_transfiniteQuasicomponent x₀ α₀)
      (by rwa [← transfiniteQuasicomponent_add_one])
  have hnotK : ¬(K ⊆ transfiniteQuasicomponent x₀ α₀) := by
    intro hsub
    obtain ⟨a, ha, b, hb, hab⟩ := hK
    have hsing : (transfiniteQuasicomponent x₀ α₀).Subsingleton :=
      hTd.isTotallyDisconnected_univ _ (subset_univ _) hconn
    exact hab (hsing (hsub ha) (hsub hb))
  have hex : ({γ : Ordinal.{u} | ¬(K ⊆ transfiniteQuasicomponent x₀ γ)}).Nonempty := ⟨α₀, hnotK⟩
  let β := WellFounded.min wellFounded_lt _ hex
  have hβnot : ¬(K ⊆ transfiniteQuasicomponent x₀ β) := WellFounded.min_mem _ _ hex
  have hβle : β ≤ α₀ := not_lt.mp fun hlt ↦ WellFounded.not_lt_min wellFounded_lt _ hnotK hlt
  have hβmin : ∀ γ < β, K ⊆ transfiniteQuasicomponent x₀ γ := fun γ hγ ↦ by
    by_contra hnot
    exact WellFounded.not_lt_min wellFounded_lt _ hnot hγ
  have hβne0 : β ≠ 0 := fun h0 ↦ by
    rw [h0, transfiniteQuasicomponent_zero] at hβnot
    exact hβnot (subset_univ K)
  have hβnotlim : ¬Order.IsSuccLimit β := fun hlim ↦ by
    apply hβnot
    rw [transfiniteQuasicomponent_limit x₀ hlim]
    exact subset_iInter fun γ ↦ hβmin γ.val γ.property
  have hnotmin : ¬IsMin β := fun hmin ↦ hβne0 (le_antisymm (hmin zero_le) zero_le)
  have hsucc : ∃ α : Ordinal.{u}, Order.succ α = β := by
    by_contra hno
    push Not at hno
    exact hβnotlim ⟨hnotmin, fun α h ↦ hno α h.succ_eq⟩
  obtain ⟨α, hαeq⟩ := hsucc
  rw [Order.succ_eq_add_one] at hαeq
  have hαltβ : α < β := hαeq ▸ Order.lt_succ α
  refine ⟨α, lt_trans hαltβ (hβle.trans_lt hα₀lt), hβmin α hαltβ, ?_⟩
  rwa [hαeq]

/-- In any second-countable space `T`, the first quasicomponent `transfiniteQuasicomponent x₀ 1`
equals the intersection of a decreasing sequence of clopen subsets of `T` starting at `univ`. -/
theorem exists_antitone_clopen_iInter_eq_quasicomponent [SecondCountableTopology T] (x₀ : T) :
    ∃ H : ℕ → Set T, H 0 = Set.univ ∧ Antitone H ∧ (∀ n, IsClopen (H n)) ∧
      (⋂ n, H n) = transfiniteQuasicomponent x₀ 1 := by
  classical
  have hQ1 : transfiniteQuasicomponent x₀ 1 = quasicomponentIn Set.univ x₀ := by
    have := transfiniteQuasicomponent_add_one x₀ 0
    rwa [zero_add, transfiniteQuasicomponent_zero] at this
  rw [hQ1]
  set Q := quasicomponentIn Set.univ x₀
  let 𝒞 := {U : Set T | IsClopen U ∧ x₀ ∈ U}
  have hQeq : Q = ⋂ U ∈ 𝒞, U := by
    ext y
    simp only [Q, quasicomponentIn, 𝒞, mem_ofPred_eq, mem_univ, true_and, mem_iInter]
    constructor
    · intro h U ⟨hUcl, hxU⟩
      have hP : IsClopen (Subtype.val ⁻¹' U : Set (Set.univ : Set T)) :=
        hUcl.preimage continuous_subtypeVal
      exact h _ hP ⟨mem_univ x₀, hxU⟩ (mem_univ y)
    · intro h P hPcl ⟨_, hxP⟩ _
      let U : Set T := Subtype.val '' P
      have hUcl : IsClopen U := by
        refine ⟨isClosed_univ.isClosedMap_subtypeVal P hPcl.isClosed,
          isOpen_univ.isOpenMap_subtypeVal P hPcl.isOpen⟩
      have hyU : y ∈ U := h U ⟨hUcl, ⟨⟨x₀, mem_univ x₀⟩, hxP, rfl⟩⟩
      obtain ⟨z, hzP, hzEq⟩ := hyU
      have : z = ⟨y, mem_univ y⟩ := Subtype.ext hzEq
      exact this ▸ hzP
  have hcompl : Qᶜ = ⋃ U : 𝒞, U.valᶜ := by
    rw [hQeq, compl_iInter₂]
    ext y
    simp
  obtain ⟨K, hKc, hKeq⟩ := isOpen_iUnion_countable (fun U : 𝒞 ↦ U.valᶜ)
    (fun U ↦ U.property.1.isClosed.isOpen_compl)
  have hKeq' : ⋂ U ∈ K, U.val = Q := by
    apply compl_injective
    rw [hcompl, ← hKeq, compl_iInter₂]
  by_cases hKne : K.Nonempty
  case neg =>
    have hQuniv : Q = Set.univ := by
      rw [← hKeq']
      ext y
      simp only [mem_iInter, mem_univ, iff_true]
      intro U hUK
      exact (hKne ⟨U, hUK⟩).elim
    refine ⟨fun _ ↦ Set.univ, rfl, fun _ _ _ ↦ Subset.rfl, fun _ ↦ isClopen_univ, ?_⟩
    rw [iInter_const, hQuniv]
  obtain ⟨e, he⟩ := hKc.exists_eq_range hKne
  let H : ℕ → Set T
    | 0 => Set.univ
    | n + 1 => ⋂ i < n + 1, (e i).val
  have hHanti : Antitone H := by
    refine antitone_nat_of_succ_le fun n ↦ ?_
    cases n with
    | zero => exact subset_univ _
    | succ m =>
      intro x hx
      refine mem_iInter₂.mpr fun i hi ↦ ?_
      exact mem_iInter₂.mp hx i (lt_trans hi (Nat.lt_succ_self _))
  have hHcl : ∀ n, IsClopen (H n) := by
    intro n
    cases n with
    | zero => exact isClopen_univ
    | succ m =>
      refine ⟨isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ (e i).property.1.isClosed,
        (Set.finite_lt_nat (m + 1)).isOpen_biInter fun i _ ↦ (e i).property.1.isOpen⟩
  refine ⟨H, rfl, hHanti, hHcl, ?_⟩
  rw [← hKeq']
  ext x
  simp only [mem_iInter]
  constructor
  · intro hx U hUK
    obtain ⟨i, rfl⟩ : U ∈ range e := he.symm ▸ hUK
    exact mem_iInter₂.mp (hx (i + 1)) i (Nat.lt_succ_self i)
  · intro hx n
    cases n with
    | zero => exact mem_univ x
    | succ m =>
      refine mem_iInter₂.mpr fun i _ ↦ hx (e i) (he ▸ mem_range_self i)

end TransfiniteQuasicomponent

section CanonicalCoreDescent

variable {X : Type*} [TopologicalSpace X] [PolishSpace X] [BiconnectedSpace X]
variable (hX : Good (Set.univ : Set X))
variable (hno : ∀ C : Set X, Good C → ¬HasClosedCountableCore C)

/-- Under `hno`, for every countable `D ⊆ X` and every `x₀ ∈ canonicalCore \ D`,
the trace of `canonicalCore` in `Dᶜ` lies inside `transfiniteQuasicomponent x₀ 1`. -/
theorem canonicalCore_subset_transfiniteQuasicomponent_one
    {D : Set X} (hDc : D.Countable) (x₀ : (Dᶜ : Set X))
    (hx₀ : x₀.val ∈ canonicalCore hX hno) :
    (Subtype.val ⁻¹' canonicalCore hX hno : Set (Dᶜ : Set X)) ⊆
      transfiniteQuasicomponent x₀ 1 := by
  have hQ1 : transfiniteQuasicomponent x₀ 1 = quasicomponentIn Set.univ x₀ := by
    have := transfiniteQuasicomponent_add_one x₀ 0
    rwa [zero_add, transfiniteQuasicomponent_zero] at this
  rw [hQ1]
  intro y hyK
  refine ⟨mem_univ y, fun P hPcl ⟨_, hxP⟩ _ ↦ ?_⟩
  let P' : Set (Dᶜ : Set X) := Subtype.val '' P
  have hP'cl : IsClopen P' :=
    ⟨isClosed_univ.isClosedMap_subtypeVal P hPcl.isClosed,
      isOpen_univ.isOpenMap_subtypeVal P hPcl.isOpen⟩
  rcases canonicalCore_diff_subset_same_clopen hX hno hDc hP'cl with hleft | hright
  · obtain ⟨w, hwP', hwEq⟩ := hleft ⟨hyK, y.property⟩
    have hw : w = y := Subtype.ext hwEq
    obtain ⟨z, hzP, hzEq⟩ := hw ▸ hwP'
    have hz : z = ⟨y, mem_univ y⟩ := Subtype.ext hzEq
    exact hz ▸ hzP
  · obtain ⟨w, hwP'c, hwEq⟩ := hright ⟨hx₀, x₀.property⟩
    have hw : w = x₀ := Subtype.ext hwEq
    exact ((hw ▸ hwP'c) ⟨⟨x₀, mem_univ x₀⟩, hxP, rfl⟩).elim

/-- No countable subset `C ⊆ Dᶜ` disjoint from a closed `Q ⊆ Dᶜ` containing
`canonicalCore \ D` can support a clopen extension of a split of `Q` separating two
points of `canonicalCore \ D`. -/
theorem not_exists_countable_clopen_extension_canonicalCore
    {D : Set X} (hDc : D.Countable) {Q A B : Set (Dᶜ : Set X)}
    (hKQ : (Subtype.val ⁻¹' canonicalCore hX hno : Set (Dᶜ : Set X)) ⊆ Q)
    (hKA : (A ∩ Subtype.val ⁻¹' canonicalCore hX hno).Nonempty)
    (hKB : (B ∩ Subtype.val ⁻¹' canonicalCore hX hno).Nonempty)
    {C : Set (Dᶜ : Set X)} (hCc : C.Countable) (hCQ : Disjoint C Q)
    {P : Set (Cᶜ : Set (Dᶜ : Set X))} (hPcl : IsClopen P)
    (hAP : A ⊆ Subtype.val '' P) (hBP : B ⊆ Subtype.val '' Pᶜ) : False := by
  let D' : Set X := D ∪ Subtype.val '' C
  have hD'c : D'.Countable := hDc.union (hCc.image _)
  have hmap : ∀ z : (D'ᶜ : Set X),
      z.val ∈ Dᶜ ∧
      (⟨z.val, fun h ↦ z.property (Or.inl h)⟩ : (Dᶜ : Set X)) ∈ Cᶜ := by
    intro z
    refine ⟨fun h ↦ z.property (Or.inl h), fun hC ↦ z.property (Or.inr ⟨_, hC, rfl⟩)⟩
  let e : (D'ᶜ : Set X) → (Cᶜ : Set (Dᶜ : Set X)) :=
    fun z ↦ ⟨⟨z.val, (hmap z).1⟩, (hmap z).2⟩
  have he_cont : Continuous e := by
    refine Continuous.subtype_mk (Continuous.subtype_mk continuous_subtypeVal _) _
  let P' : Set (D'ᶜ : Set X) := e ⁻¹' P
  have hP'cl : IsClopen P' := hPcl.preimage he_cont
  obtain ⟨a, haA, haK⟩ := hKA
  obtain ⟨b, hbB, hbK⟩ := hKB
  have haC : a ∉ C := Set.disjoint_right.mp hCQ (hKQ haK)
  have hbC : b ∉ C := Set.disjoint_right.mp hCQ (hKQ hbK)
  have haD' : a.val ∉ D' := by
    rintro (hD | ⟨c, hcC, hcEq⟩)
    · exact a.property hD
    · exact haC ((Subtype.ext hcEq) ▸ hcC)
  have hbD' : b.val ∉ D' := by
    rintro (hD | ⟨c, hcC, hcEq⟩)
    · exact b.property hD
    · exact hbC ((Subtype.ext hcEq) ▸ hcC)
  rcases canonicalCore_diff_subset_same_clopen hX hno hD'c hP'cl with hleft | hright
  · obtain ⟨w, hwP', hwEq⟩ := hleft ⟨hbK, hbD'⟩
    have hew : e w = ⟨b, hbC⟩ := Subtype.ext (Subtype.ext hwEq)
    obtain ⟨z, hzPc, hzEq⟩ := hBP hbB
    have hz : z = ⟨b, hbC⟩ := Subtype.ext hzEq
    exact (hz ▸ hzPc) (hew ▸ hwP')
  · obtain ⟨w, hwP'c, hwEq⟩ := hright ⟨haK, haD'⟩
    have hew : e w = ⟨a, haC⟩ := Subtype.ext (Subtype.ext hwEq)
    obtain ⟨z, hzP, hzEq⟩ := hAP haA
    have hz : z = ⟨a, haC⟩ := Subtype.ext hzEq
    have hmem : e w ∈ P := hew.symm ▸ (hz ▸ hzP)
    exact hwP'c hmem

/-- **First Splitting Stage Obstruction Theorem:**
under `hno`, for every countable dispersion set `D` of `X` (`IsTotallyDisconnected Dᶜ`)
and any `x₀ ∈ canonicalCore \ D`, there is a least ordinal `α < ω₁` with `1 ≤ α` at which
`canonicalCore \ D` splits inside `Q α := transfiniteQuasicomponent x₀ α`. Moreover, the
open complement `(Q α)ᶜ` in `Dᶜ` contains two disjoint relatively closed subsets that
admit **no** countable closed separator in `(Q α)ᶜ`. -/
theorem exists_first_splitting_stage_not_countably_separable
    {D : Set X} (hDc : D.Countable) (hTd : IsTotallyDisconnected Dᶜ)
    (x₀ : (Dᶜ : Set X)) (hx₀ : x₀.val ∈ canonicalCore hX hno) :
    ∃ α < Ordinal.omega 1, 1 ≤ α ∧
      (Subtype.val ⁻¹' canonicalCore hX hno : Set (Dᶜ : Set X)) ⊆
        transfiniteQuasicomponent x₀ α ∧
      ¬((Subtype.val ⁻¹' canonicalCore hX hno : Set (Dᶜ : Set X)) ⊆
        transfiniteQuasicomponent x₀ (α + 1)) ∧
      ∃ E F : Set ((transfiniteQuasicomponent x₀ α)ᶜ : Set (Dᶜ : Set X)),
        IsClosed E ∧ IsClosed F ∧ Disjoint E F ∧ ¬IsCountablySeparated E F := by
  let K_T : Set (Dᶜ : Set X) := Subtype.val ⁻¹' canonicalCore hX hno
  have hTdSpace : TotallyDisconnectedSpace (Dᶜ : Set X) := by
    refine ⟨fun s _ hs ↦ ?_⟩
    have hval : IsTotallyDisconnected (Subtype.val '' s) := by
      intro t ht htc
      exact hTd t (ht.trans (image_subset_iff.mpr fun z _ ↦ z.property)) htc
    have hsub : (Subtype.val '' s).Subsingleton :=
      hval (Subtype.val '' s) Subset.rfl (hs.image Subtype.val continuous_subtypeVal.continuousOn)
    intro a ha b hb
    exact Subtype.ext (hsub ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)
  have hKunc : ¬(canonicalCore hX hno \ D).Countable := fun hc ↦
    not_countable_canonicalCore hX hno ((hc.union hDc).mono fun x hx ↦ by
      by_cases hxD : x ∈ D
      · exact Or.inr hxD
      · exact Or.inl ⟨hx, hxD⟩)
  have hKnontriv : K_T.Nontrivial := by
    by_contra hs
    have hKc : K_T.Countable := (Set.not_nontrivial_iff.mp hs).countable
    refine hKunc ((hKc.image Subtype.val).mono ?_)
    intro x ⟨hxK, hxD⟩
    exact ⟨⟨x, hxD⟩, hxK, rfl⟩
  obtain ⟨α, hαlt, hKQ, hKnotQ1⟩ :=
    exists_first_splitting_ordinal hTdSpace x₀ hKnontriv
  have hαge1 : 1 ≤ α := by
    by_contra hlt
    have h0 : α = 0 := by
      have hle : α ≤ 0 := Order.lt_add_one_iff.mp (by simpa using not_le.mp hlt)
      exact le_antisymm hle zero_le
    rw [h0, zero_add] at hKnotQ1
    exact hKnotQ1 (canonicalCore_subset_transfiniteQuasicomponent_one hX hno hDc x₀ hx₀)
  set Q := transfiniteQuasicomponent x₀ α
  have hQc : IsClosed Q := isClosed_transfiniteQuasicomponent x₀ α
  have hQ1eq : transfiniteQuasicomponent x₀ (α + 1) = quasicomponentIn Q x₀ :=
    transfiniteQuasicomponent_add_one x₀ α
  obtain ⟨y, hyK, hynot⟩ := Set.not_subset.mp (hQ1eq ▸ hKnotQ1)
  have hyQ : y ∈ Q := hKQ hyK
  have hx₀Q : x₀ ∈ Q := hKQ hx₀
  have hsplit : ∃ P : Set Q, IsClopen P ∧ (⟨x₀, hx₀Q⟩ : Q) ∈ P ∧ (⟨y, hyQ⟩ : Q) ∉ P := by
    by_contra hall
    push Not at hall
    exact hynot ⟨hyQ, fun P hPcl ⟨_, hxP⟩ hyQ' ↦ hall P hPcl hxP⟩
  obtain ⟨P, hPcl, hxP, hyP⟩ := hsplit
  let A : Set (Dᶜ : Set X) := Subtype.val '' P
  let B : Set (Dᶜ : Set X) := Subtype.val '' Pᶜ
  have hAc : IsClosed A := hQc.isClosedMap_subtypeVal P hPcl.isClosed
  have hBc : IsClosed B := hQc.isClosedMap_subtypeVal Pᶜ hPcl.compl.isClosed
  have hAB : Disjoint A B := by
    rw [disjoint_left]
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hEq⟩
    exact hb ((Subtype.ext hEq) ▸ ha)
  have hQeq : A ∪ B = Q := by
    rw [← image_union, union_compl_self, image_univ, Subtype.range_coe]
  let : NormalSpace (Dᶜ : Set X) := inferInstance
  obtain ⟨W_A, W_B, hWAo, hWBo, hAWA, hBWB, hdisjCl⟩ := normal_separation_closure hAc hBc hAB
  refine ⟨α, hαlt, hαge1, hKQ, hKnotQ1,
    Subtype.val ⁻¹' closure W_A, Subtype.val ⁻¹' closure W_B,
    isClosed_closure.preimage continuous_subtypeVal,
    isClosed_closure.preimage continuous_subtypeVal,
    hdisjCl.preimage Subtype.val, ?_⟩
  intro hsep
  obtain ⟨C, hCc, hCQ, _, Pext, hPextCl, hAP, hBP⟩ :=
    exists_clopen_extension_of_separated_compl hQc hQeq hWAo hWBo hAWA hBWB hdisjCl hsep
  exact not_exists_countable_clopen_extension_canonicalCore hX hno hDc (A := A) (B := B) hKQ
    ⟨x₀, ⟨⟨x₀, hx₀Q⟩, hxP, rfl⟩, hx₀⟩ ⟨y, ⟨⟨y, hyQ⟩, hyP, rfl⟩, hyK⟩
    hCc hCQ hPextCl hAP hBP

/-- **Non-Rim-Countability of the Core Complement:**
under `hno`, for every countable dispersion set `D` of `X`, the `G_δ` complement
`(canonicalCore ∪ D)ᶜ` is **not** rim-countable. This refines
`exists_good_closedCountableCore_of_rimCountable`, which required rim-countability
of the entire space `X`. -/
theorem not_isRimCountable_compl_canonicalCore_union
    {D : Set X} (hDc : D.Countable) (hTd : IsTotallyDisconnected Dᶜ) :
    ¬IsRimCountable (((canonicalCore hX hno ∪ D)ᶜ : Set X)) := by
  intro hrim
  have hKne : (canonicalCore hX hno \ D).Nonempty := by
    by_contra hEmpty
    rw [Set.not_nonempty_iff_eq_empty] at hEmpty
    exact not_countable_canonicalCore hX hno (hDc.mono fun x hx ↦ by
      by_contra hxD
      have : x ∈ (∅ : Set X) := hEmpty ▸ ⟨hx, hxD⟩
      exact this)
  obtain ⟨x, hxK, hxD⟩ := hKne
  obtain ⟨α, _, _, hKQ, _, E, F, hEc, hFc, hEF, hnotsep⟩ :=
    exists_first_splitting_stage_not_countably_separable hX hno hDc hTd ⟨x, hxD⟩ hxK
  set Q := transfiniteQuasicomponent (⟨x, hxD⟩ : (Dᶜ : Set X)) α
  have hQsub : ∀ z : (Qᶜ : Set (Dᶜ : Set X)), z.val.val ∈ (canonicalCore hX hno ∪ D)ᶜ := by
    intro z hz
    rcases hz with hzK | hzD
    · exact z.property (hKQ hzK)
    · exact z.val.property hzD
  let f : (Qᶜ : Set (Dᶜ : Set X)) → ((canonicalCore hX hno ∪ D)ᶜ : Set X) :=
    fun z ↦ ⟨z.val.val, hQsub z⟩
  have hf_emb : Topology.IsEmbedding f := by
    refine ⟨⟨?_⟩, fun a b h ↦ Subtype.ext (Subtype.ext
      (congrArg (Subtype.val : ((canonicalCore hX hno ∪ D)ᶜ : Set X) → X) h))⟩
    simp only [instTopologicalSpaceSubtype, induced_compose]
    rfl
  have hrimQ : IsRimCountable (Qᶜ : Set (Dᶜ : Set X)) := isRimCountable_of_isEmbedding hrim hf_emb
  exact hnotsep (exists_countable_separator_of_isRimCountable hrimQ hEc hFc hEF)

/-- **Corollary:** under `hno`, the open complement `(canonicalCore hX hno)ᶜ` itself
cannot be rim-countable. -/
theorem not_isRimCountable_compl_canonicalCore :
    ¬IsRimCountable (((canonicalCore hX hno)ᶜ : Set X)) := by
  intro hrim
  obtain ⟨D, hDc, hTd⟩ :=
    exists_countable_dispersion_set_of_polishSpace_biconnected (X := X)
  let g : ((canonicalCore hX hno ∪ D)ᶜ : Set X) → ((canonicalCore hX hno)ᶜ : Set X) :=
    fun z ↦ ⟨z.val, fun h ↦ z.property (Or.inl h)⟩
  have hg_emb : Topology.IsEmbedding g := by
    refine ⟨⟨?_⟩, fun a b h ↦ Subtype.ext
      (congrArg (Subtype.val : ((canonicalCore hX hno)ᶜ : Set X) → X) h)⟩
    simp only [instTopologicalSpaceSubtype, induced_compose]
    rfl
  have hsub : IsRimCountable (((canonicalCore hX hno ∪ D)ᶜ : Set X)) :=
    isRimCountable_of_isEmbedding hrim hg_emb
  exact not_isRimCountable_compl_canonicalCore_union hX hno hDc hTd hsub

/-- **Stage 1 → 2 Infinitely-Many-Layers Obstruction:**
represent `Q₁ = transfiniteQuasicomponent x₀ 1` as `⋂ n, H n` for an antitone sequence
of clopens `H n` of `Dᶜ` with `H 0 = univ`, and define the clopen layers
`L n := H n \ H (n + 1)`. If `Q₁` splits `canonicalCore \ D` (i.e., `canonicalCore \ D`
fails to survive Stage 2), then there exist disjoint closed sets `E, F` of `Dᶜ`
(thickened neighborhoods of the split sides of `Q₁`) such that for **every** `N : ℕ`,
there is some `n ≥ N` whose layer `L n` admits **no** countable separator between
`E ∩ L n` and `F ∩ L n`. -/
theorem exists_infinitely_many_layers_not_countably_separable
    {D : Set X} (hDc : D.Countable)
    (x₀ : (Dᶜ : Set X)) (hx₀ : x₀.val ∈ canonicalCore hX hno)
    {H : ℕ → Set (Dᶜ : Set X)} (hH0 : H 0 = Set.univ) (hHanti : Antitone H)
    (hHcl : ∀ n, IsClopen (H n)) (hHiInter : (⋂ n, H n) = transfiniteQuasicomponent x₀ 1)
    (hsplit2 : ¬((Subtype.val ⁻¹' canonicalCore hX hno : Set (Dᶜ : Set X)) ⊆
      transfiniteQuasicomponent x₀ 2)) :
    ∃ E F : Set (Dᶜ : Set X), IsClosed E ∧ IsClosed F ∧ Disjoint E F ∧
      ∀ N : ℕ, ∃ n ≥ N,
        ¬IsCountablySeparated (Subtype.val ⁻¹' E : Set (H n \ H (n + 1) : Set (Dᶜ : Set X)))
          (Subtype.val ⁻¹' F : Set (H n \ H (n + 1) : Set (Dᶜ : Set X))) := by
  classical
  set Q₁ := transfiniteQuasicomponent x₀ 1
  have hQc : IsClosed Q₁ := isClosed_transfiniteQuasicomponent x₀ 1
  have hKQ1 : (Subtype.val ⁻¹' canonicalCore hX hno : Set (Dᶜ : Set X)) ⊆ Q₁ :=
    canonicalCore_subset_transfiniteQuasicomponent_one hX hno hDc x₀ hx₀
  have hQ2eq : transfiniteQuasicomponent x₀ 2 = quasicomponentIn Q₁ x₀ := by
    have h2 : (2 : Ordinal) = 1 + 1 := by norm_num
    rw [h2, transfiniteQuasicomponent_add_one]
  obtain ⟨y, hyK, hynot⟩ := Set.not_subset.mp (hQ2eq ▸ hsplit2)
  have hx₀Q : x₀ ∈ Q₁ := hKQ1 hx₀
  have hyQ : y ∈ Q₁ := hKQ1 hyK
  have hsplit : ∃ P : Set Q₁, IsClopen P ∧ (⟨x₀, hx₀Q⟩ : Q₁) ∈ P ∧ (⟨y, hyQ⟩ : Q₁) ∉ P := by
    by_contra hall
    push Not at hall
    exact hynot ⟨hyQ, fun P hPcl ⟨_, hxP⟩ _ ↦ hall P hPcl hxP⟩
  obtain ⟨P, hPcl, hxP, hyP⟩ := hsplit
  let A : Set (Dᶜ : Set X) := Subtype.val '' P
  let B : Set (Dᶜ : Set X) := Subtype.val '' Pᶜ
  have hAc : IsClosed A := hQc.isClosedMap_subtypeVal P hPcl.isClosed
  have hBc : IsClosed B := hQc.isClosedMap_subtypeVal Pᶜ hPcl.compl.isClosed
  have hAB : Disjoint A B := by
    rw [disjoint_left]
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hEq⟩
    exact hb ((Subtype.ext hEq) ▸ ha)
  have hQeq : A ∪ B = Q₁ := by
    rw [← image_union, union_compl_self, image_univ, Subtype.range_coe]
  let : NormalSpace (Dᶜ : Set X) := inferInstance
  obtain ⟨W_A, W_B, hWAo, hWBo, hAWA, hBWB, hdisjCl⟩ := normal_separation_closure hAc hBc hAB
  refine ⟨closure W_A, closure W_B, isClosed_closure, isClosed_closure, hdisjCl, ?_⟩
  intro N
  by_contra hall
  push Not at hall
  choose G_lay H_lay hGo hHo hGH hEG hFH hCc using fun n : {n : ℕ // N ≤ n} ↦ hall n.val n.property
  let L (n : ℕ) : Set (Dᶜ : Set X) := H n \ H (n + 1)
  have hLo : ∀ n, IsOpen (L n) := fun n ↦ (hHcl n).isOpen.sdiff (hHcl (n + 1)).isClosed
  have hLdisj : ∀ m n, m ≠ n → Disjoint (L m) (L n) := by
    intro m n hne
    rw [disjoint_left]
    intro z hm hn
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact hm.2 (hHanti (Nat.succ_le_of_lt hlt) hn.1)
    · exact hn.2 (hHanti (Nat.succ_le_of_lt hgt) hm.1)
  have hHNcov : ∀ z ∈ H N, z ∈ Q₁ ∨ ∃ n : {n : ℕ // N ≤ n}, z ∈ L n.val := by
    intro z hzN
    by_cases hzQ : z ∈ Q₁
    · exact Or.inl hzQ
    · rw [← hHiInter, mem_iInter] at hzQ
      push Not at hzQ
      let k := Nat.find hzQ
      have hk_not : z ∉ H k := Nat.find_spec hzQ
      have hk_pos : 0 < k := Nat.pos_of_ne_zero fun h0 ↦ hk_not (h0 ▸ hH0.symm ▸ mem_univ z)
      have hk_gtN : N < k := lt_of_not_ge fun hle ↦ hk_not (hHanti hle hzN)
      have hkm : z ∈ H (k - 1) := by
        by_contra hnot
        exact Nat.find_min hzQ (Nat.sub_lt hk_pos Nat.one_pos) hnot
      have hsub_add : k - 1 + 1 = k := Nat.sub_add_cancel hk_pos
      exact Or.inr ⟨⟨k - 1, Nat.le_sub_one_of_lt hk_gtN⟩, hkm, hsub_add.symm ▸ hk_not⟩
  let C : Set (Dᶜ : Set X) := ⋃ n : {n : ℕ // N ≤ n}, Subtype.val '' (G_lay n ∪ H_lay n)ᶜ
  have hCc_tot : C.Countable := countable_iUnion fun n ↦ (hCc n).image _
  have hCQ : Disjoint C Q₁ := by
    rw [disjoint_left]
    intro z hzC hzQ
    obtain ⟨n, ⟨w, _, rfl⟩⟩ := mem_iUnion.mp hzC
    have hwH : w.val ∈ H (n.val + 1) := (mem_iInter.mp (hHiInter.symm ▸ hzQ)) (n.val + 1)
    exact w.property.2 hwH
  let P_amb : Set (Dᶜ : Set X) :=
    (H N)ᶜ ∪ (W_A ∩ H N) ∪ ⋃ n : {n : ℕ // N ≤ n}, Subtype.val '' G_lay n
  let R_amb : Set (Dᶜ : Set X) :=
    (W_B ∩ H N) ∪ ⋃ n : {n : ℕ // N ≤ n}, Subtype.val '' H_lay n
  have hPo : IsOpen P_amb :=
    ((hHcl N).isClosed.isOpen_compl.union (hWAo.inter (hHcl N).isOpen)).union
      (isOpen_iUnion fun n ↦ (hLo n.val).isOpenMap_subtypeVal _ (hGo n))
  have hRo : IsOpen R_amb :=
    (hWBo.inter (hHcl N).isOpen).union
      (isOpen_iUnion fun n ↦ (hLo n.val).isOpenMap_subtypeVal _ (hHo n))
  have hPR : Disjoint P_amb R_amb := by
    rw [disjoint_left]
    rintro z ((hznotN | ⟨hzWA, _⟩) | hzG) (⟨hzWB, hzN⟩ | hzH)
    · exact hznotN hzN
    · obtain ⟨n, ⟨w, _, rfl⟩⟩ := mem_iUnion.mp hzH
      exact hznotN (hHanti n.property w.property.1)
    · exact Set.disjoint_left.mp hdisjCl (subset_closure hzWA) (subset_closure hzWB)
    · obtain ⟨n, ⟨w, hwH, rfl⟩⟩ := mem_iUnion.mp hzH
      exact Set.disjoint_left.mp (hGH n) (hEG n (subset_closure hzWA)) hwH
    · obtain ⟨n, ⟨w, hwG, rfl⟩⟩ := mem_iUnion.mp hzG
      exact Set.disjoint_left.mp (hGH n) hwG (hFH n (subset_closure hzWB))
    · obtain ⟨m, ⟨w₁, hw₁G, rfl⟩⟩ := mem_iUnion.mp hzG
      obtain ⟨n, ⟨w₂, hw₂H, hEq⟩⟩ := mem_iUnion.mp hzH
      have hmn : m = n := by
        by_contra hne
        exact Set.disjoint_left.mp (hLdisj m.val n.val (Subtype.coe_ne_coe.mpr hne))
          w₁.property (hEq ▸ w₂.property)
      subst hmn
      exact Set.disjoint_left.mp (hGH m) hw₁G ((Subtype.ext hEq) ▸ hw₂H)
  have hcov : Cᶜ ⊆ P_amb ∪ R_amb := by
    intro z hzC
    by_cases hzN : z ∈ H N
    · rcases hHNcov z hzN with hzQ | ⟨n, hzL⟩
      · rcases (hQeq.symm ▸ hzQ) with hzA | hzB
        · exact Or.inl (Or.inl (Or.inr ⟨hAWA hzA, hzN⟩))
        · exact Or.inr (Or.inl ⟨hBWB hzB, hzN⟩)
      · have hzGH : (⟨z, hzL⟩ : L n.val) ∈ G_lay n ∪ H_lay n := by
          by_contra hnot
          exact hzC (mem_iUnion.mpr ⟨n, ⟨⟨z, hzL⟩, hnot, rfl⟩⟩)
        rcases hzGH with hzG | hzH
        · exact Or.inl (Or.inr (mem_iUnion.mpr ⟨n, ⟨⟨z, hzL⟩, hzG, rfl⟩⟩))
        · exact Or.inr (Or.inr (mem_iUnion.mpr ⟨n, ⟨⟨z, hzL⟩, hzH, rfl⟩⟩))
    · exact Or.inl (Or.inl (Or.inl hzN))
  let Pext : Set (Cᶜ : Set (Dᶜ : Set X)) := Subtype.val ⁻¹' P_amb
  have hPext_compl : Pextᶜ = Subtype.val ⁻¹' R_amb := by
    ext ⟨z, hzC⟩
    constructor
    · intro hzP
      exact (hcov hzC).resolve_left hzP
    · intro hzR hzP
      exact Set.disjoint_left.mp hPR hzP hzR
  have hPextCl : IsClopen Pext := by
    refine ⟨?_, hPo.preimage continuous_subtypeVal⟩
    rw [← isOpen_compl_iff, hPext_compl]
    exact hRo.preimage continuous_subtypeVal
  have hAP : A ⊆ Subtype.val '' Pext := by
    intro z hzA
    have hzQ : z ∈ Q₁ := hQeq ▸ Or.inl hzA
    have hzC : z ∈ Cᶜ := Set.disjoint_right.mp hCQ hzQ
    have hzN : z ∈ H N := (mem_iInter.mp (hHiInter.symm ▸ hzQ)) N
    exact ⟨⟨z, hzC⟩, Or.inl (Or.inr ⟨hAWA hzA, hzN⟩), rfl⟩
  have hBP : B ⊆ Subtype.val '' Pextᶜ := by
    intro z hzB
    have hzQ : z ∈ Q₁ := hQeq ▸ Or.inr hzB
    have hzC : z ∈ Cᶜ := Set.disjoint_right.mp hCQ hzQ
    have hzN : z ∈ H N := (mem_iInter.mp (hHiInter.symm ▸ hzQ)) N
    refine ⟨⟨z, hzC⟩, ?_, rfl⟩
    rw [hPext_compl]
    exact Or.inl ⟨hBWB hzB, hzN⟩
  exact not_exists_countable_clopen_extension_canonicalCore hX hno hDc (A := A) (B := B) hKQ1
    ⟨x₀, ⟨⟨x₀, hx₀Q⟩, hxP, rfl⟩, hx₀⟩ ⟨y, ⟨⟨y, hyQ⟩, hyP, rfl⟩, hyK⟩
    hCc_tot hCQ hPextCl hAP hBP

end CanonicalCoreDescent

end TopologyByExample.Conj5QuasicomponentDescent
