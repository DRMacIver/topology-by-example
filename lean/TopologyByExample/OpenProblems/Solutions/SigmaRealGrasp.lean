/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.DenseCompleteGDelta
import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Metrizable summands in the Σ-product of real lines

Split the coordinates, except one reserved coordinate, into two copies of the countable
ordinals. In a piece of one summand, use a single fixed marker on the first copy and arbitrary
real values on a countable initial segment of the second. Interchanging the copies gives the
other summand. The reserved coordinate has opposite signs in the two summands. The sign and
a marker distinguish each piece by an open condition. Every vector of countable support is
a sum of two such vectors, since its support on both ordinal copies is bounded.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section
open Set Function Topology TopologicalSpace Cardinal
open scoped Cardinal
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
namespace TopologyByExample.OpenProblems.Solutions.SigmaRealGrasp

private abbrev J := Option (Bool × OmegaOne)
private abbrev Tag := Bool × OmegaOne
private abbrev Par (t : Tag) := (Ici (1 : ℝ)) × (Iic t.2 → ℝ)
private abbrev D := (t : Tag) × Par t

private def idx {I : Type} (hI : #I = ℵ₁) : I ≃ J := by
  apply (Cardinal.eq.mp ?_).some
  have hO : #OmegaOne = ℵ₁ := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  rw [hI]
  simp only [J, Cardinal.mk_option, Cardinal.mk_prod, Cardinal.mk_bool, hO, Cardinal.lift_id]
  have hle : ℵ₀ ≤ ℵ₁ := aleph0_lt_aleph_one.le
  have twole : (2 : Cardinal.{0}) ≤ ℵ₁ := by
    exact le_trans (by simp : (2 : Cardinal.{0}) ≤ ℵ₀) hle
  rw [Cardinal.mul_eq_right hle twole (by norm_num),
    Cardinal.add_eq_left hle (Cardinal.one_le_aleph0.trans hle)]

private def value (t : Tag) (p : Par t) : J → ℝ
  | none => if t.1 then -p.1.val else p.1.val
  | some (c, j) => if c = t.1 then (if j = t.2 then 1 else 0)
    else if h : j ≤ t.2 then p.2 ⟨j, h⟩ else 0

private theorem support_value (t : Tag) (p : Par t) : {i | value t p i ≠ 0}.Countable := by
  have hS := (countable_univ (α := Bool)).prod (OmegaOne.countable_Iic t.2)
  apply (((hS.image Option.some).insert none)).mono
  rintro (_ | ⟨c,j⟩) h
  · exact mem_insert _ _
  · apply mem_insert_of_mem
    apply mem_image_of_mem
    refine ⟨trivial, ?_⟩
    by_contra hn
    have hne : j ≠ t.2 := fun he => hn he.le
    simp [value, hne, show ¬ j ≤ t.2 from hn] at h

private def encode {I : Type} (e : I ≃ J) (t : Tag) (p : Par t) : SigmaProduct I ℝ 0 :=
  ⟨fun i => value t p (e i), (support_value t p).preimage e.injective⟩

private theorem cont_encode {I : Type} (e : I ≃ J) (t : Tag) : Continuous (encode e t) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  change Continuous (fun p : Par t => value t p (e i))
  cases e i with
  | none => cases ht : t.1 <;> simp only [value, ht, Bool.false_eq_true, ↓reduceIte] <;> fun_prop
  | some v =>
    obtain ⟨c,j⟩ := v
    by_cases h : c = t.1
    · simpa [value, h] using (continuous_const : Continuous (fun _ : Par t =>
        if j = t.2 then (1 : ℝ) else 0))
    · by_cases h' : j ≤ t.2 <;> simp only [value, ite_eq_right h, h', ↓reduceDIte] <;> fun_prop

private theorem eval_encode {I : Type} (e : I ≃ J) (t : Tag) (p : Par t) (j : J) :
    (encode e t p).val (e.symm j) = value t p j := by simp [encode]

private def F {I : Type} (e : I ≃ J) (p : D) : SigmaProduct I ℝ 0 := encode e p.1 p.2

private def check {I : Type} (e : I ≃ J) (t : Tag) : Set (SigmaProduct I ℝ 0) :=
  {x | (if t.1 then x.val (e.symm none) < 0 else 0 < x.val (e.symm none)) ∧
        0 < x.val (e.symm (some t))}

private theorem isOpen_check {I : Type} (e : I ≃ J) (t : Tag) : IsOpen (check e t) := by
  have hc (q : J) : Continuous (fun x : SigmaProduct I ℝ 0 => x.val (e.symm q)) :=
    (continuous_apply _).comp continuous_subtypeVal
  obtain ⟨s,a⟩ := t
  cases s
  · exact (isOpen_lt continuous_const (hc none)).inter (isOpen_lt continuous_const (hc _))
  · exact (isOpen_lt (hc none) continuous_const).inter (isOpen_lt continuous_const (hc _))

private theorem check_encode {I : Type} (e : I ≃ J) (t u : Tag) (p : Par u) :
    encode e u p ∈ check e t ↔ u = t := by
  obtain ⟨s,a⟩ := t
  obtain ⟨v,b⟩ := u
  change (_ ∧ _) ↔ _
  simp only [eval_encode, value]
  have hp := p.1.property
  change (1 : ℝ) ≤ p.1.val at hp
  have hpos : 0 < p.1.val := by linarith
  have hn : ¬ p.1.val < 0 := not_lt_of_ge hpos.le
  have hneg : ¬ 0 < -p.1.val := by linarith
  cases s <;> cases v <;> by_cases he : a = b <;> simp_all [eq_comm]

private def decode {I : Type} (e : I ≃ J) (t : Tag) (x : SigmaProduct I ℝ 0) : Par t :=
  (⟨max 1 |x.val (e.symm none)|, le_max_left _ _⟩,
    fun j => x.val (e.symm (some (!t.1, j.val))))

private theorem continuous_decode {I : Type} (e : I ≃ J) (t : Tag) : Continuous (decode e t) := by
  have h (j : J) : Continuous (fun x : SigmaProduct I ℝ 0 => x.val (e.symm j)) :=
    (continuous_apply _).comp continuous_subtypeVal
  exact ((continuous_const.max (h _).abs).subtype_mk _).prodMk (continuous_pi fun j => h _)

private theorem decode_encode {I : Type} (e : I ≃ J) (t : Tag) (p : Par t) :
    decode e t (encode e t p) = p := by
  apply Prod.ext
  · apply Subtype.ext
    change max 1 |(encode e t p).val (e.symm none)| = p.1.val
    rw [eval_encode]
    have hp := p.1.property
    change (1 : ℝ) ≤ p.1.val at hp
    cases ht : t.1 <;> simp [value, ht, abs_of_nonneg (le_trans zero_le_one hp), max_eq_right hp]
  · funext j
    change (encode e t p).val (e.symm (some (!t.1, j.val))) = p.2 j
    rw [eval_encode]
    have hj : j.val ≤ t.2 := j.property
    cases ht : t.1 <;> simp [value, ht, hj]

private theorem inj_F {I : Type} (e : I ≃ J) : Injective (F e) := by
  rintro ⟨t,p⟩ ⟨u,q⟩ h
  change encode e t p = encode e u q at h
  have hm : encode e u q ∈ check e t := h ▸ (check_encode e t t p).mpr rfl
  have hut := (check_encode e t u q).mp hm
  subst u
  have he := congrArg (decode e t) h
  exact congrArg (Sigma.mk t) (by simpa only [decode_encode] using he)

private def equivR {I : Type} (e : I ≃ J) : D ≃ range (F e) := Equiv.ofInjective _ (inj_F e)

private theorem eq_inv {I : Type} (e : I ≃ J) (y : range (F e)) (t : Tag)
    (hy : y.val ∈ check e t) : (equivR e).symm y = ⟨t, decode e t y.val⟩ := by
  obtain ⟨⟨u,q⟩, hq⟩ := y.property
  change encode e u q = y.val at hq
  have hu := (check_encode e t u q).mp (hq ▸ hy)
  subst u
  apply (equivR e).injective
  rw [Equiv.apply_symm_apply]
  apply Subtype.ext
  change y.val = encode e t (decode e t y.val)
  rw [← hq, decode_encode]

private def model {I : Type} (e : I ≃ J) : D ≃ₜ range (F e) where
  toEquiv := equivR e
  continuous_toFun := (continuous_sigma fun t => cont_encode e t).subtype_mk _
  continuous_invFun := by
    rw [continuous_iff_continuousAt]
    intro y
    obtain ⟨⟨t,p⟩, hp⟩ := y.property
    have hy : y.val ∈ check e t := hp ▸ (check_encode e t t p).mpr rfl
    have hloc := ((isOpen_check e t).preimage continuous_subtypeVal).mem_nhds hy
    have hh : ContinuousAt (fun z : range (F e) => Sigma.mk t (decode e t z.val)) y :=
      (continuous_sigmaMk.comp ((continuous_decode e t).comp continuous_subtypeVal)).continuousAt
    apply hh.congr_of_eventuallyEq
    filter_upwards [hloc] with z hz
    exact eq_inv e z t hz

private theorem compl_range {I : Type} (e : I ≃ J) : IsCompletelyMetrizableSpace (range (F e)) := by
  have : IsCompletelyMetrizableSpace (Ici (1 : ℝ)) :=
    isClosed_Ici.isCompletelyMetrizableSpace
  have (t : Tag) : Countable (Iic t.2) := (OmegaOne.countable_Iic t.2).to_subtype
  have (t : Tag) : IsCompletelyMetrizableSpace (Par t) := inferInstance
  exact (model e).symm.isClosedEmbedding.IsCompletelyMetrizableSpace

private theorem sum_range {I : Type} (e : I ≃ J) (g : SigmaProduct I ℝ 0) :
    ∃ a ∈ range (F e), ∃ b ∈ range (F e), a.val + b.val = g.val := by
  classical
  let level (i : I) : OmegaOne := ((e i).map Prod.snd).getD Classical.ofNonempty
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (g.property.image level)
  have hz (c : Bool) (j : OmegaOne) (hj : ¬ j ≤ α) : g.val (e.symm (some (c,j))) = 0 := by
    by_contra hn
    have h := hα (mem_image_of_mem level (show e.symm (some (c,j)) ∈ {i | g.val i ≠ 0} from hn))
    exact hj (by simpa [level] using h)
  let d := g.val (e.symm none)
  let pos : Ici (1 : ℝ) := ⟨|d| + 1, by
    change 1 ≤ |d| + 1
    linarith [abs_nonneg d]⟩
  let neg : Ici (1 : ℝ) := ⟨pos.val - d, by
    change 1 ≤ |d| + 1 - d
    linarith [le_abs_self d]⟩
  let w (c : Bool) (j : Iic α) := g.val (e.symm (some (c,j.val))) - (if j.val = α then 1 else 0)
  let p : Par (false,α) := (pos, w true)
  let q : Par (true,α) := (neg, w false)
  refine ⟨F e ⟨(false,α),p⟩, mem_range_self _, F e ⟨(true,α),q⟩, mem_range_self _, ?_⟩
  funext i
  change value (false, α) p (e i) + value (true, α) q (e i) = g.val i
  generalize h : e i = t
  have he : e.symm t = i := by simp [← h]
  rw [← he]
  cases t with
  | none =>
    change pos.val + -(pos.val - d) = d
    ring
  | some v =>
    obtain ⟨s,j⟩ := v
    by_cases hj : j ≤ α
    · cases s <;> simp [value, p, q, hj, w]
    · have hne : j ≠ α := fun e => hj e.le
      cases s <;> simp [value, hj, hne, hz _ _ hj]

/-- Two metrizable subspaces sum to the entire Σ-product of ℵ₁ real lines. -/
theorem metrizable_sum : At468SigmaProductRealsOmegaOneMetrizableSelfGrasp := by
  intro I hI
  let e := idx hI
  have := compl_range e
  exact ⟨_, _, inferInstanceAs (MetrizableSpace (range (F e))),
    inferInstanceAs (MetrizableSpace (range (F e))), sum_range e⟩

/-- A single metrizable subspace generates the entire Σ-product algebraically. -/
theorem metrizable_generators : At468SigmaProductRealsOmegaOneMetrizableGeneratingSubspace := by
  intro I hI
  let e := idx hI
  have := compl_range e
  refine ⟨range (F e), inferInstance, ?_⟩
  intro H hH g
  obtain ⟨a, ha, b, hb, he⟩ := sum_range e g
  rw [← he]
  exact H.add_mem (hH _ ha) (hH _ hb)

/-- Two Čech-complete subspaces sum to the entire Σ-product. -/
theorem cechComplete_sum : At468SigmaProductRealsOmegaOneCechCompleteSelfGrasp := by
  intro I hI
  let e := idx hI
  let S := range (F e)
  have : IsCompletelyMetrizableSpace S := compl_range e
  have hc : IsCechComplete S := by
    refine ⟨inferInstance, ?_⟩
    have hm : IsCompletelyMetrizableSpace (range (stoneCechUnit : S → StoneCech S)) :=
      isEmbedding_stoneCechUnit.toHomeomorph.symm.isClosedEmbedding.IsCompletelyMetrizableSpace
    exact isGδ_of_dense_of_completelyMetrizable denseRange_stoneCechUnit
  exact ⟨S, S, hc, hc, sum_range e⟩

end TopologyByExample.OpenProblems.Solutions.SigmaRealGrasp
