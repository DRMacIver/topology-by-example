/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Definable
public import TopologyByExample.Forcing.FilterMiller.Skeleton

/-!
# Conditions with good families

A condition is a good set `Z` of finite sets with a set `S` of nodes, having a stem, such that for
each node almost all members of `Z` contain a step to another node. In the order it is enough that
almost all members of the smaller family contain members of the larger one.

The nodes of a condition can be sorted by their parts below a number `w`. If these parts are nodes,
then the condition consists of finitely many conditions, one for each node below `w`, and each of
them can be replaced by an extension with the same stem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.FiniteNorm

open FilterMiller

/-- The pair `p` is a condition with stem `o`. -/
structure FCond (p : Pre) (o : Finset ℕ) : Prop where
  good : Good p.Z
  stem : o ∈ p.S
  ext : ∀ s ∈ p.S, Ext o s
  step : ∀ s ∈ p.S, ∃ b, ∀ z ∈ p.Z, (∀ a ∈ z, b ≤ a) → ∃ x ⊆ z, x.Nonempty ∧ Below s x ∧ s ∪ x ∈ p.S

/-- The order of the forcing. -/
structure FLe (q p : Pre) : Prop where
  refine : ∃ b, ∀ z ∈ q.Z, (∀ a ∈ z, b ≤ a) → ∃ y ∈ p.Z, y ⊆ z
  sub : q.S ⊆ p.S

variable {p q r C : Pre} {o s t u x z : Finset ℕ} {w v : ℕ}

/-- The order is reflexive. -/
theorem FLe.refl (p : Pre) : FLe p p := ⟨⟨0, fun z hz _ ↦ ⟨z, hz, subset_rfl⟩⟩, subset_rfl⟩

/-- The order is transitive. -/
theorem FLe.trans (h : FLe p q) (h' : FLe q r) : FLe p r := by
  obtain ⟨b, hb⟩ := h.refine
  obtain ⟨c, hc⟩ := h'.refine
  refine ⟨⟨max b c, fun z hz hge ↦ ?_⟩, h.sub.trans h'.sub⟩
  obtain ⟨y, hy, hyz⟩ := hb z hz fun a ha ↦ (le_max_left _ _).trans (hge a ha)
  obtain ⟨x, hx, hxy⟩ := hc y hy fun a ha ↦ (le_max_right _ _).trans (hge a (hyz ha))
  exact ⟨x, hx, hxy.trans hyz⟩

/-- The members of the good family of a condition are nonempty. -/
theorem FCond.nonempty (h : FCond p o) : ∀ z ∈ p.Z, z.Nonempty := fun z hz ↦ by
  by_contra h0
  obtain rfl := Finset.not_nonempty_iff_eq_empty.mp h0
  obtain ⟨b, hb⟩ := h.step o h.stem
  obtain ⟨x, hx, hx0, -⟩ := hb ∅ hz fun _ h ↦ absurd h (Finset.notMem_empty _)
  exact hx0.ne_empty (Finset.subset_empty.mp hx)

/-- A condition has only one stem. -/
theorem FCond.stem_unique (h : FCond p o) (h' : FCond p u) : o = u :=
  (h.ext _ h'.stem).antisymm (h'.ext _ h.stem)

/-- The members of a good set above a finite set form a good set. -/
theorem Good.above {Z : Set (Finset ℕ)} (h : Good Z) (s : Finset ℕ) : Good {z ∈ Z | Below s z} := by
  obtain ⟨m, hm⟩ := exists_bound s
  exact (h.tail m).mono fun z hz ↦ ⟨hz.1, below_of_forall_ge hm hz.2⟩

/-- The part of a condition above a node is a condition. -/
theorem FCond.above (h : FCond p o) (hs : s ∈ p.S) : FCond (above s p) s where
  good := h.good.above s
  stem := ⟨hs, .refl s⟩
  ext _ ht := ht.2
  step t ht := by
    obtain ⟨b, hb⟩ := h.step t ht.1
    refine ⟨b, fun z hz hge ↦ ?_⟩
    obtain ⟨x, hx, h0, htx, hS⟩ := hb z hz.1 hge
    exact ⟨x, hx, h0, htx, hS, ht.2.trans htx.ext⟩

/-- The part above a node is below the pair. -/
theorem above_fle (s : Finset ℕ) (p : Pre) : FLe (above s p) p :=
  ⟨⟨0, fun z hz _ ↦ ⟨z, hz.1, subset_rfl⟩⟩, fun _ h ↦ h.1⟩

/-- Taking the part above a node preserves the order. -/
theorem FLe.above (h : FLe q p) (s : Finset ℕ) : FLe (above s q) (above s p) := by
  obtain ⟨b, hb⟩ := h.refine
  refine ⟨⟨b, fun z hz hge ↦ ?_⟩, fun t ht ↦ ⟨h.sub ht.1, ht.2⟩⟩
  obtain ⟨y, hy, hyz⟩ := hb z hz.1 hge
  exact ⟨y, ⟨hy, hz.2.mono hyz⟩, hyz⟩

/-- A condition with stem `s` below a pair is below the part of the pair above `s`. -/
theorem FCond.le_above (h : FCond q s) (hq : FLe q p) : FLe q (FilterMiller.above s p) := by
  obtain ⟨b, hb⟩ := hq.refine
  obtain ⟨m, hm⟩ := exists_bound s
  refine ⟨⟨max b m, fun z hz hge ↦ ?_⟩, fun t ht ↦ ⟨hq.sub ht, h.ext t ht⟩⟩
  obtain ⟨y, hy, hyz⟩ := hb z hz fun a ha ↦ (le_max_left _ _).trans (hge a ha)
  exact ⟨y, ⟨hy, below_of_forall_ge hm fun a ha ↦ (le_max_right _ _).trans (hge a (hyz ha))⟩, hyz⟩

/-- Every condition has nodes above a given one reaching beyond any bound. -/
theorem FCond.exists_longer (h : FCond p o) (hs : s ∈ p.S) (w : ℕ) :
    ∃ t ∈ p.S, Ext s t ∧ ∃ a ∈ t, w ≤ a := by
  obtain ⟨b, hb⟩ := h.step s hs
  obtain ⟨b', hb', N, hN, hN', hn⟩ := h.good 0 (max b w)
  obtain ⟨z, hz⟩ := hn.nonempty
  have hge := (hN' z hz).2
  obtain ⟨x, hx, ⟨a, ha⟩, hsx, hS⟩ := hb z (hN z hz) fun a ha ↦
    ((le_max_left _ _).trans hb').trans (hge a ha)
  exact ⟨_, hS, hsx.ext, a, Finset.mem_union_right _ ha,
    ((le_max_right _ _).trans hb').trans (hge a (hx ha))⟩

/-! ### The parts below a number -/

/-- The elements of a finite set below `w`. -/
def low (w : ℕ) (u : Finset ℕ) : Finset ℕ := u.filter (· < w)

/-- Membership in the part below a number. -/
@[simp] theorem mem_low {a : ℕ} : a ∈ low w u ↔ a ∈ u ∧ a < w := Finset.mem_filter

/-- The part below a number is an initial segment. -/
theorem low_ext (w : ℕ) (u : Finset ℕ) : Ext (low w u) u :=
  ⟨Finset.filter_subset _ _, fun _ hb hb' _ ha ↦
    (mem_low.mp ha).2.trans_le (not_lt.mp fun h ↦ hb' (mem_low.mpr ⟨hb, h⟩))⟩

/-- Sets below `w` are not changed. -/
theorem low_eq (h : ∀ a ∈ u, a < w) : low w u = u := Finset.filter_true_of_mem h

/-- The elements of the part below `w` are smaller than `w`. -/
theorem lt_of_mem_low {a : ℕ} (h : a ∈ low w u) : a < w := (mem_low.mp h).2

/-- Taking the parts below two numbers. -/
theorem low_low (h : w ≤ v) (u : Finset ℕ) : low w (low v u) = low w u := by
  ext a
  simp only [mem_low]
  exact ⟨fun h' ↦ ⟨h'.1.1, h'.2⟩, fun h' ↦ ⟨⟨h'.1, h'.2.trans_le h⟩, h'.2⟩⟩

/-- Adding elements beyond `w` does not change the part below `w`. -/
theorem low_union (h : ∀ a ∈ x, w ≤ a) (u : Finset ℕ) : low w (u ∪ x) = low w u := by
  ext a
  simp only [mem_low, Finset.mem_union]
  exact ⟨fun h' ↦ ⟨h'.1.resolve_right fun hx ↦ absurd (h a hx) (not_le.mpr h'.2), h'.2⟩,
    fun h' ↦ ⟨.inl h'.1, h'.2⟩⟩

/-- An end extension of a set reaching beyond `w` has the same part below `w`. -/
theorem low_of_ext {a : ℕ} (h : Ext u z) (ha : a ∈ u) (hw : w ≤ a) : low w z = low w u := by
  ext b
  simp only [mem_low]
  refine ⟨fun ⟨hb, hbw⟩ ↦ ⟨by_contra fun hbu ↦ ?_, hbw⟩, fun ⟨hb, hbw⟩ ↦ ⟨h.1 hb, hbw⟩⟩
  have := h.2 b hb hbu a ha
  omega

/-- A set which differs from its part below `w` has an element beyond `w`. -/
theorem exists_ge_of_ne (h : low w u ≠ u) : ∃ a ∈ u, w ≤ a := by
  by_contra! h'
  exact h (low_eq h')

/-- The nodes with the part `t` below `w`, and the members of the family beyond `w`. -/
def part (t : Finset ℕ) (w : ℕ) (p : Pre) : Pre :=
  ⟨{z ∈ p.Z | ∀ a ∈ z, w ≤ a}, {u ∈ p.S | low w u = t}⟩

/-- The part of a condition for a node below `w` is a condition. -/
theorem FCond.part (h : FCond p o) (ht : t ∈ p.S) (hw : ∀ a ∈ t, a < w) :
    FCond (part t w p) t where
  good := h.good.tail w
  stem := ⟨ht, low_eq hw⟩
  ext u hu := hu.2 ▸ low_ext w u
  step u hu := by
    obtain ⟨b, hb⟩ := h.step u hu.1
    refine ⟨b, fun z hz hge ↦ ?_⟩
    obtain ⟨x, hx, h0, hux, hS⟩ := hb z hz.1 hge
    exact ⟨x, hx, h0, hux, hS, (low_union (fun a ha ↦ hz.2 a (hx ha)) u).trans hu.2⟩

/-- The parts of a pair are below the pair. -/
theorem part_fle (t : Finset ℕ) (w : ℕ) (p : Pre) : FLe (part t w p) p :=
  ⟨⟨0, fun z hz _ ↦ ⟨z, hz.1, subset_rfl⟩⟩, fun _ h ↦ h.1⟩

/-- Taking parts preserves the order. -/
theorem FLe.part (h : FLe q p) (t : Finset ℕ) (w : ℕ) : FLe (part t w q) (part t w p) := by
  obtain ⟨b, hb⟩ := h.refine
  refine ⟨⟨b, fun z hz hge ↦ ?_⟩, fun u hu ↦ ⟨h.sub hu.1, hu.2⟩⟩
  obtain ⟨y, hy, hyz⟩ := hb z hz.1 hge
  exact ⟨y, ⟨hy, fun a ha ↦ hz.2 a (hyz ha)⟩, hyz⟩

/-- The parts for larger numbers are smaller. -/
theorem part_anti (hw : ∀ a ∈ t, a < w) (h : w ≤ v) (p : Pre) : FLe (part t v p) (part t w p) :=
  ⟨⟨0, fun z hz _ ↦ ⟨z, ⟨hz.1, fun a ha ↦ h.trans (hz.2 a ha)⟩, subset_rfl⟩⟩, fun u hu ↦
    ⟨hu.1, by rw [← low_low h, hu.2, low_eq hw]⟩⟩

/-- Above a node reaching beyond `w`, a pair is below its part. -/
theorem above_le_part {a : ℕ} (ha : a ∈ u) (hw : w ≤ a) (p : Pre) :
    FLe (above u p) (above u (part (low w u) w p)) :=
  ⟨⟨w, fun z hz hge ↦ ⟨z, ⟨⟨hz.1, hge⟩, hz.2⟩, subset_rfl⟩⟩, fun _ ht ↦
    ⟨⟨ht.1, low_of_ext ht.2 ha hw⟩, ht.2⟩⟩

/-! ### Restriction to some of the nodes below a number -/

/-- The nodes whose part below `w` is in `T`. -/
def restrict (T : Finset (Finset ℕ)) (w : ℕ) (p : Pre) : Pre := ⟨p.Z, {u ∈ p.S | low w u ∈ T}⟩

/-- The restriction to nodes below `w`, including the stem, is a condition. -/
theorem FCond.restrict {T : Finset (Finset ℕ)} (h : FCond p o) (ho : ∀ a ∈ o, a < w) (hT : o ∈ T) :
    FCond (restrict T w p) o where
  good := h.good
  stem := ⟨h.stem, by rwa [low_eq ho]⟩
  ext u hu := h.ext u hu.1
  step u hu := by
    obtain ⟨b, hb⟩ := h.step u hu.1
    refine ⟨max b w, fun z hz hge ↦ ?_⟩
    obtain ⟨x, hx, h0, hux, hS⟩ := hb z hz fun a ha ↦ (le_max_left _ _).trans (hge a ha)
    refine ⟨x, hx, h0, hux, hS, ?_⟩
    rw [low_union fun a ha ↦ (le_max_right _ _).trans (hge a (hx ha))]
    exact hu.2

/-- Restrictions are below the pair. -/
theorem restrict_fle (T : Finset (Finset ℕ)) (w : ℕ) (p : Pre) : FLe (restrict T w p) p :=
  ⟨⟨0, fun z hz _ ↦ ⟨z, hz, subset_rfl⟩⟩, fun _ h ↦ h.1⟩

/-- The parts below `w` of all nodes are nodes. -/
def Tidy (w : ℕ) (p : Pre) : Prop := ∀ u ∈ p.S, low w u ∈ p.S

/-- The restriction to a set of nodes is tidy. -/
theorem tidy_restrict {T : Finset (Finset ℕ)} (hT : ∀ t ∈ T, t ∈ p.S) : Tidy w (restrict T w p) :=
  fun u hu ↦ ⟨hT _ hu.2, by rw [low_low le_rfl]; exact hu.2⟩

/-- Remove the members of the family which are not beyond `b`. -/
def trim (b : ℕ) (p : Pre) : Pre := ⟨{z ∈ p.Z | ∀ a ∈ z, b ≤ a}, p.S⟩

/-- Trimming gives a condition with the same stem. -/
theorem FCond.trim (h : FCond p o) (b : ℕ) : FCond (trim b p) o where
  good := h.good.tail b
  stem := h.stem
  ext := h.ext
  step u hu := (h.step u hu).imp fun _ hc z hz ↦ hc z hz.1

/-- Trimming gives a pair below the given one. -/
theorem trim_fle (b : ℕ) (p : Pre) : FLe (trim b p) p :=
  ⟨⟨0, fun z hz _ ↦ ⟨z, hz.1, subset_rfl⟩⟩, subset_rfl⟩

/-- After trimming, all members contain members of the larger family. -/
theorem FLe.exists_trim (h : FLe q p) : ∃ b, ∀ z ∈ (FiniteNorm.trim b q).Z, ∃ y ∈ p.Z, y ⊆ z :=
  h.refine.imp fun _ hb z hz ↦ hb z hz.1 hz.2

/-! ### Replacing one part -/

/-- Replace the part at the node `t` by `C`. -/
def glue (t : Finset ℕ) (w : ℕ) (p C : Pre) : Pre := ⟨C.Z, {u ∈ p.S | low w u ≠ t} ∪ C.S⟩

/-- The replaced part is below the extension. -/
theorem part_glue : FLe (part t w (glue t w p C)) C :=
  ⟨⟨0, fun z hz _ ↦ ⟨z, hz.1, subset_rfl⟩⟩, fun _ h ↦ h.1.resolve_left fun h' ↦ h'.2 h.2⟩

section Glue

variable (hle : FLe C (FiniteNorm.part t w p))
include hle

/-- Replacing a part by an extension with the same stem gives an extension. -/
theorem glue_fle : FLe (glue t w p C) p :=
  ⟨(hle.trans (part_fle t w p)).refine, Set.union_subset (fun _ h ↦ h.1) fun _ h ↦ (hle.sub h).1⟩

variable (hC : FCond C t)
include hC

/-- Replacing a part by an extension with the same stem gives a condition. -/
theorem FCond.glue (h : FCond p o) (ho : ∀ a ∈ o, a < w) : FCond (glue t w p C) o where
  good := hC.good
  stem := by
    by_cases hot : o = t
    exacts [.inr (hot ▸ hC.stem), .inl ⟨h.stem, by rwa [low_eq ho]⟩]
  ext u hu := h.ext u ((glue_fle hle).sub hu)
  step u hu := by
    rcases hu with hu | hu
    · obtain ⟨b, hb⟩ := h.step u hu.1
      obtain ⟨c, hc⟩ := (hle.trans (part_fle _ _ _)).refine
      refine ⟨max b (max c w), fun z hz hge ↦ ?_⟩
      simp only [max_le_iff] at hge
      obtain ⟨y, hy, hyz⟩ := hc z hz fun a ha ↦ (hge a ha).2.1
      obtain ⟨x, hx, h0, hux, hS⟩ := hb y hy fun a ha ↦ (hge a (hyz ha)).1
      refine ⟨x, hx.trans hyz, h0, hux, .inl ⟨hS, ?_⟩⟩
      rw [low_union fun a ha ↦ (hge a (hyz (hx ha))).2.2]
      exact hu.2
    · obtain ⟨b, hb⟩ := hC.step u hu
      exact ⟨b, fun z hz hge ↦ (hb z hz hge).imp fun x hx ↦
        ⟨hx.1, hx.2.1, hx.2.2.1, .inr hx.2.2.2⟩⟩

/-- Replacing a part does not change the nodes below `w`. -/
theorem mem_glue (hs : ∀ a ∈ s, a < w) : s ∈ (FiniteNorm.glue t w p C).S ↔ s ∈ p.S := by
  refine ⟨fun h ↦ (glue_fle hle).sub h, fun h ↦ ?_⟩
  by_cases hst : s = t
  exacts [.inr (hst ▸ hC.stem), .inl ⟨h, by rwa [low_eq hs]⟩]

/-- Replacing a part keeps the pair tidy. -/
theorem Tidy.glue (h : Tidy w p) : Tidy w (FiniteNorm.glue t w p C) := fun u hu ↦
  (mem_glue hle hC fun _ ↦ lt_of_mem_low).mpr (h u ((glue_fle hle).sub hu))

end Glue

/-- A class of pairs which is closed under the operations on parts. -/
structure OpClosed (K : Pre → Prop) : Prop where
  part : ∀ p t w, K p → K (part t w p)
  glue : ∀ p t w C, K p → K C → K (glue t w p C)
  restrict : ∀ p T w, K p → K (restrict T w p)
  trim : ∀ p b, K p → K (trim b p)

/-- **Treating all nodes below a number.** Suppose that every condition of a class has an extension
in the class which has the same stem and a property inherited by such extensions. Then a tidy
condition in the class has an extension with the same stem and the same nodes below `w`, all of
whose parts have the property. -/
theorem exists_treat {K : Pre → Prop} {D : Finset ℕ → Pre → Prop}
    (hcl : OpClosed K)
    (hopen : ∀ t C C', K C → K C' → FCond C t → FCond C' t → FLe C' C → D t C → D t C')
    (hdense : ∀ t C, K C → FCond C t → ∃ C', K C' ∧ FCond C' t ∧ FLe C' C ∧ D t C')
    (hK : K p) (h : FCond p o) (ho : ∀ a ∈ o, a < w) (ht : Tidy w p) :
    ∃ q, K q ∧ FCond q o ∧ FLe q p ∧ Tidy w q ∧ (∀ s, (∀ a ∈ s, a < w) → (s ∈ q.S ↔ s ∈ p.S)) ∧
      ∀ t ∈ q.S, (∀ a ∈ t, a < w) → D t (part t w q) := by
  classical
  have key (T : Finset (Finset ℕ)) : ∃ q, K q ∧ FCond q o ∧ FLe q p ∧ Tidy w q ∧
      (∀ s, (∀ a ∈ s, a < w) → (s ∈ q.S ↔ s ∈ p.S)) ∧
      ∀ t ∈ T, t ∈ q.S → (∀ a ∈ t, a < w) → D t (part t w q) := by
    induction T using Finset.induction_on with
    | empty => exact ⟨p, hK, h, .refl p, ht, fun _ _ ↦ .rfl, by simp⟩
    | insert t T _ ih =>
      obtain ⟨q, hqK, hq, hqp, hqt, hqs, hD⟩ := ih
      by_cases htq : t ∈ q.S ∧ ∀ a ∈ t, a < w
      · obtain ⟨C, hCK, hC, hle, hCD⟩ := hdense t _ (hcl.part q t w hqK) (hq.part htq.1 htq.2)
        have hs (s) (hs : ∀ a ∈ s, a < w) : s ∈ (glue t w q C).S ↔ s ∈ q.S := mem_glue hle hC hs
        have hgK := hcl.glue q t w C hqK hCK
        refine ⟨_, hgK, FCond.glue hle hC hq ho, (glue_fle hle).trans hqp,
          hqt.glue hle hC, fun s hsw ↦ (hs s hsw).trans (hqs s hsw), fun s hsT hsq hsw ↦ ?_⟩
        have hs' := (hs s hsw).mp hsq
        have hc := (FCond.glue hle hC hq ho).part hsq hsw
        by_cases hst : s = t
        · subst hst
          exact hopen s _ _ hCK (hcl.part _ _ _ hgK) hC hc part_glue hCD
        · exact hopen s _ _ (hcl.part _ _ _ hqK) (hcl.part _ _ _ hgK) (hq.part hs' hsw) hc
            ((glue_fle hle).part s w)
            (hD s ((Finset.mem_insert.mp hsT).resolve_left hst) hs' hsw)
      · refine ⟨q, hqK, hq, hqp, hqt, hqs, fun s hsT hsq hsw ↦ ?_⟩
        rcases Finset.mem_insert.mp hsT with rfl | hsT
        exacts [(htq ⟨hsq, hsw⟩).elim, hD s hsT hsq hsw]
  obtain ⟨q, h1, h2, h3, h4, h5, h6⟩ := key (Finset.range w).powerset
  exact ⟨q, h1, h2, h3, h4, h5, fun t ht hw ↦ h6 t (Finset.mem_powerset.mpr fun a ha ↦
    Finset.mem_range.mpr (hw a ha)) ht hw⟩

end TopologyByExample.Forcing.FiniteNorm
