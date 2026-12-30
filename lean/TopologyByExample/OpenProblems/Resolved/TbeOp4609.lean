/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.SuspensionWeak
import TopologyByExample.OpenProblems.Resolved.TrLDim
import TopologyByExample.OpenProblems.Resolved.JoinCoord
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Linarith

/-!
# Weak infinite dimension modulo a suspension

Pair consecutive extension problems to a compact ANR. Replace the first of
each pair by the problem of separating its domain from the complement of
a neighbourhood of extension. Combine the two resulting maps to form one
suspension problem. Wherever it extends, the two join coordinates give
extensions of the original problems on open sets covering that region.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4609

open QagtPartQ1 OrdinaryPolyhedra JoinCoord

variable {X L : Type} [TopologicalSpace X] [TopologicalSpace L] [NormalSpace X]

private theorem cutoff {E U : Set X} (he : IsClosed E) (hu : IsOpen U) (hu' : E ⊆ U) :
    ∃ f : C(X, ℝ), (∀ x ∈ E, f x = 1) ∧ (∀ x ∉ U, f x = 0) ∧ ∀ x, f x ∈ Icc 0 1 := by
  obtain ⟨f, h0, h1, hf⟩ := exists_continuous_zero_one_of_isClosed hu.isClosed_compl he
    (disjoint_left.2 fun x hx hx' ↦ hx (hu' hx'))
  exact ⟨f, fun _ ↦ @h1 _, fun _ ↦ @h0 _, hf⟩

private theorem pack [CompactSpace L] [Nonempty L] (hL : IsANRCompact L)
    {A B : Set X} {a b : X → L} (hA : IsClosed A) (hB : IsClosed B)
    (ha : ContinuousOn a A) (hb : ContinuousOn b B) :
    ∃ (E : Set X) (f : X → TopJoin Bool L), IsClosed E ∧ ContinuousOn f E ∧
      ∀ (W : Set X) (g : X → TopJoin Bool L), IsOpen W → E ⊆ W →
        ContinuousOn g W → EqOn g f E →
        ∃ (U V : Set X) (u v : X → L), IsOpen U ∧ A ⊆ U ∧ ContinuousOn u U ∧ EqOn u a A ∧
          IsOpen V ∧ B ⊆ V ∧ ContinuousOn v V ∧ EqOn v b B ∧ W ⊆ U ∪ V := by
  classical
  obtain ⟨N, a', hN, hAN, ha', ha'a⟩ := exists_extension hL hA ha
  obtain ⟨P, b', hP, hBP, hb', hb'b⟩ := exists_extension hL hB hb
  obtain ⟨S, T, hS, hT, hAS, hNT, hST⟩ :=
    normal_separation hA hN.isClosed_compl (disjoint_left.2 fun _ hx hy ↦ hy (hAN hx))
  let D := A ∪ Nᶜ
  let d := fun x ↦ decide (x ∈ S)
  have hD : IsClosed D := hA.union hN.isClosed_compl
  have hdst : D ⊆ S ∪ T := union_subset_union hAS hNT
  have hd : ContinuousOn d (S ∪ T) :=
    (continuousOn_const.congr (fun x hx ↦ decide_eq_true hx)).union_of_isOpen
      (continuousOn_const.congr (fun x hx ↦ decide_eq_false (disjoint_right.1 hST hx))) hS hT
  obtain ⟨r, hr1, hr0, hr⟩ := cutoff hD (hS.union hT) hdst
  obtain ⟨s, hs1, hs0, hs⟩ := cutoff hB hP hBP
  let t : X → unitInterval := fun x ↦ ⟨(1 - r x + s x) / 2, by
    obtain ⟨hr', hr''⟩ := hr x
    obtain ⟨hs', hs''⟩ := hs x
    constructor <;> linarith⟩
  have ht : Continuous t := (((continuous_const.sub r.continuous).add s.continuous).div_const
    2).subtype_mk _
  have ht1 : ∀ x ∈ D, t x ≠ 1 := fun x hx h ↦ by
    have h' : (1 - r x + s x) / 2 = 1 := congrArg Subtype.val h
    linarith [hr1 x hx, (hs x).2]
  have ht0 : ∀ x ∈ B, t x ≠ 0 := fun x hx h ↦ by
    have h' : (1 - r x + s x) / 2 = 0 := congrArg Subtype.val h
    linarith [hs1 x hx, (hr x).2]
  let f := fun x ↦ mk (d x) (b' x) (t x)
  have hf : ContinuousOn f (D ∪ B) := by
    refine continuousOn_mk ht.continuousOn (fun x hx hx' ↦ ?_) fun x hx hx' ↦ ?_
    · refine (hd.continuousAt ((hS.union hT).mem_nhds ?_)).continuousWithinAt
      by_contra hn
      have hxB := hx.resolve_left fun h ↦ hn (hdst h)
      apply hx'
      exact Subtype.ext (show (1 - r x + s x) / 2 = 1 by
        rw [hr0 x hn, hs1 x hxB]
        norm_num)
    · refine (hb'.continuousAt (hP.mem_nhds ?_)).continuousWithinAt
      by_contra hn
      have hxD := hx.resolve_right fun h ↦ hn (hBP h)
      apply hx'
      exact Subtype.ext (show (1 - r x + s x) / 2 = 0 by simp [hr1 x hxD, hs0 x hn])
  refine ⟨D ∪ B, f, hD.union hB, hf, fun W g hw he hg hgf ↦ ?_⟩
  have hp := continuous_par.comp_continuousOn hg
  let U := W ∩ {x | par (g x) ≠ 1}
  let V := W ∩ {x | par (g x) ≠ 0}
  have hu : IsOpen U := hp.isOpen_inter_preimage hw isOpen_ne
  have hv : IsOpen V := hp.isOpen_inter_preimage hw isOpen_ne
  let l₀ := Classical.arbitrary L
  let c := fun x ↦ left true (g x)
  have hc : ContinuousOn c U :=
    (continuousOn_left true).comp (hg.mono inter_subset_left) fun _ hx ↦ hx.2
  have hcd : EqOn c d D := fun x hx ↦ by
    change left true (g x) = _
    rw [hgf (Or.inl hx)]
    exact left_mk _ _ _ (ht1 x hx)
  have hcn : U ∩ c ⁻¹' {true} ⊆ N := by
    intro x hx
    by_contra hn
    have h : c x = true := hx.2
    rw [hcd (Or.inr hn)] at h
    exact disjoint_left.1 hST (of_decide_eq_true h) (hNT hn)
  refine ⟨U, V, fun x ↦ if c x then a' x else l₀, fun x ↦ right l₀ (g x), hu,
    fun x hx ↦ ⟨he (Or.inl (Or.inl hx)), ?_⟩, ?_, ?_, hv, fun x hx ↦ ⟨he (Or.inr hx), ?_⟩,
    (continuousOn_right l₀).comp (hg.mono inter_subset_left) (fun _ hx ↦ hx.2),
    fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · change par (g x) ≠ 1
    rw [hgf (Or.inl (Or.inl hx))]
    exact ht1 x (Or.inl hx)
  · intro x hx
    have hn := hc.continuousAt (hu.mem_nhds hx)
    have hn' := hn.preimage_mem_nhds ((isOpen_discrete {c x}).mem_nhds (mem_singleton _))
    by_cases h : c x = true
    · refine ((ha'.continuousAt (hN.mem_nhds (hcn ⟨hx, h⟩))).congr ?_).continuousWithinAt
      filter_upwards [hn'] with y hy
      exact (ite_eq_left ((show c y = c x from hy).trans h)).symm
    · refine ((continuousAt_const (y := l₀)).congr ?_).continuousWithinAt
      filter_upwards [hn'] with y hy
      exact (ite_eq_right (fun h' ↦ h ((show c y = c x from hy).symm.trans h'))).symm
  · intro x hx
    exact (ite_eq_left ((hcd (Or.inl hx)).trans (decide_eq_true (hAS hx)))).trans (ha'a hx)
  · change par (g x) ≠ 0
    rw [hgf (Or.inr hx)]
    exact ht0 x hx
  · change right l₀ (g x) = _
    rw [hgf (Or.inr hx)]
    exact (right_mk _ _ _ (ht0 x hx)).trans (hb'b hx)
  · by_cases h : par (g x) = 1
    · exact Or.inr ⟨hx, fun hz ↦ one_ne_zero (h.symm.trans hz)⟩
    · exact Or.inl ⟨hx, h⟩

omit [NormalSpace X] in
private theorem desuspend (hL : IsANRCompact L) (hs : IsLWid (TopJoin Bool L) X) :
    IsLWid L X := by
  have := hL.1
  have := hL.2.1
  have : Nonempty (TopJoin Bool L) := ⟨mk true (Classical.arbitrary L) 0⟩
  obtain ⟨hn, ht, hs⟩ := isLWid_iff.1 hs
  refine isLWid_iff.2 ⟨hn, ht, fun F f hf ↦ ?_⟩
  choose E e hE he h using fun n : ℕ ↦ pack hL (hf (2 * n)).1 (hf (2 * n + 1)).1
    (hf (2 * n)).2 (hf (2 * n + 1)).2
  obtain ⟨k, idx, hi, W, g, hw, hwc⟩ := hs E e fun n ↦ ⟨hE n, he n⟩
  choose U V u v hU hAU hu hua hV hBV hv hvb hc using fun j ↦
    h (idx j) (W j) (g j) (hw j).1 (hw j).2.1 (hw j).2.2.1 (hw j).2.2.2
  let z : Fin k ⊕ Fin k → ℕ := Sum.elim (fun i ↦ 2 * idx i) (fun i ↦ 2 * idx i + 1)
  have hz : Function.Injective z := by
    rintro (i | i) (j | j) h'
    · exact congrArg Sum.inl (hi (by simp only [z, Sum.elim_inl] at h'; omega))
    · simp only [z, Sum.elim_inl, Sum.elim_inr] at h'
      omega
    · simp only [z, Sum.elim_inl, Sum.elim_inr] at h'
      omega
    · exact congrArg Sum.inr (hi (by simp only [z, Sum.elim_inr] at h'; omega))
  let d : Fin k ⊕ Fin k ≃ Fin (k + k) := finSumFinEquiv
  refine ⟨k + k, z ∘ d.symm, hz.comp d.symm.injective, Sum.elim U V ∘ d.symm,
    Sum.elim u v ∘ d.symm, ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · intro j
    simp only [Function.comp_apply]
    rcases d.symm j with i | i
    · exact ⟨hU i, hAU i, hu i, hua i⟩
    · exact ⟨hV i, hBV i, hv i, hvb i⟩
  · obtain ⟨i, hi'⟩ := mem_iUnion.1 (hwc.symm.subset (mem_univ x))
    rcases hc i hi' with h' | h'
    · exact mem_iUnion.2 ⟨d (.inl i), by simp [h']⟩
    · exact mem_iUnion.2 ⟨d (.inr i), by simp [h']⟩

/-- Fedorchuk's suspension question has a positive answer. -/
public theorem proved : FedorchukSuspensionOfOrdinaryPolyhedronIsOrdinary := by
  intro L _ hL ho X _
  have ha := isANRCompact_of_isCompactPolyhedron hL
  have hs := isANRCompact_of_isCompactPolyhedron
    (isCompactPolyhedron_join CircleExtensor.isCompactPolyhedron_bool hL)
  exact ⟨fun h ↦ (ho X).1 (desuspend ha h), isLWid_of_isSmirnovWid hs⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp4609
