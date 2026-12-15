/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerPeakLindelof
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Finite unions of delayed paths

Each word records its initial segments in a binary cube, starting at
a specified length and stopping at the first infinite letter. A point is
the union of the records of finitely many words. Its marks are those
scale words that occur in this finite family. They are intrinsic to
the point because precisely their prefixes occur arbitrarily late.

Refine the ordinary topology by requiring all marks of a point to
persist in nearby points. A fixed finite list of delays gives a
Lindelöf image of the corresponding product of words. Countably many
such images cover the space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Set Function TopologicalSpace

namespace ScaleCone

variable {I L J : Type}

/-- A finite word, including its length. -/
abbrev Test (I : Type) := Σ n : ℕ, Fin n → I

/-- Read the initial segment of a word after its starting time. -/
def passes (s : ℕ) (x : Word I) (t : Test I) : Prop :=
  s ≤ t.1 ∧ ∀ k : Fin t.1, x k.val = t.2 k

/-- The union of the recorded prefixes of a family of delayed paths. -/
def merge (s : J → ℕ) (x : J → Word I) (t : Test I) : Bool := by
  classical
  exact decide (∃ j : J, passes (s j) (x j) t)

theorem merge_eq_true (s : J → ℕ) (x : J → Word I) (t : Test I) :
    merge s x t = true ↔ ∃ j : J, passes (s j) (x j) t := by simp [merge]

/-- Each mark is witnessed by arbitrarily long prefixes. -/
def marks (b : L → ℕ → I) (x : Test I → Bool) : Set L :=
  {α | ∀ N : ℕ, ∃ n ≥ N, x ⟨n, fun k => b α k.val⟩ = true}

theorem mem_marks_merge [Finite J] {b : L → ℕ → I} {s : J → ℕ} {x : J → Word I} {α : L} :
    α ∈ marks b (merge s x) ↔ ∃ j, x j = plain (b α) := by
  classical
  constructor
  · intro h
    by_contra! hne
    choose d hd using fun j => Function.ne_iff.mp (hne j)
    obtain ⟨N, hN⟩ := (finite_range d).bddAbove
    obtain ⟨n, hn, ht⟩ := h (N + 1)
    obtain ⟨j, _, hj⟩ := (merge_eq_true _ _ _).mp ht
    exact hd j (hj ⟨d j, Nat.lt_of_le_of_lt (hN (mem_range_self j)) hn⟩)
  · rintro ⟨j, hj⟩ N
    refine ⟨max N (s j), le_max_left _ _, (merge_eq_true _ _ _).mpr ⟨j, le_max_right _ _, ?_⟩⟩
    exact fun k => congrFun hj k.val

/-- A point is an ordinary trace, with b specifying which marks are tested. -/
@[ext] structure Point (b : L → ℕ → I) where
  /-- The test results. -/
  val : Test I → Bool
  /-- A presentation by finitely many delayed paths. -/
  presentation : ∃ (m : ℕ) (s : Fin m → ℕ) (x : Fin m → Word I), val = merge s x

/-- Every finite family has a point representing its trace. -/
def pointOf (b : L → ℕ → I) [Finite J] (s : J → ℕ) (x : J → Word I) : Point b := by
  let := Fintype.ofFinite J
  let e := (Fintype.equivFin J).symm
  refine ⟨merge s x, _, s ∘ e, x ∘ e, funext fun t => Bool.eq_iff_iff.mpr ?_⟩
  simp only [merge_eq_true, comp_apply]
  exact e.surjective.exists

theorem pointOf_val (b : L → ℕ → I) [Finite J] (s : J → ℕ) (x : J → Word I) :
    (pointOf b s x).val = merge s x := rfl

theorem marks_finite [LinearOrder I] [LinearOrder L] {b : L → ℕ → I}
    (hb : Increasing b) (p : Point b) : (marks b p.val).Finite := by
  obtain ⟨m, s, x, hx⟩ := p.presentation
  have h := (finite_range x).preimage hb.injective.injOn
  exact h.subset (fun α hα => mem_marks_merge.mp (hx ▸ hα))

variable {b : L → ℕ → I}

instance : TopologicalSpace (Point b) where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (Test I → Bool), IsOpen V ∧ x.val ∈ V ∧
    ∀ y : Point b, marks b x.val ⊆ marks b y.val → y.val ∈ V → y ∈ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, fun _ _ _ => trivial⟩
  isOpen_inter _ _ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hx₁, hsub₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hx₂, hsub₂⟩ := h₂ x hx.2
    exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hx₁, hx₂⟩,
      fun y hxy hy => ⟨hsub₁ y hxy hy.1, hsub₂ y hxy hy.2⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hUS, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨V, hV, hxV, hsub⟩ := hS U hUS x hxU
    exact ⟨V, hV, hxV, fun y hxy hy => mem_sUnion.mpr ⟨U, hUS, hsub y hxy hy⟩⟩

theorem isOpen_iff {U : Set (Point b)} :
    IsOpen U ↔ ∀ x ∈ U, ∃ V : Set (Test I → Bool), IsOpen V ∧ x.val ∈ V ∧
      ∀ y : Point b, marks b x.val ⊆ marks b y.val → y.val ∈ V → y ∈ U := Iff.rfl

/-- A cone restricts an ordinary open by requiring the given marks. -/
def cone (b : L → ℕ → I) (F : Set L) (V : Set (Test I → Bool)) : Set (Point b) :=
  {y | F ⊆ marks b y.val ∧ y.val ∈ V}

theorem isOpen_cone (b : L → ℕ → I) (F : Set L) {V : Set (Test I → Bool)} (hV : IsOpen V) :
    IsOpen (cone b F V) :=
  isOpen_iff.mpr fun _ hx => ⟨V, hV, hx.2, fun _ hxy hy => ⟨hx.1.trans hxy, hy⟩⟩

theorem continuous_val : Continuous (Point.val (b := b)) :=
  continuous_def.mpr fun V hV => isOpen_iff.mpr fun _ hx => ⟨V, hV, hx, fun _ _ hy => hy⟩

instance : T2Space (Point b) where
  t2 a c hne := by
    obtain ⟨U, V, hU, hV, ha, hc, hdisj⟩ :=
      t2_separation (show a.val ≠ c.val from fun h => hne (Point.ext h))
    exact ⟨Point.val ⁻¹' U, Point.val ⁻¹' V, hU.preimage continuous_val, hV.preimage continuous_val,
      ha, hc, hdisj.preimage _⟩

variable [TopologicalSpace I] [DiscreteTopology I]

private theorem continuous_merge [Finite J] (s : J → ℕ) :
    Continuous (merge (I := I) s) := by
  refine continuous_pi fun t => (continuous_bool_rng true).mpr ?_
  have h (j : J) : IsClopen {x : J → Word I | passes (s j) (x j) t} := by
    by_cases hj : s j ≤ t.1
    · have he : {x : J → Word I | passes (s j) (x j) t} =
          ⋂ k : Fin t.1, {x : J → Word I | x j k.val = t.2 k} := by
        ext; simp [passes, hj]
      rw [he]
      refine isClopen_iInter_of_finite fun k => ?_
      have hcont : Continuous (fun x : J → Word I => x j k.val) :=
        (continuous_apply k.val).comp (continuous_apply j)
      exact (show IsClopen ({(t.2 k : OnePoint I)} : Set (OnePoint I)) from
        ⟨isClosed_singleton, isOpen_letter _⟩).preimage hcont
    · simp [passes, hj, isClopen_empty]
  have he : (fun x : J → Word I => merge s x t) ⁻¹' {true} =
      ⋃ j : J, {x : J → Word I | passes (s j) (x j) t} := by
    ext; simp [merge_eq_true]
  rw [he]
  exact isClopen_iUnion_of_finite h

/-- Each specified list of starting times gives a Lindelöf subspace. -/
theorem lindelof_presentation [LinearOrder I] [LinearOrder L] [WellFoundedLT L]
    (hb : Increasing b) [Finite J] (s : J → ℕ) :
    IsLindelof (range (pointOf b s)) := by
  refine lindelof_image hb _ (fun x U hU hx => ?_)
  obtain ⟨V, hv, hxv, hs⟩ := isOpen_iff.mp hU _ hx
  refine ⟨merge s ⁻¹' V, hv.preimage (continuous_merge s), hxv,
    fun y hy he => hs _ (fun α hα => ?_) hy⟩
  obtain ⟨j, hj⟩ := mem_marks_merge.mp hα
  exact mem_marks_merge.mpr ⟨j, he j α hj⟩

/-- All points are covered by the countably many choices of finite lists of delays. -/
theorem lindelof [LinearOrder I] [LinearOrder L] [WellFoundedLT L]
    (hb : Increasing b) : LindelofSpace (Point b) := by
  have he : (univ : Set (Point b)) =
      ⋃ m : ℕ, ⋃ s : Fin m → ℕ, range (pointOf b s) := by
    refine Set.Subset.antisymm ?_ (subset_univ _)
    intro p _
    obtain ⟨m, s, x, h⟩ := p.presentation
    exact mem_iUnion.mpr ⟨m, mem_iUnion.mpr ⟨s, x, Point.ext h.symm⟩⟩
  apply isLindelof_univ_iff.mp
  rw [he]
  exact isLindelof_iUnion fun _ => isLindelof_iUnion (lindelof_presentation hb)

assert_standard_axioms lindelof

end ScaleCone

end TopologyByExample.Cardinals
