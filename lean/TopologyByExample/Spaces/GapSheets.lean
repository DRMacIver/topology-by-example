/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalGap
public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.Separation
import all TopologyByExample.Theorems.CpFan

/-!
# Two sheets over a Hausdorff gap

Fix a Hausdorff gap `A a`, `B a`, indexed by the countable ordinals. Take two copies of the natural
numbers, with isolated points, and attach to both of them one copy of the countable ordinals: the
points of the two copies of `A a` that are not in `A b` converge to the points between `b` and `a`.
Then attach to one or to both copies an apex. A set is a neighbourhood of an apex if it contains
the apex and almost all points of the copy of each `B a`.

The space is Fréchet–Urysohn, separable, scattered, semiregular and countably paracompact, but it is
not regular, because an apex and the closed set of ordinals do not have disjoint neighbourhoods.
With one apex it is totally separated. With two apices it is not a Urysohn space.

## Main definitions

* `TopologyByExample.GapSheets`: the space with the given set of apices.

## Main statements

* `TopologyByExample.GapSheets.exists_edge_mem_closure`: a set missing only finitely many points of
  each `B a` accumulates at a positive ordinal.
* `TopologyByExample.GapSheets.exists_tendsto`: the choice of convergent sequences.
* `TopologyByExample.GapSheets.not_regularSpace`, `TopologyByExample.GapSheets.not_t25Space`,
  `TopologyByExample.GapSheets.not_pseudocompactSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open OrdinalGap

/-- The countable ordinals with two copies of the natural numbers and the apices labelled by
`s`. -/
inductive GapSheets (s : Set Bool) : Type
  /-- An isolated point of one of the two sheets. -/
  | pt : Bool → ℕ → GapSheets s
  /-- An ordinal. -/
  | edge : OmegaOne → GapSheets s
  /-- An apex. -/
  | apex : s → GapSheets s

namespace GapSheets

variable {s : Set Bool}

/-- The interval from `b` to `a` lies in `U`, together with almost all points of the two copies of
`A a \ A b`. -/
def Fits (U : Set (GapSheets s)) (a b : OmegaOne) : Prop :=
  b < a ∧ (∀ t, b < t → t ≤ a → edge t ∈ U) ∧
    ∀ l, {n | n ∈ g.A a ∧ n ∉ g.A b ∧ pt l n ∉ U}.Finite

theorem Fits.raise {U : Set (GapSheets s)} {a b c : OmegaOne} (h : Fits U a b) (hbc : b ≤ c)
    (hca : c < a) : Fits U a c := by
  refine ⟨hca, fun t ht ↦ h.2.1 t (hbc.trans_lt ht), fun l ↦ ?_⟩
  refine ((h.2.2 l).union (g.monoA hbc)).subset fun n hn ↦ ?_
  by_cases hb : n ∈ g.A b
  · exact Or.inr ⟨hb, hn.2.1⟩
  · exact Or.inl ⟨hn.1, hb, hn.2.2⟩

theorem Fits.mono {U V : Set (GapSheets s)} {a b : OmegaOne} (h : Fits U a b) (hUV : U ⊆ V) :
    Fits V a b :=
  ⟨h.1, fun t ht ht' ↦ hUV (h.2.1 t ht ht'), fun l ↦
    (h.2.2 l).subset fun _ hn ↦ ⟨hn.1, hn.2.1, fun h ↦ hn.2.2 (hUV h)⟩⟩

instance : TopologicalSpace (GapSheets s) where
  IsOpen U := (∀ a, ⊥ < a → edge a ∈ U → ∃ b, Fits U a b) ∧
    ∀ l, apex l ∈ U → ∀ c, {n | n ∈ g.B c ∧ pt l n ∉ U}.Finite
  isOpen_univ := ⟨fun _ ha _ ↦ ⟨⊥, ha, fun _ _ _ ↦ trivial, by simp⟩, by simp⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun a ha h ↦ ?_, fun l h c ↦ ?_⟩
    · obtain ⟨b, hb⟩ := hU.1 a ha h.1
      obtain ⟨c, hc⟩ := hV.1 a ha h.2
      have hm := max_lt hb.1 hc.1
      have h₁ := hb.raise (le_max_left _ c) hm
      have h₂ := hc.raise (le_max_right b _) hm
      refine ⟨_, hm, fun t ht ht' ↦ ⟨h₁.2.1 t ht ht', h₂.2.1 t ht ht'⟩, fun l ↦ ?_⟩
      refine ((h₁.2.2 l).union (h₂.2.2 l)).subset fun n hn ↦ ?_
      by_cases h : pt l n ∈ U
      · exact Or.inr ⟨hn.1, hn.2.1, fun h' ↦ hn.2.2 ⟨h, h'⟩⟩
      · exact Or.inl ⟨hn.1, hn.2.1, h⟩
    · refine ((hU.2 l h.1 c).union (hV.2 l h.2 c)).subset fun n hn ↦ ?_
      by_cases h : pt l n ∈ U
      · exact Or.inr ⟨hn.1, fun h' ↦ hn.2 ⟨h, h'⟩⟩
      · exact Or.inl ⟨hn.1, h⟩
  isOpen_sUnion S h := by
    refine ⟨fun a ha hx ↦ ?_, fun l hx c ↦ ?_⟩
    · obtain ⟨U, hU, he⟩ := hx
      obtain ⟨b, hb⟩ := (h U hU).1 a ha he
      exact ⟨b, hb.mono (subset_sUnion_of_mem hU)⟩
    · obtain ⟨U, hU, he⟩ := hx
      exact ((h U hU).2 l he c).subset fun n hn ↦
        ⟨hn.1, fun h' ↦ hn.2 (mem_sUnion_of_mem h' hU)⟩

theorem isOpen_iff {U : Set (GapSheets s)} :
    IsOpen U ↔ (∀ a, ⊥ < a → edge a ∈ U → ∃ b, Fits U a b) ∧
      ∀ l, apex l ∈ U → ∀ c, {n | n ∈ g.B c ∧ pt l n ∉ U}.Finite :=
  Iff.rfl

instance : Nonempty (GapSheets s) := ⟨edge ⊥⟩

instance : Nontrivial (GapSheets s) := ⟨edge ⊥, pt true 0, by simp⟩

/-! ### The gap -/

/-- A member of the first family and a member of the second have finite intersection. -/
theorem finite_inter (a b : OmegaOne) : (g.A a ∩ g.B b).Finite := by
  refine ((g.monoA (le_max_left a b)).union (g.monoB (le_max_right a b))).subset fun n hn ↦ ?_
  by_cases h : n ∈ g.A (max a b)
  · exact Or.inr ⟨hn.2, disjoint_left.mp (g.disjoint _) h⟩
  · exact Or.inl ⟨hn.1, h⟩

/-- Some member of the second family is infinite. -/
theorem exists_infinite : ∃ c, (g.B c).Infinite := by
  by_contra! h
  exact g.gap univ fun a ↦ ⟨by simp, by simpa using h a⟩

/-- A set meeting each member of the second family in a finite set does not almost contain the
increments of the first family below some ordinal. -/
theorem exists_forall_infinite {S : Set ℕ} (hS : ∀ c, (S ∩ g.B c).Finite) :
    ∃ a, ⊥ < a ∧ ∀ b < a, {n | n ∈ g.A a ∧ n ∉ g.A b ∧ n ∉ S}.Infinite := by
  have hne : {a | (g.A a \ (S ∪ g.A ⊥)).Infinite}.Nonempty := by
    by_contra! h
    refine g.gap (S ∪ g.A ⊥) fun a ↦ ⟨not_infinite.1 fun ha ↦ ?_, ?_⟩
    · exact (h ▸ (show a ∈ {a | (g.A a \ (S ∪ g.A ⊥)).Infinite} from ha) : a ∈ (∅ : Set _))
    · rw [union_inter_distrib_right]
      exact (hS a).union (finite_inter _ _)
  obtain ⟨a, ha, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := OmegaOne)) _ hne
  refine ⟨a, bot_lt_iff_ne_bot.2 ?_, fun b hb hf ↦ ha ?_⟩
  · rintro rfl
    exact ha (finite_empty.subset fun n hn ↦ hn.2 (Or.inr hn.1))
  · have hb' : (g.A b \ (S ∪ g.A ⊥)).Finite := not_infinite.1 fun h ↦ hmin b h hb
    refine (hf.union hb').subset fun n hn ↦ ?_
    by_cases h : n ∈ g.A b
    · exact Or.inr ⟨h, hn.2⟩
    · exact Or.inl ⟨hn.1, h, fun h' ↦ hn.2 (Or.inl h')⟩

/-! ### Open and closed sets -/

theorem isOpen_pt (l : Bool) (n : ℕ) : IsOpen {(pt l n : GapSheets s)} :=
  ⟨fun _ _ h ↦ by simp at h, fun _ h ↦ by simp at h⟩

theorem isOpen_of_forall_pt {U : Set (GapSheets s)} (h : ∀ x ∈ U, ∃ l n, x = pt l n) :
    IsOpen U :=
  ⟨fun a _ ha ↦ by obtain ⟨_, _, h⟩ := h _ ha; simp at h,
    fun a ha ↦ by obtain ⟨_, _, h⟩ := h _ ha; simp at h⟩

theorem isClopen_pt (l : Bool) (n : ℕ) : IsClopen {(pt l n : GapSheets s)} := by
  refine ⟨isOpen_compl_iff.1 ⟨fun a ha _ ↦ ⟨⊥, ha, by simp, fun m ↦ ?_⟩, fun m _ c ↦ ?_⟩,
    isOpen_pt l n⟩ <;>
  exact (finite_singleton n).subset fun k hk ↦ by simp_all

theorem isClopen_edge_bot : IsClopen {(edge ⊥ : GapSheets s)} := by
  refine ⟨isOpen_compl_iff.1 ⟨fun a ha _ ↦ ⟨⊥, ha, fun t ht _ ↦ by simpa using ht.ne', by simp⟩,
    by simp⟩, fun a ha h ↦ ?_, by simp⟩
  simp only [mem_singleton_iff, edge.injEq] at h
  exact absurd h ha.ne'

/-- The ordinals up to `a` with the two copies of `A a`. -/
def segment (s : Set Bool) (a : OmegaOne) : Set (GapSheets s) :=
  {x | match x with
    | pt _ n => n ∈ g.A a
    | edge b => b ≤ a
    | apex _ => False}

@[simp] theorem pt_mem_segment {a : OmegaOne} {l : Bool} {n : ℕ} :
    pt l n ∈ segment s a ↔ n ∈ g.A a := Iff.rfl

@[simp] theorem edge_mem_segment {a b : OmegaOne} : edge b ∈ segment s a ↔ b ≤ a := Iff.rfl

@[simp] theorem apex_notMem_segment {a : OmegaOne} {l : s} : apex l ∉ segment s a := id

/-- An ordinal lies in its own segment. -/
theorem self_mem_segment (a : OmegaOne) : edge a ∈ segment s a := le_refl a

theorem isClopen_segment (a : OmegaOne) : IsClopen (segment s a) := by
  constructor
  · refine isOpen_compl_iff.1 ⟨fun b _ hb ↦ ⟨a, lt_of_not_ge hb, fun t ht _ ↦ ?_, fun l ↦ ?_⟩,
      fun l _ c ↦ ?_⟩
    · simpa using ht
    · exact finite_empty.subset fun n hn ↦ hn.2.2 (by simpa using hn.2.1)
    · exact (finite_inter a c).subset fun n hn ↦ ⟨by simpa using hn.2, hn.1⟩
  · refine ⟨fun b hb h ↦ ⟨⊥, hb, fun t _ ht ↦ ht.trans h, fun l ↦ ?_⟩, fun l h ↦ h.elim⟩
    exact (g.monoA (show b ≤ a from h)).subset fun n hn ↦ ⟨hn.1, hn.2.2⟩

/-- The points of the sheet `l`, with its apex if there is one. -/
def sheet (s : Set Bool) (l : Bool) : Set (GapSheets s) :=
  {x | match x with
    | pt m _ => m = l
    | edge _ => False
    | apex m => m = l}

@[simp] theorem pt_mem_sheet {l m : Bool} {n : ℕ} : pt m n ∈ sheet s l ↔ m = l := Iff.rfl

@[simp] theorem edge_notMem_sheet {l : Bool} {a : OmegaOne} : edge a ∉ sheet s l := id

@[simp] theorem apex_mem_sheet {l : Bool} {m : s} : apex m ∈ sheet s l ↔ (m : Bool) = l := Iff.rfl

theorem isOpen_sheet (l : Bool) : IsOpen (sheet s l) :=
  ⟨fun _ _ h ↦ h.elim, fun _ hm _ ↦ finite_empty.subset fun _ hn ↦ hn.2 hm⟩

/-- Every neighbourhood of a positive ordinal contains points of each sheet. -/
theorem exists_pt_mem {U : Set (GapSheets s)} (hU : IsOpen U) {a : OmegaOne} (ha : ⊥ < a)
    (h : edge a ∈ U) (l : Bool) : ∃ n, pt l n ∈ U := by
  obtain ⟨b, hb⟩ := hU.1 a ha h
  obtain ⟨n, hn, hn'⟩ := ((g.strict hb.1).sdiff (hb.2.2 l)).nonempty
  exact ⟨n, by_contra fun h ↦ hn' ⟨hn.1, hn.2, h⟩⟩

/-- A set of points of the sheet `l` that omits only finitely many points of each `B c` accumulates
at a positive ordinal, which can be chosen simultaneously for both sheets. -/
theorem exists_edge_mem_closure {S : Set ℕ} (hS : ∀ c, (S ∩ g.B c).Finite) :
    ∃ a, ⊥ < a ∧ ∀ l, (edge a : GapSheets s) ∈ closure (pt l '' Sᶜ) := by
  obtain ⟨a, ha, h⟩ := exists_forall_infinite hS
  refine ⟨a, ha, fun l ↦ mem_closure_iff.2 fun U hU haU ↦ ?_⟩
  obtain ⟨b, hb⟩ := hU.1 a ha haU
  obtain ⟨n, hn, hn'⟩ := ((h b hb.1).sdiff (hb.2.2 l)).nonempty
  exact ⟨pt l n, by_contra fun h ↦ hn' ⟨hn.1, hn.2.1, h⟩, n, hn.2.2, rfl⟩

/-! ### Separation -/

/-- Two different points are separated by a clopen set, unless both are apices. -/
theorem exists_isClopen {x y : GapSheets s} (hxy : x ≠ y) :
    (∃ U, IsClopen U ∧ x ∈ U ∧ y ∉ U) ∨ ∃ l m, x = apex l ∧ y = apex m := by
  have hc {x y : GapSheets s} : (∃ U, IsClopen U ∧ y ∈ U ∧ x ∉ U) →
      ∃ U, IsClopen U ∧ x ∈ U ∧ y ∉ U :=
    fun ⟨U, hU, hy, hx⟩ ↦ ⟨Uᶜ, hU.compl, hx, fun h ↦ h hy⟩
  cases x with
  | pt l n => exact Or.inl ⟨_, isClopen_pt l n, rfl, hxy.symm⟩
  | edge a =>
    cases y with
    | pt l n => exact Or.inl (hc ⟨_, isClopen_pt l n, rfl, hxy⟩)
    | edge b =>
      have hab : a ≠ b := fun h ↦ hxy (h ▸ rfl)
      rcases hab.lt_or_gt with h | h
      · exact Or.inl ⟨_, isClopen_segment a, self_mem_segment a, h.not_ge⟩
      · exact Or.inl (hc ⟨_, isClopen_segment b, self_mem_segment b, h.not_ge⟩)
    | apex m => exact Or.inl ⟨_, isClopen_segment a, self_mem_segment a, id⟩
  | apex l =>
    cases y with
    | pt m n => exact Or.inl (hc ⟨_, isClopen_pt m n, rfl, hxy⟩)
    | edge b => exact Or.inl (hc ⟨_, isClopen_segment b, self_mem_segment b, id⟩)
    | apex m => exact Or.inr ⟨l, m, rfl, rfl⟩

/-- The two sheets are disjoint. -/
theorem disjoint_sheet {l m : Bool} (hlm : l ≠ m) : Disjoint (sheet s l) (sheet s m) := by
  refine disjoint_left.2 fun z hz hz' ↦ hlm ?_
  cases z with
  | pt k n => exact (Eq.symm hz).trans hz'
  | edge a => exact hz.elim
  | apex k => exact (Eq.symm hz).trans hz'

instance : T2Space (GapSheets s) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨U, hU, hx, hy⟩ | ⟨l, m, rfl, rfl⟩ := exists_isClopen hxy
  · exact ⟨U, Uᶜ, hU.isOpen, hU.compl.isOpen, hx, hy, disjoint_compl_right⟩
  · have hlm : (l : Bool) ≠ m := fun h ↦ hxy (congrArg apex (Subtype.ext h))
    exact ⟨_, _, isOpen_sheet l, isOpen_sheet m, rfl, rfl, disjoint_sheet hlm⟩

instance : TotallyDisconnectedSpace (GapSheets s) := by
  refine ⟨fun t _ ht x hx y hy ↦ by_contra fun hxy ↦ ?_⟩
  -- A connected set with two points consists of apices.
  have hap {x y : GapSheets s} (hx : x ∈ t) (hy : y ∈ t) (hxy : x ≠ y) :
      ∃ l m, x = apex l ∧ y = apex m := by
    refine (exists_isClopen hxy).resolve_left fun ⟨U, hU, hxU, hyU⟩ ↦ hyU ?_
    exact ht.subset_isClopen hU ⟨x, hx, hxU⟩ hy
  obtain ⟨l, m, rfl, rfl⟩ := hap hx hy hxy
  have hlm : (l : Bool) ≠ m := fun h ↦ hxy (congrArg apex (Subtype.ext h))
  obtain ⟨z, hz, hzl, hzm⟩ := ht (sheet s l) (sheet s m) (isOpen_sheet l) (isOpen_sheet m)
    (fun z hz ↦ by
      by_cases h : z = apex l
      · exact Or.inl (h ▸ rfl)
      obtain ⟨k, -, rfl, -⟩ := hap hz hx h
      rcases Bool.eq_or_eq_not (k : Bool) l with h | h
      · exact Or.inl h
      · exact Or.inr (h.trans (Bool.eq_not.2 hlm.symm).symm))
    ⟨_, hx, rfl⟩ ⟨_, hy, rfl⟩
  exact disjoint_left.1 (disjoint_sheet hlm) hzl hzm

instance : TotallySeparatedSpace (GapSheets {true}) := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  obtain h | ⟨⟨l, hl⟩, ⟨m, hm⟩, rfl, rfl⟩ := exists_isClopen hxy
  · exact h
  · obtain rfl : l = true := hl
    obtain rfl : m = true := hm
    exact absurd rfl hxy

instance : SemiregularSpace (GapSheets s) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun U (hU : interior (closure U) = U) ↦
    hU ▸ isOpen_interior) fun x U hx hU ↦ ?_⟩
  have hclopen {V : Set (GapSheets s)} (hV : IsClopen V) : interior (closure V) = V := by
    rw [hV.isClosed.closure_eq, hV.isOpen.interior_eq]
  cases x with
  | pt l n => exact ⟨_, hclopen (isClopen_pt l n), rfl, singleton_subset_iff.2 hx⟩
  | edge a =>
    rcases eq_or_lt_of_le (bot_le : ⊥ ≤ a) with rfl | ha
    · exact ⟨_, hclopen isClopen_edge_bot, rfl, singleton_subset_iff.2 hx⟩
    obtain ⟨b, hb, he, hf⟩ := hU.1 a ha hx
    -- Remove from a clopen interval the finitely many isolated points outside `U`.
    let F : Set (GapSheets s) := ⋃ l, pt l '' {n | n ∈ g.A a ∧ n ∉ g.A b ∧ pt l n ∉ U}
    have hF : IsClopen F := by
      refine ⟨(finite_iUnion fun l ↦ (hf l).image _).isClosed, isOpen_of_forall_pt fun x hx ↦ ?_⟩
      obtain ⟨l, n, -, rfl⟩ := mem_iUnion.1 hx
      exact ⟨l, n, rfl⟩
    refine ⟨_, hclopen (((isClopen_segment a).inter (isClopen_segment b).compl).inter hF.compl),
      ⟨⟨self_mem_segment a, hb.not_ge⟩, by simp [F]⟩, ?_⟩
    rintro (⟨l, n⟩ | t | l) hy
    · by_contra h
      exact hy.2 (mem_iUnion.2 ⟨l, n, ⟨hy.1.1, hy.1.2, h⟩, rfl⟩)
    · exact he t (lt_of_not_ge hy.1.2) hy.1.1
    · exact hy.1.1.elim
  | apex l =>
    have hW : IsOpen (U ∩ sheet s l) := hU.inter (isOpen_sheet l)
    refine ⟨U ∩ sheet s l, ?_, ⟨hx, rfl⟩, inter_subset_left⟩
    refine subset_antisymm (fun y hy ↦ ?_) (interior_maximal subset_closure hW)
    have hpt {m : Bool} {n : ℕ} (h : pt m n ∈ closure (U ∩ sheet s l)) :
        pt m n ∈ U ∩ sheet s l := by
      obtain ⟨z, rfl, hz⟩ := mem_closure_iff.1 h _ (isOpen_pt m n) rfl
      exact hz
    cases y with
    | pt m n => exact hpt (interior_subset hy)
    | edge a =>
      rcases eq_or_lt_of_le (bot_le : ⊥ ≤ a) with rfl | ha
      · obtain ⟨z, rfl, hz⟩ := mem_closure_iff.1 (interior_subset hy) _ isClopen_edge_bot.isOpen rfl
        exact hz
      · obtain ⟨n, hn⟩ := exists_pt_mem isOpen_interior ha hy (!l)
        exact absurd (hpt (interior_subset hn)).2 (by simp)
    | apex m =>
      obtain ⟨z, hz, hz'⟩ := mem_closure_iff.1 (interior_subset hy) _ (isOpen_sheet m) rfl
      have : (m : Bool) = l := by
        cases z with
        | pt k n => exact (Eq.symm hz).trans hz'.2
        | edge a => exact hz.elim
        | apex k => exact (Eq.symm hz).trans hz'.2
      obtain rfl : m = l := Subtype.ext this
      exact ⟨hx, rfl⟩

/-- Neighbourhoods of an apex miss only finitely many points of each `B c` in its sheet. -/
theorem finite_of_mem_nhds {l : s} {U : Set (GapSheets s)} (hU : U ∈ 𝓝 (apex l)) (c : OmegaOne) :
    {n | n ∈ g.B c ∧ pt l n ∉ U}.Finite := by
  obtain ⟨V, hVU, hV, hl⟩ := mem_nhds_iff.1 hU
  exact (hV.2 l hl c).subset fun n hn ↦ ⟨hn.1, fun h ↦ hn.2 (hVU h)⟩

/-- An apex and the closed set of ordinals do not have disjoint neighbourhoods. -/
theorem not_regularSpace (hs : s.Nonempty) : ¬ RegularSpace (GapSheets s) := by
  intro _
  obtain ⟨l, hl⟩ := hs
  obtain ⟨V, hV, hVc, hVs⟩ := exists_mem_nhds_isClosed_subset
    ((isOpen_sheet l).mem_nhds (show apex ⟨l, hl⟩ ∈ sheet s l from rfl))
  obtain ⟨a, -, ha⟩ := exists_edge_mem_closure (s := s) (S := {n | pt l n ∉ V})
    fun c ↦ (finite_of_mem_nhds hV c).subset fun n hn ↦ ⟨hn.2, hn.1⟩
  refine (hVs (closure_minimal ?_ hVc (ha l)) : edge a ∈ sheet s l)
  rintro _ ⟨n, hn, rfl⟩
  exact not_not.1 hn

/-- The two apices do not have disjoint closed neighbourhoods. -/
theorem not_t25Space : ¬ T25Space (GapSheets univ) := by
  intro _
  have hne : (apex ⟨true, trivial⟩ : GapSheets univ) ≠ apex ⟨false, trivial⟩ := by
    simp [Subtype.ext_iff]
  obtain ⟨U, hU, V, hV, hUV⟩ : ∃ U ∈ 𝓝 (apex ⟨true, trivial⟩ : GapSheets univ),
      ∃ V ∈ 𝓝 (apex ⟨false, trivial⟩ : GapSheets univ), Disjoint (closure U) (closure V) := by
    simpa using exists_nhds_disjoint_closure hne
  obtain ⟨a, -, ha⟩ := exists_edge_mem_closure (s := univ)
    (S := {n | pt true n ∉ U} ∪ {n | pt false n ∉ V}) fun c ↦
      ((finite_of_mem_nhds hU c).union (finite_of_mem_nhds hV c)).subset fun n hn ↦
        hn.1.imp (fun h ↦ ⟨hn.2, h⟩) fun h ↦ ⟨hn.2, h⟩
  refine disjoint_left.1 hUV (closure_mono ?_ (ha true)) (closure_mono ?_ (ha false))
  · rintro _ ⟨n, hn, rfl⟩
    exact not_not.1 fun h ↦ hn (Or.inl h)
  · rintro _ ⟨n, hn, rfl⟩
    exact not_not.1 fun h ↦ hn (Or.inr h)

/-! ### Convergence -/

/-- A point in the closure of every term of a sequence of sets is the limit of a sequence with one
point from each of them. -/
theorem exists_tendsto {x : GapSheets s} {S : ℕ → Set (GapSheets s)}
    (hS : ∀ i, x ∈ closure (S i)) : ∃ u : ℕ → GapSheets s, (∀ i, u i ∈ S i) ∧
      Tendsto u atTop (𝓝 x) := by
  have hiso (hx : IsOpen {x}) : ∃ u : ℕ → GapSheets s, (∀ i, u i ∈ S i) ∧
      Tendsto u atTop (𝓝 x) := by
    refine ⟨fun _ ↦ x, fun i ↦ ?_, tendsto_const_nhds⟩
    obtain ⟨z, rfl, hz⟩ := mem_closure_iff.1 (hS i) _ hx rfl
    exact hz
  cases x with
  | pt l n => exact hiso (isOpen_pt l n)
  | edge a =>
    rcases eq_or_lt_of_le (bot_le : ⊥ ≤ a) with rfl | ha
    · exact hiso isClopen_edge_bot.isOpen
    -- An ordinal has a countable neighbourhood base.
    let W (p : Iio a × Finset (Bool × ℕ)) : Set (GapSheets s) :=
      (segment s a ∩ (segment s p.1)ᶜ) ∩ ((fun q : Bool × ℕ ↦ pt q.1 q.2) '' p.2)ᶜ
    have hW (p) : W p ∈ 𝓝 (edge a) := by
      refine ((((isClopen_segment a).inter (isClopen_segment p.1).compl).isOpen.inter
        (p.2.finite_toSet.image _).isClosed.isOpen_compl).mem_nhds
          ⟨⟨self_mem_segment a, (show (p.1 : OmegaOne) < a from p.1.property).not_ge⟩, by simp⟩)
    have hb : (𝓝 (edge a : GapSheets s)).HasBasis (fun _ ↦ True) W := by
      refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨p, _, hp⟩ ↦ mem_of_superset (hW p) hp⟩⟩
      obtain ⟨V, hVU, hV, hx⟩ := mem_nhds_iff.1 hU
      obtain ⟨b, hb, he, hf⟩ := hV.1 a ha hx
      have hfin : {q : Bool × ℕ | q.2 ∈ g.A a ∧ q.2 ∉ g.A b ∧ pt q.1 q.2 ∉ V}.Finite :=
        (finite_iUnion fun l ↦ (hf l).image (Prod.mk l)).subset fun q hq ↦
          mem_iUnion.2 ⟨q.1, q.2, hq, rfl⟩
      refine ⟨⟨⟨b, hb⟩, hfin.toFinset⟩, trivial, fun y hy ↦ hVU ?_⟩
      cases y with
      | pt l n =>
        by_contra h
        exact hy.2 ⟨(l, n), by simpa using ⟨hy.1.1, hy.1.2, h⟩, rfl⟩
      | edge t => exact he t (lt_of_not_ge hy.1.2) hy.1.1
      | apex l => exact hy.1.1.elim
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    have := hb.isCountablyGenerated
    obtain ⟨V, hV⟩ := (𝓝 (edge a : GapSheets s)).exists_antitone_basis
    choose u huV huS using fun i ↦ mem_closure_iff_nhds.1 (hS i) _ (hV.mem i)
    exact ⟨u, huS, hV.tendsto huV⟩
  | apex l =>
    -- Each set contains the apex or infinitely many points of the copy of one `B c`.
    have key (i : ℕ) : apex l ∈ S i ∨ ∃ c, {n | n ∈ g.B c ∧ pt l n ∈ S i}.Infinite := by
      by_contra! h
      obtain ⟨z, ⟨hz, hz'⟩, hzS⟩ := mem_closure_iff.1 (hS i) (sheet s l \ S i) (by
        refine ⟨fun a _ ha ↦ ha.1.elim, fun m hm c ↦ ?_⟩
        obtain rfl : m = l := Subtype.ext hm.1
        exact (h.2 c).subset fun n hn ↦ ⟨hn.1, by simpa using hn.2⟩) ⟨rfl, h.1⟩
      exact hz' hzS
    choose! c hc using fun i (hi : apex l ∉ S i) ↦ (key i).resolve_left hi
    obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable (countable_range c)
    have hpt (i : ℕ) (hi : apex l ∉ S i) : ∃ n, i ≤ n ∧ n ∈ g.B d ∧ pt l n ∈ S i := by
      have hinf := ((hc i hi).sdiff (g.monoB (hd (mem_range_self i)))).sdiff (finite_Iio i)
      obtain ⟨n, ⟨hn, hn'⟩, hni⟩ := hinf.nonempty
      exact ⟨n, not_lt.1 hni, by_contra fun h ↦ hn' ⟨hn.1, h⟩, hn.2⟩
    choose! n hin hnd hnS using hpt
    classical
    refine ⟨fun i ↦ if apex l ∈ S i then apex l else pt l (n i), fun i ↦ ?_, fun U hU ↦ ?_⟩
    · dsimp only
      split_ifs with h
      · exact h
      · exact hnS i h
    · obtain ⟨N, hN⟩ := (finite_of_mem_nhds hU d).bddAbove
      refine mem_map.2 ?_
      filter_upwards [eventually_gt_atTop N] with i hi
      change (if apex l ∈ S i then apex l else pt l (n i)) ∈ U
      split_ifs with h
      · exact mem_of_mem_nhds hU
      · by_contra h'
        exact (hi.trans_le (hin i h)).not_ge (hN ⟨hnd i h, h'⟩)

instance : FrechetUrysohnSpace (GapSheets s) := by
  refine ⟨fun S x hx ↦ ?_⟩
  obtain ⟨u, hu, h⟩ := exists_tendsto (S := fun _ ↦ S) fun _ ↦ hx
  exact ⟨u, hu, h⟩

/-- The space has countable strong fan tightness. -/
theorem fanTightness : FanTightness .one (GapSheets s) := by
  refine ⟨fun x S hS ↦ ?_⟩
  obtain ⟨u, hu, h⟩ := exists_tendsto hS
  exact ⟨fun i ↦ {u i}, fun i ↦ singleton_subset_iff.2 (hu i), fun i ↦ ⟨u i, rfl⟩,
    mem_closure_of_tendsto h (.of_forall fun i ↦ mem_iUnion.2 ⟨i, rfl⟩)⟩

/-! ### Countability and compactness -/

instance : SeparableSpace (GapSheets s) := by
  refine ⟨⟨insert (edge ⊥) (range fun q : Bool × ℕ ↦ pt q.1 q.2),
    (countable_range _).insert _, dense_iff_inter_open.2 ?_⟩⟩
  rintro U hU ⟨⟨l, n⟩ | a | l, hx⟩
  · exact ⟨_, hx, Or.inr ⟨(l, n), rfl⟩⟩
  · rcases eq_or_lt_of_le (bot_le : ⊥ ≤ a) with rfl | ha
    · exact ⟨_, hx, Or.inl rfl⟩
    · obtain ⟨n, hn⟩ := exists_pt_mem hU ha hx true
      exact ⟨_, hn, Or.inr ⟨(true, n), rfl⟩⟩
  · obtain ⟨c, hc⟩ := exists_infinite
    obtain ⟨n, hn, hn'⟩ := (hc.sdiff (hU.2 l hx c)).nonempty
    exact ⟨pt l n, by_contra fun h ↦ hn' ⟨hn, h⟩, Or.inr ⟨(l, n), rfl⟩⟩

/-- The ordinals form a continuous image of the countable ordinals. -/
theorem continuous_edge : Continuous (edge : OmegaOne → GapSheets s) := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff_forall_mem_open.2 fun a hx ↦ ?_
  rcases eq_or_lt_of_le (bot_le : ⊥ ≤ a) with rfl | ha
  · exact ⟨Iic ⊥, fun t (h : t ≤ ⊥) ↦ (le_bot_iff.1 h).symm ▸ hx, OmegaOne.isOpen_Iic _,
      self_mem_Iic⟩
  · obtain ⟨b, hb, he, _⟩ := hU.1 a ha hx
    exact ⟨Ioi b ∩ Iic a, fun t ht ↦ he t ht.1 ht.2, isOpen_Ioi.inter (OmegaOne.isOpen_Iic a),
      hb, self_mem_Iic⟩

instance : CountablyParacompactSpace (GapSheets s) := by
  have hK : IsCountablyCompact (range edge ∪ range apex : Set (GapSheets s)) := by
    have h1 : IsCountablyCompact (range edge : Set (GapSheets s)) := by
      rw [← image_univ]
      exact CountablyCompactSpace.isCountablyCompact_univ.image continuous_edge
    exact h1.union (finite_range _).isCompact.isCountablyCompact
  refine countablyParacompactSpace_of_isCountablyCompact hK ?_
  rintro (⟨l, n⟩ | a | l) hx
  · exact isOpen_pt l n
  · exact absurd (Or.inl (mem_range_self a)) hx
  · exact absurd (Or.inr (mem_range_self l)) hx

instance : ScatteredSpace (GapSheets s) := by
  refine scatteredSpace_iff_exists_isolated.2 fun S hS ↦ ?_
  by_cases hp : ∃ l n, pt l n ∈ S
  · obtain ⟨l, n, h⟩ := hp
    exact ⟨_, h, {pt l n}, (isOpen_pt l n).mem_nhds rfl, inter_subset_left⟩
  push Not at hp
  by_cases ha : ∃ l, apex l ∈ S
  · obtain ⟨l, h⟩ := ha
    refine ⟨_, h, sheet s l, (isOpen_sheet l).mem_nhds rfl, ?_⟩
    rintro (⟨m, n⟩ | a | m) hx
    · exact absurd hx.2 (hp m n)
    · exact hx.1.elim
    · exact congrArg apex (Subtype.ext hx.1)
  push Not at ha
  have hne : {a | edge a ∈ S}.Nonempty := by
    obtain ⟨⟨l, n⟩ | a | l, h⟩ := hS
    exacts [absurd h (hp l n), ⟨a, h⟩, absurd h (ha l)]
  obtain ⟨a, haS, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := OmegaOne)) _ hne
  refine ⟨_, haS, segment s a, (isClopen_segment a).isOpen.mem_nhds (self_mem_segment a), ?_⟩
  rintro (⟨m, n⟩ | b | m) hx
  · exact absurd hx.2 (hp m n)
  · exact congrArg edge ((show b ≤ a from hx.1).eq_of_not_lt (hmin b hx.2))
  · exact absurd hx.2 (ha m)

/-- If one sheet has no apex, then the copy in it of an infinite `B c` is an infinite clopen
discrete set, so there is an unbounded continuous function. -/
theorem not_pseudocompactSpace {l : Bool} (hl : l ∉ s) : ¬ PseudocompactSpace (GapSheets s) := by
  classical
  intro h
  obtain ⟨c, hc⟩ := exists_infinite
  let f : GapSheets s → ℝ := fun x ↦ match x with
    | pt m n => if m = l ∧ n ∈ g.B c then n else 0
    | edge _ => 0
    | apex _ => 0
  have hf : Continuous f := by
    refine continuous_def.2 fun U _ ↦ ⟨fun a ha h ↦ ⟨⊥, ha, fun t _ _ ↦ h, fun m ↦ ?_⟩,
      fun m h d ↦ ?_⟩
    · refine (finite_inter a c).subset fun n hn ↦ ⟨hn.1, by_contra fun hnc ↦ hn.2.2 ?_⟩
      have : f (pt m n) = 0 := ite_eq_right fun h ↦ hnc h.2
      exact (this ▸ h : f (pt m n) ∈ U)
    · refine finite_empty.subset fun n hn ↦ hn.2 ?_
      have : f (pt m n) = 0 :=
        ite_eq_right fun h' : (m : Bool) = l ∧ n ∈ g.B c ↦ hl (h'.1 ▸ m.property)
      exact (this ▸ h : f (pt m n) ∈ U)
  obtain ⟨C, hC⟩ := (h.bddAbove_and_bddBelow_range ⟨f, hf⟩).1
  obtain ⟨n, hn, hnC⟩ := hc.exists_gt ⌈C⌉₊
  have h1 : f (pt l n) ≤ C := hC (mem_range_self (pt l n))
  rw [show f (pt l n) = n from ite_eq_left ⟨rfl, hn⟩] at h1
  exact (Nat.lt_of_ceil_lt hnC).not_ge h1

end GapSheets

end TopologyByExample
