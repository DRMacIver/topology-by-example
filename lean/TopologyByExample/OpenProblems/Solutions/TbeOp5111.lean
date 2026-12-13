/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# TBE-OP-5111: a $T_0$, strongly 2-homogeneous, non-CDH, non-groupable, non-compact-open space

We prove
`FrontierMined.HomeomorphismGroupsRowMUA4x098NotCompactOpenHomeoGroupAndStrongly2HomogenH9D875C`.
The witness `CoIdealGrid` is `ℕ × ℕ` endowed with the co-ideal topology for the ideal `InIdeal` of
subsets meeting only finitely many columns `{i} × ℕ` infinitely often:

* It is $T_1$ (hence $T_0$) and hyperconnected (non-Hausdorff), so it cannot admit a topological
  group structure (`HomeoGroups.t0_admitsGroup_t2`).
* It is countable and non-discrete, so it is not countable dense homogeneous
  (`HomeoGroups.countable_not_discrete_not_cdh`).
* Every finite permutation (in particular every transposition) preserves `InIdeal`, hence is an
  autohomeomorphism; composing two transpositions gives strong 2-homogeneity.
* Every infinite subset contains an infinite subset in `InIdeal` (either an infinite column slice
  or the whole set when every column slice is finite), so every compact subset is finite. Using a
  3-cycle of points, inversion is discontinuous at the identity in the compact-open topology.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5111

open Set Filter Topology TopologicalSpace Function
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined

/-- Carrier `ℕ × ℕ` for the co-ideal grid topology. -/
structure CoIdealGrid : Type where
  /-- First (column) coordinate. -/
  fst : ℕ
  /-- Second (row) coordinate. -/
  snd : ℕ
  deriving DecidableEq

namespace CoIdealGrid

/-- The column-slice ideal: sets meeting only finitely many columns infinitely often. -/
def InIdeal (A : Set CoIdealGrid) : Prop :=
  {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ A}.Infinite}.Finite

private theorem inIdeal_empty : InIdeal (∅ : Set CoIdealGrid) := by
  simp [InIdeal]

private theorem inIdeal_subset {A B : Set CoIdealGrid} (hAB : A ⊆ B) (hB : InIdeal B) :
    InIdeal A :=
  hB.subset fun _ hi ↦ hi.mono fun _ hj ↦ hAB hj

private theorem inIdeal_union {A B : Set CoIdealGrid} (hA : InIdeal A) (hB : InIdeal B) :
    InIdeal (A ∪ B) := by
  have heq : {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ A ∪ B}.Infinite} =
      {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ A}.Infinite} ∪
      {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ B}.Infinite} := by
    ext i
    simp only [mem_ofPred_eq, mem_union]
    exact Set.infinite_union (s := {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ A})
      (t := {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ B})
  change {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ A ∪ B}.Infinite}.Finite
  rw [heq]
  exact hA.union hB

private theorem inIdeal_of_finite {A : Set CoIdealGrid} (hA : A.Finite) : InIdeal A := by
  have hemp : {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ A}.Infinite} = ∅ := by
    ext i
    simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, Set.not_infinite]
    exact hA.preimage (fun a _ b _ hab ↦ (CoIdealGrid.mk.inj hab).2)
  change {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ A}.Infinite}.Finite
  rw [hemp]
  exact finite_empty

private theorem not_inIdeal_univ : ¬InIdeal (univ : Set CoIdealGrid) := by
  intro h
  have heq : {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ (univ : Set CoIdealGrid)}.Infinite} =
      univ := by
    ext i
    simp only [mem_ofPred_eq, mem_univ, iff_true]
    exact Set.infinite_univ
  rw [InIdeal, heq] at h
  exact Set.infinite_univ h

private theorem inIdeal_iUnion_finite {ι : Type*} [Finite ι] {f : ι → Set CoIdealGrid}
    (hf : ∀ i, InIdeal (f i)) : InIdeal (⋃ i, f i) := by
  classical
  have : Fintype ι := Fintype.ofFinite ι
  have hsub : (⋃ i, f i) = ⋃ i ∈ (Finset.univ : Finset ι), f i := by simp
  rw [hsub]
  induction (Finset.univ : Finset ι) using Finset.induction_on with
  | empty => simp [inIdeal_empty]
  | insert a s _ ih =>
    rw [Finset.set_biUnion_insert]
    exact inIdeal_union (hf a) ih

/-- The co-ideal topology on `CoIdealGrid`. -/
instance : TopologicalSpace CoIdealGrid where
  IsOpen U := U = ∅ ∨ InIdeal Uᶜ
  isOpen_univ := Or.inr (by simpa using inIdeal_empty)
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hU
    · exact Or.inl (empty_inter V)
    · rcases hV with rfl | hV
      · exact Or.inl (inter_empty U)
      · exact Or.inr (by rw [compl_inter]; exact inIdeal_union hU hV)
  isOpen_sUnion S hS := by
    by_cases hemp : ⋃₀ S = ∅
    · exact Or.inl hemp
    · obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.1 hemp
      obtain ⟨U, hUS, hxU⟩ := mem_sUnion.1 hx
      have hUne : U ≠ ∅ := Set.ne_empty_iff_nonempty.2 ⟨x, hxU⟩
      have hUc : InIdeal Uᶜ := (hS U hUS).resolve_left hUne
      exact Or.inr (inIdeal_subset (compl_subset_compl.2 (subset_sUnion_of_mem hUS)) hUc)

instance : T1Space CoIdealGrid where
  t1 x := by
    rw [← isOpen_compl_iff]
    exact Or.inr (by simpa using inIdeal_of_finite (finite_singleton x))

instance : Countable CoIdealGrid := by
  let e : CoIdealGrid ≃ ℕ × ℕ :=
    { toFun := fun p ↦ (p.fst, p.snd)
      invFun := fun p ↦ ⟨p.1, p.2⟩
      left_inv := fun ⟨_, _⟩ ↦ rfl
      right_inv := fun ⟨_, _⟩ ↦ rfl }
  exact Countable.of_equiv (ℕ × ℕ) e.symm

/-- `CoIdealGrid` is not Hausdorff, hence does not admit a topological group structure. -/
theorem not_admitsGroup : ¬AdmitsTopologicalGroupStructure CoIdealGrid := by
  intro hadm
  have ht2 : T2Space CoIdealGrid := HomeoGroups.t0_admitsGroup_t2
  obtain ⟨U, V, hUo, hVo, h0U, h1V, hdisj⟩ :=
    t2_separation (x := (⟨0, 0⟩ : CoIdealGrid)) (y := (⟨0, 1⟩ : CoIdealGrid)) (by decide)
  have hUc : InIdeal Uᶜ := hUo.resolve_left (Set.ne_empty_iff_nonempty.2 ⟨_, h0U⟩)
  have hVc : InIdeal Vᶜ := hVo.resolve_left (Set.ne_empty_iff_nonempty.2 ⟨_, h1V⟩)
  have hcompl : (U ∩ V)ᶜ = univ := by rw [hdisj.inter_eq, compl_empty]
  have huniv : InIdeal (univ : Set CoIdealGrid) := by
    rw [← hcompl, compl_inter]
    exact inIdeal_union hUc hVc
  exact not_inIdeal_univ huniv

/-- `CoIdealGrid` is not discrete. -/
theorem not_discrete : ¬DiscreteTopology CoIdealGrid := by
  intro hdisc
  have hopen : IsOpen ({⟨0, 0⟩} : Set CoIdealGrid) := isOpen_discrete _
  have hUc : InIdeal ({⟨0, 0⟩}ᶜ : Set CoIdealGrid) :=
    hopen.resolve_left (Set.ne_empty_iff_nonempty.2 (Set.singleton_nonempty _))
  have huniv : InIdeal (univ : Set CoIdealGrid) := by
    have : (univ : Set CoIdealGrid) = {⟨0, 0⟩} ∪ ({⟨0, 0⟩}ᶜ) := (union_compl_self _).symm
    rw [this]
    exact inIdeal_union (inIdeal_of_finite (finite_singleton _)) hUc
  exact not_inIdeal_univ huniv

/-- `CoIdealGrid` is not countable dense homogeneous. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace CoIdealGrid :=
  HomeoGroups.countable_not_discrete_not_cdh not_discrete

private theorem inIdeal_preimage_swap (a b : CoIdealGrid) {A : Set CoIdealGrid}
    (hA : InIdeal A) : InIdeal (Equiv.swap a b ⁻¹' A) := by
  have hsub : Equiv.swap a b ⁻¹' A ⊆ A ∪ ({a, b} : Set CoIdealGrid) := by
    intro x hx
    by_cases hxa : x = a
    · exact Or.inr (Or.inl hxa)
    · by_cases hxb : x = b
      · exact Or.inr (Or.inr hxb)
      · left
        have heq : Equiv.swap a b x = x := Equiv.swap_apply_of_ne_of_ne hxa hxb
        simpa [mem_preimage, heq] using hx
  exact inIdeal_subset hsub (inIdeal_union hA (inIdeal_of_finite ((finite_singleton b).insert a)))

/-- Swapping any two points is an autohomeomorphism of `CoIdealGrid`. -/
def swapHomeo (a b : CoIdealGrid) : CoIdealGrid ≃ₜ CoIdealGrid where
  toEquiv := Equiv.swap a b
  continuous_toFun := by
    rw [continuous_def]
    intro U hU
    rcases hU with rfl | hUc
    · exact Or.inl rfl
    · exact Or.inr (by simpa [preimage_compl] using inIdeal_preimage_swap a b hUc)
  continuous_invFun := by
    rw [continuous_def]
    intro U hU
    rcases hU with rfl | hUc
    · exact Or.inl rfl
    · exact Or.inr (by simpa [preimage_compl] using inIdeal_preimage_swap a b hUc)

/-- `CoIdealGrid` is strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneous : StronglyTwoHomogeneousSpace CoIdealGrid := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  let h₁ : CoIdealGrid ≃ₜ CoIdealGrid := swapHomeo x₁ y₁
  let h₂ : CoIdealGrid ≃ₜ CoIdealGrid := swapHomeo (h₁ x₂) y₂
  have h₁x₁ : h₁ x₁ = y₁ := Equiv.swap_apply_left x₁ y₁
  have h₁x₂_ne : h₁ x₂ ≠ y₁ := fun heq ↦ hx (h₁.injective (h₁x₁.trans heq.symm))
  refine ⟨h₁.trans h₂, ?_, ?_⟩
  · change Equiv.swap (h₁ x₂) y₂ (h₁ x₁) = y₁
    rw [h₁x₁]
    exact Equiv.swap_apply_of_ne_of_ne h₁x₂_ne.symm hy
  · exact Equiv.swap_apply_left (h₁ x₂) y₂

private theorem exists_infinite_inIdeal_subset {K : Set CoIdealGrid} (hK : K.Infinite) :
    ∃ A ⊆ K, A.Infinite ∧ InIdeal A := by
  by_cases hcol : ∃ i : ℕ, {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ K}.Infinite
  · obtain ⟨i, hi⟩ := hcol
    let A : Set CoIdealGrid := K ∩ {p | p.fst = i}
    refine ⟨A, inter_subset_left, ?_, ?_⟩
    · refine (hi.image (f := fun j ↦ (⟨i, j⟩ : CoIdealGrid))
        (fun a _ b _ hab ↦ (CoIdealGrid.mk.inj hab).2)).mono ?_
      rintro _ ⟨j, hj, rfl⟩
      exact ⟨hj, rfl⟩
    · refine (finite_singleton i).subset fun i' hi' ↦ ?_
      by_contra hne
      have hemp : {j : ℕ | (⟨i', j⟩ : CoIdealGrid) ∈ A} = ∅ := by
        ext j
        simp only [A, mem_ofPred_eq, mem_inter_iff, mem_empty_iff_false, iff_false]
        rintro ⟨_, h1⟩
        exact hne h1
      exact Set.not_infinite.2 (hemp ▸ finite_empty) hi'
  · push Not at hcol
    refine ⟨K, Subset.rfl, hK, ?_⟩
    have hemp : {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ K}.Infinite} = ∅ := by
      ext i
      simp [hcol i]
    change {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ K}.Infinite}.Finite
    rw [hemp]
    exact finite_empty

/-- Every compact subset of `CoIdealGrid` is finite. -/
theorem finite_of_isCompact {K : Set CoIdealGrid} (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  obtain ⟨A, hAK, hAinf, hAid⟩ := exists_infinite_inIdeal_subset hinf
  let U : Option A → Set CoIdealGrid := fun o ↦
    match o with
    | none => Aᶜ
    | some a => (A \ {a.val})ᶜ
  have hUo : ∀ o, IsOpen (U o) := fun o ↦ by
    cases o with
    | none => exact Or.inr (by simpa [U] using hAid)
    | some a =>
      exact Or.inr (by simpa [U] using inIdeal_subset sdiff_subset hAid)
  have hcov : K ⊆ ⋃ o : Option A, U o := fun x _ ↦ by
    by_cases hxA : x ∈ A
    · exact mem_iUnion.2 ⟨some ⟨x, hxA⟩, by simp [U]⟩
    · exact mem_iUnion.2 ⟨none, hxA⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo hcov
  let F : Set CoIdealGrid := {x : CoIdealGrid | ∃ b : A, some b ∈ t ∧ b.val = x}
  have hFfin : F.Finite := by
    have hsub : F ⊆ (fun o : Option A ↦ match o with | none => ⟨0, 0⟩ | some b => b.val) ''
        (t : Set (Option A)) := by
      rintro x ⟨b, hb, rfl⟩
      exact ⟨some b, hb, rfl⟩
    exact (t.finite_toSet.image _).subset hsub
  obtain ⟨a, haA, haF⟩ := (hAinf.sdiff hFfin).nonempty
  obtain ⟨o, hot, hao⟩ := mem_iUnion₂.1 (ht (hAK haA))
  cases o with
  | none => exact hao haA
  | some b =>
    have hab : a = b.val := by
      by_contra hne
      exact hao ⟨haA, hne⟩
    exact haF ⟨b, hot, hab.symm⟩

/-- Inversion is discontinuous in the compact-open topology on `Homeo(CoIdealGrid)`. -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup CoIdealGrid := by
  intro hco
  let : TopologicalSpace (CoIdealGrid ≃ₜ CoIdealGrid) := compactOpenHomeoTopology CoIdealGrid
  let p0 : CoIdealGrid := ⟨0, 0⟩
  let col0Pos : Set CoIdealGrid := range fun n : ℕ ↦ (⟨0, n + 1⟩ : CoIdealGrid)
  let U0 : Set CoIdealGrid := col0Posᶜ
  have hcol0_inf : col0Pos.Infinite :=
    Set.infinite_range_of_injective fun a b hab ↦ by
      have := (CoIdealGrid.mk.inj hab).2
      omega
  have hcol0_id : InIdeal col0Pos := by
    refine (finite_singleton (0 : ℕ)).subset fun i hi ↦ ?_
    by_contra hne
    have hemp : {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ col0Pos} = ∅ := by
      ext j
      simp only [col0Pos, mem_ofPred_eq, mem_range, mem_empty_iff_false, iff_false]
      rintro ⟨n, hn⟩
      exact hne (CoIdealGrid.mk.inj hn).1.symm
    exact Set.not_infinite.2 (hemp ▸ finite_empty) hi
  have hU0o : IsOpen U0 := Or.inr (by simpa [U0] using hcol0_id)
  let W : Set (CoIdealGrid ≃ₜ CoIdealGrid) :=
    (fun h : CoIdealGrid ≃ₜ CoIdealGrid ↦ h.symm) ⁻¹'
      (Homeomorph.toContinuousMap ⁻¹'
        {f : C(CoIdealGrid, CoIdealGrid) | MapsTo f {p0} U0})
  have hWo : IsOpen W :=
    ((ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hU0o).preimage
      continuous_induced_dom).preimage hco.continuous_symm
  have hreflW : Homeomorph.refl CoIdealGrid ∈ W := by
    simp only [W, mem_preimage, mem_ofPred_eq, MapsTo, mem_singleton_iff,
      Homeomorph.coe_toContinuousMap, forall_eq, U0, mem_compl_iff, col0Pos, mem_range]
    rintro ⟨n, hn⟩
    have := (CoIdealGrid.mk.inj hn).2
    omega
  rw [isOpen_induced_iff] at hWo
  obtain ⟨V, hVo, hVW⟩ := hWo
  have hreflV : (Homeomorph.refl CoIdealGrid).toContinuousMap ∈ V := by
    rw [← hVW] at hreflW; exact hreflW
  rw [ContinuousMap.compactOpen_eq] at hVo
  have hbasis := isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K : Set CoIdealGrid) (U : Set CoIdealGrid) ↦
      {f : C(CoIdealGrid, CoIdealGrid) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨S, ⟨hSfin, hSsub⟩, rfl⟩, hreflS, hSV⟩ := hbasis.isOpen_iff.1 hVo _ hreflV
  have hKU : ∀ s : S, ∃ K U : Set CoIdealGrid, IsCompact K ∧ IsOpen U ∧
      s.val = {f : C(CoIdealGrid, CoIdealGrid) | MapsTo f K U} := fun s ↦ by
    obtain ⟨K, hKc, U, hUo, hse⟩ := hSsub s.property
    exact ⟨K, U, hKc, hUo, hse.symm⟩
  choose Kf Uf hKf hUf hs_eq using hKU
  have : Finite S := hSfin.to_subtype
  have hKf_fin : ∀ s : S, (Kf s).Finite := fun s ↦ finite_of_isCompact (hKf s)
  let F : Set CoIdealGrid := ⋃ s : S, Kf s
  let B : Set CoIdealGrid := ⋃ s : S, if Uf s = ∅ then (∅ : Set CoIdealGrid) else (Uf s)ᶜ
  have hFfin : F.Finite := finite_iUnion hKf_fin
  have hBid : InIdeal B := inIdeal_iUnion_finite fun s ↦ by
    by_cases hUe : Uf s = ∅
    · simp [hUe, inIdeal_empty]
    · simp only [hUe, ↓reduceIte]
      exact (hUf s).resolve_left hUe
  obtain ⟨y, hycol, hyF⟩ := (hcol0_inf.sdiff hFfin).nonempty
  have hy0 : y ≠ p0 := by
    obtain ⟨n, rfl⟩ := hycol
    intro h
    have := (CoIdealGrid.mk.inj h).2
    omega
  have hbad_id : InIdeal (B ∪ F ∪ {p0, y}) :=
    inIdeal_union (inIdeal_union hBid (inIdeal_of_finite hFfin))
      (inIdeal_of_finite ((finite_singleton y).insert p0))
  obtain ⟨z, hz⟩ : ∃ z : CoIdealGrid, z ∉ B ∪ F ∪ {p0, y} := by
    by_contra hall
    push Not at hall
    exact not_inIdeal_univ (eq_univ_iff_forall.2 hall ▸ hbad_id)
  have hzB : z ∉ B := fun h ↦ hz (Or.inl (Or.inl h))
  have hzF : z ∉ F := fun h ↦ hz (Or.inl (Or.inr h))
  have hz0 : z ≠ p0 := fun h ↦ hz (Or.inr (Or.inl h))
  have hzy : z ≠ y := fun h ↦ hz (Or.inr (Or.inr h))
  let h : CoIdealGrid ≃ₜ CoIdealGrid := (swapHomeo y z).trans (swapHomeo p0 z)
  have h_p0 : h p0 = z := by
    change Equiv.swap p0 z (Equiv.swap y z p0) = z
    rw [Equiv.swap_apply_of_ne_of_ne hy0.symm hz0.symm, Equiv.swap_apply_left]
  have h_y : h y = p0 := by
    change Equiv.swap p0 z (Equiv.swap y z y) = p0
    rw [Equiv.swap_apply_left, Equiv.swap_apply_right]
  have h_fix : ∀ x : CoIdealGrid, x ≠ p0 → x ≠ y → x ≠ z → h x = x := fun x hx0 hxy hxz ↦ by
    change Equiv.swap p0 z (Equiv.swap y z x) = x
    rw [Equiv.swap_apply_of_ne_of_ne hxy hxz, Equiv.swap_apply_of_ne_of_ne hx0 hxz]
  have hhS : h.toContinuousMap ∈ ⋂₀ S := by
    intro s hs
    let s' : S := ⟨s, hs⟩
    have hhrefl : (Homeomorph.refl CoIdealGrid).toContinuousMap ∈ s'.val := hreflS s hs
    change h.toContinuousMap ∈ s'.val
    rw [hs_eq s'] at hhrefl ⊢
    intro x hxK
    have hxF : x ∈ F := mem_iUnion.2 ⟨s', hxK⟩
    have hxy : x ≠ y := fun heq ↦ hyF (heq ▸ hxF)
    have hxz : x ≠ z := fun heq ↦ hzF (heq ▸ hxF)
    by_cases hx0 : x = p0
    · subst hx0
      change h p0 ∈ Uf s'
      rw [h_p0]
      have hU_ne : Uf s' ≠ ∅ := by
        intro hemp
        have := hhrefl hxK
        simp [hemp] at this
      by_contra hzU
      exact hzB (mem_iUnion.2 ⟨s', by simp [hU_ne, hzU]⟩)
    · change h x ∈ Uf s'
      rw [h_fix x hx0 hxy hxz]
      exact hhrefl hxK
  have hhW : h ∈ W := by
    rw [← hVW]
    exact hSV hhS
  have hsymm : h.symm p0 ∈ U0 := hhW rfl
  have hsymm_eq : h.symm p0 = y := by
    rw [Homeomorph.symm_apply_eq]
    exact h_y.symm
  rw [hsymm_eq] at hsymm
  exact hsymm hycol

end CoIdealGrid

/-- TBE-OP-5111 holds: `CoIdealGrid` is a $T_0$, strongly 2-homogeneous space that is not countable
dense homogeneous, does not admit a topological group structure, and does not have a compact-open
topological homeomorphism group. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x098NotCompactOpenHomeoGroupAndStrongly2HomogenH9D875C :=
  ⟨CoIdealGrid, inferInstance,
    CoIdealGrid.not_admitsGroup,
    CoIdealGrid.not_compactOpenHomeoGroup,
    CoIdealGrid.not_cdh,
    CoIdealGrid.stronglyTwoHomogeneous,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5111
