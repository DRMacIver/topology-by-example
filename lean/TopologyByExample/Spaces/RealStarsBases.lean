/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RealStars
public import TopologyByExample.Theorems.BasisMultiplicityDiscrete
import TopologyByExample.Theorems.BasisMultiplicityProducts

/-!
# Discrete layers of basic neighbourhoods in real stars

The neighbourhoods of the roots form a discrete family at each depth.
For the arms and rows one fixes both depths of the edge, so a deeper
neighbourhood at a root misses the entire layer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.RealStars

open Node Leaf Space

variable {v : Bool}

open BasisMultiplicity TopologicalSpace

private theorem discrete_range {I J : Type} (f : I → Set (Space v)) (g : I → J)
    (hg : Function.Injective g) (label : Space v → J)
    (h : ∀ x, ∃ V ∈ 𝓝 x, ∀ y ∈ V, ∀ i, y ∈ f i → label x = g i) :
    Limited .neighbourhood .one (range f) := by
  intro x
  obtain ⟨V, hv, hm⟩ := h x
  refine ⟨V, hv, ?_⟩
  change {U ∈ range f | (U ∩ V).Nonempty}.Subsingleton
  rintro _ ⟨⟨i, rfl⟩, y, hy, hy'⟩ _ ⟨⟨j, rfl⟩, z, hz, hz'⟩
  exact congrArg f (hg ((hm y hy' i hy).symm.trans (hm z hz' j hz)))

private noncomputable def label : Space v → ℝ
  | node (root x) => x
  | node (arm e b) => e.atSide b
  | leaf (single x) => x
  | leaf (row e (some b) _) => e.atSide b
  | leaf (row _ none _) => 0

private theorem roots (f : ℝ → Set (Space v))
    (h : ∀ x, f x ⊆ insert (leaf (single x)) (basic v (root x) 0)) :
    Limited .neighbourhood .one (range f) := by
  have label_of_mem (x : ℝ) (z : Space v) (hz : z ∈ f x) : label z = x := by
    rcases h x hz with rfl | hz
    · rfl
    cases z with
    | node p => rw [node_mem] at hz; rw [hz]; rfl
    | leaf a =>
      rw [leaf_mem] at hz
      cases a with
      | single => exact hz.2.symm
      | row e c j =>
        cases c with
        | none => exact False.elim hz
        | some => exact hz.1.symm
  apply discrete_range f id Function.injective_id label
  rintro (p | a)
  · refine ⟨basic v p 0, (open_basic _ _ _).mem_nhds (node_mem.mpr rfl), ?_⟩
    rintro (q | l) hy i hi
    · rw [node_mem] at hy
      exact hy ▸ label_of_mem i _ hi
    rw [leaf_mem] at hy
    refine Eq.trans ?_ (label_of_mem i _ hi)
    cases l with
    | single x =>
      cases p with
      | root => exact hy.2
      | arm => exact False.elim hy
    | row e c j =>
      cases c with
      | none =>
        rcases h i hi with he | hm
        · cases he
        exact False.elim (leaf_mem.mp hm)
      | some b =>
        cases p with
        | root => exact hy.1
        | arm d a =>
          obtain ⟨rfl, hc, _⟩ := (show d = e ∧ (some b = none ∨ some b = some a) ∧ _ from hy)
          exact congrArg d.atSide (Option.some.inj (hc.resolve_left (by simp))).symm
  refine ⟨{leaf a}, (open_leaf _).mem_nhds rfl, ?_⟩
  rintro _ rfl i hi
  exact label_of_mem i _ hi

private def tag : Space v → Option Edge
  | node (arm e _) => some e
  | leaf (row e _ _) => some e
  | _ => none

private abbrev AtDepth (k m : ℕ) := {e : Edge // e.k = k ∧ e.m = m}

private theorem edges {k m : ℕ} (f : AtDepth k m → Set (Space v))
    (h : ∀ i, ∀ z ∈ f i, tag z = some i.val) :
    Limited .neighbourhood .one (range f) := by
  apply discrete_range f (fun i ↦ some i.val) (fun _ _ he ↦ Subtype.ext (Option.some.inj he)) tag
  rintro (p | a)
  · refine ⟨basic v p (max k m + 1), (open_basic _ _ _).mem_nhds (node_mem.mpr rfl), ?_⟩
    rintro (q | l) hy i hi
    · rw [node_mem] at hy
      exact hy ▸ h i _ hi
    rw [leaf_mem] at hy
    have ht := h i _ hi
    cases l with
    | single => contradiction
    | row e c j =>
      have hei : e = i.val := Option.some.inj ht
      subst e
      cases p with
      | arm e b => exact congrArg some hy.1
      | root x =>
        cases c with
        | none => exact False.elim hy
        | some b =>
          have hl : max k m + 1 ≤ i.val.depth b := hy.2
          have hu : i.val.depth b ≤ max k m := by
            cases b <;> simp [Edge.depth, i.property.1, i.property.2]
          exact False.elim ((Nat.not_succ_le_self _) (hl.trans hu))
  refine ⟨{leaf a}, (open_leaf _).mem_nhds rfl, ?_⟩
  rintro _ rfl i hi
  exact h i _ hi

private abbrev Level := ℕ ⊕ Unit ⊕ (ℕ × ℕ × ((Bool × ℕ) ⊕ (Option Bool × ℕ)))

private def layers (v : Bool) : Level → Set (Set (Space v))
  | .inl n => range fun x ↦ basic v (root x) n
  | .inr (.inl _) => range fun x ↦ {leaf (single x)}
  | .inr (.inr (k, m, .inl (b, n))) =>
    range fun e : AtDepth k m ↦ basic v (arm e.val b) n
  | .inr (.inr (k, m, .inr (b, j))) =>
    range fun e : AtDepth k m ↦ {leaf (row e.val b j)}

private theorem discrete_layers (v : Bool) (l : Level) :
    Limited .neighbourhood .one (layers v l) := by
  rcases l with n | u | ⟨k, m, ⟨b, n⟩ | ⟨c, j⟩⟩
  · apply roots
    rintro x (p | a) hp
    · exact .inr (node_mem.mpr (node_mem.mp hp))
    exact .inr (leaf_mem.mpr (sees_mono (Nat.zero_le _) _ _ (leaf_mem.mp hp)))
  · exact roots _ fun _ ↦ singleton_subset_iff.mpr (mem_insert _ _)
  · apply edges
    rintro i (p | a) hp
    · rw [node_mem] at hp
      rw [hp]
      rfl
    rw [leaf_mem] at hp
    cases a with
    | single => exact False.elim hp
    | row => exact congrArg some hp.1.symm
  · exact edges _ fun _ _ he ↦ by rw [mem_singleton_iff.mp he]; rfl

private theorem basis (v : Bool) : IsTopologicalBasis (⋃ l, layers v l) := by
  apply isTopologicalBasis_of_isOpen_of_nhds
  · intro U hu
    obtain ⟨l, hl⟩ := mem_iUnion.mp hu
    rcases l with n | u | ⟨k, m, ⟨b, n⟩ | ⟨c, j⟩⟩ <;> obtain ⟨_, rfl⟩ := hl
    · exact open_basic _ _ _
    · exact open_leaf _
    · exact open_basic _ _ _
    exact open_leaf _
  rintro (p | a) U hx ho
  · obtain ⟨n, hn⟩ := exists_basic ho hx
    refine ⟨_, mem_iUnion.mpr ?_, node_mem.mpr rfl, hn⟩
    cases p with
    | root x => exact ⟨.inl n, x, rfl⟩
    | arm e b => exact ⟨.inr (.inr (e.k, e.m, .inl (b, n))), ⟨e, rfl, rfl⟩, rfl⟩
  refine ⟨_, mem_iUnion.mpr ?_, mem_singleton _, singleton_subset_iff.mpr hx⟩
  cases a with
  | single x => exact ⟨.inr (.inl ()), x, rfl⟩
  | row e c j => exact ⟨.inr (.inr (e.k, e.m, .inr (c, j))), ⟨e, rfl, rfl⟩, rfl⟩

theorem sigmaDiscreteBase (v : Bool) : SigmaDiscreteBase (Space v) := by
  obtain ⟨s, hs⟩ := exists_surjective_nat Level
  exact sigmaDiscrete.mpr (HasBase.reindex (ι := Level)
    ⟨layers v, basis v, discrete_layers v⟩ hs)

end TopologyByExample.RealStars
