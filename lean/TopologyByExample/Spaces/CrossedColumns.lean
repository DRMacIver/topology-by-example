/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Order.ConditionallyCompleteLattice.WithTop

/-!
# Crossed columns

Each column is the first uncountable ordinal with a top adjoined. Additional
comparisons end at the tops of child columns. A diagonal argument at the
children with two parents makes the Scott topology hyperconnected. The
columns have unbounded finite depths, giving a countable family of dense
open sets with empty intersection. In addition to one fixed root we allow
a family of roots indexed by `R` for use in attaching the columns to a
space. Taking `R = Empty` gives a single root.

As in the uncountable Johnstone dcpo, compact sets meet only finitely many
columns below the tops. Here distinct columns also have only finitely many
common children. We use these two facts to prove well-filteredness and
coherence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- Labels for the columns. A branch has one parent and a crossing has two. -/
inductive CrossedColumns.Label (R : Type*)
  | root (i : Option R)
  | branch (p : Label R) (a : OmegaOne) (f : OmegaOne → OmegaOne)
  | crossing (p q : Label R)

/-- A point of the crossed columns, given by its column and its level. -/
@[ext] structure CrossedColumns (R : Type*) where
  /-- Column label. -/
  label : CrossedColumns.Label R
  /-- Ordinal level within the column, possibly the top. -/
  level : WithTop OmegaOne

namespace CrossedColumns

open Label

variable {R : Type*}
namespace Label

/-- Depth in the tree of subexpressions. -/
def depth : Label R → ℕ
  | root _ => 0
  | branch p _ _ => p.depth + 1
  | crossing p q => max p.depth q.depth + 1

/-- Function supplied at a branch, extended by zero elsewhere. -/
noncomputable def tag : Label R → OmegaOne → OmegaOne
  | branch _ _ f => f
  | _ => fun _ ↦ ⊥

/-- Highest level in each parent lying below the top of this column. -/
noncomputable def cap : Label R → OmegaOne
  | root _ => ⊥
  | branch _ a _ => a
  | crossing p q => max (p.tag ⊥) (q.tag (p.tag ⊥))

/-- Immediate parent relation, ignoring the ordinal levels. -/
def Parent (p : Label R) : Label R → Prop
  | root _ => False
  | branch q _ _ => p = q
  | crossing q r => p = q ∨ p = r

private theorem depth_lt {p q : Label R} (h : p.Parent q) : p.depth < q.depth := by
  cases q with
  | root _ => exact False.elim h
  | branch q a f => exact h ▸ Nat.lt_succ_self _
  | crossing q r =>
    rcases h with rfl | rfl
    · exact Nat.lt_succ_of_le (le_max_left _ _)
    · exact Nat.lt_succ_of_le (le_max_right _ _)

private def family (p : Label R) : Set (Label R) := {q | p = q ∨ p.Parent q}

private theorem finite_inter {p q : Label R} (hne : p ≠ q) :
    (p.family ∩ q.family).Finite := by
  refine (Set.toFinite {p, q, crossing p q, crossing q p}).subset ?_
  rintro r ⟨hp | hp, hq | hq⟩
  · exact (hne (hp.trans hq.symm)).elim
  · exact Or.inl hp.symm
  · exact Or.inr (Or.inl hq.symm)
  cases r <;> simp only [Parent] at hp hq <;> simp only [mem_insert_iff, mem_singleton_iff] <;>
    grind

end Label

instance : Nonempty (CrossedColumns R) := ⟨⟨root none, ⊤⟩⟩

/-- Vertical order with extra comparisons to the tops of the children. -/
def Below (x y : CrossedColumns R) : Prop :=
  x.label = y.label ∧ x.level ≤ y.level ∨
  y.level = ⊤ ∧ x.label.Parent y.label ∧ x.level ≤ y.label.cap

private theorem top_eq {x y : CrossedColumns R} (h : Below x y) (ht : x.level = ⊤) :
    x = y := by
  rcases h with ⟨e, h⟩ | ⟨_, _, h⟩
  · exact CrossedColumns.ext e (le_antisymm h (ht ▸ le_top))
  · exact (not_le_of_gt (WithTop.coe_lt_top _) (ht ▸ h)).elim

instance : PartialOrder (CrossedColumns R) where
  le := Below
  le_refl _ := Or.inl ⟨rfl, le_rfl⟩
  le_trans x y z h k := by
    rcases h with ⟨e, hl⟩ | ⟨ht, h⟩
    · rcases k with ⟨e', hl'⟩ | ⟨ht, hp, hl'⟩
      · exact Or.inl ⟨e.trans e', hl.trans hl'⟩
      · exact Or.inr ⟨ht, e.symm ▸ hp, hl.trans hl'⟩
    · rw [← top_eq k ht]
      exact Or.inr ⟨ht, h⟩
  le_antisymm x y h k := by
    rcases h with ⟨e, hl⟩ | ⟨ht, _⟩
    · rcases k with ⟨_, hl'⟩ | ⟨ht, _⟩
      · exact CrossedColumns.ext e (le_antisymm hl hl')
      · exact top_eq (Or.inl ⟨e, hl⟩) ht
    · exact (top_eq k ht).symm

instance : TopologicalSpace (CrossedColumns R) := scott (CrossedColumns R) univ

instance : IsScott (CrossedColumns R) univ := ⟨rfl⟩

/-- The specialisation order is the order of the columns. -/
theorem spec_iff {x y : CrossedColumns R} : SpecLE x y ↔ x ≤ y := by
  rw [SpecLE, IsScott.closure_singleton, mem_Iic]

instance : ScottTopologySpace (CrossedColumns R) where
  isOpen_iff_isScottOpenSpec U := by
    rw [IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ),
      IsScottOpenSpec, isSaturated_iff_forall_specLE]
    simp only [DirectedOn, IsSpecLUB, spec_iff]
    exact ⟨fun ⟨hu, hd⟩ ↦ ⟨fun _ hx _ h ↦ hu h hx,
      fun _ hne hdir _ hlub h ↦ hd trivial hne hdir hlub h⟩,
      fun ⟨hu, hd⟩ ↦ ⟨fun _ _ h hx ↦ hu _ hx _ h,
      fun _ _ hne hdir _ hlub h ↦ hd _ hne hdir _ hlub h⟩⟩

private theorem upper {U : Set (CrossedColumns R)} (ho : IsOpen U) : IsUpperSet U :=
  IsScott.isUpperSet_of_isOpen (D := univ) ho

private theorem column_directed (p : Label R) (s : Set (WithTop OmegaOne)) :
    DirectedOn (· ≤ ·) (mk p '' s) := by
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  rcases le_total a b with h | h
  · exact ⟨_, mem_image_of_mem _ hb, Or.inl ⟨rfl, h⟩, le_rfl⟩
  · exact ⟨_, mem_image_of_mem _ ha, le_rfl, Or.inl ⟨rfl, h⟩⟩

private theorem column_lub (p : Label R) {s : Set (WithTop OmegaOne)} (hne : s.Nonempty) :
    IsLUB (mk p '' s) (mk p (sSup s)) := by
  constructor
  · rintro _ ⟨a, ha, rfl⟩
    exact Or.inl ⟨rfl, le_sSup ha⟩
  · intro x hx
    obtain ⟨a, ha⟩ := hne
    by_cases e : p = x.label
    · refine Or.inl ⟨e, sSup_le fun b hb ↦ ?_⟩
      rcases hx (mem_image_of_mem _ hb) with h | h
      · exact h.2
      · exact h.1 ▸ le_top
    · have hout (b) (hb : b ∈ s) : x.level = ⊤ ∧ p.Parent x.label ∧ b ≤ x.label.cap :=
        Or.resolve_left (hx (mem_image_of_mem _ hb)) fun h ↦ e h.1
      exact Or.inr ⟨(hout a ha).1, (hout a ha).2.1, sSup_le fun b hb ↦ (hout b hb).2.2⟩

private theorem directed_cases {D : Set (CrossedColumns R)} (hne : D.Nonempty)
    (hd : DirectedOn (· ≤ ·) D) :
    (∃ x, IsGreatest D x) ∨ ∃ p s, s.Nonempty ∧ D = mk p '' s := by
  by_cases h : ∃ x ∈ D, x.level = ⊤
  · obtain ⟨x, hx, ht⟩ := h
    refine Or.inl ⟨x, hx, fun y hy ↦ ?_⟩
    obtain ⟨z, _, hxz, hyz⟩ := hd x hx y hy
    rwa [top_eq hxz ht]
  push Not at h
  obtain ⟨x, hx⟩ := hne
  refine Or.inr ⟨x.label, level '' D, ⟨_, mem_image_of_mem _ hx⟩, ?_⟩
  have eq (y) (hy : y ∈ D) : x.label = y.label := by
    obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
    have he {w : CrossedColumns R} (hw : w ≤ z) : w.label = z.label :=
      (Or.resolve_right hw fun ht ↦ h z hz ht.1).1
    exact (he hxz).trans (he hyz).symm
  apply Subset.antisymm
  · exact fun y hy ↦ ⟨_, mem_image_of_mem _ hy, CrossedColumns.ext (eq y hy) rfl⟩
  · rintro _ ⟨_, ⟨y, hy, rfl⟩, rfl⟩
    rwa [eq y hy]

private theorem exists_below {p : Label R} {U : Set (CrossedColumns R)} (ho : IsOpen U)
    (h : mk p ⊤ ∈ U) : ∃ a : OmegaOne, mk p a ∈ U := by
  let s := range (fun a : OmegaOne ↦ (a : WithTop OmegaOne))
  have he : sSup s = ⊤ := by
    apply WithTop.sSup_of_not_bddAbove
    rintro ⟨a, ha⟩
    obtain ⟨b, hb⟩ := exists_gt a
    exact hb.not_ge (ha (mem_range_self b))
  have hn : s.Nonempty := range_nonempty _
  have hl := column_lub p hn
  rw [he] at hl
  obtain ⟨_, ⟨_, ⟨a, rfl⟩, rfl⟩, ha⟩ :=
    (IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ)).mp ho |>.2 trivial
      (hn.image _) (column_directed p s) hl h
  exact ⟨a, ha⟩

private theorem isOpen_of_columns {U : Set (CrossedColumns R)} (hu : IsUpperSet U)
    (h : ∀ (p : Label R) (s : Set (WithTop OmegaOne)), s.Nonempty →
      mk p (sSup s) ∈ U → ∃ a ∈ s, mk p a ∈ U) : IsOpen U := by
  refine (IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ)).2 ⟨hu, ?_⟩
  intro D _ hn hd x hx hU
  rcases directed_cases hn hd with ⟨y, hy⟩ | ⟨p, s, hs, rfl⟩
  · rw [hx.unique hy.isLUB] at hU
    exact ⟨y, hy.1, hU⟩
  · rw [hx.unique (column_lub p hs)] at hU
    obtain ⟨a, ha, hmem⟩ := h p s hs hU
    exact ⟨_, mem_image_of_mem _ ha, hmem⟩

/-! ## The diagonal argument and the depth filtration -/

private theorem branch_mem {U : Set (CrossedColumns R)} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ (p : Label R) (a : OmegaOne), ∀ f, mk (branch p a f) ⊤ ∈ U := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨a, ha⟩ := exists_below (p := x.label) ho
    (upper ho (show x ≤ mk x.label ⊤ from Or.inl ⟨rfl, le_top⟩) hx)
  refine ⟨x.label, a, fun f ↦ upper ho ?_ ha⟩
  exact Or.inr ⟨rfl, rfl, le_rfl⟩

instance : PreirreducibleSpace (CrossedColumns R) := by
  apply PreirreducibleSpace.of_forall_nonempty_inter
  intro U V hu hv hU hV
  obtain ⟨p, a, hp⟩ := branch_mem hu hU
  obtain ⟨q, b, hq⟩ := branch_mem hv hV
  let r (i : OmegaOne) := branch p a (fun _ ↦ i)
  have hr (i : OmegaOne) : ∃ t : OmegaOne, mk (r i) t ∈ U :=
    exists_below hu (hp _)
  choose f hf using hr
  obtain ⟨i, hi⟩ := exists_below hv (hq f)
  exact ⟨mk (crossing (r i) (branch q b f)) ⊤,
    upper hu (Or.inr ⟨rfl, Or.inl rfl, WithTop.coe_le_coe.mpr (le_max_right i (f i))⟩) (hf i),
    upper hv (Or.inr ⟨rfl, Or.inr rfl, WithTop.coe_le_coe.mpr (le_max_left i (f i))⟩) hi⟩

/-- The whole space is irreducible but no point dominates every column top. -/
theorem not_quasiSober : ¬QuasiSober (CrossedColumns R) := by
  intro h
  have hirr : IsIrreducible (univ : Set (CrossedColumns R)) :=
    ⟨univ_nonempty, PreirreducibleSpace.isPreirreducible_univ⟩
  obtain ⟨x, hx⟩ := h.sober hirr isClosed_univ
  have eq (p : Label R) : mk p ⊤ = x := by
    apply top_eq _ rfl
    exact spec_iff.mp (show mk p ⊤ ∈ closure {x} by rw [hx]; trivial)
  exact nomatch (eq (root none)).trans (eq (crossing (root none) (root none))).symm

private theorem exists_depth (n : ℕ) : ∃ p : Label R, p.depth = n := by
  induction n with
  | zero => exact ⟨root none, rfl⟩
  | succ n ih =>
    obtain ⟨p, hp⟩ := ih
    exact ⟨branch p ⊥ id, congrArg Nat.succ hp⟩

/-- Columns of depth at least `n` give dense opens with empty intersection. -/
theorem not_baireSpace : ¬BaireSpace (CrossedColumns R) := by
  intro h
  let U (n : ℕ) := {x : CrossedColumns R | n ≤ x.label.depth}
  have ho (n : ℕ) : IsOpen (U n) := by
    apply isOpen_of_columns
    · intro x y hxy hx
      change n ≤ x.label.depth at hx
      change n ≤ y.label.depth
      rcases hxy with ⟨e, _⟩ | ⟨_, hp, _⟩
      · rwa [← e]
      · exact hx.trans (depth_lt hp).le
    · rintro p s ⟨a, ha⟩ hm
      exact ⟨a, ha, hm⟩
  have hd (n : ℕ) : Dense (U n) := by
    obtain ⟨p, hp⟩ := exists_depth n
    exact (ho n).dense ⟨mk p ⊤, hp.ge⟩
  obtain ⟨x, hx⟩ := (h.baire_property U ho hd).nonempty
  exact (Nat.lt_succ_self x.label.depth).not_ge (mem_iInter.mp hx (x.label.depth + 1))

/-! ## Compact sets -/

private def test (D T : Set (Label R)) (δ : OmegaOne) : Set (CrossedColumns R) :=
  {x | x.label ∉ T ∧ (x.label ∈ D ∨ (δ : WithTop OmegaOne) < x.level)}

private theorem isOpen_test {D T : Set (Label R)} {δ : OmegaOne}
    (hT : ∀ q ∈ T, q.cap ≤ δ) (hD : ∀ p ∈ D, ∀ q ∈ T, q ∉ p.family) :
    IsOpen (test D T δ) := by
  apply isOpen_of_columns
  · rintro x y (⟨e, hv⟩ | ⟨ht, hp, hl⟩) ⟨hx, h⟩
    · exact ⟨e ▸ hx, h.imp (fun h ↦ e ▸ h) (fun hl ↦ hl.trans_le hv)⟩
    · refine ⟨fun hy ↦ ?_, Or.inr (ht ▸ WithTop.coe_lt_top _)⟩
      rcases h with hx | hx
      · exact hD _ hx _ hy (Or.inr hp)
      · exact hx.not_ge (hl.trans (WithTop.coe_le_coe.mpr (hT _ hy)))
  · rintro p s ⟨b, hb⟩ ⟨hp, h | h⟩
    · exact ⟨b, hb, hp, Or.inl h⟩
    · obtain ⟨a, ha, hδ⟩ := lt_sSup_iff.mp h
      exact ⟨a, ha, hp, Or.inr hδ⟩

private def cols (K : Set (CrossedColumns R)) : Set (Label R) :=
  {p | ∃ a : OmegaOne, mk p a ∈ K}

private def extra (K : Set (CrossedColumns R)) : Set (Label R) :=
  {q | mk q ⊤ ∈ K ∧ ∀ p ∈ cols K, q ∉ p.family}

private theorem finite_cols {K : Set (CrossedColumns R)} (hk : IsCompact K) : (cols K).Finite := by
  by_contra hinf
  obtain ⟨S, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  choose a ha using show ∀ p ∈ S, ∃ a : OmegaOne, mk p a ∈ K from fun p hp ↦ hs hp
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (hc.biUnion fun p hp ↦
    countable_singleton (a p hp))
  let W (p : Label R) := test {p} ∅ δ
  have hopen (p) : IsOpen (W p) :=
    isOpen_test (fun _ h ↦ h.elim) (fun _ _ _ h ↦ h.elim)
  have hcover : K ⊆ ⋃ p, W p :=
    fun x _ ↦ mem_iUnion.mpr ⟨x.label, notMem_empty _, Or.inl rfl⟩
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover W hopen hcover
  apply hi
  apply t.finite_toSet.subset
  intro p hp
  obtain ⟨q, hq, h⟩ := mem_iUnion₂.mp (ht (ha p hp))
  rcases h.2 with he | hlt
  · exact (show p = q from he) ▸ hq
  · exact (hlt.not_ge (WithTop.coe_le_coe.mpr (hδ (mem_iUnion₂.mpr ⟨p, hp, rfl⟩)))).elim

private theorem finite_extra {K : Set (CrossedColumns R)} (hk : IsCompact K) :
    (extra K).Finite := by
  by_contra hinf
  obtain ⟨S, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (hc.image cap)
  let W (p : Label R) := test (cols K) (S \ {p}) δ
  have hopen (p) : IsOpen (W p) :=
    isOpen_test (fun _ h ↦ hδ (mem_image_of_mem _ h.1)) (fun q hq _ h ↦ (hs h.1).2 q hq)
  have hcover : K ⊆ ⋃ p, W p := by
    rintro ⟨p, a⟩ hx
    refine mem_iUnion.mpr ⟨p, fun h ↦ h.2 rfl, ?_⟩
    cases a with
    | top => exact Or.inr (WithTop.coe_lt_top _)
    | coe a => exact Or.inl ⟨a, hx⟩
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover W hopen hcover
  apply hi
  apply t.finite_toSet.subset
  intro p hp
  obtain ⟨q, hq, h⟩ := mem_iUnion₂.mp (ht (hs hp).1)
  have he : p = q := by_contra fun hne ↦ h.1 ⟨hp, hne⟩
  exact he ▸ hq

/-- The space is not compact, since every column has points below its top. -/
theorem not_compactSpace : ¬CompactSpace (CrossedColumns R) := by
  intro h
  have hf := finite_cols (isCompact_univ (X := CrossedColumns R))
  have hsub : range (depth (R := R)) ⊆ depth (R := R) '' cols univ := by
    rintro _ ⟨p, rfl⟩
    exact ⟨p, ⟨⊥, trivial⟩, rfl⟩
  exact infinite_univ ((hf.image depth).subset fun n _ ↦ hsub (exists_depth n))

private theorem finite_inter_of_disjoint_cols {K L : Set (CrossedColumns R)}
    (hk : IsCompact K) (hl : IsCompact L) (h : ∀ p ∈ cols K, p ∉ cols L) :
    (K ∩ L).Finite := by
  let F := ⋃ p ∈ cols K, ⋃ q ∈ cols L, p.family ∩ q.family
  have hf : F.Finite :=
    (finite_cols hk).biUnion fun p hp ↦ (finite_cols hl).biUnion fun q hq ↦
      finite_inter (fun he ↦ h p hp (he ▸ hq))
  refine ((((finite_extra hk).union (finite_extra hl)).union hf).image
    (fun p ↦ mk p ⊤)).subset ?_
  rintro ⟨p, a⟩ ⟨ha, hb⟩
  cases a with
  | coe a => exact (h p ⟨a, ha⟩ ⟨a, hb⟩).elim
  | top =>
    refine ⟨p, ?_, rfl⟩
    by_cases hp : ∀ q ∈ cols K, p ∉ q.family
    · exact Or.inl (Or.inl ⟨ha, hp⟩)
    by_cases hp' : ∀ q ∈ cols L, p ∉ q.family
    · exact Or.inl (Or.inr ⟨hb, hp'⟩)
    push Not at hp hp'
    obtain ⟨q, hq, hq'⟩ := hp
    obtain ⟨r, hr, hr'⟩ := hp'
    exact Or.inr (mem_biUnion hq (mem_biUnion hr ⟨hq', hr'⟩))

private theorem saturated_upper {K : Set (CrossedColumns R)} (hK : IsSaturated K) : IsUpperSet K :=
  fun _ _ h hx ↦ isSaturated_iff_forall_specLE.mp hK _ hx _ (spec_iff.mpr h)

/-! ## Coherence -/

private theorem cover_below {K : Set (CrossedColumns R)} (hK : (cols K).Finite)
    {ι : Type*} (U : ι → Set (CrossedColumns R)) (ho : ∀ i, IsOpen (U i)) (hc : K ⊆ ⋃ i, U i) :
    ∃ s : Finset ι, ∀ (p : Label R) (a : OmegaOne), mk p a ∈ K → mk p a ∈ ⋃ i ∈ s, U i := by
  have : Finite (cols K) := hK
  have hmin (p : cols K) :
      ∃ a : OmegaOne, mk p.val a ∈ K ∧ ∀ b : OmegaOne, mk p.val b ∈ K → a ≤ b := by
    obtain ⟨a, ha, hm⟩ := wellFounded_lt.has_min {b : OmegaOne | mk p.val b ∈ K} p.property
    exact ⟨a, ha, fun b hb ↦ le_of_not_gt (hm b hb)⟩
  choose a ha hm using hmin
  let f (p : cols K) := mk p.val (a p)
  have hsub : range f ⊆ K := by
    rintro _ ⟨p, rfl⟩
    exact ha p
  obtain ⟨s, hs⟩ := (finite_range f).isCompact.elim_finite_subcover U ho (hsub.trans hc)
  refine ⟨s, fun p b hb ↦ ?_⟩
  let q : cols K := ⟨p, b, hb⟩
  obtain ⟨i, hi, hmem⟩ := mem_iUnion₂.mp (hs (mem_range_self q))
  refine mem_iUnion₂.mpr ⟨i, hi, upper (ho i) ?_ hmem⟩
  exact Or.inl ⟨rfl, WithTop.coe_le_coe.mpr (hm q b hb)⟩

/-- Compact saturated sets have compact intersection. First cover all points
below tops and then use the finite intersections of the families of children. -/
theorem coherentSpace : CoherentSpace (CrossedColumns R) where
  isCompact_inter K L hk sk hl sl := by
    classical
    apply isCompact_of_finite_subcover
    intro ι U ho hc
    have hf : (cols (K ∩ L)).Finite :=
      (finite_cols hk).subset fun _ ⟨a, ha⟩ ↦ ⟨a, ha.1⟩
    obtain ⟨t, ht⟩ := cover_below hf U ho hc
    let V := ⋃ i ∈ t, U i
    have hv : IsOpen V := isOpen_biUnion fun i _ ↦ ho i
    have hdis : ∀ p ∈ cols (K \ V), p ∉ cols (L \ V) := by
      rintro p ⟨a, ha, ha'⟩ ⟨b, hb, hb'⟩
      rcases le_total a b with h | h
      · refine hb' (ht p b ⟨saturated_upper sk ?_ ha, hb⟩)
        exact Or.inl ⟨rfl, WithTop.coe_le_coe.mpr h⟩
      · refine ha' (ht p a ⟨ha, saturated_upper sl ?_ hb⟩)
        exact Or.inl ⟨rfl, WithTop.coe_le_coe.mpr h⟩
    have hfin := finite_inter_of_disjoint_cols (hk.diff hv) (hl.diff hv) hdis
    obtain ⟨s, hs⟩ := hfin.isCompact.elim_finite_subcover U ho
      (fun _ h ↦ hc ⟨h.1.1, h.2.1⟩)
    refine ⟨t ∪ s, fun x hx ↦ ?_⟩
    by_cases h : x ∈ V
    · obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp h
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hm⟩
    · obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (hs ⟨⟨hx.1, h⟩, hx.2, h⟩)
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hm⟩

/-! ## Well-filteredness -/

/-- Decreasing the sets within a filtered family preserves a common choice
from a finite list if the choices stay nonempty and decrease by inclusion. -/
private theorem common {α : Type*} {𝒦 : Set (Set (CrossedColumns R))}
    (hd : DirectedOn (· ⊇ ·) 𝒦) (B : Set (CrossedColumns R) → Set α) (hmono : Monotone B)
    (hne : ∀ K ∈ 𝒦, (B K).Nonempty) {A : Set α} (hf : A.Finite)
    (hsub : ∃ K ∈ 𝒦, B K ⊆ A) : ∃ x, ∀ K ∈ 𝒦, x ∈ B K := by
  induction A, hf using Set.Finite.induction_on with
  | empty =>
    obtain ⟨K, hK, h⟩ := hsub
    obtain ⟨x, hx⟩ := hne K hK
    exact (h hx).elim
  | @insert x A _ _ ih =>
    by_cases h : ∀ K ∈ 𝒦, x ∈ B K
    · exact ⟨x, h⟩
    push Not at h
    obtain ⟨K, hk, hx⟩ := h
    obtain ⟨L, hl, hs⟩ := hsub
    obtain ⟨M, hm, hmk, hml⟩ := hd K hk L hl
    refine ih ⟨M, hm, fun y hy ↦ ?_⟩
    rcases hs (hmono hml hy) with rfl | hy'
    · exact (hx (hmono hmk hy)).elim
    · exact hy'

/-- A filtered family missing an open set has either a common remaining top
or a common column. In the latter case take the highest point outside the open. -/
theorem wellFilteredSpace : WellFilteredSpace (CrossedColumns R) where
  exists_subset_of_sInter_subset 𝒦 hne hd hK U ho hsub := by
    by_contra hn
    push Not at hn
    have hx (K) (hk : K ∈ 𝒦) : (K \ U).Nonempty := sdiff_nonempty.mpr (hn K hk)
    by_cases h : ∀ K ∈ 𝒦, (cols (K \ U)).Nonempty
    · obtain ⟨K₀, h₀⟩ := hne
      have hm : Monotone (fun K : Set (CrossedColumns R) ↦ cols (K \ U)) :=
        fun _ _ h _ ⟨a, ha, hu⟩ ↦ ⟨a, h ha, hu⟩
      obtain ⟨p, hp⟩ := common hd _ hm h (finite_cols ((hK _ h₀).1.diff ho))
        ⟨K₀, h₀, subset_rfl⟩
      let S := {a : WithTop OmegaOne | mk p a ∉ U}
      have hs : S.Nonempty := by
        obtain ⟨a, _, ha⟩ := hp K₀ h₀
        exact ⟨a, ha⟩
      have hmem : mk p (sSup S) ∈ ⋂₀ 𝒦 := by
        intro K hk
        obtain ⟨a, ha, hu⟩ := hp K hk
        refine saturated_upper (hK _ hk).2 ?_ ha
        exact Or.inl ⟨rfl, le_sSup (show (a : WithTop OmegaOne) ∈ S from hu)⟩
      obtain ⟨_, ⟨a, ha, rfl⟩, hu⟩ :=
        (IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ)).mp ho |>.2 trivial
          (hs.image _) (column_directed p S) (column_lub p hs) (hsub hmem)
      exact ha hu
    · push Not at h
      obtain ⟨K, hk, h⟩ := h
      have hf : (K \ U).Finite := by
        have hc := (hK K hk).1.diff ho
        simpa using finite_inter_of_disjoint_cols hc hc (by simp [h])
      obtain ⟨x, hall⟩ := common hd (· \ U) (fun _ _ h _ hx ↦ ⟨h hx.1, hx.2⟩) hx hf
        ⟨K, hk, subset_rfl⟩
      exact (hall K hk).2 (hsub fun L hl ↦ (hall L hl).1)

end CrossedColumns

end TopologyByExample
