/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklyUniformL.Rows

/-!
# Finite neighbourhood witnesses

For each label at its own point take a finite valid packet containing it.
Only the positive part of that label's test needs to be covered.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeaklyUniformL

open Set
open SpecialAronszajn DiamondMetaLindelof

namespace Rules

variable (u : Rules) {b : Stage}

/-- Labels at the same point, up to and including one specified label. -/
def segment (b : Stage) (n : ℕ) := {p ∈ level b | p.2 ≤ n}

theorem segment_finite (b : Stage) (n : ℕ) : (segment b n).Finite := by
  refine ((Set.finite_Iic n).image fun i ↦ (b, i)).subset ?_
  rintro ⟨a, i⟩ ⟨ha, hi⟩
  exact ⟨i, hi, Prod.ext (Eq.symm ha) rfl⟩

theorem positive (b : Stage) (n : ℕ) : u.test (b, n) ∩ u.row b ⊆ u.initial b :=
  fun _ h ↦ u.earlier h.2 h.1.1

theorem row_valid (b : Stage) : u.Valid u.row (u.row b) := by
  let f (n : ℕ) := u.initial b ∪ segment b n
  have hf : Monotone f := by
    intro n m h
    exact union_subset_union_right _ fun _ hp ↦ ⟨hp.1, le_trans hp.2 h⟩
  have he : u.row b = ⋃ n, f n := by
    rw [row_eq]
    apply Subset.antisymm
    · rintro p (hp | hp)
      · exact mem_iUnion.mpr ⟨p.2, Or.inr ⟨hp, le_rfl⟩⟩
      exact mem_iUnion.mpr ⟨0, Or.inl hp⟩
    refine iUnion_subset fun n ↦ ?_
    rintro p (h | h)
    · exact Or.inr h
    exact Or.inl h.1
  rw [he]
  exact Valid.limit hf fun n ↦ (u.initial_valid b).top (u.initial_before b)
    (u.initial_subset b) (u.positive b n)

theorem packet (b : Stage) (n : ℕ) :
    ∃ P : Packet, (b, n) ∈ P.val ∧ P.val ⊆ u.row b ∧ u.Valid u.row P.val := by
  let l := schedule b
  obtain ⟨m, hm⟩ := l.covers u (u.previous b)
    ((u.test_finite (b, n)).inter_of_left (u.row b)) (u.positive b n)
  obtain ⟨hfin, hs, hv⟩ := l.state_spec u (u.previous b) m
  have hi := (l.state_subset u (u.previous b) m).trans (u.initial_subset b)
  refine ⟨⟨_ ∪ segment b n, hfin.union (segment_finite b n)⟩,
    Or.inr ⟨rfl, le_rfl⟩, union_subset hi (fun p h ↦ u.own b h.1), ?_⟩
  exact (u.lift_valid hs hv).top hs hi hm

/-- Each restriction has arbitrarily late opportunities to contribute.
Once a prescribed finite set is present, some finite list of exceptions
suffices to test whether a successful visit is possible. -/
theorem opportunity {a : Stage} (ha : a ≤ b) {w : Set Label}
    (hw : w.Finite) (hlo : w ⊆ u.initial b) :
    ∃ s d : Set Label, s.Finite ∧ d.Finite ∧ w ⊆ s ∧ s ⊆ u.initial b ∧
      u.Valid u.row s ∧ ∀ t, u.Candidate u.row a s t →
        Disjoint (t \ s) d → u.Hit a (u.row b) := by
  let l := schedule b
  let r := u.previous b
  obtain ⟨m, hm⟩ := l.covers u r hw hlo
  obtain ⟨n, hn, he⟩ := l.late a ha m
  have hr (i : Stage) (hi : i < b) : (r i ∩ (u.guide a).extra).Finite := by
    dsimp [r]
    rw [u.old hi]
    exact u.row_extra i a
  obtain ⟨hf, hb, hv⟩ := l.state_spec u r n
  refine ⟨l.state u r n, _, hf, l.finite_ban u r n he hr,
    hm.trans (l.increases u r hn), l.state_subset u r n, u.lift_valid hb hv, ?_⟩
  intro t ht hd
  have hc := ht.changeRows (r' := r) ha hb (fun _ hi ↦ (u.old hi).symm)
  have ok : l.Legal u r n (l.state u r n) t := by
    refine ⟨he.symm ▸ hc, Set.disjoint_left.mpr fun _ hx hy ↦ ?_⟩
    exact Set.disjoint_left.mp hd hx ⟨hy, ht.sparse hx⟩
  have hit := (l.moves u r n).2 t ok
  rw [he] at hit
  exact hit.mono ((l.state_subset u r _).trans (u.initial_subset b))

end Rules

end TopologyByExample.WeaklyUniformL
