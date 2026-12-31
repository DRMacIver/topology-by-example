/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SeparationMore

/-!
# Regular and pseudonormal para-Lindelöf spaces are collectionwise Hausdorff

Every regular para-Lindelöf space, and every pseudonormal para-Lindelöf space, is collectionwise
Hausdorff. Given a closed discrete set `D`, a locally countable open refinement of the cover by
complements of `D \ {d}` and `Dᶜ` yields a locally countable open expansion `{W d}` with
`W d ∩ D = {d}`. Intersecting each `W d` with a neighbourhood meeting only countably many others
partitions `D` into countable connected components of the overlap graph, within each of which a
shrinking of each neighbourhood removes finitely many previous closures.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem collectionwiseHausdorff_of_paraLindelof_of_sep [ParaLindelofSpace X]
    (hsep : ∀ D : Set X, IsClosed D → IsDiscrete D →
      ∀ d ∈ D, ∀ H : Set X, IsOpen H → d ∈ H → ∃ M : Set X, IsOpen M ∧ d ∈ M ∧ closure M ⊆ H) :
    CollectionwiseHausdorffSpace X := by
  classical
  refine ⟨fun D hc hd ↦ ?_⟩
  have hdiff_closed (d : D) : IsClosed (D \ {d.val}) := by
    rw [← closure_eq_iff_isClosed]
    refine Subset.antisymm (fun x hx ↦ ?_) subset_closure
    have hxD : x ∈ D := hc.closure_eq ▸ closure_mono sdiff_subset hx
    by_cases hxd : x = d.val
    · obtain ⟨U, hUo, hUd⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd d.val d.property
      obtain ⟨y, hyU, hyd⟩ := mem_closure_iff.mp hx U hUo (hxd ▸ (hUd.ge rfl).1)
      exact False.elim (hyd.2 (hUd.le ⟨hyU, hyd.1⟩))
    · exact ⟨hxD, hxd⟩
  let S (d : D) : Set X := (D \ {d.val})ᶜ
  let 𝒰 : Set (Set X) := insert Dᶜ (range S)
  have h𝒰o : ∀ u ∈ 𝒰, IsOpen u := by
    rintro u (rfl | ⟨d, rfl⟩)
    · exact hc.isOpen_compl
    · exact (hdiff_closed d).isOpen_compl
  have h𝒰cov : ⋃₀ 𝒰 = univ := eq_univ_of_forall fun x ↦ by
    by_cases hxD : x ∈ D
    · exact mem_sUnion.mpr ⟨S ⟨x, hxD⟩, Or.inr ⟨⟨x, hxD⟩, rfl⟩, fun h ↦ h.2 rfl⟩
    · exact mem_sUnion.mpr ⟨Dᶜ, Or.inl rfl, hxD⟩
  obtain ⟨V, hv, ht⟩ := (inferInstance : ParaLindelofSpace X).refineCover 𝒰 h𝒰o h𝒰cov
  let 𝒱 : Set (Set X) := V 0
  have hVopen : ∀ v ∈ 𝒱, IsOpen v := (hv 0).isOpen
  have hVcov : ⋃₀ 𝒱 = univ := (hv 0).cover
  have hVref : ∀ v ∈ 𝒱, ∃ u ∈ 𝒰, v ⊆ u := (hv 0).refines
  have hV_uniq {v : Set X} (hv' : v ∈ 𝒱) {a b : D} (ha : a.val ∈ v) (hb : b.val ∈ v) : a = b := by
    obtain ⟨u, (rfl | ⟨d, rfl⟩), hvu⟩ := hVref v hv'
    · exact False.elim (hvu ha a.property)
    · have had : a = d := Subtype.ext (by_contra fun hne ↦ hvu ha ⟨a.property, hne⟩)
      have hbd : b = d := Subtype.ext (by_contra fun hne ↦ hvu hb ⟨b.property, hne⟩)
      exact had.trans hbd.symm
  let W (d : D) : Set X := ⋃ v ∈ {v ∈ 𝒱 | d.val ∈ v}, v
  have hWo (d : D) : IsOpen (W d) := isOpen_biUnion fun v hv' ↦ hVopen v hv'.1
  have hdW (d : D) : d.val ∈ W d := by
    obtain ⟨v, hv', hdv⟩ := mem_sUnion.mp (hVcov.ge (mem_univ d.val))
    exact mem_biUnion ⟨hv', hdv⟩ hdv
  have hWD {d e : D} (he : e.val ∈ W d) : e = d := by
    obtain ⟨v, ⟨hv', hdv⟩, hev⟩ := mem_iUnion₂.mp he
    exact hV_uniq hv' hev hdv
  have hW_lc (x : X) : ∃ T : Set X, IsOpen T ∧ x ∈ T ∧ {d : D | (W d ∩ T).Nonempty}.Countable := by
    obtain ⟨t, ht_nhds, ht_cnt⟩ := ht x
    obtain ⟨T, hTt, hTo, hxT⟩ := mem_nhds_iff.mp ht_nhds
    refine ⟨T, hTo, hxT, ?_⟩
    let B : Set (Set X) := {v ∈ 𝒱 | (v ∩ t).Nonempty}
    have hsub : {d : D | (W d ∩ T).Nonempty} ⊆ ⋃ v ∈ B, {d : D | d.val ∈ v} := by
      rintro d ⟨y, hyW, hyT⟩
      obtain ⟨v, ⟨hv', hdv⟩, hyv⟩ := mem_iUnion₂.mp hyW
      exact mem_iUnion₂.mpr ⟨v, ⟨hv', y, hyv, hTt hyT⟩, hdv⟩
    exact (ht_cnt.biUnion fun v hvB ↦
      (show ({d : D | d.val ∈ v}).Subsingleton from
        fun _ ha _ hb ↦ hV_uniq hvB.1 ha hb).countable).mono hsub
  choose O hOo hdO hOcnt using hW_lc
  let H (d : D) : Set X := W d ∩ O d
  have hHo (d : D) : IsOpen (H d) := (hWo d).inter (hOo d)
  have hdH (d : D) : d.val ∈ H d := ⟨hdW d, hdO d⟩
  have hHD {d e : D} (he : e.val ∈ H d) : e = d := hWD he.1
  have hHcnt (d : D) : {e : D | (H e ∩ H d).Nonempty}.Countable :=
    (hOcnt d.val).mono fun e he ↦ by
      obtain ⟨y, hy⟩ := he
      exact ⟨y, hy.1.1, hy.2.2⟩
  let step (a b : D) : Prop := (H a ∩ H b).Nonempty
  have hstep_symm : ∀ a b, step a b → step b a := fun _ _ ⟨y, hy⟩ ↦ ⟨y, hy.symm⟩
  have hrt_symm {a b : D}
      (h : Relation.ReflTransGen step a b) : Relation.ReflTransGen step b a := by
    induction h with
    | refl => exact Relation.ReflTransGen.refl
    | tail _ hbc ih => exact (Relation.ReflTransGen.single (hstep_symm _ _ hbc)).trans ih
  let comp (d : D) : Set D := {e : D | Relation.ReflTransGen step d e}
  have hcomp_cnt (d : D) : (comp d).Countable := by
    let stepSet (S : Set D) : Set D := ⋃ a ∈ S, {b : D | step a b}
    let level (n : ℕ) : Set D := stepSet^[n] {d}
    have hlev_cnt : ∀ n, (level n).Countable := by
      intro n
      induction n with
      | zero => exact countable_singleton d
      | succ n ih =>
        dsimp only [level]
        rw [Function.iterate_succ_apply']
        exact ih.biUnion fun a _ ↦ (hHcnt a).mono fun b h ↦ hstep_symm _ _ h
    have hsub : comp d ⊆ ⋃ n, level n := by
      intro e he
      induction he with
      | refl => exact mem_iUnion.mpr ⟨0, mem_singleton d⟩
      | @tail b c _ hbc ih =>
        obtain ⟨n, hn⟩ := mem_iUnion.mp ih
        refine mem_iUnion.mpr ⟨n + 1, ?_⟩
        dsimp only [level]
        rw [Function.iterate_succ_apply']
        exact mem_iUnion₂.mpr ⟨b, hn, hbc⟩
    exact (countable_iUnion hlev_cnt).mono hsub
  have hcomp_eq {a b : D} (hab : b ∈ comp a) : comp a = comp b := by
    ext z
    exact ⟨fun haz ↦ (hrt_symm hab).trans haz, fun hbz ↦ hab.trans hbz⟩
  have hM_exists (d : D) : ∃ M : Set X, IsOpen M ∧ d.val ∈ M ∧ closure M ⊆ H d :=
    hsep D hc hd d.val d.property (H d) (hHo d) (hdH d)
  choose M hMo hdM hMH using hM_exists
  have hrk_ex (C : Set D) : ∃ f : D → ℕ, C.Countable → InjOn f C := by
    by_cases hC : C.Countable
    · have := hC.to_subtype
      obtain ⟨g, hg⟩ := exists_injective_nat C
      refine ⟨fun x ↦ if hx : x ∈ C then g ⟨x, hx⟩ else 0, fun _ a ha b hb heq ↦ ?_⟩
      dsimp only at heq
      split_ifs at heq
      exact congrArg Subtype.val (hg heq)
    · exact ⟨fun _ ↦ 0, fun h ↦ (hC h).elim⟩
  choose enc henc_inj using hrk_ex
  let rk (d : D) : ℕ := enc (comp d) d
  have hrk_ne {a b : D} (hab : a ≠ b) (hcomp : b ∈ comp a) : rk a ≠ rk b := by
    intro heq
    have hce : comp b = comp a := (hcomp_eq hcomp).symm
    have henc : enc (comp a) a = enc (comp a) b := by simpa only [rk, hce] using heq
    exact hab (henc_inj (comp a) (hcomp_cnt a) Relation.ReflTransGen.refl hcomp henc)
  let U (d : D) : Set X := M d \ ⋃ e : {e : D // e ∈ comp d ∧ rk e < rk d}, closure (M e.val)
  have hUfin (d : D) : Finite {e : D // e ∈ comp d ∧ rk e < rk d} := by
    refine Finite.of_injective (fun e ↦ (⟨rk e.val, e.property.2⟩ : Fin (rk d))) fun e₁ e₂ h ↦ ?_
    have hval : rk e₁.val = rk e₂.val := Fin.mk.inj h
    have he12 : e₂.val ∈ comp e₁.val := (hcomp_eq e₁.property.1).subset e₂.property.1
    by_contra hne
    exact hrk_ne (fun h' ↦ hne (Subtype.ext h')) he12 hval
  refine ⟨U, fun d ↦ ?_, fun d ↦ ?_, fun d₁ d₂ hne ↦ ?_⟩
  · have := hUfin d
    exact (hMo d).sdiff (isClosed_iUnion_of_finite fun _ ↦ isClosed_closure)
  · refine ⟨hdM d, fun h ↦ ?_⟩
    obtain ⟨e, he⟩ := mem_iUnion.mp h
    have hlt : d ≠ e.val := fun h' ↦ e.property.2.ne (congrArg rk h'.symm)
    exact hlt (hHD (hMH e.val he))
  · refine disjoint_left.mpr fun x hx₁ hx₂ ↦ ?_
    by_cases hcomp : d₂ ∈ comp d₁
    · rcases lt_trichotomy (rk d₁) (rk d₂) with hlt | heq | hgt
      · have hd1_in : d₁ ∈ comp d₂ := hrt_symm hcomp
        exact hx₂.2 (mem_iUnion.mpr ⟨⟨d₁, hd1_in, hlt⟩, subset_closure hx₁.1⟩)
      · exact hrk_ne hne hcomp heq
      · exact hx₁.2 (mem_iUnion.mpr ⟨⟨d₂, hcomp, hgt⟩, subset_closure hx₂.1⟩)
    · have hdisj : Disjoint (H d₁) (H d₂) := disjoint_left.mpr fun y hy₁ hy₂ ↦
        hcomp (Relation.ReflTransGen.single ⟨y, hy₁, hy₂⟩)
      exact disjoint_left.mp hdisj (hMH d₁ (subset_closure hx₁.1)) (hMH d₂ (subset_closure hx₂.1))

/-- Every regular para-Lindelöf space is collectionwise Hausdorff. -/
theorem collectionwiseHausdorffSpace_of_regularSpace_of_paraLindelofSpace
    [RegularSpace X] [ParaLindelofSpace X] : CollectionwiseHausdorffSpace X :=
  collectionwiseHausdorff_of_paraLindelof_of_sep fun _ _ _ d _ H hHo hdH ↦ by
    obtain ⟨K, hKnhd, hKc, hKH⟩ := exists_mem_nhds_isClosed_subset (hHo.mem_nhds hdH)
    exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hKnhd,
      (closure_minimal interior_subset hKc).trans hKH⟩

/-- Every pseudonormal para-Lindelöf space is collectionwise Hausdorff. -/
theorem collectionwiseHausdorffSpace_of_pseudonormalSpace_of_paraLindelofSpace
    [PseudonormalSpace X] [ParaLindelofSpace X] : CollectionwiseHausdorffSpace X :=
  collectionwiseHausdorff_of_paraLindelof_of_sep fun D hc hd d hdD H hHo hdH ↦ by
    have hcl_single : IsClosed ({d} : Set X) := by
      rw [← closure_eq_iff_isClosed]
      refine Subset.antisymm (fun x hx ↦ ?_) subset_closure
      have hxD : x ∈ D := hc.closure_eq ▸ closure_mono (singleton_subset_iff.mpr hdD) hx
      by_contra hxd
      obtain ⟨V, hVo, hDV⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hxD
      obtain ⟨y, hyV, hyd⟩ := mem_closure_iff.mp hx V hVo (hDV.ge rfl).1
      rw [mem_singleton_iff] at hyd
      subst hyd
      exact hxd (mem_singleton_iff.mp (hDV.le ⟨hyV, hdD⟩)).symm
    obtain ⟨A, B, hAo, hBo, hdA, hHB, hAB⟩ :=
      PseudonormalSpace.out (countable_singleton d) hcl_single hHo.isClosed_compl
        (disjoint_singleton_left.mpr (not_not.mpr hdH))
    refine ⟨A, hAo, hdA (mem_singleton d), (closure_minimal hAB.subset_compl_right
      hBo.isClosed_compl).trans fun y (hy : y ∉ B) ↦ by_contra fun hyH ↦ hy (hHB hyH)⟩

end TopologyByExample
