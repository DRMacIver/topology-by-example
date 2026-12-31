/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.Spaces.OmegaOnePlusOne
import Mathlib.Topology.Order.MonotoneConvergence

/-!
# An upper semicontinuous zero multiselection on a nonordinal compactum

Glue two copies of the closed first uncountable ordinal at the top point. On
each closed set select all the points of minimal height. The two branches
prevent a compatible well-order. Without the top point the branches are
disjoint sequentially closed sets, yet their closures intersect.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.MinimumFibre

open RecentProgress3Part2

private theorem open_initial {L : Type} [TopologicalSpace L] [LinearOrder L]
    [WellFoundedLT L] [OrderTopology L] (x : L) : IsOpen (Iic x) := by
  rcases (Ioi x).eq_empty_or_nonempty with h | h
  · rw [← compl_Ioi, h, compl_empty]
    exact isOpen_univ
  obtain ⟨y, hy, hmin⟩ := wellFounded_lt.has_min _ h
  have he : Iic x = Iio y := by
    ext z
    exact ⟨fun hz => lt_of_le_of_lt hz hy, fun hz => le_of_not_gt fun h => hmin z h hz⟩
  rw [he]
  exact isOpen_Iio

private theorem minimum_fibre {X L : Type} [TopologicalSpace X] [T1Space X]
    [TopologicalSpace L] [LinearOrder L] [WellFoundedLT L] [OrderTopology L]
    (r : X → L) (hr : Continuous r) (hf : ∀ a, (r ⁻¹' {a}).Finite) :
    ∃ Φ : VietorisHyperspace X → VietorisHyperspace X, IsUscMulti Φ ∧
      ∀ F : VietorisHyperspace X, (Φ F).val ⊆ F.val ∧
        ∀ x ∈ (Φ F).val, ∃ U : Set X, IsOpen U ∧ F.val ∩ U = {x} := by
  have pick (F : VietorisHyperspace X) : ∃ a, IsLeast (r '' F.val) a := by
    obtain ⟨a, ha, h⟩ := wellFounded_lt.has_min _ (F.property.2.image r)
    exact ⟨a, ha, fun b hb => le_of_not_gt (h b hb)⟩
  choose m hm using pick
  let Φ (F : VietorisHyperspace X) : VietorisHyperspace X :=
    ⟨F.val ∩ r ⁻¹' {m F}, F.property.1.inter (isClosed_singleton.preimage hr),
      by obtain ⟨x, hx, he⟩ := (hm F).1; exact ⟨x, hx, he⟩⟩
  refine ⟨Φ, ?_, fun F => ⟨inter_subset_left, ?_⟩⟩
  · intro U hU
    apply isOpen_iff_mem_nhds.mpr
    intro F hF
    let A := U ∪ r ⁻¹' Ioi (m F)
    let B := r ⁻¹' Iic (m F)
    have ha : IsOpen {E : VietorisHyperspace X | E.val ⊆ A} :=
      TopologicalSpace.isOpen_generateFrom_of_mem
        (Or.inl ⟨A, hU.union (isOpen_Ioi.preimage hr), rfl⟩)
    have hb : IsOpen {E : VietorisHyperspace X | (E.val ∩ B).Nonempty} :=
      TopologicalSpace.isOpen_generateFrom_of_mem
        (Or.inr ⟨B, (open_initial _).preimage hr, rfl⟩)
    have hfa : F.val ⊆ A := by
      intro x hx
      rcases ((hm F).2 (mem_image_of_mem r hx)).eq_or_lt with he | hl
      · exact Or.inl (hF ⟨hx, he.symm⟩)
      · exact Or.inr hl
    obtain ⟨x, hx, he⟩ := (hm F).1
    filter_upwards [ha.mem_nhds (show F.val ⊆ A from hfa),
      hb.mem_nhds (show (F.val ∩ B).Nonempty from ⟨x, hx, he.le⟩)]
      with E hEa hEb
    obtain ⟨y, hy, hym⟩ := hEb
    have hle : m E ≤ m F := ((hm E).2 (mem_image_of_mem r hy)).trans hym
    intro z hz
    exact (hEa hz.1).resolve_right fun h =>
      not_lt_of_ge ((show r z = m E from hz.2).le.trans hle) h
  · intro x hx
    refine ⟨(r ⁻¹' Iic (m F)) \ ((r ⁻¹' {m F}) \ {x}),
      ((open_initial _).preimage hr).sdiff ((hf _).sdiff).isClosed, ?_⟩
    ext y
    constructor
    · rintro ⟨hy, hle, hn⟩
      exact Classical.byContradiction fun h =>
        hn ⟨le_antisymm hle ((hm F).2 (mem_image_of_mem r hy)), h⟩
    · rintro rfl
      exact ⟨hx.1, (show r y = m F from hx.2).le, fun h => h.2 rfl⟩


private theorem meet {X : Type} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [WellFoundedLT X] (p : X) (A B : Set X)
    (ha : IsSeqClosed A) (hb : IsSeqClosed B) (hpa : p ∈ closure A) (hpb : p ∈ closure B)
    (hna : p ∉ A) (hnb : p ∉ B) : (A ∩ B).Nonempty := by
  have step (S : Set X) (h : p ∈ closure S) (hn : p ∉ S) (x : X) (hx : x < p) :
      ∃ y : X, y ∈ S ∧ y < p ∧ x < y := by
    obtain ⟨y, ⟨hy, hp⟩, hs⟩ := mem_closure_iff.mp h (Ioi x ∩ Iic p)
      (isOpen_Ioi.inter (open_initial _)) ⟨hx, le_rfl⟩
    exact ⟨y, hs, lt_of_le_of_ne hp (fun e => hn (e ▸ hs)), hy⟩
  obtain ⟨a, hp, h⟩ := mem_closure_iff.mp hpa (Iic p) (open_initial p) le_rfl
  have h0 : a < p := lt_of_le_of_ne hp (fun e => hna (e ▸ h))
  let T := {x // x ∈ A ∧ x < p}
  have next (x : T) : ∃ y : X, y ∈ B ∧ x.val < y ∧ ∃ z : T, y < z.val := by
    obtain ⟨y, hy, hyp, hxy⟩ := step B hpb hnb x.val x.property.2
    obtain ⟨z, hz, hzp, hyz⟩ := step A hpa hna y hyp
    exact ⟨y, hy, hxy, ⟨z, hz, hzp⟩, hyz⟩
  choose f hf hf' g hg using next
  let u : ℕ → T := Nat.rec ⟨a, h, h0⟩ fun _ x => g x
  let v (n : ℕ) : X := (u n).val
  have hstep (n : ℕ) : v n < f (u n) ∧ f (u n) < v (n + 1) :=
    ⟨hf' _, hg _⟩
  have hv : Monotone v := monotone_nat_of_le_succ fun n =>
    ((hstep n).1.trans (hstep n).2).le
  obtain ⟨t, ht, hs⟩ := wellFounded_lt.has_min (upperBounds (range v))
    ⟨p, forall_mem_range.mpr fun n => (u n).property.2.le⟩
  have hlim : Tendsto v atTop (𝓝 t) :=
    tendsto_atTop_isLUB hv ⟨ht, fun x hx => le_of_not_gt (hs x hx)⟩
  have hlim' : Tendsto (fun n => f (u n)) atTop (𝓝 t) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le hlim
      (hlim.comp (tendsto_add_atTop_nat 1)) (fun n => (hstep n).1.le)
        (fun n => (hstep n).2.le)
  exact ⟨t, ha (fun n => (u n).property.1) hlim, hb (fun n => hf (u n)) hlim'⟩


open _root_.OnePoint

private abbrev K := OnePoint OmegaOne

private def edges : Set (K × K) := {q | q.1 = ∞ ∨ q.2 = ∞}

private theorem not_ordinal : ¬ IsOrdinalSpace edges := by
  let p : edges := ⟨(∞, ∞), Or.inl rfl⟩
  let a (q : edges) := q.val.1
  let b (q : edges) := q.val.2
  let S : Set K := range ((↑) : OmegaOne → K)
  have hS : ∞ ∈ closure S := OnePoint.denseRange_coe _
  have hN : ∞ ∉ S := by simp [S]
  have hc : IsSeqClosed S := OmegaOnePlusOne.isSeqClosed_range_coe
  have ha : IsSeqClosed (a ⁻¹' S) :=
    hc.preimage (continuous_subtypeVal.fst.seqContinuous)
  have hb : IsSeqClosed (b ⁻¹' S) :=
    hc.preimage (continuous_subtypeVal.snd.seqContinuous)
  have hpa : p ∈ closure (a ⁻¹' S) := by
    let u (x : K) : edges := ⟨(x, ∞), Or.inr rfl⟩
    have hu : Continuous u := (continuous_id.prodMk continuous_const).subtype_mk _
    exact map_mem_closure hu hS fun x hx => hx
  have hpb : p ∈ closure (b ⁻¹' S) := by
    let u (x : K) : edges := ⟨(∞, x), Or.inl rfl⟩
    have hu : Continuous u := (continuous_const.prodMk continuous_id).subtype_mk _
    exact map_mem_closure hu hS fun x hx => hx
  rintro ⟨o, hw, ht⟩
  obtain ⟨q, hqa, hqb⟩ := meet p _ _ ha hb hpa hpb hN hN
  rcases q.property with e | e
  · exact hN ((show a q = ∞ from e) ▸ (show a q ∈ S from hqa))
  · exact hN ((show b q = ∞ from e) ▸ (show b q ∈ S from hqb))

/-- Two copies of the closed first uncountable ordinal glued at the top admit a
Vietoris upper semicontinuous zero multiselection. -/
public theorem op4515 : ¬ GutevCompactUscZeroMultiSelectionOrdinal := by
  have hc : IsClosed edges :=
    (isClosed_eq continuous_fst (continuous_const (y := (∞ : K)))).union
      (isClosed_eq continuous_snd (continuous_const (y := (∞ : K))))
  let e := OmegaOnePlusOne.homeomorphWithTop
  let r (q : edges) := min (e q.val.1) (e q.val.2)
  have hr : Continuous r :=
    (e.continuous.comp continuous_subtypeVal.fst).min
      (e.continuous.comp continuous_subtypeVal.snd)
  have hf (t : WithTop OmegaOne) : (r ⁻¹' {t}).Finite := by
    let u : edges := ⟨(e.symm t, ∞), Or.inr rfl⟩
    let v : edges := ⟨(∞, e.symm t), Or.inl rfl⟩
    have he : e ∞ = ⊤ := rfl
    refine ((finite_singleton v).insert u).subset ?_
    rintro ⟨⟨x, y⟩, h⟩ ht
    change min (e x) (e y) = t at ht
    change x = ∞ ∨ y = ∞ at h
    rcases h with rfl | rfl
    · rw [he, min_eq_right le_top] at ht
      exact Or.inr (Subtype.ext (Prod.ext rfl (e.eq_symm_apply.mpr ht)))
    · rw [he, min_eq_left le_top] at ht
      exact Or.inl (Subtype.ext (Prod.ext (e.eq_symm_apply.mpr ht) rfl))
  exact fun h => not_ordinal (h _ (isCompact_iff_compactSpace.mp hc.isCompact) inferInstance
    (minimum_fibre r hr hf))

end TopologyByExample.OpenProblems.Resolved.MinimumFibre
