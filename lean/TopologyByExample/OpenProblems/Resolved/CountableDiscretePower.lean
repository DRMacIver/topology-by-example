/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# Countable powers and pseudo-`(α, β)`-compactness

For `α > β ≥ ℵ₀` with `cf α = ℵ₀`, the countable discrete space has all finite powers
pseudo-`(α, β)`-compact, since a power is a countable set, while its countable power has a
partition into countably many open sets that can be repeated so that no point has a
neighbourhood meeting `α` of them. This settles TBE-OP-3792 as printed.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Order

namespace TopologyByExample.OpenProblems.Resolved.CountableDiscretePower

open PearlTopologyProceedings1

private theorem finite_power {α β : Cardinal.{0}} (hβ : ℵ₀ ≤ β) (h : β < α) (m : ℕ) :
    IsPseudoAlphaBetaCompact (Fin m → ℕ) α β := by
  intro ι U hι hU
  choose x hx using fun i => (hU i).2
  have h₁ : #(Fin m → ℕ) < (succ β).ord.cof := by
    rw [(isRegular_succ hβ).cof_ord]
    exact mk_le_aleph0.trans_lt (hβ.trans_lt (lt_succ β))
  obtain ⟨y, hy⟩ := infinite_pigeonhole_card x (succ β)
    (by rw [hι]; exact succ_le_of_lt h) (hβ.trans (le_succ β)) h₁
  refine ⟨y, fun W _ hyW => ((le_succ β).trans hy).trans (mk_le_mk_of_subset ?_)⟩
  rintro i hi
  exact ⟨y, hyW, by rw [← show x i = y from hi]; exact hx i⟩

private theorem omega_power {α : Cardinal.{0}} (h : ℵ₀ < α) (hc : α.ord.cof = ℵ₀) :
    ¬ IsPseudoAlphaBetaCompact (ℕ → ℕ) α α := by
  intro hX
  have hs : ∃ s : Set α.ord.ToType, IsCofinal s ∧ #s = ℵ₀ := by
    rw [← hc, ← Ordinal.cof_toType]
    exact exists_cof_eq _
  obtain ⟨s, hs, hsc⟩ := hs
  obtain ⟨e⟩ := Cardinal.eq.mp (hsc.trans mk_nat.symm)
  choose g hgs hg using hs
  obtain ⟨x, hx⟩ := hX α.ord.ToType (fun i => {f | f 0 = e ⟨g i, hgs i⟩}) (by simp) fun i =>
    ⟨(isOpen_discrete {e ⟨g i, hgs i⟩}).preimage
      (f := fun f : ℕ → ℕ => f 0) (continuous_apply 0),
      ⟨fun _ => e ⟨g i, hgs i⟩, rfl⟩⟩
  have := hx {f | f 0 = x 0} ((isOpen_discrete {x 0}).preimage
      (f := fun f : ℕ → ℕ => f 0) (continuous_apply 0)) rfl
  refine this.not_gt ?_
  refine (mk_le_mk_of_subset (t := Iic (e.symm (x 0)).val) ?_).trans_lt ?_
  · rintro i ⟨f, hf, hi⟩
    have h₁ : (⟨g i, hgs i⟩ : s) = e.symm (x 0) := by
      rw [Equiv.eq_symm_apply]
      exact hi.symm.trans hf
    exact (hg i).trans_eq (congrArg Subtype.val h₁)
  · exact (mk_Iic_lt _ (by simp) (by simpa using h.le)).trans_eq (by simp)

/-- TBE-OP-3792: the countable discrete space works. -/
theorem op3792 : PearlC27PseudoAlphaBetaCompactOmegaPowerDrop := fun _ _ hβ h hc =>
  ⟨ℕ, inferInstance, inferInstance, inferInstance, finite_power hβ h,
    omega_power (hβ.trans_lt h) hc⟩

end TopologyByExample.OpenProblems.Resolved.CountableDiscretePower
