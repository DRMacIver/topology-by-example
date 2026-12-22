/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.ArtinianMarked
public import TopologyByExample.Theorems.ArtinianCovers
import Mathlib.Tactic.NormNum

/-!
# Middle points in infinite Artinian spaces

Only finitely many points can be isolated or closed. We use these
facts to prescribe singleton fibres over infinite T₀ quotients.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

variable [ArtinianSpace X]

/-- There are only finitely many isolated and closed points, taken together. -/
theorem finite_ends (X : Type u) [TopologicalSpace X] [ArtinianSpace X] :
    {x : X | IsOpen ({x} : Set X) ∨ IsClosed ({x} : Set X)}.Finite := by
  obtain ⟨F, -, hf, hd⟩ := ArtinianSpace.finite_dense (univ : Set X)
  let C := closedPoints X
  have : T1Space C := by
    constructor
    intro y
    have hs : IsClosed ({y.val} : Set X) := y.property
    convert! hs.preimage (continuous_subtypeVal (p := fun z ↦ z ∈ C))
    ext z
    exact Subtype.val_injective.eq_iff.symm
  have : ArtinianSpace C := ArtinianSpace.of_isInducing IsInducing.subtypeVal
  have hc : C.Finite := ArtinianSpace.finite
  apply (hf.union hc).subset
  rintro x (hx | hx)
  · obtain ⟨y, hy, hyF⟩ := mem_closure_iff.mp (hd (mem_univ x)) _ hx (mem_singleton x)
    exact Or.inl ((show y = x from hy) ▸ hyF)
  exact Or.inr hx

/-- Infinitely many points are neither isolated nor closed. -/
theorem two_middle [Infinite X] :
    ∃ d e : X, ¬IsOpen ({d} : Set X) ∧ ¬IsClosed ({d} : Set X) ∧
      ¬IsOpen ({e} : Set X) ∧ ¬IsClosed ({e} : Set X) ∧ e ≠ d := by
  have hf := finite_ends X
  obtain ⟨d, hd⟩ := hf.exists_notMem
  obtain ⟨e, he⟩ := (hf.insert d).exists_notMem
  exact ⟨d, e, fun h ↦ hd (Or.inl h), fun h ↦ hd (Or.inr h),
    fun h ↦ he (Or.inr (Or.inl h)), fun h ↦ he (Or.inr (Or.inr h)), fun h ↦ he (Or.inl h)⟩

variable [T0Space X]

/-- Every point has an isolated generisation. -/
theorem isolated (x : X) : ∃ a : X, IsOpen ({a} : Set X) ∧ a ⤳ x := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  obtain ⟨V, hsub, hv, ⟨a, ha⟩, ht⟩ := ArtinianSpace.exists_open_indiscrete
    (isOpen_nhdsKer (s := {x})) ⟨x, subset_nhdsKer (mem_singleton x)⟩
  have he : V = {a} := by
    refine Subset.antisymm (fun z hz ↦ ?_) (singleton_subset_iff.mpr ha)
    exact ((indiscrete_iff_forall_inseparable.mp ht ⟨z, hz⟩ ⟨a, ha⟩).map
      continuous_subtypeVal).eq
  exact ⟨a, he ▸ hv, mem_nhdsKer_singleton.mp (hsub ha)⟩

/-- When collectionwise Hausdorffness fails choose the isolated point
below two distinct closed points. Otherwise only its own strict
specialisation is needed. -/
theorem choose {d : X} (hd : ¬IsOpen ({d} : Set X)) :
    ∃ a b c : X, IsOpen ({a} : Set X) ∧ ¬IsClosed ({a} : Set X) ∧
      (¬CollectionwiseHausdorffSpace X → IsClosed ({b} : Set X) ∧ IsClosed ({c} : Set X) ∧
        a ⤳ b ∧ a ⤳ c ∧ ¬IsOpen ({b} : Set X) ∧ c ≠ b) := by
  by_cases hh : CollectionwiseHausdorffSpace X
  · obtain ⟨a, ha, had⟩ := isolated d
    refine ⟨a, a, a, ha, ?_, fun h ↦ False.elim (h hh)⟩
    intro hc
    have he : d = a := had.mem_closed hc (mem_singleton a)
    exact hd (he.symm ▸ ha)
  have h : IndiscreteFibres (fun _ ↦ 1) (id : X → X) :=
    ⟨IsInducing.id, surjective_id, fun x ↦ mk_singleton x⟩
  rw [h.collectionwiseHausdorff_iff] at hh
  push Not at hh
  obtain ⟨x, b, c, hxb, hxc, hb, _, hc, _, hbc⟩ := hh
  obtain ⟨a, ha, hax⟩ := isolated x
  have hab := hax.trans hxb
  have hac := hax.trans hxc
  have hna : ¬IsClosed ({a} : Set X) := fun hcl ↦ hbc
    ((show b = a from hab.mem_closed hcl (mem_singleton a)).trans
      (show c = a from hac.mem_closed hcl (mem_singleton a)).symm)
  refine ⟨a, b, c, ha, hna, fun _ ↦ ⟨hb, hc, hab, hac, ?_, hbc.symm⟩⟩
  intro ho
  have he : a = b := hab.mem_open ho (mem_singleton b)
  exact hna (he.symm ▸ hb)

omit [ArtinianSpace X] [T0Space X] in
/-- A non-closed point has a different specialisation. -/
theorem step {x : X} (hx : ¬IsClosed ({x} : Set X)) : ∃ y, x ⤳ y ∧ y ≠ x := by
  by_contra hn
  apply hx
  rw [← closure_eq_iff_isClosed]
  exact Subset.antisymm (fun y hy ↦ by_contra fun h ↦
    hn ⟨y, specializes_iff_mem_closure.mpr hy, h⟩) subset_closure

omit [ArtinianSpace X] [T0Space X] in
/-- One isolated and one non-isolated point, neither closed, can both be
avoided by passing to specialisations. -/
theorem avoid {a d : X} (ha : IsOpen ({a} : Set X)) (hna : ¬IsClosed ({a} : Set X))
    (hd : ¬IsOpen ({d} : Set X)) (hnd : ¬IsClosed ({d} : Set X)) (x : X) :
    ∃ y, x ⤳ y ∧ y ≠ a ∧ y ≠ d := by
  obtain ⟨z, hxz, hz⟩ : ∃ z, x ⤳ z ∧ z ≠ a := by
    by_cases he : x = a
    · subst x
      exact step hna
    exact ⟨x, specializes_rfl, he⟩
  by_cases he : z = d
  · subst z
    obtain ⟨y, hdy, hy⟩ := step hnd
    refine ⟨y, hxz.trans hdy, ?_, hy⟩
    intro h
    have he : d = a := hdy.mem_open ha (show y ∈ ({a} : Set X) from h)
    exact hd (he.symm ▸ ha)
  exact ⟨z, hxz, hz, he⟩

omit [T0Space X] in
/-- If only these two points can have countable fibres there are no
nonempty countable closed sets. -/
theorem pseudo_avoiding (h : IndiscreteFibres m p)
    {a d : X} (ha : IsOpen ({a} : Set X)) (hna : ¬IsClosed ({a} : Set X))
    (hd : ¬IsOpen ({d} : Set X)) (hnd : ¬IsClosed ({d} : Set X))
    (hl : ∀ x, x ≠ a → x ≠ d → ℵ₀ < m x) : PseudonormalSpace Y := by
  apply h.pseudonormal_iff.mpr
  intro x y z _ _ _ hsmall
  obtain ⟨w, hyw, hwa, hwd⟩ := avoid ha hna hd hnd y
  exact False.elim ((hl w hwa hwd).not_ge (hsmall w hyw))

omit [T0Space X] in
/-- A pair of distinct closed points with a common generisation and
one countable fibre obstructs pseudonormality. -/
theorem not_pseudo (h : IndiscreteFibres m p)
    {a b c : X} (hab : a ⤳ b) (hac : a ⤳ c) (hb : IsClosed ({b} : Set X))
    (hc : IsClosed ({c} : Set X)) (hne : c ≠ b) (hm : m b ≤ ℵ₀) : ¬PseudonormalSpace Y := by
  intro hp
  have hs (x) (hx : b ⤳ x) : m x ≤ ℵ₀ := by
    obtain rfl : x = b := hx.mem_closed hb (mem_singleton b)
    exact hm
  have hcount : (closure {b}).Countable := hb.closure_eq.symm ▸ countable_singleton b
  obtain ⟨x, hbx, hcx⟩ := h.pseudonormal_iff.mp hp _ _ _ hab hac hcount hs
  have hxb : x = b := hbx.mem_closed hb (mem_singleton b)
  have hxc : x = c := hcx.mem_closed hc (mem_singleton c)
  exact hne (hxc.symm.trans hxb)

end TopologyByExample.MarkedFibres.InfiniteBase
