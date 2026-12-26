/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.ConstantOnSequences
import TopologyByExample.OpenProblems.Resolved.ContractingShift

/-!
# A dense copy of a power of the line in the function space of a nondiscrete space

Let `X` be the space of `ConstantOnSequences`: its points are the injective sequences `s` in
a set `κ` larger than the continuum, which are isolated, and a point `∞`; functions `φ` which
vanish at all `s` on which a given `w : κ → ℝ` is constant are continuous if `φ ∞ = 0`. We add
the discrete space `κ ⊔ (X ∖ {∞}) × ℕ` to `X`. A function on the sum is given by the value `t` at
`∞`, the numbers `φ s`, a function `w` on `κ`, and a real sequence `a s` for each `s`. Consider
the set `D` of all `(t, φ, w, a)` such that `φ s = 0` whenever `w` is constant on `s`. It consists
of continuous functions, and it is dense because `w` can be changed off a finite set.

Let `h s w` be a continuous measure for the distance of `w` from being constant on `s`. The
homeomorphism of `ContractingShift`, applied with the parameter `h s w` for all `s`, shows that
`D` is homeomorphic to the product of the lines with the coordinates `t`, `w`, and a real sequence
for each `s`. So `D` is homeomorphic to a power of the line. This answers three questions of
Tkachuk in the negative. A theorem of Anderson on Hilbert space is not needed.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.DensePowers

open TkachukCpOpenProblems ConstantOnSequences ContractingShift

/-- The points which are added. -/
private def Extra : Type := Set ℝ ⊕ Seq × ℕ

private instance : TopologicalSpace Extra := ⊥

private instance : DiscreteTopology Extra := ⟨rfl⟩

/-- The nondiscrete space. -/
private abbrev Total : Type := Space ⊕ Extra

/-- The coordinates. -/
private abbrev Coordinate : Type := Option Extra

private noncomputable def gauge : (ℕ → ℝ) → ℝ := exists_gauge.choose

private theorem continuous_gauge : Continuous gauge := exists_gauge.choose_spec.1

private theorem gauge_nonneg (x : ℕ → ℝ) : 0 ≤ gauge x := exists_gauge.choose_spec.2.1 x

private theorem gauge_eq_zero {x : ℕ → ℝ} : gauge x = 0 ↔ ∀ i, x i = x 0 :=
  exists_gauge.choose_spec.2.2 x

/-- The parameter and the sequence of a point `s`. -/
private noncomputable def data (p : Coordinate → ℝ) (s : Seq) : ℝ × (ℕ → ℝ) :=
  (gauge fun i ↦ p (some (.inl (s.val i))), fun n ↦ p (some (.inr (s, n))))

private theorem continuous_data (s : Seq) : Continuous fun p ↦ data p s :=
  (continuous_gauge.comp (continuous_pi fun _ ↦ continuous_apply _)).prodMk
    (continuous_pi fun _ ↦ continuous_apply _)

/-- The function with given coordinates. -/
private noncomputable def toFun (p : Coordinate → ℝ) : Total → ℝ :=
  Sum.elim (fun x ↦ p none + Option.elim x 0 fun s ↦ sol (data p s) 0)
    (Sum.elim (fun a ↦ p (some (.inl a))) fun q ↦ out (data p q.1) q.2)

private theorem continuous_toFun (p : Coordinate → ℝ) : Continuous (toFun p) := by
  refine continuous_sumElim.2 ⟨continuous_of_eq (fun a ↦ p (some (.inl a))) fun s hs ↦ ?_,
    continuous_of_discreteTopology⟩
  have h1 : (data p s).1 = 0 := gauge_eq_zero.2 hs
  have h2 : sol (data p s) 0 = 0 := by
    rw [show data p s = (0, (data p s).2) from Prod.ext h1 rfl]
    exact sol_zero _ 0
  exact congrArg (p none + ·) h2

/-- The embedding of the power of the line. -/
private noncomputable def toCp (p : Coordinate → ℝ) : CpSpace Total := ⟨toFun p, continuous_toFun p⟩

private theorem continuous_toCp : Continuous toCp := by
  refine (continuous_pi fun x ↦ ?_).subtype_mk _
  rcases x with x | a | ⟨s, n⟩
  · refine (continuous_apply none).add ?_
    cases x with
    | none => exact continuous_const
    | some s => exact (continuous_sol 0).comp (continuous_data s)
  · exact continuous_apply _
  · exact (continuous_out n).comp (continuous_data s)

private theorem isEmbedding_toCp : IsEmbedding toCp := by
  refine IsInducing.isEmbedding (isInducing_iff_nhds.2 fun p ↦
    le_antisymm (tendsto_iff_comap.1 continuous_toCp.continuousAt) ?_)
  have h1 : ∀ x, Tendsto (fun q ↦ toFun q x) (comap toCp (𝓝 (toCp p))) (𝓝 (toFun p x)) :=
    fun x ↦ (((continuous_apply x).comp continuous_subtypeVal).tendsto (toCp p)).comp
      tendsto_comap
  have h2 : Tendsto (fun q : Coordinate → ℝ ↦ q none) (comap toCp (𝓝 (toCp p)))
      (𝓝 (p none)) := by
    have h := h1 (.inl Space.infty)
    have h3 : ∀ q : Coordinate → ℝ, toFun q (.inl Space.infty) = q none := fun q ↦ add_zero _
    simpa only [h3] using h
  have h3 : ∀ a, Tendsto (fun q : Coordinate → ℝ ↦ q (some (.inl a)))
      (comap toCp (𝓝 (toCp p))) (𝓝 (p (some (.inl a)))) := fun a ↦ h1 (.inr (.inl a))
  change Tendsto id (comap toCp (𝓝 (toCp p))) (𝓝 p)
  refine tendsto_pi_nhds.2 fun i ↦ ?_
  rcases i with _ | a | ⟨s, n⟩
  · exact h2
  · exact h3 a
  · refine tendsto_snd (p := fun q ↦ data q s) (p₀ := data p s) (fun q ↦ gauge_nonneg _)
      (gauge_nonneg _) ((continuous_gauge.tendsto _).comp (tendsto_pi_nhds.2 fun i ↦ h3 _)) ?_
      (fun n ↦ h1 (.inr (.inr (s, n)))) n
    refine ((h1 (.inl (Space.pt s))).sub h2).congr' (.of_forall fun q ↦ ?_) |>.trans_eq ?_
    · exact add_sub_cancel_left (q none) (sol (data q s) 0)
    · exact congrArg 𝓝 (add_sub_cancel_left (p none) (sol (data p s) 0))

/-- Every function can be interpolated at finitely many points. -/
private theorem exists_eqOn (g : Total → ℝ) (I : Finset Total) : ∃ p, ∀ x ∈ I, toFun p x = g x := by
  classical
  let E : Set Seq := {s | .inl (Space.pt s) ∈ I ∨ ∃ n, .inr (.inr (s, n)) ∈ I}
  have hE : E.Countable := by
    have h1 : {s : Seq | (.inl (Space.pt s) : Total) ∈ I}.Finite :=
      I.finite_toSet.preimage fun a _ b _ h ↦ Option.some.inj (Sum.inl_injective h)
    have h2 : {q : Seq × ℕ | (.inr (.inr q) : Total) ∈ I}.Finite :=
      I.finite_toSet.preimage fun a _ b _ h ↦ Sum.inr_injective (Sum.inr_injective h)
    refine (h1.countable.union (h2.image Prod.fst).countable).mono ?_
    rintro s (hs | ⟨n, hn⟩)
    · exact .inl hs
    · exact .inr ⟨(s, n), hn, rfl⟩
  have hF : {a : Set ℝ | (.inr (.inl a) : Total) ∈ I}.Finite :=
    I.finite_toSet.preimage fun a _ b _ h ↦ Sum.inl_injective (Sum.inr_injective h)
  obtain ⟨ψ, hψ⟩ := Set.countable_iff_exists_injOn.1
    (hE.biUnion fun s _ ↦ countable_range s.val)
  let w : Set ℝ → ℝ := fun a ↦ if (.inr (.inl a) : Total) ∈ I then g (.inr (.inl a)) else ψ a
  have hw : ∀ s ∈ E, 0 < gauge fun i ↦ w (s.val i) := fun s hs ↦ by
    refine lt_of_le_of_ne (gauge_nonneg _) fun h ↦ ?_
    have h1 := gauge_eq_zero.1 h.symm
    have h2 : {i | (.inr (.inl (s.val i)) : Total) ∈ I}.Finite :=
      Set.Finite.preimage (f := s.val) s.property.injOn hF
    obtain ⟨i, hi⟩ := h2.infinite_compl.nonempty
    obtain ⟨j, hj, hij⟩ := h2.infinite_compl.exists_notMem_finset {i}
    have h3 : w (s.val i) = w (s.val j) := (h1 i).trans (h1 j).symm
    rw [show w (s.val i) = ψ (s.val i) from ite_eq_right hi,
      show w (s.val j) = ψ (s.val j) from ite_eq_right hj] at h3
    exact hij (Finset.mem_singleton.2 (s.property (hψ
      (mem_biUnion hs (mem_range_self i)) (mem_biUnion hs (mem_range_self j))
      (Nat.cast_injective h3))).symm)
  have hc : ∀ s, ∃ c : ℕ → ℝ, s ∈ E →
      sol (gauge fun i ↦ w (s.val i), c) 0 = g (.inl (Space.pt s)) - g (.inl Space.infty) ∧
      out (gauge fun i ↦ w (s.val i), c) = fun n ↦ g (.inr (.inr (s, n))) := fun s ↦ by
    by_cases hs : s ∈ E
    · obtain ⟨c, h⟩ := exists_eq (hw s hs) (g (.inl (Space.pt s)) - g (.inl Space.infty))
        fun n ↦ g (.inr (.inr (s, n)))
      exact ⟨c, fun _ ↦ h⟩
    · exact ⟨0, fun h ↦ (hs h).elim⟩
  choose c hc using hc
  let p : Coordinate → ℝ := fun i ↦ i.elim (g (.inl Space.infty)) (Sum.elim w fun q ↦ c q.1 q.2)
  refine ⟨p, fun x hx ↦ ?_⟩
  rcases x with (_ | s) | a | ⟨s, n⟩
  · exact add_zero _
  · exact (congrArg (g (.inl Space.infty) + ·) (hc s (.inl hx)).1).trans (add_sub_cancel _ _)
  · exact ite_eq_left hx
  · exact congrFun (hc s (.inr ⟨n, hx⟩)).2 n

private theorem dense_range_toCp : Dense (range toCp) := by
  refine dense_iff_inter_open.2 fun O hO ⟨g, hg⟩ ↦ ?_
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hO
  obtain ⟨I, u, hu, huV⟩ := isOpen_pi_iff.1 hV g.val hg
  obtain ⟨p, hp⟩ := exists_eqOn g.val I
  refine ⟨toCp p, huV fun x hx ↦ ?_, mem_range_self p⟩
  exact (congrArg (· ∈ u x) (hp x hx)).mpr (hu x hx).2

private theorem not_discreteTopology_total : ¬ DiscreteTopology Total := fun _ ↦
  not_discreteTopology (IsEmbedding.inl (X := Space) (Y := Extra)).discreteTopology

private noncomputable def homeo : range toCp ≃ₜ (Coordinate → ℝ) :=
  isEmbedding_toCp.toHomeomorph.symm

/-- **TBE-OP-1461**, negative answer. -/
theorem op1461 : ¬ DenseCpHomeoRealPowerImpliesDiscrete := fun h ↦
  not_discreteTopology_total
    (h Total Coordinate (range toCp) inferInstance dense_range_toCp ⟨homeo⟩)

/-- **TBE-OP-3209**, negative answer. -/
theorem op3209 : ¬ DenseCpClosedImageOfRealPowerImpliesDiscrete := fun h ↦
  not_discreteTopology_total (h Total Coordinate (range toCp) inferInstance dense_range_toCp
    ⟨homeo.symm, homeo.symm.continuous, homeo.symm.isClosedMap, homeo.symm.surjective⟩)

/-- **TBE-OP-2765**, negative answer. -/
theorem op2765 : ¬ DenseEmbeddingPolishProductInCpImpliesDiscrete := fun h ↦
  not_discreteTopology_total (h Total Coordinate (fun _ ↦ ℝ) inferInstance
    (fun _ ↦ inferInstance) ⟨toCp, isEmbedding_toCp, dense_range_toCp⟩)

end TopologyByExample.OpenProblems.Resolved.DensePowers

end
