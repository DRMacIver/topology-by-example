/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerLayerSpaceRank -- Layer cardinal bounds
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Countable powers of layered spaces

Group disjoint basic cylinders by their finite supports, tags and
intensities. Each group has a common finite index set for all tests.
The merging property therefore bounds its cardinality, and there are
only countably many such groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Cardinals.Layers

open Cardinal Set Function TopologicalSpace

variable {κ μ : Cardinal.{0}} {s : Scheme κ μ}

private abbrev Box (s : Scheme κ μ) := Σ I : Finset ℕ, I → Point s × ℕ

private def cylinder (b : Box s) : Set (ℕ → Point s) :=
  ⋂ i : b.1, (fun y : ℕ → Point s ↦ y i.val) ⁻¹' ((b.2 i).1.basic (b.2 i).2)

private theorem cylinder_basis (s : Scheme κ μ) :
    IsTopologicalBasis (range (cylinder (s := s))) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨b, rfl⟩
    refine isOpen_iInter_of_finite fun i ↦ ?_
    have hc : Continuous (fun y : ℕ → Point s ↦ y i.val) := continuous_apply i.val
    exact (Point.open_basic _ _).preimage hc
  intro x U hx ho
  obtain ⟨I, V, hv, hs⟩ := isOpen_pi_iff.mp ho x hx
  have hex (i : I) : ∃ n, (x i).basic n ⊆ V i :=
    Point.open_iff.mp (hv _ i.property).1 _ (hv _ i.property).2
  choose n hn using hex
  let b : Box s := ⟨I, fun i ↦ (x i, n i)⟩
  refine ⟨_, mem_range_self b, mem_iInter.mpr fun i ↦ Point.self_mem _ _, ?_⟩
  exact fun y hy ↦ hs fun i hi ↦ hn ⟨i, hi⟩ (mem_iInter.mp hy ⟨i, hi⟩)

private theorem weight_le (s : Scheme κ μ) : weight (ℕ → Point s) ≤ μ := by
  have hm := s.countable_le.trans s.le
  refine (weight_le_iff hm).mpr ⟨_, cylinder_basis s, mk_range_le.trans ?_⟩
  change #(Σ I : Finset ℕ, I → Point s × ℕ) ≤ μ
  rw [mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans
    (Cardinal.mul_le_of_le hm (mk_le_aleph0.trans hm) (ciSup_le' fun I ↦ ?_))
  rw [mk_arrow, lift_id, lift_id, mk_prod, lift_id, lift_id, mk_nat, Point.mk_point,
    Cardinal.mul_aleph0_eq hm, mk_fintype]
  exact power_nat_le hm

private abbrev Shape := Σ I : Finset ℕ, I → List ℕ × ℕ

private def shape (b : Box s) : Shape := ⟨b.1, fun i ↦ ((b.2 i).1.tag, (b.2 i).2)⟩

private theorem bound_group {I : Type} (t : Shape) (b : I → Box s)
    (ht : ∀ i, shape (b i) = t)
    (hd : ∀ i j, (∃ y, y ∈ cylinder (b i) ∧ y ∈ cylinder (b j)) → i = j) : #I ≤ κ := by
  have hex (i : I) : ∃ x : (a : t.1) → Point s,
      (∀ a, (x a).tag = (t.2 a).1) ∧
      ∀ y : ℕ → Point s, (∀ a : t.1, y a ∈ (x a).basic (t.2 a).2) →
        y ∈ cylinder (b i) := by
    rw [← ht i]
    exact ⟨fun a ↦ ((b i).2 a).1, fun _ ↦ rfl, fun _ h ↦ mem_iInter.mpr h⟩
  choose x hx hx' using hex
  let J := Σ a : t.1, Fin ((t.2 a).1.length + 1)
  let F (i : I) (j : J) := (x i j.1).condition (t.2 j.1).2 j.2
  have he (i j : I) (h : ∀ a, ∃ p, F i a ≤ p ∧ F j a ≤ p) : i = j := by
    choose f hf hg using h
    have ho (a : t.1) := Point.next_layer (s := s) (t.2 a).1 (t.2 a).2
      (fun l ↦ f ⟨a, l⟩)
    choose y hy using ho
    obtain ⟨z⟩ := (inferInstance : Nonempty (Point s))
    let w (l : ℕ) := if h : l ∈ t.1 then y ⟨l, h⟩ else z
    have hw (a : t.1) : w a = y a := by simp [w, a.property]
    refine hd i j ⟨w, hx' i _ (fun a ↦ ?_), hx' j _ (fun a ↦ ?_)⟩
    · rw [hw]
      exact hy a _ (hx i a) (fun l ↦ hf ⟨a, l⟩)
    · rw [hw]
      exact hy a _ (hx j a) (fun l ↦ hg ⟨a, l⟩)
  have hi : Injective F := fun i j hij ↦ he i j fun a ↦
    ⟨F j a, (congrFun hij a).le, le_rfl⟩
  rw [← mk_range_eq F hi]
  by_contra! h
  obtain ⟨_, ⟨i, rfl⟩, _, ⟨j, rfl⟩, hne, hj⟩ := s.merge _ h
  exact hne (congrArg F (he i j hj))

private theorem cells_le (s : Scheme κ μ) : cellularity (ℕ → Point s) ≤ κ := by
  rw [cellularity_le_iff s.countable_le]
  intro U ho hd
  have hex (u : U) : ∃ b : Box s, cylinder b ⊆ u.val := by
    obtain ⟨x, hx⟩ := (ho _ u.property).2
    obtain ⟨_, ⟨b, rfl⟩, _, h⟩ := (cylinder_basis s).exists_subset_of_mem_open hx
      (ho _ u.property).1
    exact ⟨b, h⟩
  choose b hb using hex
  let f (u : U) := shape (b u)
  refine (mk_le_mk_mul_of_mk_preimage_le (c := κ) f ?_).trans
    (Cardinal.mul_le_of_le s.countable_le (mk_le_aleph0.trans s.countable_le) le_rfl)
  intro t
  let I := ↥(f ⁻¹' {t})
  apply bound_group t (fun u : I ↦ b u.val) (fun u ↦ u.property)
  rintro u v ⟨y, hy, hz⟩
  by_contra hne
  have hdisj := hd u.val.property v.val.property
    (fun he ↦ hne (Subtype.ext (Subtype.ext he)))
  exact Set.disjoint_left.mp hdisj (hb u.val hy) (hb v.val hz)

/-- A countable power preserves density, weight and first countability,
and still satisfies the original bound on cellularity. -/
theorem power_bounds (s : Scheme κ μ) (hd : density (Point s) = μ) :
    cellularity (ℕ → Point s) ≤ κ ∧ density (ℕ → Point s) = μ ∧
    weight (ℕ → Point s) = μ ∧ character (ℕ → Point s) = ℵ₀ ∧
    card (ℕ → Point s) = μ ^ ℵ₀ := by
  have h : μ ≤ density (ℕ → Point s) := hd.ge.trans
    (density_le_of_continuous_surjective (continuous_apply (0 : ℕ)) (fun x ↦ ⟨fun _ ↦ x, rfl⟩))
  have hw := density_le_weight (ℕ → Point s)
  have := character_eq_aleph0_iff.mp (Point.character_eq s)
  refine ⟨cells_le s, le_antisymm (hw.trans (weight_le s)) h,
    le_antisymm (weight_le s) (h.trans hw), character_eq_aleph0_iff.mpr inferInstance, ?_⟩
  rw [card_eq_mk, mk_arrow, lift_id, lift_id, Point.mk_point, mk_nat]

assert_standard_axioms power_bounds

end TopologyByExample.Cardinals.Layers
