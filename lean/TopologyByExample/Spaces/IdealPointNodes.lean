/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointDigits

/-!
# Coding all finite words and their limits

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

open RankedSupports Copies

namespace Grid

variable (G : Grid)

private theorem set_rank {n : ℕ} {T : Set (ℕ × ℕ)} (d : Label) (hd : d ∈ G.key n '' T) :
    rank d < G.level ∧ RankedIdeal.Valid d := by
  obtain ⟨p, -, rfl⟩ := hd
  exact ⟨G.bound _, (G.cell _).property⟩

theorem finite_node (n : ℕ) (T : Finset (ℕ × ℕ)) :
    ∃ a : Index, rank a.val = succ G.level ∧ supp a.val = G.key n '' (T : Set (ℕ × ℕ)) := by
  have hf := T.finite_toSet.image (G.key n)
  refine admit_at hf.countable ?_ (fun _ _ ↦ ⟨_, hf, fun _ h _ ↦ h⟩)
  intro d hd
  obtain ⟨h, hv⟩ := G.set_rank d hd
  exact ⟨h.trans (lt_succ _), hv⟩

/-- Label for the first k entries of a sequence. -/
def node (n : ℕ) (f : ℕ → ℕ) (k : ℕ) : Index :=
  (G.finite_node n (digits f k)).choose

theorem node_rank (n f k) : rank (G.node n f k).val = succ G.level :=
  (G.finite_node n (digits f k)).choose_spec.1

theorem node_supp (n f k) :
    supp (G.node n f k).val = G.key n '' stripOf f (Iio k) := by
  simpa [node, digits] using (G.finite_node n (digits f k)).choose_spec.2

theorem key_mem (n f k i j) :
    G.key n (i, j + 1) ∈ supp (G.node n f k).val ↔ i < k ∧ j ≤ f i := by
  rw [G.node_supp, (G.key_inj n).mem_set_image]
  simp [stripOf]

theorem node_inj (n f) : Injective (G.node n f) := by
  have h {i j : ℕ} (hij : i < j) : G.node n f i ≠ G.node n f j := by
    intro he
    have hm := (G.key_mem n f j i 0).mpr ⟨hij, Nat.zero_le _⟩
    rw [← he, G.key_mem] at hm
    exact lt_irrefl i hm.1
  exact fun i j he ↦ le_antisymm (le_of_not_gt fun l ↦ h l he.symm)
    (le_of_not_gt fun l ↦ h l he)

theorem node_columns {m n : ℕ} {f g : ℕ → ℕ} {k l : ℕ}
    (he : G.node n f k = G.node m g l) : n = m := by
  have hm : G.key n (0, 0) ∈ supp (G.node n f k).val := by
    rw [G.node_supp]
    exact mem_image_of_mem _ (mem_insert _ _)
  rw [he, G.node_supp] at hm
  obtain ⟨p, _, hp⟩ := hm
  exact congrArg Prod.fst (G.inj (Subtype.ext hp.symm))

theorem branch_limit (n : ℕ) (f : ℕ → ℕ) :
    ∃ a : Index, rank a.val = G.level ∧ supp a.val = G.key n '' stripOf f univ := by
  refine admit_at ((to_countable _).image _) (G.set_rank) (fun b _ ↦ sparse_marks ?_ b)
  intro j
  refine ((strip_finite f (finite_Iic j)).image (G.key n)).subset ?_
  rintro _ ⟨⟨p, hp, rfl⟩, hn⟩
  refine ⟨p, ?_, rfl⟩
  rcases hp with he | hp
  · exact Or.inl he
  refine Or.inr ⟨show p.1 ≤ j from le_of_not_gt fun h ↦ hn ?_, hp.2⟩
  unfold key
  rw [G.eqn]
  exact mem_image_of_mem mark (mem_Iio.mpr h)

end Grid

end Ranked.Tree

end TopologyByExample.IdealPoint
