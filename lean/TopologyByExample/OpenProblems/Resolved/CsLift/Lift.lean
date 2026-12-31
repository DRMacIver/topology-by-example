/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
import TopologyByExample.OpenProblems.Resolved.CsLift.Colours
import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.Tactic

/-!
# Compact-covering maps onto Fréchet quotient s-images

Use sequences of sets converging to a point as codes for that point.
On a fixed compact set, only countably many symbols are needed. A finite
list of these symbols and a basic open set covered by closed patches
determine a request on one coordinate of the codes. Enforcing all
requests produces a compact lift.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter TopologicalSpace Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CsLift

private structure Symbol (Y : Type) where
  val : Set Y

private instance {Y : Type} : TopologicalSpace (Symbol Y) := ⊥
private instance {Y : Type} : DiscreteTopology (Symbol Y) := ⟨rfl⟩

variable {Y : Type} [TopologicalSpace Y] (Q : Set (Set Y))

private def Code (w : ℕ → Symbol Y) (x : Y) : Prop :=
  (∀ n, (w n).val ∈ insert univ Q ∧ x ∈ (w n).val) ∧
  ∀ U : Set Y, IsOpen U → x ∈ U → ∃ n, (w n).val ⊆ U

private def domain := {w : ℕ → Symbol Y | ∃ x, Code Q w x}

private def point (w : domain Q) : Y := w.prop.choose

private theorem spec (w : domain Q) : Code Q w.val (point Q w) :=
  w.prop.choose_spec

private theorem correct [T1Space Y] (w : domain Q) {x : Y}
    (h : ∀ n, x ∈ (w.val n).val) : point Q w = x := by
  by_contra he
  obtain ⟨n, hn⟩ := (spec Q w).2 {x}ᶜ isClosed_singleton.isOpen_compl he
  exact hn (h n) rfl

private theorem cont : Continuous (point Q) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun w hw ↦ ?_
  obtain ⟨n, hn⟩ := (spec Q w).2 U hu hw
  have ho : IsOpen {v : domain Q | v.val n = w.val n} :=
    (isOpen_discrete {w.val n}).preimage (f := fun v : domain Q ↦ v.val n)
      ((continuous_apply n).comp continuous_subtypeVal)
  refine mem_of_superset (ho.mem_nhds (show w.val n = w.val n from rfl)) ?_
  intro v hv
  have hx := ((spec Q v).1 n).2
  rw [show v.val n = w.val n from hv] at hx
  exact hn hx

private theorem fibre (hq : ∀ x, {U ∈ Q | x ∈ U}.Countable) (x : Y) :
    SeparableSpace (point Q ⁻¹' {x}) := by
  let L := Symbol.mk '' insert univ {U ∈ Q | x ∈ U}
  have hl : L.Countable := ((hq x).insert _).image _
  have := hl.to_subtype
  let f : (point Q ⁻¹' {x}) → (ℕ → L) := fun w n ↦ ⟨w.val.val n, by
    obtain ⟨hu, hx⟩ := (spec Q w.val).1 n
    rw [show point Q w.val = x from w.prop] at hx
    refine ⟨(w.val.val n).val, ?_, rfl⟩
    exact (mem_insert_iff.mp hu).imp_right fun h ↦ ⟨h, hx⟩⟩
  let g : (ℕ → L) → (ℕ → Symbol Y) := fun w n ↦ (w n).val
  have hf : Continuous f := continuous_pi fun n ↦
    (((continuous_apply n).comp continuous_subtypeVal).comp continuous_subtypeVal).subtype_mk _
  have hg : Continuous g := continuous_pi fun n ↦
    continuous_subtypeVal.comp (continuous_apply n)
  have hgf : IsInducing (g ∘ f) := IsInducing.subtypeVal.comp IsInducing.subtypeVal
  have := (IsInducing.of_comp hf hg hgf).secondCountableTopology
  infer_instance

variable {K : Set Y}

private def Covers (B : Set K) (C : Set (Set Y)) : Prop :=
  ∃ T : Set Y → Set K, (∀ A, IsClosed (T A) ∧ T A ⊆ Subtype.val ⁻¹' A) ∧
    ∀ y ∈ B, ∃ A ∈ C, y ∈ T A

/-- On a compact set it suffices to retain the sets meeting a fixed
countable dense subset. -/
private theorem requests (hq : ∀ y, {U ∈ Q | y ∈ U}.Countable)
    (hr : Refines Q) (K : Set Y) [CompactSpace K] [SecondCountableTopology K] :
    ∃ (B : ℕ → Set K) (C : ℕ → Set (Set Y)),
      (∀ n, IsOpen (B n) ∧ (C n).Finite ∧ C n ⊆ Q ∧ Covers (B n) (C n)) ∧
      ∀ x : K, ∀ U : Set Y, IsOpen U → x.val ∈ U →
        ∃ n, x ∈ B n ∧ ∀ A ∈ C n, A ⊆ U := by
  classical
  obtain ⟨D, hd, hD⟩ := TopologicalSpace.exists_countable_dense K
  let E := {A ∈ Q | ∃ x ∈ D, x.val ∈ A}
  have he : E.Countable := by
    apply (hd.biUnion (t := fun x _ ↦ {A ∈ Q | x.val ∈ A}) fun x _ ↦ hq _).mono
    rintro A ⟨ha, x, hx, hxA⟩
    exact mem_iUnion₂.mpr ⟨x, hx, ha, hxA⟩
  obtain ⟨W, hw, _, hW⟩ := TopologicalSpace.exists_countable_basis K
  let R := {r : Set K × Set (Set Y) | r.1 ∈ insert ∅ W ∧ r.2.Finite ∧ r.2 ⊆ E ∧
    Covers r.1 r.2}
  have hc : R.Countable := by
    apply ((hw.insert ∅).prod (countable_ofPred_finite_subset he)).mono
    exact fun _ h ↦ ⟨h.1, h.2.1, h.2.2.1⟩
  have hn : R.Nonempty :=
    ⟨(∅, ∅), Or.inl rfl, finite_empty, empty_subset _, fun _ ↦ ∅,
      fun _ ↦ ⟨isClosed_empty, empty_subset _⟩, fun _ h ↦ h.elim⟩
  obtain ⟨r, hr'⟩ := hc.exists_eq_range hn
  refine ⟨fun n ↦ (r n).1, fun n ↦ (r n).2, ?_, ?_⟩
  · intro n
    obtain ⟨hb, hf, hh, ht⟩ := (show r n ∈ R by rw [hr']; exact mem_range_self _)
    exact ⟨hb.elim (fun e ↦ by simp [e]) hW.isOpen, hf,
      fun _ h ↦ (hh h).1, ht⟩
  intro x U hu hx
  obtain ⟨F, hf, hs, T, ht, hcov⟩ := hr K x U hu hx
  obtain ⟨B, hb, hxb, hB⟩ := hW.mem_nhds_iff.mp hcov
  have hcl : IsClosed (⋃ A ∈ F ∩ E, T A) :=
    (hf.inter_of_left E).isClosed_biUnion fun A _ ↦ (ht A).1
  have hsub : B ⊆ ⋃ A ∈ F ∩ E, T A := by
    intro y hy
    by_contra hno
    obtain ⟨z, ⟨hz, hnz⟩, hzd⟩ := hD.inter_open_nonempty _
      ((hW.isOpen hb).inter hcl.isOpen_compl) ⟨y, hy, hno⟩
    obtain ⟨A, hA, hza⟩ := hB hz
    exact hnz (mem_iUnion₂.mpr ⟨A, ⟨hA, (hs A hA).1, z, hzd, (ht A).2 hza⟩, hza⟩)
  have hR : (B, F ∩ E) ∈ R := ⟨Or.inr hb, hf.inter_of_left E, inter_subset_right, T, ht,
    fun y hy ↦ by obtain ⟨A, hA, h⟩ := mem_iUnion₂.mp (hsub hy); exact ⟨A, hA, h⟩⟩
  obtain ⟨n, hen⟩ := hr' ▸ hR
  refine ⟨n, ?_⟩
  dsimp only
  rw [hen]
  exact ⟨hxb, fun A hA ↦ (hs A hA.1).2⟩

private theorem lift [T2Space Y] (hq : ∀ y, {U ∈ Q | y ∈ U}.Countable)
    (hr : Refines Q) (K : Set Y) [CompactSpace K] [SecondCountableTopology K] :
    ∃ L : Set (domain Q), IsCompact L ∧ point Q '' L = K := by
  classical
  obtain ⟨B, C, hc, hb⟩ := requests Q hq hr K
  choose T ht hcov using fun n ↦ (hc n).2.2.2
  let J (n : ℕ) := Symbol.mk '' insert univ (C n)
  have hj (n : ℕ) : (J n).Finite := ((hc n).2.1.insert _).image _
  let W := ↥K × (ℕ → Symbol Y)
  let R (n : ℕ) : Set W :=
    {z | z.1 ∉ B n ∧ (z.2 n).val = univ} ∪
      ⋃ A ∈ C n, {z | z.1 ∈ T n A ∧ (z.2 n).val = A}
  have hrn (n : ℕ) : IsClosed (R n) := by
    have eq (A : Set Y) : IsClosed {z : W | (z.2 n).val = A} :=
      (isClosed_discrete {a : Symbol Y | a.val = A}).preimage (f := fun z : W ↦ z.2 n)
        ((continuous_apply n).comp continuous_snd)
    exact (((hc n).1.isClosed_compl.preimage continuous_fst).inter (eq _)).union
      ((hc n).2.1.isClosed_biUnion fun A _ ↦
        (((ht n A).1.preimage continuous_fst).inter (eq _)))
  let P := ⋂ n, R n
  have hP : IsCompact P := by
    refine (isCompact_univ.prod (isCompact_pi_infinite fun n ↦
      (hj n).isCompact)).of_isClosed_subset (isClosed_iInter hrn) ?_
    intro z hz
    refine ⟨mem_univ _, fun n ↦ ⟨(z.2 n).val, ?_, rfl⟩⟩
    rcases mem_iInter.mp hz n with h | h
    · exact Or.inl h.2
    obtain ⟨A, hA, _, he⟩ := mem_iUnion₂.mp h
    exact Or.inr (he.symm ▸ hA)
  have valid (z : W) (hz : z ∈ P) : Code Q z.2 z.1.val := by
    constructor
    · intro n
      rcases mem_iInter.mp hz n with h | h
      · rw [h.2]
        exact ⟨Or.inl rfl, mem_univ _⟩
      obtain ⟨A, hA, hm, he⟩ := mem_iUnion₂.mp h
      rw [he]
      exact ⟨Or.inr ((hc n).2.2.1 hA), (ht n A).2 hm⟩
    intro U hu hzu
    obtain ⟨n, hn, hsub⟩ := hb z.1 U hu hzu
    refine ⟨n, ?_⟩
    rcases mem_iInter.mp hz n with h | h
    · exact (h.1 hn).elim
    obtain ⟨A, hA, _, he⟩ := mem_iUnion₂.mp h
    rw [he]
    exact hsub A hA
  have := isCompact_iff_compactSpace.mp hP
  let f : P → domain Q := fun z ↦ ⟨z.val.2, z.val.1.val, valid _ z.prop⟩
  have hf : Continuous f := (continuous_snd.comp continuous_subtypeVal).subtype_mk _
  have he (z : P) : point Q (f z) = z.val.1.val :=
    correct Q (f z) fun n ↦ ((valid _ z.prop).1 n).2
  refine ⟨range f, isCompact_range hf, Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨_, ⟨z, rfl⟩, rfl⟩
    rw [he]
    exact z.val.1.prop
  intro y hy
  let x : K := ⟨y, hy⟩
  have aux (n : ℕ) : ∃ a : Symbol Y, (x ∉ B n ∧ a.val = univ) ∨
      ∃ A ∈ C n, x ∈ T n A ∧ a.val = A := by
    by_cases h : x ∈ B n
    · obtain ⟨A, ha, hx⟩ := hcov n x h
      exact ⟨⟨A⟩, Or.inr ⟨A, ha, hx, rfl⟩⟩
    exact ⟨⟨univ⟩, Or.inl ⟨h, rfl⟩⟩
  choose w hw using aux
  have hw' : (x, w) ∈ P := mem_iInter.mpr fun n ↦ (hw n).imp_right fun h ↦ by
    obtain ⟨A, ha, hx, he⟩ := h
    exact mem_iUnion₂.mpr ⟨A, ha, hx, he⟩
  let z : P := ⟨(x, w), hw'⟩
  exact ⟨_, mem_range_self z, he z⟩

/-- TBE-OP-3055. Every Hausdorff Fréchet quotient s-image of a metrizable
space admits a compact-covering presentation with separable fibres. -/
public theorem op3055 : GeneralAndOrdered.LiuTanakaFrechetQuotientSImageCompactCovering := by
  rintro Y _ ht hfr ⟨M, t, f, hm, hq, hs⟩
  obtain ⟨p⟩ := of_quotient hq hs
  obtain ⟨Q, hc, hr⟩ := exists_refines p
  have liftK (K : Set Y) (hK : IsCompact K) :
      ∃ L : Set (domain Q), IsCompact L ∧ point Q '' L = K := by
    have := isCompact_iff_compactSpace.mp hK
    have := compact_small p K
    exact lift Q hc hr K
  refine ⟨domain Q, inferInstance, point Q, inferInstance, ⟨cont Q, ?_, liftK⟩, fibre Q hc⟩
  intro x
  obtain ⟨L, _, he⟩ := liftK {x} isCompact_singleton
  obtain ⟨w, _, hw⟩ := (show x ∈ point Q '' L by rw [he]; rfl)
  exact ⟨w, hw⟩

end TopologyByExample.OpenProblems.Resolved.CsLift

end
