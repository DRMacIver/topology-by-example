/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniformCpUnion
import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Two hereditarily normal pieces suffice for perfect normality of Cₚ(X)

Fix a point t of the domain. For a uniformly dense piece, a closed set in Cₚ(X)
and a rational q, remove the points on the level f(t) = q that lie in the
thickened trace. The remaining subspace is still uniformly dense. Within it,
the level and the new thickened trace are disjoint closed sets, so hereditary
normality supplies countably many separating tests. Take the union of these
tests over both pieces and all rational levels.

A small constant shift moves any function onto a rational level. Since the
two pieces cover the space, we can use the tests for one of them at the
shifted function. The countable test criterion now gives perfect normality.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.UniformCpPerfect

open TkachukCpOpenProblems

variable {X : Type} [TopologicalSpace X] {Y : Set (CpSpace X)}

private theorem dense_off_level (hY : IsUniformlyDenseInCp Y) (t : X) (q : ℝ)
    {Z : Set (CpSpace X)} (hZ : ∀ y : Y, y.val.val t ≠ q → y.val ∈ Z) :
    IsUniformlyDenseInCp Z := by
  intro f
  have step (r : ℝ) (hr : 0 < r) : ∃ g ∈ Z, ∀ x, |g.val x - f.val x| < r := by
    let d := if f.val t ≤ q then -(r / 2) else r / 2
    let h : CpSpace X := ⟨fun x ↦ f.val x + d, f.property.add continuous_const⟩
    obtain ⟨y, hy⟩ := approx hY h (show 0 < r / 2 by positivity)
    have ht : y.val.val t ≠ q := by
      obtain ⟨h₁, h₂⟩ := abs_lt.mp (hy t)
      dsimp only [h, d] at h₁ h₂
      split_ifs at h₁ h₂ <;> linarith
    refine ⟨y.val, hZ y ht, fun x ↦ ?_⟩
    obtain ⟨h₁, h₂⟩ := abs_lt.mp (hy x)
    dsimp only [h, d] at h₁ h₂
    rw [abs_lt]
    split_ifs at h₁ h₂ <;> constructor <;> linarith
  choose g hg hu using fun n : ℕ ↦ step (1 / (n + 1 : ℝ)) Nat.one_div_pos_of_nat
  refine ⟨g, hg, fun ε hε ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const hε)
  exact ⟨N, fun n hn x ↦ (hu n x).trans (hN n hn)⟩

private theorem level [T35Space X] [CompletelyNormalSpace Y] (hY : IsUniformlyDenseInCp Y)
    (A : Set (CpSpace X)) (r : ℝ) (t : X) (q : ℝ) :
    ∃ (D : Set X), D.Countable ∧ ∃ (Z : Set (CpSpace X)), IsUniformlyDenseInCp Z ∧
      (∀ y : Y, y ∉ thick Y A r → y.val ∈ Z) ∧
      ∀ y : Z, y.val.val t = q → ∃ F : Finset X, (F : Set X) ⊆ D ∧
        ∃ s : ℝ, 0 < s ∧ ∀ b ∈ thick Z A r, ¬∀ x ∈ F, |b.val.val x - y.val.val x| < s := by
  let Z := {f : CpSpace X | ∃ hf : f ∈ Y, f.val t = q → (⟨f, hf⟩ : Y) ∉ thick Y A r}
  have hZ : IsUniformlyDenseInCp Z :=
    dense_off_level hY t q fun y hy ↦ ⟨y.property, fun h ↦ (hy h).elim⟩
  have hs : Z ⊆ Y := fun _ hf ↦ hf.choose
  have hi := IsEmbedding.inclusion hs
  have : CompletelyNormalSpace Z := hi.isInducing.completelyNormalSpace
  have hsub : thick Z A r ⊆ inclusion hs ⁻¹' thick Y A r :=
    by
      apply closure_minimal _ ((show IsClosed (thick Y A r) from isClosed_closure).preimage
        hi.continuous)
      intro y hy
      change inclusion hs y ∈ thick Y A r
      exact subset_closure hy
  let L := {y : Z | y.val.val t = q}
  have hL : IsClosed L := by
    have hc : Continuous (fun z : Z ↦ z.val.val) :=
      (continuous_subtypeVal : Continuous (Subtype.val : CpSpace X → X → ℝ)).comp
        continuous_subtypeVal
    exact isClosed_eq ((continuous_apply t).comp hc) continuous_const
  have hd : Disjoint L (thick Z A r) := by
    refine disjoint_left.mpr fun y hy hz ↦ ?_
    exact y.property.choose_spec hy (hsub hz)
  obtain ⟨D, hD, ht⟩ := test_pair hZ (show IsClosed (thick Z A r) from isClosed_closure) L hL hd
  exact ⟨D, hD, Z, hZ, fun y hy ↦ ⟨y.property, fun _ ↦ hy⟩, ht⟩

private theorem both [T35Space X] {U V : Set (CpSpace X)} [CompletelyNormalSpace U]
    [CompletelyNormalSpace V] (h : U ∪ V = univ) (hu : IsUniformlyDenseInCp U)
    (hv : IsUniformlyDenseInCp V) : PerfectlyNormalSpace (CpSpace X) := by
  cases isEmpty_or_nonempty X with
  | inl he =>
    have : Countable X := inferInstance
    exact (show IsInducing (Subtype.val : CpSpace X → X → ℝ) from ⟨rfl⟩).perfectlyNormalSpace
  | inr he =>
    obtain ⟨t⟩ := he
    apply criterion
    intro A _ r hr
    choose D hD hU using fun q : ℚ ↦ level hu A r t q
    choose E hE hV using fun q : ℚ ↦ level hv A r t q
    refine ⟨⋃ q, D q ∪ E q, countable_iUnion fun q ↦ (hD q).union (hE q), fun f hf ↦ ?_⟩
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (show f.val t < f.val t + r by linarith)
    let g : CpSpace X := ⟨fun x ↦ f.val x + ((q : ℝ) - f.val t), f.property.add continuous_const⟩
    have hg : ∀ x, |g.val x - f.val x| < r := by
      intro x
      dsimp only [g]
      rw [abs_lt]
      constructor <;> linarith
    have ht : g.val t = q := by dsimp only [g]; ring
    have hm : g ∈ U ∪ V := h.symm ▸ mem_univ g
    rcases hm with hm | hm
    · obtain ⟨Z, hz, hi, hs⟩ := hU q
      have hgz : g ∈ Z := hi ⟨g, hm⟩ (hf U ⟨g, hm⟩ hg)
      obtain ⟨F, hF, hs'⟩ := hs ⟨g, hgz⟩ ht
      exact ⟨Z, hz, ⟨g, hgz⟩, hg, F, fun _ hx ↦ mem_iUnion.mpr ⟨q, .inl (hF hx)⟩, hs'⟩
    · obtain ⟨Z, hz, hi, hs⟩ := hV q
      have hgz : g ∈ Z := hi ⟨g, hm⟩ (hf V ⟨g, hm⟩ hg)
      obtain ⟨F, hF, hs'⟩ := hs ⟨g, hgz⟩ ht
      exact ⟨Z, hz, ⟨g, hgz⟩, hg, F, fun _ hx ↦ mem_iUnion.mpr ⟨q, .inr (hF hx)⟩, hs'⟩

private theorem whole [T35Space X] [CompletelyNormalSpace (CpSpace X)] :
    PerfectlyNormalSpace (CpSpace X) := by
  have hd : IsUniformlyDenseInCp (univ : Set (CpSpace X)) := by
    intro f
    exact ⟨fun _ ↦ f, fun _ ↦ mem_univ _, fun _ h ↦ ⟨0, fun _ _ _ ↦ by simpa using h⟩⟩
  exact both (union_self _) hd hd

/-- TBE-OP-3541, Tkachuk's Problem 4.7.5. -/
theorem hereditary_cover : CpUnionTwoHereditarilyNormalIsPerfectlyNormal := by
  intro X _ U V _ h _ _
  by_cases hu : IsUniformlyDenseInCp U
  · by_cases hv : IsUniformlyDenseInCp V
    · exact both h hu hv
    obtain ⟨q, hq⟩ := copy ((union_comm V U).trans h) hv
    have := hq.completelyNormalSpace
    exact whole
  obtain ⟨q, hq⟩ := copy h hu
  have := hq.completelyNormalSpace
  exact whole

/-- TBE-OP-3899, the compact case of Tkachuk's Problem 4.7.5. -/
theorem compact_hereditary_cover : CompactCpUnionTwoHereditarilyNormalIsPerfectlyNormal :=
  fun X _ U V ht _ _ ↦ hereditary_cover X U V ht

end TopologyByExample.OpenProblems.Resolved.UniformCpPerfect
