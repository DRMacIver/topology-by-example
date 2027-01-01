/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Alternatives
import Mathlib.Tactic.Choose

/-!
# Three refinements

We first separate the sets of new pins, and then also the possible entries at
the current position. A locally constant choice among three alternatives suffices
to avoid both kinds of obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace PiNat

namespace TopologyByExample.LiphamComplexity
namespace Variable

variable {ι : Type*} {d : ℕ → (ℕ → ℕ) → ι} {b : Bool}

variable {Y : Type*} [TopologicalSpace Y] {e : ι → Y}

private theorem swap_pins {P Q F : Set ι} (h : Disjoint P (Q \ F)) :
    Disjoint Q (P \ F) :=
  disjoint_left.mpr fun _ hq hp ↦ disjoint_left.mp h hp.1 ⟨hq, hp.2⟩

/-- Refinement of the parameters together with the bound needed at the next step. -/
def Refines (n : ℕ) (p a : Node d b) : Prop :=
  a.params ⊆ p.params ∧ ∃ z, a.params ⊆ cylinder z (n + 1)

theorem Refines.mono {n : ℕ} {p a c : Node d b} (h : Refines n p a)
    (hc : c.params ⊆ a.params) : Refines n p c := by
  obtain ⟨ha, z, hz⟩ := h
  exact ⟨hc.trans ha, z, hc.trans hz⟩

private theorem three (he : Distinguishes e) (n : ℕ) (hd : Continuous (e ∘ d n))
    (p : Node d b) :
    ∃ a c t : Node d b, Refines n p a ∧ Refines n p c ∧ Refines n p t ∧
      Disjoint a.pins (c.pins \ p.pins) ∧ Disjoint a.pins (t.pins \ p.pins) ∧
      Disjoint c.pins (t.pins \ p.pins) ∧ Separated e p.pins n a c ∧
      Separated e p.pins n a t ∧ Separated e p.pins n c t := by
  obtain ⟨u, hu, -, hμ⟩ := p.shorten (n + 1) ∅ finite_empty (disjoint_empty _)
  obtain ⟨v, hv, hvu, hν⟩ := p.shorten (n + 1) (u.pins \ p.pins) u.finite.sdiff
    (disjoint_left.mpr fun _ hi hh ↦ hh.2 hi)
  obtain ⟨w, hw, hwu, hω⟩ := p.shorten (n + 1)
    ((u.pins \ p.pins) ∪ (v.pins \ p.pins)) (u.finite.sdiff.union v.finite.sdiff)
    (disjoint_left.mpr fun _ hi hh ↦ hh.elim (fun h ↦ h.2 hi) (fun h ↦ h.2 hi))
  rw [disjoint_union_right] at hwu
  obtain ⟨u', v', hu', hv', huw, hvw, huv, s⟩ :=
    refine_pair he n hd p.pins _ w.finite.sdiff u v (swap_pins hwu.1)
      (swap_pins hwu.2) (swap_pins hvu)
  obtain ⟨a, w', ha, hw', hav, hwv, haw, s'⟩ :=
    refine_pair he n hd p.pins _ v'.finite.sdiff u' w huv (swap_pins hvw) huw
  obtain ⟨c, t, hc, ht, hca, hta, hct, s''⟩ :=
    refine_pair he n hd p.pins _ a.finite.sdiff v' w' (swap_pins hav)
      (swap_pins haw) (swap_pins hwv)
  exact ⟨a, c, t, Refines.mono ⟨hu, hμ⟩ (ha.trans hu'),
    Refines.mono ⟨hv, hν⟩ (hc.trans hv'), Refines.mono ⟨hw, hω⟩ (ht.trans hw'),
    swap_pins hca, swap_pins hta, hct, s.mono ha hc, s'.mono Subset.rfl ht, s''⟩

/-- Two sets admit a clopen separator. -/
private def CanSeparate (A B : Set Y) : Prop :=
  ∃ C : Set Y, IsClopen C ∧ A ⊆ C ∧ B ⊆ Cᶜ

private theorem sep_pins (he : Distinguishes e) (F : Set ι) (a c : Node d b)
    (h : Disjoint a.pins (c.pins \ F)) :
    CanSeparate (e '' (a.pins \ F)) (e '' (c.pins \ F)) := by
  classical
  have hh (i) (hi : i ∈ a.pins \ F) (j) (hj : j ∈ c.pins \ F) :=
    he i j fun h' ↦ disjoint_left.mp h (h' ▸ hi.1) hj
  choose! C ho hl hr using hh
  refine ⟨⋃ i ∈ a.pins \ F, ⋂ j ∈ c.pins \ F, C i j, ?_, ?_, ?_⟩
  · exact a.finite.sdiff.isClopen_biUnion fun i hi ↦
      c.finite.sdiff.isClopen_biInter fun j hj ↦ ho i hi j hj
  · rintro _ ⟨i, hi, rfl⟩
    exact mem_iUnion₂.mpr ⟨i, hi, mem_iInter₂.mpr fun j hj ↦ hl i hi j hj⟩
  · rintro _ ⟨j, hj, rfl⟩ h'
    obtain ⟨i, hi, hc⟩ := mem_iUnion₂.mp h'
    exact hr i hi j hj (mem_iInter₂.mp hc j hj)

private def positions (e : ι → Y) (F : Set ι) (n : ℕ) (a : Node d b) :=
  e '' ((d n '' a.params) \ F)

private theorem sep_positions {F : Set ι} {n : ℕ} {a c : Node d b}
    (h : Separated e F n a c) : CanSeparate (positions e F n a) (positions e F n c) := by
  obtain ⟨C, ho, hl, hr⟩ := h
  refine ⟨C, ho, ?_, ?_⟩
  · rintro _ ⟨_, ⟨⟨z, hz, rfl⟩, hn⟩, rfl⟩
    exact hl z hz hn
  · rintro _ ⟨_, ⟨⟨z, hz, rfl⟩, hn⟩, rfl⟩
    exact hr z hz hn

private theorem envelopes {A B C : Set Y}
    (hab : CanSeparate A B) (hac : CanSeparate A C) (hbc : CanSeparate B C) :
    ∃ U V W : Set Y, IsClopen U ∧ IsClopen V ∧ IsClopen W ∧
      A ⊆ U ∧ B ⊆ V ∧ C ⊆ W ∧ Disjoint U V ∧ Disjoint U W ∧ Disjoint V W := by
  obtain ⟨D, hd, ha, hb⟩ := hab
  obtain ⟨E, he, ha', hc⟩ := hac
  obtain ⟨G, hg, hb', hc'⟩ := hbc
  refine ⟨D ∩ E, Dᶜ ∩ G, Eᶜ ∩ Gᶜ, hd.inter he, hd.compl.inter hg, he.compl.inter hg.compl,
    subset_inter ha ha', subset_inter hb hb', subset_inter hc hc', ?_, ?_, ?_⟩
  · exact disjoint_left.mpr fun _ h k ↦ k.1 h.1
  · exact disjoint_left.mpr fun _ h k ↦ k.1 h.2
  · exact disjoint_left.mpr fun _ h k ↦ k.2 h.2

omit [TopologicalSpace Y] in
private theorem safe_last {U V W A B C : Set Y} (huv : Disjoint U V)
    (huw : Disjoint U W) (hvw : Disjoint V W) (hab : Disjoint A B)
    (hac : Disjoint A C) (hbc : Disjoint B C) {y : Y} (h : y ∈ U ∪ A)
    (k : y ∈ V ∪ B) : y ∉ W ∪ C := by
  rintro (hw | hc)
  · exact disjoint_left.mp hab (h.resolve_left (disjoint_left.mp huw.symm hw))
      (k.resolve_left (disjoint_left.mp hvw.symm hw))
  · exact disjoint_left.mp huv (h.resolve_right (disjoint_left.mp hac.symm hc))
      (k.resolve_right (disjoint_left.mp hbc.symm hc))

/-- A continuous finite choice of refinements with no new pin and no new omission
at the point under consideration. The omission test holds throughout the closure
of the chosen parameter set. -/
theorem step [T1Space Y] (he : Distinguishes e) (n : ℕ) (hd : Continuous (e ∘ d n))
    (p : Node d b) :
    ∃ f : Y → Node d b, IsLocallyConstant f ∧ (∀ y, Refines n p (f y)) ∧
      (∀ i, i ∈ (f (e i)).pins → i ∈ p.pins) ∧
      ∀ z i, z ∈ closure (f (e i)).params → d n z = i → i ∈ p.pins := by
  classical
  obtain ⟨a, c, t, ha, hc, ht, hac, hat, hct, sac, sat, sct⟩ := three he n hd p
  obtain ⟨U, V, W, hu, hv, _, hpu, hpv, hpw, huv, huw, hvw⟩ :=
    envelopes (sep_pins he _ _ _ hac) (sep_pins he _ _ _ hat) (sep_pins he _ _ _ hct)
  obtain ⟨A, B, C, hA, hB, hC, hpa, hpb, hpc, hab, hac', hbc⟩ :=
    envelopes (sep_positions sac) (sep_positions sat) (sep_positions sct)
  let f (y : Y) := if y ∈ U ∪ A then (if y ∈ V ∪ B then t else c) else a
  have hlast := fun {y : Y} ↦ safe_last huv huw hvw hab hac' hbc (y := y)
  have hsafe (y : Y) : y ∉ (e '' ((f y).pins \ p.pins)) ∪
      positions e p.pins n (f y) := by
    unfold f
    split
    next hy =>
      split
      next hy' => exact fun h ↦ hlast hy hy' ((union_subset_union hpw hpc) h)
      next hy' => exact fun h ↦ hy' ((union_subset_union hpv hpb) h)
    next hy => exact fun h ↦ hy ((union_subset_union hpu hpa) h)
  have hloc : IsLocallyConstant f := by
    apply (IsLocallyConstant.iff_eventually_eq _).mpr
    intro y
    by_cases hy : y ∈ U ∪ A
    · by_cases hz : y ∈ V ∪ B
      · filter_upwards [(hu.union hA).isOpen.mem_nhds hy,
          (hv.union hB).isOpen.mem_nhds hz] with z hx hx'
        simp only [f, ite_eq_left hy, ite_eq_left hz, ite_eq_left hx, ite_eq_left hx']
      · filter_upwards [(hu.union hA).isOpen.mem_nhds hy,
          (hv.union hB).compl.isOpen.mem_nhds hz] with z hx hx'
        simp only [f, ite_eq_left hy, ite_eq_right hz, ite_eq_left hx,
          ite_eq_right (show z ∉ V ∪ B from hx')]
    · filter_upwards [(hu.union hA).compl.isOpen.mem_nhds hy] with z hx
      simp only [f, ite_eq_right hy, ite_eq_right (show z ∉ U ∪ A from hx)]
  refine ⟨f, hloc, fun y ↦ ?_, fun i hi ↦ ?_, ?_⟩
  · unfold f
    split_ifs <;> assumption
  · exact Classical.byContradiction fun hn ↦ hsafe (e i) (.inl ⟨i, ⟨hi, hn⟩, rfl⟩)
  · intro z i hz hi
    by_contra hn
    have hadd {D : Set Y} (hD : IsClopen D) {a' : Node d b}
        (hs : positions e p.pins n a' ⊆ D) (hs' : z ∈ closure a'.params) :
        e i ∈ D ∪ e '' p.pins := by
      have hclosed : IsClosed ((e ∘ d n) ⁻¹' (D ∪ e '' p.pins)) :=
        (hD.isClosed.union (p.finite.image e).isClosed).preimage hd
      have hsub : a'.params ⊆ (e ∘ d n) ⁻¹' (D ∪ e '' p.pins) := by
        intro w hw
        by_cases h : d n w ∈ p.pins
        · exact .inr ⟨_, h, rfl⟩
        · exact .inl (hs ⟨_, ⟨⟨w, hw, rfl⟩, h⟩, rfl⟩)
      rw [← hi]
      exact closure_minimal hsub hclosed hs'
    have he' : e i ∉ e '' p.pins := by
      rintro ⟨j, hj, heq⟩
      obtain ⟨D, -, h1, h2⟩ := he j i (fun h ↦ hn (h ▸ hj))
      exact h2 (heq ▸ h1)
    unfold f at hz
    split at hz
    next hy =>
      split at hz
      next hy' => exact hlast hy hy' (.inr ((hadd hC hpc hz).resolve_right he'))
      next hy' => exact hy' (.inr ((hadd hB hpb hz).resolve_right he'))
    next hy => exact hy (.inr ((hadd hA hpa hz).resolve_right he'))

end Variable
end TopologyByExample.LiphamComplexity
