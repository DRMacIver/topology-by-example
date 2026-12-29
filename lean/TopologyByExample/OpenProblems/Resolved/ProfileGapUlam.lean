/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Theorems.TinyBundle019
import Mathlib.Tactic

/-!
# Three simultaneous bounds on the countable ordinals

No choice of thresholds for the natural-valued functions on the countable
ordinals can keep all triple intersections of the corresponding sublevel
sets infinite. Use the rows of an Ulam matrix.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.FreeMoscow

@[expose] public noncomputable section


/-- Functions indexing one family of convergent sequences. -/
abbrev Index := OmegaOne → ℕ

private theorem bounded_fibre (b : OmegaOne → ℕ) : ∃ m, {a | b a = m}.Infinite := by
  by_contra! h
  have H : (univ : Set OmegaOne).Countable := by
    refine (countable_iUnion (fun m ↦ (h m).countable)).mono ?_
    exact fun a _ ↦ mem_iUnion.mpr ⟨b a, rfl⟩
  exact not_countable (countable_univ_iff.mp H)

/-- Choose an integer-valued function injective on any fixed countable
initial segment. -/
private theorem enumerate (p : OmegaOne) : ∃ f : Index, InjOn f (Iic p) := by
  classical
  have := (OmegaOne.countable_Iic p).to_subtype
  obtain ⟨e, he⟩ := exists_injective_nat (Iic p)
  refine ⟨fun a ↦ if h : a ≤ p then e ⟨a, h⟩ else 0, fun a ha b hb h ↦ ?_⟩
  change a ≤ p at ha
  change b ≤ p at hb
  simp only [dite_eq_left ha, dite_eq_left hb] at h
  exact congrArg Subtype.val (he h)

/-- Even independent threshold choices in the three positions cannot
prevent a finite simultaneous sublevel set. -/
theorem ulam (b₀ b₁ b₂ : Index → ℕ) : ∃ f g h : Index,
    {p | f p ≤ b₀ f ∧ g p ≤ b₁ g ∧ h p ≤ b₂ h}.Finite := by
  classical
  choose e he using enumerate
  let F (a : OmegaOne) : Index := fun p ↦ e p a
  obtain ⟨m, hm⟩ := bounded_fibre (b₀ ∘ F)
  let a := hm.natEmbedding
  have hh (p : OmegaOne) : {j | (a j).val ≤ p ∧ F (a j).val p ≤ m}.Finite := by
    let s := {j | (a j).val ≤ p ∧ F (a j).val p ≤ m}
    have hi : InjOn (fun j ↦ e p (a j).val) s :=
      fun _ hj _ hk heq ↦ a.injective (Subtype.ext (he p hj.1 hk.1 heq))
    exact (finite_image_iff hi).mp ((finite_Iic m).subset
      (show MapsTo (fun j ↦ e p (a j).val) s (Iic m)
      from fun _ hj ↦ hj.2).image_subset)
  choose g hg using fun p ↦ (hh p).bddAbove
  let j := b₁ g + 1
  let f := F (a j).val
  have hf : b₀ f = m := (a j).property
  obtain ⟨h, hhi⟩ := enumerate (a j).val
  have hu (p : OmegaOne) (hp : f p ≤ b₀ f) (hp' : g p ≤ b₁ g) : p ≤ (a j).val := by
    by_contra! hn
    have hj : j ≤ g p := hg p ⟨hn.le, hp.trans_eq hf⟩
    exact (Nat.lt_succ_self _).not_ge (hj.trans hp')
  refine ⟨f, g, h, ?_⟩
  let s := {p | f p ≤ b₀ f ∧ g p ≤ b₁ g ∧ h p ≤ b₂ h}
  have hi : InjOn h s := hhi.mono fun p hp ↦ hu p hp.1 hp.2.1
  exact (finite_image_iff hi).mp ((finite_Iic (b₂ h)).subset
    (show MapsTo h s (Iic (b₂ h)) from fun _ hp ↦ hp.2.2).image_subset)

end

end TopologyByExample.OpenProblems.Resolved.FreeMoscow
