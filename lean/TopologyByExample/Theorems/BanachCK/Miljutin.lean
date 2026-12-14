/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Decomposition
public import TopologyByExample.Theorems.BanachCK.ExtensionOperator
public import TopologyByExample.Theorems.BanachCK.MilutinAveraging
public import TopologyByExample.Theorems.BanachCK.OnePointProduct
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.MetricSpace.Polish

/-!
# Miljutin's theorem: the spaces `C(K)` for uncountable compact metrizable `K`

**Theorem (Miljutin 1966).** If `K` and `L` are uncountable compact metrizable spaces, then
`C(K, ℝ)` and `C(L, ℝ)` are isomorphic as Banach spaces (continuous linear equivalence). In
particular each is isomorphic to `C(ℕ → Bool, ℝ)` and to `C(unitInterval, ℝ)`.

This is the classical theorem of A. A. Miljutin (Milutin). The proof formalised here is an
elementary write-up of the classical argument via extension and averaging operators and the
Pełczyński decomposition method: with `W = ℕ → Fin 3` and `L₀ = OnePoint ℕ × W`, one shows

* `C(L₀) ≃ c₀(C(W)) ≃ c₀(C(L₀))` (the `c₀` calculus and `C(OnePoint ℕ × W) ≃ c₀(C(W))`);
* `C(K) ◁ C(W) ◁ C(L₀)` for every nonempty compact metrizable `K` (Miljutin's averaging operator,
  `TopologyByExample.Theorems.BanachCK.MilutinAveraging`);
* `C(L₀) ◁ C(K)` for every uncountable compact metrizable `K`, because `L₀` embeds continuously and
  injectively in the Cantor space, which maps continuously and injectively into `K`
  (Dugundji-type extension operator,
  `TopologyByExample.Theorems.BanachCK.ExtensionOperator`);

and the decomposition method (`TopologyByExample.Theorems.BanachCK.Decomposition`) gives
`C(K) ≃L C(L₀)`.

## Main declarations

* `BanachCK.nonempty_continuousLinearEquiv_cc_of_uncountable`: Miljutin's theorem.
* `BanachCK.nonempty_continuousLinearEquiv_cantorSpace`: `C(K) ≃L C(ℕ → Bool)`.

## References

* A. A. Miljutin, *Isomorphism of the spaces of continuous functions over compact sets of the
  cardinality of the continuum*, Teor. Funkcii Funkcional. Anal. i Priložen. 2 (1966), 150–156.
* A. Pełczyński, *Linear extensions, linear averagings, and their applications to linear
  topological classification of spaces of continuous functions*, Dissertationes Math. 58 (1968).
* F. Albiac and N. J. Kalton, *Topics in Banach Space Theory*, Chapter 4.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped ZeroAtInfty

namespace TopologyByExample

namespace BanachCK

noncomputable section

namespace Miljutin

/-- The model compact space `L₀ = OnePoint ℕ × (ℕ → Fin 3)`. -/
abbrev L₀ : Type := OnePoint ℕ × (ℕ → Fin 3)

/-- `C(L₀) ≃L c₀(C(L₀))`. -/
def selfC0 : C(L₀, ℝ) ≃L[ℝ] C₀(ℕ, C(L₀, ℝ)) :=
  let e : C(L₀, ℝ) ≃L[ℝ] C₀(ℕ, C(ℕ → Fin 3, ℝ)) := onePointProdEquivC0 (ℕ → Fin 3)
  e.trans (C0.squareEquiv.symm.trans (C0.mapEquiv e.symm))

/-- `C(K) ◁ C(L₀)` for nonempty compact metrizable `K`. -/
theorem hasComplementedEmbedding_left {K : Type*} [TopologicalSpace K] [CompactSpace K]
    [TopologicalSpace.MetrizableSpace K] [Nonempty K] :
    HasComplementedEmbedding ℝ C(K, ℝ) C(L₀, ℝ) :=
  (hasComplementedEmbedding_of_compact_metrizable (K := K)).trans
    ⟨ComplementedEmbedding.ofSectionRetraction
      (⟨fun w => ((OnePoint.infty : OnePoint ℕ), w), by fun_prop⟩ : C(ℕ → Fin 3, L₀))
      (ContinuousMap.snd : C(L₀, ℕ → Fin 3)) fun _ => rfl⟩

open scoped Classical in
/-- The indicator of the clopen point `↑k` of `OnePoint ℕ`. -/
def pointIndicator (k : ℕ) (x : OnePoint ℕ) : Bool := decide (x = (k : OnePoint ℕ))

theorem continuous_pointIndicator (k : ℕ) : Continuous (pointIndicator k) := by
  rw [continuous_discrete_rng]
  have hopen : IsOpen ({(k : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
    have := OnePoint.isOpenMap_coe _ (isOpen_discrete ({k} : Set ℕ))
    simpa using this
  have hclosed : IsClosed ({(k : OnePoint ℕ)} : Set (OnePoint ℕ)) := isClosed_singleton
  intro b
  cases b
  · have : pointIndicator k ⁻¹' {false} = ({(k : OnePoint ℕ)} : Set (OnePoint ℕ))ᶜ := by
      ext x; simp [pointIndicator]
    rw [this]; exact hclosed.isOpen_compl
  · have : pointIndicator k ⁻¹' {true} = ({(k : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
      ext x; simp [pointIndicator]
    rw [this]; exact hopen

/-- A continuous injection `L₀ → (ℕ → Bool)`, using the coordinates `3k` for the position of the
`OnePoint ℕ` factor and `3m + 1`, `3m + 2` for whether the `m`-th digit is `1` or `2`. -/
def toCantor (p : L₀) : ℕ → Bool := fun j =>
  if j % 3 = 0 then pointIndicator (j / 3) p.1
  else if j % 3 = 1 then decide (p.2 (j / 3) = 1)
  else decide (p.2 (j / 3) = 2)

theorem continuous_toCantor : Continuous toCantor := by
  refine continuous_pi fun j => ?_
  unfold toCantor
  split_ifs
  · exact (continuous_pointIndicator _).comp continuous_fst
  · exact (continuous_of_discreteTopology (f := fun d : Fin 3 => decide (d = 1))).comp
      ((continuous_apply _).comp continuous_snd)
  · exact (continuous_of_discreteTopology (f := fun d : Fin 3 => decide (d = 2))).comp
      ((continuous_apply _).comp continuous_snd)

theorem fin_three_eq_of_iff : ∀ a b : Fin 3, ((a = 1) ↔ (b = 1)) → ((a = 2) ↔ (b = 2)) → a = b := by
  decide

theorem injective_toCantor : Function.Injective toCantor := by
  rintro ⟨x, w⟩ ⟨x', w'⟩ h
  have hc : ∀ j, toCantor (x, w) j = toCantor (x', w') j := fun j => by rw [h]
  have hw : ∀ m, w m = w' m := by
    intro m
    have e1 : (3 * m + 1) % 3 = 1 := by omega
    have e2 : (3 * m + 2) % 3 = 2 := by omega
    have d1 : (3 * m + 1) / 3 = m := by omega
    have d2 : (3 * m + 2) / 3 = m := by omega
    have h1 : (w m = 1) ↔ (w' m = 1) := by simpa [toCantor, e1, d1] using hc (3 * m + 1)
    have h2 : (w m = 2) ↔ (w' m = 2) := by simpa [toCantor, e2, d2] using hc (3 * m + 2)
    exact fin_three_eq_of_iff _ _ h1 h2
  have hx : x = x' := by
    have key : ∀ k : ℕ, (x = (k : OnePoint ℕ)) ↔ (x' = (k : OnePoint ℕ)) := fun k => by
      have h0 := hc (3 * k)
      have e0 : (3 * k) % 3 = 0 := by omega
      have d0 : (3 * k) / 3 = k := by omega
      have h0' : pointIndicator k x = pointIndicator k x' := by
        have := h0
        simp only [toCantor, e0, d0, ↓reduceIte] at this
        exact this
      simpa [pointIndicator] using h0'
    induction x using OnePoint.rec with
    | infty =>
      induction x' using OnePoint.rec with
      | infty => rfl
      | coe k => exact absurd ((key k).2 rfl) (by simp)
    | coe k =>
      induction x' using OnePoint.rec with
      | infty => exact absurd ((key k).1 rfl).symm (by simp)
      | coe k' =>
        have := (key k).1 rfl
        exact this.symm
  exact Prod.ext hx (funext hw)

/-- `C(L₀) ◁ C(K)` for uncountable compact metrizable `K`. -/
theorem hasComplementedEmbedding_right {K : Type*} [TopologicalSpace K] [CompactSpace K]
    [TopologicalSpace.MetrizableSpace K] (hK : ¬ Countable K) :
    HasComplementedEmbedding ℝ C(L₀, ℝ) C(K, ℝ) := by
  let _ : MetricSpace K := TopologicalSpace.metrizableSpaceMetric K
  obtain ⟨f, -, hf, hfi⟩ := (isClosed_univ (X := K)).exists_nat_bool_injection_of_not_countable
    (by rwa [Set.countable_univ_iff])
  exact hasComplementedEmbedding_of_injective
    (⟨f ∘ toCantor, hf.comp continuous_toCantor⟩ : C(L₀, K))
    (hfi.comp injective_toCantor)

theorem not_countable_nat_bool : ¬ Countable (ℕ → Bool) := by
  intro h
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hg fun k => !g k k
  have := congrFun hn n
  simp at this

end Miljutin

open Miljutin in
/-- **Miljutin's theorem.** If `K` is an uncountable compact metrizable space, then `C(K, ℝ)` is
isomorphic to `C(L₀, ℝ)` where `L₀ = OnePoint ℕ × (ℕ → Fin 3)`. -/
theorem nonempty_continuousLinearEquiv_cc_L₀ {K : Type*} [TopologicalSpace K] [CompactSpace K]
    [TopologicalSpace.MetrizableSpace K] (hK : ¬ Countable K) :
    Nonempty (C(K, ℝ) ≃L[ℝ] C(L₀, ℝ)) := by
  have : Nonempty K := not_isEmpty_iff.1 fun h => hK inferInstance
  exact nonempty_continuousLinearEquiv_of_decomposition hasComplementedEmbedding_left
    (hasComplementedEmbedding_right hK) ⟨selfC0⟩

/-- **Miljutin's theorem.** Any two uncountable compact metrizable spaces `K`, `L` have
isomorphic Banach spaces of continuous real functions. -/
theorem nonempty_continuousLinearEquiv_cc_of_uncountable {K L : Type*} [TopologicalSpace K]
    [CompactSpace K] [TopologicalSpace.MetrizableSpace K] [TopologicalSpace L] [CompactSpace L]
    [TopologicalSpace.MetrizableSpace L] (hK : ¬ Countable K) (hL : ¬ Countable L) :
    Nonempty (C(K, ℝ) ≃L[ℝ] C(L, ℝ)) := by
  obtain ⟨e⟩ := nonempty_continuousLinearEquiv_cc_L₀ hK
  obtain ⟨e'⟩ := nonempty_continuousLinearEquiv_cc_L₀ hL
  exact ⟨e.trans e'.symm⟩

/-- For an uncountable compact metrizable `K`, `C(K, ℝ) ≃L C(ℕ → Bool, ℝ)`. -/
theorem nonempty_continuousLinearEquiv_cantorSpace {K : Type*} [TopologicalSpace K]
    [CompactSpace K] [TopologicalSpace.MetrizableSpace K] (hK : ¬ Countable K) :
    Nonempty (C(K, ℝ) ≃L[ℝ] C(ℕ → Bool, ℝ)) :=
  nonempty_continuousLinearEquiv_cc_of_uncountable hK
    Miljutin.not_countable_nat_bool

end

end BanachCK

end TopologyByExample
