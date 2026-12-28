/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Bases

/-!
# Cutting a compact set at a point

A continuous weak selection on a Hausdorff space is an open tournament. A compact set is cut at a
point into the part below and the part above the point, and one of the two parts is kept by a rule
that never loses the lower part of a decomposition into two parts one of which is below the other.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CompactSelection

/-- An open tournament on a topological space. -/
structure Tournament (X : Type) [TopologicalSpace X] where
  /-- The relation `x < y`, not necessarily transitive. -/
  lt : X → X → Prop
  irrefl : ∀ x, ¬lt x x
  asymm : ∀ {x y}, lt x y → ¬lt y x
  total : ∀ {x y}, x ≠ y → lt x y ∨ lt y x
  isOpen : IsOpen {p : X × X | lt p.1 p.2}

/-- A continuous weak selection on a Hausdorff space gives an open tournament. -/
def Tournament.ofSelection {X : Type} [TopologicalSpace X] [T2Space X] (f : X × X → X)
    (hf : Continuous f) (hs : ∀ x y, f (x, y) = f (y, x))
    (hm : ∀ x y, f (x, y) = x ∨ f (x, y) = y) : Tournament X where
  lt x y := x ≠ y ∧ f (x, y) = x
  irrefl x h := h.1 rfl
  asymm {x y} h h' := h.1 (h.2.symm.trans ((hs x y).trans h'.2))
  total {x y} h := (hm x y).imp (fun he ↦ ⟨h, he⟩) fun he ↦ ⟨h.symm, (hs y x).trans he⟩
  isOpen := by
    rw [isOpen_iff_mem_nhds]
    rintro ⟨x, y⟩ ⟨hne, he⟩
    obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation hne
    have h1 : f ⁻¹' U ∈ 𝓝 (x, y) := hf.continuousAt.preimage_mem_nhds (he ▸ hU.mem_nhds hx)
    filter_upwards [h1, (hU.prod hV).mem_nhds ⟨hx, hy⟩] with p hp hp'
    refine ⟨fun h ↦ hd.le_bot ⟨hp'.1, h ▸ hp'.2⟩, (hm p.1 p.2).resolve_right fun h ↦ ?_⟩
    exact hd.le_bot ⟨(show p.2 ∈ U from h ▸ hp), hp'.2⟩

namespace Tournament

variable {X : Type} [TopologicalSpace X] (T : Tournament X)

/-- Every point of the first set is below every point of the second one. -/
def Before (A B : Set X) : Prop := ∀ a ∈ A, ∀ b ∈ B, T.lt a b

/-- The points below `d`. -/
def lower (d : X) : Set X := {x | T.lt x d}

/-- The points above `d`. -/
def upper (d : X) : Set X := {x | T.lt d x}

/-- The points of `S` above `d` that are below every point of `S` below `d`. -/
def lowest (S : Set X) (d : X) : Set X := {x ∈ S ∩ T.upper d | ∀ l ∈ S ∩ T.lower d, T.lt x l}

/-- The upper part of `S` is good if it has elements that are below the whole lower part, and none
of its other elements is below all of these. -/
def Good (S : Set X) (d : X) : Prop :=
  (T.lowest S d).Nonempty ∧
    ∀ e ∈ S ∩ T.upper d, e ∈ T.lowest S d ∨ ∃ r ∈ T.lowest S d, T.lt r e

open Classical in
/-- The part of `S` that is kept when `S` is cut at `d`. -/
noncomputable def cut (S : Set X) (d : X) : Set X :=
  if d ∈ S then if (S ∩ T.lower d).Nonempty then closure (S ∩ T.lower d) else S
  else if T.Good S d then S ∩ T.upper d else S ∩ T.lower d

variable {T}

theorem isOpen_lower (d : X) : IsOpen (T.lower d) :=
  T.isOpen.preimage (continuous_id.prodMk continuous_const)

theorem isOpen_upper (d : X) : IsOpen (T.upper d) :=
  T.isOpen.preimage (continuous_const.prodMk continuous_id)

theorem notMem_lower (d : X) : d ∉ T.lower d := T.irrefl d

theorem notMem_upper (d : X) : d ∉ T.upper d := T.irrefl d

theorem disjoint_lower_upper (d : X) : Disjoint (T.lower d) (T.upper d) :=
  disjoint_left.mpr fun _ h h' ↦ T.asymm h h'

theorem mem_lower_or_upper {x d : X} (h : x ≠ d) : x ∈ T.lower d ∨ x ∈ T.upper d := T.total h

theorem mem_lower_or_upper_of_notMem {S : Set X} {x d : X} (hx : x ∈ S) (hd : d ∉ S) :
    x ∈ T.lower d ∨ x ∈ T.upper d := mem_lower_or_upper fun he ↦ hd (he ▸ hx)

theorem Before.disjoint {A B : Set X} (h : T.Before A B) : Disjoint A B :=
  disjoint_left.mpr fun x hx hx' ↦ T.irrefl x (h x hx x hx')

theorem Before.mono {A B A' B' : Set X} (h : T.Before A B) (hA : A' ⊆ A) (hB : B' ⊆ B) :
    T.Before A' B' := fun a ha b hb ↦ h a (hA ha) b (hB hb)

theorem closure_lower_subset (S : Set X) (d : X) :
    closure (S ∩ T.lower d) ⊆ T.lower d ∪ {d} := by
  intro x hx
  by_contra h
  rw [mem_union, not_or] at h
  have hxu : x ∈ T.upper d := (mem_lower_or_upper h.2).resolve_left h.1
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx _ (isOpen_upper d) hxu
  exact (disjoint_lower_upper d).le_bot ⟨hy'.2, hy⟩

theorem inter_upper_eq {S : Set X} {d : X} (hd : d ∉ S) : S ∩ T.upper d = S \ T.lower d := by
  ext x
  refine and_congr_right fun hx ↦ ⟨fun h h' ↦ (disjoint_lower_upper d).le_bot ⟨h', h⟩, fun h ↦ ?_⟩
  exact (mem_lower_or_upper_of_notMem hx hd).resolve_left h

theorem inter_lower_eq {S : Set X} {d : X} (hd : d ∉ S) : S ∩ T.lower d = S \ T.upper d := by
  ext x
  refine and_congr_right fun hx ↦ ⟨fun h h' ↦ (disjoint_lower_upper d).le_bot ⟨h, h'⟩, fun h ↦ ?_⟩
  exact (mem_lower_or_upper_of_notMem hx hd).resolve_right h

theorem isCompact_upper {S : Set X} (hS : IsCompact S) {d : X} (hd : d ∉ S) :
    IsCompact (S ∩ T.upper d) := inter_upper_eq (T := T) hd ▸ hS.diff (isOpen_lower d)

theorem isCompact_lower {S : Set X} (hS : IsCompact S) {d : X} (hd : d ∉ S) :
    IsCompact (S ∩ T.lower d) := inter_lower_eq (T := T) hd ▸ hS.diff (isOpen_upper d)

theorem cut_of_mem {S : Set X} {d : X} (hd : d ∈ S) (h : (S ∩ T.lower d).Nonempty) :
    T.cut S d = closure (S ∩ T.lower d) := by
  rw [cut, ite_eq_left hd, ite_eq_left h]

theorem cut_of_least {S : Set X} {d : X} (hd : d ∈ S) (h : ¬(S ∩ T.lower d).Nonempty) :
    T.cut S d = S := by
  rw [cut, ite_eq_left hd, ite_eq_right h]

theorem cut_of_good {S : Set X} {d : X} (hd : d ∉ S) (h : T.Good S d) :
    T.cut S d = S ∩ T.upper d := by
  rw [cut, ite_eq_right hd, ite_eq_left h]

theorem cut_of_not_good {S : Set X} {d : X} (hd : d ∉ S) (h : ¬T.Good S d) :
    T.cut S d = S ∩ T.lower d := by
  rw [cut, ite_eq_right hd, ite_eq_right h]

/-- If nothing lies below the point, the upper part is good. -/
theorem good_of_lower_empty {S : Set X} {d : X} (hS : S.Nonempty) (hd : d ∉ S)
    (h : ¬(S ∩ T.lower d).Nonempty) : T.Good S d := by
  have hl {x} (hx : x ∈ S) : x ∈ T.lowest S d :=
    ⟨⟨hx, (mem_lower_or_upper_of_notMem hx hd).resolve_left fun h' ↦ h ⟨x, hx, h'⟩⟩,
      fun l hl ↦ (h ⟨l, hl⟩).elim⟩
  exact ⟨hS.imp fun x hx ↦ hl hx, fun e he ↦ Or.inl (hl he.1)⟩

theorem cut_nonempty {S : Set X} {d : X} (hS : S.Nonempty) : (T.cut S d).Nonempty := by
  unfold cut
  split_ifs with h1 h2 h3
  · exact h2.closure
  · exact hS
  · exact h3.1.imp fun _ h ↦ h.1
  · by_contra h
    exact h3 (good_of_lower_empty hS h1 h)

theorem cut_subset {S : Set X} {d : X} (hS : IsClosed S) : T.cut S d ⊆ S := by
  unfold cut
  split_ifs
  · exact closure_minimal inter_subset_left hS
  · exact subset_rfl
  · exact inter_subset_left
  · exact inter_subset_left

theorem isCompact_cut [T2Space X] {S : Set X} {d : X} (hS : IsCompact S) :
    IsCompact (T.cut S d) := by
  unfold cut
  split_ifs with h1
  · exact hS.of_isClosed_subset isClosed_closure (closure_minimal inter_subset_left hS.isClosed)
  · exact hS
  · exact isCompact_upper hS h1
  · exact isCompact_lower hS h1

/-- Cutting does not mix up a lower part and an upper part. -/
theorem cut_union_inter {P Q : Set X} {d : X} (hP : IsClosed P) (hPn : P.Nonempty)
    (h : T.Before P Q) : T.cut (P ∪ Q) d ∩ P = T.cut P d := by
  by_cases hdP : d ∈ P
  · have hl : (P ∪ Q) ∩ T.lower d = P ∩ T.lower d := by
      rw [union_inter_distrib_right, union_eq_left]
      exact fun q hq ↦ (T.asymm (h d hdP q hq.1) hq.2).elim
    by_cases hn : (P ∩ T.lower d).Nonempty
    · rw [cut_of_mem (mem_union_left Q hdP) (by rwa [hl]), hl, cut_of_mem hdP hn]
      exact inter_eq_left.mpr (closure_minimal inter_subset_left hP)
    · rw [cut_of_least (mem_union_left Q hdP) (by rwa [hl]), cut_of_least hdP hn]
      exact union_inter_cancel_left
  by_cases hdQ : d ∈ Q
  · have hPl : P ⊆ T.lower d := fun p hp ↦ h p hp d hdQ
    have hng : ¬T.Good P d := fun hg ↦ by
      obtain ⟨x, hx, -⟩ := hg.1
      exact (disjoint_lower_upper d).le_bot ⟨hPl hx.1, hx.2⟩
    have hsub : P ⊆ (P ∪ Q) ∩ T.lower d := fun p hp ↦ ⟨Or.inl hp, hPl hp⟩
    rw [cut_of_mem (mem_union_right P hdQ) (hPn.mono hsub), cut_of_not_good hdP hng,
      inter_eq_left.mpr hPl]
    exact inter_eq_right.mpr (hsub.trans subset_closure)
  have hd : d ∉ P ∪ Q := fun hc ↦ hc.elim hdP hdQ
  have hgood : T.Good (P ∪ Q) d ↔ T.Good P d := by
    by_cases hn : (P ∩ T.lower d).Nonempty
    · obtain ⟨l₀, hl₀⟩ := hn
      have hlow : T.lowest (P ∪ Q) d = T.lowest P d := by
        ext x
        constructor
        · rintro ⟨⟨hx | hx, hxu⟩, hxl⟩
          · exact ⟨⟨hx, hxu⟩, fun l hl ↦ hxl l ⟨Or.inl hl.1, hl.2⟩⟩
          · exact (T.asymm (h l₀ hl₀.1 x hx) (hxl l₀ ⟨Or.inl hl₀.1, hl₀.2⟩)).elim
        · rintro ⟨⟨hx, hxu⟩, hxl⟩
          refine ⟨⟨Or.inl hx, hxu⟩, ?_⟩
          rintro l ⟨hl | hl, hll⟩
          · exact hxl l ⟨hl, hll⟩
          · exact h x hx l hl
      rw [Good, Good, hlow]
      refine and_congr_right fun hne ↦ ⟨fun hg e he ↦ hg e ⟨Or.inl he.1, he.2⟩, ?_⟩
      rintro hg e ⟨he | he, heu⟩
      · exact hg e ⟨he, heu⟩
      · obtain ⟨r, hr⟩ := hne
        exact Or.inr ⟨r, hr, h r hr.1.1 e he⟩
    · refine iff_of_true ?_ (good_of_lower_empty hPn hdP hn)
      have hl {x} (hx : x ∈ P) : x ∈ T.lowest (P ∪ Q) d := by
        refine ⟨⟨Or.inl hx, (mem_lower_or_upper_of_notMem hx hdP).resolve_left
          fun h' ↦ hn ⟨x, hx, h'⟩⟩, ?_⟩
        rintro l ⟨hl | hl, hll⟩
        · exact (hn ⟨l, hl, hll⟩).elim
        · exact h x hx l hl
      obtain ⟨x, hx⟩ := hPn
      refine ⟨⟨x, hl hx⟩, ?_⟩
      rintro e ⟨he | he, -⟩
      · exact Or.inl (hl he)
      · exact Or.inr ⟨x, hl hx, h x hx e he⟩
  have hinter (A : Set X) : (P ∪ Q) ∩ A ∩ P = P ∩ A := by
    ext x
    constructor
    · exact fun hx ↦ ⟨hx.2, hx.1.2⟩
    · exact fun hx ↦ ⟨⟨Or.inl hx.1, hx.2⟩, hx.1⟩
  by_cases hg : T.Good P d
  · rw [cut_of_good hd (hgood.mpr hg), cut_of_good hdP hg, hinter]
  · rw [cut_of_not_good hd (mt hgood.mp hg), cut_of_not_good hdP hg, hinter]

/-- A least element is never lost. -/
theorem least_mem_cut {S : Set X} {m d : X} (hm : m ∈ S) (hl : ∀ x ∈ S, x ≠ m → T.lt m x) :
    m ∈ T.cut S d := by
  unfold cut
  split_ifs with h1 h2 h3
  · refine subset_closure ⟨hm, hl d h1 ?_⟩
    rintro rfl
    obtain ⟨x, hx, hxd⟩ := h2
    exact T.asymm hxd (hl x hx fun h ↦ T.irrefl d (h ▸ hxd))
  · exact hm
  · refine ⟨hm, (mem_lower_or_upper_of_notMem hm h1).resolve_left fun hmd ↦ ?_⟩
    obtain ⟨x, ⟨hx, hxu⟩, hxl⟩ := h3.1
    refine T.asymm (hl x hx ?_) (hxl m ⟨hm, hmd⟩)
    rintro rfl
    exact T.asymm hmd hxu
  · refine ⟨hm, (mem_lower_or_upper_of_notMem hm h1).resolve_right fun hmd ↦ h3 ?_⟩
    have hmm : m ∈ T.lowest S d := ⟨⟨hm, hmd⟩, fun l hll ↦ hl l hll.1 fun h ↦
      T.asymm hmd (h ▸ hll.2)⟩
    refine ⟨⟨m, hmm⟩, fun e he ↦ ?_⟩
    by_cases hem : e = m
    · exact Or.inl (hem ▸ hmm)
    · exact Or.inr ⟨m, hmm, hl e he.1 hem⟩

end Tournament

end TopologyByExample.OpenProblems.Resolved.CompactSelection
