/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Instances.Discrete
public import Mathlib.Algebra.Order.Group.End
public import TopologyByExample.Theorems.DenseIntervalHomeomorphisms

/-!
# The order automorphisms of the rationals of the unit interval as a Polish group

Let `D` be the set of rational points of the open unit interval, viewed inside
`unitInterval`. The group `Aut` of order automorphisms of `D` carries the topology of pointwise
convergence on `D` with the discrete topology; we realise it as the topology induced by
`g ↦ (enc ∘ g, enc ∘ g⁻¹)` into `(D → ℕ) × (D → ℕ)` for an injection `enc : D → ℕ`. This is a
Polish topological group. Every `g : Aut` extends to an increasing homeomorphism `act g` of the
unit interval, giving continuous actions of `Aut` on `D` and on the unit interval, so `D` embeds
equivariantly into a compact metric `Aut`-space.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Filter Topology Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2408

/-- The rational points of the open unit interval, as a subset of `unitInterval`. -/
def D : Set I := {x | 0 < x ∧ x < 1 ∧ ∃ q : ℚ, (q : ℝ) = x}

/-- `D` is countable. -/
theorem countable_D : D.Countable := by
  refine ((countable_range ((↑) : ℚ → ℝ)).preimage Subtype.val_injective).mono ?_
  rintro x ⟨-, -, q, hq⟩
  exact ⟨q, hq⟩

/-- `D` is dense in the unit interval. -/
theorem dense_D : Dense D := by
  refine dense_of_exists_between fun a b hab ↦ ?_
  obtain ⟨q, haq, hqb⟩ := exists_rat_btwn (show (a : ℝ) < b from hab)
  have h0 : (0 : ℝ) < q := lt_of_le_of_lt a.property.1 haq
  have h1 : (q : ℝ) < 1 := lt_of_lt_of_le hqb b.property.2
  exact ⟨⟨q, h0.le, h1.le⟩, ⟨h0, h1, q, rfl⟩, haq, hqb⟩

/-- Points of `D` are positive. -/
theorem mem_D_pos {x : I} (hx : x ∈ D) : 0 < x := hx.1

/-- Points of `D` are less than `1`. -/
theorem mem_D_lt_one {x : I} (hx : x ∈ D) : x < 1 := hx.2.1

/-- `D` is countable, as a type. -/
instance : Countable D := countable_D.to_subtype

/-- `D` is nonempty. -/
instance : Nonempty D := dense_D.nonempty.to_subtype

/-- The group of order automorphisms of `D`. -/
abbrev Aut : Type := D ≃o D

/-- A fixed injection of `D` into `ℕ`. -/
def enc : D → ℕ := (Countable.exists_injective_nat D).choose

/-- `enc` is injective. -/
theorem enc_injective : Injective enc := (Countable.exists_injective_nat D).choose_spec

/-- A left inverse of `enc`. -/
def dec : ℕ → D := invFun enc

@[simp] theorem dec_enc (d : D) : dec (enc d) = d := leftInverse_invFun enc_injective d

/-- The coding map whose induced topology is the pointwise topology. -/
def code (g : Aut) : (D → ℕ) × (D → ℕ) := (enc ∘ g, enc ∘ g.symm)

/-- The topology of pointwise convergence on `Aut`, induced by `code`. -/
instance : TopologicalSpace Aut := TopologicalSpace.induced code inferInstance

/-- `code` is injective. -/
theorem code_injective : Injective code := by
  intro g h h
  ext d
  have := congr_fun (congr_arg Prod.fst h) d
  rw [enc_injective this]

/-- `code` is an embedding. -/
theorem isEmbedding_code : IsEmbedding code := ⟨⟨rfl⟩, code_injective⟩

/-- `code` is continuous. -/
theorem continuous_code : Continuous code := isEmbedding_code.continuous

/-- Evaluation at an index that depends continuously, through a discrete space, on the
parameter. -/
theorem continuous_apply_of_discrete {Z J ι β : Type*} [TopologicalSpace Z]
    [TopologicalSpace J] [DiscreteTopology J] [TopologicalSpace β] {f : Z → ι → β}
    {g : Z → J} (k : J → ι) (hf : Continuous f) (hg : Continuous g) :
    Continuous fun z ↦ f z (k (g z)) := by
  refine continuous_iff_continuousAt.2 fun z ↦ ?_
  have hev : ∀ᶠ w in 𝓝 z, g w = g z :=
    (hg.isOpen_preimage {g z} (isOpen_discrete _)).mem_nhds rfl
  refine ContinuousAt.congr (((continuous_apply (k (g z))).comp hf).continuousAt) ?_
  filter_upwards [hev] with w hw
  simp [hw]

/-- The set of codes of automorphisms. -/
def codeSet : Set ((D → ℕ) × (D → ℕ)) :=
  {p | (∀ d, enc (dec (p.1 d)) = p.1 d) ∧ (∀ d, enc (dec (p.2 d)) = p.2 d) ∧
    (∀ d, p.2 (dec (p.1 d)) = enc d) ∧ (∀ d, p.1 (dec (p.2 d)) = enc d) ∧
    (∀ a b : D, a ≤ b → dec (p.1 a) ≤ dec (p.1 b)) ∧
    (∀ a b : D, a ≤ b → dec (p.2 a) ≤ dec (p.2 b))}

/-- The codes of automorphisms are exactly the points of `codeSet`. -/
theorem range_code : range code = codeSet := by
  ext p
  constructor
  · rintro ⟨g, rfl⟩
    refine ⟨fun d ↦ ?_, fun d ↦ ?_, fun d ↦ ?_, fun d ↦ ?_, fun a b hab ↦ ?_, fun a b hab ↦ ?_⟩
    · simp [code]
    · simp [code]
    · simp [code]
    · simp [code]
    · simpa [code] using g.monotone hab
    · simpa [code] using g.symm.monotone hab
  · rintro ⟨h1, h2, h3, h4, h5, h6⟩
    let e : D ≃ D :=
      { toFun := fun d ↦ dec (p.1 d)
        invFun := fun d ↦ dec (p.2 d)
        left_inv := fun d ↦ by simp [h3]
        right_inv := fun d ↦ by simp [h4] }
    refine ⟨e.toOrderIso (fun a b h ↦ h5 a b h) (fun a b h ↦ h6 a b h), ?_⟩
    ext d
    · exact h1 d
    · exact h2 d

/-- `codeSet` is closed, each of its conditions involving finitely many coordinates. -/
theorem isClosed_codeSet : IsClosed codeSet := by
  have hc : ∀ d : D, Continuous fun p : (D → ℕ) × (D → ℕ) ↦ p.1 d := fun d ↦ by fun_prop
  have hc' : ∀ d : D, Continuous fun p : (D → ℕ) × (D → ℕ) ↦ p.2 d := fun d ↦ by fun_prop
  have hord : ∀ a b : D, ∀ f : (D → ℕ) × (D → ℕ) → D → ℕ, Continuous f →
      IsClosed (⋂ (_ : a ≤ b), {p | dec (f p a) ≤ dec (f p b)}) := fun a b f hf ↦
    isClosed_iInter fun _ ↦ (isClosed_discrete {x : ℕ × ℕ | dec x.1 ≤ dec x.2}).preimage
      (((continuous_apply a).comp hf).prodMk ((continuous_apply b).comp hf))
  simp only [codeSet, ofPred_and, ofPred_forall]
  refine IsClosed.inter (isClosed_iInter fun d ↦ isClosed_eq ?_ (hc d)) <|
    IsClosed.inter (isClosed_iInter fun d ↦ isClosed_eq ?_ (hc' d)) <|
    IsClosed.inter (isClosed_iInter fun d ↦ isClosed_eq ?_ continuous_const) <|
    IsClosed.inter (isClosed_iInter fun d ↦ isClosed_eq ?_ continuous_const) <|
    IsClosed.inter (isClosed_iInter fun a ↦ isClosed_iInter fun b ↦ hord a b _ continuous_fst)
      (isClosed_iInter fun a ↦ isClosed_iInter fun b ↦ hord a b _ continuous_snd)
  · exact (continuous_of_discreteTopology (f := fun n : ℕ ↦ enc (dec n))).comp (hc d)
  · exact (continuous_of_discreteTopology (f := fun n : ℕ ↦ enc (dec n))).comp (hc' d)
  · exact continuous_apply_of_discrete (f := fun p : (D → ℕ) × (D → ℕ) ↦ p.2) dec
      continuous_snd (hc d)
  · exact continuous_apply_of_discrete (f := fun p : (D → ℕ) × (D → ℕ) ↦ p.1) dec
      continuous_fst (hc' d)

/-- `Aut` is Polish: `code` is a closed embedding into a Polish space. -/
instance : PolishSpace Aut :=
  (IsClosedEmbedding.mk isEmbedding_code (range_code ▸ isClosed_codeSet)).polishSpace

/-- The inverse in `Aut` is the inverse order isomorphism. -/
theorem coe_inv (g : Aut) : ⇑g⁻¹ = g.symm := rfl

/-- Multiplication in `Aut` is composition. -/
theorem coe_mul (g h : Aut) : ⇑(g * h) = g ∘ h := rfl

/-- `Aut` is a topological group. -/
instance : IsTopologicalGroup Aut where
  continuous_mul := by
    refine continuous_induced_rng.2 ?_
    have : (code ∘ fun p : Aut × Aut ↦ p.1 * p.2) = fun p ↦
        ((fun d ↦ (code p.1).1 (dec ((code p.2).1 d))),
          (fun d ↦ (code p.2).2 (dec ((code p.1).2 d)))) := by
      funext p
      ext d <;> simp [code]
      rfl
    rw [this]
    have h1 : Continuous fun p : Aut × Aut ↦ code p.1 := continuous_code.comp continuous_fst
    have h2 : Continuous fun p : Aut × Aut ↦ code p.2 := continuous_code.comp continuous_snd
    refine Continuous.prodMk (continuous_pi fun d ↦ ?_) (continuous_pi fun d ↦ ?_)
    · exact continuous_apply_of_discrete dec (continuous_fst.comp h1)
        ((continuous_apply d).comp (continuous_fst.comp h2))
    · exact continuous_apply_of_discrete dec (continuous_snd.comp h2)
        ((continuous_apply d).comp (continuous_snd.comp h1))
  continuous_inv := by
    refine continuous_induced_rng.2 ?_
    have : (code ∘ fun g : Aut ↦ g⁻¹) = Prod.swap ∘ code := by
      funext g
      rfl
    rw [this]
    exact continuous_swap.comp continuous_code

/-- The basic open sets `{g | g p = q}` of the pointwise topology. -/
theorem isOpen_setOf_apply_eq (p q : D) : IsOpen {g : Aut | g p = q} := by
  have : {g : Aut | g p = q} = code ⁻¹' {x | x.1 p = enc q} := by
    ext g
    simp only [mem_ofPred_eq, mem_preimage, code, comp_apply]
    exact ⟨fun h ↦ h ▸ rfl, fun h ↦ enc_injective h⟩
  rw [this]
  exact ((isOpen_discrete {enc q}).preimage (by fun_prop)).preimage continuous_code

/-! ### The action on the unit interval -/

/-- The increasing homeomorphism of the unit interval extending `g`. -/
def act (g : Aut) : I → I := DendriteTheory.denseOrderExtension g

/-- `act g` extends `g`. -/
theorem act_apply (g : Aut) (d : D) : act g d = g d :=
  DendriteTheory.denseOrderExtension_apply g d

/-- `act g` is strictly increasing. -/
theorem strictMono_act (g : Aut) : StrictMono (act g) :=
  DendriteTheory.strictMono_denseOrderExtension g dense_D

/-- `act g` is continuous. -/
theorem continuous_act (g : Aut) : Continuous (act g) :=
  DendriteTheory.continuous_denseOrderExtension g dense_D

/-- The identity acts trivially on the unit interval. -/
theorem act_one : act 1 = id :=
  (continuous_act 1).ext_on dense_D continuous_id fun x hx ↦ act_apply 1 ⟨x, hx⟩

/-- `act` is compatible with multiplication. -/
theorem act_mul (g h : Aut) : act (g * h) = act g ∘ act h :=
  (continuous_act _).ext_on dense_D ((continuous_act g).comp (continuous_act h)) fun x hx ↦ by
    simp only [comp_apply]
    rw [act_apply _ ⟨x, hx⟩, act_apply h ⟨x, hx⟩, act_apply g]
    rfl

/-- `act g⁻¹` is a left inverse of `act g`. -/
theorem act_inv_act (g : Aut) (x : I) : act g⁻¹ (act g x) = x := by
  rw [← comp_apply (f := act g⁻¹), ← act_mul, inv_mul_cancel, act_one, id]

/-- The action of `Aut` on the unit interval is jointly continuous. -/
theorem continuous_act₂ : Continuous fun p : Aut × I ↦ act p.1 p.2 := by
  refine continuous_iff_continuousAt.2 fun ⟨g₀, x₀⟩ ↦ tendsto_order.2 ⟨fun a ha ↦ ?_, ?_⟩
  · obtain ⟨y, hy, hay, hyx⟩ := dense_D.exists_between ha
    set p := g₀.symm ⟨y, hy⟩
    have hp : g₀ p = ⟨y, hy⟩ := g₀.apply_symm_apply _
    have hpx : (p : I) < x₀ := by
      rw [← (strictMono_act g₀).lt_iff_lt, act_apply, hp]
      exact hyx
    filter_upwards [prod_mem_nhds ((isOpen_setOf_apply_eq p ⟨y, hy⟩).mem_nhds hp)
      (Ioi_mem_nhds hpx)] with ⟨g, x⟩ ⟨hg, hx⟩
    calc a < y := hay
      _ = act g p := by rw [act_apply, show g p = ⟨y, hy⟩ from hg]
      _ < act g x := strictMono_act g hx
  · intro b hb
    obtain ⟨y, hy, hxy, hyb⟩ := dense_D.exists_between hb
    set p := g₀.symm ⟨y, hy⟩
    have hp : g₀ p = ⟨y, hy⟩ := g₀.apply_symm_apply _
    have hpx : x₀ < (p : I) := by
      rw [← (strictMono_act g₀).lt_iff_lt, act_apply, hp]
      exact hxy
    filter_upwards [prod_mem_nhds ((isOpen_setOf_apply_eq p ⟨y, hy⟩).mem_nhds hp)
      (Iio_mem_nhds hpx)] with ⟨g, x⟩ ⟨hg, hx⟩
    calc act g x < act g p := strictMono_act g hx
      _ = y := by rw [act_apply, show g p = ⟨y, hy⟩ from hg]
      _ < b := hyb

/-- The action of `Aut` on `D`. -/
def actD (g : Aut) (d : D) : D := g d

/-- The action of `Aut` on `D` is jointly continuous. -/
theorem continuous_actD₂ : Continuous fun p : Aut × D ↦ actD p.1 p.2 := by
  rw [IsEmbedding.subtypeVal.isInducing.continuous_iff]
  have : (Subtype.val ∘ fun p : Aut × D ↦ actD p.1 p.2) =
      (fun p : Aut × I ↦ act p.1 p.2) ∘ fun p : Aut × D ↦ (p.1, (p.2 : I)) := by
    funext p
    exact (act_apply p.1 p.2).symm
  rw [this]
  exact continuous_act₂.comp (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))

end TopologyByExample.OpenProblems.Solutions.TbeOp2408
