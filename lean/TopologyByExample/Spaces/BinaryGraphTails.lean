/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Theorems.SeparationMore

/-!
# Tails of binary graphs on the real line

Isolate the graph coordinates at each natural level. The neighbourhoods
of a function contain its graph at every sufficiently late level. Distinct
functions differ on one column at every level, which makes each basic
neighbourhood regular open.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.BinaryGraphTails

/-- Isolated points of the graph levels and one limit for each graph. -/
inductive Space
  | pt (n : ℕ) (x : ℝ) (b : Bool)
  | tip (f : ℝ → Bool)

open Space

instance : Nontrivial Space := ⟨pt 0 0 true, pt 0 0 false, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ f, tip f ∈ U → ∀ᶠ n in atTop, ∀ x, pt n x (f x) ∈ U
  isOpen_univ _ _ := Eventually.of_forall fun _ _ ↦ trivial
  isOpen_inter _ _ hu hv f hf :=
    ((hu f hf.1).and (hv f hf.2)).mono fun _ h x ↦ ⟨h.1 x, h.2 x⟩
  isOpen_sUnion _ ho f hf := by
    obtain ⟨W, hw, h⟩ := mem_sUnion.mp hf
    exact (ho W hw f h).mono fun _ hn x ↦ mem_sUnion.mpr ⟨W, hw, hn x⟩

theorem isOpen_pt (n : ℕ) (x : ℝ) (b : Bool) : IsOpen ({pt n x b} : Set Space) := by
  intro f h
  cases (show tip f = pt n x b from h)

instance : T1Space Space where
  t1 a := by
    apply isOpen_compl_iff.mp
    intro f _
    cases a with
    | tip g => exact Eventually.of_forall fun _ _ h ↦ by cases h
    | pt k y b =>
      filter_upwards [eventually_gt_atTop k] with n hn x
      exact fun h ↦ hn.ne' (pt.inj h).1

/-- The graph of a function at levels at least k, together with its limit. -/
def tail (f : ℝ → Bool) (k : ℕ) : Set Space :=
  {a | match a with
    | tip g => g = f
    | pt n x b => k ≤ n ∧ b = f x}

theorem isOpen_tail (f : ℝ → Bool) (k : ℕ) : IsOpen (tail f k) := by
  intro g h
  obtain rfl : g = f := h
  exact (eventually_ge_atTop k).mono fun _ hn _ ↦ ⟨hn, rfl⟩

theorem tip_basis (f : ℝ → Bool) :
    (𝓝 (tip f)).HasBasis (fun _ : ℕ ↦ True) (tail f) := by
  refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
  · obtain ⟨V, hV, ho, hf⟩ := mem_nhds_iff.mp hu
    obtain ⟨k, hk⟩ := eventually_atTop.mp (ho f hf)
    refine ⟨k, trivial, fun p h ↦ hV ?_⟩
    cases p with
    | tip g => exact (show g = f from h).symm ▸ hf
    | pt n x b =>
      obtain ⟨hn, rfl⟩ : k ≤ n ∧ b = f x := h
      exact hk n hn x
  rintro ⟨k, -, hk⟩
  exact mem_of_superset ((isOpen_tail f k).mem_nhds (show tip f ∈ tail f k from rfl)) hk

instance : FirstCountableTopology Space where
  nhds_generated_countable p := by
    cases p with
    | tip f => exact (tip_basis f).isCountablyGenerated
    | pt n x b =>
      rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (isOpen_pt n x b)]
      infer_instance

private theorem pt_mem {n : ℕ} {x : ℝ} {b : Bool} {U : Set Space} (h : pt n x b ∈ closure U) :
    pt n x b ∈ U := by
  obtain ⟨p, hp, hu⟩ := mem_closure_iff.mp h _ (isOpen_pt n x b) rfl
  exact (show p = pt n x b from hp) ▸ hu

/-- A graph tail is regular open. -/
theorem regular_tail (f : ℝ → Bool) (k : ℕ) : IsRegularOpen (tail f k) := by
  rw [isRegularOpen_iff]
  refine Subset.antisymm (fun a ha ↦ ?_) (interior_maximal subset_closure (isOpen_tail f k))
  cases a with
  | pt n x b => exact pt_mem (interior_subset ha)
  | tip g =>
    obtain ⟨n, -, hs⟩ := (tip_basis g).mem_iff.mp (mem_interior_iff_mem_nhds.mp ha)
    change g = f
    funext x
    have h := pt_mem (hs (show pt n x (g x) ∈ tail g n from ⟨le_rfl, rfl⟩))
    exact h.2

instance : SemiregularSpace Space where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun a U ha hU ↦ ?_
    · exact (show interior (closure s) = s from hs) ▸ isOpen_interior
    cases a with
    | tip f =>
      obtain ⟨n, -, hn⟩ := (tip_basis f).mem_iff.mp (hU.mem_nhds ha)
      exact ⟨_, regular_tail f n, rfl, hn⟩
    | pt n x b =>
      refine ⟨{pt n x b}, ?_, rfl, singleton_subset_iff.mpr ha⟩
      change interior (closure {pt n x b}) = {pt n x b}
      rw [isClosed_singleton.closure_eq, (isOpen_pt n x b).interior_eq]

/-- There are enough tips to violate the continuum bound. -/
theorem not_small : ¬ #Space ≤ 𝔠 := by
  intro h
  have he : #(ℝ → Bool) ≤ #Space := mk_le_of_injective (f := tip) fun _ _ ↦ tip.inj
  simp only [mk_arrow, mk_real, mk_bool, lift_id] at he
  exact (Cardinal.cantor _).not_ge (he.trans h)

/-- All the graph levels together are dense and have size at most the continuum. -/
theorem density_le : Cardinals.density Space ≤ 𝔠 := by
  let d : ℕ × ℝ × Bool → Space := fun t ↦ pt t.1 t.2.1 t.2.2
  have hd : Dense (range d) := by
    intro a
    cases a with
    | pt n x b => exact subset_closure ⟨(n, x, b), rfl⟩
    | tip f =>
      refine mem_closure_iff.mpr fun U hu hf ↦ ?_
      obtain ⟨n, hn⟩ := (hu f hf).exists
      exact ⟨_, hn 0, (n, 0, f 0), rfl⟩
  refine (Cardinals.density_le_iff aleph0_le_continuum).mpr ⟨_, hd, mk_range_le.trans ?_⟩
  have h : (2 : Cardinal.{0}) ≤ 𝔠 :=
    (show (2 : Cardinal.{0}) ≤ ℵ₀ by simp).trans aleph0_le_continuum
  simp only [mk_prod, lift_id, mk_nat, mk_real, mk_bool,
    Cardinal.mul_eq_left aleph0_le_continuum h two_ne_zero,
    Cardinal.mul_eq_right aleph0_le_continuum aleph0_le_continuum aleph0_ne_zero, le_refl]

end TopologyByExample.BinaryGraphTails
