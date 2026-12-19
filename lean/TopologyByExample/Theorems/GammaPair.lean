/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaPairTower
public import TopologyByExample.Theorems.GammaPairSeparation

/-!
# Two γ-spaces with non-γ sum under the continuum hypothesis

The argument is adapted from Miller, Tsaban and Zdomskyy,
*Selective covering properties of product spaces, II: γ spaces*,
Theorems 3.2 and 4.2. Here the covers are open,
which permits a single chain of partial sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.GammaPair

open SelectionPrinciples

variable {p : OmegaOne → Pattern}

private theorem side_of_earlier (a : OmegaOne) (b : Bool) :
    side (earlier p a) b ⊆ side (range p) b := by
  intro x hx
  obtain ⟨_, ⟨c, rfl⟩, hc⟩ := mem_iUnion₂.mp hx
  exact mem_biUnion (mem_range_self c.val) hc

private theorem selection_step {a : OmegaOne} {b : Bool} {U : Set Tile}
    (hs : ∀ c d, c < d → (p d).Refines (p c))
    (h : Meets (p a) (earlier p a) (b, U, fun _ ↦ 0))
    (hc : Catches U (side (range p) b)) : Selects U (side (range p) b) := by
  have ht : Catches U (side (earlier p a) b ∪ variants ((p a).point b)) := by
    intro s hf hsub
    exact hc s hf (hsub.trans (union_subset (side_of_earlier a b)
      (fun _ hx ↦ mem_biUnion (mem_range_self a) hx)))
  obtain ⟨t, hU, he⟩ := h.select ht
  refine ⟨t, hU, fun x hx ↦ he x ?_⟩
  obtain ⟨_, ⟨c, rfl⟩, hc⟩ := mem_iUnion₂.mp hx
  rcases lt_trichotomy c a with hca | rfl | hac
  · exact .inl (mem_biUnion (mem_earlier p hca) hc)
  · exact .inr (Pattern.admits_of_variant hc)
  exact .inr ((hs a c hac).admits (Pattern.admits_of_variant hc))

/-- Every opposite pair differs arbitrarily late. -/
theorem opposite {S : Set Pattern} (h : Pattern.Chain S)
    (x : side S false) (y : side S true) (n : ℕ) : ∃ i ≥ n, x.val i ≠ y.val i := by
  obtain ⟨p, hp, hx⟩ := mem_iUnion₂.mp x.property
  obtain ⟨q, hq, hy⟩ := mem_iUnion₂.mp y.property
  rcases h p hp q hq with h' | h'
  · obtain ⟨i, hi, hne⟩ := h'.differ (by decide : true ≠ false) hy hx n
    exact ⟨i, hi, Ne.symm hne⟩
  exact h'.differ (by decide : false ≠ true) hx hy n

/-- Each endpoint itself is on the indicated side. -/
theorem endpoint_mem {S : Set Pattern} {q : Pattern} (hq : q ∈ S) (b : Bool) :
    q.point b ∈ side S b := mem_biUnion hq (show q.point b ∈ variants (q.point b) from
      Eventually.of_forall fun _ ↦ rfl)

/-- The gap requirements prevent the two sides together from being γ. -/
theorem not_gerlitsNagy_sum {S : Set Pattern} (hs : Pattern.Chain S)
    (h : ∀ f : ℕ → ℕ, ∃ q ∈ S, q.Gaps f) :
    ¬GerlitsNagy (side S false ⊕ side S true) := by
  intro hg
  obtain ⟨f, hf⟩ := uniform_separation (opposite hs) hg
  obtain ⟨q, hq, hgap⟩ := h f
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (hf ⟨_, endpoint_mem hq false⟩ ⟨_, endpoint_mem hq true⟩)
  obtain ⟨n, hn, hfree⟩ := hgap N
  obtain ⟨i, hi, hne⟩ := hN n hn
  exact hne (show q.point false i = q.point true i by simp [Pattern.point, hfree i hi.1 hi.2])

/-- Under CH a chain yields two γ-subspaces with arbitrarily sparse differences. -/
theorem exists_pattern_pair (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ S : Set Pattern, Pattern.Chain S ∧ (∀ b, GerlitsNagy (side S b)) ∧
      ∀ f : ℕ → ℕ, ∃ q ∈ S, q.Gaps f ∧ q.Thin f := by
  obtain ⟨p, hs, hc, ht⟩ := exists_tower hCH
  have hγ : ∀ b, GerlitsNagy (side (range p) b) := by
    intro b
    apply gerlitsNagy_of_tiles
    intro U hU
    obtain ⟨a, ha⟩ := ht (b, U, fun _ ↦ 0)
    exact selection_step hs ha hU
  refine ⟨_, hc, hγ, fun f ↦ ?_⟩
  obtain ⟨a, ha⟩ := ht (false, ∅, f)
  exact ⟨p a, mem_range_self a, ha.gaps, ha.thin⟩

/-- Under CH two γ-subspaces of Cantor space have a non-γ sum. -/
theorem exists_pair_subspaces (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ X Y : Set Bits, GerlitsNagy X ∧ GerlitsNagy Y ∧ ¬GerlitsNagy (X ⊕ Y) := by
  obtain ⟨_, hc, hγ, ht⟩ := exists_pattern_pair hCH
  refine ⟨_, _, hγ false, hγ true, not_gerlitsNagy_sum hc fun f ↦ ?_⟩
  obtain ⟨q, hq, hg, _⟩ := ht f
  exact ⟨q, hq, hg⟩

/-- Under CH the Gerlits–Nagy property of Tychonoff spaces is not
preserved by a disjoint union of two summands. -/
theorem exists_pair (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ X Y : Type, ∃ (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      T35Space X ∧ T35Space Y ∧ SelectionPrinciples.GerlitsNagy X ∧
      SelectionPrinciples.GerlitsNagy Y ∧
      ¬SelectionPrinciples.GerlitsNagy (X ⊕ Y) := by
  obtain ⟨X, Y, hx, hy, hxy⟩ := exists_pair_subspaces hCH
  exact ⟨X, Y, inferInstance, inferInstance, inferInstance, inferInstance, hx, hy, hxy⟩

end TopologyByExample.GammaPair
