/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Compression
public import TopologyByExample.Spaces.Hoehn.Parity
public import TopologyByExample.Spaces.Hoehn.ReadRanks

/-!
# Contracting the line ranks across a fold

The two end markers distinguish the old vertices from the internal vertices
of every expanded edge. Deleting unused positions gives a single step on each
old edge. The rigidity of two readings then determines the arm from the two
compressed ranks. Straight passages retain the radial bound, since their two
expanded walks approach the terminal marker from opposite directions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open OdSpace

namespace Ranks

variable {n : ℕ} {F : T → T} {x y z v : T} {a d : Arm} {t u : ℝ}
  (R : Ranks (fold n ∘ F))

/-- The ranks retained in the contraction. -/
def occupied (k : ℕ) : Prop := ∃ x, Reach F x ∧ R.r x = k

/-- Ranks on the old component after deleting the intervening positions. -/
def smaller (x : T) : ℕ := compress R.occupied (R.r x)

theorem smaller_inj (hx : Reach F x) (hy : Reach F y) (h : R.smaller x = R.smaller y) :
    R.r x = R.r y := compress_inj (S := R.occupied) ⟨_, hx, rfl⟩ ⟨_, hy, rfl⟩ h

private theorem hub_ne_outer (hx : Reach F x) (hy : Reach F y) (he : F x = origin 5)
    (ha : Outer (F y) a) : R.r x ≠ R.r y := by
  have h : Outer ((fold n ∘ F) x) initial := by
    rw [comp_apply, he, fold_origin]
    exact outer_tip _
  intro he'
  have hi := R.respect (hx.expand _) (hy.expand _) he' h
  exact (show initial ≠ terminal by decide) (hi.unique (ha.fold n))

private theorem gap (hF : Special (F (origin 5))) (hx : Reach F x)
    (e : Traversal F x y d t) :
    Gap R.occupied (fun k ↦ R.r (e.walk n k)) (2 * last n d) := by
  have hl := last_large n d
  have hy := hx.step e.edge
  refine ⟨by omega, ?_, ?_, ?_, ?_, fun _ hj ↦ e.walk_adj hx R hj⟩
  · simp only [e.walk_zero]
    exact ⟨_, hy, rfl⟩
  · simp only [e.walk_end]
    exact ⟨_, hx, rfl⟩
  · simp only [e.walk_zero, e.walk_end]
    exact (R.hub_ne_outer hx hy e.hub e.outer).symm
  · rintro j hj hj' ⟨z, hz, he⟩
    have ho (i : Arm) (hi : Outer ((fold n ∘ F) z) i) :
        Outer ((fold n ∘ F) (e.walk n j)) i :=
      R.respect (hz.expand _) (e.walk_reach hx hj'.le) he hi
    have hnot (i : Arm) (hi : Outer ((fold n ∘ F) z) i)
        (hc : i = initial ∨ i = terminal) : False := by
      have h := ho i hi
      have hk : j / 2 < last n d := by omega
      rcases show j = 2 * (j / 2) ∨ j = 2 * (j / 2) + 1 by omega with he' | he'
      · rw [he'] at h
        have hcol := (e.walk_outer hk.le).unique h
        have hin := word_internal (show 0 < j / 2 by omega) hk
        exact hc.elim (fun hi' ↦ hin.2 (hcol.trans hi')) (fun hi' ↦ hin.1 (hcol.trans hi'))
      · rw [he'] at h
        exact h.ne_origin (e.walk_left hk).hub
    rcases (hz.special hF).fold n with h | h
    · exact hnot _ h (.inl rfl)
    · exact hnot _ h (.inr rfl)

private theorem sides (hF : Special (F (origin 5))) (hx : Reach F x)
    (e : Traversal F x y d t) :
    (R.r (e.walk n 1) = R.r y + 1 ∧ R.r (e.walk n 2) = R.r y + 2 ∧
      R.smaller x = R.smaller y + 1) ∨
    (R.r (e.walk n 1) + 1 = R.r y ∧ R.r (e.walk n 2) + 2 = R.r y ∧
      R.smaller x + 1 = R.smaller y) := by
  simpa only [smaller, e.walk_zero, e.walk_end] using (R.gap hF hx e).sides

private theorem smaller_step (hF : Special (F (origin 5))) (hx : Reach F x) (he : Edge F x y) :
    Neighbor (R.smaller x) (R.smaller y) := by
  obtain ⟨_, _, ⟨e⟩⟩ := he
  simpa only [smaller, e.walk_zero, e.walk_end] using (R.gap hF hx e).adjacent.symm

private theorem same_arm (hF : Special (F (origin 5))) (hx : Reach F x) (hz : Reach F z)
    (e : Traversal F x y d t) (e' : Traversal F z v a u)
    (hm : min (R.smaller x) (R.smaller y) = min (R.smaller z) (R.smaller v)) : d = a := by
  have hne : R.smaller x ≠ R.smaller v :=
    fun h ↦ R.hub_ne_outer hx (hz.step e'.edge) e.hub e'.outer
      (R.smaller_inj hx (hz.step e'.edge) h)
  have h₁ := R.sides hF hx e
  have h₂ := R.sides hF hz e'
  have he := R.smaller_inj (hx.step e.edge) (hz.step e'.edge) (by omega)
  exact e.rigid hx R e' hz he (by omega)

private def pairs (hF : Special (F (origin 5))) : PairRanks F where
  r := R.smaller
  step hx he := R.smaller_step hF hx he
  same hx hz he he' hm hd := by
    obtain ⟨_, _, ⟨e⟩⟩ := he
    obtain ⟨_, _, ⟨e'⟩⟩ := he'
    rw [hd.unique e.outer, R.same_arm hF hx hz e e' hm]
    exact e'.outer

include R

/-- The single-fold contraction theorem. -/
theorem contract (hF : Special (F (origin 5))) : Nonempty (Ranks F) := by
  refine ⟨⟨R.smaller, fun hx he ↦ R.smaller_step hF hx he,
    fun hx hy he hi ↦ (R.pairs hF).respect hx hy he hi, ?_⟩⟩
  intro a b c v d s t ha hv he he' hne heq hs ht hb hv'
  have hr := ha.step he
  have hc := hr.back he'
  have heq' := R.smaller_inj hv hr heq
  obtain ⟨i, _, ⟨e⟩⟩ := he
  obtain ⟨j, _, ⟨e'⟩⟩ := he'
  have hs₁ := R.sides hF ha e
  have hs₂ := R.sides hF hc e'
  have hn : R.r (e.walk n 1) ≠ R.r (e'.walk n 1) := by omega
  have h₁ := e.walk_left (n := n) (j := 0) (by have := last_large n i; omega)
  have h₂ := e'.walk_left (n := n) (j := 0) (by have := last_large n j; omega)
  simp only [Nat.mul_zero, Nat.zero_add, Traversal.walk_zero] at h₁ h₂
  exact R.radial (d := terminal) ((hr.expand _).back h₁) (hv.expand _) h₁ h₂ hn heq' hs ht
    (by rw [comp_apply, hb, fold_tail _ _ (tail_mem hs)])
    (by rw [comp_apply, hv', fold_tail _ _ (tail_mem ht)])

end Ranks

end TopologyByExample.Hoehn
