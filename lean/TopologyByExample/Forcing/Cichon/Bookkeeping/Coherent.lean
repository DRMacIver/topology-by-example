/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Bookkeeping.Ultra
public import TopologyByExample.Forcing.Cichon.Preparation.Restriction

/-!
# Sampling coherent ultralimits on overlapping windows

Each window projects its test to the common part. The shared ultralimit
finds one index at which both projections hold together. The reductions
record actual extensions, so the resulting assignment can also be used
to meet additional constraints outside the two windows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.Preparation.Engine

open Assignment

variable {I : Type u} {L : Type v} [Zero L] {d : Layout I} {E : Engine d L}
variable {s t v : Window d}

/-- Ultralimits on nested windows agree on all old sequences. -/
def Coherent (h : s ≤ t) (U : Ultra (E.Val s)) (V : Ultra (E.Val t)) : Prop :=
  ∀ x : ℕ → E.Val s, V (fun n ↦ E.emb h (x n)) = E.emb h (U x)

theorem Coherent.refl (U : Ultra (E.Val s)) : Coherent le_rfl U U := by
  intro x
  simp only [emb_refl]

theorem Coherent.trans {h : s ≤ t} {k : t ≤ v}
    {U : Ultra (E.Val s)} {V : Ultra (E.Val t)} {W : Ultra (E.Val v)}
    (hU : Coherent h U V) (hV : Coherent k V W) : Coherent (h.trans k) U W := by
  intro x
  simp only [← emb_emb h k]
  exact (hV (fun n ↦ E.emb h (x n))).trans (congrArg (E.emb k) (hU x))

private def reductions (_h : s ≤ t) (a : E.Val t) (z p : Assignment I L) : E.Val s :=
  ⨆ y, ⨆ _ : E.basic t y ≤ a ∧ E.Le t y z ∧ E.Le t y p, E.basic s y

private theorem reductions_cover (h : s ≤ t) (a : E.Val t) (z p : Assignment I L) :
    a ⊓ E.basic t z ⊓ E.basic t p ≤ E.emb h (reductions h a z p) := by
  refine RO.le_iff.mpr fun w hw ↦ basic_le.mp (basic_le_of_dense fun r hr ↦ ?_)
  have hb := hr.basic.trans (basic_le.mpr hw)
  obtain ⟨x, hxr, hxp⟩ := RO.mem_principal_iff.mp (basic_le.mp (hb.trans inf_le_right)) r le_rfl
  have hx := (Le.basic hxr).trans (hb.trans inf_le_left)
  obtain ⟨y, hyx, hyz⟩ := RO.mem_principal_iff.mp (basic_le.mp (hx.trans inf_le_right)) x le_rfl
  have hy := (Le.basic hyx).trans (hx.trans inf_le_left)
  exact ⟨y, Le.trans hyx hxr, (basic_emb h).mpr
    (le_iSup₂_of_le y ⟨hy, hyz, Le.trans hyx hxp⟩ le_rfl)⟩

private theorem reductions_limit {h : s ≤ t}
    {U : Ultra (E.Val s)} {V : Ultra (E.Val t)} (hU : Coherent h U V)
    {a : ℕ → E.Val t} {z : Assignment I L} {p : ℕ → Assignment I L}
    (ha : E.basic t z ≤ V a) (hp : E.basic t z ≤ V (fun n ↦ E.basic t (p n))) :
    E.basic s z ≤ U (fun n ↦ reductions h (a n) z (p n)) := by
  apply (basic_emb h).mp
  rw [← hU]
  refine le_trans ?_ (V.mono fun n ↦ reductions_cover h (a n) z (p n))
  rw [V.inf, V.inf, V.const_apply]
  exact le_inf (le_inf ha le_rfl) hp

private theorem merge_reductions {a : E.Val s} {b : E.Val t} {z p : Assignment I L}
    (h : reductions (inf_le_left (a := s) (b := t)) a z p ⊓
      reductions inf_le_right b z p ≠ ⊥) :
    ∃ u, E.basic s u ≤ a ∧ E.basic t u ≤ b ∧ E.Le (s ⊔ t) u z ∧ E.Le (s ⊔ t) u p := by
  have hex : ∃ x, (E.basic s x ≤ a ∧ E.Le s x z ∧ E.Le s x p) ∧
      ∃ y, (E.basic t y ≤ b ∧ E.Le t y z ∧ E.Le t y p) ∧
      E.basic (s ⊓ t) x ⊓ E.basic (s ⊓ t) y ≠ ⊥ := by
    by_contra! hn
    apply h
    unfold reductions
    simp only [iSup_inf_eq]
    simp only [inf_iSup_eq]
    exact bot_unique (iSup₂_le fun x hx ↦ iSup₂_le fun y hy ↦ (hn x hx y hy).le)
  obtain ⟨x, ⟨hxa, hxz, hxp⟩, y, ⟨hyb, hyz, hyp⟩, hxy⟩ := hex
  obtain ⟨w, hwx, hwy⟩ := basic_refine hxy
  obtain ⟨r, hrw, hry⟩ := RO.mem_principal_iff.mp (basic_le.mp hwy) w le_rfl
  let x' := splice (↑(s ⊓ t) : Set I) r x
  have hx' : E.Le s x' x := splice_mono (Le.trans hrw hwx)
  have hr' : E.Le (s ⊓ t) x' y := (splice_le_left (s ⊓ t) r x).trans hry
  let u := splice s x' y
  have hu : E.Le s u x := (splice_le_left s x' y).trans hx'
  have hv : E.Le t u y := splice_le hr'
  exact ⟨u, hu.basic.trans hxa, hv.basic.trans hyb,
    le_sup.mpr ⟨hu.trans hxz, hv.trans hyz⟩, le_sup.mpr ⟨hu.trans hxp, hv.trans hyp⟩⟩

/-- Coherent tests can be realised simultaneously arbitrarily far out.
The assignment is an actual strengthening of z and the selected p on both windows. -/
theorem coherent_samples {U : Ultra (E.Val s)} {V : Ultra (E.Val t)}
    {W : Ultra (E.Val (s ⊓ t))} (hU : Coherent inf_le_left W U)
    (hV : Coherent inf_le_right W V) {a : ℕ → E.Val s} {b : ℕ → E.Val t}
    {z : Assignment I L} {p : ℕ → Assignment I L}
    (ha : E.basic s z ≤ U a) (hb : E.basic t z ≤ V b)
    (hp : E.basic s z ≤ U (fun n ↦ E.basic s (p n)))
    (hp' : E.basic t z ≤ V (fun n ↦ E.basic t (p n))) (k : ℕ) :
    ∃ n ≥ k, ∃ u, E.basic s u ≤ a n ∧ E.basic t u ≤ b n ∧
      E.Le (s ⊔ t) u z ∧ E.Le (s ⊔ t) u (p n) := by
  have h := le_inf (reductions_limit hU ha hp) (reductions_limit hV hb hp')
  rw [← W.inf] at h
  obtain ⟨n, hn, hne⟩ := W.positive (fun he ↦ basic_ne_bot E _ z (bot_unique (h.trans he.le))) k
  exact ⟨n, hn, merge_reductions hne⟩

/-- The background consistency test from the joint ultralimit extension
criterion holds whenever both ultralimits agree with the one on the overlap. -/
theorem coherent_consistent (hs : s ≤ v) (ht : t ≤ v)
    {U : Ultra (E.Val s)} {V : Ultra (E.Val t)} {W : Ultra (E.Val (s ⊓ t))}
    (hU : Coherent inf_le_left W U) (hV : Coherent inf_le_right W V)
    (a : ℕ → E.Val s) (b : ℕ → E.Val t) (x : E.Val v) (k : ℕ)
    (h : x ⊓ E.emb hs (U a) ⊓ E.emb ht (V b) ≠ ⊥) :
    ∃ n ≥ k, x ⊓ E.emb hs (a n) ⊓ E.emb ht (b n) ≠ ⊥ := by
  obtain ⟨z, hz⟩ := exists_basic h
  have hx := hz.trans inf_le_left
  have ha := (basic_emb hs).mp (hx.trans inf_le_right)
  have hb := (basic_emb ht).mp (hz.trans inf_le_right)
  obtain ⟨n, hn, u, hu, hv, huz, _⟩ := coherent_samples (p := fun _ ↦ 0) hU hV ha hb
    (by rw [U.const_apply]; exact le_zero.basic)
    (by rw [V.const_apply]; exact le_zero.basic) k
  let r := splice (↑(s ⊔ t) : Set I) u z
  have hr : E.Le (s ⊔ t) r u := splice_le_left _ _ _
  have hxr : E.basic v r ≤ x := (Le.basic (splice_mono huz)).trans (hx.trans inf_le_left)
  have hs' := (basic_emb hs).mpr ((hr.mono le_sup_left).basic.trans hu)
  have ht' := (basic_emb ht).mpr ((hr.mono le_sup_right).basic.trans hv)
  exact ⟨n, hn, fun he ↦ basic_ne_bot E v r
    (bot_unique ((le_inf (le_inf hxr hs') ht').trans he.le))⟩

end TopologyByExample.Forcing.Preparation.Engine
