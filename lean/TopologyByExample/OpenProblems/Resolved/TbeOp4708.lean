/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.SuspensionWeak
import TopologyByExample.OpenProblems.Resolved.RankCompare
import Mathlib.Topology.TietzeExtension

/-!
# Partial maps to a product and a wedge

Around the domain of a partial map to a product choose two nested neighbourhoods.
Prescribe one coordinate on the first frontier and the other on the second, as
a single map to the wedge. An extension lets us switch each coordinate from
its original neighbourhood extension to the corresponding projection at its
own frontier.

In the other direction, extend the signed distance to the basepoint. Prescribe
both basepoints on the zero set and use the two projections on the two sides.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4708

open QagtPartQ1 OrdinaryPolyhedra WedgeAt

variable {X L M : Type} [TopologicalSpace X] [TopologicalSpace L] [TopologicalSpace M]

private def Controls (X L M : Type) [TopologicalSpace X] [TopologicalSpace L]
    [TopologicalSpace M] : Prop :=
  ∀ (F : Set X) (f : X → M), IsClosed F → ContinuousOn f F →
    ∃ (E : Set X) (e : X → L), IsClosed E ∧ ContinuousOn e E ∧
      ∀ (U : Set X) (g : X → L), IsOpen U → E ⊆ U → ContinuousOn g U → EqOn g e E →
        ∃ (V : Set X) (h : X → M), IsOpen V ∧ F ⊆ V ∧ ContinuousOn h V ∧ EqOn h f F ∧ U ⊆ V

private theorem transferWid [Nonempty L] [Nonempty M] (h : IsLWid L X)
    (hC : Controls X L M) : IsLWid M X := by
  obtain ⟨hN, hT, h⟩ := isLWid_iff.1 h
  refine isLWid_iff.2 ⟨hN, hT, fun F f hf ↦ ?_⟩
  choose E e hE he he' using fun n ↦ hC (F n) (f n) (hf n).1 (hf n).2
  obtain ⟨k, idx, hi, U, g, hg, hU⟩ := h E e fun n ↦ ⟨hE n, he n⟩
  choose V v hV hFV hv hvf hUV using fun j ↦ he' (idx j) (U j) (g j) (hg j).1
    (hg j).2.1 (hg j).2.2.1 (hg j).2.2.2
  exact ⟨k, idx, hi, V, v, fun j ↦ ⟨hV j, hFV j, hv j, hvf j⟩,
    univ_subset_iff.1 (hU.symm.subset.trans (iUnion_mono hUV))⟩

private theorem switch {A U V : Set X} {f g : X → L}
    (hA : IsOpen A) (hf : ContinuousOn f (closure A)) (hg : ContinuousOn g U)
    (he : EqOn g f (frontier A)) (hv : V ⊆ A ∪ U) :
    ∃ h : X → L, ContinuousOn h V ∧ EqOn h f A := by
  classical
  refine ⟨fun x ↦ if x ∈ A then f x else g x, ContinuousOn.if
    (fun x hx ↦ (he (show x ∈ frontier A from hx.2)).symm)
    (hf.mono inter_subset_right) (hg.mono ?_), fun x hx ↦ ite_eq_left hx⟩
  rintro x ⟨hx, hx'⟩
  exact (hv hx).resolve_left (show x ∈ Aᶜ from hA.isClosed_compl.closure_eq.subset hx')

variable (x₀ : L) (y₀ : M)

private theorem wedgeControls [NormalSpace X] (hL : IsANRCompact L) (hM : IsANRCompact M) :
    Controls X (WedgeAt L M x₀ y₀) (L × M) := by
  classical
  intro F f hF hf
  obtain ⟨N, a, hN, hFN, ha, haf⟩ := exists_extension hL hF hf.fst
  obtain ⟨P, b, hP, hFP, hb, hbf⟩ := exists_extension hM hF hf.snd
  obtain ⟨B, hB, hFB, hBc⟩ := normal_exists_closure_subset hF (hN.inter hP)
    (subset_inter hFN hFP)
  obtain ⟨A, hA, hFA, hAc⟩ := normal_exists_closure_subset hF hB hFB
  let e : X → WedgeAt L M x₀ y₀ := fun x ↦ if x ∈ frontier A then inl (a x) else inr (b x)
  have hAB : A ⊆ B := subset_closure.trans hAc
  have he₁ : EqOn e (inl ∘ a) (frontier A) := fun x hx ↦ ite_eq_left hx
  have he₂ : EqOn e (inr ∘ b) (frontier B) := fun x hx ↦
    ite_eq_right fun hx' ↦ hx.2 (hB.interior_eq.symm.subset (hAc hx'.1))
  have ha' := ha.mono (hAc.trans (subset_closure.trans (hBc.trans inter_subset_left)))
  have hb' := hb.mono (hBc.trans inter_subset_right)
  have hc₁ : ContinuousOn e (frontier A) :=
    ((WedgeAt.continuous_inl.comp_continuousOn ha').mono frontier_subset_closure).congr he₁
  have hc₂ : ContinuousOn e (frontier B) :=
    ((WedgeAt.continuous_inr.comp_continuousOn hb').mono frontier_subset_closure).congr he₂
  refine ⟨frontier A ∪ frontier B, e, isClosed_frontier.union isClosed_frontier,
    hc₁.union_of_isClosed hc₂ isClosed_frontier isClosed_frontier, fun U g hU _ hg hge ↦ ?_⟩
  obtain ⟨a', ha', haa⟩ := switch hA ha' (continuous_retractLeft.comp_continuousOn hg)
    (fun x hx ↦ by rw [Function.comp_apply, hge (Or.inl hx), he₁ hx, Function.comp_apply,
      retractLeft_inl]) (Subset.rfl : A ∪ U ⊆ A ∪ U)
  obtain ⟨b', hb', hbb⟩ := switch hB hb' (continuous_retractRight.comp_continuousOn hg)
    (fun x hx ↦ by rw [Function.comp_apply, hge (Or.inr hx), he₂ hx, Function.comp_apply,
      retractRight_inr]) (show A ∪ U ⊆ B ∪ U from union_subset_union hAB Subset.rfl)
  exact ⟨A ∪ U, fun x ↦ (a' x, b' x), hA.union hU, hFA.trans subset_union_left,
    ha'.prodMk hb', fun x hx ↦ Prod.ext ((haa (hFA hx)).trans (haf hx))
      ((hbb (hFB hx)).trans (hbf hx)), subset_union_right⟩

private theorem productControls [NormalSpace X] (hL : IsANRCompact L) (hM : IsANRCompact M) :
    Controls X (L × M) (WedgeAt L M x₀ y₀) := by
  classical
  have := hL.2.2.1
  have := hM.2.2.1
  let := metrizableSpaceMetric L
  let := metrizableSpaceMetric M
  let σ : WedgeAt L M x₀ y₀ → ℝ := paste (fun x ↦ dist x x₀) (fun y ↦ -dist y y₀)
  have hσ : Continuous σ := continuous_paste (continuous_id.dist continuous_const)
    (continuous_id.dist continuous_const).neg (by simp)
  have hzero : ∀ w, σ w = 0 → w = glue := by
    rintro (_ | ⟨x, hx⟩ | ⟨y, hy⟩) h
    · rfl
    · exact (hx (dist_eq_zero.mp h)).elim
    · exact (hy (dist_eq_zero.mp (neg_eq_zero.mp h))).elim
  intro F f hF hf
  obtain ⟨t, ht⟩ := ContinuousMap.exists_restrict_eq hF
    ⟨F.domRestrict (σ ∘ f), (hσ.comp_continuousOn hf).domRestrict⟩
  have htf : ∀ x ∈ F, t x = σ (f x) := fun x hx ↦ DFunLike.congr_fun ht ⟨x, hx⟩
  let Z := {x | t x = 0}
  have hZ : IsClosed Z := isClosed_eq t.continuous continuous_const
  let e : X → L × M := fun x ↦ if x ∈ F then (retractLeft (f x), retractRight (f x))
    else (x₀, y₀)
  have heF : EqOn e (fun x ↦ (retractLeft (f x), retractRight (f x))) F :=
    fun x hx ↦ ite_eq_left hx
  have heZ : EqOn e (fun _ ↦ (x₀, y₀)) Z := by
    intro x hx
    by_cases hxF : x ∈ F
    · simp only [heF hxF, hzero _ ((htf x hxF).symm.trans hx)]
      rfl
    · exact ite_eq_right hxF
  refine ⟨F ∪ Z, e, hF.union hZ,
    (((continuous_retractLeft.comp_continuousOn hf).prodMk
      (continuous_retractRight.comp_continuousOn hf)).congr heF).union_of_isClosed
        (continuousOn_const.congr heZ) hF hZ, fun U g hU hFU hg hge ↦ ?_⟩
  refine ⟨U, fun x ↦ if 0 ≤ t x then inl (g x).1 else inr (g x).2, hU,
    subset_union_left.trans hFU, ContinuousOn.if ?_
      ((WedgeAt.continuous_inl.comp_continuousOn hg.fst).mono inter_subset_left)
      ((WedgeAt.continuous_inr.comp_continuousOn hg.snd).mono inter_subset_left), ?_, Subset.rfl⟩
  · intro x hx
    have hz : x ∈ Z := Eq.symm (frontier_le_subset_eq continuous_const t.continuous hx.2)
    simp only [hge (Or.inr hz), heZ hz, inl_base, inr_base]
  · intro x hx
    simp only [hge (Or.inl hx), heF hx, htf x hx]
    rcases f x with _ | ⟨a, ha⟩ | ⟨b, hb⟩
    · simp [retractLeft, retractRight]
    · simp only [σ, paste, retractLeft,
        ite_eq_left (show 0 ≤ dist a x₀ from dist_nonneg), inl_of_ne ha]
    · simp only [σ, paste, retractRight,
        ite_eq_right (show ¬ 0 ≤ -dist b y₀ from not_le.2 (neg_neg_of_pos (dist_pos.2 hb))),
        inr_of_ne hb]

/-- Products and wedges of pointed compact ANRs define the same class of spaces. -/
public theorem proved4708 : FedorchukProductWidEqualsWedgeWid := by
  intro L M X _ _ _ a b hL hM
  have := hL.1
  have := hM.1
  constructor
  · intro h
    have := h.1
    exact transferWid h (productControls a b hL hM)
  · intro h
    have := h.1
    exact transferWid h (wedgeControls a b hL hM)

private def Ext (φ : PartialContMap X M) (U : Set X) : Prop :=
  IsOpen U ∧ φ.val.1 ⊆ U ∧ ∃ g : U → M, Continuous g ∧
    ∀ (x : X) (hx : x ∈ φ.val.1) (hu : x ∈ U), g ⟨x, hu⟩ = φ.val.2 ⟨x, hx⟩

private def Solves (φ : PartialContMap X M) (ψ : PartialContMap X L) : Prop :=
  ∀ U, Ext ψ U → ∃ V, Ext φ V ∧ U ⊆ V

private theorem controlsSolves [Nonempty L] [Nonempty M] (h : Controls X L M)
    (φ : PartialContMap X M) : ∃ ψ : PartialContMap X L, Solves φ ψ := by
  classical
  let f := fun x ↦ if hx : x ∈ φ.val.1 then φ.val.2 ⟨x, hx⟩ else Classical.arbitrary M
  have hf : ContinuousOn f φ.val.1 := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact φ.property.2.congr fun x ↦ by simp [f]
  obtain ⟨E, e, hE, he, hctl⟩ := h _ f φ.property.1 hf
  refine ⟨⟨⟨E, E.domRestrict e⟩, hE, he.domRestrict⟩, ?_⟩
  rintro U ⟨hU, hEU, g, hg, hge⟩
  let G := fun x ↦ if hx : x ∈ U then g ⟨x, hx⟩ else Classical.arbitrary L
  have hG : ContinuousOn G U := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact hg.congr fun x ↦ by simp [G]
  obtain ⟨V, v, hV, hFV, hv, hvf, hUV⟩ := hctl U G hU hEU hG
    (fun x hx ↦ (dite_eq_left (hEU hx)).trans (hge x hx _))
  exact ⟨V, ⟨hV, hFV, V.domRestrict v, hv.domRestrict,
    fun x hx _ ↦ (hvf hx).trans (dite_eq_left hx)⟩, hUV⟩

private theorem infiniteSolves [T1Space X] [Nonempty L] {φ : PartialContMap X M}
    {ψ : PartialContMap X L} (h : Solves φ ψ) (hφ : ¬ Ext φ univ) :
    {p : PartialContMap X L | Solves φ p}.Infinite := by
  classical
  let E := ψ.val.1
  let f := fun x ↦ if hx : x ∈ E then ψ.val.2 ⟨x, hx⟩ else Classical.arbitrary L
  have hf : ContinuousOn f E := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact ψ.property.2.congr fun x ↦ by simp [f, E]
  have hi : Eᶜ.Infinite := by
    intro hfin
    have hfc : Continuous f := by
      rw [← continuousOn_univ, ← union_compl_self E]
      exact hf.union_of_isClosed (continuousOn_const.congr
        (fun x hx ↦ dite_eq_right hx)) ψ.property.1 hfin.isClosed
    obtain ⟨V, hV, hu⟩ := h univ ⟨isOpen_univ, subset_univ _, univ.domRestrict f,
      hfc.continuousOn.domRestrict, fun x hx _ ↦ dite_eq_left hx⟩
    exact hφ (univ_subset_iff.1 hu ▸ hV)
  let p : X → PartialContMap X L := fun x ↦
    ⟨⟨{x} ∪ E, ({x} ∪ E).domRestrict f⟩, isClosed_singleton.union ψ.property.1,
      ((continuousOn_singleton _ _).union_of_isClosed hf isClosed_singleton
        ψ.property.1).domRestrict⟩
  have hinj : InjOn p Eᶜ := by
    intro x hx y _ hxy
    have heq : {x} ∪ E = {y} ∪ E := congrArg (fun z : PartialContMap X L ↦ z.val.1) hxy
    have hx' : x ∈ {y} ∪ E := heq ▸ (show x ∈ {x} ∪ E from Or.inl rfl)
    exact hx'.resolve_right hx
  apply (hi.image hinj).mono
  rintro _ ⟨x, _, rfl⟩ U ⟨hU, hEU, g, hg, hgf⟩
  exact h U ⟨hU, subset_union_right.trans hEU, g, hg, fun y hy hu ↦
    (hgf y (Or.inr hy) hu).trans (dite_eq_left hy)⟩

private theorem transferRank [T1Space X] [Nonempty L] [Nonempty M] (h : Controls X L M)
    (hne : ∀ φ : PartialContMap X M, ∃ V, Ext φ V) {α : Ordinal.{0}}
    (hα : TrLDimLe α L X) : TrLDimLe α M X := by
  classical
  refine RankCompare.borstOrdLe_of_lifts (fun φ ↦ {p | Solves φ p}) ?_ ?_ hα
  · rintro σ ⟨hs, _, he⟩ φ hφ
    obtain ⟨ψ, hψ⟩ := controlsSolves h φ
    refine infiniteSolves hψ fun hφ' ↦ ?_
    have := hs.to_subtype
    obtain ⟨k, ⟨e⟩⟩ := Finite.exists_equiv_fin σ
    have hV : ∀ j : Fin k, ∃ V, Ext (e.symm j).val V ∧ ((e.symm j).val = φ → V = univ) := by
      intro j
      by_cases hj : (e.symm j).val = φ
      · exact ⟨univ, hj ▸ hφ', fun _ ↦ rfl⟩
      obtain ⟨V, hV⟩ := hne (e.symm j).val
      exact ⟨V, hV, fun h' ↦ (hj h').elim⟩
    choose V hv hu using hV
    refine he k e.symm ⟨V, fun j ↦ ⟨(hv j).1, (hv j).2.1⟩, ?_, fun j ↦ (hv j).2.2⟩
    exact univ_subset_iff.1 ((hu (e ⟨φ, hφ⟩) (by simp)).symm.subset.trans (subset_iUnion V _))
  · rintro σ ⟨hs, hn, he⟩ l ⟨hi, hl⟩
    refine ⟨hs.image l, hn.image l, ?_⟩
    rintro k e ⟨U, hu, hc, hg⟩
    let b : σ ≃ l '' σ := Equiv.Set.imageOfInjOn l σ hi
    have hV : ∀ j, ∃ V, Ext (b.symm (e j)).val V ∧ U j ⊆ V := by
      intro j
      apply hl _ (b.symm (e j)).property (U j)
      have heq : l (b.symm (e j)).val = (e j).val := congrArg Subtype.val (b.apply_symm_apply _)
      rw [heq]
      exact ⟨(hu j).1, (hu j).2, hg j⟩
    choose V hv hu' using hV
    exact he k (e.trans b.symm) ⟨V, fun j ↦ ⟨(hv j).1, (hv j).2.1⟩,
      univ_subset_iff.1 (hc.symm.subset.trans (iUnion_mono hu')), fun j ↦ (hv j).2.2⟩

private theorem productExt [NormalSpace X] (hL : IsANRCompact L) (hM : IsANRCompact M)
    (φ : PartialContMap X (L × M)) : ∃ V, Ext φ V := by
  obtain ⟨U, hU, hFU, a, ha, haf⟩ := Solutions.FedorchukDim.exists_nhds_extension hL
    φ.property.1 _ φ.property.2.fst
  obtain ⟨V, hV, hFV, b, hb, hbf⟩ := Solutions.FedorchukDim.exists_nhds_extension hM
    φ.property.1 _ φ.property.2.snd
  exact ⟨U ∩ V, hU.inter hV, subset_inter hFU hFV, fun x ↦ (a ⟨x, x.property.1⟩,
    b ⟨x, x.property.2⟩), (ha.comp (continuous_subtypeVal.subtype_mk _)).prodMk
      (hb.comp (continuous_subtypeVal.subtype_mk _)),
    fun x hx _ ↦ Prod.ext (haf x hx _) (hbf x hx _)⟩

/-- The same transformations preserve the ordinal ranks of essential families. -/
public theorem proved4745 : FedorchukTrProductDimEqualsTrWedgeDim := by
  intro L M X _ _ _ a b α hL hM hN hT
  have h₁ := isANRCompact_of_isCompactPolyhedron hL
  have h₂ := isANRCompact_of_isCompactPolyhedron hM
  have := h₁.1
  have := h₂.1
  have hp := productControls (X := X) a b h₁ h₂
  refine ⟨transferRank hp ?_, transferRank (wedgeControls a b h₁ h₂) (productExt h₁ h₂)⟩
  intro φ
  obtain ⟨ψ, hψ⟩ := controlsSolves hp φ
  obtain ⟨U, hU⟩ := productExt h₁ h₂ ψ
  obtain ⟨V, hV, _⟩ := hψ U hU
  exact ⟨V, hV⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp4708
