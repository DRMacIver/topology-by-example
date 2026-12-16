/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman
-/
module

import Mathlib.Algebra.Category.Grp.Injective
import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.MeasureTheory.Measure.Haar.Basic
public import Mathlib.Topology.Algebra.ContinuousMonoidHom
import Mathlib.Topology.Instances.Matrix
public import TopologyByExample.Theorems.CompactAbelian.L2ConvolutionCompact
public import TopologyByExample.Theorems.CompactAbelian.PeterWeyl
public import TopologyByExample.Theorems.CompactAbelian.SeparableQuotientOnto
public import TopologyByExample.Theorems.SparseTwin012

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0316`

Consolidated from 5 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0316/Arc/Abelian.lean
section _Consolidated_001

/-!
# Paths in compact abelian groups

Evaluation embeds a compact abelian group in a product of circles. Every abstract
circle-valued character on the group of continuous characters belongs to the image.
Indeed, a separating character on the quotient would give a finite integral relation
among the coordinates which the proposed point must respect. Now an infinite-order
coordinate allows a real-valued additive map on the dual by divisibility. Exponentiating
its scalar multiples traces a path in the evaluation image.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

open CompactAbelian

private theorem lift_character {G : Type} [CommGroup G] [TopologicalSpace G]
    [CompactSpace G] (φ : ContinuousMonoidHom G Circle →* Circle) :
    ∃ g : G, ∀ χ, χ g = φ χ := by
  let A := ContinuousMonoidHom G Circle
  let e := piHom (id : A → A)
  let S := (e : G →* (A → Circle)).range
  have hS : IsClosed (S : Set (A → Circle)) :=
    (isCompact_range e.continuous).isClosed
  let y : A → Circle := φ
  have hy : y ∈ S := by
    by_contra hn
    have hne : (QuotientGroup.mk y : (A → Circle) ⧸ S) ≠ 1 := by
      rwa [Ne, QuotientGroup.eq_one_iff]
    obtain ⟨ψ, hψ⟩ := charsSeparate_of_compact ((A → Circle) ⧸ S) _ hne
    let q : ContinuousMonoidHom (A → Circle) ((A → Circle) ⧸ S) :=
      ⟨QuotientGroup.mk' S, continuous_quot_mk⟩
    let ξ := ψ.comp q
    obtain ⟨F, n, hF⟩ := exists_finset_zpow_char_pi
      (ContinuousMonoidHom.id Circle) exists_zpow_of_circle_char ξ
    have rel : (∏ χ ∈ F, χ ^ n χ : A) = 1 := by
      refine ContinuousMonoidHom.ext fun g ↦ ?_
      change evalHom g (∏ χ ∈ F, χ ^ n χ) = (1 : Circle)
      rw [map_prod]
      simp only [map_zpow, evalHom_apply]
      have he : q (e g) = 1 := (QuotientGroup.eq_one_iff _).mpr ⟨g, rfl⟩
      have hξ : ξ (e g) = 1 := by
        change ψ (q (e g)) = 1
        rw [he, map_one]
      rw [hF] at hξ
      exact hξ
    apply hψ
    change ξ y = 1
    rw [hF]
    have h := congrArg φ rel
    rw [map_one, map_prod] at h
    simp only [map_zpow] at h
    exact h
  obtain ⟨g, hg⟩ := hy
  exact ⟨g, congrFun hg⟩

private theorem real_coordinate {A : Type} [CommGroup A] (a : A) (ha : ¬ IsOfFinOrder a) :
    ∃ f : Additive A →ₗ[ℤ] ℝ, f (Additive.ofMul a) = Real.pi := by
  let i := LinearMap.toSpanSingleton ℤ (Additive A) (Additive.ofMul a)
  have hi : Function.Injective i := by
    intro n m h
    apply injective_zpow_iff_not_isOfFinOrder.mpr ha
    apply Additive.ofMul.injective
    rwa [ofMul_zpow, ofMul_zpow]
  let _ : Module.Injective ℤ ℝ := (Module.Baer.of_divisible ℝ).injective
  obtain ⟨f, hf⟩ := Module.Injective.out i hi (LinearMap.toSpanSingleton ℤ ℝ Real.pi)
  exact ⟨f, by simpa [i] using hf 1⟩

/-- An infinite-order character on a compact abelian group detects a nonconstant
path starting at the identity. -/
public theorem exists_path_abelian (G : Type) [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] [T2Space G]
    (χ : ContinuousMonoidHom G Circle) (h : ∀ n : ℕ, n ≠ 0 → ∃ x : G, χ x ^ n ≠ 1) :
    ∃ γ : C(unitInterval, G), γ 0 = 1 ∧ γ 1 ≠ 1 := by
  have hχ : ¬ IsOfFinOrder χ := by
    intro hf
    obtain ⟨n, hn, he⟩ := hf.exists_pow_eq_one
    obtain ⟨x, hx⟩ := h n hn.ne'
    apply hx
    rw [← ContinuousMonoidHom.pow_apply, he]
    rfl
  obtain ⟨f, hf⟩ := real_coordinate χ hχ
  let A := ContinuousMonoidHom G Circle
  let φ (t : unitInterval) : A →* Circle :=
    { toFun := fun a ↦ Circle.exp (t.val * f (Additive.ofMul a))
      map_one' := by
        change Circle.exp (t.val * f 0) = 1
        rw [map_zero, mul_zero, Circle.exp_zero]
      map_mul' := fun a b ↦ by
        change Circle.exp (t.val * f (Additive.ofMul a + Additive.ofMul b)) = _
        rw [map_add, mul_add, Circle.exp_add] }
  choose g hg using fun t ↦ lift_character (φ t)
  have step (t : unitInterval) (a : A) :
      a (g t) = Circle.exp (t.val * f (Additive.ofMul a)) := hg t a
  let e := piHom (id : A → A)
  have hinj : Function.Injective e := by
    intro x y hxy
    by_contra hn
    obtain ⟨a, ha⟩ := charsSeparate_of_compact G (x / y) (div_ne_one.mpr hn)
    exact ha (by rw [map_div, div_eq_one]; exact congrFun hxy a)
  have hc : Continuous g := by
    apply (e.continuous.isClosedEmbedding hinj).isEmbedding.continuous_iff.mpr
    refine continuous_pi fun a ↦ ?_
    change Continuous (fun t ↦ a (g t))
    simp_rw [step]
    exact Circle.exp.continuous.comp (continuous_subtypeVal.mul continuous_const)
  refine ⟨⟨g, hc⟩, ?_, ?_⟩
  · change g 0 = 1
    exact hinj (funext fun a ↦ show a (g 0) = a 1 by simp [step])
  · intro he
    change g 1 = 1 at he
    have ho := step 1 χ
    rw [he, map_one, hf, (show (1 : unitInterval).val = 1 from rfl), one_mul] at ho
    have hh := congrArg (fun z : Circle ↦ (z : ℂ)) ho
    simp only [Circle.coe_one, Circle.coe_exp, Complex.exp_pi_mul_I] at hh
    norm_num at hh

end TopologyByExample.OpenProblems.Solutions.TbeOp0316

end _Consolidated_001

-- Source: TbeOp0316/Arc/Determinant.lean
section _Consolidated_002

/-!
# An eigenvalue of infinite order in a connected family

Suppose a continuous family of complex matrices contains the identity and a matrix with
an eigenvalue `c ≠ 1`. The determinant of `cI - M` has nonconstant norm. If all eigenvalues
were roots of unity, this norm would have only countably many possible values.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316.Arc

open Set Topology Module Module.End

private theorem countable_roots :
    {z : ℂ | ∃ n : ℕ, n ≠ 0 ∧ z ^ n = 1}.Countable := by
  let s (n : ℕ) := {z : ℂ | (Polynomial.X ^ (n + 1) - Polynomial.C (1 : ℂ)).IsRoot z}
  have hs (n : ℕ) : (s n).Finite :=
    Polynomial.finite_setOfPred_isRoot (Polynomial.X_pow_sub_C_ne_zero (Nat.succ_pos _) _)
  refine (countable_iUnion fun n => (hs n).countable).mono ?_
  rintro z ⟨_ | n, hn, hz⟩
  · exact (hn rfl).elim
  · refine mem_iUnion.mpr ⟨n, ?_⟩
    simp [s, Polynomial.IsRoot.def, hz]

variable {X V : Type*} [TopologicalSpace X] [NormedAddCommGroup V] [NormedSpace ℂ V]
  [FiniteDimensional ℂ V]

private theorem continuous_eval (L : X → Module.End ℂ V)
    (hL : ∀ v, Continuous fun x => L x v) (c : ℂ) :
    Continuous fun x => (L x).charpoly.eval c := by
  let b := Module.finBasis ℂ V
  have hm : Continuous (fun x => LinearMap.toMatrix b b (L x)) := by
    refine continuous_matrix fun i j => ?_
    simp only [LinearMap.toMatrix_apply, ← Module.Basis.coord_apply]
    exact (b.coord i).continuous_of_finiteDimensional.comp (hL (b j))
  simp_rw [← LinearMap.charpoly_toMatrix _ b, Matrix.eval_charpoly]
  exact (continuous_const.sub hm).matrix_det

omit [TopologicalSpace X] in
private theorem countable_eval (L : X → Module.End ℂ V)
    (hL : ∀ x c, (L x).HasEigenvalue c → ∃ n : ℕ, n ≠ 0 ∧ c ^ n = 1) (c : ℂ) :
    (range fun x => ‖(L x).charpoly.eval c‖).Countable := by
  let S := {z : ℂ | ∃ n : ℕ, n ≠ 0 ∧ z ^ n = 1}
  have : Countable S := countable_roots.to_subtype
  let F (s : Multiset S) := ‖(s.map (fun z => c - z.val)).prod‖
  refine (countable_range F).mono ?_
  rintro _ ⟨x, rfl⟩
  let p := (L x).charpoly
  have hp : p.Monic := (L x).charpoly_monic
  have hroot (z : {z // z ∈ p.roots}) : z.val ∈ S :=
    hL x _ ((hasEigenvalue_iff_isRoot_charpoly _ _).mpr
      ((Polynomial.mem_roots hp.ne_zero).mp z.property))
  refine ⟨p.roots.attach.map (fun z => ⟨z.val, hroot z⟩), ?_⟩
  change F _ = ‖p.eval c‖
  rw [(IsAlgClosed.splits p).eval_eq_prod_roots_of_monic hp]
  unfold F
  rw [Multiset.map_map]
  simpa only [Multiset.map_map, Function.comp_def] using
    congrArg (fun s : Multiset ℂ => ‖(s.map (fun z => c - z)).prod‖)
      (Multiset.attach_map_val p.roots)

/-- A connected family of complex linear maps containing the identity and a map with an
eigenvalue different from one has a member with an eigenvalue of infinite order. -/
public theorem exists_nontorsion_eigenvalue [PreconnectedSpace X] (L : X → Module.End ℂ V)
    (hL : ∀ v, Continuous fun x => L x v) {e g : X} (he : ∀ v, L e v = v)
    {c : ℂ} (hc : c ≠ 1) (hg : (L g).HasEigenvalue c) :
    ∃ x z, (L x).HasEigenvalue z ∧ ∀ n : ℕ, n ≠ 0 → z ^ n ≠ 1 := by
  by_contra! h
  have hzero : (L g).charpoly.eval c = 0 :=
    (hasEigenvalue_iff_isRoot_charpoly _ _).mp hg
  have hne : (L e).charpoly.eval c ≠ 0 := by
    intro hroot
    obtain ⟨v, hv, hv0⟩ := ((hasEigenvalue_iff_isRoot_charpoly (L e) c).mpr
      hroot).exists_hasEigenvector
    rw [mem_eigenspace_iff, he] at hv
    exact hc (smul_left_injective ℂ hv0 (hv.symm.trans (one_smul ℂ v).symm))
  have hint := (countable_eval L h c).mono
    (intermediate_value_univ g e (continuous_eval L hL c).norm)
  have hcard := Cardinal.mk_le_aleph0_iff.mpr hint.to_subtype
  rw [hzero, norm_zero, Cardinal.mk_Icc_real (norm_pos_iff.mpr hne)] at hcard
  exact Cardinal.aleph0_lt_continuum.not_ge hcard

end TopologyByExample.OpenProblems.Solutions.TbeOp0316.Arc

end
end _Consolidated_002

-- Source: TbeOp0316/Arc/Character.lean
section _Consolidated_003

/-!
# Passing from an eigenvalue to a character on a compact abelian subgroup

The closure of the powers of the chosen element acts on its eigenspace by commuting
operators. A common eigenvector gives a circle character with the prescribed value.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316.Arc

open Set Topology Module Module.End

open TopologyByExample.OpenProblems.Solutions.CompactAbelian

variable {G V : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
  [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V]

/-- A continuous family of isometries respecting multiplication and moving an eigenline
nontrivially gives an infinite-order character on the closure of a cyclic subgroup. -/
public theorem exists_cyclic_character [ConnectedSpace G] (L : G → Module.End ℂ V)
    (hL : ∀ v, Continuous fun x => L x v) (he : ∀ v, L 1 v = v)
    (hm : ∀ x y v, L (x * y) v = L x (L y v))
    (hn : ∀ x v, ‖L x v‖ = ‖v‖)
    {g : G} {c : ℂ} (hc : c ≠ 1) (hg : (L g).HasEigenvalue c) :
    ∃ x : G, ∃ χ : ContinuousMonoidHom (Subgroup.zpowers x).topologicalClosure Circle,
      ∀ n : ℕ, n ≠ 0 → ∃ a, χ a ^ n ≠ 1 := by
  obtain ⟨x, z, hz, hz'⟩ := exists_nontorsion_eigenvalue L hL he hc hg
  let H := (Subgroup.zpowers x).topologicalClosure
  let a₀ : H := ⟨x, (Subgroup.zpowers x).le_topologicalClosure (Subgroup.mem_zpowers x)⟩
  let M (a : H) := L a.val
  have hcomm (a b : H) (v : V) : M a (M b v) = M b (M a v) := by
    change L a.val (L b.val v) = L b.val (L a.val v)
    rw [← hm, ← hm, ← Subgroup.coe_mul, ← Subgroup.coe_mul, mul_comm' a b]
  let W := eigenspace (M a₀) z
  have hinv (a : H) (w : V) (hw : w ∈ W) : M a w ∈ W := by
    rw [mem_eigenspace_iff] at hw ⊢
    rw [hcomm, hw, map_smul]
  obtain ⟨v, hv, hv0, f, hf⟩ := exists_common_eigenvector_of_commute M hcomm W hz hinv
  have hvz : f a₀ = z :=
    smul_left_injective ℂ hv0 ((hf a₀).symm.trans (mem_eigenspace_iff.mp hv))
  have hnorm (a : H) : ‖f a‖ = 1 := by
    have h : ‖M a v‖ = ‖v‖ := hn a.val v
    rw [hf, norm_smul] at h
    exact mul_right_cancel₀ (norm_ne_zero_iff.mpr hv0) (h.trans (one_mul _).symm)
  have hcont : Continuous f := by
    have hformula : f = fun a => inner ℂ v (M a v) / inner ℂ v v := by
      funext a
      rw [hf, inner_smul_right, mul_div_cancel_right₀ _ (inner_self_ne_zero.mpr hv0)]
    rw [hformula]
    exact (continuous_const.inner ((hL v).comp continuous_subtypeVal)).div_const _
  have hone : f 1 = 1 := by
    apply smul_left_injective ℂ hv0
    exact (hf 1).symm.trans ((he v).trans (one_smul ℂ v).symm)
  have hmul (a b : H) : f (a * b) = f a * f b := by
    apply smul_left_injective ℂ hv0
    have hab : M (a * b) v = M a (M b v) := hm a.val b.val v
    change f (a * b) • v = (f a * f b) • v
    rw [← hf, hab, hf, map_smul, hf, smul_smul, mul_comm]
  let χ : ContinuousMonoidHom H Circle :=
    { toFun := fun a => ⟨f a, mem_sphere_zero_iff_norm.mpr (hnorm a)⟩
      map_one' := Circle.ext hone
      map_mul' := fun a b => Circle.ext (hmul a b)
      continuous_toFun := hcont.subtype_mk _ }
  refine ⟨x, χ, fun n hn => ⟨a₀, ?_⟩⟩
  intro h
  apply hz' n hn
  rw [← hvz, show f a₀ = (χ a₀ : ℂ) from rfl, ← Circle.coe_pow, h, Circle.coe_one]

end TopologyByExample.OpenProblems.Solutions.TbeOp0316.Arc

end
end _Consolidated_003

-- Source: TbeOp0316/Arc/Translation.lean
section _Consolidated_004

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

end
end _Consolidated_004

-- Source: TbeOp0316/Arc.lean
section _Consolidated_005

/-!
# A nonconstant path in a compact connected group

An infinite-order character on the compact closure of a cyclic subgroup gives a path
starting at the identity with distinct endpoints. Composing with the inclusion of the
subgroup gives the desired path in the ambient group.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

/-- A nontrivial compact connected Hausdorff group has a nonconstant path from the identity. -/
public theorem exists_path (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] [CompactSpace G] [ConnectedSpace G] [Nontrivial G] :
    ∃ γ : C(unitInterval, G), γ 0 = 1 ∧ γ 1 ≠ 1 := by
  obtain ⟨x, χ, hχ⟩ := Arc.exists_infinite_character G
  let H := (Subgroup.zpowers x).topologicalClosure
  have : CompactSpace H := isCompact_iff_compactSpace.mp
    (Subgroup.zpowers x).isClosed_topologicalClosure.isCompact
  let _ : CommGroup H := { (inferInstance : Group H) with mul_comm := mul_comm' }
  obtain ⟨γ, hγ, hne⟩ := exists_path_abelian H χ hχ
  refine ⟨⟨fun t => γ t, continuous_subtypeVal.comp γ.continuous⟩, ?_, ?_⟩
  · exact congrArg Subtype.val hγ
  · exact fun he => hne (Subtype.ext he)

end TopologyByExample.OpenProblems.Solutions.TbeOp0316

end _Consolidated_005
