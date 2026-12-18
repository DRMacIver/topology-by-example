/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Theorems.TinyBundle045
import Mathlib.Tactic.TypeStar

/-!
# Polish study properties of the pseudo-arc: chains and 2-crookedness

Establishes indecomposability, failure of countable dispersion sets, taut covering
chains, and automatic 2-crookedness of fine chains in the pseudo-arc.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it. Codex (OpenAI's AI model)
generalized the endpoint and chain matching lemmas under the direction of Lucas Wiman.
It was split from `PolishSpacesPseudoArc.lean` by Antigravity (Google's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.PseudoArcChains

namespace TopologyByExample.PolishSpaces

/-! ### 1. Indecomposability and failure of countable dispersion sets -/

/-- The constructed pseudo-arc is an indecomposable continuum. -/
theorem pseudoArc_indecomposable :
    IndecomposableSpace PseudoArcConstruction.Space := by
  intro A B hAc hA hBc hB hcov
  have hS : IsPreconnected PseudoArcConstruction.carrier :=
    PseudoArcConstruction.isConnected_carrier.isPreconnected
  have himg : PseudoArcConstruction.carrier =
      (Subtype.val '' A) ∪ (Subtype.val '' B) := by
    rw [← image_union, hcov, image_univ, Subtype.range_coe]
  have h := PseudoArcConstruction.hereditarily_indecomposable hS Subset.rfl
    (hAc.image continuous_subtypeVal) (hA.image _ continuous_subtypeVal.continuousOn)
    (hBc.image continuous_subtypeVal) (hB.image _ continuous_subtypeVal.continuousOn) himg
  rcases h with hAeq | hBeq
  · left
    ext x
    simp only [mem_univ, iff_true]
    have hx : x.val ∈ Subtype.val '' A := hAeq ▸ x.property
    obtain ⟨y, hyA, hyx⟩ := hx
    exact (Subtype.val_injective hyx) ▸ hyA
  · right
    ext x
    simp only [mem_univ, iff_true]
    have hx : x.val ∈ Subtype.val '' B := hBeq ▸ x.property
    obtain ⟨y, hyB, hyx⟩ := hx
    exact (Subtype.val_injective hyx) ▸ hyB

/-- The pseudo-arc has no countable dispersion set: deleting a countable set leaves a dense
composant intact, which contains nondegenerate proper subcontinua. -/
theorem pseudoArc_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet PseudoArcConstruction.Space := by
  rintro ⟨D, hDc, hDtd⟩
  have hInd : IndecomposableSpace PseudoArcConstruction.Space := pseudoArc_indecomposable
  have hmeagre : IsMeagre (⋃ d ∈ D, composant d) := by
    have _ : Countable D := hDc.to_subtype
    have heq : (⋃ d ∈ D, composant d) = ⋃ d : D, composant d.val := by
      ext z; simp only [iUnion_coe_set, mem_iUnion, exists_prop, Prod.exists]
    rw [heq]
    refine isMeagre_iUnion fun d ↦ ?_
    rw [composant_eq_iUnion]
    refine isMeagre_iUnion fun U ↦ IsNowhereDense.isMeagre ?_
    exact hInd.isNowhereDense (isCompact_composantPiece d.val U)
      isPreconnected_connectedComponentIn (composantPiece_ne_univ d.val U)
  have hnot_univ : (⋃ d ∈ D, composant d) ≠ univ := fun huniv ↦
    not_isMeagre_of_isOpen isOpen_univ univ_nonempty (huniv ▸ hmeagre)
  obtain ⟨x, hx⟩ := (ne_univ_iff_exists_notMem _).1 hnot_univ
  have hdisj : Disjoint (composant x) D := by
    refine Set.disjoint_left.2 fun z hzx hzD ↦ hx ?_
    exact mem_iUnion₂.2 ⟨z, hzD, mem_composant_symm hzx⟩
  have hdense : Dense (composant x) := dense_composant x
  obtain ⟨w, hwx⟩ := exists_ne x
  obtain ⟨y, hyU, hyc⟩ := hdense.inter_open_nonempty ({x}ᶜ : Set PseudoArcConstruction.Space)
    isClosed_singleton.isOpen_compl ⟨w, hwx⟩
  have hyx : y ≠ x := hyU
  obtain ⟨K, hKc, hKconn, hKp, hxK, hyK⟩ := hyc
  have hKsub : K ⊆ Dᶜ := fun z hzK hzD ↦
    Set.disjoint_left.1 hdisj ⟨K, hKc, hKconn, hKp, hxK, hzK⟩ hzD
  exact hyx (hDtd K hKsub hKconn hyK hxK)

/-! ### 2. Taut covering chains and topological helpers -/

/-- A taut open chain covering a topological space `X`: non-adjacent links have disjoint
closures. -/
structure TautCoverChain (X : Type*) [TopologicalSpace X] extends OpenChain X where
  /-- The chain covers the whole space. -/
  cover : (univ : Set X) ⊆ toOpenChain.support
  /-- Non-adjacent links have disjoint closures. -/
  taut : ∀ i j : Fin length, (closure (link i) ∩ closure (link j)).Nonempty →
    i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1

/-- Every point lies in some link of a taut covering chain. -/
theorem TautCoverChain.exists_mem {X : Type*} [TopologicalSpace X]
    (C : TautCoverChain X) (x : X) : ∃ i : Fin C.length, x ∈ C.link i :=
  mem_iUnion.mp (C.cover (mem_univ x))

/-- Reversing the indexing of a taut covering chain preserves tautness and mesh. -/
def TautCoverChain.rev {X : Type*} [TopologicalSpace X]
    (C : TautCoverChain X) : TautCoverChain X where
  length := C.length
  length_pos := C.length_pos
  link i := C.link ⟨C.length - 1 - i.val, by omega⟩
  isOpen_link i := C.isOpen_link _
  inter_nonempty i j := by
    rw [C.inter_nonempty]
    dsimp only
    have hi := i.isLt
    have hj := j.isLt
    omega
  cover x _ := by
    obtain ⟨i, hi⟩ := C.exists_mem x
    have hiLt : i.val < C.length := i.isLt
    have hpos : 0 < C.length := C.length_pos
    refine mem_iUnion.mpr ⟨⟨C.length - 1 - i.val, by dsimp only; omega⟩, ?_⟩
    have hidx : C.length - 1 - (C.length - 1 - i.val) = i.val := by omega
    simpa only [hidx, Fin.eta] using hi
  taut i j hij := by
    have h := C.taut ⟨C.length - 1 - i.val, by omega⟩ ⟨C.length - 1 - j.val, by omega⟩ hij
    dsimp only at h
    have hi := i.isLt
    have hj := j.isLt
    omega

/-- Reversing preserves the mesh bound. -/
theorem TautCoverChain.rev_hasMesh {X : Type*} [MetricSpace X]
    {C : TautCoverChain X} {ε : ℝ} (h : C.HasMesh ε) : C.rev.HasMesh ε := by
  intro i
  have hi : i.val < C.length := i.isLt
  exact h ⟨C.length - 1 - i.val, by omega⟩

/-- Restricting `(stage n).chain` to `PseudoArcConstruction.Space` yields a taut covering chain. -/
private def stageChain (n : ℕ) : TautCoverChain PseudoArcConstruction.Space := by
  let S := PseudoArcConstruction.stage n
  let P := PseudoArcConstruction.Space
  have hcov : PseudoArcConstruction.carrier ⊆ S.chain.support := iInter_subset _ n
  have h0 : (0, 0) ∈ S.chain.link ⟨0, S.chain.length_pos⟩ := by
    have hδ : 0 < 1 / (S.intervals : ℝ) := by have := S.intervals_pos; positivity
    refine ⟨(0, 0), ?_, S.chart_zero⟩
    simpa [PseudoArcConstruction.ChartChain.chain, rectangleChain] using
      center_mem_rectangleLink hδ S.height_pos 0
  have h1 : (1, 0) ∈ S.chain.link ⟨S.intervals, Nat.lt_succ_self _⟩ := by
    have hN : (S.intervals : ℝ) ≠ 0 := by exact_mod_cast S.intervals_pos.ne'
    refine ⟨(1, 0), ?_, S.chart_one⟩
    have hc := center_mem_rectangleLink
      (show 0 < 1 / (S.intervals : ℝ) by have := S.intervals_pos; positivity)
      S.height_pos S.intervals
    rw [one_div_mul_cancel hN] at hc
    exact hc
  have hlen : S.chain.length = S.intervals + 1 := rfl
  refine
    { length := S.chain.length
      length_pos := S.chain.length_pos
      link := fun i ↦ Subtype.val ⁻¹' S.chain.link i
      isOpen_link := fun i ↦ (S.chain.isOpen_link i).preimage continuous_subtypeVal
      inter_nonempty := fun i j ↦ ?_
      cover := fun x _ ↦ by
        obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov x.property)
        exact mem_iUnion.mpr ⟨i, hi⟩
      taut := fun i j hij ↦ ?_ }
  · constructor
    · rintro ⟨x, hxi, hxj⟩
      exact (S.chain.inter_nonempty i j).mp ⟨x.val, hxi, hxj⟩
    · rintro ⟨hij, hji⟩
      by_cases heq : i = j
      · subst heq
        have hmeet := S.chain.inter_nonempty_of_between
          PseudoArcConstruction.isConnected_carrier.isPreconnected hcov
          (i := ⟨0, S.chain.length_pos⟩) (k := i) (j := ⟨S.intervals, by rw [hlen]; omega⟩)
          (Nat.zero_le _) (by change i.val ≤ S.intervals; have := i.isLt; omega)
          ⟨(0, 0), PseudoArcConstruction.zero_mem_carrier, h0⟩
          ⟨(1, 0), PseudoArcConstruction.one_mem_carrier, h1⟩
        obtain ⟨z, hzC, hzi⟩ := hmeet
        exact ⟨⟨z, hzC⟩, hzi, hzi⟩
      · -- Adjacent distinct links: connectedness of the carrier forces an overlap on the carrier.
        suffices hstep : ∀ k : ℕ, (hk : k + 1 < S.chain.length) →
            ((Subtype.val ⁻¹' S.chain.link ⟨k, by omega⟩ : Set P) ∩
              Subtype.val ⁻¹' S.chain.link ⟨k + 1, hk⟩).Nonempty by
          rcases lt_or_gt_of_ne (Fin.val_ne_of_ne heq) with hlt | hgt
          · have hj' : j = ⟨i.val + 1, by omega⟩ := by apply Fin.ext; dsimp only; omega
            rw [hj']
            exact hstep i.val (by omega)
          · have hi' : i = ⟨j.val + 1, by omega⟩ := by apply Fin.ext; dsimp only; omega
            rw [hi', inter_comm]
            exact hstep j.val (by omega)
        intro k hk
        by_contra hempty
        let L : Set (ℝ × ℝ) := ⋃ a : Fin S.chain.length, ⋃ (_ : a.val ≤ k), S.chain.link a
        let R : Set (ℝ × ℝ) := ⋃ a : Fin S.chain.length, ⋃ (_ : k + 1 ≤ a.val), S.chain.link a
        have hL : IsOpen L := isOpen_iUnion fun a ↦ isOpen_iUnion fun _ ↦ S.chain.isOpen_link a
        have hR : IsOpen R := isOpen_iUnion fun a ↦ isOpen_iUnion fun _ ↦ S.chain.isOpen_link a
        have hcov' : PseudoArcConstruction.carrier ⊆ L ∪ R := fun z hz ↦ by
          obtain ⟨a, ha⟩ := mem_iUnion.mp (hcov hz)
          by_cases hak : a.val ≤ k
          · exact Or.inl (mem_iUnion₂.mpr ⟨a, hak, ha⟩)
          · exact Or.inr (mem_iUnion₂.mpr ⟨a, by omega, ha⟩)
        have hLne : (PseudoArcConstruction.carrier ∩ L).Nonempty :=
          ⟨(0, 0), PseudoArcConstruction.zero_mem_carrier,
            mem_iUnion₂.mpr ⟨⟨0, S.chain.length_pos⟩, Nat.zero_le k, h0⟩⟩
        have hRne : (PseudoArcConstruction.carrier ∩ R).Nonempty :=
          ⟨(1, 0), PseudoArcConstruction.one_mem_carrier,
            mem_iUnion₂.mpr ⟨⟨S.intervals, by rw [hlen]; omega⟩,
              show k + 1 ≤ S.intervals by rw [hlen] at hk; omega, h1⟩⟩
        obtain ⟨z, hzC, hzL, hzR⟩ :=
          PseudoArcConstruction.isConnected_carrier.isPreconnected L R hL hR hcov' hLne hRne
        obtain ⟨a, hak, hza⟩ := mem_iUnion₂.mp hzL
        obtain ⟨b, hkb, hzb⟩ := mem_iUnion₂.mp hzR
        have hab := (S.chain.inter_nonempty a b).mp ⟨z, hza, hzb⟩
        have ha : a = ⟨k, by omega⟩ := by apply Fin.ext; dsimp only; omega
        have hb : b = ⟨k + 1, hk⟩ := by apply Fin.ext; dsimp only; omega
        exact hempty ⟨⟨z, hzC⟩, ha ▸ hza, hb ▸ hzb⟩
  · rcases hij with ⟨x, hxi, hxj⟩
    have hxi' : x.val ∈ closure (S.chain.link i) :=
      (continuous_subtypeVal.closure_preimage_subset _) hxi
    have hxj' : x.val ∈ closure (S.chain.link j) :=
      (continuous_subtypeVal.closure_preimage_subset _) hxj
    have hδ : 0 < 1 / (S.intervals : ℝ) := by have := S.intervals_pos; positivity
    change x.val ∈ closure (S.chart '' rectangleLink (1 / (S.intervals : ℝ)) S.height i.val) at hxi'
    change x.val ∈ closure (S.chart '' rectangleLink (1 / (S.intervals : ℝ)) S.height j.val) at hxj'
    rw [← S.chart.image_closure, closure_rectangleLink hδ S.height_pos] at hxi' hxj'
    obtain ⟨u, hu, hux⟩ := hxi'
    obtain ⟨v, hv, hvx⟩ := hxj'
    have huv : u = v := S.chart.injective (hux.trans hvx.symm)
    subst huv
    constructor
    · by_contra! h
      have hle : (j.val : ℝ) + 2 ≤ i.val := by exact_mod_cast h
      have hmul := mul_le_mul_of_nonneg_left hle hδ.le
      nlinarith [hu.1.1, hv.1.2]
    · by_contra! h
      have hle : (i.val : ℝ) + 2 ≤ j.val := by exact_mod_cast h
      have hmul := mul_le_mul_of_nonneg_left hle hδ.le
      nlinarith [hv.1.1, hu.1.2]

/-- Arbitrarily fine taut covering chains exist on the pseudo-arc. -/
theorem exists_stageChain_hasMesh {ε : ℝ} (hε : 0 < ε) :
    ∃ C : TautCoverChain PseudoArcConstruction.Space, C.HasMesh ε := by
  obtain ⟨n, hn⟩ := PseudoArcConstruction.exists_metricCrooked hε
  refine ⟨stageChain n, fun i x hx y hy ↦ hn.hasMesh i x.val hx y.val hy⟩

/-- Šura-Bura separation in a compact Hausdorff space: if a connected component of a closed set `F`
lies inside an open set `U`, then `F` splits into disjoint closed sets `H₁ ∪ H₂` with the component
inside `H₁ ⊆ U`. -/
theorem exists_clopen_separation_of_component_subset {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] {F U : Set X} (hFc : IsClosed F) (hUo : IsOpen U)
    {x : X} (hxF : x ∈ F) (hsub : connectedComponentIn F x ⊆ U) :
    ∃ H₁ H₂ : Set X, IsClosed H₁ ∧ IsClosed H₂ ∧ Disjoint H₁ H₂ ∧
      H₁ ∪ H₂ = F ∧ connectedComponentIn F x ⊆ H₁ ∧ H₁ ⊆ U := by
  have _ : CompactSpace F := isCompact_iff_compactSpace.mp hFc.isCompact
  let T : Set F := (↑) ⁻¹' Uᶜ
  have hTc : IsClosed T := hUo.isClosed_compl.preimage continuous_subtypeVal
  let ι := {s : Set F // IsClopen s ∧ (⟨x, hxF⟩ : F) ∈ s}
  have hdisj : Disjoint T (⋂ s : ι, s.val) := by
    rw [← connectedComponent_eq_iInter_isClopen, Set.disjoint_left]
    intro z hzT hzK
    have hz : (z : X) ∈ connectedComponentIn F x := by
      rw [connectedComponentIn_eq_image hxF]
      exact mem_image_of_mem _ hzK
    exact hzT (hsub hz)
  obtain ⟨u, hu⟩ := hTc.isCompact.elim_finite_subfamily_closed (fun s : ι ↦ s.val)
    (fun s ↦ s.property.1.isClosed) hdisj
  let W : Set F := ⋂ s ∈ u, s.val
  have hWcl : IsClopen W := isClopen_biInter_finset fun s _ ↦ s.property.1
  have hxW : (⟨x, hxF⟩ : F) ∈ W := mem_iInter₂.mpr fun s _ ↦ s.property.2
  refine ⟨Subtype.val '' W, Subtype.val '' Wᶜ,
    (hWcl.isClosed.isCompact.image continuous_subtypeVal).isClosed,
    (hWcl.compl.isClosed.isCompact.image continuous_subtypeVal).isClosed,
    disjoint_image_of_injective Subtype.val_injective disjoint_compl_right, ?_, ?_, ?_⟩
  · rw [← image_union, union_compl_self, image_univ, Subtype.range_coe]
  · intro y hy
    rw [connectedComponentIn_eq_image hxF] at hy
    obtain ⟨z, hz, rfl⟩ := hy
    refine ⟨z, mem_iInter₂.mpr fun s _ ↦ ?_, rfl⟩
    exact (s.property.1.connectedComponent_subset s.property.2) hz
  · rintro _ ⟨z, hzW, rfl⟩
    by_contra hzU
    exact hu.notMem_of_mem_left hzU hzW

/-- In a compact metric space, if `x, y ∈ F` (with `F` closed) can be joined by `δ`-chains in `F`
for every `δ > 0`, then `y` belongs to the connected component of `x` in `F`. -/
private theorem mem_connectedComponentIn_of_chains {X : Type*} [MetricSpace X] [CompactSpace X]
    {F : Set X} (hFc : IsClosed F) {x y : X} (hxF : x ∈ F) (hyF : y ∈ F)
    (hchain : ∀ δ > 0, ∃ (m : ℕ) (f : Fin (m + 1) → X),
      (∀ i, f i ∈ F) ∧ f 0 = x ∧ f ⟨m, Nat.lt_succ_self m⟩ = y ∧
      ∀ (i : ℕ) (hi : i < m), dist (f ⟨i, by omega⟩) (f ⟨i + 1, by omega⟩) < δ) :
    y ∈ connectedComponentIn F x := by
  by_contra hnot
  have hsub : connectedComponentIn F x ⊆ ({y}ᶜ : Set X) := fun z hz hzy ↦ hnot (hzy ▸ hz)
  obtain ⟨H₁, H₂, hH₁c, hH₂c, hdisj, hunion, hcomp, hH₁sub⟩ :=
    exists_clopen_separation_of_component_subset hFc isClosed_singleton.isOpen_compl hxF hsub
  have hxH₁ : x ∈ H₁ := hcomp (mem_connectedComponentIn hxF)
  have hyH₂ : y ∈ H₂ := by
    have hy : y ∈ H₁ ∪ H₂ := hunion.symm ▸ hyF
    exact hy.resolve_left fun hyH₁ ↦ hH₁sub hyH₁ rfl
  obtain ⟨δ, hδ, hthick⟩ := hdisj.exists_thickenings hH₁c.isCompact hH₂c
  obtain ⟨m, f, hfF, hf0, hfm, hstep⟩ := hchain δ hδ
  have hall : ∀ k : ℕ, (hk : k ≤ m) → f ⟨k, by omega⟩ ∈ H₁ := by
    intro k hk
    induction k with
    | zero => simpa only [Fin.zero_eta, hf0] using hxH₁
    | succ k ih =>
      have hk' : k < m := by omega
      have hfk : f ⟨k, by omega⟩ ∈ H₁ := ih (by omega)
      have hfk1 : f ⟨k + 1, by omega⟩ ∈ H₁ ∪ H₂ := hunion.symm ▸ hfF _
      refine hfk1.resolve_right fun hH₂ ↦ ?_
      have hmem : f ⟨k + 1, by omega⟩ ∈ Metric.thickening δ H₁ :=
        Metric.mem_thickening_iff.mpr ⟨f ⟨k, by omega⟩, hfk, by
          rw [dist_comm]; exact hstep k hk'⟩
      exact hthick.notMem_of_mem_left hmem (Metric.self_subset_thickening hδ H₂ hH₂)
  exact hdisj.notMem_of_mem_left (hfm ▸ hall m le_rfl) hyH₂

/-- A finite 1-Lipschitz walk between `Fin` types. -/
def IsWalk {M N : ℕ} (f : Fin M → Fin N) : Prop :=
  ∀ (i : ℕ) (hi : i + 1 < M),
    (f ⟨i, by omega⟩).val ≤ (f ⟨i + 1, hi⟩).val + 1 ∧
    (f ⟨i + 1, hi⟩).val ≤ (f ⟨i, by omega⟩).val + 1

/-- Any two adjacent indices under a walk differ by at most `1`. -/
theorem IsWalk.adj {M N : ℕ} {f : Fin M → Fin N} (hf : IsWalk f)
    {i j : Fin M} (hij : i.val ≤ j.val + 1) (hji : j.val ≤ i.val + 1) :
    (f i).val ≤ (f j).val + 1 ∧ (f j).val ≤ (f i).val + 1 := by
  by_cases heq : i = j
  · subst heq; omega
  rcases lt_or_gt_of_ne (Fin.val_ne_of_ne heq) with hlt | hgt
  · have hj : j = ⟨i.val + 1, by omega⟩ := by apply Fin.ext; dsimp only; omega
    rw [hj]
    exact hf i.val (by omega)
  · have hi : i = ⟨j.val + 1, by omega⟩ := by apply Fin.ext; dsimp only; omega
    rw [hi]
    have h := hf j.val (by omega)
    exact ⟨h.2, h.1⟩

/-- Discrete intermediate value theorem for 1-Lipschitz walks (upward). -/
theorem IsWalk.intermediate_up {M N : ℕ} {f : Fin M → Fin N} (hf : IsWalk f)
    {a b : Fin M} (hab : a ≤ b) {z : ℕ} (ha : (f a).val ≤ z) (hb : z ≤ (f b).val) :
    ∃ c : Fin M, a ≤ c ∧ c ≤ b ∧ (f c).val = z := by
  suffices ∀ (k : ℕ) (hk : k < M), a.val ≤ k → z ≤ (f ⟨k, hk⟩).val →
      ∃ c : Fin M, a ≤ c ∧ c ≤ ⟨k, hk⟩ ∧ (f c).val = z by
    exact this b.val b.isLt hab hb
  intro k hk hak hzk
  induction k, hak using Nat.le_induction with
  | base =>
    refine ⟨a, le_rfl, le_rfl, ?_⟩
    have hfa : (f ⟨a.val, hk⟩).val = (f a).val := rfl
    omega
  | succ k hak ih =>
    have hk' : k < M := by omega
    by_cases hzk' : z ≤ (f ⟨k, hk'⟩).val
    · obtain ⟨c, hac, hck, hcz⟩ := ih hk' hzk'
      exact ⟨c, hac, le_trans hck (show (⟨k, hk'⟩ : Fin M) ≤ ⟨k + 1, hk⟩ from Nat.le_succ k), hcz⟩
    · have hs := (hf k hk).2
      exact ⟨⟨k + 1, hk⟩, show a.val ≤ k + 1 by omega, le_rfl, by omega⟩

/-- Discrete intermediate value theorem for 1-Lipschitz walks (downward). -/
private theorem IsWalk.intermediate_down {M N : ℕ} {f : Fin M → Fin N} (hf : IsWalk f)
    {a b : Fin M} (hab : a ≤ b) {z : ℕ} (ha : z ≤ (f a).val) (hb : (f b).val ≤ z) :
    ∃ c : Fin M, a ≤ c ∧ c ≤ b ∧ (f c).val = z := by
  suffices ∀ (k : ℕ) (hk : k < M), a.val ≤ k → (f ⟨k, hk⟩).val ≤ z →
      ∃ c : Fin M, a ≤ c ∧ c ≤ ⟨k, hk⟩ ∧ (f c).val = z by
    exact this b.val b.isLt hab hb
  intro k hk hak hzk
  induction k, hak using Nat.le_induction with
  | base =>
    refine ⟨a, le_rfl, le_rfl, ?_⟩
    have hfa : (f ⟨a.val, hk⟩).val = (f a).val := rfl
    omega
  | succ k hak ih =>
    have hk' : k < M := by omega
    by_cases hzk' : (f ⟨k, hk'⟩).val ≤ z
    · obtain ⟨c, hac, hck, hcz⟩ := ih hk' hzk'
      exact ⟨c, hac, le_trans hck (show (⟨k, hk'⟩ : Fin M) ≤ ⟨k + 1, hk⟩ from Nat.le_succ k), hcz⟩
    · have hs := (hf k hk).1
      exact ⟨⟨k + 1, hk⟩, show a.val ≤ k + 1 by omega, le_rfl, by omega⟩

/-- Composition of 1-Lipschitz walks is a 1-Lipschitz walk. -/
theorem IsWalk.comp {L M N : ℕ} {g : Fin M → Fin N} {f : Fin L → Fin M}
    (hg : IsWalk g) (hf : IsWalk f) : IsWalk (g ∘ f) := fun i hi ↦ by
  have h := hf i hi
  exact hg.adj h.1 h.2

/-- Consolidating a taut covering chain along a surjective 1-Lipschitz walk yields a taut covering
chain. -/
def TautCoverChain.consolidate {X : Type*} [TopologicalSpace X]
    (E : TautCoverChain X) {M : ℕ} (hM : 0 < M)
    (ψ : Fin E.length → Fin M) (hwalk : IsWalk ψ) (hsurj : Surjective ψ) :
    TautCoverChain X where
  length := M
  length_pos := hM
  link j := ⋃ (t : Fin E.length), ⋃ (_ : ψ t = j), E.link t
  isOpen_link j := isOpen_iUnion fun t ↦ isOpen_iUnion fun _ ↦ E.isOpen_link t
  inter_nonempty i j := by
    constructor
    · rintro ⟨x, hxi, hxj⟩
      obtain ⟨t₁, ht₁, hx₁⟩ := mem_iUnion₂.mp hxi
      obtain ⟨t₂, ht₂, hx₂⟩ := mem_iUnion₂.mp hxj
      have h12 := (E.inter_nonempty t₁ t₂).mp ⟨x, hx₁, hx₂⟩
      simpa only [ht₁, ht₂] using hwalk.adj h12.1 h12.2
    · rintro ⟨hij, hji⟩
      by_cases heq : i = j
      · subst heq
        obtain ⟨t, ht⟩ := hsurj i
        obtain ⟨x, hx⟩ := E.nonempty_link t
        exact ⟨x, mem_iUnion₂.mpr ⟨t, ht, hx⟩, mem_iUnion₂.mpr ⟨t, ht, hx⟩⟩
      · obtain ⟨t₁, ht₁⟩ := hsurj i
        obtain ⟨t₂, ht₂⟩ := hsurj j
        suffices ∃ t : ℕ, ∃ ht : t + 1 < E.length,
            (ψ ⟨t, by omega⟩ = i ∧ ψ ⟨t + 1, ht⟩ = j) ∨
            (ψ ⟨t, by omega⟩ = j ∧ ψ ⟨t + 1, ht⟩ = i) by
          obtain ⟨t, ht, hcase⟩ := this
          obtain ⟨x, hx1, hx2⟩ := (E.inter_nonempty ⟨t, by omega⟩ ⟨t + 1, ht⟩).mpr
            ⟨by simp only; omega, by simp only [Std.le_refl]⟩
          rcases hcase with ⟨h1, h2⟩ | ⟨h1, h2⟩
          · exact ⟨x, mem_iUnion₂.mpr ⟨⟨t, by omega⟩, h1, hx1⟩,
              mem_iUnion₂.mpr ⟨⟨t + 1, ht⟩, h2, hx2⟩⟩
          · exact ⟨x, mem_iUnion₂.mpr ⟨⟨t + 1, ht⟩, h2, hx2⟩,
              mem_iUnion₂.mpr ⟨⟨t, by omega⟩, h1, hx1⟩⟩
        have hstep : ∀ (a b : Fin E.length) (hab : a ≤ b) (p q : Fin M),
            ψ a = p → ψ b = q → (p = i ∧ q = j ∨ p = j ∧ q = i) →
            ∃ t : ℕ, ∃ ht : t + 1 < E.length,
              (ψ ⟨t, by omega⟩ = i ∧ ψ ⟨t + 1, ht⟩ = j) ∨
              (ψ ⟨t, by omega⟩ = j ∧ ψ ⟨t + 1, ht⟩ = i) := by
          intro a b hab p q hpa hqb hpq
          -- Take the last index in [a, b] where ψ takes value p, then the next must take value q.
          let S : Finset (Fin E.length) := Finset.univ.filter (fun t ↦ a ≤ t ∧ t ≤ b ∧ ψ t = p)
          have haS : a ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _, le_rfl, hab, hpa⟩
          let t₀ := S.max' ⟨a, haS⟩
          have ht₀S := Finset.max'_mem S ⟨a, haS⟩
          obtain ⟨_, hat₀, ht₀b, hψt₀⟩ := Finset.mem_filter.mp ht₀S
          have ht₀ne : t₀ ≠ b := fun he ↦ by
            have h1 : p = q := hψt₀.symm.trans (by rw [show S.max' ⟨a, haS⟩ = b from he]; exact hqb)
            rcases hpq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
            · exact heq h1
            · exact heq h1.symm
          have ht₀lt_b : t₀.val < b.val := lt_of_le_of_ne ht₀b (Fin.val_ne_of_ne ht₀ne)
          have ht₀lt : t₀.val + 1 < E.length := by have := b.isLt; omega
          let t₁ : Fin E.length := ⟨t₀.val + 1, ht₀lt⟩
          have hnotp : ψ t₁ ≠ p := fun he ↦ by
            have ht₁S : t₁ ∈ S := Finset.mem_filter.mpr
              ⟨Finset.mem_univ _, le_trans hat₀ (show t₀ ≤ t₁ from Nat.le_succ _),
                show t₀.val + 1 ≤ b.val by omega, he⟩
            have hle := Finset.le_max' S t₁ ht₁S
            change t₀.val + 1 ≤ t₀.val at hle
            omega
          -- On [t₁, b], ψ starts at ψ t₁ ≠ p and ends at q. If ψ t₁ ≠ q, discrete IVT would hit p.
          have hψt₁ : ψ t₁ = q := by
            by_contra hnotq
            have hadj : (ψ t₀).val ≤ (ψ t₁).val + 1 ∧ (ψ t₁).val ≤ (ψ t₀).val + 1 :=
              hwalk t₀.val ht₀lt
            rw [hψt₀] at hadj
            have hval_ne_p : (ψ t₁).val ≠ p.val := Fin.val_ne_of_ne hnotp
            have hval_ne_q : (ψ t₁).val ≠ q.val := Fin.val_ne_of_ne hnotq
            have hpq_diff : (p.val + 1 = q.val) ∨ (q.val + 1 = p.val) := by
              rcases hpq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
              · have := Fin.val_ne_of_ne heq; omega
            have ht₁b : t₁ ≤ b := show t₀.val + 1 ≤ b.val by omega
            rcases hpq_diff with hpq' | hqp'
            · have hle : (ψ t₁).val ≤ p.val := by omega
              obtain ⟨c, ht₁c, hcb, hcp⟩ := hwalk.intermediate_up ht₁b hle (by omega)
              have hcS : c ∈ S := Finset.mem_filter.mpr
                ⟨Finset.mem_univ _, le_trans (le_trans hat₀ (Nat.le_succ _)) ht₁c, hcb, Fin.ext hcp⟩
              have hcle := Finset.le_max' S c hcS
              have : t₀.val + 1 ≤ c.val := ht₁c
              have : c.val ≤ t₀.val := hcle
              omega
            · have hge : p.val ≤ (ψ t₁).val := by omega
              obtain ⟨c, ht₁c, hcb, hcp⟩ := hwalk.intermediate_down ht₁b hge (by omega)
              have hcS : c ∈ S := Finset.mem_filter.mpr
                ⟨Finset.mem_univ _, le_trans (le_trans hat₀ (Nat.le_succ _)) ht₁c, hcb, Fin.ext hcp⟩
              have hcle := Finset.le_max' S c hcS
              have : t₀.val + 1 ≤ c.val := ht₁c
              have : c.val ≤ t₀.val := hcle
              omega
          refine ⟨t₀.val, ht₀lt, ?_⟩
          rcases hpq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
          · exact Or.inl ⟨hψt₀, hψt₁⟩
          · exact Or.inr ⟨hψt₀, hψt₁⟩
        rcases le_total t₁ t₂ with h12 | h21
        · exact hstep t₁ t₂ h12 i j ht₁ ht₂ (Or.inl ⟨rfl, rfl⟩)
        · exact hstep t₂ t₁ h21 j i ht₂ ht₁ (Or.inr ⟨rfl, rfl⟩)
  cover x _ := by
    obtain ⟨t, ht⟩ := E.exists_mem x
    exact mem_iUnion.mpr ⟨ψ t, mem_iUnion₂.mpr ⟨t, rfl, ht⟩⟩
  taut i j hij := by
    rcases hij with ⟨x, hxi, hxj⟩
    rw [closure_iUnion_of_finite] at hxi hxj
    obtain ⟨t₁, hx₁⟩ := mem_iUnion.mp hxi
    obtain ⟨t₂, hx₂⟩ := mem_iUnion.mp hxj
    by_cases h1 : ψ t₁ = i
    · by_cases h2 : ψ t₂ = j
      · simp only [h1, iUnion_true] at hx₁
        simp only [h2, iUnion_true] at hx₂
        have h12 := E.taut t₁ t₂ ⟨x, hx₁, hx₂⟩
        simpa only [h1, h2] using hwalk.adj h12.1 h12.2
      · simp only [h2, iUnion_of_empty, isClosed_empty, IsClosed.closure_eq,
          mem_empty_iff_false] at hx₂
    · simp only [h1, iUnion_of_empty, isClosed_empty, IsClosed.closure_eq,
        mem_empty_iff_false] at hx₁

/-- Urysohn interval coordinate of a taut covering chain on a metric space `X`.
For every `r : Fin D.length`, `D.urysohnMap ⁻¹' Ioo (r - 1) (r + 1) = D.link r`. -/
private def TautCoverChain.urysohnMap {X : Type*} [MetricSpace X]
    (D : TautCoverChain X) (x : X) : ℝ :=
  ∑ r : Fin (D.length - 1),
    let A : Set X := (⋃ (s : Fin D.length), ⋃ (_ : r.val < s.val), D.link s)ᶜ
    let B : Set X := (⋃ (s : Fin D.length), ⋃ (_ : s.val ≤ r.val), D.link s)ᶜ
    Metric.infDist x A / (Metric.infDist x A + Metric.infDist x B)

/-- Each Urysohn summand is continuous and takes values in `[0, 1]`, given points exclusively in
the first and last links. -/
private theorem TautCoverChain.urysohnTerm_props {X : Type*} [MetricSpace X]
    (D : TautCoverChain X) {x₀ x₁ : X}
    (hx₀ : ∀ s : Fin D.length, x₀ ∈ D.link s → s.val = 0)
    (hx₁ : ∀ s : Fin D.length, x₁ ∈ D.link s → s.val = D.length - 1)
    (r : Fin (D.length - 1)) :
    let A : Set X := (⋃ (s : Fin D.length), ⋃ (_ : r.val < s.val), D.link s)ᶜ
    let B : Set X := (⋃ (s : Fin D.length), ⋃ (_ : s.val ≤ r.val), D.link s)ᶜ
    let g : X → ℝ := fun x ↦ Metric.infDist x A / (Metric.infDist x A + Metric.infDist x B)
    Continuous g ∧ (∀ x, g x ∈ Icc (0 : ℝ) 1) ∧
    (∀ x, g x = 0 ↔ x ∈ A) ∧ (∀ x, g x = 1 ↔ x ∈ B) := by
  intro A B g
  have hAc : IsClosed A :=
    (isOpen_iUnion fun s ↦ isOpen_iUnion fun _ ↦ D.isOpen_link s).isClosed_compl
  have hBc : IsClosed B :=
    (isOpen_iUnion fun s ↦ isOpen_iUnion fun _ ↦ D.isOpen_link s).isClosed_compl
  have hAne : A.Nonempty := ⟨x₀, fun hx ↦ by
    obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.mp hx
    have := hx₀ s hxs; omega⟩
  have hBne : B.Nonempty := ⟨x₁, fun hx ↦ by
    obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.mp hx
    have := hx₁ s hxs; have := r.isLt; omega⟩
  have hdisj : Disjoint A B := by
    refine Set.disjoint_left.mpr fun x hxA hxB ↦ ?_
    obtain ⟨s, hxs⟩ := D.exists_mem x
    by_cases hrs : s.val ≤ r.val
    · exact hxB (mem_iUnion₂.mpr ⟨s, hrs, hxs⟩)
    · exact hxA (mem_iUnion₂.mpr ⟨s, by omega, hxs⟩)
  have hpos : ∀ x : X, 0 < Metric.infDist x A + Metric.infDist x B := fun x ↦ by
    by_contra hle
    have hle' : Metric.infDist x A + Metric.infDist x B ≤ 0 := not_lt.mp hle
    have hA0 : Metric.infDist x A = 0 :=
      le_antisymm (by linarith [Metric.infDist_nonneg (x := x) (s := B)]) Metric.infDist_nonneg
    have hB0 : Metric.infDist x B = 0 :=
      le_antisymm (by linarith [Metric.infDist_nonneg (x := x) (s := A)]) Metric.infDist_nonneg
    have hxA : x ∈ A := by rwa [← hAc.closure_eq, Metric.mem_closure_iff_infDist_zero hAne]
    have hxB : x ∈ B := by rwa [← hBc.closure_eq, Metric.mem_closure_iff_infDist_zero hBne]
    exact hdisj.notMem_of_mem_left hxA hxB
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact (Metric.continuous_infDist_pt A).div
      ((Metric.continuous_infDist_pt A).add (Metric.continuous_infDist_pt B))
      (fun x ↦ (hpos x).ne')
  · intro x
    have hA : 0 ≤ Metric.infDist x A := Metric.infDist_nonneg
    have hB : 0 ≤ Metric.infDist x B := Metric.infDist_nonneg
    exact ⟨div_nonneg hA (hpos x).le, (div_le_one (hpos x)).mpr (by linarith)⟩
  · intro x
    rw [div_eq_zero_iff]
    constructor
    · rintro (hA0 | hden)
      · rwa [← hAc.closure_eq, Metric.mem_closure_iff_infDist_zero hAne]
      · exact ((hpos x).ne' hden).elim
    · intro hxA
      exact Or.inl (Metric.infDist_zero_of_mem hxA)
  · intro x
    rw [div_eq_one_iff_eq (hpos x).ne']
    constructor
    · intro heq
      have hB0 : Metric.infDist x B = 0 := by linarith
      rwa [← hBc.closure_eq, Metric.mem_closure_iff_infDist_zero hBne]
    · intro hxB
      rw [Metric.infDist_zero_of_mem hxB, add_zero]

/-- Helper: `x ∈ D.link k` implies `D.urysohnMap x ∈ Ioo (k - 1) (k + 1)`. -/
private theorem TautCoverChain.urysohnMap_mem_Ioo_of_mem_link {X : Type*} [MetricSpace X]
    (D : TautCoverChain X) {x₀ x₁ : X}
    (hx₀ : ∀ s : Fin D.length, x₀ ∈ D.link s → s.val = 0)
    (hx₁ : ∀ s : Fin D.length, x₁ ∈ D.link s → s.val = D.length - 1)
    (hrange : ∀ x : X, D.urysohnMap x ∈ Icc (0 : ℝ) (D.length - 1 : ℕ))
    (k : Fin D.length) (x : X) (hxk : x ∈ D.link k) :
    D.urysohnMap x ∈ Ioo ((k.val : ℝ) - 1) ((k.val : ℝ) + 1) := by
  have hterm := fun r ↦ D.urysohnTerm_props hx₀ hx₁ r
  have hlt_one : ∀ r : Fin (D.length - 1), r.val + 1 < k.val →
      (let A : Set X := (⋃ (s : Fin D.length), ⋃ (_ : r.val < s.val), D.link s)ᶜ
       let B : Set X := (⋃ (s : Fin D.length), ⋃ (_ : s.val ≤ r.val), D.link s)ᶜ
       Metric.infDist x A / (Metric.infDist x A + Metric.infDist x B)) = 1 := by
    intro r hr
    exact (hterm r).2.2.2 x |>.mpr fun hx ↦ by
      obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.mp hx
      have hsk := (D.inter_nonempty s k).mp ⟨x, hxs, hxk⟩
      omega
  have hgt_zero : ∀ r : Fin (D.length - 1), k.val < r.val →
      (let A : Set X := (⋃ (s : Fin D.length), ⋃ (_ : r.val < s.val), D.link s)ᶜ
       let B : Set X := (⋃ (s : Fin D.length), ⋃ (_ : s.val ≤ r.val), D.link s)ᶜ
       Metric.infDist x A / (Metric.infDist x A + Metric.infDist x B)) = 0 := by
    intro r hr
    exact (hterm r).2.2.1 x |>.mpr fun hx ↦ by
      obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.mp hx
      have hsk := (D.inter_nonempty s k).mp ⟨x, hxs, hxk⟩
      omega
  constructor
  · by_cases hk0 : k.val = 0
    · rw [hk0]; push_cast; linarith [(hrange x).1]
    · let r₀ : Fin (D.length - 1) := ⟨k.val - 1, by have := k.isLt; omega⟩
      have hr₀_pos : 0 <
          (let A : Set X := (⋃ (s : Fin D.length), ⋃ (_ : r₀.val < s.val), D.link s)ᶜ
           let B : Set X := (⋃ (s : Fin D.length), ⋃ (_ : s.val ≤ r₀.val), D.link s)ᶜ
           Metric.infDist x A / (Metric.infDist x A + Metric.infDist x B)) := by
        refine lt_of_le_of_ne ((hterm r₀).2.1 x).1 fun hzero ↦ ?_
        have hxA := (hterm r₀).2.2.1 x |>.mp hzero.symm
        exact hxA (mem_iUnion₂.mpr ⟨k, by dsimp only [r₀]; omega, hxk⟩)
      let S : Finset (Fin (D.length - 1)) := Finset.univ.filter (fun r ↦ r.val + 1 < k.val)
      have hr₀_notS : r₀ ∉ S := by simp [S, r₀]; omega
      have hcardS : S.card = k.val - 1 := by
        have hbij : S = (Finset.range (k.val - 1)).attach.image (fun i ↦
            (⟨i.val, by have := Finset.mem_range.mp i.property; have := k.isLt; omega⟩ :
              Fin (D.length - 1))) := by
          ext r
          simp only [S, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image,
            Finset.mem_attach, Subtype.exists, Finset.mem_range]
          exact ⟨fun hr ↦ ⟨r.val, by omega, rfl⟩, fun ⟨i, hi, h⟩ ↦ by subst h; dsimp only; omega⟩
        rw [hbij, Finset.card_image_of_injective _ (fun a b hab ↦
          Subtype.ext (congrArg Fin.val hab)), Finset.card_attach, Finset.card_range]
      have hle : (∑ r ∈ insert r₀ S, _) ≤ D.urysohnMap x :=
        Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
          fun r _ _ ↦ ((hterm r).2.1 x).1
      rw [Finset.sum_insert hr₀_notS] at hle
      have hsumS : (∑ r ∈ S,
          (let A : Set X := (⋃ (s : Fin D.length), ⋃ (_ : r.val < s.val), D.link s)ᶜ
           let B : Set X := (⋃ (s : Fin D.length), ⋃ (_ : s.val ≤ r.val), D.link s)ᶜ
           Metric.infDist x A / (Metric.infDist x A + Metric.infDist x B))) =
          (k.val - 1 : ℕ) := by
        rw [Finset.sum_congr rfl (fun r hr ↦ hlt_one r (Finset.mem_filter.mp hr).2),
          Finset.sum_const, hcardS, nsmul_eq_mul, mul_one]
      rw [hsumS] at hle
      have hcast : ((k.val - 1 : ℕ) : ℝ) = (k.val : ℝ) - 1 := by
        rw [Nat.cast_sub (by omega : 1 ≤ k.val), Nat.cast_one]
      linarith
  · by_cases hkl : k.val = D.length - 1
    · rw [← hkl] at hrange
      linarith [(hrange x).2]
    · let r₁ : Fin (D.length - 1) := ⟨k.val, by have := k.isLt; omega⟩
      have hr₁_lt :
          (let A : Set X := (⋃ (s : Fin D.length), ⋃ (_ : r₁.val < s.val), D.link s)ᶜ
           let B : Set X := (⋃ (s : Fin D.length), ⋃ (_ : s.val ≤ r₁.val), D.link s)ᶜ
           Metric.infDist x A / (Metric.infDist x A + Metric.infDist x B)) < 1 := by
        refine lt_of_le_of_ne ((hterm r₁).2.1 x).2 fun hone ↦ ?_
        have hxB := (hterm r₁).2.2.2 x |>.mp hone
        exact hxB (mem_iUnion₂.mpr ⟨k, by dsimp only [r₁]; omega, hxk⟩)
      let S : Finset (Fin (D.length - 1)) := Finset.univ.filter (fun r ↦ r.val < k.val)
      have hr₁_notS : r₁ ∉ S := by simp only [Finset.mem_filter, Finset.mem_univ,
          lt_self_iff_false, and_false, not_false_eq_true, S, r₁]
      have hcardS : S.card = k.val := by
        have hbij : S = (Finset.range k.val).attach.image (fun i ↦
            (⟨i.val, by have := Finset.mem_range.mp i.property; have := k.isLt; omega⟩ :
              Fin (D.length - 1))) := by
          ext r
          simp only [S, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image,
            Finset.mem_attach, Subtype.exists, Finset.mem_range]
          exact ⟨fun hr ↦ ⟨r.val, hr, rfl⟩, fun ⟨i, hi, h⟩ ↦ by subst h; exact hi⟩
        rw [hbij, Finset.card_image_of_injective _ (fun a b hab ↦
          Subtype.ext (congrArg Fin.val hab)), Finset.card_attach, Finset.card_range]
      have heq : D.urysohnMap x = ∑ r ∈ insert r₁ S,
          (let A : Set X := (⋃ (s : Fin D.length), ⋃ (_ : r.val < s.val), D.link s)ᶜ
           let B : Set X := (⋃ (s : Fin D.length), ⋃ (_ : s.val ≤ r.val), D.link s)ᶜ
           Metric.infDist x A / (Metric.infDist x A + Metric.infDist x B)) := by
        unfold TautCoverChain.urysohnMap
        symm
        apply Finset.sum_subset (Finset.subset_univ _)
        intro r _ hrnot
        apply hgt_zero r
        simp only [Finset.mem_insert, S, Finset.mem_filter, Finset.mem_univ, true_and,
          not_or, not_lt] at hrnot
        have hne : r.val ≠ k.val := fun h ↦ hrnot.1 (Fin.ext h)
        omega
      rw [heq, Finset.sum_insert hr₁_notS]
      have hsumS : (∑ r ∈ S,
          (let A : Set X := (⋃ (s : Fin D.length), ⋃ (_ : r.val < s.val), D.link s)ᶜ
           let B : Set X := (⋃ (s : Fin D.length), ⋃ (_ : s.val ≤ r.val), D.link s)ᶜ
           Metric.infDist x A / (Metric.infDist x A + Metric.infDist x B))) ≤ (k.val : ℝ) := by
        calc ∑ r ∈ S, _ ≤ ∑ _r ∈ S, (1 : ℝ) := Finset.sum_le_sum fun r _ ↦ ((hterm r).2.1 x).2
          _ = (k.val : ℝ) := by simp only [Finset.sum_const, hcardS, nsmul_eq_mul, mul_one]
      linarith

/-- Helper: `D.urysohnMap x ∈ Ioo (k - 1) (k + 1)` implies `x ∈ D.link k`. -/
private theorem TautCoverChain.mem_link_of_urysohnMap_mem_Ioo {X : Type*} [MetricSpace X]
    (D : TautCoverChain X) {x₀ x₁ : X}
    (hx₀ : ∀ s : Fin D.length, x₀ ∈ D.link s → s.val = 0)
    (hx₁ : ∀ s : Fin D.length, x₁ ∈ D.link s → s.val = D.length - 1)
    (k : Fin D.length) (x : X)
    (hmem : D.urysohnMap x ∈ Ioo ((k.val : ℝ) - 1) ((k.val : ℝ) + 1)) :
    x ∈ D.link k := by
  have hterm := fun r ↦ D.urysohnTerm_props hx₀ hx₁ r
  by_contra hnotk
  obtain ⟨m, hxm⟩ := D.exists_mem x
  have hmk : m.val ≠ k.val := fun h ↦ hnotk (Fin.ext h ▸ hxm)
  rcases lt_or_gt_of_ne hmk with hlt | hgt
  · have hzero : ∀ r : Fin (D.length - 1), k.val - 1 ≤ r.val →
        (let A : Set X := (⋃ (s : Fin D.length), ⋃ (_ : r.val < s.val), D.link s)ᶜ
         let B : Set X := (⋃ (s : Fin D.length), ⋃ (_ : s.val ≤ r.val), D.link s)ᶜ
         Metric.infDist x A / (Metric.infDist x A + Metric.infDist x B)) = 0 := by
      intro r hr
      exact (hterm r).2.2.1 x |>.mpr fun hx ↦ by
        obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.mp hx
        have hsm := (D.inter_nonempty s m).mp ⟨x, hxs, hxm⟩
        have hs_eq : s.val = k.val := by omega
        exact hnotk (Fin.ext hs_eq ▸ hxs)
    let S : Finset (Fin (D.length - 1)) := Finset.univ.filter (fun r ↦ r.val + 1 < k.val)
    have hcardS : S.card = k.val - 1 := by
      have hbij : S = (Finset.range (k.val - 1)).attach.image (fun i ↦
          (⟨i.val, by have := Finset.mem_range.mp i.property; have := k.isLt; omega⟩ :
            Fin (D.length - 1))) := by
        ext r
        simp only [S, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image,
          Finset.mem_attach, Subtype.exists, Finset.mem_range]
        exact ⟨fun hr ↦ ⟨r.val, by omega, rfl⟩, fun ⟨i, hi, h⟩ ↦ by subst h; dsimp only; omega⟩
      rw [hbij, Finset.card_image_of_injective _ (fun a b hab ↦
        Subtype.ext (congrArg Fin.val hab)), Finset.card_attach, Finset.card_range]
    have heq : D.urysohnMap x = ∑ r ∈ S,
        (let A : Set X := (⋃ (s : Fin D.length), ⋃ (_ : r.val < s.val), D.link s)ᶜ
         let B : Set X := (⋃ (s : Fin D.length), ⋃ (_ : s.val ≤ r.val), D.link s)ᶜ
         Metric.infDist x A / (Metric.infDist x A + Metric.infDist x B)) := by
      unfold TautCoverChain.urysohnMap
      symm
      apply Finset.sum_subset (Finset.subset_univ _)
      intro r _ hrnot
      apply hzero r
      simp only [S, Finset.mem_filter, Finset.mem_univ, true_and, not_lt] at hrnot
      omega
    have hle : D.urysohnMap x ≤ (k.val - 1 : ℕ) := by
      rw [heq]
      calc ∑ r ∈ S, _ ≤ ∑ _r ∈ S, (1 : ℝ) := Finset.sum_le_sum fun r _ ↦ ((hterm r).2.1 x).2
        _ = (k.val - 1 : ℕ) := by simp only [Finset.sum_const, hcardS, nsmul_eq_mul, mul_one]
    have hcast : ((k.val - 1 : ℕ) : ℝ) = (k.val : ℝ) - 1 := by
      rw [Nat.cast_sub (by omega : 1 ≤ k.val), Nat.cast_one]
    linarith [hmem.1]
  · have hone : ∀ r : Fin (D.length - 1), r.val ≤ k.val →
        (let A : Set X := (⋃ (s : Fin D.length), ⋃ (_ : r.val < s.val), D.link s)ᶜ
         let B : Set X := (⋃ (s : Fin D.length), ⋃ (_ : s.val ≤ r.val), D.link s)ᶜ
         Metric.infDist x A / (Metric.infDist x A + Metric.infDist x B)) = 1 := by
      intro r hr
      exact (hterm r).2.2.2 x |>.mpr fun hx ↦ by
        obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.mp hx
        have hsm := (D.inter_nonempty s m).mp ⟨x, hxs, hxm⟩
        have hs_eq : s.val = k.val := by omega
        exact hnotk (Fin.ext hs_eq ▸ hxs)
    let S : Finset (Fin (D.length - 1)) := Finset.univ.filter (fun r ↦ r.val ≤ k.val)
    have hcardS : S.card = k.val + 1 := by
      have hbij : S = (Finset.range (k.val + 1)).attach.image (fun i ↦
          (⟨i.val, by have := Finset.mem_range.mp i.property; have := m.isLt; omega⟩ :
            Fin (D.length - 1))) := by
        ext r
        simp only [S, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image,
          Finset.mem_attach, Subtype.exists, Finset.mem_range]
        exact ⟨fun hr ↦ ⟨r.val, by omega, rfl⟩, fun ⟨i, hi, h⟩ ↦ by subst h; dsimp only; omega⟩
      rw [hbij, Finset.card_image_of_injective _ (fun a b hab ↦
        Subtype.ext (congrArg Fin.val hab)), Finset.card_attach, Finset.card_range]
    have hge : (k.val + 1 : ℕ) ≤ D.urysohnMap x := by
      calc ((k.val + 1 : ℕ) : ℝ)
          = ∑ r ∈ S, (1 : ℝ) := by simp only [Nat.cast_add, Nat.cast_one, Finset.sum_const, hcardS,
              nsmul_eq_mul, mul_one]
        _ = ∑ r ∈ S,
              (let A : Set X := (⋃ (s : Fin D.length), ⋃ (_ : r.val < s.val), D.link s)ᶜ
               let B : Set X := (⋃ (s : Fin D.length), ⋃ (_ : s.val ≤ r.val), D.link s)ᶜ
               Metric.infDist x A / (Metric.infDist x A + Metric.infDist x B)) :=
            (Finset.sum_congr rfl fun r hr ↦ hone r (Finset.mem_filter.mp hr).2).symm
        _ ≤ D.urysohnMap x :=
            Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
              fun r _ _ ↦ ((hterm r).2.1 x).1
    push_cast at hge
    linarith [hmem.2]

/-- Properties of the global Urysohn interval coordinate of a taut covering chain. -/
private theorem TautCoverChain.urysohnMap_props {X : Type*} [MetricSpace X] [ConnectedSpace X]
    (D : TautCoverChain X) {x₀ x₁ : X}
    (hx₀ : ∀ s : Fin D.length, x₀ ∈ D.link s → s.val = 0)
    (hx₁ : ∀ s : Fin D.length, x₁ ∈ D.link s → s.val = D.length - 1) :
    Continuous D.urysohnMap ∧
    D.urysohnMap x₀ = 0 ∧
    D.urysohnMap x₁ = (D.length - 1 : ℕ) ∧
    (∀ t ∈ Icc (0 : ℝ) (D.length - 1 : ℕ), ∃ x : X, D.urysohnMap x = t) ∧
    (∀ x : X, D.urysohnMap x ∈ Icc (0 : ℝ) (D.length - 1 : ℕ)) ∧
    (∀ (k : Fin D.length) (x : X),
      x ∈ D.link k ↔ D.urysohnMap x ∈ Ioo ((k.val : ℝ) - 1) ((k.val : ℝ) + 1)) := by
  have hterm := fun r ↦ D.urysohnTerm_props hx₀ hx₁ r
  have hcont : Continuous D.urysohnMap := by
    unfold TautCoverChain.urysohnMap
    classical
    suffices ∀ (s : Finset (Fin (D.length - 1))),
        Continuous fun x ↦ ∑ r ∈ s,
          (let A : Set X := (⋃ (s : Fin D.length), ⋃ (_ : r.val < s.val), D.link s)ᶜ
           let B : Set X := (⋃ (s : Fin D.length), ⋃ (_ : s.val ≤ r.val), D.link s)ᶜ
           Metric.infDist x A / (Metric.infDist x A + Metric.infDist x B)) from this Finset.univ
    intro s
    induction s using Finset.induction_on with
    | empty => simpa only [compl_iUnion, Finset.sum_empty] using continuous_const
    | insert a s ha ih =>
      simp_rw [Finset.sum_insert ha]
      exact (hterm a).1.add ih
  have h0 : D.urysohnMap x₀ = 0 := by
    unfold TautCoverChain.urysohnMap
    apply Finset.sum_eq_zero
    intro r _
    exact (hterm r).2.2.1 x₀ |>.mpr fun hx ↦ by
      obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.mp hx
      have := hx₀ s hxs; omega
  have h1 : D.urysohnMap x₁ = (D.length - 1 : ℕ) := by
    unfold TautCoverChain.urysohnMap
    have hones : ∀ r ∈ (Finset.univ : Finset (Fin (D.length - 1))),
        (let A : Set X := (⋃ (s : Fin D.length), ⋃ (_ : r.val < s.val), D.link s)ᶜ
         let B : Set X := (⋃ (s : Fin D.length), ⋃ (_ : s.val ≤ r.val), D.link s)ᶜ
         Metric.infDist x₁ A / (Metric.infDist x₁ A + Metric.infDist x₁ B)) = 1 := by
      intro r _
      exact (hterm r).2.2.2 x₁ |>.mpr fun hx ↦ by
        obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.mp hx
        have := hx₁ s hxs; have := r.isLt; omega
    rw [Finset.sum_congr rfl hones, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul, mul_one]
  have hrange : ∀ x : X, D.urysohnMap x ∈ Icc (0 : ℝ) (D.length - 1 : ℕ) := fun x ↦ by
    unfold TautCoverChain.urysohnMap
    constructor
    · exact Finset.sum_nonneg fun r _ ↦ ((hterm r).2.1 x).1
    · calc ∑ r : Fin (D.length - 1), _
          ≤ ∑ _r : Fin (D.length - 1), (1 : ℝ) :=
            Finset.sum_le_sum fun r _ ↦ ((hterm r).2.1 x).2
        _ = (D.length - 1 : ℕ) := by simp only [Finset.sum_const, Finset.card_univ,
            Fintype.card_fin, nsmul_eq_mul, mul_one]
  have hsurj : ∀ t ∈ Icc (0 : ℝ) (D.length - 1 : ℕ), ∃ x : X, D.urysohnMap x = t := fun t ht ↦
    (isPreconnected_range hcont).Icc_subset ⟨x₀, h0⟩ ⟨x₁, h1⟩ ht
  exact ⟨hcont, h0, h1, hsurj, hrange, fun k x ↦
    ⟨D.urysohnMap_mem_Ioo_of_mem_link hx₀ hx₁ hrange k x,
     D.mem_link_of_urysohnMap_mem_Ioo hx₀ hx₁ k x⟩⟩

/-- Factor-10 subdivision of a taut covering chain `D` via its Urysohn coordinate: every link `a`
within `8` of `10 * r` has closure inside `D.link r`. -/
theorem TautCoverChain.exists_factor10_subdivision {X : Type*} [MetricSpace X]
    [ConnectedSpace X] (D : TautCoverChain X) (hD : 2 ≤ D.length) {x₀ x₁ : X}
    (hx₀ : ∀ s : Fin D.length, x₀ ∈ D.link s → s.val = 0)
    (hx₁ : ∀ s : Fin D.length, x₁ ∈ D.link s → s.val = D.length - 1) :
    ∃ G : TautCoverChain X,
      G.length = 10 * (D.length - 1) + 1 ∧
      (∀ s : Fin G.length, x₀ ∈ G.link s → s.val = 0) ∧
      (∀ s : Fin G.length, x₁ ∈ G.link s → s.val = G.length - 1) ∧
      (∀ (a : Fin G.length) (r : Fin D.length),
        10 * r.val ≤ a.val + 8 → a.val ≤ 10 * r.val + 8 →
        closure (G.link a) ⊆ D.link r) := by
  obtain ⟨hcont, h0, h1, hsurj, hrange, hpre⟩ := D.urysohnMap_props hx₀ hx₁
  let N := D.length - 1
  have hN : 1 ≤ N := by omega
  let L := 10 * N + 1
  let linkFn : Fin L → Set X := fun a ↦
    D.urysohnMap ⁻¹' Ioo (((a.val : ℝ) - 3 / 4) / 10) (((a.val : ℝ) + 3 / 4) / 10)
  let G : TautCoverChain X :=
    { length := L
      length_pos := Nat.succ_pos _
      link := linkFn
      isOpen_link := fun a ↦ isOpen_Ioo.preimage hcont
      inter_nonempty := fun a b ↦ by
        constructor
        · rintro ⟨x, hxa, hxb⟩
          dsimp only [linkFn] at hxa hxb
          constructor
          · by_contra! h
            have h' : (b.val : ℝ) + 2 ≤ a.val := by exact_mod_cast h
            linarith [hxa.1, hxb.2]
          · by_contra! h
            have h' : (a.val : ℝ) + 2 ≤ b.val := by exact_mod_cast h
            linarith [hxb.1, hxa.2]
        · rintro ⟨hab, hba⟩
          let t : ℝ := ((a.val : ℝ) + (b.val : ℝ)) / 20
          have ht : t ∈ Icc (0 : ℝ) (N : ℝ) := by
            have ha : (a.val : ℝ) ≤ 10 * (N : ℝ) := by
              have := a.isLt; exact_mod_cast (show a.val ≤ 10 * N by omega)
            have hb : (b.val : ℝ) ≤ 10 * (N : ℝ) := by
              have := b.isLt; exact_mod_cast (show b.val ≤ 10 * N by omega)
            exact ⟨by positivity, by dsimp only [t]; linarith⟩
          obtain ⟨x, hx⟩ := hsurj t (by simpa only [mem_Icc, N] using ht)
          have hab' : (a.val : ℝ) ≤ b.val + 1 := by exact_mod_cast hab
          have hba' : (b.val : ℝ) ≤ a.val + 1 := by exact_mod_cast hba
          refine ⟨x, ?_, ?_⟩
          · change D.urysohnMap x ∈ Ioo _ _
            rw [hx]; dsimp [t]; constructor <;> linarith
          · change D.urysohnMap x ∈ Ioo _ _
            rw [hx]; dsimp [t]; constructor <;> linarith
      cover := fun x _ ↦ by
        have hx := hrange x
        have hδ : (0 : ℝ) < 1 / 10 := by norm_num
        have hx' : D.urysohnMap x ∈ Icc (0 : ℝ) ((1 / 10 : ℝ) * (10 * N : ℕ)) := by
          refine ⟨hx.1, ?_⟩
          have hmul : (1 / 10 : ℝ) * (10 * N : ℕ) = (N : ℝ) := by push_cast; ring
          rw [hmul]; exact hx.2
        obtain ⟨a, ha⟩ := exists_nearby_rectangle_center (10 * N) hδ hx'
        have ha' := abs_le.mp ha
        refine mem_iUnion.mpr ⟨a, ?_⟩
        dsimp only [linkFn]
        constructor <;> linarith [ha'.1, ha'.2]
      taut := fun a b ⟨x, hxa, hxb⟩ ↦ by
        have hcl : ∀ c : Fin L, closure (linkFn c) ⊆
            D.urysohnMap ⁻¹' Icc (((c.val : ℝ) - 3 / 4) / 10) (((c.val : ℝ) + 3 / 4) / 10) :=
          fun c ↦ closure_minimal (fun y hy ↦ ⟨hy.1.le, hy.2.le⟩) (isClosed_Icc.preimage hcont)
        have ha := hcl a hxa
        have hb := hcl b hxb
        constructor
        · by_contra! h
          have h' : (b.val : ℝ) + 2 ≤ a.val := by exact_mod_cast h
          linarith [ha.1, hb.2]
        · by_contra! h
          have h' : (a.val : ℝ) + 2 ≤ b.val := by exact_mod_cast h
          linarith [hb.1, ha.2] }
  refine ⟨G, rfl, ?_, ?_, ?_⟩
  · intro s hs
    change D.urysohnMap x₀ ∈ Ioo _ _ at hs
    rw [h0] at hs
    by_contra hne
    have h1s : (1 : ℝ) ≤ s.val := by exact_mod_cast (show 1 ≤ s.val by omega)
    linarith [hs.1]
  · intro s hs
    change D.urysohnMap x₁ ∈ Ioo _ _ at hs
    rw [h1] at hs
    by_contra hne
    change s.val ≠ 10 * N at hne
    have hs' : (s.val : ℝ) + 1 ≤ 10 * (N : ℝ) := by
      have hsLt : s.val < 10 * N + 1 := s.isLt
      exact_mod_cast (show s.val + 1 ≤ 10 * N by omega)
    have hNcast : ((D.length - 1 : ℕ) : ℝ) = (N : ℝ) := rfl
    rw [hNcast] at hs
    linarith [hs.2]
  · intro a r h1' h2' x hx
    have hcl : closure (G.link a) ⊆
        D.urysohnMap ⁻¹' Icc (((a.val : ℝ) - 3 / 4) / 10) (((a.val : ℝ) + 3 / 4) / 10) :=
      closure_minimal (fun y hy ↦ ⟨hy.1.le, hy.2.le⟩) (isClosed_Icc.preimage hcont)
    have hx' := hcl hx
    rw [hpre r x]
    have h1r : 10 * (r.val : ℝ) ≤ (a.val : ℝ) + 8 := by exact_mod_cast h1'
    have h2r : (a.val : ℝ) ≤ 10 * (r.val : ℝ) + 8 := by exact_mod_cast h2'
    constructor <;> linarith [hx'.1, hx'.2]

/-- Build a taut covering chain from a continuous surjection `f : X → [0, R]` and a strictly
increasing grid `τ : Fin M → ℝ` with `τ 0 = 0` and `τ (M - 1) = R`. -/
private theorem exists_tautCoverChain_of_grid {X : Type*} [TopologicalSpace X]
    {f : X → ℝ} (hf : Continuous f) {R : ℝ} {x₀ x₁ : X}
    (hf0 : f x₀ = 0) (hf1 : f x₁ = R)
    (hsurj : ∀ t ∈ Icc (0 : ℝ) R, ∃ x : X, f x = t)
    (hrange : ∀ x : X, f x ∈ Icc (0 : ℝ) R)
    {M : ℕ} (hM : 2 ≤ M) (τ : Fin M → ℝ) (hτ_strict : StrictMono τ)
    (hτ0 : τ ⟨0, by omega⟩ = 0) (hτ1 : τ ⟨M - 1, by omega⟩ = R) :
    ∃ (C : TautCoverChain X) (hClen : C.length = M),
      (∀ k : Fin C.length, x₀ ∈ C.link k → k.val = 0) ∧
      (∀ k : Fin C.length, x₁ ∈ C.link k → k.val = C.length - 1) ∧
      (∀ j : Fin C.length,
        closure (C.link j) ⊆ f ⁻¹' Icc
          (if hj : j.val = 0 then -1
           else (2 * τ ⟨j.val - 1, by have := j.isLt; omega⟩ +
             τ ⟨j.val, by have := j.isLt; omega⟩) / 3)
          (if hj : j.val = M - 1 then R + 1
           else (τ ⟨j.val, by have := j.isLt; omega⟩ +
             2 * τ ⟨j.val + 1, by have := j.isLt; omega⟩) / 3)) := by
  let Lbd : Fin M → ℝ := fun j ↦
    if hj : j.val = 0 then -1 else (2 * τ ⟨j.val - 1, by omega⟩ + τ j) / 3
  let Rbd : Fin M → ℝ := fun j ↦
    if hj : j.val = M - 1 then R + 1 else (τ j + 2 * τ ⟨j.val + 1, by omega⟩) / 3
  have hL_lt_τ : ∀ j : Fin M, Lbd j < τ j := fun j ↦ by
    dsimp only [dite_eq_ite, Lbd]
    split_ifs with hj
    · have : j = ⟨0, by omega⟩ := Fin.ext hj
      rw [this, hτ0]; norm_num
    · have hlt : τ ⟨j.val - 1, by omega⟩ < τ j := hτ_strict (by change j.val - 1 < j.val; omega)
      linarith
  have hτ_lt_R : ∀ j : Fin M, τ j < Rbd j := fun j ↦ by
    dsimp only [Rbd]
    split_ifs with hj
    · have : j = ⟨M - 1, by omega⟩ := Fin.ext hj
      rw [this, hτ1]; linarith
    · have hlt : τ j < τ ⟨j.val + 1, by omega⟩ := hτ_strict (by change j.val < j.val + 1; omega)
      linarith
  have hR_lt_L : ∀ a b : Fin M, a.val + 2 ≤ b.val → Rbd a < Lbd b := by
    intro a b hab
    have ha_ne : a.val ≠ M - 1 := by have := b.isLt; omega
    have hb_ne : b.val ≠ 0 := by omega
    have hRa : Rbd a = (τ a + 2 * τ ⟨a.val + 1, by omega⟩) / 3 := by
      dsimp only [Rbd]; simp only [ha_ne, ↓reduceDIte]
    have hLb : Lbd b = (2 * τ ⟨b.val - 1, by omega⟩ + τ b) / 3 := by
      dsimp only [dite_eq_ite, Lbd]; simp only [hb_ne, ↓reduceIte]
    rw [hRa, hLb]
    have h1' : τ a < τ ⟨a.val + 1, by omega⟩ := hτ_strict (by change a.val < a.val + 1; omega)
    have h2' : τ ⟨a.val + 1, by omega⟩ ≤ τ ⟨b.val - 1, by omega⟩ :=
      hτ_strict.monotone (by change a.val + 1 ≤ b.val - 1; omega)
    have h3' : τ ⟨b.val - 1, by omega⟩ < τ b := hτ_strict (by change b.val - 1 < b.val; omega)
    linarith
  let linkFn : Fin M → Set X := fun j ↦ f ⁻¹' Ioo (Lbd j) (Rbd j)
  let C : TautCoverChain X :=
    { length := M
      length_pos := by omega
      link := linkFn
      isOpen_link := fun j ↦ isOpen_Ioo.preimage hf
      inter_nonempty := fun a b ↦ by
        constructor
        · rintro ⟨x, hxa, hxb⟩
          constructor
          · by_contra! h
            have := hR_lt_L b a (by omega)
            linarith [hxa.1, hxb.2]
          · by_contra! h
            have := hR_lt_L a b (by omega)
            linarith [hxb.1, hxa.2]
        · rintro ⟨hab, hba⟩
          by_cases heq : a = b
          · subst heq
            have hτa : τ a ∈ Icc (0 : ℝ) R := by
              refine ⟨?_, ?_⟩
              · rw [← hτ0]; exact hτ_strict.monotone (Nat.zero_le _)
              · rw [← hτ1]
                exact hτ_strict.monotone (by change a.val ≤ M - 1; have := a.isLt; omega)
            obtain ⟨x, hx⟩ := hsurj (τ a) hτa
            exact ⟨x, by change f x ∈ Ioo _ _; rw [hx]; exact ⟨hL_lt_τ a, hτ_lt_R a⟩,
              by change f x ∈ Ioo _ _; rw [hx]; exact ⟨hL_lt_τ a, hτ_lt_R a⟩⟩
          · suffices hstep : ∀ (k : ℕ) (hk : k + 1 < M),
                (linkFn ⟨k, by omega⟩ ∩ linkFn ⟨k + 1, hk⟩).Nonempty by
              rcases lt_or_gt_of_ne (Fin.val_ne_of_ne heq) with hlt | hgt
              · have hb' : b = ⟨a.val + 1, by omega⟩ := Fin.ext (by dsimp only; omega)
                rw [hb']; exact hstep a.val (by omega)
              · have ha' : a = ⟨b.val + 1, by omega⟩ := Fin.ext (by dsimp only; omega)
                rw [ha', inter_comm]; exact hstep b.val (by omega)
            intro k hk
            let a' : Fin M := ⟨k, by omega⟩
            let b' : Fin M := ⟨k + 1, hk⟩
            let t : ℝ := (τ a' + τ b') / 2
            have hab' : τ a' < τ b' := hτ_strict (by change k < k + 1; omega)
            have ht : t ∈ Icc (0 : ℝ) R := by
              have h0le : 0 ≤ τ a' := by rw [← hτ0]; exact hτ_strict.monotone (Nat.zero_le _)
              have hleR : τ b' ≤ R := by
                rw [← hτ1]; exact hτ_strict.monotone (by change k + 1 ≤ M - 1; omega)
              exact ⟨by dsimp only [t]; linarith, by dsimp only [t]; linarith⟩
            obtain ⟨x, hx⟩ := hsurj t ht
            have hRa' : Rbd a' = (τ a' + 2 * τ b') / 3 := by
              dsimp only [Rbd, a']; split_ifs with h
              · omega
              · rfl
            have hLb' : Lbd b' = (2 * τ a' + τ b') / 3 := by dsimp only [dite_eq_ite,
                Nat.add_eq_zero_iff, one_ne_zero, and_false, ↓dreduceIte, Nat.add_one_sub_one, Lbd,
                b']
            refine ⟨x, ?_, ?_⟩
            · change f x ∈ Ioo _ _; rw [hx, hRa']
              exact ⟨lt_trans (hL_lt_τ a') (by dsimp [t]; linarith), by dsimp [t]; linarith⟩
            · change f x ∈ Ioo _ _; rw [hx, hLb']
              exact ⟨by dsimp [t]; linarith, lt_trans (by dsimp [t]; linarith) (hτ_lt_R b')⟩
      cover := fun x _ ↦ by
        let t := f x
        have ht : t ∈ Icc (0 : ℝ) R := hrange x
        let S : Finset (Fin M) := Finset.univ.filter (fun j ↦ τ j ≤ t)
        have h0S : (⟨0, by omega⟩ : Fin M) ∈ S :=
          Finset.mem_filter.mpr ⟨Finset.mem_univ _, by rw [hτ0]; exact ht.1⟩
        let j := S.max' ⟨⟨0, by omega⟩, h0S⟩
        have hjle : τ j ≤ t := (Finset.mem_filter.mp (Finset.max'_mem S ⟨_, h0S⟩)).2
        by_cases hjlast : j.val = M - 1
        · refine mem_iUnion.mpr ⟨j, ?_⟩
          have hj_eq : j = ⟨M - 1, by omega⟩ := Fin.ext hjlast
          have htj : t = τ j := le_antisymm (by rw [hj_eq, hτ1]; exact ht.2) hjle
          change t ∈ Ioo (Lbd j) (Rbd j)
          rw [htj]; exact ⟨hL_lt_τ j, hτ_lt_R j⟩
        · let j1 : Fin M := ⟨j.val + 1, by have := j.isLt; omega⟩
          have hlt_j1 : t < τ j1 := by
            by_contra hle
            have hj1S : j1 ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _, not_lt.mp hle⟩
            have hle' : j.val + 1 ≤ j.val := Finset.le_max' S j1 hj1S
            omega
          have hRj : Rbd j = (τ j + 2 * τ j1) / 3 := by
            dsimp only [Rbd]; simp only [hjlast, ↓reduceDIte, j1]
          have hLj1 : Lbd j1 = (2 * τ j + τ j1) / 3 := by dsimp only [dite_eq_ite,
              Nat.add_eq_zero_iff, one_ne_zero, and_false, ↓dreduceIte, Nat.add_one_sub_one,
              Fin.eta, Lbd, j1]
          by_cases hmid : t < Rbd j
          · refine mem_iUnion.mpr ⟨j, ?_⟩
            change t ∈ Ioo (Lbd j) (Rbd j)
            exact ⟨lt_of_lt_of_le (hL_lt_τ j) hjle, hmid⟩
          · refine mem_iUnion.mpr ⟨j1, ?_⟩
            change t ∈ Ioo (Lbd j1) (Rbd j1)
            have hτlt : τ j < τ j1 := hτ_strict (by change j.val < j.val + 1; omega)
            exact ⟨by rw [hLj1]; rw [hRj] at hmid; linarith, lt_trans hlt_j1 (hτ_lt_R j1)⟩
      taut := fun a b ⟨x, hxa, hxb⟩ ↦ by
        have hcl : ∀ c : Fin M, closure (linkFn c) ⊆ f ⁻¹' Icc (Lbd c) (Rbd c) :=
          fun c ↦ closure_minimal (fun y hy ↦ ⟨hy.1.le, hy.2.le⟩) (isClosed_Icc.preimage hf)
        have ha := hcl a hxa
        have hb := hcl b hxb
        constructor
        · by_contra! h
          have := hR_lt_L b a (by omega)
          linarith [ha.1, hb.2]
        · by_contra! h
          have := hR_lt_L a b (by omega)
          linarith [hb.1, ha.2] }
  refine ⟨C, rfl, ?_, ?_, ?_⟩
  · intro k hk
    have hkLt : k.val < M := k.isLt
    change f x₀ ∈ Ioo (Lbd k) (Rbd k) at hk
    rw [hf0] at hk
    by_contra hk0
    have hL : Lbd k = (2 * τ ⟨k.val - 1, by omega⟩ + τ k) / 3 := by
      dsimp only [dite_eq_ite, Lbd]; simp only [hk0, ↓reduceIte]
    have hge : 0 ≤ τ ⟨k.val - 1, by omega⟩ := by
      rw [← hτ0]; exact hτ_strict.monotone (Nat.zero_le _)
    have hgt : 0 < τ k := by
      rw [← hτ0]; exact hτ_strict (by change 0 < k.val; omega)
    rw [hL] at hk
    linarith [hk.1]
  · intro k hk
    have hkLt : k.val < M := k.isLt
    change f x₁ ∈ Ioo (Lbd k) (Rbd k) at hk
    rw [hf1] at hk
    by_contra hkl
    have hkNe : k.val ≠ M - 1 := hkl
    have hR : Rbd k = (τ k + 2 * τ ⟨k.val + 1, by omega⟩) / 3 := by
      dsimp only [Rbd]; simp only [hkNe, ↓reduceDIte]
    have hlt : τ k < R := calc
      τ k < τ ⟨M - 1, by omega⟩ := hτ_strict (by change k.val < M - 1; omega)
      _ = R := hτ1
    have hle : τ ⟨k.val + 1, by omega⟩ ≤ R := calc
      τ ⟨k.val + 1, by omega⟩ ≤ τ ⟨M - 1, by omega⟩ :=
        hτ_strict.monotone (by change k.val + 1 ≤ M - 1; omega)
      _ = R := hτ1
    rw [hR] at hk
    linarith [hk.2]
  · intro j
    exact closure_minimal (fun y hy ↦ ⟨hy.1.le, hy.2.le⟩) (isClosed_Icc.preimage hf)

/-- Monotone subdivision of a taut covering chain `D` along any monotone surjective 1-Lipschitz
walk `s : Fin M → Fin D.length`. -/
theorem TautCoverChain.exists_monotone_subdivision {X : Type*} [MetricSpace X]
    [ConnectedSpace X] (D : TautCoverChain X) (hD : 2 ≤ D.length) {x₀ x₁ : X}
    (hx₀ : ∀ k : Fin D.length, x₀ ∈ D.link k → k.val = 0)
    (hx₁ : ∀ k : Fin D.length, x₁ ∈ D.link k → k.val = D.length - 1)
    {M : ℕ} (hM : 2 ≤ M) (s : Fin M → Fin D.length)
    (hmono : Monotone s) (hwalk : IsWalk s)
    (hs0 : (s ⟨0, by omega⟩).val = 0)
    (hs1 : (s ⟨M - 1, by omega⟩).val = D.length - 1) :
    ∃ (C : TautCoverChain X) (hClen : C.length = M),
      (∀ k : Fin C.length, x₀ ∈ C.link k → k.val = 0) ∧
      (∀ k : Fin C.length, x₁ ∈ C.link k → k.val = C.length - 1) ∧
      (∀ (j : Fin C.length),
        closure (C.link j) ⊆ D.link (s ⟨j.val, by have := j.isLt; omega⟩)) := by
  obtain ⟨hcont, h0, h1, hsurj, hrange, hpre⟩ := D.urysohnMap_props hx₀ hx₁
  let N := D.length - 1
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (show 0 < N by omega)
  have hM1pos : (0 : ℝ) < (M - 1 : ℕ) := by exact_mod_cast (show 0 < M - 1 by omega)
  have hNM : N ≤ M - 1 := by
    have hstep : ∀ k : ℕ, (hk : k < M) → (s ⟨k, hk⟩).val ≤ k := by
      intro k hk
      induction k with
      | zero => exact hs0.le
      | succ k ih =>
        have h2 := (hwalk k hk).2
        have h1' := ih (by omega)
        omega
    have := hstep (M - 1) (by omega)
    omega
  let lam : ℝ := 1 / (4 * (M : ℝ))
  have hlam_pos : 0 < lam := by dsimp only [lam]; positivity
  have hlam_lt : lam < 1 := by
    dsimp only [lam]
    have hM2 : (2 : ℝ) ≤ M := by exact_mod_cast hM
    rw [div_lt_one (by positivity)]; linarith only [hM2]
  let τ : Fin M → ℝ := fun j ↦
    (1 - lam) * (s j).val + lam * ((j.val : ℝ) / ((M - 1 : ℕ) : ℝ)) * (N : ℝ)
  have hτ0 : τ ⟨0, by omega⟩ = 0 := by simp only [hs0, CharP.cast_eq_zero, mul_zero, zero_div,
      zero_mul, add_zero, τ]
  have hτ1 : τ ⟨M - 1, by omega⟩ = (N : ℝ) := by
    dsimp only [τ]
    rw [hs1, div_self hM1pos.ne', mul_one]
    change (1 - lam) * (N : ℝ) + lam * (N : ℝ) = (N : ℝ)
    ring
  have hτ_strict : StrictMono τ := by
    intro a b hab
    have hsab : ((s a).val : ℝ) ≤ (s b).val := by exact_mod_cast hmono hab.le
    have hab' : (a.val : ℝ) < b.val := by exact_mod_cast hab
    have h1' : (1 - lam) * (s a).val ≤ (1 - lam) * (s b).val :=
      mul_le_mul_of_nonneg_left hsab (sub_nonneg.mpr hlam_lt.le)
    have h2' : lam * ((a.val : ℝ) / ((M - 1 : ℕ) : ℝ)) * (N : ℝ) <
        lam * ((b.val : ℝ) / ((M - 1 : ℕ) : ℝ)) * (N : ℝ) := by
      have hdiv : (a.val : ℝ) / ((M - 1 : ℕ) : ℝ) < (b.val : ℝ) / ((M - 1 : ℕ) : ℝ) :=
        div_lt_div_of_pos_right hab' hM1pos
      exact mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left hdiv hlam_pos) hNpos
    exact add_lt_add_of_le_of_lt h1' h2'
  have hτ_near : ∀ j : Fin M, |τ j - (s j).val| < 1 / 4 := by
    intro j
    have heq : τ j - (s j).val =
        lam * (((j.val : ℝ) / ((M - 1 : ℕ) : ℝ)) * (N : ℝ) - (s j).val) := by
      dsimp only [τ]; ring
    rw [heq, abs_mul, abs_of_pos hlam_pos]
    have h1' : (0 : ℝ) ≤ ((j.val : ℝ) / ((M - 1 : ℕ) : ℝ)) * (N : ℝ) := by positivity
    have h2' : ((j.val : ℝ) / ((M - 1 : ℕ) : ℝ)) * (N : ℝ) ≤ N := by
      have hj : (j.val : ℝ) ≤ (M - 1 : ℕ) := by
        have := j.isLt; exact_mod_cast (show j.val ≤ M - 1 by omega)
      have hle : (j.val : ℝ) / ((M - 1 : ℕ) : ℝ) ≤ 1 := (div_le_one hM1pos).mpr hj
      exact (mul_le_mul_of_nonneg_right hle hNpos.le).trans_eq (one_mul _)
    have h3' : (0 : ℝ) ≤ (s j).val := Nat.cast_nonneg _
    have h4' : ((s j).val : ℝ) ≤ N := by
      have := (s j).isLt; exact_mod_cast (show (s j).val ≤ N by omega)
    have habs : |((j.val : ℝ) / ((M - 1 : ℕ) : ℝ)) * (N : ℝ) - (s j).val| ≤ N :=
      abs_le.mpr ⟨by linarith only [h1', h4'], by linarith only [h2', h3']⟩
    have hNM' : (N : ℝ) < (M : ℝ) := by exact_mod_cast (show N < M by omega)
    have hmul : lam * (N : ℝ) < 1 / 4 := by
      dsimp only [lam]
      have hMpos : (0 : ℝ) < M := by positivity
      calc 1 / (4 * (M : ℝ)) * (N : ℝ) < 1 / (4 * (M : ℝ)) * (M : ℝ) :=
            mul_lt_mul_of_pos_left hNM' (by positivity)
        _ = 1 / 4 := by field_simp
    exact (mul_le_mul_of_nonneg_left habs hlam_pos.le).trans_lt hmul
  obtain ⟨C, hClen, hCx₀, hCx₁, hCcl⟩ :=
    exists_tautCoverChain_of_grid hcont h0 h1 hsurj hrange hM τ hτ_strict hτ0 hτ1
  refine ⟨C, hClen, hCx₀, hCx₁, fun j x hx ↦ ?_⟩
  let jM : Fin M := ⟨j.val, by have := j.isLt; omega⟩
  have hxI := hCcl j hx
  have hxr := hrange x
  rw [hpre (s jM) x]
  have hnj := abs_lt.mp (hτ_near jM)
  constructor
  · by_cases hj0 : j.val = 0
    · have hj_eq : jM = ⟨0, by omega⟩ := Fin.ext hj0
      rw [hj_eq, hs0]; push_cast; linarith only [hxr.1]
    · have hL : (2 * τ ⟨j.val - 1, by have := j.isLt; omega⟩ + τ jM) / 3 ≤ D.urysohnMap x := by
        have h := hxI.1; simpa only [ge_iff_le, hj0, ↓reduceDIte] using h
      have hnj1 := abs_lt.mp (hτ_near ⟨j.val - 1, by omega⟩)
      have hstep := (hwalk (j.val - 1) (by have := j.isLt; omega)).2
      have hjs : (s jM).val ≤ (s ⟨j.val - 1, by omega⟩).val + 1 := by
        have : (⟨j.val - 1 + 1, by have := j.isLt; omega⟩ : Fin M) = jM :=
          Fin.ext (by dsimp only [jM]; omega)
        simpa only [ge_iff_le, this] using hstep
      have hjs' : ((s jM).val : ℝ) ≤ (s ⟨j.val - 1, by omega⟩).val + 1 := by exact_mod_cast hjs
      linarith only [hL, hnj.1, hnj1.1, hjs']
  · by_cases hjl : j.val = M - 1
    · have hj_eq : jM = ⟨M - 1, by omega⟩ := Fin.ext hjl
      rw [hj_eq, hs1]; change D.urysohnMap x < (N : ℝ) + 1; linarith only [hxr.2]
    · have hR : D.urysohnMap x ≤
          (τ jM + 2 * τ ⟨j.val + 1, by have := j.isLt; omega⟩) / 3 := by
        have h := hxI.2; simpa only [ge_iff_le, hjl, ↓reduceDIte] using h
      have hnj1 := abs_lt.mp (hτ_near ⟨j.val + 1, by have := j.isLt; omega⟩)
      have hstep := (hwalk j.val (by have := j.isLt; omega)).2
      have hjs' : ((s ⟨j.val + 1, by have := j.isLt; omega⟩).val : ℝ) ≤ (s jM).val + 1 := by
        exact_mod_cast hstep
      linarith only [hR, hnj.2, hnj1.2, hjs']

/-! ### 3. Automatic 2-crookedness of fine chains -/

/-- A finite 1-Lipschitz walk `w` is 2-crooked if every passage of height at least `4` visits
within `2` of the far endpoint before returning within `2` of the near endpoint. -/
def TwoCrooked {L N : ℕ} (w : Fin L → Fin N) : Prop :=
  ∀ a b : Fin L, a ≤ b →
    ((w a).val + 4 ≤ (w b).val →
      ∃ u v : Fin L, a ≤ u ∧ u ≤ v ∧ v ≤ b ∧
        (w b).val ≤ (w u).val + 2 ∧ (w v).val ≤ (w a).val + 2) ∧
    ((w b).val + 4 ≤ (w a).val →
      ∃ u v : Fin L, a ≤ u ∧ u ≤ v ∧ v ≤ b ∧
        (w u).val ≤ (w b).val + 2 ∧ (w a).val ≤ (w v).val + 2)

/-- Positive separation between closures of non-adjacent links of a taut chain on a compact metric
space, plus Lebesgue-number closure refinement for sufficiently fine chains. -/
theorem TautCoverChain.exists_fine_refinement_walk {X : Type*} [MetricSpace X]
    [CompactSpace X] (D : TautCoverChain X) :
    ∃ δ > 0, ∀ (E : TautCoverChain X), E.HasMesh δ →
      ∃ w : Fin E.length → Fin D.length,
        IsWalk w ∧
        (∀ t : Fin E.length, closure (E.link t) ⊆ D.link (w t)) ∧
        (∀ (x : X) (t : Fin E.length) (k : Fin D.length),
          x ∈ E.link t → (∀ s : Fin D.length, x ∈ D.link s → s = k) → w t = k) := by
  obtain ⟨δ₀, hδ₀, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun i : Fin D.length ↦ D.isOpen_link i) D.cover
  refine ⟨δ₀ / 4, by positivity, fun E hEmesh ↦ ?_⟩
  have hclose : ∀ t : Fin E.length, ∃ k : Fin D.length, closure (E.link t) ⊆ D.link k := by
    intro t
    obtain ⟨x, hxt⟩ := E.nonempty_link t
    obtain ⟨k, hk⟩ := hleb x (mem_univ x)
    refine ⟨k, fun y hy ↦ hk ?_⟩
    rw [Metric.mem_ball]
    obtain ⟨z, hzE, hzy⟩ := Metric.mem_closure_iff.mp hy (δ₀ / 4) (by positivity)
    have hzx : dist z x < δ₀ / 4 := hEmesh t z hzE x hxt
    have htri := dist_triangle y z x
    linarith
  choose w hw using hclose
  refine ⟨w, ?_, hw, ?_⟩
  · intro i hi
    obtain ⟨x, hx1, hx2⟩ := (E.inter_nonempty ⟨i, by omega⟩ ⟨i + 1, hi⟩).mpr
      ⟨by simp only; omega, by simp only [Std.le_refl]⟩
    exact (D.inter_nonempty (w ⟨i, by omega⟩) (w ⟨i + 1, hi⟩)).mp
      ⟨x, hw _ (subset_closure hx1), hw _ (subset_closure hx2)⟩
  · intro x t k hxt huniq
    exact huniq (w t) (hw t (subset_closure hxt))

/-- Helper: if a sequence of vanishing-mesh chain segments `[p k, q k]` stays inside a closed set
`F` and endpoints converge to `x` and `y`, then `y ∈ connectedComponentIn F x`. -/
private theorem mem_connectedComponentIn_of_chain_segments {X : Type*} [MetricSpace X]
    [CompactSpace X] {F : Set X} (hFc : IsClosed F) {x y : X} (hxF : x ∈ F) (hyF : y ∈ F)
    {φ : ℕ → ℕ} (hφ : StrictMono φ)
    (E : ℕ → TautCoverChain X) (hmesh : ∀ k, (E k).HasMesh (1 / (φ k + 1 : ℝ)))
    (p q : ∀ k, Fin (E k).length) (hpq : ∀ k, p k ≤ q k)
    (hseg : ∀ k (i : Fin (E k).length), p k ≤ i → i ≤ q k → (E k).link i ⊆ F)
    {pk qk : ℕ → X} (hpk : ∀ k, pk k ∈ (E k).link (p k)) (hqk : ∀ k, qk k ∈ (E k).link (q k))
    (hlim_p : Tendsto pk atTop (𝓝 x)) (hlim_q : Tendsto qk atTop (𝓝 y)) :
    y ∈ connectedComponentIn F x := by
  apply mem_connectedComponentIn_of_chains hFc hxF hyF
  intro δ hδ
  obtain ⟨N₁, hN₁⟩ := Metric.tendsto_atTop.mp hlim_p (δ / 2) (half_pos hδ)
  obtain ⟨N₂, hN₂⟩ := Metric.tendsto_atTop.mp hlim_q (δ / 2) (half_pos hδ)
  obtain ⟨N₃, hN₃⟩ := exists_nat_one_div_lt (half_pos hδ)
  let k := max (max N₁ N₂) N₃
  have hdp : dist (pk k) x < δ / 2 := hN₁ k (le_trans (le_max_left _ _) (le_max_left _ _))
  have hdq : dist (qk k) y < δ / 2 := hN₂ k (le_trans (le_max_right _ _) (le_max_left _ _))
  have hmesh_lt : (1 : ℝ) / (φ k + 1 : ℝ) < δ / 2 := by
    have hle : (1 : ℝ) / (φ k + 1 : ℝ) ≤ 1 / (N₃ + 1 : ℝ) := by
      apply one_div_le_one_div_of_le (by positivity)
      have : N₃ ≤ φ k := le_trans (le_max_right _ _) (hφ.id_le k)
      exact_mod_cast (show N₃ + 1 ≤ φ k + 1 by omega)
    exact hle.trans_lt hN₃
  let d := (q k).val - (p k).val
  have hpq_le : (p k).val ≤ (q k).val := hpq k
  choose pt hpt using fun i : Fin (d + 1) ↦
    (E k).nonempty_link ⟨(p k).val + i.val, by have := (q k).isLt; omega⟩
  let f : Fin (d + 2 + 1) → X := fun j ↦
    if hj0 : j.val = 0 then x
    else if hjl : j.val = d + 2 then y
    else pt ⟨j.val - 1, by omega⟩
  refine ⟨d + 2, f, ?_, by simp [f], by simp [f], ?_⟩
  · intro j
    dsimp only [Fin.val_eq_zero_iff, dite_eq_ite, f]
    split_ifs with hj0 hjl
    · exact hxF
    · exact hyF
    · let idx : Fin (E k).length := ⟨(p k).val + (j.val - 1), by have := (q k).isLt; omega⟩
      exact hseg k idx (show (p k).val ≤ (p k).val + (j.val - 1) by omega)
        (show (p k).val + (j.val - 1) ≤ (q k).val by omega) (hpt ⟨j.val - 1, by omega⟩)
  · intro i hi
    have hfi : ∀ (m : ℕ) (hm : m < d + 2 + 1),
        (m = 0 → f ⟨m, hm⟩ = x) ∧
        (m = d + 2 → f ⟨m, hm⟩ = y) ∧
        (∀ (h1 : m ≠ 0) (h2 : m ≠ d + 2), f ⟨m, hm⟩ = pt ⟨m - 1, by omega⟩) := by
      intro m hm
      refine ⟨fun h ↦ by dsimp [f]; simp [h],
        fun h ↦ by dsimp [f]; simp [h],
        fun h1 h2 ↦ by dsimp [f]; simp [h1, h2]⟩
    by_cases hi0 : i = 0
    · subst hi0
      rw [(hfi 0 (by omega)).1 rfl, (hfi 1 (by omega)).2.2 (by omega) (by omega)]
      have h1 : dist x (pk k) < δ / 2 := by rw [dist_comm]; exact hdp
      have h2 : dist (pk k) (pt ⟨0, Nat.succ_pos d⟩) < δ / 2 :=
        (hmesh k (p k) (pk k) (hpk k) _ (by simpa using hpt ⟨0, Nat.succ_pos d⟩)).trans hmesh_lt
      linarith [dist_triangle x (pk k) (pt ⟨0, Nat.succ_pos d⟩)]
    · by_cases hil : i + 1 = d + 2
      · rw [(hfi i (by omega)).2.2 hi0 (by omega), (hfi (i + 1) (by omega)).2.1 hil]
        have hpt_mem : pt ⟨i - 1, by omega⟩ ∈ (E k).link (q k) := by
          have h := hpt ⟨i - 1, by omega⟩
          have heq : (⟨(p k).val + (i - 1), by have := (q k).isLt; omega⟩ : Fin (E k).length) =
              q k := Fin.ext (by dsimp only; omega)
          rwa [heq] at h
        have h1 : dist (pt ⟨i - 1, by omega⟩) (qk k) < δ / 2 :=
          (hmesh k (q k) _ hpt_mem _ (hqk k)).trans hmesh_lt
        linarith [dist_triangle (pt ⟨i - 1, by omega⟩) (qk k) y]
      · rw [(hfi i (by omega)).2.2 hi0 (by omega),
          (hfi (i + 1) (by omega)).2.2 (by omega) hil]
        let idx1 : Fin (E k).length := ⟨(p k).val + (i - 1), by have := (q k).isLt; omega⟩
        let idx2 : Fin (E k).length := ⟨(p k).val + i, by have := (q k).isLt; omega⟩
        obtain ⟨z₀, hz1, hz2⟩ := (E k).inter_nonempty idx1 idx2 |>.mpr
          ⟨by dsimp only [idx1, idx2]; omega, by dsimp only [idx2, idx1]; omega⟩
        have h1 : dist (pt ⟨i - 1, by omega⟩) z₀ < δ / 2 :=
          (hmesh k idx1 _ (hpt ⟨i - 1, by omega⟩) z₀ hz1).trans hmesh_lt
        have h2 : dist z₀ (pt ⟨i, by omega⟩) < δ / 2 :=
          (hmesh k idx2 z₀ hz2 _ (hpt ⟨i, by omega⟩)).trans hmesh_lt
        simp only [Nat.add_sub_cancel]
        linarith [dist_triangle (pt ⟨i - 1, by omega⟩) z₀ (pt ⟨i, by omega⟩)]

/-- Helper: a vanishing-mesh sequence of upward 2-crookedness failures into `D` contradicts
`HasNestedSubcontinua`. -/
private theorem twoCrooked_upward_contra {X : Type*} [MetricSpace X] [CompactSpace X]
    (hNest : HasNestedSubcontinua X) (D : TautCoverChain X)
    {r₁ s₁ : Fin D.length} (hgap : r₁.val + 4 ≤ s₁.val)
    {φ : ℕ → ℕ} (hφ : StrictMono φ)
    (E' : ℕ → TautCoverChain X) (w' : ∀ k, Fin (E' k).length → Fin D.length)
    (a' b' : ∀ k, Fin (E' k).length)
    (hmesh' : ∀ k, (E' k).HasMesh (1 / (φ k + 1 : ℝ)))
    (hwalk' : ∀ k, IsWalk (w' k))
    (hsub' : ∀ k t, closure ((E' k).link t) ⊆ D.link (w' k t))
    (hab' : ∀ k, a' k ≤ b' k)
    (ha' : ∀ k, w' k (a' k) = r₁) (hb' : ∀ k, w' k (b' k) = s₁)
    (hno' : ∀ k (u v : Fin (E' k).length), a' k ≤ u → u ≤ v → v ≤ b' k →
      ¬(s₁.val ≤ (w' k u).val + 2 ∧ (w' k v).val ≤ r₁.val + 2)) : False := by
  have hu_ex : ∀ k, ∃ u : Fin (E' k).length, a' k ≤ u ∧ u ≤ b' k ∧
      (w' k u).val = s₁.val - 2 ∧
      (∀ i : Fin (E' k).length, a' k ≤ i → i ≤ u → (w' k i).val ≤ s₁.val - 2) ∧
      (∀ i : Fin (E' k).length, u ≤ i → i ≤ b' k → r₁.val + 2 ≤ (w' k i).val) := by
    intro k
    let S : Finset (Fin (E' k).length) :=
      Finset.univ.filter (fun i ↦ a' k ≤ i ∧ i ≤ b' k ∧ s₁.val - 2 ≤ (w' k i).val)
    have hbS : b' k ∈ S := Finset.mem_filter.mpr
      ⟨Finset.mem_univ _, hab' k, le_rfl, by rw [hb' k]; omega⟩
    let u := S.min' ⟨b' k, hbS⟩
    obtain ⟨_, hau, hub, hwu_ge⟩ := Finset.mem_filter.mp (Finset.min'_mem S ⟨b' k, hbS⟩)
    have hu_ne : u ≠ a' k := fun he ↦ by
      have hge : s₁.val - 2 ≤ (w' k u).val := hwu_ge
      rw [he, ha' k] at hge; omega
    have hwu_eq : (w' k u).val = s₁.val - 2 := by
      have hlt : (a' k).val < u.val := lt_of_le_of_ne hau (Ne.symm (Fin.val_ne_of_ne hu_ne))
      let uPrev : Fin (E' k).length := ⟨u.val - 1, by have := u.isLt; omega⟩
      have hnotS : uPrev ∉ S := fun hmem ↦ by
        have hle : u.val ≤ u.val - 1 := Finset.min'_le S uPrev hmem
        omega
      have hlt_prev : (w' k uPrev).val < s₁.val - 2 := by
        by_contra hge
        apply hnotS
        exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, show (a' k).val ≤ u.val - 1 by omega,
          show u.val - 1 ≤ (b' k).val by have : u.val ≤ (b' k).val := hub; omega, not_lt.mp hge⟩
      have hadj := (hwalk' k).adj (i := uPrev) (j := u) (by dsimp only [uPrev]; omega)
        (by dsimp only [uPrev]; omega)
      have h1 : (w' k uPrev).val ≤ (w' k u).val + 1 := hadj.1
      have h2 : (w' k u).val ≤ (w' k uPrev).val + 1 := hadj.2
      have hge' : s₁.val - 2 ≤ (w' k u).val := hwu_ge
      omega
    refine ⟨u, hau, hub, hwu_eq, ?_, ?_⟩
    · intro i hai hiu
      by_cases heq : i = u
      · rw [heq, hwu_eq]
      · by_contra hgt
        have hiS : i ∈ S := Finset.mem_filter.mpr
          ⟨Finset.mem_univ _, hai, le_trans hiu hub, by omega⟩
        have hlt : i.val < u.val := lt_of_le_of_ne hiu (Fin.val_ne_of_ne heq)
        have hle : u.val ≤ i.val := Finset.min'_le S i hiS
        omega
    · intro i hui hib
      by_contra hlt
      exact hno' k u i hau hui hib ⟨by omega, by omega⟩
  choose u' hau' hub' hwu' hleft' hright' using hu_ex
  choose xk hxk using fun k ↦ (E' k).nonempty_link (a' k)
  choose zk hzk using fun k ↦ (E' k).nonempty_link (u' k)
  choose yk hyk using fun k ↦ (E' k).nonempty_link (b' k)
  obtain ⟨⟨x, z, y⟩, _, ψ, hψ, hlim⟩ :=
    (isCompact_univ : IsCompact (univ : Set (X × X × X))).tendsto_subseq
      (x := fun k ↦ (xk k, zk k, yk k)) (fun _ ↦ mem_univ _)
  have hlim_x : Tendsto (fun m ↦ xk (ψ m)) atTop (𝓝 x) := (continuous_fst.tendsto _).comp hlim
  have hlim_z : Tendsto (fun m ↦ zk (ψ m)) atTop (𝓝 z) :=
    (continuous_fst.comp continuous_snd |>.tendsto _).comp hlim
  have hlim_y : Tendsto (fun m ↦ yk (ψ m)) atTop (𝓝 y) :=
    (continuous_snd.comp continuous_snd |>.tendsto _).comp hlim
  let F₁ : Set X := ⋃ (j : Fin D.length), ⋃ (_ : j.val ≤ s₁.val - 2), closure (D.link j)
  let F₂ : Set X := ⋃ (j : Fin D.length), ⋃ (_ : r₁.val + 2 ≤ j.val), closure (D.link j)
  have hF₁c : IsClosed F₁ :=
    isClosed_iUnion_of_finite fun j ↦ isClosed_iUnion_of_finite fun _ ↦ isClosed_closure
  have hF₂c : IsClosed F₂ :=
    isClosed_iUnion_of_finite fun j ↦ isClosed_iUnion_of_finite fun _ ↦ isClosed_closure
  have hxF₁ : x ∈ F₁ := hF₁c.mem_of_tendsto hlim_x (Eventually.of_forall fun m ↦
    mem_iUnion₂.mpr ⟨r₁, by omega,
      subset_closure (ha' (ψ m) ▸ hsub' (ψ m) (a' (ψ m)) (subset_closure (hxk (ψ m))))⟩)
  have hzF₁ : z ∈ F₁ := hF₁c.mem_of_tendsto hlim_z (Eventually.of_forall fun m ↦
    mem_iUnion₂.mpr ⟨w' (ψ m) (u' (ψ m)), by rw [hwu' (ψ m)],
      subset_closure (hsub' (ψ m) (u' (ψ m)) (subset_closure (hzk (ψ m))))⟩)
  have hzF₂ : z ∈ F₂ := hF₂c.mem_of_tendsto hlim_z (Eventually.of_forall fun m ↦
    mem_iUnion₂.mpr ⟨w' (ψ m) (u' (ψ m)), by rw [hwu' (ψ m)]; omega,
      subset_closure (hsub' (ψ m) (u' (ψ m)) (subset_closure (hzk (ψ m))))⟩)
  have hyF₂ : y ∈ F₂ := hF₂c.mem_of_tendsto hlim_y (Eventually.of_forall fun m ↦
    mem_iUnion₂.mpr ⟨s₁, by omega,
      subset_closure (hb' (ψ m) ▸ hsub' (ψ m) (b' (ψ m)) (subset_closure (hyk (ψ m))))⟩)
  have hx_cl : x ∈ closure (D.link r₁) := isClosed_closure.mem_of_tendsto hlim_x
    (Eventually.of_forall fun m ↦
      subset_closure (ha' (ψ m) ▸ hsub' (ψ m) (a' (ψ m)) (subset_closure (hxk (ψ m)))))
  have hy_cl : y ∈ closure (D.link s₁) := isClosed_closure.mem_of_tendsto hlim_y
    (Eventually.of_forall fun m ↦
      subset_closure (hb' (ψ m) ▸ hsub' (ψ m) (b' (ψ m)) (subset_closure (hyk (ψ m)))))
  have hx_notF₂ : x ∉ F₂ := by
    intro hx2; obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hx2
    have := D.taut r₁ j ⟨x, hx_cl, hxj⟩; omega
  have hy_notF₁ : y ∉ F₁ := by
    intro hy1; obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp hy1
    have := D.taut s₁ j ⟨y, hy_cl, hyj⟩; omega
  have hz_comp_x : z ∈ connectedComponentIn F₁ x :=
    mem_connectedComponentIn_of_chain_segments hF₁c hxF₁ hzF₁ (hφ.comp hψ)
      (fun m ↦ E' (ψ m)) (fun m ↦ hmesh' (ψ m)) (fun m ↦ a' (ψ m)) (fun m ↦ u' (ψ m))
      (fun m ↦ hau' (ψ m))
      (fun m i hai hiu p hp ↦ mem_iUnion₂.mpr ⟨w' (ψ m) i, hleft' (ψ m) i hai hiu,
        subset_closure (hsub' (ψ m) i (subset_closure hp))⟩)
      (fun m ↦ hxk (ψ m)) (fun m ↦ hzk (ψ m)) hlim_x hlim_z
  have hx_comp : x ∈ connectedComponentIn F₁ z := by
    rw [← connectedComponentIn_eq hz_comp_x]; exact mem_connectedComponentIn hxF₁
  have hy_comp : y ∈ connectedComponentIn F₂ z :=
    mem_connectedComponentIn_of_chain_segments hF₂c hzF₂ hyF₂ (hφ.comp hψ)
      (fun m ↦ E' (ψ m)) (fun m ↦ hmesh' (ψ m)) (fun m ↦ u' (ψ m)) (fun m ↦ b' (ψ m))
      (fun m ↦ hub' (ψ m))
      (fun m i hui hib p hp ↦ mem_iUnion₂.mpr ⟨w' (ψ m) i, hright' (ψ m) i hui hib,
        subset_closure (hsub' (ψ m) i (subset_closure hp))⟩)
      (fun m ↦ hzk (ψ m)) (fun m ↦ hyk (ψ m)) hlim_z hlim_y
  rcases hNest (connectedComponentIn F₁ z) (connectedComponentIn F₂ z)
      (isClosed_connectedComponentIn_of_isClosed hF₁c z).isCompact
      isPreconnected_connectedComponentIn
      (isClosed_connectedComponentIn_of_isClosed hF₂c z).isCompact
      isPreconnected_connectedComponentIn
      ⟨z, mem_connectedComponentIn hzF₁, mem_connectedComponentIn hzF₂⟩ with h12 | h21
  · exact hx_notF₂ (connectedComponentIn_subset F₂ z (h12 hx_comp))
  · exact hy_notF₁ (connectedComponentIn_subset F₁ z (h21 hy_comp))

/-- Extract a strictly increasing enumeration of any infinite subset of `ℕ`. -/
private theorem exists_strictMono_of_infinite {S : Set ℕ} (hS : S.Infinite) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ k, φ k ∈ S := by
  have h0 : ∃ n, n ∈ S := hS.nonempty
  let step : ℕ → ℕ := fun m ↦ Classical.choose (hS.exists_gt m)
  have hstep : ∀ m, step m ∈ S ∧ m < step m := fun m ↦ Classical.choose_spec (hS.exists_gt m)
  let φ : ℕ → ℕ := Nat.rec (Classical.choose h0) (fun _ prev ↦ step prev)
  refine ⟨φ, strictMono_nat_of_lt_succ fun k ↦ (hstep (φ k)).2, fun k ↦ ?_⟩
  cases k with
  | zero => exact Classical.choose_spec h0
  | succ k => exact (hstep (φ k)).1

/-- On a compact metric continuum with nested subcontinua, every sufficiently fine refinement walk
into a taut covering chain `D` is automatically 2-crooked. -/
theorem TautCoverChain.exists_twoCrooked_mesh {X : Type*} [MetricSpace X] [CompactSpace X]
    (hNest : HasNestedSubcontinua X) (D : TautCoverChain X) :
    ∃ δ > 0, ∀ (E : TautCoverChain X) (w : Fin E.length → Fin D.length),
      E.HasMesh δ → IsWalk w → (∀ t, closure (E.link t) ⊆ D.link (w t)) → TwoCrooked w := by
  by_contra hbad
  push Not at hbad
  have hseq : ∀ n : ℕ, ∃ (E : TautCoverChain X) (w : Fin E.length → Fin D.length),
      E.HasMesh (1 / (n + 1 : ℝ)) ∧ IsWalk w ∧
      (∀ t, closure (E.link t) ⊆ D.link (w t)) ∧ ¬TwoCrooked w :=
    fun n ↦ hbad (1 / (n + 1 : ℝ)) (by positivity)
  choose E w hEmesh hwWalk hwSub hnotCr using hseq
  have hbadPair : ∀ n : ℕ, ∃ (dir : Bool) (r s : Fin D.length) (a b : Fin (E n).length),
      a ≤ b ∧ w n a = r ∧ w n b = s ∧
      (dir = false → r.val + 4 ≤ s.val ∧
        ∀ u v : Fin (E n).length, a ≤ u → u ≤ v → v ≤ b →
          ¬(s.val ≤ (w n u).val + 2 ∧ (w n v).val ≤ r.val + 2)) ∧
      (dir = true → s.val + 4 ≤ r.val ∧
        ∀ u v : Fin (E n).length, a ≤ u → u ≤ v → v ≤ b →
          ¬((w n u).val ≤ s.val + 2 ∧ r.val ≤ (w n v).val + 2)) := by
    intro n
    have h := hnotCr n
    unfold TwoCrooked at h
    push Not at h
    obtain ⟨a, b, hab, hfail⟩ := h
    by_cases h1 : (w n a).val + 4 ≤ (w n b).val ∧
        ∀ u v : Fin (E n).length, a ≤ u → u ≤ v → v ≤ b →
          ¬((w n b).val ≤ (w n u).val + 2 ∧ (w n v).val ≤ (w n a).val + 2)
    · exact ⟨false, w n a, w n b, a, b, hab, rfl, rfl, fun _ ↦ h1, fun hf ↦ by cases hf⟩
    · have h2 : (w n b).val + 4 ≤ (w n a).val ∧
          ∀ u v : Fin (E n).length, a ≤ u → u ≤ v → v ≤ b →
            ¬((w n u).val ≤ (w n b).val + 2 ∧ (w n a).val ≤ (w n v).val + 2) := by
        have hup : (w n a).val + 4 ≤ (w n b).val →
            ∃ u v : Fin (E n).length, a ≤ u ∧ u ≤ v ∧ v ≤ b ∧
              (w n b).val ≤ (w n u).val + 2 ∧ (w n v).val ≤ (w n a).val + 2 := by
          intro hgap; by_contra hno; push Not at hno
          exact h1 ⟨hgap, fun u v hau huv hvb ⟨p1, p2⟩ ↦ not_le.mpr (hno u v hau huv hvb p1) p2⟩
        have hdn := hfail hup
        exact ⟨hdn.1, fun u v hau huv hvb ⟨p1, p2⟩ ↦ not_le.mpr (hdn.2 u v hau huv hvb p1) p2⟩
      exact ⟨true, w n a, w n b, a, b, hab, rfl, rfl, (fun hf ↦ by cases hf), fun _ ↦ h2⟩
  choose dir r s a b hab hwa hwb hfalse htrue using hbadPair
  have hinf : ∃ triple : Bool × Fin D.length × Fin D.length,
      {n : ℕ | (dir n, r n, s n) = triple}.Infinite := by
    by_contra hfin
    push Not at hfin
    have huniv : (univ : Set ℕ) =
        ⋃ triple : Bool × Fin D.length × Fin D.length, {n : ℕ | (dir n, r n, s n) = triple} := by
      ext n; simp only [mem_univ, mem_iUnion, mem_ofPred_eq, exists_eq']
    exact Set.infinite_univ (huniv ▸ Set.finite_iUnion hfin)
  obtain ⟨⟨dir₀, r₀, s₀⟩, htriple⟩ := hinf
  obtain ⟨φ, hφ, hφ_in⟩ := exists_strictMono_of_infinite htriple
  have hφ_mem : ∀ k, dir (φ k) = dir₀ ∧ r (φ k) = r₀ ∧ s (φ k) = s₀ := fun k ↦ by
    have h := hφ_in k
    exact ⟨congrArg Prod.fst h, congrArg (fun p ↦ p.2.1) h, congrArg (fun p ↦ p.2.2) h⟩
  cases dir₀
  · have hgap0 : r₀.val + 4 ≤ s₀.val := by
      have ⟨hd, hr, hs⟩ := hφ_mem 0
      simpa only [ge_iff_le, hr, hs] using (hfalse (φ 0) hd).1
    exact twoCrooked_upward_contra hNest D hgap0 hφ (fun k ↦ E (φ k)) (fun k ↦ w (φ k))
      (fun k ↦ a (φ k)) (fun k ↦ b (φ k))
      (fun k ↦ hEmesh (φ k)) (fun k ↦ hwWalk (φ k)) (fun k ↦ hwSub (φ k))
      (fun k ↦ hab (φ k)) (fun k ↦ (hwa (φ k)).trans (hφ_mem k).2.1)
      (fun k ↦ (hwb (φ k)).trans (hφ_mem k).2.2)
      (fun k u v hau huv hvb ↦ by
        have ⟨hd, hr, hs⟩ := hφ_mem k
        simpa only [not_and, not_le, hs, hr] using (hfalse (φ k) hd).2 u v hau huv hvb)
  · have hgap0 : s₀.val + 4 ≤ r₀.val := by
      have ⟨hd, hr, hs⟩ := hφ_mem 0
      simpa only [ge_iff_le, hs, hr] using (htrue (φ 0) hd).1
    let revIdx : ∀ k, Fin (E (φ k)).rev.length → Fin (E (φ k)).length := fun k i ↦
      ⟨(E (φ k)).length - 1 - i.val, by
        have hi : i.val < (E (φ k)).length := i.isLt; omega⟩
    let E' : ℕ → TautCoverChain X := fun k ↦ (E (φ k)).rev
    let w' : ∀ k, Fin (E' k).length → Fin D.length := fun k i ↦ w (φ k) (revIdx k i)
    let a' : ∀ k, Fin (E' k).length := fun k ↦
      ⟨(E (φ k)).length - 1 - (b (φ k)).val, by
        have hb := (b (φ k)).isLt; change _ < (E (φ k)).length; omega⟩
    let b' : ∀ k, Fin (E' k).length := fun k ↦
      ⟨(E (φ k)).length - 1 - (a (φ k)).val, by
        have ha := (a (φ k)).isLt; change _ < (E (φ k)).length; omega⟩
    have hrev_inv : ∀ k (i : Fin (E (φ k)).length),
        revIdx k ⟨(E (φ k)).length - 1 - i.val, by
          have hi := i.isLt; change _ < (E (φ k)).length; omega⟩ = i := fun k i ↦
      Fin.ext (by dsimp only [revIdx]; have := i.isLt; omega)
    refine twoCrooked_upward_contra hNest D hgap0 hφ E' w' a' b'
      (fun k ↦ TautCoverChain.rev_hasMesh (hEmesh (φ k)))
      (fun k i hi ↦ ?_)
      (fun k t ↦ hwSub (φ k) (revIdx k t))
      (fun k ↦ by
        change (E (φ k)).length - 1 - (b (φ k)).val ≤ (E (φ k)).length - 1 - (a (φ k)).val
        have : (a (φ k)).val ≤ (b (φ k)).val := hab (φ k)
        omega)
      (fun k ↦ by dsimp only [w', a']; rw [hrev_inv k (b (φ k)), hwb (φ k), (hφ_mem k).2.2])
      (fun k ↦ by dsimp only [w', b']; rw [hrev_inv k (a (φ k)), hwa (φ k), (hφ_mem k).2.1])
      (fun k u v hau huv hvb ⟨h1, h2⟩ ↦ ?_)
    · have hi' : i + 1 < (E (φ k)).length := hi
      exact (hwWalk (φ k)).adj
        (i := revIdx k ⟨i, by change i < (E (φ k)).length; omega⟩)
        (j := revIdx k ⟨i + 1, hi⟩)
        (by dsimp only [revIdx]; omega) (by dsimp only [revIdx]; omega)
    · have ⟨hd, hr, hs⟩ := hφ_mem k
      have hbadk := (htrue (φ k) hd).2 (revIdx k v) (revIdx k u)
        (by
          change (a (φ k)).val ≤ (E (φ k)).length - 1 - v.val
          have hv : v.val ≤ (E (φ k)).length - 1 - (a (φ k)).val := hvb
          have ha := (a (φ k)).isLt; omega)
        (by
          change (E (φ k)).length - 1 - v.val ≤ (E (φ k)).length - 1 - u.val
          have huv' : u.val ≤ v.val := huv; omega)
        (by
          change (E (φ k)).length - 1 - u.val ≤ (b (φ k)).val
          have hu : (E (φ k)).length - 1 - (b (φ k)).val ≤ u.val := hau
          have hb := (b (φ k)).isLt; omega)
      rw [hr, hs] at hbadk
      exact hbadk ⟨h2, h1⟩


end TopologyByExample.PolishSpaces
