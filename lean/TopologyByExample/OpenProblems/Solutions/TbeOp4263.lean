/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Topology.MetricSpace.PiNat

/-!
# TBE-OP-4263: a closed section of `□^ω (ℕ^ℕ)` with dense image in `∇^ω (ℕ^ℕ)`

Lawrence's Problem P30 (Pearl, *Problems from Topology Proceedings*, Contributed Problems,
p. 49) asks the question of P29 with the irrationals in place of the rationals: if
`σ : □^ω P → ∇^ω P` is the quotient of the box power by the relation "differ in only finitely
many coordinates", is there a closed `C ⊆ □^ω P` meeting each fibre of `σ` in at most one point
with `σ[C]` dense? For `P = ℕ^ℕ` (the irrationals) the answer is yes (`proved`).

A point `r ∈ ℕ^ℕ` codes a matrix whose row `0` is `r` and whose row `n + 1` is `row n r`: the
first `r⟨n, 0⟩` digits are `r⟨n, 1⟩, r⟨n, 2⟩, …`, and the digit at a later position `k` is
`r((unpair k).1)`. Each `row n` is continuous and injective (every digit of `r` is repeated at
arbitrarily late positions), so the set `C` of these matrices is closed in the box topology (an
intersection of equalizers), and two of its members that agree in one row of positive index are
equal; hence `C` meets each fibre at most once. Since `r` can prescribe an arbitrary finite
prefix in every row, every basic box meets the `σ`-saturation of `C`, so `σ[C]` is dense.

For the question as printed the answer is elementary. No published source recording it was
found; it may well be known. The argument and its Lean proof were written by an AI model
(OpenAI's Codex, GPT-6.2 Astra) and checked by Claude agents and by Lean; they have not been
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4263

open Set TopologicalSpace Filter Topology
open PearlTopologyProceedings1

private abbrev P := ℕ → ℕ
/-- `ℕ → P` with the box topology (a type synonym, so that the product topology on `ℕ → P` is
not in scope). -/
private def Matrix := ℕ → P

private instance : TopologicalSpace Matrix := boxTopology (fun _ : ℕ ↦ P)

private def boxes : Set (Set Matrix) :=
  {B | ∃ U : ℕ → Set P, (∀ n, IsOpen (U n)) ∧ B = {x | ∀ n, x n ∈ U n}}

private theorem box_basis : IsTopologicalBasis boxes := by
  have hu : (univ : Set Matrix) ∈ boxes :=
    ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, by ext; simp⟩
  rw [← insert_eq_of_mem hu]
  apply isTopologicalBasis_of_subbasis_of_inter (show _ = generateFrom boxes from rfl)
  rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩
  exact ⟨fun n ↦ U n ∩ V n, fun n ↦ (hU n).inter (hV n), by ext; simp [forall_and]⟩

private theorem project_cont (n : ℕ) : Continuous (fun x : Matrix ↦ x n) := by
  apply continuous_def.mpr
  intro V hV
  apply box_basis.isOpen
  refine ⟨fun j ↦ if j = n then V else univ, fun j ↦ ?_, ?_⟩
  · by_cases h : j = n <;> simp [h, hV]
  · ext x
    change x n ∈ V ↔ ∀ j, x j ∈ (if j = n then V else univ)
    constructor
    · intro hx j
      by_cases h : j = n <;> simp [h, hx]
    · intro hx
      simpa using hx n

private def row (n : ℕ) (r : P) : P := fun k ↦
  if k < r (Nat.pair n 0) then r (Nat.pair n (k + 1)) else r (Nat.unpair k).1

private theorem row_cont (n : ℕ) : Continuous (row n) := by
  apply continuous_pi
  intro k
  have h : IsClopen {r : P | k < r (Nat.pair n 0)} :=
    (isClopen_discrete (Ioi k)).preimage (continuous_apply (Nat.pair n 0))
  exact Continuous.if (fun r hr ↦ (h.frontier_eq ▸ hr : r ∈ (∅ : Set P)).elim)
    (continuous_apply _) (continuous_apply _)

private theorem row_injective (n : ℕ) : Function.Injective (row n) := by
  intro r s h
  funext j
  let b := max (r (Nat.pair n 0)) (s (Nat.pair n 0))
  have h₁ : r (Nat.pair n 0) ≤ Nat.pair j b := (le_max_left ..).trans (Nat.right_le_pair j b)
  have h₂ : s (Nat.pair n 0) ≤ Nat.pair j b := (le_max_right ..).trans (Nat.right_le_pair j b)
  simpa [row, not_lt.mpr h₁, not_lt.mpr h₂] using congrFun h (Nat.pair j b)

private def sectionSet : Set Matrix := {x | ∀ n, x (n + 1) = row n (x 0)}

private theorem section_closed : IsClosed sectionSet := by
  rw [sectionSet, ofPred_forall]
  exact isClosed_iInter fun n ↦ isClosed_eq (project_cont (n + 1))
    ((row_cont n).comp (project_cont 0))

private def modFinite : Setoid Matrix where
  r a b := a =ᶠ[cofinite] b
  iseqv := ⟨fun _ ↦ .rfl, fun h ↦ h.symm, fun h k ↦ h.trans k⟩

private abbrev proj := @Quotient.mk' Matrix modFinite

private theorem proj_eq (a b : Matrix) : proj a = proj b ↔ {n | a n ≠ b n}.Finite :=
  Quotient.eq'.trans eventually_cofinite

private theorem section_injective {a b : Matrix} (ha : a ∈ sectionSet) (hb : b ∈ sectionSet)
    (he : proj a = proj b) : a = b := by
  have h : a =ᶠ[cofinite] b := Quotient.exact' he
  obtain ⟨n, hn, h0⟩ := (h.and (eventually_cofinite_ne 0)).exists
  obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero h0
  have hab := row_injective n ((ha n).symm.trans (hn.trans (hb n)))
  funext j
  cases j with
  | zero => exact hab
  | succ n => rw [ha n, hb n, hab]

private theorem section_dense : Dense (proj '' sectionSet) := by
  apply dense_iff_inter_open.mpr
  rintro W hW ⟨q, hq⟩
  obtain ⟨x, rfl⟩ := (show Function.Surjective proj from @Quotient.mk'_surjective _ modFinite) q
  have ho : IsOpen (proj ⁻¹' W) := hW.preimage (continuous_quotient_mk' (s := modFinite))
  obtain ⟨_, ⟨U, hU, rfl⟩, hx, hsub⟩ := box_basis.exists_subset_of_mem_open hq ho
  have hc (n : ℕ) : ∃ l, PiNat.cylinder (x (n + 1)) l ⊆ U (n + 1) := by
    obtain ⟨_, ⟨z, l, rfl⟩, hz, hs⟩ := (PiNat.isTopologicalBasis_cylinders (fun _ ↦ ℕ))
      |>.exists_subset_of_mem_open (hx (n + 1)) (hU (n + 1))
    exact ⟨l, (PiNat.mem_cylinder_iff_eq.mp hz) ▸ hs⟩
  choose l hl using hc
  let data (n : ℕ) : ℕ → ℕ
    | 0 => l n
    | k + 1 => x (n + 1) k
  let r : P := fun j ↦ data (Nat.unpair j).1 (Nat.unpair j).2
  have hr (n k : ℕ) : r (Nat.pair n k) = data n k := by simp [r]
  have hrow (n : ℕ) : row n r ∈ U (n + 1) := by
    apply hl
    exact PiNat.mem_cylinder_iff.mpr fun k hk ↦ by simp [row, hr, data, hk]
  let a : Matrix := fun j ↦ Nat.casesOn j r (fun n ↦ row n r)
  let b : Matrix := fun j ↦ Nat.casesOn j (x 0) (fun n ↦ row n r)
  have hb : b ∈ proj ⁻¹' W := hsub fun n ↦ by cases n <;> first | exact hx 0 | apply hrow
  have he : proj a = proj b := (proj_eq _ _).mpr ((finite_singleton 0).subset (by
    intro j hj
    cases j with
    | zero => rfl
    | succ n => exact (hj rfl).elim))
  exact ⟨proj a, he ▸ hb, a, fun _ ↦ rfl, rfl⟩

/-- The box power of the irrationals has a closed partial section with dense image modulo
finite changes of coordinates. -/
theorem proved : PearlP30BoxIrrationalsClosedSectionDenseNabla :=
  ⟨Quotient modFinite, inferInstance, proj, sectionSet, isQuotientMap_quotient_mk' (X := Matrix),
    proj_eq, section_closed, section_dense, fun _ ha _ hb ↦ section_injective ha hb⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4263

