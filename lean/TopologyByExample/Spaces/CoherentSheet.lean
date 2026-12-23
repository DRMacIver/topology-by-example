/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.Separation
import all TopologyByExample.Theorems.CpFan

/-!
# Sheets of points over a coherent family of functions

Fix a coherent family of finite-to-one functions `h a` from the ordinals below `a` to the natural
numbers, for all countable ordinals `a`. The *sheet* is the set of all pairs of a countable ordinal
`ξ` and a natural number `n`. For every `a` let `A a` be the set of all pairs in the sheet with
`ξ < a` and `h a ξ ≤ n`, and let `B a` be the set of all pairs with `ξ < a` and `n < h a ξ`. Two
sets of the first kind differ in only finitely many points below the smaller index, and so do two
sets of the second kind.

Give the sheet the discrete topology and attach to it a copy of the countable ordinals: the points
of `A a` that are not in `A b` converge to the points between `b` and `a`. Then attach an apex. A
set is a neighbourhood of the apex if it contains the apex and almost all points of each `B a`.

The space is countably compact. Every neighbourhood of the apex contains all pairs with first
component above some countable ordinal. So it accumulates at all large ordinals. Hence the space is
not regular and not even semiregular.

## Main definitions

* `TopologyByExample.CoherentSheet`: the sheet with the countable ordinals and the apex.

## Main statements

* `TopologyByExample.CoherentSheet.exists_bound`: a neighbourhood of an apex contains all points of
  the sheet above some ordinal.
* `TopologyByExample.CoherentSheet.exists_tendsto`: the choice of convergent sequences.
* `TopologyByExample.CoherentSheet.countablyCompactSpace`,
  `TopologyByExample.CoherentSheet.not_regularSpace`,
  `TopologyByExample.CoherentSheet.not_semiregularSpace`,
  `TopologyByExample.CoherentSheet.not_firstCountableTopology`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-! ### The two families of sets -/

namespace CoherentSheet

/-- The points of the sheet. -/
abbrev Point := OmegaOne × ℕ

/-- The points below `a` on or above the graph of the function with index `a`. -/
def above (a : OmegaOne) : Set Point := {x | x.1 < a ∧ OmegaOne.coherentSeq a x.1 ≤ x.2}

/-- The points below `a` under the graph of the function with index `a`. -/
def below (a : OmegaOne) : Set Point := {x | x.1 < a ∧ x.2 < OmegaOne.coherentSeq a x.1}

/-- The points below `b` that lie above one of two graphs and under the other form a finite set. -/
private theorem finite_change {a b : OmegaOne} (h : b < a) :
    {x : Point | x.1 < b ∧ ((OmegaOne.coherentSeq a x.1 ≤ x.2 ∧ x.2 < OmegaOne.coherentSeq b x.1) ∨
      (OmegaOne.coherentSeq b x.1 ≤ x.2 ∧ x.2 < OmegaOne.coherentSeq a x.1))}.Finite := by
  let M (ξ : OmegaOne) : ℕ := max (OmegaOne.coherentSeq a ξ) (OmegaOne.coherentSeq b ξ)
  refine ((OmegaOne.finite_coherentSeq_ne h).biUnion fun ξ _ ↦
    (finite_Iio (M ξ)).image (Prod.mk ξ)).subset ?_
  rintro ⟨ξ, n⟩ ⟨hξ, hn⟩
  refine mem_iUnion₂.2 ⟨ξ, ⟨hξ, fun h ↦ ?_⟩, n, ?_, rfl⟩
  · have h : OmegaOne.coherentSeq a ξ = OmegaOne.coherentSeq b ξ := h
    simp only [h] at hn
    omega
  · rcases hn with hn | hn
    · exact hn.2.trans_le (le_max_right _ _)
    · exact hn.2.trans_le (le_max_left _ _)

/-- The members of the first family increase up to finite sets. -/
theorem above_mono {a b : OmegaOne} (h : b ≤ a) : (above b \ above a).Finite := by
  rcases h.eq_or_lt with rfl | h
  · simp
  refine (finite_change h).subset fun x hx ↦ ⟨hx.1.1, Or.inr ⟨hx.1.2, ?_⟩⟩
  exact not_le.1 fun h' ↦ hx.2 ⟨hx.1.1.trans h, h'⟩

/-- The members of the second family increase up to finite sets. -/
theorem below_mono {a b : OmegaOne} (h : b ≤ a) : (below b \ below a).Finite := by
  rcases h.eq_or_lt with rfl | h
  · simp
  refine (finite_change h).subset fun x hx ↦ ⟨hx.1.1, Or.inl ⟨?_, hx.1.2⟩⟩
  exact not_lt.1 fun h' ↦ hx.2 ⟨hx.1.1.trans h, h'⟩

/-- A member of the first family and a member of the second have finite intersection. -/
theorem finite_inter (a b : OmegaOne) : (above a ∩ below b).Finite := by
  refine ((above_mono (le_max_left a b)).union (below_mono (le_max_right a b))).subset fun x hx ↦ ?_
  by_cases h : x ∈ above (max a b)
  · exact Or.inr ⟨hx.2, fun h' ↦ (h.2.trans_lt h'.2).false⟩
  · exact Or.inl ⟨hx.1, h⟩

/-- All points below `a` belong to one of the two sets with index `a`. -/
theorem mem_or {a : OmegaOne} {x : Point} (h : x.1 < a) : x ∈ above a ∨ x ∈ below a :=
  (le_or_gt (OmegaOne.coherentSeq a x.1) x.2).imp (fun k ↦ ⟨h, k⟩) fun k ↦ ⟨h, k⟩

/-- A set that meets every member of the second family in a finite set contains no points above
some countable ordinal. -/
theorem exists_bound_of_finite {S : Set Point} (hS : ∀ c, (S ∩ below c).Finite) :
    ∃ b, ∀ x ∈ S, x.1 < b := by
  suffices h : ∀ n, BddAbove {ξ | (ξ, n) ∈ S} by
    choose f hf using h
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
    obtain ⟨c, hc⟩ := exists_gt b
    exact ⟨c, fun x hx ↦ ((hf x.2 hx).trans (hb (mem_range_self x.2))).trans_lt hc⟩
  intro n
  by_contra h
  have hinf : {ξ | (ξ, n) ∈ S}.Infinite := fun hf ↦ h hf.bddAbove
  let e := hinf.natEmbedding
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range fun k ↦ (e k : OmegaOne))
  obtain ⟨c, hc⟩ := exists_gt b
  have hlt (k : ℕ) : (e k : OmegaOne) < c := (hb (mem_range_self k)).trans_lt hc
  have h1 : (range fun k ↦ (e k : OmegaOne)).Infinite :=
    infinite_range_of_injective (Subtype.val_injective.comp e.injective)
  refine (h1.sdiff (OmegaOne.finite_coherentSeq_le c n)) ?_
  refine ((hS c).image Prod.fst).subset ?_
  rintro _ ⟨⟨k, rfl⟩, hk⟩
  exact ⟨(e k, n), ⟨(e k).property, hlt k, not_le.1 fun h ↦ hk ⟨hlt k, h⟩⟩, rfl⟩

/-- The increments of the first family are infinite. -/
theorem infinite_diff {a b : OmegaOne} (h : b < a) : (above a \ above b).Infinite := by
  refine ((Ici_infinite (OmegaOne.coherentSeq a b)).image
    (f := fun n : ℕ ↦ ((b, n) : Point)) fun _ _ _ _ h ↦ (Prod.ext_iff.1 h).2).mono ?_
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨⟨h, hn⟩, fun h ↦ h.1.false⟩

/-- Some member of the second family is infinite. -/
theorem exists_infinite : ∃ c, (below c).Infinite := by
  by_contra! h
  obtain ⟨b, hb⟩ := exists_bound_of_finite (S := univ) fun c ↦ (h c).subset inter_subset_right
  exact (hb (b, 0) trivial).false

/-- The two families increase up to finite sets, and two members of different families have finite
intersection. The increments of the first family are infinite. A set that meets every member of the
second family in a finite set is bounded. -/
theorem sheet_properties :
    (∀ a b, b ≤ a → (above b \ above a).Finite ∧ (below b \ below a).Finite) ∧
    (∀ a b, (above a ∩ below b).Finite) ∧ (∀ a b, b < a → (above a \ above b).Infinite) ∧
    ∀ S : Set Point, (∀ c, (S ∩ below c).Finite) → ∃ b, ∀ x ∈ S, x.1 < b :=
  ⟨fun _ _ h ↦ ⟨above_mono h, below_mono h⟩, finite_inter, fun _ _ h ↦ infinite_diff h,
    fun _ h ↦ exists_bound_of_finite h⟩

/-- The points of the sheet above `b` in the increment from `b` to `a`. -/
theorem infinite_column {a b : OmegaOne} (h : b < a) :
    {x | x ∈ above a ∧ x ∉ above b ∧ b ≤ x.1}.Infinite := by
  refine ((Ici_infinite (OmegaOne.coherentSeq a b)).image
    (f := fun n : ℕ ↦ ((b, n) : Point)) fun _ _ _ _ h ↦ (Prod.ext_iff.1 h).2).mono ?_
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨⟨h, hn⟩, fun h ↦ h.1.false, le_rfl⟩

/-- There are only countably many points of the sheet below an ordinal. -/
theorem countable_below (a : OmegaOne) : {x : Point | x.1 < a}.Countable :=
  ((OmegaOne.countable_Iio a).prod (countable_univ (α := ℕ))).mono
    fun x (hx : x.1 < a) ↦ mk_mem_prod hx (mem_univ x.2)

end CoherentSheet

open CoherentSheet

/-- The sheet with the countable ordinals and an apex. -/
inductive CoherentSheet : Type
  /-- An isolated point of the sheet. -/
  | pt : Point → CoherentSheet
  /-- An ordinal. -/
  | edge : OmegaOne → CoherentSheet
  /-- The apex. -/
  | apex : CoherentSheet

namespace CoherentSheet

/-- The interval from `b` to `a` lies in `U`, together with almost all points of
`above a \ above b`. -/
def Fits (U : Set CoherentSheet) (a b : OmegaOne) : Prop :=
  b < a ∧ (∀ t, b < t → t ≤ a → edge t ∈ U) ∧
    {n | n ∈ above a ∧ n ∉ above b ∧ pt n ∉ U}.Finite

/-- The lower ordinal can be raised. -/
theorem Fits.raise {U : Set CoherentSheet} {a b c : OmegaOne} (h : Fits U a b) (hbc : b ≤ c)
    (hca : c < a) : Fits U a c := by
  refine ⟨hca, fun t ht ↦ h.2.1 t (hbc.trans_lt ht), ?_⟩
  refine (h.2.2.union (above_mono hbc)).subset fun n hn ↦ ?_
  by_cases hb : n ∈ above b
  · exact Or.inr ⟨hb, hn.2.1⟩
  · exact Or.inl ⟨hn.1, hb, hn.2.2⟩

/-- The condition is inherited by larger sets. -/
theorem Fits.mono {U V : Set CoherentSheet} {a b : OmegaOne} (h : Fits U a b) (hUV : U ⊆ V) :
    Fits V a b :=
  ⟨h.1, fun t ht ht' ↦ hUV (h.2.1 t ht ht'),
    h.2.2.subset fun _ hn ↦ ⟨hn.1, hn.2.1, fun h ↦ hn.2.2 (hUV h)⟩⟩

instance : TopologicalSpace CoherentSheet where
  IsOpen U := (∀ a, ⊥ < a → edge a ∈ U → ∃ b, Fits U a b) ∧
    (apex ∈ U → ∀ c, {n | n ∈ below c ∧ pt n ∉ U}.Finite)
  isOpen_univ := ⟨fun _ ha _ ↦ ⟨⊥, ha, fun _ _ _ ↦ trivial, by simp⟩, by simp⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun a ha h ↦ ?_, fun h c ↦ ?_⟩
    · obtain ⟨b, hb⟩ := hU.1 a ha h.1
      obtain ⟨c, hc⟩ := hV.1 a ha h.2
      have hm := max_lt hb.1 hc.1
      have h₁ := hb.raise (le_max_left _ c) hm
      have h₂ := hc.raise (le_max_right b _) hm
      refine ⟨_, hm, fun t ht ht' ↦ ⟨h₁.2.1 t ht ht', h₂.2.1 t ht ht'⟩, ?_⟩
      refine (h₁.2.2.union h₂.2.2).subset fun n hn ↦ ?_
      by_cases h : pt n ∈ U
      · exact Or.inr ⟨hn.1, hn.2.1, fun h' ↦ hn.2.2 ⟨h, h'⟩⟩
      · exact Or.inl ⟨hn.1, hn.2.1, h⟩
    · refine ((hU.2 h.1 c).union (hV.2 h.2 c)).subset fun n hn ↦ ?_
      by_cases h : pt n ∈ U
      · exact Or.inr ⟨hn.1, fun h' ↦ hn.2 ⟨h, h'⟩⟩
      · exact Or.inl ⟨hn.1, h⟩
  isOpen_sUnion S h := by
    refine ⟨fun a ha hx ↦ ?_, fun hx c ↦ ?_⟩
    · obtain ⟨U, hU, he⟩ := hx
      obtain ⟨b, hb⟩ := (h U hU).1 a ha he
      exact ⟨b, hb.mono (subset_sUnion_of_mem hU)⟩
    · obtain ⟨U, hU, he⟩ := hx
      exact ((h U hU).2 he c).subset fun n hn ↦
        ⟨hn.1, fun h' ↦ hn.2 (mem_sUnion_of_mem h' hU)⟩

/-- The definition of the open sets. -/
theorem isOpen_iff {U : Set CoherentSheet} :
    IsOpen U ↔ (∀ a, ⊥ < a → edge a ∈ U → ∃ b, Fits U a b) ∧
      (apex ∈ U → ∀ c, {n | n ∈ below c ∧ pt n ∉ U}.Finite) :=
  Iff.rfl

instance : Nonempty CoherentSheet := ⟨apex⟩

instance : Nontrivial CoherentSheet := ⟨apex, edge ⊥, by simp⟩

/-! ### Open and closed sets -/

/-- The points of the sheet are isolated. -/
theorem isOpen_pt (n : Point) : IsOpen {(pt n)} :=
  ⟨fun _ _ h ↦ by simp at h, fun h ↦ by simp at h⟩

/-- The points of the sheet are clopen. -/
theorem isClopen_pt (n : Point) : IsClopen {(pt n)} := by
  refine ⟨isOpen_compl_iff.1 ⟨fun a ha _ ↦ ⟨⊥, ha, by simp, ?_⟩, fun _ c ↦ ?_⟩, isOpen_pt n⟩ <;>
  exact (finite_singleton n).subset fun k hk ↦ by simp_all

/-- The least ordinal is clopen. -/
theorem isClopen_edge_bot : IsClopen {(edge ⊥)} := by
  refine ⟨isOpen_compl_iff.1 ⟨fun a ha _ ↦ ⟨⊥, ha, fun t ht _ ↦ by simpa using ht.ne', by simp⟩,
    by simp⟩, fun a ha h ↦ ?_, by simp⟩
  simp only [mem_singleton_iff, edge.injEq] at h
  exact absurd h ha.ne'

/-- The ordinals up to `a` with the set `above a`. -/
def segment (a : OmegaOne) : Set CoherentSheet :=
  {x | match x with
    | pt n => n ∈ above a
    | edge b => b ≤ a
    | apex => False}

/-- The points of the sheet in a segment. -/
@[simp] theorem pt_mem_segment {a : OmegaOne} {n : Point} : pt n ∈ segment a ↔ n ∈ above a :=
  Iff.rfl

/-- The ordinals in a segment. -/
@[simp] theorem edge_mem_segment {a b : OmegaOne} : edge b ∈ segment a ↔ b ≤ a := Iff.rfl

/-- The apex lies in no segment. -/
@[simp] theorem apex_notMem_segment {a : OmegaOne} : apex ∉ segment a := id

/-- An ordinal lies in its own segment. -/
theorem self_mem_segment (a : OmegaOne) : edge a ∈ segment a := le_refl a

/-- The segments are clopen. -/
theorem isClopen_segment (a : OmegaOne) : IsClopen (segment a) := by
  constructor
  · refine isOpen_compl_iff.1 ⟨fun b _ hb ↦ ⟨a, lt_of_not_ge hb, fun t ht _ ↦ ?_, ?_⟩,
      fun _ c ↦ ?_⟩
    · simpa using ht
    · exact finite_empty.subset fun n hn ↦ hn.2.2 (by simpa using hn.2.1)
    · exact (finite_inter a c).subset fun n hn ↦ ⟨by simpa using hn.2, hn.1⟩
  · refine ⟨fun b hb h ↦ ⟨⊥, hb, fun t _ ht ↦ ht.trans h, ?_⟩, fun h ↦ h.elim⟩
    exact (above_mono (show b ≤ a from h)).subset fun n hn ↦ ⟨hn.1, hn.2.2⟩

/-- The points of the sheet with the apex. -/
def cap : Set CoherentSheet := (range edge)ᶜ

/-- The points of the sheet lie in the set `cap`. -/
@[simp] theorem pt_mem_cap {n : Point} : pt n ∈ cap := by simp [cap]

/-- The ordinals do not lie in the set `cap`. -/
@[simp] theorem edge_notMem_cap {a : OmegaOne} : edge a ∉ cap := by simp [cap]

/-- The apex lies in the set `cap`. -/
@[simp] theorem apex_mem_cap : apex ∈ cap := by simp [cap]

/-- The sheet with the apex is open. -/
theorem isOpen_cap : IsOpen cap :=
  ⟨fun _ _ h ↦ by simp at h, fun _ _ ↦ by simp⟩

/-- Every neighbourhood of a positive ordinal contains points of the sheet. -/
theorem exists_pt_mem {U : Set CoherentSheet} (hU : IsOpen U) {a : OmegaOne} (ha : ⊥ < a)
    (h : edge a ∈ U) : ∃ n, pt n ∈ U := by
  obtain ⟨b, hb⟩ := hU.1 a ha h
  obtain ⟨n, hn, hn'⟩ := ((infinite_column hb.1).sdiff hb.2.2).nonempty
  exact ⟨n, by_contra fun h ↦ hn' ⟨hn.1, hn.2.1, h⟩⟩

/-- Neighbourhoods of the apex miss only finitely many points of each `below c`. -/
theorem finite_of_mem_nhds {U : Set CoherentSheet} (hU : U ∈ 𝓝 apex) (c : OmegaOne) :
    {n | n ∈ below c ∧ pt n ∉ U}.Finite := by
  obtain ⟨V, hVU, hV, hl⟩ := mem_nhds_iff.1 hU
  exact (hV.2 hl c).subset fun n hn ↦ ⟨hn.1, fun h ↦ hn.2 (hVU h)⟩

/-- A neighbourhood of the apex contains all points of the sheet above some ordinal. -/
theorem exists_bound {U : Set CoherentSheet} (hU : U ∈ 𝓝 apex) :
    ∃ b, ∀ x : Point, b ≤ x.1 → pt x ∈ U := by
  obtain ⟨b, hb⟩ := exists_bound_of_finite (S := {n | pt n ∉ U}) fun c ↦
    (finite_of_mem_nhds hU c).subset fun n hn ↦ ⟨hn.2, hn.1⟩
  exact ⟨b, fun x hx ↦ by_contra fun h ↦ (hb x h).not_ge hx⟩

/-- A neighbourhood of the apex accumulates at all large ordinals. -/
theorem exists_forall_mem_closure {U : Set CoherentSheet} (hU : U ∈ 𝓝 apex) :
    ∃ b, ∀ a, b < a → edge a ∈ closure U := by
  obtain ⟨b, hb⟩ := exists_bound hU
  refine ⟨b, fun a ha ↦ mem_closure_iff.2 fun V hV haV ↦ ?_⟩
  obtain ⟨c, hc⟩ := hV.1 a (bot_le.trans_lt ha) haV
  have hc := hc.raise (le_max_left c b) (max_lt hc.1 ha)
  obtain ⟨n, hn, hn'⟩ := ((infinite_column hc.1).sdiff hc.2.2).nonempty
  exact ⟨pt n, by_contra fun h ↦ hn' ⟨hn.1, hn.2.1, h⟩, hb n ((le_max_right c b).trans hn.2.2)⟩

/-! ### Separation -/

instance : TotallySeparatedSpace CoherentSheet := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  have hc {x y : CoherentSheet} : (∃ U, IsClopen U ∧ y ∈ U ∧ x ∈ Uᶜ) →
      ∃ U, IsClopen U ∧ x ∈ U ∧ y ∈ Uᶜ :=
    fun ⟨U, hU, hy, hx⟩ ↦ ⟨Uᶜ, hU.compl, hx, fun h ↦ h hy⟩
  cases x with
  | pt n => exact ⟨_, isClopen_pt n, rfl, hxy.symm⟩
  | edge a =>
    cases y with
    | pt n => exact hc ⟨_, isClopen_pt n, rfl, hxy⟩
    | edge b =>
      have hab : a ≠ b := fun h ↦ hxy (h ▸ rfl)
      rcases hab.lt_or_gt with h | h
      · exact ⟨_, isClopen_segment a, self_mem_segment a, h.not_ge⟩
      · exact hc ⟨_, isClopen_segment b, self_mem_segment b, h.not_ge⟩
    | apex => exact ⟨_, isClopen_segment a, self_mem_segment a, id⟩
  | apex =>
    cases y with
    | pt n => exact hc ⟨_, isClopen_pt n, rfl, hxy⟩
    | edge b => exact hc ⟨_, isClopen_segment b, self_mem_segment b, id⟩
    | apex => exact absurd rfl hxy

/-- The apex and the closed set of ordinals do not have disjoint neighbourhoods. -/
theorem not_regularSpace : ¬RegularSpace CoherentSheet := by
  intro _
  obtain ⟨V, hV, hVc, hVs⟩ := exists_mem_nhds_isClosed_subset (isOpen_cap.mem_nhds apex_mem_cap)
  obtain ⟨b, hb⟩ := exists_forall_mem_closure hV
  obtain ⟨a, ha⟩ := exists_gt b
  exact edge_notMem_cap (hVs (hVc.closure_eq ▸ hb a ha))

/-- The closure of a neighbourhood of the apex contains an open set of points of the sheet and
ordinals. -/
theorem exists_isOpen_subset_closure {U : Set CoherentSheet} (hU : U ∈ 𝓝 apex) :
    ∃ W, IsOpen W ∧ W ⊆ closure U ∧ apex ∉ W ∧ ∃ a, edge a ∈ W := by
  obtain ⟨b, hb⟩ := exists_bound hU
  obtain ⟨b', hb'⟩ := exists_forall_mem_closure hU
  obtain ⟨a, ha⟩ := exists_gt (max b b')
  refine ⟨segment a ∩ (segment (max b b'))ᶜ ∩ {x | ∀ n, x = pt n → pt n ∈ U}, ?_, fun x hx ↦ ?_,
    fun h ↦ h.1.1.elim, a, ⟨self_mem_segment a, ha.not_ge⟩, by simp⟩
  · refine ⟨fun t _ ht ↦ ⟨max b b', not_le.1 ht.1.2, fun r hr hr' ↦
      ⟨⟨hr'.trans ht.1.1, hr.not_ge⟩, by simp⟩, ?_⟩, fun h ↦ h.1.1.elim⟩
    refine ((above_mono (show t ≤ a from ht.1.1)).union
      (finite_inter t (max b b'))).subset fun n hn ↦ ?_
    by_cases h1 : n ∈ above a
    · refine Or.inr ⟨hn.1, ?_⟩
      by_contra h2
      refine hn.2.2 ⟨⟨h1, hn.2.1⟩, fun k hk ↦ hb _ ?_⟩
      obtain rfl : n = k := by simpa using hk
      by_contra h3
      have h4 : n.1 < max b b' := (not_le.1 h3).trans_le (le_max_left _ _)
      exact (mem_or h4).elim hn.2.1 h2
    · exact Or.inl ⟨hn.1, h1⟩
  · cases x with
    | pt n => exact subset_closure (hx.2 n rfl)
    | edge t => exact hb' t ((le_max_right b b').trans_lt (not_le.1 hx.1.2))
    | apex => exact hx.1.1.elim

/-- The space is not semiregular: every regular open neighbourhood of the apex contains
ordinals. -/
theorem not_semiregularSpace : ¬SemiregularSpace CoherentSheet := by
  intro h
  obtain ⟨U, hU, hlU, hUs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    apex_mem_cap isOpen_cap
  have hU : interior (closure U) = U := hU
  have hUo : IsOpen U := hU ▸ isOpen_interior
  obtain ⟨W, hW, hWU, -, a, ha⟩ := exists_isOpen_subset_closure (hUo.mem_nhds hlU)
  exact edge_notMem_cap (hUs ((interior_maximal hWU hW).trans hU.subset ha))

/-! ### Convergence -/

/-- The neighbourhood filter of an ordinal is countably generated. -/
theorem countablyGenerated_edge (a : OmegaOne) : (𝓝 (edge a)).IsCountablyGenerated := by
  rcases eq_or_lt_of_le (bot_le : ⊥ ≤ a) with rfl | ha
  · rw [(isOpen_singleton_iff_nhds_eq_pure _).mp isClopen_edge_bot.isOpen]
    infer_instance
  let C := {x : Point | x.1 < a}
  let W (p : Iio a × Finset C) : Set CoherentSheet :=
    (segment a ∩ (segment p.1)ᶜ) ∩ ((fun q : C ↦ pt q.val) '' p.2)ᶜ
  have hW (p) : W p ∈ 𝓝 (edge a) :=
    (((isClopen_segment a).inter (isClopen_segment p.1).compl).isOpen.inter
      (p.2.finite_toSet.image _).isClosed.isOpen_compl).mem_nhds
        ⟨⟨self_mem_segment a, (show (p.1 : OmegaOne) < a from p.1.property).not_ge⟩, by simp⟩
  have hb : (𝓝 (edge a)).HasBasis (fun _ ↦ True) W := by
    refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨p, _, hp⟩ ↦ mem_of_superset (hW p) hp⟩⟩
    obtain ⟨V, hVU, hV, hx⟩ := mem_nhds_iff.1 hU
    obtain ⟨b, hb, he, hf⟩ := hV.1 a ha hx
    refine ⟨⟨⟨b, hb⟩, (hf.preimage (f := fun q : C ↦ q.val)
      Subtype.val_injective.injOn).toFinset⟩, trivial, fun y hy ↦ hVU ?_⟩
    cases y with
    | pt n =>
      by_contra h
      exact hy.2 ⟨⟨n, hy.1.1.1⟩, Finset.mem_coe.2
        ((Finite.mem_toFinset _).2 ⟨hy.1.1, fun k ↦ hy.1.2 k, h⟩), rfl⟩
    | edge t => exact he t (lt_of_not_ge hy.1.2) hy.1.1
    | apex => exact hy.1.1.elim
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  have : Countable C := (countable_below a).to_subtype
  exact hb.isCountablyGenerated

/-- A set that does not contain the apex but accumulates at it contains infinitely many points of
one `below c`. -/
theorem exists_infinite_of_mem_closure {S : Set CoherentSheet} (hS : apex ∈ closure S)
    (hl : apex ∉ S) : ∃ c, {n | n ∈ below c ∧ pt n ∈ S}.Infinite := by
  by_contra! h
  obtain ⟨z, ⟨hz, hz'⟩, hzS⟩ := mem_closure_iff.1 hS (cap \ S) (by
    refine ⟨fun a _ ha ↦ by simp at ha, fun _ c ↦ ?_⟩
    exact (h c).subset fun n hn ↦ ⟨hn.1, by simpa using hn.2⟩) ⟨apex_mem_cap, hl⟩
  exact hz' hzS

/-- A point in the closure of every term of a sequence of sets is the limit of a sequence with one
point from each of them. -/
theorem exists_tendsto {x : CoherentSheet} {S : ℕ → Set CoherentSheet}
    (hS : ∀ i, x ∈ closure (S i)) : ∃ u : ℕ → CoherentSheet, (∀ i, u i ∈ S i) ∧
      Tendsto u atTop (𝓝 x) := by
  cases x with
  | pt n =>
    refine ⟨fun _ ↦ pt n, fun i ↦ ?_, tendsto_const_nhds⟩
    obtain ⟨z, rfl, hz⟩ := mem_closure_iff.1 (hS i) _ (isOpen_pt n) rfl
    exact hz
  | edge a =>
    have := countablyGenerated_edge a
    obtain ⟨V, hV⟩ := (𝓝 (edge a)).exists_antitone_basis
    choose u huV huS using fun i ↦ mem_closure_iff_nhds.1 (hS i) _ (hV.mem i)
    exact ⟨u, huS, hV.tendsto huV⟩
  | apex =>
    choose! c hc using fun i (hi : apex ∉ S i) ↦ exists_infinite_of_mem_closure (hS i) hi
    obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable (countable_range c)
    obtain ⟨f, hf⟩ := countable_iff_exists_injOn.1 (countable_below d)
    have hpt (i : ℕ) (hi : apex ∉ S i) : ∃ n, i ≤ f n ∧ n ∈ below d ∧ pt n ∈ S i := by
      have hinf : {n | n ∈ below d ∧ pt n ∈ S i}.Infinite :=
        ((hc i hi).sdiff (below_mono (hd (mem_range_self i)))).mono (by
          rintro n ⟨hn, hn'⟩
          exact ⟨by_contra fun h ↦ hn' ⟨hn.1, h⟩, hn.2⟩)
      obtain ⟨_, ⟨n, hn, rfl⟩, hi⟩ :=
        (hinf.image (hf.mono (by rintro n ⟨hn, -⟩; exact hn.1))).exists_gt i
      exact ⟨n, hi.le, hn⟩
    choose! n hin hnd hnS using hpt
    classical
    refine ⟨fun i ↦ if apex ∈ S i then apex else pt (n i), fun i ↦ ?_, fun U hU ↦ ?_⟩
    · dsimp only
      split_ifs with h
      · exact h
      · exact hnS i h
    · obtain ⟨N, hN⟩ := ((finite_of_mem_nhds hU d).image f).bddAbove
      refine mem_map.2 ?_
      filter_upwards [eventually_gt_atTop N] with i hi
      change (if apex ∈ S i then apex else pt (n i)) ∈ U
      split_ifs with h
      · exact mem_of_mem_nhds hU
      · by_contra h'
        exact (hi.trans_le (hin i h)).not_ge (hN ⟨_, ⟨hnd i h, h'⟩, rfl⟩)

instance : FrechetUrysohnSpace CoherentSheet := by
  refine ⟨fun S x hx ↦ ?_⟩
  obtain ⟨u, hu, h⟩ := exists_tendsto (S := fun _ ↦ S) fun _ ↦ hx
  exact ⟨u, hu, h⟩

/-- The space has countable strong fan tightness. -/
theorem fanTightness : FanTightness .one CoherentSheet := by
  refine ⟨fun x S hS ↦ ?_⟩
  obtain ⟨u, hu, h⟩ := exists_tendsto hS
  exact ⟨fun i ↦ {u i}, fun i ↦ singleton_subset_iff.2 (hu i), fun i ↦ ⟨u i, rfl⟩,
    mem_closure_of_tendsto h (.of_forall fun i ↦ mem_iUnion.2 ⟨i, rfl⟩)⟩

/-- The space is not first countable at the apex. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology CoherentSheet := by
  intro _
  obtain ⟨V, hV⟩ := (𝓝 apex).exists_antitone_basis
  choose b hb using fun i ↦ exists_bound (hV.mem i)
  obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  have hU : {pt (d, 0)}ᶜ ∈ 𝓝 apex := (isClopen_pt (d, 0)).compl.isOpen.mem_nhds (by simp)
  obtain ⟨i, -, hi⟩ := hV.toHasBasis.mem_iff.1 hU
  exact hi (hb i (d, 0) (hd (mem_range_self i))) rfl

/-! ### Countability and compactness -/

/-- The ordinals form a continuous image of the countable ordinals. -/
theorem continuous_edge : Continuous (edge : OmegaOne → CoherentSheet) := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff_forall_mem_open.2 fun a hx ↦ ?_
  rcases eq_or_lt_of_le (bot_le : ⊥ ≤ a) with rfl | ha
  · exact ⟨Iic ⊥, fun t (h : t ≤ ⊥) ↦ (le_bot_iff.1 h).symm ▸ hx, OmegaOne.isOpen_Iic _,
      self_mem_Iic⟩
  · obtain ⟨b, hb, he, _⟩ := hU.1 a ha hx
    exact ⟨Ioi b ∩ Iic a, fun t ht ↦ he t ht.1 ht.2, isOpen_Ioi.inter (OmegaOne.isOpen_Iic a),
      hb, self_mem_Iic⟩

/-- An infinite set of points of the sheet accumulates at an ordinal or at the apex. -/
theorem exists_accPt {S : Set Point} (hS : S.Infinite) : ∃ x, AccPt x (𝓟 (pt '' S)) := by
  let e := hS.natEmbedding
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range fun k ↦ (e k : Point).1)
  obtain ⟨c, hc⟩ := exists_gt b
  let D : Set Point := range fun k ↦ (e k : Point)
  have hD : D.Infinite := infinite_range_of_injective (Subtype.val_injective.comp e.injective)
  have hDS : D ⊆ S := range_subset_iff.2 fun k ↦ (e k).property
  have hDc : D ⊆ above c ∪ below c := by
    rintro _ ⟨k, rfl⟩
    exact mem_or ((hb (mem_range_self k)).trans_lt hc)
  by_cases hB : (D ∩ below c).Finite
  · have hne : {a | (D ∩ above a).Infinite}.Nonempty := by
      refine ⟨c, fun h ↦ hD ((h.union hB).subset fun x hx ↦ ?_)⟩
      exact (hDc hx).imp (And.intro hx) (And.intro hx)
    obtain ⟨a, ha, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := OmegaOne)) _ hne
    refine ⟨edge a, accPt_iff_nhds.2 fun U hU ↦ ?_⟩
    obtain ⟨V, hVU, hV, hx⟩ := mem_nhds_iff.1 hU
    have ha0 : ⊥ < a := bot_lt_iff_ne_bot.2 fun h ↦ ha (finite_empty.subset fun x hx ↦
      not_lt_bot (h ▸ hx.2.1))
    obtain ⟨b, hb⟩ := hV.1 a ha0 hx
    have hb' : (D ∩ above b).Finite := not_infinite.1 fun h ↦ hmin b h hb.1
    obtain ⟨n, hn, hn'⟩ := ((show (D ∩ above a).Infinite from ha).sdiff
      (hb'.union hb.2.2)).nonempty
    refine ⟨pt n, ⟨hVU (by_contra fun h ↦ hn' (Or.inr ⟨hn.2, fun h' ↦ hn' (Or.inl ⟨hn.1, h'⟩),
      h⟩)), n, hDS hn.1, rfl⟩, by simp⟩
  · refine ⟨apex, accPt_iff_nhds.2 fun U hU ↦ ?_⟩
    obtain ⟨n, hn, hn'⟩ := ((show (D ∩ below c).Infinite from hB).sdiff
      (finite_of_mem_nhds hU c)).nonempty
    exact ⟨pt n, ⟨by_contra fun h ↦ hn' ⟨hn.2, h⟩, n, hDS hn.1, rfl⟩, by simp⟩

/-- The ordinals and the apex form a countably compact set. -/
theorem isCountablyCompact_rim : IsCountablyCompact (insert apex (range edge)) := by
  have h1 : IsCountablyCompact (range edge) := by
    rw [← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image continuous_edge
  exact insert_eq apex _ ▸ isCompact_singleton.isCountablyCompact.union h1

instance : CountablyParacompactSpace CoherentSheet := by
  refine countablyParacompactSpace_of_isCountablyCompact isCountablyCompact_rim ?_
  rintro (n | a | _) hx
  · exact isOpen_pt n
  · exact absurd (Or.inr (mem_range_self a)) hx
  · exact absurd (Or.inl rfl) hx

instance : CountablyCompactSpace CoherentSheet := by
  refine ⟨isCountablyCompact_iff_infinite_subset_has_accPt.2 fun T _ hT ↦ ?_⟩
  by_cases h : (pt ⁻¹' T).Finite
  · have h' : (T ∩ insert apex (range edge)).Infinite := fun hf ↦
      hT ((hf.union (h.image pt)).subset fun x hx ↦ by
        cases x with
        | pt n => exact Or.inr ⟨n, hx, rfl⟩
        | edge a => exact Or.inl ⟨hx, Or.inr ⟨a, rfl⟩⟩
        | apex => exact Or.inl ⟨hx, Or.inl rfl⟩)
    obtain ⟨x, -, hx⟩ := isCountablyCompact_iff_infinite_subset_has_accPt.1 isCountablyCompact_rim
      _ inter_subset_right h'
    exact ⟨x, trivial, hx.mono (principal_mono.2 inter_subset_left)⟩
  · obtain ⟨x, hx⟩ := exists_accPt h
    exact ⟨x, trivial, hx.mono (principal_mono.2 (image_preimage_subset _ _))⟩

/-- Uncountably many points are isolated, so the space does not satisfy the countable chain
condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set CoherentSheet), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  let f (a : OmegaOne) : Set CoherentSheet := {pt (a, 0)}
  have hf : Function.Injective f := fun a b h ↦ by simpa [f] using h
  have hc := h (range f) (by rintro _ ⟨a, rfl⟩; exact ⟨isOpen_pt _, singleton_nonempty _⟩) (by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
    refine disjoint_singleton.2 fun h ↦ hab ?_
    simp_all [f])
  have := hc.to_subtype
  have : Countable OmegaOne := (hf.codRestrict fun a ↦ mem_range_self a).countable
  exact not_bddAbove_univ (OmegaOne.bddAbove_of_countable (countable_univ (α := OmegaOne)))

instance : ScatteredSpace CoherentSheet := by
  refine scatteredSpace_iff_exists_isolated.2 fun S hS ↦ ?_
  by_cases hp : ∃ n, pt n ∈ S
  · obtain ⟨n, h⟩ := hp
    exact ⟨_, h, {pt n}, (isOpen_pt n).mem_nhds rfl, inter_subset_left⟩
  push Not at hp
  by_cases ha : apex ∈ S
  · refine ⟨_, ha, cap, isOpen_cap.mem_nhds apex_mem_cap, ?_⟩
    rintro (n | a | _) hx
    · exact absurd hx.2 (hp n)
    · simp at hx
    · rfl
  have hne : {a | edge a ∈ S}.Nonempty := by
    obtain ⟨n | a | _, h⟩ := hS
    exacts [absurd h (hp n), ⟨a, h⟩, absurd h ha]
  obtain ⟨a, haS, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := OmegaOne)) _ hne
  refine ⟨_, haS, segment a, (isClopen_segment a).isOpen.mem_nhds (self_mem_segment a), ?_⟩
  rintro (n | b | _) hx
  · exact absurd hx.2 (hp n)
  · exact congrArg edge ((show b ≤ a from hx.1).eq_of_not_lt (hmin b hx.2))
  · exact absurd hx.2 ha

/-- The space has cardinality `ℵ₁`. -/
theorem mk_eq : Cardinal.mk CoherentSheet = Cardinal.aleph 1 := by
  have h1 : Cardinal.mk OmegaOne = Cardinal.aleph 1 := by
    change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  have h0 : Cardinal.aleph0 ≤ Cardinal.aleph 1 := Cardinal.aleph0_le_aleph 1
  refine le_antisymm ?_ (h1 ▸ Cardinal.mk_le_of_injective (f := edge) fun _ _ h ↦ edge.inj h)
  let f : Point ⊕ OmegaOne ⊕ Unit → CoherentSheet :=
    Sum.elim pt (Sum.elim edge fun _ ↦ apex)
  have hf : Function.Surjective f := by
    rintro (n | a | _)
    exacts [⟨.inl n, rfl⟩, ⟨.inr (.inl a), rfl⟩, ⟨.inr (.inr ()), rfl⟩]
  refine (Cardinal.mk_le_of_surjective hf).trans ?_
  simp only [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.mk_prod, Cardinal.mk_nat, h1]
  refine Cardinal.add_le_of_le h0 (Cardinal.mul_le_of_le h0 le_rfl h0)
    (Cardinal.add_le_of_le h0 le_rfl ?_)
  simpa using (Cardinal.one_lt_aleph0.le.trans h0)

/-- The space has at most as many points as the continuum. -/
theorem mk_le : Cardinal.mk CoherentSheet ≤ Cardinal.continuum :=
  mk_eq.trans_le Cardinal.aleph_one_le_continuum

end CoherentSheet

end TopologyByExample
