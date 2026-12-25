/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Bookkeeping.Dense
public import TopologyByExample.Forcing.Cichon.Bookkeeping.LinkedAverage
public import TopologyByExample.Forcing.Cichon.Preparation.Projection

/-!
# A real outside a family of null sets

The generic filter specifies a Cantor real. A condition containing a code
on its side forces the real to avoid every piece at or beyond its threshold.
The dense refinements therefore give one real outside the limsup for every
code in the family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

open Set

namespace TopologyByExample.Forcing.Preparation.Random

variable {B : Type u} {C : Type v} [CompleteBooleanAlgebra B] [CompleteBooleanAlgebra C]
variable {s : Set (RealName B)} {e : CompleteLatticeHom B C} {f : Label s → C}

/-- Read the zero bits from the clopens in the generic filter. -/
def genericReal (f : Label s → C) : RealName C :=
  fun j ↦ NatName.binary (⨆ p, ⨆ _ : ∀ w ∈ p.base, w j = false, f p)

private theorem inconsistent (hf : (step s).Generic e f) {p q : Label s}
    (h : Disjoint p.base q.base) : Disjoint (f p) (f q) := by
  refine disjoint_iff_inf_le.mpr ((hf.directed p q).trans (iSup_le fun r ↦ ?_))
  have hbot : (step s).rel r p ⊓ (step s).rel r q = ⊥ := by
    by_cases hp : (step s).rel r p = ⊥
    · rw [hp, bot_inf_eq]
    by_cases hq : (step s).rel r q = ⊥
    · rw [hq, inf_bot_eq]
    obtain ⟨w, hw⟩ := r.nonempty
    exact (Set.disjoint_left.mp h ((extends_of_rel hp).base hw)
      ((extends_of_rel hq).base hw)).elim
  rw [hbot, map_bot, inf_bot_eq]

private theorem read_bit (hf : (step s).Generic e f) {p : Label s} {j : ℕ} {z : Bool}
    (h : ∀ w ∈ p.base, w j = z) : f p ≤ bitValue (genericReal f) j z := by
  cases z
  · exact le_iSup₂_of_le p h le_rfl
  · apply le_compl_iff_disjoint_right.mpr
    refine disjoint_iSup₂_iff.mpr fun q hq ↦ inconsistent hf (Set.disjoint_left.mpr ?_)
    intro w hw hw'
    exact Bool.noConfusion ((h w hw).symm.trans (hq w hw'))

private theorem disjoint_bit (y : RealName C) (j : ℕ) {z z' : Bool} (h : z ≠ z') :
    Disjoint (bitValue y j z) (bitValue y j z') := by
  cases z <;> cases z' <;> simp_all [bitValue, disjoint_compl_left, disjoint_compl_right]

private theorem read_clopen (hf : (step s).Generic e f) {p : Label s} {c : ClopenPiece}
    (hd : Decides p.base c.1) (h : ¬ (p.base ∩ region c).Nonempty) :
    Disjoint (f p) (clopenValue (genericReal f) c) := by
  obtain ⟨w, hw⟩ := p.nonempty
  refine disjoint_iSup₂_iff.mpr fun v hv ↦ ?_
  have hne : (fun j : Fin c.1 ↦ w j) ≠ v := by
    intro he
    exact h ⟨w, hw, show (fun j : Fin c.1 ↦ w j) ∈ c.2 from he.symm ▸ hv⟩
  obtain ⟨j, hj⟩ := Function.ne_iff.mp hne
  have hj' : f p ≤ bitValue (genericReal f) j (w j) :=
    read_bit hf (fun z hz ↦ hd j j.isLt z hz w hw)
  exact (disjoint_bit (genericReal f) j hj).mono hj' (iInf_le _ j)

private theorem miss_piece (hf : (step s).Generic e f) {p : Label s} {x : s} (hx : x ∈ p.side)
    {n : ℕ} (hn : p.start ≤ n) :
    f p ≤ (hit (mapReal e x.val) (genericReal f) n)ᶜ := by
  refine le_compl_iff_disjoint_right.mpr (disjoint_iSup_iff.mpr fun k ↦ ?_)
  let c := (piece n k).val
  apply Disjoint.mono_left (meet_ready hf ∅ (n + 1) c.1 p)
  refine iSup_disjoint_iff.mpr fun q ↦ iSup_disjoint_iff.mpr fun hq ↦ ?_
  by_cases he : (step s).rel q p = ⊥
  · simp only [he, map_bot, inf_bot_eq, disjoint_bot_left]
  by_cases hw : (q.base ∩ region c).Nonempty
  · have hmiss := (extends_of_rel he).misses x hx n hn hq.2.1 k hw
    exact (hmiss.map e).mono inf_le_right inf_le_left
  · exact (read_clopen hf hq.2.2 hw).mono inf_le_left inf_le_right

/-- The generic real eventually avoids the pieces of every specified code. -/
theorem bound_generic (hf : (step s).Generic e f) (x : s) :
    bound 1 (mapReal e x.val) (genericReal f) := by
  classical
  have h := meet_ready hf {x} 0 0 0
  rw [hf.zero] at h
  refine top_unique (h.trans (iSup₂_le fun p hp ↦ inf_le_of_left_le ?_))
  have hx := hp.1 (Finset.mem_singleton_self x)
  exact le_iSup_of_le p.start (le_iInf₂ fun _ hn ↦ miss_piece hf hx hn)

/-- A small random step supplies a common bound for every family of codes. -/
theorem bounds (s : Set (RealName B)) (e : CompleteLatticeHom B C)
    (f : Label s → C) (hf : (step s).Generic e f) :
    ∃ y : RealName C, ∀ x ∈ s, bound 1 (mapReal e x) y :=
  ⟨genericReal f, fun x hx ↦ bound_generic hf ⟨x, hx⟩⟩

end TopologyByExample.Forcing.Preparation.Random
