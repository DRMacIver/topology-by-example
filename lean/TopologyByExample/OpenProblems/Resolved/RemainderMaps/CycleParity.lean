/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Resolved.RemainderStars
public import TopologyByExample.Theorems.TinyBundle058
public import TopologyByExample.Theorems.SparseTwin003

/-!
# Alternating clopen colours for permutations of the remainder

A rotation of even blocks interchanges a clopen set with its complement.
Any conjugate inherits this property. On the other hand every clopen
subset of the remainder is represented by a set of natural numbers, so
a rotation with infinitely many odd blocks cannot have the property.

The verification of the cycle spectrum follows the argument in
`Solutions.PfaOca.AutConjugacy`, written by Claude (Anthropic's AI
model) under the direction of David R. MacIver. The description of clopen
subsets is from `RemainderStars`, by Deklan Webster. The result also follows
from Theorem 5.5 of W. Brian and I. Farah, *Conjugating trivial automorphisms
of P(N)/Fin* (arXiv:2410.08789).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open TopologyByExample.BlockPerm TopologyByExample.BetaNatPerm
open scoped Fin.NatCast Fin.CommRing

namespace TopologyByExample.OpenProblems.Resolved.CycleParity

open QagtPartQ3 RemainderStars

/-- Block m has length c times m + 1, with the addition performed first. -/
def last (c m : ℕ) := c * (m + 1) - 1

theorem length_eq {c : ℕ} (hc : 0 < c) (m : ℕ) : last c m + 1 = c * (m + 1) :=
  Nat.sub_add_cancel (Nat.mul_pos hc (Nat.succ_pos _))

theorem spectrum {c : ℕ} (hc : 0 < c) :
    HasExactCycleSpectrum (blockPerm (last c)) {k : ℕ | ∃ n : ℕ, 0 < n ∧ k = c * n} := by
  have hinj : Injective (last c) := by
    intro a b h
    have hi : c * (a + 1) = c * (b + 1) := by
      rw [← length_eq hc, ← length_eq hc b, h]
    exact Nat.succ.inj (Nat.eq_of_mul_eq_mul_left hc hi)
  obtain ⟨h1, h2, h3⟩ := blockPerm_spectrum hinj
  refine ⟨h1, fun x ↦ ?_, ?_⟩
  · obtain ⟨m, hm⟩ := h2 x
    exact ⟨m + 1, Nat.succ_pos _, hm.trans (length_eq hc m)⟩
  · rintro _ ⟨_ | m, hn, rfl⟩
    · exact (lt_irrefl _ hn).elim
    obtain ⟨x, hx, hz⟩ := h3 m
    exact ⟨x, hx.trans (length_eq hc m), fun z h ↦ hz z (h.trans (length_eq hc m).symm)⟩

theorem alternating :
    ∃ A : Set BetaNatRemainder, IsClopen A ∧
      ∀ u, permHomeo (blockPerm (last 2)) u ∈ A ↔ u ∉ A := by
  let colour (z : Blk (last 2)) := z.2.val % 2 = 0
  let E := {x : ℕ | colour ((enc (last 2)).symm x)}
  have he : blockPerm (last 2) ⁻¹' E = Eᶜ := by
    ext x
    obtain ⟨m, i, rfl⟩ := exists_enc (l := last 2) x
    simp only [E, mem_preimage, mem_ofPred_eq, blockPerm_enc, Equiv.symm_apply_apply,
      mem_compl_iff]
    change (i + 1).val % 2 = 0 ↔ ¬ i.val % 2 = 0
    have hi := i.isLt
    have h := length_eq (c := 2) (by decide) m
    rw [Fin.val_add_one]
    split
    · rename_i he
      have hv := congrArg Fin.val he
      rw [Fin.val_last] at hv
      omega
    · omega
  refine ⟨star E, isClopen_star E, fun u ↦ ?_⟩
  change E ∈ u.val.map (blockPerm (last 2)) ↔ E ∉ u.val
  rw [Ultrafilter.mem_map, he, Ultrafilter.compl_mem_iff_notMem]

theorem finite_exceptions {π : Equiv.Perm ℕ} {A : Set BetaNatRemainder}
    (ha : IsClopen A) (h : ∀ u, permHomeo π u ∈ A ↔ u ∉ A) :
    ∃ S : Set ℕ, ∃ F : Set ℕ, F.Finite ∧ ∀ n ∉ F, π n ∈ S ↔ n ∉ S := by
  obtain ⟨S, rfl⟩ := exists_star_eq ha
  have he : star (π ⁻¹' S) = star Sᶜ := by
    rw [star_compl]
    ext u
    exact h u
  refine ⟨S, _, (star_subset_iff.mp he.le).union (star_subset_iff.mp he.ge), fun n hn ↦ ?_⟩
  exact ⟨fun h h' ↦ hn (.inl ⟨h, not_not.mpr h'⟩), fun h ↦
    by_contra fun h' ↦ hn (.inr ⟨h, h'⟩)⟩

/-- A clopen colour on the remainder cannot alternate on infinitely many odd blocks. -/
theorem no_alternation {A : Set BetaNatRemainder} (ha : IsClopen A) :
    ¬ ∀ u, permHomeo (blockPerm (last 3)) u ∈ A ↔ u ∉ A := by
  intro h
  obtain ⟨S, F, hf, hs⟩ := finite_exceptions ha h
  have hi : (range fun t : ℕ ↦ 2 * t).Infinite :=
    infinite_range_of_injective fun a b h ↦ by omega
  obtain ⟨_, ⟨t, rfl⟩, ht⟩ := exists_block_avoiding (l := last 3) hf hi
  let f : ℕ → ℕ := blockPerm (last 3)
  let x := enc (last 3) ⟨2 * t, 0⟩
  have ho (k : ℕ) : f^[k+1] x ∈ S ↔ f^[k] x ∉ S := by
    rw [iterate_succ_apply']
    apply hs
    unfold f x
    rw [blockPerm_iter]
    exact ht _
  have he (k : ℕ) : f^[2*k] x ∈ S ↔ x ∈ S := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Nat.mul_succ, ho (2*k+1), ho (2*k), not_not, ih]
  have hr : f^[2*(3*t+1)+1] x = x := by
    rw [show 2*(3*t+1)+1 = last 3 (2*t) + 1 by
      rw [length_eq (by decide)]
      omega]
    unfold x f
    rw [blockPerm_iter]
    simp
  have hbad := ho (2*(3*t+1))
  rw [hr, he (3*t+1)] at hbad
  exact iff_not_self hbad

/-- The two specified cycle spectra yield nonconjugate actions in ZFC. -/
theorem not_conjugate : ¬ HartVanMillEvenAndTripleCyclePermsConjugateCh := by
  intro h
  let a := blockPerm (last 2)
  let b := blockPerm (last 3)
  obtain ⟨g, hg⟩ := h a b (permHomeo a) (permHomeo b) (spectrum (by decide))
    (spectrum (by decide)) (fun _ ↦ rfl) (fun _ ↦ rfl)
  obtain ⟨A, ha, hflip⟩ := alternating
  apply no_alternation (ha.preimage g.symm.continuous)
  intro u
  change g.symm (permHomeo b u) ∈ A ↔ g.symm u ∉ A
  rw [← hg, Homeomorph.trans_apply, Homeomorph.trans_apply, g.symm_apply_apply]
  exact hflip _

/-- The failure also holds in every model of CH. -/
theorem not_conjugate_ch (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ HartVanMillEvenAndTripleCyclePermsConjugateChConditional :=
  fun hh ↦ not_conjugate (hh h)

end TopologyByExample.OpenProblems.Resolved.CycleParity
