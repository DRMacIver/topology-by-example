/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Pairs

/-!
# Continuity of Jones's set function `T` implies additivity

Let `X` be a compact Hausdorff connected space for which `T` is continuous on the Vietoris
hyperspace `2^X`. We prove `T(A ∪ B) = T(A) ∪ T(B)` for closed `A`, `B`
(`JonesTCont.jonesT_union`). The steps:

* for finite `G`, `T(G) = ⋃ g ∈ G, T({g})` (`JonesTCont.jonesT_eq_jonesSat_of_finite`,
  `JonesTCont.jonesT_finset`), by induction on `G`. In the inductive step, with
  `T(G) = jonesSat G`, the points `b` for which `T(G ∪ {b}) ⊄ jonesSat G ∪ T({b})` form an
  open set, relatively closed in the complement of `jonesSat G`; boundary bumping brings such a
  point close to a block `T({g})`, `g ∈ G`, where one application of the splitting criterion
  together with additivity on pairs (`JonesTCont.jonesT_pair`) shows it is not bad;
* for closed `C`, `T(C) ⊆ ⋃ c ∈ C, T({c})` (`JonesTCont.jonesT_subset_biUnion`), by
  approximating `C` in `2^X` by its finite subsets and using the lower semicontinuity of `T`;
* additivity follows, since `⋃ c ∈ C, T({c}) ⊆ T(C)`.

Additivity under continuity of `T` is Corollary 3.8 of J. Camargo and C. Uzcátegui, *Continuity of
the Jones' set function T*, Proc. Amer. Math. Soc. 145 (2017) 893–899 (arXiv:1511.07083, read),
derived there from their Theorem 3.7 and from results of S. Macías (Colloq. Math. 109 (2007)
163–170, Theorem 3.4; *Topics on Continua*, 2005, Corollary 3.2.15), which were not obtained. The
argument here is our own and does not follow that route. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.JonesTContinuous

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X] [ConnectedSpace X]

namespace JonesTCont

/-- If `G` is closed and `z ∈ jonesSat G`, then `T(G ∪ {z}) ⊆ T(G)`. -/
theorem jonesT_insert_subset_of_mem (h : JonesTCont X) {G : Set X} (hGc : IsClosed G) {z : X}
    (hz : z ∈ jonesSat G) : jonesT (insert z G) ⊆ jonesT G := by
  have hsub : insert z G ⊆ jonesT G :=
    insert_subset_iff.2 ⟨h.jonesSat_subset_jonesT G hz, subset_jonesT G⟩
  exact (jonesT_mono hsub).trans (h.jonesT_jonesT hGc).le

/-- The inductive step: if `G` is finite and nonempty with `T(G) = jonesSat G`, then
`T(G ∪ {b}) ⊆ jonesSat G ∪ T({b})` for every `b`. -/
theorem jonesT_insert_subset (h : JonesTCont X) {G : Set X} (hGf : G.Finite) (hGn : G.Nonempty)
    (hG : jonesT G = jonesSat G) (b : X) :
    jonesT (insert b G) ⊆ jonesSat G ∪ jonesT {b} := by
  have hGc : IsClosed G := hGf.isClosed
  have hSc : IsClosed (jonesSat G) := h.isClosed_jonesSat hGc
  set Bad : Set X :=
    {z | ¬ jonesT (vinsert G hGc z).val ⊆ jonesSat G ∪ jonesT (vsing z).val} with hBad_def
  have hBad : IsOpen Bad := h.isOpen_setOf_not_subset (continuous_vinsert G hGc)
    (fun z => hSc.union (isClosed_jonesT _)) fun U hU => by
      simp only [union_subset_iff, ofPred_and]
      exact isOpen_const.inter (h.isOpen_subset continuous_vsing hU)
  have hins : ∀ z ∈ jonesSat G, jonesT (insert z G) ⊆ jonesSat G := fun z hz =>
    (h.jonesT_insert_subset_of_mem hGc hz).trans hG.le
  -- points of `jonesSat G` are not bad
  have hsat_good : ∀ z ∈ jonesSat G, z ∉ Bad := fun z hz hbad =>
    hbad ((hins z hz).trans subset_union_left)
  -- outside `jonesSat G`, a point that is not bad has a neighbourhood of such points
  have hopen_good : ∀ z, z ∉ jonesSat G → z ∉ Bad → z ∈ interior Badᶜ := by
    intro z hzS hzB
    have hdis : Disjoint (jonesSat G) (jonesT {z}) := disjoint_left.2 fun w hwS hwz =>
      hzS (by rw [mem_jonesSat, ← h.jonesT_singleton_eq hwz]; exact hwS)
    obtain ⟨U, V, hU, hV, hSU, hzV, hUV⟩ :=
      exists_open_closure_disjoint hSc (isClosed_jonesT _) hdis
    refine mem_interior.2 ⟨{z' | jonesT (vinsert G hGc z').val ⊆ U ∪ V} ∩
      {z' | jonesT (vsing z').val ⊆ V}, ?_,
      (h.isOpen_subset (continuous_vinsert G hGc) (hU.union hV)).inter
        (h.isOpen_subset continuous_vsing hV),
      (not_not.1 hzB).trans (union_subset_union hSU hzV), hzV⟩
    rintro z' ⟨h1, h2⟩ hbad
    apply hbad
    have h2' : ({z'} : Set X) ⊆ V := singleton_subset_iff.2 (h2 (subset_jonesT _ rfl))
    have h1' : jonesT (G ∪ {z'}) ⊆ U ∪ V := by
      rw [union_comm G, ← insert_eq]
      exact h1
    have key := jonesT_union_subset_of_subset_open hU hV hUV ((subset_jonesSat G).trans hSU)
      h2' h1'
    change jonesT (insert z' G) ⊆ jonesSat G ∪ jonesT {z'}
    rw [insert_eq, union_comm {z'} G, ← hG]
    exact key
  by_contra hb
  change b ∈ Bad at hb
  have hbS : b ∉ jonesSat G := fun hbS => hsat_good b hbS hb
  obtain ⟨g₀, hg₀⟩ := hGn
  have hbL : b ∈ univ \ jonesSat G := ⟨trivial, hbS⟩
  obtain ⟨s, hsL, hsS⟩ := closure_connectedComponentIn_diff_inter_nonempty isPreconnected_univ
    isCompact_univ hSc ⟨g₀, trivial, subset_jonesSat G hg₀⟩ hbL
  obtain ⟨g, hgs, hgG⟩ := hsS
  have hs_g : s ∈ jonesT ({g} : Set X) := h.mem_jonesT_singleton_comm.1 hgs
  -- the points of `G` outside the block `T({g})`
  set G' : Set X := {x ∈ G | x ∉ jonesT ({g} : Set X)} with hG'_def
  set G₁ : Set X := {x ∈ G | x ∈ jonesT ({g} : Set X)} with hG₁_def
  have hG'c : IsClosed G' := (hGf.subset (sep_subset _ _)).isClosed
  have hG'dis : Disjoint (jonesSat G') (jonesT ({g} : Set X)) := disjoint_left.2 fun w hw hwg => by
    obtain ⟨x, hxw, hxG'⟩ := hw
    rw [h.jonesT_singleton_eq hwg] at hxw
    exact hxG'.2 hxw
  obtain ⟨U, V, hU, hV, hSU, hgV, hUV⟩ :=
    exists_open_closure_disjoint (h.isClosed_jonesSat hG'c) (isClosed_jonesT _) hG'dis
  have hSsplit : jonesSat G ⊆ U ∪ V := by
    rintro w ⟨x, hxw, hxG⟩
    by_cases hxg : x ∈ jonesT ({g} : Set X)
    · right
      apply hgV
      rw [← h.jonesT_singleton_eq hxg]
      exact h.mem_jonesT_singleton_comm.1 hxw
    · left
      exact hSU ⟨x, hxw, hxG, hxg⟩
  set M : Set X := {z | jonesT (vinsert G hGc z).val ⊆ U ∪ V} ∩ {z | jonesT (vsing z).val ⊆ V}
  have hM : IsOpen M := (h.isOpen_subset (continuous_vinsert G hGc) (hU.union hV)).inter
    (h.isOpen_subset continuous_vsing hV)
  have hsM : s ∈ M :=
    ⟨(hins s ⟨g, hgs, hgG⟩).trans hSsplit, (h.jonesT_singleton_eq hs_g).le.trans hgV⟩
  obtain ⟨z, hzM, hzL⟩ := mem_closure_iff.1 hsL M hM hsM
  have hzB : z ∈ Bad := mem_of_isPreconnected isPreconnected_connectedComponentIn hBad
    (fun w hw hwB => hopen_good w (connectedComponentIn_subset (univ \ jonesSat G) b hw).2 hwB)
    (mem_connectedComponentIn hbL) hb hzL
  apply hzB
  change jonesT (insert z G) ⊆ jonesSat G ∪ jonesT {z}
  have hGsplit : insert z G = insert z G₁ ∪ G' := by
    ext x
    simp only [hG₁_def, hG'_def, mem_insert_iff, mem_union, mem_sep_iff]
    tauto
  have hA : insert z G₁ ⊆ V :=
    insert_subset_iff.2 ⟨hzM.2 (subset_jonesT _ rfl), fun x hx => hgV hx.2⟩
  have hB : G' ⊆ U := (subset_jonesSat G').trans hSU
  have hT : jonesT (insert z G₁ ∪ G') ⊆ V ∪ U := by
    rw [← hGsplit, union_comm]
    exact hzM.1
  have key := jonesT_union_subset_of_subset_open hV hU hUV.symm hA hB hT
  rw [← hGsplit] at key
  refine key.trans (union_subset ?_ ?_)
  · have hsub : insert z G₁ ⊆ jonesT ({z, g} : Set X) := by
      rw [h.jonesT_pair]
      exact insert_subset_iff.2 ⟨Or.inl (subset_jonesT _ rfl), fun x hx => Or.inr hx.2⟩
    refine (jonesT_mono hsub).trans ?_
    rw [h.jonesT_jonesT ((Set.finite_singleton g).insert z).isClosed, h.jonesT_pair]
    exact union_subset subset_union_right
      ((h.jonesT_singleton_subset_jonesSat hgG).trans subset_union_left)
  · exact (jonesT_mono (sep_subset _ _)).trans (hG.le.trans subset_union_left)

/-- **Finite sets.** For finite `G`, `T(G) = jonesSat G`. -/
theorem jonesT_eq_jonesSat_of_finite (h : JonesTCont X) {G : Set X} (hG : G.Finite) :
    jonesT G = jonesSat G := by
  refine Set.Finite.induction_on (motive := fun s _ => jonesT s = jonesSat s) G hG ?_ ?_
  · rw [jonesT_empty]
    ext y
    simp [jonesSat]
  · intro a s _ hs ih
    refine subset_antisymm ?_ (h.jonesSat_subset_jonesT _)
    rcases s.eq_empty_or_nonempty with rfl | hsn
    · have he : (insert a ∅ : Set X) = {a} := by ext; simp
      rw [he]
      exact h.jonesT_singleton_subset_jonesSat rfl
    · exact (h.jonesT_insert_subset hs hsn ih a).trans (union_subset
        (jonesSat_mono (subset_insert a s)) (h.jonesT_singleton_subset_jonesSat (mem_insert a s)))

/-- **Finite sets.** `T(G) = ⋃ g ∈ G, T({g})` for a finite set `G`. -/
theorem jonesT_finset (h : JonesTCont X) (G : Finset X) :
    jonesT (G : Set X) = ⋃ g ∈ G, jonesT ({g} : Set X) := by
  rw [h.jonesT_eq_jonesSat_of_finite G.finite_toSet, h.jonesSat_eq_biUnion,
    Finset.set_biUnion_coe]

/-- For closed `C`, `T(C) ⊆ jonesSat C`. -/
theorem jonesT_subset_jonesSat (h : JonesTCont X) {C : Set X} (hC : IsClosed C) :
    jonesT C ⊆ jonesSat C := by
  rcases C.eq_empty_or_nonempty with rfl | hCn
  · rw [jonesT_empty]
    exact empty_subset _
  intro x hx
  by_contra hxS
  have hV : IsOpen (jonesSat C)ᶜ := (h.isClosed_jonesSat hC).isOpen_compl
  obtain ⟨F, hFf, hFC, hFn, hF⟩ := exists_finite_mem (h.isOpen_inter_vietoris hV)
    (A := ⟨C, hC, hCn⟩) ⟨x, hx, hxS⟩ subset_closure
  obtain ⟨w, hwT, hwV⟩ := hF
  change w ∈ jonesT F at hwT
  rw [h.jonesT_eq_jonesSat_of_finite hFf] at hwT
  exact hwV (jonesSat_mono hFC hwT)

/-- For closed `C`, `T(C) ⊆ ⋃ c ∈ C, T({c})`. -/
theorem jonesT_subset_biUnion (h : JonesTCont X) {C : Set X} (hC : IsClosed C) :
    jonesT C ⊆ ⋃ c ∈ C, jonesT ({c} : Set X) :=
  h.jonesSat_eq_biUnion C ▸ h.jonesT_subset_jonesSat hC

/-- For closed `C`, `T(C) = jonesSat C = ⋃ c ∈ C, T({c})`. -/
theorem jonesT_eq_jonesSat (h : JonesTCont X) {C : Set X} (hC : IsClosed C) :
    jonesT C = jonesSat C :=
  subset_antisymm (h.jonesT_subset_jonesSat hC) (h.jonesSat_subset_jonesT C)

/-- **Additivity.** If `T` is continuous, then `T(A ∪ B) = T(A) ∪ T(B)` for closed `A`, `B`. -/
theorem jonesT_union (h : JonesTCont X) {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) :
    jonesT (A ∪ B) = jonesT A ∪ jonesT B := by
  rw [h.jonesT_eq_jonesSat (hA.union hB), h.jonesT_eq_jonesSat hA, h.jonesT_eq_jonesSat hB,
    jonesSat_union]

end JonesTCont

end TopologyByExample.OpenProblems.Solutions.JonesTContinuous
