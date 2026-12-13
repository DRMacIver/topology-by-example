/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.McCord

/-!
# Supported order realizations

The subspace of an order realization supported in a set of vertices is closed and
is naturally homeomorphic to the order realization of that set with its induced
order. These identifications are used for links and vertex deletions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped BigOperators

namespace TopologyByExample.McCord.Realization

variable {α : Type*} [PartialOrder α] [Fintype α]

/-- Barycentric weights determine the point of the realization. -/
theorem eq_of_forall_weight_eq {w z : Realization α} (h : ∀ a, w.weight a = z.weight a) :
    w = z :=
  Subtype.ext (funext h)

/-- A map to the order realization is continuous if all its weights are continuous. -/
theorem continuous_of_weights {X : Type*} [TopologicalSpace X] {f : X → Realization α}
    (hf : ∀ a, Continuous fun x ↦ (f x).weight a) : Continuous f :=
  (continuous_pi hf).subtype_mk _

/-- The closed subcomplex spanned by a set of vertices, inside the order realization. -/
def supported (s : Set α) : Set (Realization α) :=
  {z | ∀ a ∉ s, z.weight a = 0}

theorem isClosed_supported (s : Set α) : IsClosed (supported s) := by
  rw [show supported s = ⋂ a : ↑sᶜ, {z | z.weight a.val = 0} by ext z; simp [supported]]
  exact isClosed_iInter fun a ↦ isClosed_eq (continuous_weight a.val) continuous_const

theorem isCompact_supported (s : Set α) : IsCompact (supported s) := by
  have := compactSpace_realization (α := α)
  exact (isClosed_supported s).isCompact

/-- A realization is Hausdorff in its barycentric coordinate topology. -/
theorem t2Space_realization : T2Space (Realization α) :=
  Topology.IsEmbedding.subtypeVal.t2Space

omit [PartialOrder α] in
/-- A sum over a vertex subset is the full sum after extending by zero. -/
theorem sum_subtype_weights (s : Set α) [Fintype s] [DecidablePred (· ∈ s)] (g : α → ℝ) :
    ∑ a : s, g a.val = ∑ a : α, if a ∈ s then g a else 0 := by
  classical
  have h : (Finset.subtype (· ∈ s) Finset.univ : Finset s) = Finset.univ := by
    ext a
    simp
  rw [← h, Finset.sum_subtype_eq_sum_filter, Finset.sum_filter]

/-- Extend the weights of a face by zero on the other vertices. -/
def ofSupported (s : Set α) [Fintype s] (w : Realization s) : ↑(supported s) := by
  classical
  let g (a : α) : ℝ := if ha : a ∈ s then w.weight ⟨a, ha⟩ else 0
  have hg (a : s) : g a.val = w.weight a := by simp [g, a.property]
  have hg₀ (a : α) (ha : a ∉ s) : g a = 0 := by simp [g, ha]
  refine ⟨⟨g, ?_, ?_, ?_⟩, hg₀⟩
  · intro a
    by_cases ha : a ∈ s
    · simp only [g, dite_eq_left ha]
      exact w.weight_nonneg _
    · simpa only [hg₀ _ ha] using le_rfl (a := (0 : ℝ))
  · have hsum := sum_subtype_weights s g
    simp only [hg] at hsum
    rw [w.sum_weight] at hsum
    refine Eq.trans ?_ hsum.symm
    refine Finset.sum_congr rfl fun a _ ↦ ?_
    by_cases ha : a ∈ s <;> simp [ha, hg₀]
  · intro a b ha hb
    have ha' : a ∈ s := by_contra fun h ↦ ha.ne' (hg₀ a h)
    have hb' : b ∈ s := by_contra fun h ↦ hb.ne' (hg₀ b h)
    have ha'' : 0 < w.weight ⟨a, ha'⟩ := hg ⟨a, ha'⟩ ▸ ha
    have hb'' : 0 < w.weight ⟨b, hb'⟩ := hg ⟨b, hb'⟩ ▸ hb
    exact w.weight_comparable ha'' hb''

theorem ofSupported_weight (s : Set α) [Fintype s] (w : Realization s) (a : s) :
    ((ofSupported s w).val).weight a.val = w.weight a := by
  classical
  simp [ofSupported, weight, a.property]

theorem continuous_ofSupported (s : Set α) [Fintype s] :
    Continuous (ofSupported s : Realization s → ↑(supported s)) := by
  apply Continuous.subtype_mk
  apply continuous_of_weights
  intro a
  by_cases ha : a ∈ s
  · exact (continuous_weight (⟨a, ha⟩ : s)).congr
      (fun w ↦ (ofSupported_weight s w ⟨a, ha⟩).symm)
  · convert (continuous_const : Continuous (fun _ : Realization s ↦ (0 : ℝ))) using 1
    exact funext fun w ↦ (ofSupported s w).property _ ha

/-- Restrict the weights of a point supported in a set to that set. -/
def toSupported (s : Set α) [Fintype s] (w : ↑(supported s)) : Realization s :=
  ⟨fun a ↦ w.val.weight a.val, fun a ↦ w.val.weight_nonneg a.val, by
    classical
    rw [sum_subtype_weights]
    convert w.val.sum_weight using 1
    refine Finset.sum_congr rfl fun a _ ↦ ?_
    by_cases ha : a ∈ s
    · simp [ha]
    · simp [ha, w.property a ha], fun _ _ ↦ w.val.weight_comparable⟩

/-- The order realization of an induced subposet is the subspace of the original
realization supported on its vertices. -/
def supportedHomeomorph (s : Set α) [Fintype s] : Realization s ≃ₜ ↑(supported s) where
  toFun := ofSupported s
  invFun := toSupported s
  left_inv w := eq_of_forall_weight_eq (ofSupported_weight s w)
  right_inv w := by
    apply Subtype.ext
    apply eq_of_forall_weight_eq
    intro a
    by_cases h : a ∈ s
    · exact ofSupported_weight s _ ⟨a, h⟩
    · exact ((ofSupported s (toSupported s w)).property _ h).trans (w.property _ h).symm
  continuous_toFun := continuous_ofSupported s
  continuous_invFun := continuous_of_weights fun a ↦
    (continuous_weight a.val).comp continuous_subtypeVal

assert_standard_axioms supportedHomeomorph

end TopologyByExample.McCord.Realization
