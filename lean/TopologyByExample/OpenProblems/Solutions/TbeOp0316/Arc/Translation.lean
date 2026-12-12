/-
Copyright (c) 2026 Lucas Wiman and Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Arc.Character
import TopologyByExample.OpenProblems.Solutions.CompactAbelian.L2ConvolutionCompact
import Mathlib.MeasureTheory.Measure.Haar.Basic

/-!
# A character of infinite order on a cyclic closure in a compact connected group

Use the left regular representation of a compact group on Haar `L²`. The translates
of one continuous function give a compact operator `T` intertwining the representation
with itself. If the function separates `g` from `1`, the difference of two translates
detects that the range of `T†T` is moved by `g`. Restricting to a finite-dimensional
eigenspace gives a continuous family to which the determinant argument applies.

The translation and compact operator arguments adapt Lucas Wiman's
`CompactAbelian.L2ConvolutionCompact` and `CompactAbelian.PeterWeyl`, written by Claude
(Anthropic's AI model) under his direction. We use the left action by inverse translation
to cover noncommutative groups and use a difference vector in place of disjoint supports.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316.Arc

open MeasureTheory Set Topology Module Module.End
open TopologyByExample.OpenProblems.Solutions.CompactAbelian
open scoped ComplexInnerProductSpace

section Translation

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [MeasurableSpace G] [BorelSpace G] (μ : Measure G) [μ.IsMulLeftInvariant]

def shift (a : G) : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ :=
  (Lp.compMeasurePreservingₗᵢ ℂ (a⁻¹ * ·) (measurePreserving_mul_left μ a⁻¹)).toContinuousLinearMap

lemma shift_ae (a : G) (v : Lp ℂ 2 μ) : shift μ a v =ᵐ[μ] v ∘ (a⁻¹ * ·) :=
  Lp.coeFn_compMeasurePreserving v _

lemma shift_norm (a : G) (v : Lp ℂ 2 μ) : ‖shift μ a v‖ = ‖v‖ :=
  (Lp.compMeasurePreservingₗᵢ ℂ _ (measurePreserving_mul_left μ a⁻¹)).norm_map v

lemma shift_inner (a : G) (v w : Lp ℂ 2 μ) :
    ⟪shift μ a v, shift μ a w⟫ = ⟪v, w⟫ :=
  (Lp.compMeasurePreservingₗᵢ ℂ _ (measurePreserving_mul_left μ a⁻¹)).inner_map_map v w

lemma shift_one (v : Lp ℂ 2 μ) : shift μ 1 v = v := by
  apply Lp.ext
  simpa [Function.comp_def] using shift_ae μ 1 v

lemma shift_mul (a b : G) (v : Lp ℂ 2 μ) :
    shift μ (a * b) v = shift μ a (shift μ b v) := by
  apply Lp.ext
  have h := (measurePreserving_mul_left μ a⁻¹).quasiMeasurePreserving.ae_eq_comp
    (shift_ae μ b v)
  filter_upwards [shift_ae μ (a * b) v, shift_ae μ a (shift μ b v), h] with x hx hy hz
  rw [hx, hy, hz]
  simp [mul_assoc]

lemma shift_move (a : G) (v w : Lp ℂ 2 μ) :
    ⟪shift μ a v, w⟫ = ⟪v, shift μ a⁻¹ w⟫ := by
  rw [← shift_inner μ a⁻¹, ← shift_mul, inv_mul_cancel, shift_one]

variable [CompactSpace G] [IsFiniteMeasure μ]

def translate (f : C(G, ℂ)) : C(G, C(G, ℂ)) :=
  ContinuousMap.curry ⟨fun p : G × G => f (p.1⁻¹ * p.2),
    f.continuous.comp (continuous_fst.inv.mul continuous_snd)⟩

def orbit (f : C(G, ℂ)) : C(G, Lp ℂ 2 μ) :=
  ⟨fun x => ContinuousMap.toLp 2 μ ℂ (translate f x),
    (ContinuousMap.toLp 2 μ ℂ).continuous.comp (translate f).continuous⟩

lemma shift_toLp (f : C(G, ℂ)) (a : G) :
    shift μ a (ContinuousMap.toLp 2 μ ℂ f) = orbit μ f a := by
  apply Lp.ext
  have h := (measurePreserving_mul_left μ a⁻¹).quasiMeasurePreserving.ae_eq_comp
    (ContinuousMap.coeFn_toLp (p := 2) (𝕜 := ℂ) μ f)
  filter_upwards [shift_ae μ a (ContinuousMap.toLp 2 μ ℂ f), h,
    ContinuousMap.coeFn_toLp (p := 2) (𝕜 := ℂ) μ (translate f a)] with x hx hy hz
  exact hx.trans (hy.trans hz.symm)

lemma shift_orbit (f : C(G, ℂ)) (a b : G) :
    shift μ a (orbit μ f b) = orbit μ f (a * b) := by
  rw [← shift_toLp, ← shift_mul, shift_toLp]

def conv (k : C(G, ℂ)) : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ :=
  (ContinuousMap.toLp 2 μ ℂ).comp (evalCLM (orbit μ k))

lemma eval_shift (k : C(G, ℂ)) (a : G) (v : Lp ℂ 2 μ) :
    evalCLM (orbit μ k) (shift μ a v) = translate (evalCLM (orbit μ k) v) a := by
  ext x
  change ⟪orbit μ k x, shift μ a v⟫ = ⟪orbit μ k (a⁻¹ * x), v⟫
  rw [← shift_orbit, shift_move, inv_inv]

lemma shift_conv (k : C(G, ℂ)) (a : G) (v : Lp ℂ 2 μ) :
    shift μ a (conv μ k v) = conv μ k (shift μ a v) := by
  simp only [conv, ContinuousLinearMap.comp_apply, shift_toLp, eval_shift]
  rfl

lemma continuous_shift_conv (k : C(G, ℂ)) (v : Lp ℂ 2 μ) :
    Continuous fun a => shift μ a (conv μ k v) := by
  simp only [conv, ContinuousLinearMap.comp_apply, shift_toLp]
  exact (orbit μ _).continuous

def square (k : C(G, ℂ)) : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ :=
  (conv μ k).adjoint.comp (conv μ k)

lemma shift_square (k : C(G, ℂ)) (a : G) (v : Lp ℂ 2 μ) :
    shift μ a (square μ k v) = square μ k (shift μ a v) := by
  refine ext_inner_right ℂ fun w => ?_
  rw [shift_move]
  simp only [square, ContinuousLinearMap.comp_apply, ContinuousLinearMap.adjoint_inner_left]
  rw [← shift_conv, ← shift_conv, shift_move]

lemma continuous_shift_square (k : C(G, ℂ)) (v : Lp ℂ 2 μ) :
    Continuous fun a => shift μ a (square μ k v) := by
  simp_rw [shift_square, square, ContinuousLinearMap.comp_apply, ← shift_conv]
  exact (conv μ k).adjoint.continuous.comp (continuous_shift_conv μ k v)

omit [μ.IsMulLeftInvariant] in
lemma square_compact (k : C(G, ℂ)) : IsCompactOperator (square μ k) :=
  ((isCompactOperator_evalCLM (orbit μ k)).clm_comp (ContinuousMap.toLp 2 μ ℂ)).clm_comp _

omit [μ.IsMulLeftInvariant] in
lemma square_symmetric (k : C(G, ℂ)) :
    (square μ k : Lp ℂ 2 μ →ₗ[ℂ] Lp ℂ 2 μ).IsSymmetric := by
  have h := (IsSelfAdjoint.star_mul_self (conv μ k)).isSymmetric
  rwa [ContinuousLinearMap.star_eq_adjoint] at h

variable [μ.IsOpenPosMeasure]

lemma moves_conv {k : C(G, ℂ)} {g : G} (hk : k g ≠ k 1) :
    ∃ v : Lp ℂ 2 μ, shift μ g (conv μ k v) ≠ conv μ k v := by
  let v := orbit μ k g⁻¹ - orbit μ k 1
  refine ⟨v, fun h => ?_⟩
  have hdiff : v ≠ 0 := by
    rw [show v = _ from rfl, sub_ne_zero]
    intro he
    have ht : translate k g⁻¹ = translate k 1 := (ContinuousMap.toLp_inj μ).mp he
    have hx : k ((g⁻¹)⁻¹ * 1) = k (1⁻¹ * 1) := congrArg (fun f : C(G, ℂ) => f 1) ht
    exact hk (by simpa using hx)
  rw [shift_conv] at h
  simp only [conv, ContinuousLinearMap.comp_apply, ContinuousMap.toLp_inj, eval_shift] at h
  have hinner : ⟪orbit μ k (g⁻¹ * 1), v⟫ = ⟪orbit μ k 1, v⟫ :=
    congrArg (fun f : C(G, ℂ) => f 1) h
  rw [mul_one] at hinner
  exact inner_self_ne_zero.mpr hdiff ((inner_sub_left _ _ _).trans (sub_eq_zero.mpr hinner))

lemma moves_square_range {k : C(G, ℂ)} {g : G} (hk : k g ≠ k 1) :
    ∃ y ∈ LinearMap.range (square μ k : Lp ℂ 2 μ →ₗ[ℂ] Lp ℂ 2 μ), shift μ g y ≠ y := by
  obtain ⟨v, hv⟩ := moves_conv μ hk
  refine ⟨square μ k v, ⟨v, rfl⟩, fun h => hv ?_⟩
  have hker : shift μ g v - v ∈ (square μ k : Lp ℂ 2 μ →ₗ[ℂ] Lp ℂ 2 μ).ker := by
    rw [LinearMap.mem_ker, ContinuousLinearMap.coe_coe, map_sub, ← shift_square, h, sub_self]
  rw [square, ContinuousLinearMap.ker_adjoint_comp_self, LinearMap.mem_ker,
    ContinuousLinearMap.coe_coe, map_sub, ← shift_conv, sub_eq_zero] at hker
  exact hker

lemma moved_eigenvector {k : C(G, ℂ)} {g : G} (hk : k g ≠ k 1) :
    ∃ (m c : ℂ) (v : Lp ℂ 2 μ), m ≠ 0 ∧ c ≠ 1 ∧ v ≠ 0 ∧
      square μ k v = m • v ∧ shift μ g v = c • v := by
  obtain ⟨y, hy, hne⟩ := moves_square_range μ hk
  obtain ⟨m, v, f, hm, hv, hs, hf, hg⟩ := exists_common_eigenvector
    (square μ k) (square_compact μ k) (square_symmetric μ k) (fun _ : Unit => shift μ g)
    (fun _ => shift_norm μ g) (fun _ _ => rfl)
    (fun _ => ContinuousLinearMap.ext fun w => (shift_square μ k g w).symm)
    (i₀ := ()) hy hne
  exact ⟨m, f (), v, hm, hg, hv, hs, hf ()⟩

include μ in
lemma character_of_separator [T2Space G] [ConnectedSpace G] {k : C(G, ℂ)} {g : G}
    (hk : k g ≠ k 1) :
    ∃ x : G, ∃ χ : ContinuousMonoidHom (Subgroup.zpowers x).topologicalClosure Circle,
      ∀ n : ℕ, n ≠ 0 → ∃ a, χ a ^ n ≠ 1 := by
  obtain ⟨m, c, v, hm, hc, hv, hvS, hvg⟩ := moved_eigenvector μ hk
  let V := eigenspace (square μ k : Lp ℂ 2 μ →ₗ[ℂ] Lp ℂ 2 μ) m
  have : FiniteDimensional ℂ V :=
    ContinuousLinearMap.finite_dimensional_eigenspace (square_compact μ k) m hm
  have hinv (x : G) (w) (hw : w ∈ V) : shift μ x w ∈ V := by
    rw [mem_eigenspace_iff, ContinuousLinearMap.coe_coe] at hw
    rw [mem_eigenspace_iff, ContinuousLinearMap.coe_coe, ← shift_square, hw, map_smul]
  let L (x : G) := (shift μ x : Lp ℂ 2 μ →ₗ[ℂ] Lp ℂ 2 μ).restrict (hinv x)
  have hcont (w : V) : Continuous fun x => L x w := by
    have hw : square μ k w = m • (w.val) := mem_eigenspace_iff.mp w.property
    have hrep : (fun x => shift μ x w) = fun x => m⁻¹ • shift μ x (square μ k w) := by
      funext x
      rw [hw, map_smul, inv_smul_smul₀ hm]
    have horbit : Continuous fun x => shift μ x w := by
      rw [hrep]
      exact (continuous_const (y := m⁻¹)).smul (continuous_shift_square μ k w)
    exact horbit.subtype_mk _
  refine exists_cyclic_character L hcont (fun w => Subtype.ext (shift_one μ w))
    (fun x y w => Subtype.ext (shift_mul μ x y w)) (fun x w => shift_norm μ x w)
    (g := g) hc ?_
  let z : V := ⟨v, mem_eigenspace_iff.mpr hvS⟩
  exact hasEigenvalue_of_hasEigenvector (x := z)
    ⟨mem_eigenspace_iff.mpr (Subtype.ext hvg), fun h => hv (congrArg Subtype.val h)⟩

end Translation

/-- Every nontrivial compact connected group contains a cyclic closure with a
continuous circle character of infinite order. -/
public theorem exists_infinite_character (G : Type*) [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] [T2Space G] [ConnectedSpace G] [Nontrivial G] :
    ∃ x : G, ∃ χ : ContinuousMonoidHom (Subgroup.zpowers x).topologicalClosure Circle,
      ∀ n : ℕ, n ≠ 0 → ∃ a, χ a ^ n ≠ 1 := by
  obtain ⟨g, hg⟩ := exists_ne (1 : G)
  obtain ⟨k, h₀, h₁, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := (1 : G))) (isClosed_singleton (x := g))
    (disjoint_singleton.mpr hg.symm)
  borelize G
  let f : C(G, ℂ) := ⟨fun x => k x, Complex.continuous_ofReal.comp k.continuous⟩
  apply character_of_separator (g := g) (k := f) (Measure.haar : Measure G)
  simp [f, h₀ (mem_singleton (1 : G)), h₁ (mem_singleton g)]

end TopologyByExample.OpenProblems.Solutions.TbeOp0316.Arc
