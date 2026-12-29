/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Nodes
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Order.Filter.Finite
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reading a tuple of Cantor reals along a path

Strict growth gives totality of the union in each row and exclusion of every
exceptional real. Once the lengths exceed every length in a fixed finite stem,
a potential witness for that stem yields an actual conflict.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I l a D Z e f i F : ZFSet.{u}}

/-- A path through simultaneous approximations. -/
def Along (I l a D Z e f : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, Move I l a D Z e (apply f k) (apply f (insert k k))

/-- The union in a given row along a path. -/
noncomputable def row (f i : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ k ∈ ZFSet.omega, p ∈ apply (apply f k) i)
    (ZFSet.prod ZFSet.omega (zfNat 2))

private theorem row_mem (hf : f ∈ V) (hi : i ∈ V) : row f i ∈ V :=
  sep_mem_of_definable (by zfdef) (prod_mem omega_mem (trans omega_mem (zfNat_mem_omega 2)))

namespace Along

private noncomputable abbrev seg (f i : ZFSet.{u}) (n : ℕ) := apply (apply f (zfNat n)) i

variable (h : Along I l a D Z e f) (hi : i ∈ I)
include h hi

private theorem segment (n : ℕ) : seg f i n ∈ rndBinSeqs :=
  apply_mem_codomain (h _ (zfNat_mem_omega n)).1.1 hi

private theorem step (n : ℕ) : Longer Z e (seg f i n) (seg f i (n + 1)) :=
  (h _ (zfNat_mem_omega n)).2.2 i hi

private theorem mono {n m : ℕ} (hn : n ≤ m) : seg f i n ⊆ seg f i m := by
  induction hn with
  | refl => exact fun _ hp ↦ hp
  | @step m _ ih => exact fun _ hp ↦ (h.step hi m).1 (ih hp)

private theorem growth (n : ℕ) : zfNat n ⊆ dom (seg f i n) := by
  induction n with
  | zero => exact fun p hp ↦ (ZFSet.notMem_empty p hp).elim
  | succ n ih =>
    have hs := (h.step hi n).2.1
    obtain ⟨k, hk, hf⟩ := mem_finSeqs.mp (h.segment hi (n + 1))
    have ho : ZFSet.IsOrdinal (dom (seg f i (n + 1))) :=
      (dom_eq_of_isFunc hf).symm ▸ isOrdinal_of_omega hk
    intro p hp
    rcases ZFSet.mem_insert_iff.mp hp with rfl | hp
    · have h₀ : ZFSet.IsOrdinal (dom (seg f i n)) := ho.mem hs
      rcases (isOrdinal_zfNat n).mem_trichotomous h₀ with hlt | he | hgt
      · exact ho.isTransitive.mem_trans hlt hs
      · exact he.symm ▸ hs
      · exact (ZFSet.mem_irrefl _ (ih hgt)).elim
    · exact ho.isTransitive.mem_trans (ih hp) hs

private theorem subset (n : ℕ) : seg f i n ⊆ row f i := by
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp (h.segment hi n)
  intro p hp
  refine ZFSet.mem_sep.mpr ⟨?_, _, zfNat_mem_omega n, hp⟩
  obtain ⟨k, hk, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive.mem_trans hk hm, hb⟩

private theorem isFunc : ZFSet.IsFunc ZFSet.omega (zfNat 2) (row f i) := by
  refine ⟨ZFSet.sep_subset, forall_mem_omega.mpr fun n ↦ ?_⟩
  have hn := h.growth hi (n + 1) (zfNat_mem_iff.mpr n.lt_succ_self)
  obtain ⟨b, hb⟩ := mem_dom.mp hn
  refine ⟨b, h.subset hi (n + 1) hb, fun c hc ↦ ?_⟩
  obtain ⟨-, k, hk, hc⟩ := ZFSet.mem_sep.mp hc
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨_, -, hg⟩ := mem_finSeqs.mp (h.segment hi (max k (n + 1)))
  exact (isFunction_of_isFunc hg).2 _ _ _ (h.mono hi (le_max_left k (n + 1)) hc)
    (h.mono hi (le_max_right k (n + 1)) hb)

/-- Every row is an internal real outside the exceptional set. -/
theorem mem (hf : f ∈ V) (hi' : i ∈ V) (he : IsInjection Z ZFSet.omega e) :
    row f i ∈ cantorRealsIn V \ Z := by
  refine ZFSet.mem_sdiff.mpr ⟨mem_cantorRealsIn.mpr ⟨row_mem hf hi', h.isFunc hi⟩, fun hz ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_omega_iff.mp (apply_mem_codomain he.1 hz)
  refine (h.step hi (n + 1)).2.2 _ hz (h.isFunc hi) ?_ (h.subset hi _)
  rw [hn]
  exact h.growth hi _ (zfNat_mem_iff.mpr n.lt_succ_self)

omit hi

/-- A prohibition would be seen as soon as its row had enough bits. -/
theorem noConflict (hF : ∀ p, p ∈ F ↔ ∃ i ∈ I, p = ZFSet.pair (apply l i) (row f i)) :
    NoConflict a F := by
  intro n _ s hs ha x hx hsub
  obtain ⟨i, hi, he⟩ := (hF _).mp hx
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨k, hk, hg⟩ := mem_finSeqs.mp hs
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  refine (h _ (zfNat_mem_omega k)).1.2.1 i hi s hs ha
    (subset_of_dom_subset (isFunction_of_isFunc (h.isFunc hi)) hsub (h.subset hi k) ?_)
  rw [dom_eq_of_isFunc hg]
  exact h.growth hi k

/-- For each finite stem a single stage decides all its possible conflicts. -/
theorem blocked (hF : ∀ p, p ∈ F ↔ ∃ i ∈ I, p = ZFSet.pair (apply l i) (row f i))
    (hl : ZFSet.IsFunc I ZFSet.omega l) (hD : D ⊆ sepA V) :
    ∀ d ∈ D, ¬ NoConflict d F := by
  intro d hd hc
  obtain ⟨hs, hfin⟩ :=
    (mem_finSubsetsIn_iff (prod_mem omega_mem rndBinSeqs_mem)).mp (hD hd)
  have hb (p) (hp : p ∈ d) : ∀ᶠ k in atTop,
      ∀ n s, p = ZFSet.pair n s → dom s ⊆ zfNat k := by
    obtain ⟨n, -, s, hs, rfl⟩ := ZFSet.mem_prod.mp (hs hp)
    obtain ⟨m, hm, hg⟩ := mem_finSeqs.mp hs
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    refine (eventually_ge_atTop m).mono fun k hk n' s' he ↦ ?_
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [dom_eq_of_isFunc hg]
    exact zfNat_subset_iff.mpr hk
  obtain ⟨k, hk⟩ := (hfin.eventually_all.mpr hb).exists
  obtain ⟨i, hi, s, hs, hds, hu⟩ := (h _ (zfNat_mem_omega k)).1.2.2 d hd
  exact hc _ (apply_mem_codomain hl hi) s hs hds _ ((hF _).mpr ⟨i, hi, rfl⟩)
    (fun _ hp ↦ h.subset hi k (hu (fun _ hm ↦ h.growth hi k (hk _ hds _ _ rfl hm)) hp))

end Along

end TopologyByExample.Forcing.FreeQSet
