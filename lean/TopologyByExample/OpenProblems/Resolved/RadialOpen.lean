/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialCountable
public import TopologyByExample.OpenProblems.Resolved.RadialSwap
public import Mathlib.Topology.Irreducible

/-!
# Homogeneity and separation of the radial topology

Every ordinary neighbourhood of a point contains a whole cylinder, so
one cylinder swap suffices to move two points inside a prescribed open
set. The union of two sets with small traces still has small traces
and therefore cannot be the whole space. This forces any two nonempty
open sets to meet.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.Radial.Layout

variable {I : Type} {X : Set (V I)} (L : Layout I)

public theorem supported_move (full : ∀ x : V I, x ≠ 0 → x ∈ X)
    {U : Set X} (ho : Ordinary Uᶜ) {a b : X} (ha : a ∈ U) (hb : b ∈ U) :
    ∃ e : @Homeomorph X X (L.topology X) (L.topology X),
      e a = b ∧ ∀ x ∉ U, e x = x := by
  classical
  obtain ⟨s, hs⟩ := ho.inside ha
  obtain ⟨t, ht⟩ := ho.inside hb
  let r := (a.val.support ∪ b.val.support) ∪ (s ∪ t)
  have hr : a.val.support ⊆ r := Finset.subset_union_left.trans Finset.subset_union_left
  have hr' : b.val.support ⊆ r := Finset.subset_union_right.trans Finset.subset_union_left
  obtain ⟨e, he, _, _, fix⟩ := L.swap full a b hr hr'
  refine ⟨e, he, fun x hx ↦ fix x ?_ ?_⟩
  · exact fun h ↦ hx (hs x (h.mono (Finset.subset_union_left.trans Finset.subset_union_right)))
  exact fun h ↦ hx (ht x (h.mono (Finset.subset_union_right.trans Finset.subset_union_right)))

public theorem slh (full : ∀ x : V I, x ≠ 0 → x ∈ X) :
    @StronglyLocallyHomogeneousSpace X (L.topology X) := by
  let _ := L.topology X
  exact ⟨fun _ U ho hx ↦ ⟨U, ho, hx, subset_rfl, fun _ ha _ hb ↦
    L.supported_move full (L.closed_ordinary (L.open_iff.mp ho)) ha hb⟩⟩

public theorem transitive (full : ∀ x : V I, x ≠ 0 → x ∈ X) (a b : X) :
    ∃ e : @Homeomorph X X (L.topology X) (L.topology X), e a = b := by
  obtain ⟨e, he, _⟩ := L.supported_move full (U := univ) (by rw [compl_univ]; exact ordinary_empty)
    (mem_univ a) (mem_univ b)
  exact ⟨e, he⟩

public theorem two (full : ∀ x : V I, x ≠ 0 → x ∈ X) :
    @StronglyTwoHomogeneousSpace X (L.topology X) := by
  let _ := L.topology X
  refine ⟨fun a b c d hab hcd ↦ ?_⟩
  obtain ⟨e, he⟩ := L.transitive full a c
  have hb : e b ∈ ({c} : Set X)ᶜ := fun h ↦ hab (e.injective (he.trans (Eq.symm h)))
  obtain ⟨f, hf, fix⟩ := L.supported_move full (U := {c}ᶜ)
    (by rw [compl_compl]; exact ordinary_singleton c) hb (show d ∈ ({c} : Set X)ᶜ from hcd.symm)
  exact ⟨e.trans f, by rw [Homeomorph.trans_apply, he, fix c (by simp)], hf⟩

variable [Infinite I]

private theorem sequence (I : Type) [Infinite I] : Nonempty (ℕ ↪ V I) :=
  ⟨(Infinite.natEmbedding I).trans ⟨axis, axis_inj⟩⟩

public theorem not_small (full : ∀ x : V I, x ≠ 0 → x ∈ X) :
    ¬ L.smallTraces (univ : Set X) := by
  obtain ⟨s⟩ := sequence I
  intro h
  obtain ⟨n, hn⟩ := (h s 0).exists
  let c := s n + 0
  have he : L.block s ⊆ L.radial s c (univ : Set X) ∪ (c.support : Set I) := by
    intro i hi
    by_cases hc : i ∈ c.support
    · exact .inr hc
    have hm : c + axis i ∈ X := by
      apply full
      intro h0
      have he := DFunLike.congr_fun h0 i
      have e : c i = 0 := not_ne_iff.mp (mt Finsupp.mem_support_iff.mpr hc)
      simp [e, axis_apply] at he
    exact .inl ⟨hi, ⟨_, hm⟩, mem_univ _, rfl⟩
  have ht := L.uncountable s
  exact (not_lt_of_ge ((mk_le_mk_of_subset he).trans (mk_union_le _ _)))
    (add_lt_of_lt ht.le hn
      ((le_aleph0_iff_set_countable.mpr c.support.countable_toSet).trans_lt ht))

omit [Infinite I] in
public theorem complement_small {U : Set X} (h : @IsOpen X (L.topology X) U)
    (hn : U.Nonempty) : L.smallTraces Uᶜ := by
  rcases L.open_iff.mp h with he | he
  · obtain ⟨x, hx⟩ := hn
    exact False.elim ((show x ∈ Uᶜ from he.symm ▸ mem_univ x) hx)
  exact he.2

public theorem preirr (full : ∀ x : V I, x ≠ 0 → x ∈ X) :
    @PreirreducibleSpace X (L.topology X) := by
  let _ := L.topology X
  refine ⟨?_⟩
  rintro U W hu hw ⟨x, _, hx⟩ ⟨y, _, hy⟩
  by_contra hn
  apply L.not_small full
  apply L.small_mono (L.small_union (L.complement_small hu ⟨x, hx⟩)
    (L.complement_small hw ⟨y, hy⟩))
  intro z hz
  by_cases he : z ∈ U
  · exact .inr fun h ↦ hn ⟨z, hz, he, h⟩
  exact .inl he

public theorem nonsep (full : ∀ x : V I, x ≠ 0 → x ∈ X) :
    ¬ @TopologicalSpace.SeparableSpace X (L.topology X) := by
  let _ := L.topology X
  rintro ⟨A, hc, hd⟩
  obtain ⟨D, he, hs⟩ := supported hc
  have ht := L.small_countable (X := X) (slab_countable he)
  have hcl : IsClosed (slab X D) := L.closed_iff.mpr (.inr ⟨slab_ordinary D, ht⟩)
  exact L.not_small full (L.small_mono ht fun x _ ↦ closure_minimal hs hcl (hd x))

public theorem nonhaus (full : ∀ x : V I, x ≠ 0 → x ∈ X) : ¬ @T2Space X (L.topology X) := by
  let _ := L.topology X
  intro h
  have h' : ¬ (univ : Set X).Subsingleton :=
    fun e ↦ L.not_small full (L.small_countable e.countable)
  obtain ⟨x, _, y, _, hxy⟩ := not_subsingleton_iff.mp h'
  obtain ⟨U, W, hu, hw, hx, hy, hd⟩ := t2_separation hxy
  obtain ⟨z, _, hz, hz'⟩ :=
    (L.preirr full).isPreirreducible_univ U W hu hw ⟨x, mem_univ _, hx⟩ ⟨y, mem_univ _, hy⟩
  exact disjoint_left.mp hd hz hz'

public theorem uncountable_group (full : ∀ x : V I, x ≠ 0 → x ∈ X) :
    ¬ @CountableHomeomorphismGroup X (L.topology X) := by
  let _ := L.topology X
  intro h
  have : Countable (X ≃ₜ X) := h.out
  obtain ⟨x, _⟩ := ne_empty_iff_nonempty.mp (show (univ : Set X) ≠ ∅ by
    intro he; exact L.not_small full (he.symm ▸ L.small_countable countable_empty))
  have hc := countable_range (fun e : X ≃ₜ X ↦ e x)
  exact L.not_small full (L.small_countable (hc.mono fun y _ ↦ L.transitive full x y))

end TopologyByExample.OpenProblems.Resolved.Radial.Layout
