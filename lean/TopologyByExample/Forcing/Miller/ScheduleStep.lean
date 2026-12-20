/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.DangerDef
public import TopologyByExample.Forcing.Miller.FibreBasic
public import TopologyByExample.Forcing.TreeIteration.Extract
public import TopologyByExample.Forcing.TreeIteration.Prefix

/-!
# A single successful prefix requirement for Miller approximation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel

attribute [local instance] millerTreeIteration

/-- Availability of a successful extension over an arbitrary stronger prefix
while protecting the current coordinate and finitely many later coordinates. -/
def Step (a : Site.{u}) (x : ZFSet.{u}) : Prop :=
  ∀ s ∈ finSeqs ZFSet.omega, ∀ n : ℕ, ∀ p ∈ a.R.P, a.α ∈ dom p →
    ∀ L : Finset ZFSet.{u}, (∀ ξ ∈ L, ξ ∈ dom p ∧ ξ ∉ a.δ) →
      ∀ r, a.P.Le r (restrict p a.α) →
        ∃ q, Candidate a n L p q ∧ a.P.Le (restrict q a.α) r ∧
          TreeIterKeep a.M a.hα (zfNat n) q p ∧ a.Success x s q

namespace Site

variable (a : Site.{u}) {x s p : ZFSet.{u}}

/-- Success can be arranged densely by prefix replacements while
protecting a prescribed finite set of coordinates on both sides of the site. -/
theorem prefix_step (hxm : x ∈ a.M.carrier) (hxn : IsName a.R.P x)
    (hstep : Step a x) (hs : s ∈ finSeqs ZFSet.omega) (n : ℕ)
    (hp : p ∈ a.R.P) (ha : a.α ∈ dom p)
    (F : Finset ZFSet.{u}) (hF : ∀ ξ ∈ F, ξ ∈ dom p) :
    ∃ q, Candidate a n F p q ∧ ∀ r, a.P.Le r (restrict q a.α) →
      ∃ t, a.P.Le t r ∧ a.Success x s (csIterConcat t a.α q) := by
  classical
  let E := F.filter (fun ξ ↦ ξ ∈ a.α)
  let L := F.filter (fun ξ ↦ ξ ∉ a.α)
  let H := F.filter (fun ξ ↦ ξ ∉ a.δ)
  have hE (ξ) (h : ξ ∈ E) : ξ ∈ dom p ∧ ξ ∈ a.α :=
    ⟨hF ξ (Finset.mem_filter.mp h).1, (Finset.mem_filter.mp h).2⟩
  have hL (ξ) (h : ξ ∈ L) : ξ ∈ dom p ∧ ξ ∉ a.α :=
    ⟨hF ξ (Finset.mem_filter.mp h).1, (Finset.mem_filter.mp h).2⟩
  have hH (ξ) (h : ξ ∈ H) : ξ ∈ dom p ∧ ξ ∉ a.δ :=
    ⟨hF ξ (Finset.mem_filter.mp h).1, (Finset.mem_filter.mp h).2⟩
  let D := ZFSet.sep (a.Success x s) a.R.P
  have hd' : Definable1 a.M.carrier (a.Success x s) :=
    (a.success_def hxm hxn).spec (trans (finSeqs_mem_of_mem omega_mem) hs)
  have hd : D ∈ a.M.carrier := sep_mem_of_definable hd' a.R.P_mem
  have hb (r) (hr : a.P.Le r (restrict p a.α)) :
      ∃ q, a.R.Le q p ∧ a.P.Le (restrict q a.α) r ∧ q ∈ D ∧
        ∀ ξ (hξ : ξ ∈ a.κ), ξ ∈ L → TreeIterKeep a.M hξ (zfNat n) q p := by
    obtain ⟨q, hq, hqr, hk, hsucc⟩ := hstep s hs n p hp ha H hH r hr
    refine ⟨q, hq.1, hqr, ZFSet.mem_sep.mpr ⟨hq.1.mem_left, hsucc⟩, fun ξ hξ hl ↦ ?_⟩
    by_cases he : ξ = a.α
    · subst ξ
      exact hk
    · exact hq.2 ξ hξ (Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hl).1,
        fun h ↦ (ZFSet.mem_insert_iff.mp h).elim he (hL ξ hl).2⟩)
  have hdown (u) (_ : a.R.Le u p) (hu : u ∈ D) (v) (hv : a.R.Le v u) : v ∈ D :=
    ZFSet.mem_sep.mpr ⟨hv.mem_left, Success.mono (ZFSet.mem_sep.mp hu).2 hv⟩
  obtain ⟨q, hq, hk, hh⟩ := treeIter_prefix a.M a.lo a.top a.lower n E L hE hL hp hd hb hdown
  refine ⟨q, ⟨hq, fun ξ hξ hf ↦ hk ξ hξ ?_⟩, fun r hr ↦ ?_⟩
  · by_cases he : ξ ∈ a.α
    · exact Finset.mem_union.mpr (.inl (Finset.mem_filter.mpr ⟨hf, he⟩))
    · exact Finset.mem_union.mpr (.inr (Finset.mem_filter.mpr ⟨hf, he⟩))
  · obtain ⟨t, ht, h⟩ := hh r hr
    exact ⟨t, ht, (ZFSet.mem_sep.mp h).2⟩

end Site

end TopologyByExample.Forcing.MillerApprox
