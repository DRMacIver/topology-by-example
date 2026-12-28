/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.DensityBatches
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.Spaces.MartinPowerTables

/-!
# Using at most κ points on a compact lift

For each basic open set downstairs, take its preimage and close it
under the unary reduction rules. Each stage offers just countably many
tests, including all their finite intersections. Finite tables suffice
for the entire basis when its cardinality is at most 2^κ.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DensityReduction

open Function TopologicalSpace MartinPower

variable {M X : Type} [TopologicalSpace M] {κ : Cardinal.{0}}

private def depth (P : Set M → Set (Set M)) (V : Set M) : ℕ → Set (Set M)
  | 0 => {V}
  | n + 1 => ⋃ W ∈ depth P V n, P W

private theorem generate {P : Set M → Set (Set M)} (hp : UnaryReduction P)
    (V : Set M) (hv : IsOpen V) :
    ∃ D : Set (Set M), D.Countable ∧ V ∈ D ∧ (∀ W ∈ D, IsOpen W) ∧
      ∀ W ∈ D, P W ⊆ D := by
  have hc (n : ℕ) : (depth P V n).Countable := by
    induction n with
    | zero => exact countable_singleton _
    | succ n ih => exact ih.biUnion fun W _ => hp.1 W
  have ho (n : ℕ) : ∀ W ∈ depth P V n, IsOpen W := by
    intro W hW
    cases n with
    | zero =>
      have he : W = V := hW
      rwa [he]
    | succ n =>
      obtain ⟨U, _, hu⟩ := mem_iUnion₂.mp hW
      exact hp.2.1 U W hu
  refine ⟨⋃ n, depth P V n, countable_iUnion hc,
    mem_iUnion.mpr ⟨0, mem_singleton V⟩, ?_, ?_⟩
  · intro W hW
    obtain ⟨n, hn⟩ := mem_iUnion.mp hW
    exact ho n W hn
  intro W hW T ht
  obtain ⟨n, hn⟩ := mem_iUnion.mp hW
  exact mem_iUnion.mpr ⟨n + 1, mem_iUnion₂.mpr ⟨W, hn, ht⟩⟩

omit [TopologicalSpace M] in
private theorem list_tests (hκ : ℵ₀ ≤ κ) {D : Set (Set M)} (hd : D.Countable) :
    ∃ U : κ.out → Set M,
      (∀ a, ∃ E : Set (Set M), E.Finite ∧ E ⊆ D ∧ U a = ⋂₀ E) ∧
      ∀ E : Set (Set M), E.Finite → E ⊆ D → ∃ a, U a = ⋂₀ E := by
  classical
  let A := {E : Set (Set M) | E.Finite ∧ E ⊆ D}
  have ha : A.Countable := countable_ofPred_finite_subset hd
  have : Nonempty A := ⟨⟨∅, finite_empty, empty_subset _⟩⟩
  have hs : #A ≤ #κ.out :=
    ((le_aleph0_iff_set_countable.mpr ha).trans hκ).trans_eq (mk_out _).symm
  obtain ⟨e⟩ := hs
  refine ⟨fun a => ⋂₀ (invFun e a).val, ?_, ?_⟩
  · intro a
    exact ⟨_, (invFun e a).property.1, (invFun e a).property.2, rfl⟩
  intro E hf hs
  let a : A := ⟨E, hf, hs⟩
  exact ⟨e a, congrArg (fun b : A => ⋂₀ b.val) (leftInverse_invFun e.injective a)⟩

/-- Finite tables simultaneously represent all finite assignments. -/
private theorem tables {I : Type} (hκ : ℵ₀ ≤ κ) (hi : #I ≤ 2 ^ κ) :
    ∃ codes : Table.Code κ.out κ.out → I → κ.out,
      ∀ F : Finset I, ∀ d : I → κ.out, ∃ c, ∀ i ∈ F, codes c i = d i := by
  let : Infinite κ.out := aleph0_le_mk_iff.mp (by rwa [mk_out])
  have he : #I ≤ #(κ.out → Bool) := by
    simpa only [mk_arrow, mk_out, mk_bool, lift_id] using hi
  obtain ⟨e⟩ := he
  refine ⟨Table.read e, fun F d => ?_⟩
  obtain ⟨t, ht⟩ := Table.write e e.injective F (fun i => d i)
  exact ⟨t, fun i hi => ht ⟨i, hi⟩⟩

/-- A compact lift admitting unary reductions needs at most κ points
to cover its image densely when the target has weight at most 2^κ. -/
public theorem image_points [CompactSpace M] [Nonempty M]
    [TopologicalSpace X] [RegularSpace X]
    (hκ : ℵ₀ ≤ κ) (hw : topWeight X ≤ 2 ^ κ)
    {j : M → X} (hj : Continuous j)
    {P : Set M → Set (Set M)} (hp : UnaryReduction P) :
    ∃ D : Set X, #D ≤ κ ∧ range j ⊆ closure D := by
  classical
  obtain ⟨B, hB, hcard⟩ : ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = topWeight X :=
    csInf_mem (s := {μ : Cardinal.{0} | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = μ})
      ⟨_, _, isTopologicalBasis_opens, rfl⟩
  let I := (#B).ord.ToType
  have hi : #I = #B := mk_ord_toType _
  obtain ⟨e⟩ := Cardinal.eq.mp hi
  choose D hc htest ho hd using fun i : I =>
    generate hp _ ((hB.isOpen (e i).property).preimage hj)
  choose U hu he using fun i => list_tests hκ (hc i)
  obtain ⟨codes, hcodes⟩ := tables hκ (hi.le.trans (hcard.le.trans hw))
  obtain ⟨p, h⟩ := batch_points codes hcodes P hp D ho hd U hu he
  let : Infinite κ.out := aleph0_le_mk_iff.mp (by rwa [mk_out])
  refine ⟨range (j ∘ p), mk_range_le.trans (Table.size hκ (mk_out _).le (mk_out _).le), ?_⟩
  rintro _ ⟨x, rfl⟩
  rw [mem_closure_iff]
  intro W hW hx
  obtain ⟨V, hv, hcl, hsub⟩ := exists_mem_nhds_isClosed_subset (hW.mem_nhds hx)
  obtain ⟨T, ht, hxt, hs⟩ := hB.exists_subset_of_mem_open
    (mem_interior_iff_mem_nhds.mpr hv) isOpen_interior
  obtain ⟨i, hi⟩ := e.surjective ⟨T, ht⟩
  have hm : j ⁻¹' T ∈ D i := by simpa only [hi] using htest i
  obtain ⟨c, hc⟩ := h i _ hm ⟨x, hxt⟩
  have hV : closure (j ⁻¹' T) ⊆ j ⁻¹' V :=
    closure_minimal (preimage_mono (hs.trans interior_subset)) (hcl.preimage hj)
  exact ⟨j (p c), hsub (hV hc), mem_range_self c⟩

end TopologyByExample.OpenProblems.Resolved.DensityReduction
