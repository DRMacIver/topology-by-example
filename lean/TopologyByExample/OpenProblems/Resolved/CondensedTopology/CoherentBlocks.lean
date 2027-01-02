/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.CoherentDecode
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# From binary to finitely supported coefficients

Replace each point by a block of order type ω₁. Rounding endpoints upwards
extends coherence from cuts to the full ordinal. A binary trivializer on the cuts
can be normalized separately on each block to have finite support there.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Order Filter

namespace TopologyByExample.OpenProblems.CondensedTopology.Ladders

/-- The direct sum of ℵ₁ binary groups. -/
abbrev Vec := T →₀ Fin 2

open scoped Ordinal in
private theorem lex_iso : Nonempty ((K ×ₗ T) ≃o K) := by
  have he : typeLT (K ×ₗ T) = typeLT K := by
    rw [Ordinal.type_lt_prod_lex]
    have h₁ : typeLT T = (ℵ₁ : Cardinal).ord := Ordinal.type_toType _
    have h₂ : typeLT K = (aleph 2).ord := Ordinal.type_toType _
    rw [h₁, h₂]
    exact Ordinal.isPrincipal_mul_iff_mul_left_eq.mp
      (Ordinal.isPrincipal_mul_ord (aleph0_le_aleph 2)) _
      (ord_pos.mpr (aleph0_pos.trans aleph0_lt_aleph_one))
      (ord_lt_ord.mpr (by rw [two_eq]; exact lt_succ _))
  exact ⟨OrderIso.ofRelIsoLT (Ordinal.type_eq.mp he).some⟩

/-- Locations and upward rounding in a partition into blocks. -/
structure Blocks where
  /-- The location of an entry in a block. -/
  loc : K → T → K
  /-- Inverse coordinates of a location. -/
  idx : K → K × T
  /-- Coordinates recover the location. -/
  inv : ∀ y, loc (idx y).1 (idx y).2 = y
  /-- Locations recover the coordinates. -/
  rev : ∀ x t, idx (loc x t) = (x, t)
  /-- The start of each block. -/
  cut : K → K
  /-- Cuts are increasing. -/
  mono : StrictMono cut
  /-- A cut bounds exactly the earlier blocks. -/
  below : ∀ x t a, loc x t < cut a ↔ x < a
  /-- Round to the index of the next cut, including the point itself. -/
  up : K → K
  /-- Rounding is monotone. -/
  up_mono : Monotone up
  /-- The rounded endpoint is above the input. -/
  le_up : ∀ a, a ≤ cut (up a)
  /-- At cuts the rounding operation is exact. -/
  up_cut : ∀ a, up (cut a) = a

/-- The second uncountable ordinal has a partition into ω₁-blocks. -/
theorem blocks : Nonempty Blocks := by
  obtain ⟨e⟩ := lex_iso
  let : OrderBot T := WellFoundedLT.toOrderBot T
  let loc (x : K) (t : T) := e (toLex (x, t))
  let idx (y : K) := ofLex (e.symm y)
  have inv (y : K) : loc (idx y).1 (idx y).2 = y := e.apply_symm_apply y
  have rev (x : K) (t : T) : idx (loc x t) = (x, t) := by simp [idx, loc]
  let cut (x : K) := loc x ⊥
  have below (x : K) (t : T) (a : K) : loc x t < cut a ↔ x < a := by
    simp [cut, loc, Prod.Lex.toLex_lt_toLex]
  have mono : StrictMono cut := fun x y h ↦ (below x _ y).mpr h
  have h (y : K) : ∃ x, y ≤ cut x ∧ ∀ a, y ≤ cut a → x ≤ a := by
    let A := {a | y ≤ cut a}
    obtain ⟨a, ha⟩ := exists_gt (idx y).1
    have hn : A.Nonempty := ⟨a, (inv y).symm.le.trans
      ((below _ (idx y).2 a).mpr ha).le⟩
    exact ⟨_, wellFounded_lt.min_mem A hn, fun x hx ↦ le_of_not_gt
      (wellFounded_lt.not_lt_min A (x := x) hx)⟩
  choose up le_up least using h
  exact ⟨loc, idx, inv, rev, cut, mono, below, up,
    fun x y hxy ↦ least x _ (hxy.trans (le_up y)), le_up,
    fun x ↦ le_antisymm (least _ _ le_rfl) (mono.le_iff_le.mp (le_up _))⟩

namespace Blocks

variable (p : Blocks)

/-- Expand vector entries into disjoint blocks of bits, rounding upwards. -/
def expand (f : K → K → K → Vec) (a b y : K) :=
  f (p.up a) (p.up b) (p.idx y).1 (p.idx y).2

private theorem finite_bits {a : K} (v : K → Vec)
    (h : ∀ᶠ x in cofinite, x < a → v x = 0) :
    ∀ᶠ y in cofinite, y < p.cut a → v (p.idx y).1 (p.idx y).2 = 0 := by
  let E := {x | ¬(x < a → v x = 0)}
  have he : E.Finite := eventually_cofinite.mp h
  have hf : (⋃ x ∈ E, p.loc x '' (↑(v x).support : Set T)).Finite :=
    he.biUnion fun x _ ↦ (v x).support.finite_toSet.image _
  filter_upwards [hf.eventually_cofinite_notMem] with y hy hya
  have hx := (p.below _ _ _).mp ((p.inv y).trans_lt hya)
  by_contra hn
  apply hy
  have hne : (p.idx y).1 ∈ E := fun h₀ ↦ hn (by rw [h₀ hx]; rfl)
  exact mem_biUnion hne ⟨_, Finsupp.mem_support_iff.mpr hn, p.inv y⟩

/-- Only finitely many blocks contain any discrepancy, each with finite support. -/
theorem coherent_expand {f : K → K → K → Vec} (hf : Coherent f) :
    Coherent (p.expand f) := by
  refine ⟨fun a ↦ funext fun y ↦ by simp [expand, hf.1], ?_⟩
  intro a b c hab hbc
  let v (x : K) := f (p.up b) (p.up a) x + f (p.up c) (p.up b) x -
    f (p.up c) (p.up a) x
  have he : ∀ᶠ x in cofinite, x < p.up a → v x = 0 :=
    (hf.2 _ _ _ (p.up_mono hab) (p.up_mono hbc)).mono fun _ hx h ↦ sub_eq_zero.mpr (hx h)
  filter_upwards [p.finite_bits v he] with y hy hya
  have h := hy (hya.trans_le (p.le_up _))
  simpa only [v, expand, Finsupp.sub_apply, Finsupp.add_apply, sub_eq_zero] using h

/-- Pulling a cofinite condition on bits back to blocks loses only finitely many blocks. -/
theorem eventually_blocks {Q : K → Prop} (h : ∀ᶠ y in cofinite, Q y) :
    ∀ᶠ x in cofinite, ∀ t, Q (p.loc x t) := by
  filter_upwards [((eventually_cofinite.mp h).image fun y ↦ (p.idx y).1).eventually_cofinite_notMem]
    with x hx t
  exact of_not_not fun hn ↦ hx ⟨_, hn, congrArg Prod.fst (p.rev x t)⟩

/-- A binary trivializer restricts to a family that recovers each vector entry
bitwise, with finitely many exceptions among the bits. -/
theorem cut_labels (hv : Vanishes (Fin 2)) {f : K → K → K → Vec} (hf : Coherent f) :
    ∃ u : K → K → Fin 2, ∀ b a, b ≤ a → ∀ᶠ y in cofinite,
      (p.idx y).1 < b → f a b (p.idx y).1 (p.idx y).2 = u b y + u a y := by
  obtain ⟨g, hg⟩ := hv _ (p.coherent_expand hf)
  refine ⟨fun b ↦ g (p.cut b), fun b a hba ↦ ?_⟩
  filter_upwards [hg _ _ (p.mono.monotone hba)] with y hy hx
  have hd := hy ((p.inv y).symm.trans_lt ((p.below _ _ _).mpr hx))
  simpa only [expand, p.up_cut] using hd

private theorem normalize (w : T → Fin 2) (v : Vec)
    (h : ∀ᶠ t in cofinite, v t = w t) : ∃ z : Vec, ∀ t, z t = w t := by
  have hf : (Function.support w).Finite := by
    refine ((eventually_cofinite.mp h).union v.support.finite_toSet).subset ?_
    intro t ht
    by_cases he : v t = w t
    · exact Or.inr (Finsupp.mem_support_iff.mpr (he.symm ▸ ht))
    exact Or.inl he
  exact ⟨Finsupp.ofSupportFinite w hf, fun _ ↦ rfl⟩

private theorem cancel_normalization (r u v : Fin 2) :
    r + u + (r + v) = u + v := by decide +revert

include p in
/-- Normalize a block by the first endpoint above it. -/
theorem transfer (hv : Vanishes (Fin 2)) : Vanishes Vec := by
  let : SuccOrder K := SuccOrder.ofLinearWellFoundedLT K
  intro f hf
  obtain ⟨u, hu⟩ := p.cut_labels hv hf
  have exists_v (a x : K) : ∃ v : Vec, x < a → ∀ t,
      v t = u (succ x) (p.loc x t) + u a (p.loc x t) := by
    by_cases hx : x < a
    · have hi : Function.Injective (p.loc x) := by
        intro s t he
        simpa only [p.rev, Prod.mk.injEq, true_and] using congrArg p.idx he
      have h := hi.tendsto_cofinite.eventually (hu _ _ (succ_le_of_lt hx))
      obtain ⟨v, hv'⟩ := normalize (fun t ↦ u (succ x) (p.loc x t) + u a (p.loc x t))
        (f a (succ x) x) (by
          filter_upwards [h] with t ht
          rw [p.rev] at ht
          exact ht (lt_succ x))
      exact ⟨v, fun _ ↦ hv'⟩
    exact ⟨0, fun h ↦ (hx h).elim⟩
  choose v hv' using exists_v
  refine ⟨v, fun b a hba ↦ ?_⟩
  filter_upwards [p.eventually_blocks (hu b a hba)] with x hx hxb
  apply Finsupp.ext
  intro t
  have ht := hx t
  rw [p.rev] at ht
  rw [Finsupp.add_apply, hv' b _ hxb, hv' a _ (hxb.trans_le hba), cancel_normalization]
  exact ht hxb

end Blocks

/-- Binary vanishing implies vanishing for the finite-support coefficient group. -/
theorem vector_vanishes (hv : Vanishes (Fin 2)) : Vanishes Vec := by
  obtain ⟨p⟩ := blocks
  exact p.transfer hv

end TopologyByExample.OpenProblems.CondensedTopology.Ladders
