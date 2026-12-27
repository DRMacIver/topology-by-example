/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchConditions
public import TopologyByExample.Spaces.RankedPHeights

/-!
# Compatible conditions with distinct marked subsets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP

namespace Condition

variable {I A : Type}

/-- Prescribe selected old sets and bound the sets on a given alphabet. -/
def Clean (p : Condition I) (D : Set I) (F : Set (Set I)) : Prop :=
  F ⊆ p.marks ∧ ∀ b ∈ p.marks, b ⊆ D → b ∈ F

/-- Letters mentioned on either side of a condition. -/
def used (p : Condition I) : Set I := p.letters ∪ ⋃₀ p.marks

theorem used_countable (p : Condition I) : p.used.Countable :=
  p.count_letters.union (p.count_marks.sUnion fun _ hb ↦ (p.good hb).1)

theorem representatives (f : A → Condition I) (K : Set I) :
    ∃ L : Set I, (K.Countable → #L ≤ 𝔠) ∧ ∀ D ∈ parts K, ∀ F ∈ parts (parts K),
      ∀ a, (f a).Clean D F → ∃ b, (f b).Clean D F ∧ (f b).used ⊆ L := by
  let T := {t : parts K × parts (parts K) | ∃ a, (f a).Clean t.1.val t.2.val}
  choose g hg using fun t : T ↦ t.property
  refine ⟨⋃ t, (f (g t)).used, fun hk ↦ ?_, fun D hd F hF a ha ↦ ?_⟩
  · have hT : #T ≤ 𝔠 := by
      apply (mk_set_le T).trans
      simp only [mk_prod, lift_id]
      have h := parts_le (countable_le hk)
      exact (mul_le_mul' h (parts_le h)).trans_eq (mul_eq_self aleph0_le_continuum)
    exact family_le hT fun t ↦ countable_le (f (g t)).used_countable
  let t : T := ⟨(⟨D, hd⟩, ⟨F, hF⟩), a, ha⟩
  exact ⟨g t, hg t, subset_iUnion (fun x ↦ (f (g x)).used) t⟩

/-- More than continuum many conditions with distinct distinguished
marks contain two with a common strengthening. -/
theorem pair (f : A → Condition I) (b : A → Set I) (hi : Function.Injective b)
    (hb : ∀ a, b a ∈ (f a).marks) (hl : 𝔠 < #A) :
    ∃ a c : A, a ≠ c ∧ ∃ r, r ≤ f a ∧ r ≤ f c := by
  choose g hsize hg using representatives f
  obtain ⟨M, hm, hM⟩ := closed_hull g hsize
  obtain ⟨a, ha⟩ : ∃ a, ¬ b a ⊆ M := by
    by_contra! h
    let u (a : A) : parts M := ⟨b a, ((f a).good (hb a)).1, h a⟩
    have hu : Function.Injective u := fun _ _ he ↦ hi (congrArg Subtype.val he)
    exact hl.not_ge ((mk_le_of_injective hu).trans (parts_le hm))
  let p := f a
  let D := p.letters ∩ M
  let F := {s ∈ p.marks | s ⊆ M}
  let K := D ∪ ⋃₀ F
  have hd : D.Countable := p.count_letters.mono inter_subset_left
  have hF : F.Countable := p.count_marks.mono (sep_subset _ _)
  have hf : F ⊆ parts K := fun s hs ↦
    ⟨(p.good hs.1).1, (subset_sUnion_of_mem hs).trans subset_union_right⟩
  have hk : K ∈ parts M := ⟨hd.union (hF.sUnion fun _ hs ↦ (p.good hs.1).1),
    union_subset inter_subset_right (sUnion_subset fun _ hs ↦ hs.2)⟩
  have hclean : p.Clean D F := ⟨sep_subset _ _, fun s hs h ↦ ⟨hs, h.trans inter_subset_right⟩⟩
  obtain ⟨c, hc, ht⟩ := hg K D ⟨hd, subset_union_left⟩ F ⟨hF, hf⟩ a hclean
  have hsub := ht.trans (hM K hk)
  have hc' : ∀ s ∈ (f c).marks, s ⊆ M :=
    fun _ hs ↦ (subset_sUnion_of_mem hs).trans (subset_union_right.trans hsub)
  refine ⟨a, c, fun he ↦ ha (he.symm ▸ hc' _ (hb c)), compatible ?_ ?_⟩
  · exact fun s hs h ↦ hc.1 ⟨hs, h.trans (subset_union_left.trans hsub)⟩
  exact fun s hs h ↦ (hc.2 s hs (subset_inter h (hc' s hs))).1

end Condition

end TopologyByExample.ThinBranch
