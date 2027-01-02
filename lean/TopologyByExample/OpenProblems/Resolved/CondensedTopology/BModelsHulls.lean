/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsRequirements
public import TopologyByExample.Forcing.Boolean.Elementary.Model
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Submodels.SkolemHullSize

/-!
# Generic branches over countable hulls

The Skolem hull of the entries of a branch and a fixed countable set of
parameters is the directed union of the corresponding hulls for its finite
initial segments. Enumerating the latter in the model lets us apply the
prefix requirements to obtain genericity over the entire hull.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel

open Elementary

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I H R B x E θ : ZFSet.{u}}

/-- The hull of the entries of a branch or a finite prefix, with parameters B. -/
private def entryHull (H R B x : ZFSet.{u}) := skolemHull H R (B ∪ ran x)

private theorem in_prefix_hull (hB : B ⊆ H) (hI : I ⊆ H)
    (hx : ZFSet.IsFunc ZFSet.omega I x) (he : E ∈ entryHull H R B x) :
    ∃ s ∈ finSeqs I, s ⊆ x ∧ E ∈ entryHull H R B s := by
  let A (k : ℕ) := B ∪ ran (restrict x (zfNat k))
  have ha (k : ℕ) : A k ⊆ H := by
    intro z hz
    rcases ZFSet.mem_union.mp hz with h | h
    · exact hB h
    obtain ⟨i, hi⟩ := mem_ran.mp h
    exact hI (ran_subset_of_isFunc hx (mem_ran.mpr ⟨i, (pair_mem_restrict.mp hi).1⟩))
  have hmon {i j : ℕ} (h : i ≤ j) : A i ⊆ A j := by
    intro z hz
    rcases ZFSet.mem_union.mp hz with h | hz
    · exact ZFSet.mem_union.mpr (.inl h)
    obtain ⟨l, hl⟩ := mem_ran.mp hz
    obtain ⟨hl, hl'⟩ := pair_mem_restrict.mp hl
    exact ZFSet.mem_union.mpr (.inr (mem_ran.mpr
      ⟨l, pair_mem_restrict.mpr ⟨hl, zfNat_subset_iff.mpr h hl'⟩⟩))
  have hu (z) : z ∈ B ∪ ran x ↔ ∃ i, z ∈ A i := by
    constructor
    · intro hz
      rcases ZFSet.mem_union.mp hz with h | h
      · exact ⟨0, ZFSet.mem_union.mpr (.inl h)⟩
      obtain ⟨i, hi⟩ := mem_ran.mp h
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hx.1 hi)).1
      exact ⟨k + 1, ZFSet.mem_union.mpr (.inr (mem_ran.mpr
        ⟨_, pair_mem_restrict.mpr ⟨hi, ZFSet.mem_insert _ _⟩⟩))⟩
    rintro ⟨i, hi⟩
    rcases ZFSet.mem_union.mp hi with h | h
    · exact ZFSet.mem_union.mpr (.inl h)
    obtain ⟨l, hl⟩ := mem_ran.mp h
    exact ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨l, (pair_mem_restrict.mp hl).1⟩))
  obtain ⟨i, hi⟩ := (skolemHull_directed_union (R := R) A ha
    (fun i j ↦ ⟨max i j, hmon (le_max_left _ _), hmon (le_max_right _ _)⟩) hu E).mp he
  exact ⟨_, prefix_mem hx (zfNat_mem_omega i), fun _ h ↦ (mem_restrict.mp h).1, hi⟩

private theorem list_hulls (hI : I ∈ V) (hi : I ⊆ H) (hh : H ∈ V)
    (hr : R ∈ V) (ho : IsStrictWellOrder H R)
    (hb : B ∈ V) (hbs : B ⊆ H) (hbc : IsCountableIn V B) (he : ∅ ∈ B) :
    ∃ F ∈ V, ∀ s ∈ finSeqs I, ∀ E ∈ entryHull H R B s, ∃ j ∈ ZFSet.omega,
      apply (apply F s) j = E := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hs := finSeqs_mem_of_mem hI
  have hp := powersetIn_mem hh
  let P (s e : ZFSet.{u}) := ∃ Y ∈ powersetIn V H, Y = entryHull H R B s ∧
    ∀ E ∈ Y, ∃ j ∈ ZFSet.omega, apply e j = E
  have hd : Definable2 V P := by
    unfold P entryHull
    zfdef [definable2_skolemHull hh hr]
  obtain ⟨F, hf, -, hsel⟩ := exists_selector_of_definable hs (funsIn_mem hw hh) hd
    (fun s hseq ↦ by
      have hsv := trans hs hseq
      obtain ⟨n, hn, hnf⟩ := mem_finSeqs.mp hseq
      have hnv := trans hw hn
      have hnc := isCountableIn_of_subset hnv hw (isOrdinal_omega.isTransitive _ hn)
        isCountableIn_omega
      have hx := union_mem hb (ran_mem hsv)
      have hxc := isCountableIn_union hb (ran_mem hsv) hbc (isCountableIn_ran hnv hnc hsv hnf)
      have hxs : B ∪ ran s ⊆ H := fun _ h ↦
        (ZFSet.mem_union.mp h).elim (fun h ↦ hbs h) (fun h ↦ hi (ran_subset_of_isFunc hnf h))
      have hy := skolemHull_mem hh hr hx
      have hyc := isCountableIn_skolemHull hh hr hx hxs ho hxc
      have hne : ∅ ∈ entryHull H R B s :=
        skolemHull_subset_base hxs (ZFSet.mem_union.mpr (.inl he))
      obtain ⟨e, hev, hef, hsur⟩ := hasSurjectionIn_of_hasInjectionIn hy hw hne hyc
      refine ⟨e, (mem_funsIn hw hh).mpr ⟨hev, isFunc_mono_right hef skolemHull_subset_ambient⟩,
        _, (mem_powersetIn hh).mpr ⟨hy, skolemHull_subset_ambient⟩, rfl, fun E he ↦ ?_⟩
      obtain ⟨j, hj, he⟩ := hsur E he
      exact ⟨j, hj, (pair_mem_iff_apply_eq hef hj).mp he⟩)
  refine ⟨F, hf, fun s hs ↦ ?_⟩
  obtain ⟨Y, -, rfl, h⟩ := hsel s hs
  exact h

/-- On an internal intersection of countably many dense open sets each
branch is generic over a countable elementary submodel containing all its
symbols and an arbitrary fixed countable list of parameters. -/
theorem generic_branch_requirements (hθ : HThetaSize V θ) (hi : I ∈ HThetaSpace V θ)
    (hb : B ∈ V) (hbs : B ⊆ heredCardLtIn V θ) (hbc : IsCountableIn V B) :
    ∃ D, Requirements V (branches V I) D ∧ ∀ x ∈ branches V I, Hits D x →
      ∃ N, CountableElemModel V θ N ∧ B ⊆ N ∧ ran x ⊆ N ∧ GenericBranch I N x := by
  let H := heredCardLtIn V θ
  let B' := insert ∅ B
  have hB := insert_mem (empty_mem V) hb
  have hBc := isCountableIn_insert (empty_mem V) hb hbc
  have hBs : B' ⊆ H := fun _ h ↦
    (ZFSet.mem_insert_iff.mp h).elim (fun h ↦ h.symm ▸ hθ.empty) (fun h ↦ hbs h)
  have hI := hθ.sub hi
  have hi' : I ⊆ H := fun _ h ↦ hθ.down hi h
  obtain ⟨R, hr, ho⟩ := exists_strictWellOrder_mem hθ.space_mem
  obtain ⟨F, hf, he⟩ := list_hulls hI hi' hθ.space_mem hr ho hB hBs hBc (ZFSet.mem_insert _ _)
  obtain ⟨D, hd, hh⟩ := prefix_requirements hI hf
  refine ⟨D, hd, fun x hx hhx ↦ ?_⟩
  obtain ⟨hxv, hxf⟩ := (mem_branches hI).mp hx
  have hs : B' ∪ ran x ⊆ H := fun _ h ↦ (ZFSet.mem_union.mp h).elim
    (fun h ↦ hBs h) (fun h ↦ hi' (ran_subset_of_isFunc hxf h))
  have hm := union_mem hB (ran_mem hxv)
  have hc := isCountableIn_union hB (ran_mem hxv) hBc
    (isCountableIn_ran_of_isFunc_omega hxv hxf)
  have hsub : B' ∪ ran x ⊆ entryHull H R B' x := skolemHull_subset_base hs
  have hn : CountableElemModel V θ (entryHull H R B' x) :=
    ⟨⟨hθ, skolemHull_mem hθ.space_mem hr hm, ⟨skolemHull_subset_ambient,
      fun φ ρ hρ ↦ skolemHull_realize_iff ho φ ρ hρ⟩,
      ⟨_, hsub (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)))⟩⟩,
      isCountableIn_skolemHull hθ.space_mem hr hm hs ho hc⟩
  refine ⟨_, hn, fun _ h ↦ hsub (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ h))),
    fun _ h ↦ hsub (ZFSet.mem_union.mpr (.inr h)), ?_⟩
  intro E hE hde
  obtain ⟨s, hs, hsx, hE⟩ := in_prefix_hull hBs hi' hxf hE
  obtain ⟨j, hj, rfl⟩ := he s hs E hE
  exact hh x hx hhx s hs hsx j hj hde

end TopologyByExample.Forcing.UniversalBaire
