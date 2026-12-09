/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# Resolution of TBE-OP-1785

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Topology Function Cardinal
open TopologyByExample TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1785

/-- A radially closed set contains the limit of every well-ordered net in it. -/
theorem rc_mem_of_net {X : Type} [TopologicalSpace X] {A : Set X}
    (hA : IsRadiallyClosed A) {I : Type} [Nonempty I] [LinearOrder I] [WellFoundedLT I]
    {f : I → X} {x : X} (hfA : ∀ i, f i ∈ A) (hfx : Tendsto f atTop (𝓝 x)) : x ∈ A := by
  obtain ⟨S, h1, h2, h3, hSA, hS⟩ := exists_wellOrdered_subset_of_net hfA hfx
  exact hA S h1 h2 h3 x hSA hS

theorem isRadiallyClosed_of_isClosed {X : Type} [TopologicalSpace X] {A : Set X}
    (hA : IsClosed A) : IsRadiallyClosed A := by
  intro S _ _ _ x hSA hS
  have : ∀ᶠ s in (atTop : Filter S), s.val ∈ A := Eventually.of_forall fun s => hSA s.property
  exact hA.mem_of_tendsto hS this

theorem IsRadiallyClosed.inter {X : Type} [TopologicalSpace X] {A B : Set X}
    (hA : IsRadiallyClosed A) (hB : IsRadiallyClosed B) : IsRadiallyClosed (A ∩ B) := by
  intro S h1 h2 h3 x hSA hS
  exact ⟨hA S h1 h2 h3 x (hSA.trans inter_subset_left) hS,
    hB S h1 h2 h3 x (hSA.trans inter_subset_right) hS⟩

theorem pseudoradial_of_radial {X : Type} [TopologicalSpace X] [RadialSpace X] :
    IsPseudoradialSpace X := by
  intro A hA
  refine closure_subset_iff_isClosed.1 fun x hx => ?_
  obtain ⟨S, h1, h2, h3, hSA, hS⟩ := RadialSpace.out A x hx
  exact hA S h1 h2 h3 x hSA hS

/-- Records lemma. -/
theorem records (S : Type) [Nonempty S] [LinearOrder S] :
    ∃ (I : Type) (_ : Nonempty I) (_ : LinearOrder I) (_ : WellFoundedLT I) (g : I → S),
      Tendsto g atTop atTop ∧ ∀ i : I, #(Iio i) < #S := by
  classical
  let T := (#S).ord.ToType
  have hT : #T = #S := mk_ord_toType _
  obtain ⟨e⟩ : Nonempty (T ≃ S) := Cardinal.eq.1 hT
  let R : Set T := {i | ∀ j < i, e j < e i}
  -- every s is dominated by a record
  have hrec : ∀ s : S, ∃ i ∈ R, s ≤ e i := by
    intro s
    have hne : {i : T | s ≤ e i}.Nonempty := ⟨e.symm s, by simp⟩
    let i := (wellFounded_lt (α := T)).min _ hne
    have hi : s ≤ e i := (wellFounded_lt (α := T)).min_mem _ hne
    refine ⟨i, fun j hj => ?_, hi⟩
    have : ¬ s ≤ e j := fun h => (wellFounded_lt (α := T)).not_lt_min _ h hj
    exact lt_of_lt_of_le (not_le.1 this) hi
  obtain ⟨s0⟩ := ‹Nonempty S›
  obtain ⟨i0, hi0, -⟩ := hrec s0
  have : Nonempty R := ⟨⟨i0, hi0⟩⟩
  refine ⟨R, inferInstance, inferInstance, inferInstance, fun r => e r.val, ?_, ?_⟩
  · rw [tendsto_atTop_atTop]
    intro s
    obtain ⟨i, hiR, hsi⟩ := hrec s
    refine ⟨⟨i, hiR⟩, fun r hr => ?_⟩
    rcases eq_or_lt_of_le (show i ≤ r.val from hr) with h | h
    · rw [← h]; exact hsi
    · exact hsi.trans (r.property i h).le
  · intro r
    have h1 : #(Iio r) ≤ #(Iio r.val) := by
      refine Cardinal.mk_le_of_injective
        (f := fun q : Iio r => (⟨q.val.val, q.property⟩ : Iio r.val)) ?_
      intro a b hab
      simp only [Subtype.mk.injEq] at hab
      exact Subtype.ext (Subtype.ext hab)
    have h2 : #(Iio r.val) < #T := mk_Iio_lt _ (by rw [Ordinal.type_toType, hT])
    exact h1.trans_lt (h2.trans_eq hT)

/-- Key lemma (Bella–Gerlits, main argument). -/
theorem key {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y]
    (hXp : IsPseudoradialSpace X) (hYp : IsPseudoradialSpace Y)
    {A : Set (X × Y)} (hA : IsRadiallyClosed A)
    {I : Type} [Nonempty I] [LinearOrder I] [WellFoundedLT I]
    (z : I → X × Y) (hzA : ∀ i, z i ∈ A) {xh : X}
    (hzx : Tendsto (fun i => (z i).1) atTop (𝓝 xh))
    (hxh : ∀ a, (xh, a) ∉ A)
    (hcl : ∀ i, closure (z '' Iio i) ⊆ A) : False := by
  classical
  -- no maximal index
  have hnomax : ∀ i : I, ∃ j, i < j := by
    intro i
    by_contra h
    push Not at h
    have hev : ∀ᶠ j in (atTop : Filter I), (z j).1 ∈ ({(z i).1} : Set X) := by
      filter_upwards [eventually_ge_atTop i] with j hj
      rw [le_antisymm (h j) hj]; rfl
    have h1 := isClosed_singleton.mem_of_tendsto hzx hev
    rw [mem_singleton_iff] at h1
    exact hxh (z i).2 (by rw [h1]; exact hzA i)
  -- a cluster point of the second coordinates
  obtain ⟨p, -, hp⟩ := isCompact_univ.exists_mapClusterPt (f := (atTop : Filter I))
    (u := fun i => (z i).2) (tendsto_principal.2 (Eventually.of_forall fun _ => Set.mem_univ _))
  -- shrink
  let L : Set X := {x' | (x', p) ∈ A}
  have hL : IsRadiallyClosed L := by
    intro S h1 h2 h3 x' hSL hS
    exact rc_mem_of_net hA (f := fun s : S => (s.val, p)) (fun s => hSL s.property)
      (hS.prodMk_nhds tendsto_const_nhds)
  have hLc : IsClosed L := hXp L hL
  obtain ⟨U, ⟨hUn, hUc⟩, hUL⟩ :=
    (closed_nhds_basis xh).mem_iff.1 (hLc.isOpen_compl.mem_nhds (hxh p))
  obtain ⟨i0, hi0⟩ := eventually_atTop.1 (hzx.eventually_mem hUn)
  let Cs : I → Set Y := fun ξ => closure ((fun i => (z i).2) '' Ico i0 ξ)
  let C : Set Y := ⋃ ξ, Cs ξ
  have hCs_mono : Monotone Cs := fun a b hab =>
    closure_mono (image_mono (Ico_subset_Ico_right hab))
  have hCs_sub : ∀ ξ, Cs ξ ⊆ Prod.snd '' (A ∩ (U ×ˢ Set.univ)) := by
    intro ξ
    let K := closure (z '' Ico i0 ξ)
    have hKA : K ⊆ A := (closure_mono (image_mono Ico_subset_Iio_self)).trans (hcl ξ)
    have hKU : K ⊆ U ×ˢ Set.univ := closure_minimal
      (by rintro _ ⟨j, hj, rfl⟩; exact ⟨hi0 j hj.1, Set.mem_univ _⟩) (hUc.prod isClosed_univ)
    have hKc : IsClosed (Prod.snd '' K) :=
      (isClosed_closure.isCompact.image continuous_snd).isClosed
    have : (fun i => (z i).2) '' Ico i0 ξ ⊆ Prod.snd '' K := by
      rintro _ ⟨j, hj, rfl⟩
      exact ⟨z j, subset_closure (mem_image_of_mem _ hj), rfl⟩
    exact (closure_minimal this hKc).trans (image_mono (subset_inter hKA hKU))
  have hpC : p ∉ C := by
    intro h
    obtain ⟨ξ, hξ⟩ := mem_iUnion.1 h
    obtain ⟨q, ⟨hqA, hqU, -⟩, hq2⟩ := hCs_sub ξ hξ
    apply hUL hqU
    change (q.1, p) ∈ A
    rw [← hq2]; exact hqA
  have hpcl : p ∈ closure C := by
    rw [mem_closure_iff_nhds]
    intro t ht
    obtain ⟨j, hj, hjt⟩ := frequently_atTop.1 ((mapClusterPt_iff_frequently.1 hp) t ht) i0
    obtain ⟨ξ, hξ⟩ := hnomax j
    exact ⟨(z j).2, hjt, mem_iUnion.2 ⟨ξ, subset_closure (mem_image_of_mem _ ⟨hj, hξ⟩)⟩⟩
  have hCnc : ¬ IsClosed C := fun h => hpC (h.closure_subset hpcl)
  have hnrc : ¬ IsRadiallyClosed C := fun h => hCnc (hYp C h)
  simp only [IsRadiallyClosed, not_forall] at hnrc
  obtain ⟨J, hJne, hJlo, hJwf, yh, hJC, hJt, hyh⟩ := hnrc
  -- for each ξ, the sequence eventually avoids Cs ξ
  have hbd : ∀ ξ, ({b : J | ∀ j ≥ b, j.val ∉ Cs ξ}).Nonempty := by
    intro ξ
    by_contra h
    rw [not_nonempty_iff_eq_empty, eq_empty_iff_forall_notMem] at h
    have hfr : ∃ᶠ j in (atTop : Filter J), j.val ∈ Cs ξ := by
      rw [frequently_atTop]
      intro b
      by_contra hcon
      push Not at hcon
      exact h b hcon
    exact hyh (mem_iUnion.2 ⟨ξ, isClosed_closure.mem_of_frequently_of_tendsto hfr hJt⟩)
  let b : I → J := fun ξ => (wellFounded_lt (α := J)).min _ (hbd ξ)
  have hb_mem : ∀ ξ, ∀ j ≥ b ξ, j.val ∉ Cs ξ := fun ξ =>
    (wellFounded_lt (α := J)).min_mem _ (hbd ξ)
  have hb_mono : Monotone b := by
    intro ξ ξ' h
    have hm : b ξ' ∈ {b : J | ∀ j ≥ b, j.val ∉ Cs ξ} := fun j hj hjC =>
      hb_mem ξ' j hj (hCs_mono h hjC)
    exact not_lt.1 ((wellFounded_lt (α := J)).not_lt_min _ hm)
  have hb_tend : Tendsto b atTop atTop := by
    rw [tendsto_atTop_atTop]
    intro j0
    obtain ⟨η, hη⟩ := mem_iUnion.1 (hJC j0.property)
    have hlt : j0 < b η := by
      by_contra hle
      exact hb_mem η j0 (not_lt.1 hle) hη
    exact ⟨η, fun ξ hξ => hlt.le.trans (hb_mono hξ)⟩
  choose f hf using fun ξ => mem_iUnion.1 (hJC (b ξ).property)
  -- lift
  have hlift : ∀ ξ, ∃ q ∈ closure (z '' Ico (max i0 ξ) (f ξ)), q.2 = (b ξ).val := by
    intro ξ
    have h1 : (b ξ).val ∉ Cs ξ := hb_mem ξ (b ξ) le_rfl
    have h2 : Cs (f ξ) ⊆ Cs ξ ∪ closure ((fun i => (z i).2) '' Ico (max i0 ξ) (f ξ)) := by
      rw [← closure_union, ← image_union]
      refine closure_mono (image_mono ?_)
      rintro j ⟨hj1, hj2⟩
      by_cases hjξ : j < ξ
      · exact Or.inl ⟨hj1, hjξ⟩
      · exact Or.inr ⟨max_le hj1 (not_lt.1 hjξ), hj2⟩
    have h3 := (h2 (hf ξ)).resolve_left h1
    let K := closure (z '' Ico (max i0 ξ) (f ξ))
    have hKc : IsClosed (Prod.snd '' K) :=
      (isClosed_closure.isCompact.image continuous_snd).isClosed
    have : (fun i => (z i).2) '' Ico (max i0 ξ) (f ξ) ⊆ Prod.snd '' K := by
      rintro _ ⟨j, hj, rfl⟩
      exact ⟨z j, subset_closure (mem_image_of_mem _ hj), rfl⟩
    obtain ⟨q, hq, hq2⟩ := closure_minimal this hKc h3
    exact ⟨q, hq, hq2⟩
  choose q hq hq2 using hlift
  have hqA : ∀ ξ, q ξ ∈ A := fun ξ =>
    (closure_mono (image_mono Ico_subset_Iio_self)) (hq ξ) |> hcl (f ξ)
  have hq1 : ∀ ξ, (q ξ).1 ∈ closure ((fun i => (z i).1) '' Ici ξ) := by
    intro ξ
    have := image_closure_subset_closure_image continuous_fst ⟨q ξ, hq ξ, rfl⟩
    refine closure_mono ?_ this
    rintro _ ⟨_, ⟨j, hj, rfl⟩, rfl⟩
    exact ⟨j, le_trans (le_max_right _ _) hj.1, rfl⟩
  have hqx : Tendsto (fun ξ => (q ξ).1) atTop (𝓝 xh) := by
    rw [(closed_nhds_basis xh).tendsto_right_iff]
    rintro N ⟨hN, hNc⟩
    obtain ⟨i1, hi1⟩ := eventually_atTop.1 (hzx.eventually_mem hN)
    refine eventually_atTop.2 ⟨i1, fun ξ hξ => ?_⟩
    refine closure_minimal ?_ hNc (hq1 ξ)
    rintro _ ⟨j, hj, rfl⟩
    exact hi1 j (hξ.trans hj)
  have hqy : Tendsto (fun ξ => (q ξ).2) atTop (𝓝 yh) := by
    simp only [hq2]
    exact hJt.comp hb_tend
  exact hxh yh (rc_mem_of_net hA hqA (hqx.prodMk_nhds hqy))

/-- Verified resolution of TBE-OP-1785. -/
public theorem proved :
    PearlTopologyProceedings2.ArhangelskiiS13ProductCompactRadialIsPseudoradial := by
  intro X Y _ _ hXc hXt hXr hYc hYt hYr A hA
  classical
  have hXp : IsPseudoradialSpace X := pseudoradial_of_radial
  have hYp : IsPseudoradialSpace Y := pseudoradial_of_radial
  by_contra hAc
  let Ks : Set Cardinal := {c | ∃ B ⊆ A, #B = c ∧ ¬ closure B ⊆ A}
  have hKs : Ks.Nonempty :=
    ⟨#A, A, subset_rfl, rfl, fun h => hAc (closure_subset_iff_isClosed.1 h)⟩
  obtain ⟨B, hBA, hBk, hBcl⟩ := csInf_mem hKs
  have hsmall : ∀ D ⊆ A, #D < sInf Ks → closure D ⊆ A := by
    intro D hD hDk
    by_contra h
    exact (not_le.2 hDk) (csInf_le' ⟨D, hD, rfl, h⟩)
  obtain ⟨w, hwB, hwA⟩ := not_subset.1 hBcl
  let L : Set Y := {y' | (w.1, y') ∈ A}
  have hL : IsRadiallyClosed L := by
    intro S h1 h2 h3 y' hSL hS
    exact rc_mem_of_net hA (f := fun s : S => (w.1, s.val)) (fun s => hSL s.property)
      (tendsto_const_nhds.prodMk_nhds hS)
  have hLc : IsClosed L := hYp L hL
  have hwL : w.2 ∉ L := fun h => hwA h
  obtain ⟨V, ⟨hVn, hVc⟩, hVL⟩ :=
    (closed_nhds_basis w.2).mem_iff.1 (hLc.isOpen_compl.mem_nhds hwL)
  let W : Set (X × Y) := Set.univ ×ˢ V
  have hWc : IsClosed W := isClosed_univ.prod hVc
  have hWn : W ∈ 𝓝 w := prod_mem_nhds univ_mem hVn
  have hA' : IsRadiallyClosed (A ∩ W) :=
    IsRadiallyClosed.inter hA (isRadiallyClosed_of_isClosed hWc)
  have hwB' : w ∈ closure (B ∩ W) := by
    rw [mem_closure_iff_nhds] at hwB ⊢
    intro t ht
    obtain ⟨u, hu1, hu2⟩ := hwB (t ∩ W) (inter_mem ht hWn)
    exact ⟨u, hu1.1, hu2, hu1.2⟩
  have hx : w.1 ∈ closure (Prod.fst '' (B ∩ W)) :=
    (image_closure_subset_closure_image continuous_fst) ⟨w, hwB', rfl⟩
  obtain ⟨S, hSne, hSlo, hSwf, hSB, hSt⟩ := RadialSpace.out _ _ hx
  obtain ⟨I, hIne, hIlo, hIwf, g, hgt, hgI⟩ := records S
  have hSk : #S ≤ sInf Ks :=
    (mk_le_mk_of_subset hSB).trans
      (mk_image_le.trans ((mk_le_mk_of_subset inter_subset_left).trans hBk.le))
  have hlift : ∀ i, ∃ q ∈ B ∩ W, q.1 = (g i).val := fun i => hSB (g i).property
  choose z hzB hz1 using hlift
  refine key hXp hYp hA' z (fun i => ⟨hBA (hzB i).1, (hzB i).2⟩) (xh := w.1) ?_ ?_ ?_
  · simp only [hz1]
    exact hSt.comp hgt
  · rintro a ⟨haA, haW⟩
    exact hVL haW.2 haA
  · intro i
    have hsub : z '' Iio i ⊆ A := image_subset_iff.2 fun j _ => hBA (hzB j).1
    have hcard : #(z '' Iio i) < sInf Ks := mk_image_le.trans_lt ((hgI i).trans_le hSk)
    exact subset_inter (hsmall _ hsub hcard)
      (closure_minimal (image_subset_iff.2 fun j _ => (hzB j).2) hWc)

end TopologyByExample.OpenProblems.Solutions.TbeOp1785
