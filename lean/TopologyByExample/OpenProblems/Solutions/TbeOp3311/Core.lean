/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3311.Basic
public import TopologyByExample.OpenProblems.Solutions.TbeOp3311.Kunen41
public import TopologyByExample.OpenProblems.Solutions.TbeOp3311.NormalForm.Extract

/-!
# No continuous injection from the Bohr topology of `V₂` into that of `V₃`

Let `V₂ = ℕ →₀ ZMod 2` and `V₃ = ℕ →₀ ZMod 3`, with the topologies `linTop` (the Bohr topologies
of these discrete groups). Following Kunen, a continuous map `f : V₂ → V₃` is studied on the
vectors `e_α = e_{α 0} + e_{α 1} + e_{α 2} + e_{α 3}` for strictly increasing `α : Fin 4 → ℕ`:
continuity at `0` says that for every functional `φ` on `V₃` there is a finite colouring of `ℕ`
such that `φ (f e_α) = φ (f 0)` whenever the entries of `α` pair off by colour. Combined with the
normal form theorem and Kunen's case analysis this forces `f e_α = f 0` for some `α`, so `f` is
not injective (`not_injective_of_continuous`). In particular the two spaces are not homeomorphic
(`not_nonempty_homeomorph`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.Bohr

/-- The vector `e_{α 0} + e_{α 1} + e_{α 2} + e_{α 3}`. -/
noncomputable def esum (α : Fin 4 → ℕ) : ℕ →₀ ZMod 2 := ∑ j, Finsupp.single (α j) 1

/-- A sum of four distinct basis vectors is nonzero. -/
theorem esum_ne_zero {α : Fin 4 → ℕ} (hα : StrictMono α) : esum α ≠ 0 := by
  intro h
  have := congrArg (fun x : ℕ →₀ ZMod 2 => x (α 0)) h
  simp only [esum, Fin.sum_univ_four, Finsupp.add_apply, Finsupp.coe_zero, Pi.zero_apply,
    Finsupp.single_eq_same] at this
  rw [Finsupp.single_eq_of_ne (hα.injective.ne (by decide)),
    Finsupp.single_eq_of_ne (hα.injective.ne (by decide)),
    Finsupp.single_eq_of_ne (hα.injective.ne (by decide))] at this
  simp at this

/-- Continuity of `f` at `0` in terms of colourings. -/
theorem paired_of_continuous {f : (ℕ →₀ ZMod 2) → (ℕ →₀ ZMod 3)}
    (hf : @Continuous _ _ (linTop 2 _) (linTop 3 _) f) (φ : (ℕ →₀ ZMod 3) →ₗ[ZMod 3] ZMod 3) :
    ∃ (T : Type) (_ : Finite T) (κ : ℕ → T), ∀ α : Fin 4 → ℕ, StrictMono α → Paired κ α →
      φ (f (esum α) - f 0) = 0 := by
  have hU : {y | φ y = φ (f 0)} ∈ @nhds _ (linTop 3 _) (f 0) :=
    mem_nhds_linTop.2 ⟨{φ}, by simp⟩
  have hV := @ContinuousAt.preimage_mem_nhds _ _ (linTop 2 _) (linTop 3 _) f 0 _
    (@Continuous.continuousAt _ _ (linTop 2 _) (linTop 3 _) f 0 hf) hU
  obtain ⟨F, hF⟩ := mem_nhds_linTop.1 hV
  refine ⟨F → ZMod 2, inferInstance, fun n ψ => ψ.val (Finsupp.single n 1), fun α _ hα => ?_⟩
  have key : ∀ ψ ∈ F, ψ (esum α) = ψ 0 := by
    intro ψ hψ
    have h2 : ∀ x y : ZMod 2, x + x + y + y = 0 := by decide
    have h2' : ∀ x y : ZMod 2, x + y + y + x = 0 := by decide
    have h2'' : ∀ x y : ZMod 2, x + y + x + y = 0 := by decide
    simp only [esum, Fin.sum_univ_four, map_add, map_zero]
    rcases hα with ⟨h01, h23⟩ | ⟨h02, h13⟩ | ⟨h03, h12⟩
    · have a := congrFun h01 ⟨ψ, hψ⟩
      have b := congrFun h23 ⟨ψ, hψ⟩
      simp only at a b
      rw [a, b]; exact h2 _ _
    · have a := congrFun h02 ⟨ψ, hψ⟩
      have b := congrFun h13 ⟨ψ, hψ⟩
      simp only at a b
      rw [a, b]; exact h2'' _ _
    · have a := congrFun h03 ⟨ψ, hψ⟩
      have b := congrFun h12 ⟨ψ, hψ⟩
      simp only at a b
      rw [a, b]; exact h2' _ _
  have := hF key
  simp only [Set.mem_preimage, Set.mem_ofPred_eq] at this
  rw [map_sub, this, sub_self]

/-- **Kunen.** There is no continuous injection from `V₂` with its Bohr topology into `V₃` with
its Bohr topology. -/
theorem not_injective_of_continuous {f : (ℕ →₀ ZMod 2) → (ℕ →₀ ZMod 3)}
    (hf : @Continuous _ _ (linTop 2 _) (linTop 3 _) f) : ¬ Function.Injective f := by
  intro hinj
  let X : (Fin 4 → ℕ) → (ℕ →₀ ZMod 3) := fun α => f (esum α) - f 0
  obtain ⟨a, W, ha, hW, hLI, Y, hY, hXY⟩ := NormalForm.exists_normalForm_seq (K := ZMod 3) X
  have hcont : ∀ φ : (ℕ →₀ ZMod 3) →ₗ[ZMod 3] ZMod 3, ∃ (T : Type) (_ : Finite T) (κ : ℕ → T),
      ∀ α : Fin 4 → ℕ, StrictMono α → Paired κ α → φ (X (a ∘ α)) = 0 := by
    intro φ
    obtain ⟨T, hT, κ, hκ⟩ := paired_of_continuous hf φ
    exact ⟨T, hT, κ ∘ a, fun α hα hp => hκ (a ∘ α) (ha.comp hα) hp⟩
  obtain ⟨α, hα, h0⟩ := exists_eq_zero_of_paired_of_normalForm (fun α => X (a ∘ α)) hcont W hW
    hLI Y hY hXY
  exact esum_ne_zero (ha.comp hα) (hinj (sub_eq_zero.1 h0) |>.trans rfl)

/-- The Bohr topologies of `V₂` and `V₃` are not homeomorphic. -/
theorem not_nonempty_homeomorph :
    ¬ Nonempty (@Homeomorph (ℕ →₀ ZMod 2) (ℕ →₀ ZMod 3) (linTop 2 _) (linTop 3 _)) := by
  rintro ⟨h⟩
  exact not_injective_of_continuous
    (@Homeomorph.continuous _ _ (linTop 2 _) (linTop 3 _) h)
    (@Homeomorph.injective _ _ (linTop 2 _) (linTop 3 _) h)

end TopologyByExample.Bohr
