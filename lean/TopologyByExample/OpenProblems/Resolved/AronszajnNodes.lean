/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.PiLex
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Spaces.WindowCone.Order

/-!
# An Aronszajn tree with a lexicographic order

The nodes are the restrictions to countable ordinals of the functions of a coherent sequence of
finite-to-one functions `e_b : b → ω`. A node of height `a` is coded by the function on `ω₁` with
the values `e_b i + 1` for `i < a` and `0` elsewhere. Nodes are ordered lexicographically, so a
node precedes its extensions.

There are countably many nodes of each height. Every uncountable set `D` of nodes has uncountably
many pairwise incomparable nodes with uncountably many extensions in `D`: a node of successor
height is labelled with its last value `n` and the number of times that it takes the value `n`, and
comparable nodes of different height have different labels.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Order

namespace TopologyByExample.OpenProblems.Resolved.AronszajnNodes

open OmegaOne

/-- Restrict a function to the ordinals below `a`, with the value `0` elsewhere. -/
@[expose] noncomputable def cut (f : OmegaOne → ℕ) (a : OmegaOne) (i : OmegaOne) : ℕ :=
  if i < a then f i else 0

/-- The nodes of the tree. -/
@[expose] def Node : Type :=
  {f : OmegaOne → ℕ // ∃ a b, a ≤ b ∧ f = cut (fun i => coherentSeq b i + 1) a}

noncomputable instance : LinearOrder Node :=
  LinearOrder.lift' (fun t : Node => toLex t.val) fun _ _ h => Subtype.ext (toLex.injective h)

/-- The order of nodes is the order of the first difference. -/
theorem lt_iff {s t : Node} : s < t ↔ ∃ i, (∀ j < i, s.val j = t.val j) ∧ s.val i < t.val i :=
  Iff.rfl

/-- The height of a node. -/
noncomputable def ht (t : Node) : OmegaOne := t.property.choose

theorem val_ne_zero {t : Node} {i : OmegaOne} : t.val i ≠ 0 ↔ i < ht t := by
  obtain ⟨b, -, h⟩ := t.property.choose_spec
  rw [h]
  change cut _ (ht t) i ≠ 0 ↔ _
  unfold cut
  split_ifs with h1 <;> simp [h1]

theorem val_eq_zero {t : Node} {i : OmegaOne} (h : ht t ≤ i) : t.val i = 0 :=
  not_not.mp (val_ne_zero.not.mpr h.not_gt)

/-- There are nodes of all heights. -/
theorem exists_ht (a : OmegaOne) : ∃ t, ht t = a := by
  let t : Node := ⟨cut (fun i => coherentSeq a i + 1) a, a, a, le_rfl, rfl⟩
  refine ⟨t, eq_of_forall_lt_iff fun i => val_ne_zero.symm.trans ?_⟩
  have h : t.val i = if i < a then coherentSeq a i + 1 else 0 := rfl
  rw [h]
  split_ifs with h1 <;> simp [h1]

/-- The restriction of a node. -/
@[expose] noncomputable def restrict (t : Node) (a : OmegaOne) : Node := ⟨cut t.val a, by
  obtain ⟨c, b, hcb, h⟩ := t.property
  refine ⟨min a c, b, (min_le_right _ _).trans hcb, ?_⟩
  funext i
  rw [h]
  unfold cut
  by_cases h1 : i < a <;> by_cases h2 : i < c <;> simp [h1, h2]⟩

theorem restrict_val (t : Node) (a i : OmegaOne) :
    (restrict t a).val i = if i < a then t.val i else 0 := rfl

theorem restrict_val_of_lt (t : Node) {a i : OmegaOne} (h : i < a) :
    (restrict t a).val i = t.val i := ite_eq_left h

theorem ht_restrict (t : Node) {a : OmegaOne} (h : a ≤ ht t) : ht (restrict t a) = a := by
  refine eq_of_forall_lt_iff fun i => ?_
  rw [← val_ne_zero, restrict_val]
  split_ifs with h1
  · simp [h1, val_ne_zero.mpr (h1.trans_le h)]
  · simp [h1]

/-- Nodes are equal if they agree below a bound for both heights. -/
theorem node_ext {s t : Node} {a : OmegaOne} (hs : ht s ≤ a) (ht' : ht t ≤ a)
    (h : ∀ i < a, s.val i = t.val i) : s = t := by
  refine Subtype.ext (funext fun i => ?_)
  rcases lt_or_ge i a with h1 | h1
  · exact h i h1
  · rw [val_eq_zero (hs.trans h1), val_eq_zero (ht'.trans h1)]

/-- The node `t` extends the node `s`. -/
@[expose] def Extends (t s : Node) : Prop := ∀ i < ht s, t.val i = s.val i

theorem Extends.ht_le {s t : Node} (h : Extends t s) : ht s ≤ ht t := by
  by_contra! h1
  exact val_ne_zero.mpr h1 (by rw [← h _ h1, val_eq_zero le_rfl])

theorem Extends.trans {r s t : Node} (h : Extends t s) (h' : Extends s r) : Extends t r :=
  fun i hi => (h i (hi.trans_le h'.ht_le)).trans (h' i hi)

theorem extends_refl (t : Node) : Extends t t := fun _ _ => rfl

theorem extends_restrict (t : Node) (a : OmegaOne) : Extends t (restrict t a) := by
  intro i hi
  rw [← val_ne_zero, restrict_val] at hi
  rw [restrict_val]
  split_ifs at hi ⊢ with h1
  · rfl
  · exact absurd rfl hi

theorem extends_iff_restrict {s t : Node} (h : ht s ≤ ht t) :
    Extends t s ↔ restrict t (ht s) = s := by
  constructor
  · intro h1
    refine node_ext (ht_restrict t h).le le_rfl fun i hi => ?_
    rw [restrict_val_of_lt t hi, h1 i hi]
  · intro h1
    have := extends_restrict t (ht s)
    rwa [h1] at this

/-- Two restrictions of the same node are comparable. -/
theorem comparable {r s t : Node} (hr : Extends t r) (hs : Extends t s) :
    Extends r s ∨ Extends s r := by
  rcases le_total (ht s) (ht r) with h | h
  · exact Or.inl fun i hi => (hr i (hi.trans_le h)).symm.trans (hs i hi)
  · exact Or.inr fun i hi => (hs i (hi.trans_le h)).symm.trans (hr i hi)

/-- The extensions of a node form an interval. -/
theorem extends_of_between {s a b c : Node} (ha : Extends a s) (hc : Extends c s) (hab : a ≤ b)
    (hbc : b ≤ c) : Extends b s := by
  rcases hab.eq_or_lt with rfl | hab
  · exact ha
  rcases hbc.eq_or_lt with rfl | hbc
  · exact hc
  obtain ⟨i, hi, hi'⟩ := lt_iff.mp hab
  obtain ⟨j, hj, hj'⟩ := lt_iff.mp hbc
  intro k hk
  by_contra hne
  have h1 : i ≤ k := by
    by_contra! h
    exact hne ((hi k h).symm.trans (ha k hk))
  have h2 : j ≤ k := by
    by_contra! h
    exact hne ((hj k h).trans (hc k hk))
  rcases lt_trichotomy i j with h | h | h
  · have h3 := ha i (h1.trans_lt hk)
    have h4 := hc i (h1.trans_lt hk)
    rw [hj i h, h4, ← h3] at hi'
    exact lt_irrefl _ hi'
  · subst h
    have h3 := ha i (h1.trans_lt hk)
    have h4 := hc i (h1.trans_lt hk)
    rw [h4, ← h3] at hj'
    exact lt_irrefl _ (hi'.trans hj')
  · have h3 := ha j (h2.trans_lt hk)
    have h4 := hc j (h2.trans_lt hk)
    rw [← hi j h, h3, h4] at hj'
    exact lt_irrefl _ hj'

/-- If a node precedes another node that does not extend it, then its extensions precede the
extensions of the other node. -/
theorem lt_of_not_extends {s t d e : Node} (hst : s < t) (h : ¬ Extends t s) (hd : Extends d s)
    (he : Extends e t) : d < e := by
  obtain ⟨i, hi, hi'⟩ := lt_iff.mp hst
  have h1 : i < ht s := by
    by_contra! h1
    exact h fun j hj => (hi j (hj.trans_le h1)).symm
  have h2 : i < ht t := val_ne_zero.mp (Nat.ne_zero_of_lt hi')
  refine lt_iff.mpr ⟨i, fun j hj => ?_, ?_⟩
  · rw [hd j (hj.trans h1), he j (hj.trans h2), hi j hj]
  · rwa [hd i h1, he i h2]

/-- There are countably many nodes of each height. -/
theorem countable_level (a : OmegaOne) : {t : Node | ht t = a}.Countable := by
  let g (t : Node) (i : Iio a) : ℕ := t.val i
  refine MapsTo.countable_of_injOn (f := g) (t := range (WindowCone.initial a)) ?_ ?_
    (WindowCone.initial_countable a)
  · intro t h
    obtain ⟨b, hb, hb'⟩ := t.property.choose_spec
    have h : ht t = a := h
    have hb : ht t ≤ b := hb
    have hb' : t.val = cut (fun i => coherentSeq b i + 1) (ht t) := hb'
    refine ⟨b, funext fun i => ?_⟩
    have h1 : i.val < a := i.property
    have h2 : i.val < b := h1.trans_le (h ▸ hb)
    change (if i.val < b then coherentSeq b i + 1 else 0) = t.val i.val
    rw [hb', h, ite_eq_left h2]
    exact (ite_eq_left h1).symm
  · intro s hs t ht' h
    exact node_ext (le_of_eq hs) (le_of_eq ht') fun i hi => congrFun h ⟨i, hi⟩

/-- There are countably many nodes of height at most `a`. -/
theorem countable_le (a : OmegaOne) : {t : Node | ht t ≤ a}.Countable := by
  refine ((countable_Iic a).biUnion fun b _ => countable_level b).mono fun t h => ?_
  exact mem_biUnion (show ht t ∈ Iic a from h) rfl

/-- A node takes each value finitely often. -/
theorem finite_fibre (t : Node) (n : ℕ) : {i | i < ht t ∧ t.val i = n}.Finite := by
  obtain ⟨b, hb, h⟩ := t.property.choose_spec
  have hb : ht t ≤ b := hb
  have h : t.val = cut (fun i => coherentSeq b i + 1) (ht t) := h
  refine (finite_coherentSeq_le b n).subset fun i hi => ⟨hi.1.trans_le hb, ?_⟩
  have h1 := hi.2
  rw [h] at h1
  have h2 : cut (fun i => coherentSeq b i + 1) (ht t) i = _ := ite_eq_left hi.1
  rw [h2] at h1
  lia

/-- Uncountably many extensions of members of a set of nodes. -/
@[expose] def Large (D : Set Node) (t : Node) : Prop := ¬ {d ∈ D | Extends d t}.Countable

theorem exists_large {D : Set Node} (hD : ¬ D.Countable) (a : OmegaOne) :
    ∃ t, ht t = a ∧ Large D t := by
  by_contra! h
  refine hD ((((countable_level a).biUnion fun t ht' => not_not.mp (h t ht')).union
    (countable_le a)).mono fun d hd => ?_)
  rcases le_total a (ht d) with h1 | h1
  · exact Or.inl (mem_biUnion (show restrict d a ∈ {t | ht t = a} from ht_restrict d h1)
      ⟨hd, extends_restrict d a⟩)
  · exact Or.inr h1

/-- An uncountable set of nodes has uncountably many pairwise incomparable nodes with uncountably
many extensions in the set. -/
theorem exists_antichain {D : Set Node} (hD : ¬ D.Countable) :
    ∃ W : Set Node, ¬ W.Countable ∧ (∀ t ∈ W, Large D t) ∧
      ∀ s ∈ W, ∀ t ∈ W, Extends s t → s = t := by
  classical
  choose t ht' hlarge using fun a : OmegaOne => exists_large hD (succ a)
  have ha (a : OmegaOne) : a < ht (t a) := by
    rw [ht' a]
    exact lt_succ a
  let key (a : OmegaOne) : ℕ × ℕ :=
    ((t a).val a, {i | i < ht (t a) ∧ (t a).val i = (t a).val a}.ncard)
  obtain ⟨k, hk⟩ : ∃ k, ¬ (key ⁻¹' {k}).Countable := by
    by_contra! h
    refine not_countable_univ (α := OmegaOne) ((countable_iUnion h).mono fun a _ => ?_)
    exact mem_iUnion.mpr ⟨key a, rfl⟩
  have hinj : Function.Injective t := fun a b h => by
    have := congrArg ht h
    rw [ht', ht'] at this
    exact succ_injective this
  refine ⟨t '' (key ⁻¹' {k}), fun h => hk (countable_of_injective_of_countable_image hinj.injOn h),
    ?_, ?_⟩
  · rintro _ ⟨a, -, rfl⟩
    exact hlarge a
  · rintro _ ⟨a, hak, rfl⟩ _ ⟨b, hbk, rfl⟩ h
    by_contra hne
    have h1 : b < a := by
      refine lt_of_le_of_ne ?_ fun h2 => hne (by rw [h2])
      have := h.ht_le
      rwa [ht', ht', succ_le_succ_iff] at this
    have hkey : key a = key b := (show key a = k from hak).trans (show key b = k from hbk).symm
    have h2 : (t a).val a = (t b).val b := congrArg Prod.fst hkey
    have h3 := congrArg Prod.snd hkey
    refine (Set.ncard_lt_ncard ?_ (finite_fibre (t a) ((t a).val a))).ne h3.symm
    refine ⟨fun i hi => ⟨hi.1.trans_le h.ht_le, ?_⟩, fun h4 => ?_⟩
    · rw [h i hi.1, hi.2, h2]
    · have h5 := (h4 ⟨ha a, rfl⟩).1
      rw [ht', lt_succ_iff] at h5
      exact h5.not_gt h1

/-- A set of pairwise comparable nodes is countable. -/
theorem countable_of_chain {D : Set Node} (h : ∀ s ∈ D, ∀ t ∈ D, Extends s t ∨ Extends t s) :
    D.Countable := by
  by_contra hD
  obtain ⟨W, hW, hl, ha⟩ := exists_antichain hD
  have h1 : ¬ W.Subsingleton := fun h => hW h.countable
  obtain ⟨s, hs, t, ht', hne⟩ := not_subsingleton_iff.mp h1
  have hn (s : Node) (hs : s ∈ W) : ∃ d ∈ D, Extends d s := by
    by_contra! h
    refine hl s hs (countable_empty.mono fun d hd => ?_)
    exact h d hd.1 hd.2
  obtain ⟨d, hd, hds⟩ := hn s hs
  obtain ⟨e, he, het⟩ := hn t ht'
  have h2 : Extends s t ∨ Extends t s := by
    rcases h d hd e he with h2 | h2
    · exact comparable hds (h2.trans het)
    · exact comparable (h2.trans hds) het
  rcases h2 with h2 | h2
  · exact hne (ha s hs t ht' h2)
  · exact hne (ha t ht' s hs h2).symm

end TopologyByExample.OpenProblems.Resolved.AronszajnNodes
