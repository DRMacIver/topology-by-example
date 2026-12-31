/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofBranches.Fork

/-!
# A perfect matching in a closed set of label pairs

Iterate the binary split, using compactness to choose a point on each path. Both branch
projections are injective on this family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.LindelofBranches

open TopologicalSpace

namespace Thick

/-- The two children of a relation. -/
def child (F : Thick) (b : Bool) : Thick := F.split.choose b

/-- Each infinite binary path follows one side of every split. -/
def descend (F : Thick) (a : Bits) : ℕ → Thick
  | 0 => F
  | n + 1 => (descend F a n).child (a n)

/-- The relations shrink along a path. -/
theorem shrink (F : Thick) (a : Bits) (n : ℕ) :
    (F.descend a (n + 1)).carrier ⊆ (F.descend a n).carrier :=
  (F.descend a n).split.choose_spec.1 _

/-- The relation at step n depends only on bits strictly before n. -/
theorem initial (F : Thick) (a b : Bits) (n : ℕ) (h : ∀ i < n, a i = b i) :
    F.descend a n = F.descend b n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [descend, descend, ih (fun i hi => h i (Nat.lt_succ_of_lt hi)), h n n.lt_succ_self]

/-- Compactness provides a point on every path. -/
theorem limit_exists (F : Thick) (a : Bits) :
    ∃ p, ∀ n, p ∈ (F.descend a n).carrier := by
  have hc (n : ℕ) : IsClosed (F.descend a n).carrier := (F.descend a n).val.isClosed
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n => (F.descend a n).carrier) (F.shrink a)
    (fun n => (F.descend a n).nonempty) (hc 0).isCompact hc
  exact ⟨p, mem_iInter.mp hp⟩

/-- A continuum-sized matching inside the closed relation. -/
theorem matching (F : Thick) :
    ∃ f : Bits → Frame, (∀ a, f a ∈ F.carrier) ∧
      Injective (fun a => (f a).1.1) ∧ Injective (fun a => (f a).2.1) := by
  classical
  choose f hf using F.limit_exists
  have h (a b : Bits) (hab : a ≠ b) : (f a).1.1 ≠ (f b).1.1 ∧ (f a).2.1 ≠ (f b).2.1 := by
    have hn := Function.ne_iff.mp hab
    let n := Nat.find hn
    have hne : a n ≠ b n := Nat.find_spec hn
    have he := F.initial a b n fun i hi => not_not.mp (Nat.find_min hn hi)
    have ha := hf a (n + 1)
    have hb := hf b (n + 1)
    rw [descend, he] at ha
    rw [descend] at hb
    have hg := (F.descend b n).split.choose_spec.2
    cases h1 : a n <;> cases h2 : b n <;> rw [h1] at ha <;> rw [h2] at hb
    · exact (hne (h1.trans h2.symm)).elim
    · exact hg _ ha _ hb
    · exact ⟨(hg _ hb _ ha).1.symm, (hg _ hb _ ha).2.symm⟩
    · exact (hne (h1.trans h2.symm)).elim
  exact ⟨f, fun a => hf a 0, fun a b e => Classical.byContradiction fun ne => (h a b ne).1 e,
    fun a b e => Classical.byContradiction fun ne => (h a b ne).2 e⟩

end Thick

/-- The branch space has size continuum. -/
theorem mk_bits : #Bits = 𝔠 := by simp [Bits]

/-- Avoid any previously reserved set of fewer than continuum many branches. -/
theorem fresh (D : Set Bits) (hd : #D < 𝔠) : ∃ a : Bits, a ∉ D := by
  by_contra! h
  exact hd.not_ge (mk_bits.ge.trans (mk_le_of_injective
    (f := fun x => (⟨x, h x⟩ : D)) (fun _ _ e => congrArg Subtype.val e)))

/-- Both coordinates can simultaneously avoid all previously reserved branches. -/
theorem Thick.fresh_pair (F : Thick) (D : Set Bits) (hd : #D < 𝔠) :
    ∃ p ∈ F.carrier, p.1.1 ∉ D ∧ p.2.1 ∉ D := by
  obtain ⟨f, hf, h1, h2⟩ := F.matching
  obtain ⟨a, ha⟩ := fresh ((fun a => (f a).1.1) ⁻¹' D ∪ (fun a => (f a).2.1) ⁻¹' D)
    ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum
      ((mk_preimage_of_injective _ _ h1).trans_lt hd)
      ((mk_preimage_of_injective _ _ h2).trans_lt hd)))
  exact ⟨f a, hf a, fun h => ha (Or.inl h), fun h => ha (Or.inr h)⟩

end TopologyByExample.OpenProblems.Resolved.LindelofBranches
