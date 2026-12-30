/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Ultrafilter
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Order.Filter.Ultrafilter.Cardinality

/-!
# Separating possible images by a countable record

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open BooleanLuzin
open Cardinal hiding univ

/-- Fixed remote ultrafilters with every possible prescription on shells. -/
def choice (x : Branch) (r : Free) : Choice x r := Classical.choice (choice_exists x r)

variable {x y : Branch} {r s : Free}

theorem Choice.converges (p : Choice x r) : (p.point : Filter Branch) ≤ 𝓝 x := by
  intro U hu
  obtain ⟨n, hn⟩ := cyl_basis hu
  refine mem_of_superset (p.controls (Ici n) (r.property (Ici_mem_atTop n))) ?_
  intro z hz
  obtain ⟨m, hm, h⟩ := mem_iUnion₂.mp hz
  exact hn (cyl_anti _ hm h.1)

/-- The three conditions on a shell ultrafilter, with its convergence. -/
theorem exists_shell_ultrafilter (x : Branch) (r : Free) :
    ∃ p : Ultrafilter Branch, (p : Filter Branch) ≤ residual Branch ∧
      (∀ a ∈ r.val, shells x a ∈ p) ∧
      (∀ D : Set Branch, IsOpen D → Dense D →
        ∃ V ∈ p, IsOpen V ∧ closure V ⊆ insert x D) ∧
      (p : Filter Branch) ≤ 𝓝 x :=
  ⟨(choice x r).point, (choice x r).avoids, (choice x r).controls,
    (choice x r).remote, (choice x r).converges⟩

/-- Distinct prescriptions can be distinguished by disjoint open tests. -/
theorem separated (p : Choice x r) (q : Choice x s) (hn : r ≠ s) :
    ∃ U V : Set Branch, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ U ∈ p.point ∧ V ∈ q.point := by
  have h : ∃ a ∈ r.val, a ∉ s.val := by
    by_contra! hk
    exact hn (Subtype.ext (Ultrafilter.eq_of_le fun a ha ↦ hk a ha).symm)
  obtain ⟨a, ha, hna⟩ := h
  refine ⟨shells x a, shells x aᶜ, open_shells _ _, open_shells _ _, ?_,
    p.controls a ha, q.controls aᶜ (Ultrafilter.compl_mem_iff_notMem.mpr hna)⟩
  refine Set.disjoint_left.mpr fun z hu hv ↦ ?_
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hu
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp hv
  exact hj (shell_unique hi' hj' ▸ hi)

/-- A countable sequence of source points paired with their images. -/
abbrev Code := (ℕ → Branch) × (ℕ → Branch)

/-- The necessary conditions on the record of an open homeomorphism
at a point. On every accepted source patch the image is somewhere dense.
Every accepted target patch captures the images of a source patch,
up to ordinary closure. -/
def Compatible (c : Code) (p q : Ultrafilter Branch) : Prop :=
  (∀ U : Set Branch, IsOpen U → U ∈ p →
    (interior (closure (c.2 '' (c.1 ⁻¹' U)))).Nonempty) ∧
  (∀ V : Set Branch, IsOpen V → V ∈ q →
    ∃ U ∈ p, IsOpen U ∧ MapsTo c.2 (c.1 ⁻¹' U) (closure V))

/-- A source filter and the record determine at most one shell
prescription at any given target point, for any candidates. -/
theorem unique_prescription {p : Ultrafilter Branch} {c : Code}
    (q : Choice y r) (t : Choice y s)
    (h : Compatible c p q.point) (k : Compatible c p t.point) : r = s := by
  by_contra hn
  obtain ⟨U, V, ho, hv, hd, hu, ht⟩ := separated q t hn
  obtain ⟨A, ha, hA, hm⟩ := h.2 _ ho hu
  obtain ⟨B, hb, hB, hk⟩ := k.2 _ hv ht
  let W := interior (closure (c.2 '' (c.1 ⁻¹' (A ∩ B))))
  have hs : W ⊆ closure U ∩ closure V := by
    refine interior_subset.trans (closure_minimal ?_ (isClosed_closure.inter isClosed_closure))
    rintro _ ⟨n, hn, rfl⟩
    exact ⟨hm hn.1, hk hn.2⟩
  obtain ⟨a, hw⟩ := h.1 _ (hA.inter hB) (inter_mem ha hb)
  obtain ⟨b, hb, hbu⟩ := _root_.mem_closure_iff.mp (hs hw).1 W isOpen_interior hw
  obtain ⟨z, hz, hz'⟩ := _root_.mem_closure_iff.mp (hs hb).2 _ ho hbu
  exact Set.disjoint_left.mp hd hz hz'

/-- The same uniqueness for the fixed candidates. -/
theorem unique_target {p : Ultrafilter Branch} {c : Code}
    (h : Compatible c p (choice y r).point)
    (k : Compatible c p (choice y s).point) : r = s :=
  unique_prescription _ _ h k

theorem mk_branch : #Branch = 𝔠 := by
  rw [show #Branch = _ from mk_arrow ℕ ℕ, lift_id, mk_nat, aleph0_power_aleph0]

theorem mk_codes : #Code = 𝔠 := by
  have h : #(ℕ → Branch) = 𝔠 := by
    rw [mk_arrow, lift_id, lift_id, mk_nat, mk_branch, continuum_power_aleph0]
  rw [show #Code = _ from mk_prod _ _, lift_id, h, continuum_mul_self]

/-- More than continuum many prescriptions are available at each point. -/
theorem many_free : 𝔠 < #Free := by
  by_contra! h
  let f : Free ⊕ ℕ → Ultrafilter ℕ := Sum.elim Subtype.val pure
  have hs : Surjective f := by
    intro u
    rcases u.le_cofinite_or_eq_pure with hu | ⟨n, rfl⟩
    · exact ⟨.inl ⟨u, Nat.cofinite_eq_atTop ▸ hu⟩, rfl⟩
    exact ⟨.inr n, rfl⟩
  have hk := mk_le_of_surjective hs
  rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0,
    mk_sum, lift_id, lift_id, mk_nat] at hk
  exact (Cardinal.cantor 𝔠).not_ge (hk.trans
    ((add_le_add h aleph0_le_continuum).trans_eq (add_eq_self aleph0_le_continuum)))

end TopologyByExample.RigidTraces
