/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalCodePlain

/-!
# Eliminating closure coordinates from nonempty open sets

An open set meeting a closure already meets the open set whose closure it is.
Processing the largest index first therefore removes closure conditions, while
retaining free realizability at all the other indices.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CodedSpaces.Plain

variable {E : Prop} (s : System (cfg E))

/-- The tests at a single coordinate define an open subset of the real line. -/
theorem checks_open {R : Box} (hr : R.Finite) (i : Idx) :
    IsOpen {a : ℝ | Checks R i (a, none)} := by
  let U (p : Idx × Test) := {a : ℝ | Pass (a, none) p.2}
  have hu (p : Idx × Test) : IsOpen (U p) := isOpen_Ioo.and (isOpen_const (p := none = p.2.2))
  have he : {a : ℝ | Checks R i (a, none)} = ⋂ p ∈ {p ∈ R | p.1 = i}, U p := by
    ext a
    constructor
    · intro h
      apply mem_iInter₂.mpr
      rintro ⟨j, t⟩ ⟨ht, (rfl : j = i)⟩
      exact h t ht
    · exact fun h t ht => mem_iInter₂.mp h (i, t) ⟨ht, rfl⟩
  rw [he]
  exact (hr.subset (sep_subset _ _)).isOpen_biInter fun p _ => hu p

/-- The desired subbox with no restriction on the centre. -/
def Below (D : Set Idx) (U : Set Pt) : Prop :=
  ∃ S : Box, S.Finite ∧ dom S ⊆ D ∧ s.Safe S ∧ s.Possible S ∧ cell s.k S ⊆ U

private theorem trivialBox (D : Set Idx) : Below s D (cell s.k ∅) :=
  ⟨∅, finite_empty, by simp [dom], fun _ _ h => h.elim,
    fun _ => ⟨(0, none), fun _ h => h.elim⟩, Subset.rfl⟩

private theorem reduce (i : Idx)
    (ih : ∀ j < i, ∀ R : Box, R.Finite → (∀ p ∈ R, p.1 ≤ j) →
      (cell s.k R).Nonempty → Below s (Iic j) (cell s.k R))
    (U : Set Pt) (hu : IsOpen[s.before i] U) (hne : U.Nonempty) :
    Below s (Iio i) U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨R, hr, hd, hm, hh⟩ := hu x hx
  rcases R.eq_empty_or_nonempty with e | he
  · subst R
    obtain ⟨S, hs, hS, ha, hp, ht⟩ := trivialBox s (Iio i)
    exact ⟨S, hs, hS, ha, hp, ht.trans hh⟩
  obtain ⟨p, h, hm'⟩ := Set.exists_max_image R Prod.fst hr he
  have hlt : p.1 < i := hd ⟨p, h, rfl⟩
  obtain ⟨S, hs, hS, ha, hp, ht⟩ := ih p.1 hlt R hr hm' ⟨x, hm⟩
  exact ⟨S, hs, fun _ hj => lt_of_le_of_lt (hS hj) hlt, ha, hp, ht.trans hh⟩

private theorem addLast (i : Idx) (R : Box) (hr : R.Finite) (hi : ∀ p ∈ R, p.1 ≤ i)
    (W : Set Pt) (hw : W ⊆ cell s.k (prior R i)) (hb : Below s (Iio i) W)
    (v : Value) (hv : Checks R i (s.raw i v))
    (hg : ∀ z ∈ W, s.clear i z → ∀ t, (i, t) ∈ R →
      Pass (s.raw i (free i z)) t → Pass (s.k i z) t) : Below s (Iic i) (cell s.k R) := by
  obtain ⟨S, hs, hd, ha, hp, ht⟩ := hb
  let L := {p ∈ R | p.1 = i}
  refine ⟨S ∪ L, hs.union (hr.subset (sep_subset _ _)), ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨p, h | h, rfl⟩
    · exact (show p.1 < i from hd ⟨_, h, rfl⟩).le
    · exact hi p h.1
  · intro j t h z hz hc hpass
    rcases h with h | ⟨h, he⟩
    · exact ha j t h z (fun k u m => hz k u ⟨Or.inl m.1, m.2⟩) hc hpass
    · change j = i at he
      subst j
      exact hg z (ht fun k u m => hz k u ⟨Or.inl m, hd (mem_dom m)⟩) hc t h hpass
  · intro j
    by_cases hj : j = i
    · subst j
      refine ⟨v, fun t h => ?_⟩
      exact h.elim (fun m => (lt_irrefl i (hd (mem_dom m))).elim) fun m => hv t m.1
    obtain ⟨w, hw'⟩ := hp j
    exact ⟨w, fun t h => hw' t (h.resolve_right fun m => hj m.2)⟩
  · intro z hz j t h
    rw [cell_union] at hz
    rcases (hi (j, t) h).eq_or_lt with he | he
    · exact hz.2 j t ⟨h, he⟩
    · exact hw (ht hz.1) j t ⟨h, he⟩

private theorem cleanInd (i : Idx) : ∀ R : Box, R.Finite → (∀ p ∈ R, p.1 ≤ i) →
    (cell s.k R).Nonempty → Below s (Iic i) (cell s.k R) := by
  classical
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    rintro R hr hi ⟨x, hx⟩
    let := s.before i
    let A := cell s.k (prior R i)
    have hA : IsOpen A := box_open (hr.subset (sep_subset _ _)) (by
      rintro _ ⟨p, hp, rfl⟩
      exact hp.2)
    have hm : x ∈ A := fun j t h => hx j t h.1
    have hcheck : Checks R i (s.k i x) := hx i
    have hg := s.valid i
    rw [s.value] at hcheck
    cases e : s.rule i <;> rw [e] at hcheck hg
    case sep f => exact (no_sep s _ _ e).elim
    case base y =>
      refine addLast s i R hr hi A Subset.rfl (reduce s i ih A hA ⟨x, hm⟩)
        ((s.k i x).1, none) ?_ ?_
      · rw [System.raw, s.value, e]
        exact hcheck
      · intro z _ hc t _ hp
        rw [s.value, e]
        simpa only [System.raw, e, evaluate, hc y hg, Option.getD_none] using hp
    case pos U =>
      let a := if x ∈ U then positive (free i x).1 else 0
      have ha : 0 ≤ a := by
        unfold a
        split
        · exact (positive_pos _).le
        · exact le_rfl
      have hc : a ∈ closure (Ioi (0 : ℝ)) := by rw [closure_Ioi]; exact ha
      obtain ⟨r, htest, hpos⟩ := mem_closure_iff.mp hc _ (checks_open hr i) hcheck
      have hv : Checks R i (s.raw i (r, none)) := by
        simpa only [System.raw, e, positive, ite_eq_left (show 0 < r from hpos)] using
          (show Checks R i (r, none) from htest)
      by_cases hin : x ∈ U
      · refine addLast s i R hr hi (A ∩ U) inter_subset_left
          (reduce s i ih _ (hA.inter hg) ⟨x, hm, hin⟩) _ hv ?_
        intro z hz _ t _ hp
        rw [s.value, e]
        simpa only [System.raw, e, evaluate, ite_eq_left hz.2] using hp
      · refine addLast s i R hr hi A Subset.rfl (reduce s i ih _ hA ⟨x, hm⟩) _ hv ?_
        intro z _ _ t ht hp
        rw [s.value, e]
        by_cases hz : z ∈ U
        · simpa only [System.raw, e, evaluate, ite_eq_left hz] using hp
        · simpa only [evaluate, ite_eq_right hz, ite_eq_right hin] using hcheck t ht
    case cut U W =>
      have aux : ∃ B, IsOpen B ∧ B.Nonempty ∧ B ⊆ A ∧ ∀ y ∈ B, y ∈ W ↔ x ∈ W := by
        have he : W = closure U := hg.2.2
        by_cases hw : x ∈ W
        · have hcl : x ∈ closure U := he ▸ hw
          exact ⟨A ∩ U, hA.inter hg.2.1, mem_closure_iff.mp hcl A hA hm, inter_subset_left,
            fun _ hy => iff_of_true (he.symm ▸ subset_closure hy.2) hw⟩
        · have hW : IsClosed W := he.symm ▸ isClosed_closure
          exact ⟨A ∩ Wᶜ, hA.inter hW.isOpen_compl, ⟨x, hm, hw⟩, inter_subset_left,
            fun _ hy => iff_of_false hy.2 hw⟩
      obtain ⟨B, ho, hn, hb, h⟩ := aux
      obtain ⟨S, hs, hd, ha, hp, ht⟩ := reduce s i ih B ho hn
      refine ⟨S, hs, fun _ hj => (show _ < i from hd hj).le, ha, hp, ?_⟩
      intro y hy j t hmem
      rcases (show j ≤ i from hi (j, t) hmem).eq_or_lt with rfl | hj
      · change Pass (s.k j y) t
        rw [s.value, e]
        simpa only [evaluate, h y (ht hy)] using hcheck t hmem
      · exact hb (ht hy) j t ⟨hmem, hj⟩

/-- Each nonempty open set contains a safe box with realizable inputs. -/
theorem clean (U : Set Pt) (hu : IsOpen[s.space] U) (hne : U.Nonempty) : Below s univ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨R, hr, _, hm, hh⟩ := hu x hx
  rcases R.eq_empty_or_nonempty with e | he
  · subst R
    obtain ⟨S, hs, hS, ha, hp, ht⟩ := trivialBox s univ
    exact ⟨S, hs, hS, ha, hp, ht.trans hh⟩
  obtain ⟨p, _, hm'⟩ := Set.exists_max_image R Prod.fst hr he
  obtain ⟨S, hs, _, ha, hp, ht⟩ := cleanInd s p.1 R hr hm' ⟨x, hm⟩
  exact ⟨S, hs, subset_univ _, ha, hp, ht.trans hh⟩

end TopologyByExample.OpenProblems.Resolved.CodedSpaces.Plain
