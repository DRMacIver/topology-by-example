/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.Consolidated.OcaTrivial
public import TopologyByExample.Theorems.Consolidated.OcaTrivialPart02

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.OcaTrivial`

Consolidated from 2 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: OcaTrivial/Stone.lean
section _Consolidated_001

/-!
# Stone duality between autohomeomorphisms of `ℕ*` and automorphisms of `P(ℕ)/Fin`

For `S ⊆ ℕ` let `star S` be the set of free ultrafilters containing `S`. We prove the standard
facts of Stone duality needed to pass from an autohomeomorphism `h` of the remainder
`ℕ* = βℕ \ ℕ` to an automorphism of `P(ℕ)/Fin`:

* `star S` is clopen, and every clopen subset of `ℕ*` is of this form (`ℕ*` is compact, being
  closed in the space of ultrafilters on `ℕ`);
* `star S = star T` if and only if `S` and `T` differ by a finite set.

Hence `phiOf h S`, a set `T` with `star T = h ⁻¹' star S`, lifts an automorphism of `P(ℕ)/Fin`
(`liftedAut_phiOf`). Finally (`isTrivial_of_addMap`), if `phiOf h` has a completely additive
lifting by finite sets, then `h` is trivial, by `exists_perm_of_addMap`.

These are standard facts (our own write-up, not claimed as new), used as the bridge between
`ℕ*` and `P(ℕ)/Fin` in B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms between
reduced products*, arXiv:2307.06731 (preprint), and I. Farah, *Biba's trick, with
applications*, arXiv:2412.09716 (preprint).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open TopologyByExample.OpenProblems TopologyByExample.SetTheory

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-- The clopen set of free ultrafilters on `ℕ` containing `S`. -/
def star (S : Set ℕ) : Set BetaNatRemainder := {U | S ∈ U.val}

namespace Stone

/-- Membership in `star S`. -/
lemma mem_star {S : Set ℕ} {U : BetaNatRemainder} : U ∈ OcaTrivial.star S ↔ S ∈ U.val := Iff.rfl

/-- `star S` is clopen. -/
lemma isClopen_star (S : Set ℕ) : IsClopen (OcaTrivial.star S) :=
  ⟨(ultrafilter_isClosed_basic S).preimage continuous_subtypeVal,
    (ultrafilter_isOpen_basic S).preimage continuous_subtypeVal⟩

/-- `star` preserves intersections. -/
lemma star_inter (S T : Set ℕ) :
    OcaTrivial.star (S ∩ T) = OcaTrivial.star S ∩ OcaTrivial.star T := by
  ext U
  exact Filter.inter_mem_iff

/-- `star` preserves unions. -/
lemma star_union (S T : Set ℕ) :
    OcaTrivial.star (S ∪ T) = OcaTrivial.star S ∪ OcaTrivial.star T := by
  ext U
  exact Ultrafilter.union_mem_iff

/-- `star` preserves complements. -/
lemma star_compl (S : Set ℕ) : OcaTrivial.star Sᶜ = (OcaTrivial.star S)ᶜ := by
  ext U
  exact Ultrafilter.compl_mem_iff_notMem

/-- `star` preserves differences. -/
lemma star_diff (S T : Set ℕ) :
    OcaTrivial.star (S \ T) = OcaTrivial.star S \ OcaTrivial.star T := by
  rw [sdiff_eq, star_inter, star_compl, sdiff_eq]

/-- `star univ` is everything. -/
lemma star_univ : OcaTrivial.star univ = univ := by
  ext U
  simp only [mem_star, mem_univ, iff_true]
  exact Filter.univ_mem

/-- No free ultrafilter contains a finite set. -/
lemma star_eq_empty_of_finite {S : Set ℕ} (hS : S.Finite) : OcaTrivial.star S = ∅ := by
  ext U
  simp only [mem_star, mem_empty_iff_false, iff_false]
  intro hSU
  have hle : (U.val : Filter ℕ) ≤ cofinite := U.property
  have : Sᶜ ∈ U.val := hle (Filter.mem_cofinite.2 (by simpa using hS))
  exact Ultrafilter.compl_mem_iff_notMem.1 this hSU

/-- Every infinite set belongs to some free ultrafilter. -/
lemma exists_of_infinite {S : Set ℕ} (hS : S.Infinite) : ∃ U : BetaNatRemainder, S ∈ U.val := by
  have := hS.cofinite_inf_principal_neBot
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le (cofinite ⊓ 𝓟 S)
  exact ⟨⟨u, hu.trans inf_le_left⟩, hu (mem_inf_of_right (mem_principal_self S))⟩

/-- `star S` is empty exactly when `S` is finite. -/
lemma star_eq_empty_iff {S : Set ℕ} : OcaTrivial.star S = ∅ ↔ S.Finite := by
  refine ⟨fun h => ?_, star_eq_empty_of_finite⟩
  by_contra hS
  obtain ⟨U, hU⟩ := exists_of_infinite hS
  have : U ∈ OcaTrivial.star S := hU
  rw [h] at this
  exact this

/-- `star S ⊆ star T` exactly when `S \ T` is finite. -/
lemma star_subset_iff {S T : Set ℕ} : OcaTrivial.star S ⊆ OcaTrivial.star T ↔ (S \ T).Finite := by
  rw [← sdiff_eq_empty, ← star_diff, star_eq_empty_iff]

/-- `star S = star T` exactly when `S =* T`. -/
lemma star_eq_star_iff {S T : Set ℕ} : OcaTrivial.star S = OcaTrivial.star T ↔ S =* T := by
  rw [almostEq_iff, subset_antisymm_iff, star_subset_iff, star_subset_iff]

/-- The free ultrafilters form a closed subset of the space of ultrafilters on `ℕ`. -/
lemma isClosed_setOf_isFreeUltrafilter :
    IsClosed {u : Ultrafilter ℕ | IsFreeUltrafilter u} := by
  have : {u : Ultrafilter ℕ | IsFreeUltrafilter u} = ⋂ n : ℕ, {u : Ultrafilter ℕ | {n}ᶜ ∈ u} := by
    ext u
    simp only [mem_ofPred_eq, mem_iInter, IsFreeUltrafilter, le_cofinite_iff_compl_singleton_mem,
      Ultrafilter.mem_coe]
  rw [this]
  exact isClosed_iInter fun n => ultrafilter_isClosed_basic _

/-- The remainder `ℕ*` is compact. -/
lemma compactSpace_betaNatRemainder : CompactSpace BetaNatRemainder :=
  isCompact_iff_compactSpace.1 isClosed_setOf_isFreeUltrafilter.isCompact

/-- Every clopen subset of `ℕ*` is `star T` for some `T`. -/
lemma exists_star_eq_of_isClopen {C : Set BetaNatRemainder} (hC : IsClopen C) :
    ∃ T : Set ℕ, OcaTrivial.star T = C := by
  classical
  have := compactSpace_betaNatRemainder
  have hloc : ∀ U ∈ C, ∃ S : Set ℕ, U ∈ OcaTrivial.star S ∧ OcaTrivial.star S ⊆ C := by
    intro U hU
    obtain ⟨O, hO, hOC⟩ := isOpen_induced_iff.1 hC.isOpen
    have hUO : U.val ∈ O := by
      rw [← hOC] at hU
      exact hU
    obtain ⟨v, ⟨S, rfl⟩, hUv, hvO⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hUO hO
    refine ⟨S, hUv, fun V hV => ?_⟩
    rw [← hOC]
    exact hvO hV
  choose! Sx hSx using hloc
  obtain ⟨t, htC, hcover⟩ :=
    hC.isClosed.isCompact.elim_nhds_subcover (fun U => OcaTrivial.star (Sx U))
    fun U hU => (isClopen_star _).isOpen.mem_nhds (hSx U hU).1
  refine ⟨⋃ U ∈ (t : Set BetaNatRemainder), Sx U, subset_antisymm ?_ ?_⟩
  · intro V hV
    rw [mem_star, Ultrafilter.finite_biUnion_mem_iff t.finite_toSet] at hV
    obtain ⟨U, hUt, hVU⟩ := hV
    exact (hSx U (htC U hUt)).2 hVU
  · intro V hV
    obtain ⟨U, hUt, hVU⟩ := mem_iUnion₂.1 (hcover hV)
    rw [mem_star]
    exact Filter.mem_of_superset (f := (V.val : Filter ℕ)) hVU
      (subset_biUnion_of_mem (u := Sx) (Finset.mem_coe.2 hUt))

end Stone

/-- A lifting of the automorphism of `P(ℕ)/Fin` dual to `h`: `phiOf h S` is a set `T` with
`star T = h ⁻¹' star S`. -/
def phiOf (h : BetaNatRemainder ≃ₜ BetaNatRemainder) : Set ℕ → Set ℕ := fun S =>
  Classical.choose
    (Stone.exists_star_eq_of_isClopen ((Stone.isClopen_star S).preimage h.continuous))

/-- The defining property of `phiOf`. -/
theorem star_phiOf (h : BetaNatRemainder ≃ₜ BetaNatRemainder) (S : Set ℕ) :
    star (phiOf h S) = h ⁻¹' star S :=
  Classical.choose_spec
    (Stone.exists_star_eq_of_isClopen ((Stone.isClopen_star S).preimage h.continuous))

/-- `phiOf h` lifts an automorphism of `P(ℕ)/Fin`. -/
theorem liftedAut_phiOf (h : BetaNatRemainder ≃ₜ BetaNatRemainder) : LiftedAut (phiOf h) where
  union X Y := by
    rw [← Stone.star_eq_star_iff]
    simp only [Stone.star_union, star_phiOf, preimage_union]
  inter X Y := by
    rw [← Stone.star_eq_star_iff]
    simp only [Stone.star_inter, star_phiOf, preimage_inter]
  compl X := by
    rw [← Stone.star_eq_star_iff]
    simp only [Stone.star_diff, Stone.star_compl, star_phiOf, Stone.star_univ, preimage_compl,
      preimage_univ]
    exact compl_eq_univ_sdiff _
  finite X hX := by
    rw [← Stone.star_eq_empty_iff, star_phiOf, Stone.star_eq_empty_of_finite hX, preimage_empty]
  univ_cofinite := by
    have : phiOf h univ =* univ := by
      rw [← Stone.star_eq_star_iff, star_phiOf, Stone.star_univ, preimage_univ]
    simpa [compl_eq_univ_sdiff] using (almostEq_iff.1 this).2
  injective X hX := by
    rw [← Stone.star_eq_empty_iff, star_phiOf] at hX
    rw [← Stone.star_eq_empty_iff]
    exact preimage_injective.2 h.surjective (by rw [hX, preimage_empty])
  surjective T := by
    refine ⟨phiOf h.symm T, ?_⟩
    rw [← Stone.star_eq_star_iff]
    ext U
    simp [star_phiOf]

/-- If `phiOf h` has a completely additive lifting by finite sets, then `h` is trivial. -/
theorem isTrivial_of_addMap (h : BetaNatRemainder ≃ₜ BetaNatRemainder) (g : ℕ → Set ℕ)
    (hg : ∀ m, (g m).Finite) (hlift : ∀ X, addMap g X =* phiOf h X) :
    IsTrivialBetaNatAutohomeo h := by
  obtain ⟨A, B, e, hA, hB, hS⟩ := exists_perm_of_addMap (liftedAut_phiOf h) g hg hlift
  refine ⟨A, B, e, hA, hB, fun U S => ?_⟩
  change h U ∈ star S ↔ U ∈ star _
  rw [← mem_preimage, ← star_phiOf, Stone.star_eq_star_iff.2 (hS S)]

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_001

-- Source: OcaTrivial/Final.lean
section _Consolidated_002

/-!
# `OCA_T` implies that every autohomeomorphism of `ℕ*` is trivial

This file assembles the argument. Given an autohomeomorphism `h` of `ℕ* = βℕ \ ℕ`, the map
`phiOf h` lifts the induced automorphism of `P(ℕ)/Fin` (`liftedAut_phiOf`). From `OCA_T` we get
`OCA#` (`ocaSharp_of_ocat`). With it, the tree lemma (`tree_branch_mem_Jsigma`), the partition
lemma (`mem_Jcont_of_Jsigma_partition`), and the inclusion `Jcont ⊆ Jca` (`Jcont_subset_Jca`)
show that the ideal `Jca` is not meagre and meets every perfect tree-like family
(`StepI.Jcont_meets_perfect`, `StepI.not_isMeagre_Jcont`). Together with the selector
dichotomy (`selector_dichotomy`), these give a single completely additive lifting
(`FinalCore.exists_addMap_lift_of`), and so `h` is trivial (`isTrivial_of_addMap`).

The theorem is due to B. De Bondt, I. Farah and A. Vignati, *Trivial isomorphisms between
reduced products*, arXiv:2307.06731 (cited from the arXiv preprint; Theorem 1, proved as
Theorem 4.1, for automorphisms of `P(ℕ)/Fin`, which correspond to autohomeomorphisms of `ℕ*` by
Stone duality). Their argument, which derives `OCA#` from `OCA_T` (Theorem 3.3), has the following
parts:

* the selector dichotomy (Proposition 3.7);
* `Jcont` meeting perfect families (Proposition 4.3);
* coherence (Lemmas 4.4 and 4.6);
* the recursion of Appendix A.

We follow all of these. They also use the tree lemma of Veličković, in the form of Farah,
arXiv:2412.09716, Lemma 3.4, which we follow too. Where they rely on results we could not
consult or did not formalize, we use arguments of our own:

* continuous liftings are completely additive (`Jcont_subset_Jca`);
* Lemma A.3 in a continuous form via a Kuratowski–Ulam argument, in place of the Novikov and
  Jankov–von Neumann uniformization theorems;
* a lexicographic-minimum selector in place of a Baire-measurable uniformization;
* a compactness argument in place of their uniformization in the last step, which uses that
  the homomorphism lifts an automorphism.

Two further differences: the ideal `Jsigma` is defined with countably many continuous functions
instead of countably many Borel functions, and only the case of automorphisms is formalized
(their Theorem 4.7, a decomposition theorem for arbitrary endomorphisms of `P(ℕ)/Fin`, is not).
The sources cited for the steps we replaced (Veličković's papers of 1986 and 1993, Farah's AMS
Memoir) were not consulted. The result itself is theirs and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN TopologyByExample.OpenProblems

/-- **De Bondt–Farah–Vignati.** Under `OCA_T`, every autohomeomorphism of `ℕ*` is trivial. -/
theorem trivial_of_ocat (hO : OCAT) (h : BetaNatRemainder ≃ₜ BetaNatRemainder) :
    IsTrivialBetaNatAutohomeo h := by
  have hS : OCASharp := ocaSharp_of_ocat hO
  have hA := liftedAut_phiOf h
  have hH := hA.toLiftedHom
  have hT : StepI.TreeProp (phiOf h) := fun 𝒥 => tree_branch_mem_Jsigma hS hH 𝒥
  have hP : StepI.PartitionProp (phiOf h) := fun A hd hX =>
    mem_Jcont_of_Jsigma_partition hH A hd hX
  obtain ⟨g, hg, hl⟩ := FinalCore.exists_addMap_lift_of hA
    (fun H hH' hm D hD => exists_infinite_subset_mem H hH' hm hD)
    (fun 𝒥 => (StepI.Jcont_meets_perfect hH hT hP 𝒥).imp fun _ hf => Jcont_subset_Jca hH hf)
    (fun hm => StepI.not_isMeagre_Jcont hH hT hP (hm.mono (Jcont_subset_Jca hH)))
    (selector_dichotomy hS _)
  exact isTrivial_of_addMap h g hg hl

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_002
