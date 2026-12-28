/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.OrderIntervals
public import Mathlib.Order.CountableDenseLinearOrder

/-!
# The connected order of the cuts of a dense linear order

For a dense linear order `B` without end points let `Cut B` be the set of the lower sets of `B`,
other than the empty set and `B`, which have no greatest element, ordered by inclusion. With the
order topology this is a connected space without end points. An automorphism of a dense subset of
`B` induces an automorphism of `Cut B`.

The file also contains a form of Cantor's theorem: in a countable dense order any two cuts between
two given cuts are exchanged by an automorphism that moves nothing outside the given cuts.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CoherentLine

/-- A proper nonempty lower set without greatest element. -/
public structure Cut (B : Type) [LinearOrder B] where
  /-- The elements below the cut. -/
  carrier : Set B
  /-- The elements below the cut form a lower set. -/
  lower : ∀ ⦃x y⦄, x ≤ y → y ∈ carrier → x ∈ carrier
  /-- Some element is below the cut. -/
  nonempty : ∃ x, x ∈ carrier
  /-- Some element is not below the cut. -/
  proper : ∃ x, x ∉ carrier
  /-- There is no greatest element below the cut. -/
  no_max : ∀ x ∈ carrier, ∃ y ∈ carrier, x < y

namespace Cut

variable {B : Type} [LinearOrder B]

open Classical in
public noncomputable instance : LinearOrder (Cut B) where
  le p q := p.carrier ⊆ q.carrier
  le_refl _ := Subset.rfl
  le_trans _ _ _ := Subset.trans
  le_antisymm p q h h' := by
    cases p; cases q
    congr
    exact h.antisymm h'
  le_total p q := by
    by_contra! h
    obtain ⟨⟨x, hx, hx'⟩, y, hy, hy'⟩ := h.imp not_subset.1 not_subset.1
    rcases le_total x y with h1 | h1
    · exact hx' (q.lower h1 hy)
    · exact hy' (p.lower h1 hx)
  toDecidableLE := Classical.decRel _

public theorem le_iff {p q : Cut B} : p ≤ q ↔ p.carrier ⊆ q.carrier := Iff.rfl

public theorem lt_iff_exists {p q : Cut B} : p < q ↔ ∃ x ∈ q.carrier, x ∉ p.carrier := by
  rw [← not_le, le_iff, not_subset]

public theorem lt_of_mem {p : Cut B} {x y : B} (hx : x ∈ p.carrier) (hy : y ∉ p.carrier) :
    x < y := lt_of_not_ge fun h ↦ hy (p.lower h hx)

public noncomputable instance : TopologicalSpace (Cut B) := Preorder.topology _

public instance : OrderTopology (Cut B) := ⟨rfl⟩

private theorem exists_isLUB (s : Set (Cut B)) (hne : s.Nonempty) (hb : BddAbove s) :
    ∃ c, IsLUB s c := by
  obtain ⟨p, hp⟩ := hne
  obtain ⟨q, hq⟩ := hb
  let c : Cut B :=
    { carrier := ⋃ r ∈ s, r.carrier
      lower := fun x y hxy hy ↦ by
        obtain ⟨r, hr, hy⟩ := mem_iUnion₂.1 hy
        exact mem_iUnion₂.2 ⟨r, hr, r.lower hxy hy⟩
      nonempty := p.nonempty.imp fun x hx ↦ mem_iUnion₂.2 ⟨p, hp, hx⟩
      proper := q.proper.imp fun x hx h ↦ by
        obtain ⟨r, hr, hx'⟩ := mem_iUnion₂.1 h
        exact hx (hq hr hx')
      no_max := fun x hx ↦ by
        obtain ⟨r, hr, hx'⟩ := mem_iUnion₂.1 hx
        obtain ⟨y, hy, hxy⟩ := r.no_max x hx'
        exact ⟨y, mem_iUnion₂.2 ⟨r, hr, hy⟩, hxy⟩ }
  exact ⟨c, fun r hr ↦ le_iff.2 fun x hx ↦ mem_iUnion₂.2 ⟨r, hr, hx⟩, fun r hr ↦
    le_iff.2 (iUnion₂_subset fun t ht ↦ hr ht)⟩

section Dense

variable [DenselyOrdered B] [NoMinOrder B]

/-- The cut just below an element. -/
@[expose] public def below (x : B) : Cut B where
  carrier := Iio x
  lower _ _ h h' := lt_of_le_of_lt h h'
  nonempty := exists_lt x
  proper := ⟨x, lt_irrefl x⟩
  no_max y hy := (exists_between (show y < x from hy)).imp fun _ h ↦ ⟨h.2, h.1⟩

public theorem mem_below {x y : B} : y ∈ (below x).carrier ↔ y < x := Iff.rfl

public instance : DenselyOrdered (Cut B) := ⟨fun p q h ↦ by
  obtain ⟨x, hx, hx'⟩ := lt_iff_exists.1 h
  obtain ⟨y, hy, hxy⟩ := q.no_max x hx
  exact ⟨below y, lt_iff_exists.2 ⟨x, hxy, hx'⟩, lt_iff_exists.2 ⟨y, hy, lt_irrefl y⟩⟩⟩

public instance : NoMinOrder (Cut B) := ⟨fun p ↦ by
  obtain ⟨x, hx⟩ := p.nonempty
  exact ⟨below x, lt_iff_exists.2 ⟨x, hx, lt_irrefl x⟩⟩⟩

public instance [NoMaxOrder B] : NoMaxOrder (Cut B) := ⟨fun p ↦ by
  obtain ⟨x, hx⟩ := p.proper
  obtain ⟨y, hy⟩ := exists_gt x
  exact ⟨below y, lt_iff_exists.2 ⟨x, hy, hx⟩⟩⟩

public instance [Nonempty B] : Nonempty (Cut B) := ⟨below (Classical.arbitrary B)⟩

public instance [NoMaxOrder B] [Nonempty B] : PreconnectedSpace (Cut B) := by
  let := conditionallyCompleteLinearOrderOfExistsIsLUB (Cut B) exists_isLUB
  infer_instance

/-- An injective continuous map of the space of cuts to itself is monotone. -/
public theorem strictMono_or_strictAnti [NoMaxOrder B] [Nonempty B] {f : Cut B → Cut B}
    (hc : Continuous f) (hi : Function.Injective f) : StrictMono f ∨ StrictAnti f := by
  let := conditionallyCompleteLinearOrderOfExistsIsLUB (Cut B) exists_isLUB
  exact hc.strictMono_of_inj hi

end Dense

/-! ### Automorphisms -/

section Act

variable {s : Set B} (hs : ∀ x y : B, x < y → ∃ c ∈ s, x < c ∧ c < y)

include hs

/-- Cuts are determined by their traces on a dense set. -/
public theorem le_of_trace {p q : Cut B} (h : ∀ c ∈ s, c ∈ p.carrier → c ∈ q.carrier) :
    p ≤ q := le_iff.2 fun x hx ↦ by
  obtain ⟨y, hy, hxy⟩ := p.no_max x hx
  obtain ⟨c, hc, hxc, hcy⟩ := hs x y hxy
  exact q.lower hxc.le (h c hc (p.lower hcy.le hy))

public theorem exists_mem_trace (p : Cut B) : ∃ c ∈ s, c ∈ p.carrier := by
  obtain ⟨x, hx⟩ := p.nonempty
  obtain ⟨y, hy, hxy⟩ := p.no_max x hx
  obtain ⟨c, hc, -, hcy⟩ := hs x y hxy
  exact ⟨c, hc, p.lower hcy.le hy⟩

public theorem exists_notMem_trace [NoMaxOrder B] (p : Cut B) : ∃ c ∈ s, c ∉ p.carrier := by
  obtain ⟨x, hx⟩ := p.proper
  obtain ⟨y, hxy⟩ := exists_gt x
  obtain ⟨c, hc, hxc, -⟩ := hs x y hxy
  exact ⟨c, hc, fun h ↦ hx (p.lower hxc.le h)⟩

variable [NoMaxOrder B]

private def push (φ : s ≃o s) (p : Cut B) : Cut B where
  carrier := {x | ∃ y : s, (y : B) ∈ p.carrier ∧ x ≤ φ y}
  lower _ _ h := fun ⟨y, hy, h'⟩ ↦ ⟨y, hy, h.trans h'⟩
  nonempty := by
    obtain ⟨c, hc, hcp⟩ := exists_mem_trace hs p
    exact ⟨φ ⟨c, hc⟩, ⟨c, hc⟩, hcp, le_rfl⟩
  proper := by
    obtain ⟨c, hc, hcp⟩ := exists_notMem_trace hs p
    refine ⟨φ ⟨c, hc⟩, fun ⟨y, hy, h⟩ ↦ hcp (p.lower ?_ hy)⟩
    exact φ.le_iff_le.1 (show φ ⟨c, hc⟩ ≤ φ y from h)
  no_max := fun x ⟨y, hy, h⟩ ↦ by
    obtain ⟨z, hz, hyz⟩ := p.no_max _ hy
    obtain ⟨c, hc, hyc, hcz⟩ := hs _ _ hyz
    exact ⟨φ ⟨c, hc⟩, ⟨⟨c, hc⟩, p.lower hcz.le hz, le_rfl⟩,
      h.trans_lt (φ.strictMono (show y < ⟨c, hc⟩ from hyc))⟩

private theorem mem_push (φ : s ≃o s) (p : Cut B) (y : s) :
    (φ y : B) ∈ (push hs φ p).carrier ↔ (y : B) ∈ p.carrier :=
  ⟨fun ⟨_, hz, h⟩ ↦ p.lower (φ.le_iff_le.1 h) hz, fun h ↦ ⟨y, h, le_rfl⟩⟩

private theorem push_push {φ ψ : s ≃o s} (h : ∀ y, ψ (φ y) = y) (p : Cut B) :
    push hs ψ (push hs φ p) = p := by
  have key : ∀ y : s, (y : B) ∈ (push hs ψ (push hs φ p)).carrier ↔ (y : B) ∈ p.carrier :=
    fun y ↦ by
      have := mem_push hs ψ (push hs φ p) (φ y)
      rwa [h, mem_push] at this
  exact le_antisymm (le_of_trace hs fun c hc ↦ (key ⟨c, hc⟩).1)
    (le_of_trace hs fun c hc ↦ (key ⟨c, hc⟩).2)

/-- The automorphism of the order of cuts induced by an automorphism of a dense set. -/
public noncomputable def act (φ : s ≃o s) : Cut B ≃o Cut B where
  toFun := push hs φ
  invFun := push hs φ.symm
  left_inv := push_push hs φ.symm_apply_apply
  right_inv := push_push hs φ.apply_symm_apply
  map_rel_iff' {p q} := by
    change push hs φ p ≤ push hs φ q ↔ p ≤ q
    refine ⟨fun h ↦ le_of_trace hs fun c hc hcp ↦ ?_, fun h ↦ le_iff.2 fun x ⟨y, hy, hxy⟩ ↦
      ⟨y, h hy, hxy⟩⟩
    exact (mem_push hs φ q ⟨c, hc⟩).1 (h ((mem_push hs φ p ⟨c, hc⟩).2 hcp))

public theorem mem_act (φ : s ≃o s) (p : Cut B) (y : s) :
    (φ y : B) ∈ (act hs φ p).carrier ↔ (y : B) ∈ p.carrier := mem_push hs φ p y

public theorem act_eq (φ : s ≃o s) (p q : Cut B)
    (h : ∀ y : s, (y : B) ∈ p.carrier ↔ (φ y : B) ∈ q.carrier) : act hs φ p = q := by
  have key : ∀ y : s, (y : B) ∈ (act hs φ p).carrier ↔ (y : B) ∈ q.carrier := fun y ↦ by
    have h1 := mem_act hs φ p (φ.symm y)
    have h2 := h (φ.symm y)
    rw [φ.apply_symm_apply] at h1 h2
    exact h1.trans h2
  exact le_antisymm (le_of_trace hs fun c hc ↦ (key ⟨c, hc⟩).1)
    (le_of_trace hs fun c hc ↦ (key ⟨c, hc⟩).2)

end Act

end Cut

/-! ### Automorphisms of a countable dense order -/

/-- A lower set without greatest element whose complement has no least element. -/
public structure IsGap {N : Type*} [LinearOrder N] (L : Set N) : Prop where
  /-- The set is a lower set. -/
  lower : ∀ ⦃x y⦄, x ≤ y → y ∈ L → x ∈ L
  /-- The set has no greatest element. -/
  no_max : ∀ x ∈ L, ∃ y ∈ L, x < y
  /-- The complement has no least element. -/
  no_min : ∀ x ∉ L, ∃ y ∉ L, y < x

variable {N : Type*} [LinearOrder N] [Countable N] [DenselyOrdered N]

omit [Countable N] [DenselyOrdered N] in
private theorem IsGap.lt {L : Set N} (hL : IsGap L) {x y : N} (hx : x ∈ L) (hy : y ∉ L) : x < y :=
  lt_of_not_ge fun h ↦ hy (hL.lower h hx)

private theorem iso_segments {L Q R U : Set N} (hL : IsGap L) (hQ : IsGap Q) (hR : IsGap R)
    (hU : IsGap U) (hLQ : (Q \ L).Nonempty) (hRU : (U \ R).Nonempty) :
    Nonempty (↥(Q \ L) ≃o ↥(U \ R)) := by
  have key : ∀ {L Q : Set N}, IsGap L → IsGap Q → DenselyOrdered ↥(Q \ L) ∧
      NoMinOrder ↥(Q \ L) ∧ NoMaxOrder ↥(Q \ L) := fun hL hQ ↦ by
    refine ⟨⟨fun x y h ↦ ?_⟩, ⟨fun x ↦ ?_⟩, ⟨fun x ↦ ?_⟩⟩
    · obtain ⟨z, hz, hz'⟩ := exists_between (show (x : N) < y from h)
      exact ⟨⟨z, hQ.lower hz'.le y.property.1, fun h' ↦ x.property.2 (hL.lower hz.le h')⟩, hz, hz'⟩
    · obtain ⟨z, hz, hz'⟩ := hL.no_min x x.property.2
      exact ⟨⟨z, hQ.lower hz'.le x.property.1, hz⟩, hz'⟩
    · obtain ⟨z, hz, hz'⟩ := hQ.no_max x x.property.1
      exact ⟨⟨z, hz, fun h' ↦ x.property.2 (hL.lower hz'.le h')⟩, hz'⟩
  obtain ⟨_, _, _⟩ := key hL hQ
  obtain ⟨_, _, _⟩ := key hR hU
  have := hLQ.to_subtype
  have := hRU.to_subtype
  exact Order.iso_of_countable_dense _ _

/-- Two cuts between given cuts are exchanged by an automorphism that is the identity outside the
given cuts. -/
public theorem exists_move {L Q R U : Set N} (hL : IsGap L) (hQ : IsGap Q) (hR : IsGap R)
    (hU : IsGap U) (hLQ : (Q \ L).Nonempty) (hLR : (R \ L).Nonempty) (hQU : (U \ Q).Nonempty)
    (hRU : (U \ R).Nonempty) :
    ∃ σ : N ≃o N, (∀ x, σ x ∈ R ↔ x ∈ Q) ∧
      ∀ x, σ x ≠ x → x ∉ L ∧ σ x ∉ L ∧ x ∈ U ∧ σ x ∈ U := by
  classical
  obtain ⟨f⟩ := iso_segments hL hQ hL hR hLQ hLR
  obtain ⟨g⟩ := iso_segments hQ hU hR hU hQU hRU
  have sub : ∀ {L Q : Set N}, IsGap L → IsGap Q → (Q \ L).Nonempty → L ⊆ Q :=
    fun hL hQ ⟨x, hx, hx'⟩ y hy ↦ hQ.lower (hL.lt hy hx').le hx
  have sLQ := sub hL hQ hLQ
  have sLR := sub hL hR hLR
  have sQU := sub hQ hU hQU
  have sRU := sub hR hU hRU
  let σ : N → N := fun x ↦ if h : x ∈ Q \ L then f ⟨x, h⟩ else
    if h : x ∈ U \ Q then g ⟨x, h⟩ else x
  have c1 : ∀ x (h : x ∈ Q \ L), σ x = f ⟨x, h⟩ := fun x h ↦ dite_eq_left h
  have c2 : ∀ x (h : x ∈ U \ Q), σ x = g ⟨x, h⟩ := fun x h ↦
    (dite_eq_right fun h' ↦ h.2 h'.1).trans (dite_eq_left h)
  have c3 : ∀ x, x ∉ Q \ L → x ∉ U \ Q → σ x = x := fun x h h' ↦
    (dite_eq_right h).trans (dite_eq_right h')
  have c4 : ∀ x ∈ L, σ x = x := fun x h ↦ c3 x (fun h' ↦ h'.2 h) fun h' ↦ h'.2 (sLQ h)
  have c5 : ∀ x ∉ U, σ x = x := fun x h ↦ c3 x (fun h' ↦ h (sQU h'.1)) fun h' ↦ h h'.1
  have m1 : ∀ x ∈ Q \ L, σ x ∈ R \ L := fun x h ↦ by rw [c1 x h]; exact (f _).property
  have m2 : ∀ x ∈ U \ Q, σ x ∈ U \ R := fun x h ↦ by rw [c2 x h]; exact (g _).property
  have hσL : ∀ x ∉ L, σ x ∉ L := fun x h ↦ by
    by_cases hxQ : x ∈ Q
    · exact (m1 x ⟨hxQ, h⟩).2
    by_cases hxU : x ∈ U
    · exact fun h' ↦ (m2 x ⟨hxU, hxQ⟩).2 (sLR h')
    · rwa [c5 x hxU]
  have hσU : ∀ x ∈ U, σ x ∈ U := fun x h ↦ by
    by_cases hxQ : x ∈ Q
    · by_cases hxL : x ∈ L
      · rwa [c4 x hxL]
      · exact sRU (m1 x ⟨hxQ, hxL⟩).1
    · exact (m2 x ⟨h, hxQ⟩).1
  have hσR : ∀ x, σ x ∈ R ↔ x ∈ Q := fun x ↦ by
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · by_contra hxQ
      by_cases hxU : x ∈ U
      · exact (m2 x ⟨hxU, hxQ⟩).2 h
      · rw [c5 x hxU] at h
        exact hxU (sRU h)
    · by_cases hxL : x ∈ L
      · rw [c4 x hxL]; exact sLR hxL
      · exact (m1 x ⟨h, hxL⟩).1
  have mono : StrictMono σ := fun x y hxy ↦ by
    by_cases hyL : y ∈ L
    · rwa [c4 y hyL, c4 x (hL.lower hxy.le hyL)]
    by_cases hxL : x ∈ L
    · rw [c4 x hxL]
      exact hL.lt hxL (hσL y hyL)
    by_cases hyQ : y ∈ Q
    · have hxQ := hQ.lower hxy.le hyQ
      rw [c1 x ⟨hxQ, hxL⟩, c1 y ⟨hyQ, hyL⟩]
      exact f.strictMono hxy
    by_cases hxQ : x ∈ Q
    · exact hR.lt ((hσR x).2 hxQ) fun h ↦ hyQ ((hσR y).1 h)
    by_cases hyU : y ∈ U
    · have hxU := hU.lower hxy.le hyU
      rw [c2 x ⟨hxU, hxQ⟩, c2 y ⟨hyU, hyQ⟩]
      exact g.strictMono hxy
    by_cases hxU : x ∈ U
    · rw [c5 y hyU]
      exact hU.lt (hσU x hxU) hyU
    · rwa [c5 x hxU, c5 y hyU]
  have surj : Function.Surjective σ := fun y ↦ by
    by_cases hyL : y ∈ L
    · exact ⟨y, c4 y hyL⟩
    by_cases hyR : y ∈ R
    · refine ⟨f.symm ⟨y, hyR, hyL⟩, ?_⟩
      rw [c1 _ (f.symm ⟨y, hyR, hyL⟩).property]
      simp
    by_cases hyU : y ∈ U
    · refine ⟨g.symm ⟨y, hyU, hyR⟩, ?_⟩
      rw [c2 _ (g.symm ⟨y, hyU, hyR⟩).property]
      simp
    · exact ⟨y, c5 y hyU⟩
  refine ⟨mono.orderIsoOfSurjective σ surj, hσR, fun x hx ↦ ?_⟩
  have h1 : x ∉ L := fun h ↦ hx (c4 x h)
  have h2 : x ∈ U := by
    by_contra h
    exact hx (c5 x h)
  exact ⟨h1, hσL x h1, h2, hσU x h2⟩

end TopologyByExample.OpenProblems.Resolved.CoherentLine
