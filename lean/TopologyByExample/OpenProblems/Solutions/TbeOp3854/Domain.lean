/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3854.Defs
public import Mathlib.Topology.Separation.Hausdorff

/-!
# The domain of compact subsets

The domain of nonempty sets that are compact or the whole space, ordered by reverse inclusion,
over a Hausdorff space. Directed suprema and bounded suprema are intersections, so the domain is a
bounded-complete dcpo; the maximal elements are the singletons; open elements are compact elements,
and, under a separation hypothesis on compact sets, compact elements are open and the domain is
algebraic.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3854

variable (X : Type*) [TopologicalSpace X]

/-- Nonempty subsets that are compact or the whole space, ordered by reverse inclusion. -/
def Dom : Type _ := {K : Set X // K.Nonempty ∧ (IsCompact K ∨ K = univ)}

variable {X}

instance : PartialOrder (Dom X) where
  le a b := b.val ⊆ a.val
  le_refl _ := subset_rfl
  le_trans _ _ _ h₁ h₂ := h₂.trans h₁
  le_antisymm _ _ h₁ h₂ := Subtype.ext (h₂.antisymm h₁)

/-- The order is reverse inclusion. -/
theorem le_iff {a b : Dom X} : a ≤ b ↔ b.val ⊆ a.val := Iff.rfl

/-- The singleton `{x}` as an element of the domain. -/
def single (x : X) : Dom X := ⟨{x}, singleton_nonempty x, Or.inl isCompact_singleton⟩

/-- A nonempty compact set as an element of the domain. -/
def ofCompact (K : Set X) (hne : K.Nonempty) (hK : IsCompact K) : Dom X := ⟨K, hne, Or.inl hK⟩


/-- The intersection of the members of a family of elements of the domain. -/
def inter (S : Set (Dom X)) : Set X := ⋂ a ∈ S, a.val

/-- Membership in the intersection of a family. -/
theorem mem_inter {S : Set (Dom X)} {x : X} : x ∈ inter S ↔ ∀ a ∈ S, x ∈ a.val := mem_iInter₂

/-- If the intersection of `S` is the underlying set of `s`, then `s` is the supremum of `S`. -/
theorem hasSup_of_val_eq {S : Set (Dom X)} {s : Dom X} (h : s.val = inter S) : HasSup S s :=
  ⟨fun a ha _ hx => mem_inter.1 (h ▸ hx) a ha,
   fun _ hu _ hx => h ▸ mem_inter.2 fun a ha => hu a ha hx⟩

/-- Suprema are unique. -/
theorem HasSup.unique {S : Set (Dom X)} {s t : Dom X} (hs : HasSup S s) (ht : HasSup S t) :
    s = t :=
  le_antisymm (hs.2 t ht.1) (ht.2 s hs.1)

/-- The maximal elements are the subsingletons, that is, the singletons. -/
theorem mem_maxD_iff {d : Dom X} : d ∈ maxD (Dom X) ↔ d.val.Subsingleton := by
  constructor
  · intro h x hx y hy
    have hx' : single x = d := h (single x) (singleton_subset_iff.2 hx)
    have : y ∈ (single x).val := hx' ▸ hy
    exact (mem_singleton_iff.1 this).symm
  · intro h e (he : e.val ⊆ d.val)
    obtain ⟨x, hx⟩ := e.property.1
    exact Subtype.ext (Subset.antisymm he fun y hy => h hy (he hx) ▸ hx)

/-- Singletons are maximal. -/
theorem single_mem_maxD (x : X) : single x ∈ maxD (Dom X) :=
  mem_maxD_iff.2 subsingleton_singleton

/-- The principal filter of a compact element is Scott open. -/
theorem isScottOpen_Ici {k : Dom X} (hk : IsCompactEl k) :
    IsScottOpen {d : Dom X | k ≤ d} :=
  ⟨fun _ ha _ hab => le_trans ha hab, fun S s hS hs hks =>
    let ⟨a, haS, hka⟩ := hk S s hS hs hks; ⟨a, haS, hka⟩⟩

variable [T2Space X]

/-- Every element of the domain is a closed set. -/
theorem isClosed_val (a : Dom X) : IsClosed a.val := by
  rcases a.property.2 with h | h
  · exact h.isClosed
  · rw [h]; exact isClosed_univ

/-- The members of a family cut down to a fixed compact member `a₀`. -/
def cut (S : Set (Dom X)) (a₀ : Dom X) (a : S) : Set X := a.val.val ∩ a₀.val

/-- The cut-down family of a directed family is a directed family of nonempty compact closed
sets with the same intersection. -/
theorem cut_props {S : Set (Dom X)} (hS : IsDir S) {a₀ : Dom X} (ha₀ : a₀ ∈ S)
    (hc : IsCompact a₀.val) :
    Directed (· ⊇ ·) (cut S a₀) ∧ (∀ i, (cut S a₀ i).Nonempty) ∧ (∀ i, IsCompact (cut S a₀ i)) ∧
      (∀ i, IsClosed (cut S a₀ i)) ∧ ⋂ i, cut S a₀ i = inter S := by
  refine ⟨fun a b => ?_, fun a => ?_, fun a => hc.inter_left (isClosed_val _),
    fun a => (isClosed_val _).inter (isClosed_val _), ?_⟩
  · obtain ⟨c, hcS, hac, hbc⟩ := hS.2 a.val a.property b.val b.property
    exact ⟨⟨c, hcS⟩, inter_subset_inter_left _ hac, inter_subset_inter_left _ hbc⟩
  · obtain ⟨c, hcS, hac, hbc⟩ := hS.2 a.val a.property a₀ ha₀
    exact c.property.1.mono (subset_inter hac hbc)
  · ext x
    simp only [mem_iInter, cut, mem_inter, Subtype.forall]
    exact ⟨fun h a ha => (h a ha).1, fun h a ha => ⟨h a ha, h a₀ ha₀⟩⟩

/-- The intersection of a directed family is again an element of the domain. -/
theorem inter_mem {S : Set (Dom X)} (hS : IsDir S) :
    (inter S).Nonempty ∧ (IsCompact (inter S) ∨ inter S = univ) := by
  by_cases hall : ∀ a ∈ S, a.val = univ
  · have hu : inter S = univ := eq_univ_of_forall fun x =>
      mem_inter.2 fun a ha => by rw [hall a ha]; trivial
    obtain ⟨a, ha⟩ := hS.1
    refine ⟨hu ▸ ?_, Or.inr hu⟩
    obtain ⟨x, -⟩ := a.property.1
    exact ⟨x, trivial⟩
  · push Not at hall
    obtain ⟨a₀, ha₀, hne⟩ := hall
    have hc : IsCompact a₀.val := a₀.property.2.resolve_right hne
    obtain ⟨hd, hn, hcpt, hcl, heq⟩ := cut_props hS ha₀ hc
    have : Nonempty S := ⟨⟨a₀, ha₀⟩⟩
    refine ⟨heq ▸ IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ hd hn hcpt
      hcl, Or.inl ?_⟩
    rw [← heq]
    exact hc.of_isClosed_subset (isClosed_iInter hcl)
      (iInter_subset_of_subset ⟨a₀, ha₀⟩ inter_subset_right)

/-- The supremum of a directed family, its intersection. -/
def sSupDir {S : Set (Dom X)} (hS : IsDir S) : Dom X := ⟨inter S, inter_mem hS⟩

/-- The intersection of a directed family is its supremum. -/
theorem hasSup_sSupDir {S : Set (Dom X)} (hS : IsDir S) : HasSup S (sSupDir hS) :=
  hasSup_of_val_eq rfl

/-- The supremum of a directed family is its intersection. -/
theorem val_eq_inter_of_hasSup {S : Set (Dom X)} {s : Dom X} (hS : IsDir S) (hs : HasSup S s) :
    s.val = inter S := by
  rw [hs.unique (hasSup_sSupDir hS)]; rfl

/-- The domain is directed complete. -/
theorem dcpo : ∀ S : Set (Dom X), IsDir S → ∃ s, HasSup S s :=
  fun _ hS => ⟨_, hasSup_sSupDir hS⟩

/-- The domain is bounded complete: every bounded family has a supremum. -/
theorem boundedComplete [Nonempty X] :
    ∀ S : Set (Dom X), (∃ u : Dom X, ∀ a ∈ S, a ≤ u) → ∃ s, HasSup S s := by
  rintro S ⟨u, hu⟩
  have hne : (inter S).Nonempty := by
    by_cases hS : S = ∅
    · obtain ⟨x⟩ := ‹Nonempty X›
      exact ⟨x, mem_inter.2 fun a ha => absurd ha (hS ▸ notMem_empty a)⟩
    · obtain ⟨x, hx⟩ := u.property.1
      exact ⟨x, mem_inter.2 fun a ha => hu a ha hx⟩
  by_cases hc : ∃ a ∈ S, IsCompact a.val
  · obtain ⟨a, ha, hac⟩ := hc
    exact ⟨⟨inter S, hne, Or.inl (hac.of_isClosed_subset
      (isClosed_biInter fun b _ => isClosed_val b) (biInter_subset_of_mem ha))⟩,
      hasSup_of_val_eq rfl⟩
  · push Not at hc
    have hu : inter S = univ := eq_univ_of_forall fun x => mem_inter.2 fun a ha =>
      by rw [a.property.2.resolve_left (hc a ha)]; trivial
    exact ⟨⟨inter S, hne, Or.inr hu⟩, hasSup_of_val_eq rfl⟩

/-- An open element is compact. -/
theorem isCompactEl_of_isOpen {k : Dom X} (hk : IsOpen k.val) : IsCompactEl k := by
  intro S s hS hs (hks : s.val ⊆ k.val)
  rw [val_eq_inter_of_hasSup hS hs] at hks
  by_cases hall : ∀ a ∈ S, a.val = univ
  · obtain ⟨a, ha⟩ := hS.1
    refine ⟨a, ha, fun x _ => hks (mem_inter.2 fun b hb => ?_)⟩
    rw [hall b hb]; trivial
  · push Not at hall
    obtain ⟨a₀, ha₀, hne⟩ := hall
    have hc : IsCompact a₀.val := a₀.property.2.resolve_right hne
    obtain ⟨hd, -, hcpt, hcl, heq⟩ := cut_props hS ha₀ hc
    have : Nonempty S := ⟨⟨a₀, ha₀⟩⟩
    obtain ⟨⟨a, ha⟩, hak⟩ := exists_subset_nhds_of_isCompact' hd hcpt hcl
      (hk.mem_nhdsSet.2 (heq ▸ hks))
    obtain ⟨c, hcS, hac, hbc⟩ := hS.2 a ha a₀ ha₀
    exact ⟨c, hcS, (subset_inter hac hbc).trans hak⟩

/-- The intersection of two elements of the domain, when it is nonempty. -/
def inf2 (a b : Dom X) (h : (a.val ∩ b.val).Nonempty) : Dom X :=
  ⟨a.val ∩ b.val, h, by
    rcases a.property.2 with ha | ha
    · exact Or.inl (ha.inter_right (isClosed_val b))
    rcases b.property.2 with hb | hb
    · exact Or.inl (hb.inter_left (isClosed_val a))
    · exact Or.inr (by rw [ha, hb, univ_inter])⟩

/-- The open elements below `d` form a directed set. -/
theorem isDir_basic (d : Dom X) : IsDir {b : Dom X | IsOpen b.val ∧ b ≤ d} := by
  refine ⟨?_, fun a ha b hb => ?_⟩
  · obtain ⟨x, -⟩ := d.property.1
    exact ⟨⟨univ, ⟨x, trivial⟩, Or.inr rfl⟩, isOpen_univ, subset_univ _⟩
  · have hsub : d.val ⊆ a.val ∩ b.val := subset_inter ha.2 hb.2
    refine ⟨inf2 a b (d.property.1.mono hsub), ⟨ha.1.inter hb.1, hsub⟩,
      inter_subset_left, inter_subset_right⟩

section Sep

variable (hsep : ∀ K : Set X, IsCompact K → ∀ x ∉ K,
  ∃ V : Set X, IsCompact V ∧ IsOpen V ∧ K ⊆ V ∧ x ∉ V)
include hsep

omit [T2Space X] in
/-- Each element of the domain is the supremum of the open elements below it. -/
theorem hasSup_basic (d : Dom X) : HasSup {b : Dom X | IsOpen b.val ∧ b ≤ d} d := by
  refine ⟨fun b hb => hb.2, fun u hu x hx => ?_⟩
  by_contra hxd
  have hc : IsCompact d.val := d.property.2.resolve_right fun h => hxd (by rw [h]; trivial)
  obtain ⟨V, hVc, hVo, hdV, hxV⟩ := hsep d.val hc x hxd
  exact hxV (hu ⟨V, d.property.1.mono hdV, Or.inl hVc⟩ ⟨hVo, hdV⟩ hx)

/-- Under the separation hypothesis, a compact element is open. -/
theorem isOpen_of_isCompactEl {k : Dom X} (hk : IsCompactEl k) : IsOpen k.val := by
  obtain ⟨b, ⟨hbo, hbk⟩, hkb⟩ := hk _ k (isDir_basic k) (hasSup_basic hsep k) le_rfl
  rwa [le_antisymm hkb hbk]

/-- Under the separation hypothesis, the domain is algebraic: the compact elements below `d`
form a directed set with supremum `d`. -/
theorem algebraic (d : Dom X) : IsDir {k : Dom X | IsCompactEl k ∧ k ≤ d} ∧
    HasSup {k : Dom X | IsCompactEl k ∧ k ≤ d} d := by
  have heq : {k : Dom X | IsCompactEl k ∧ k ≤ d} = {b : Dom X | IsOpen b.val ∧ b ≤ d} :=
    ext fun k => ⟨fun h => ⟨isOpen_of_isCompactEl hsep h.1, h.2⟩,
      fun h => ⟨isCompactEl_of_isOpen h.1, h.2⟩⟩
  rw [heq]
  exact ⟨isDir_basic d, hasSup_basic hsep d⟩

end Sep

end TopologyByExample.OpenProblems.Solutions.TbeOp3854
