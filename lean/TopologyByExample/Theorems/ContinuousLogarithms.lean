/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.Complex.CoveringMap

/-!
# Continuous logarithms on products

In a connected family of nonvanishing complex functions on a compact
space, existence of a continuous logarithm for one function implies
existence for all of them. A product function has a logarithm provided
one horizontal and one vertical section do, if the factors are connected
and the second compact. Neither statement requires paths.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

/-- A continuous logarithm of a complex function on a topological space. -/
def HasContinuousLog {X : Type*} [TopologicalSpace X] (f : X → ℂ) : Prop :=
  ∃ g : X → ℂ, Continuous g ∧ ∀ x, Complex.exp (g x) = f x

namespace HasContinuousLog

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A function with values in the slit plane has the principal logarithm. -/
theorem of_slit {f : X → ℂ} (hf : Continuous f) (h : ∀ x, f x ∈ Complex.slitPlane) :
    HasContinuousLog f :=
  ⟨_, hf.clog h, fun x ↦ Complex.exp_log (Complex.slitPlane_ne_zero (h x))⟩

/-- A logarithm pulls back along a continuous map. -/
theorem comp {f : X → ℂ} (h : HasContinuousLog f) {g : Y → X} (hg : Continuous g) :
    HasContinuousLog (f ∘ g) := by
  obtain ⟨u, hu, he⟩ := h
  exact ⟨u ∘ g, hu.comp hg, fun y ↦ he _⟩

/-- The difference of two continuous logarithms of the same function is constant. -/
theorem sub_const [PreconnectedSpace X] {g h : X → ℂ} (hg : Continuous g)
    (hh : Continuous h) (he : ∀ x, Complex.exp (g x) = Complex.exp (h x)) (a b : X) :
    g a - h a = g b - h b := by
  apply Complex.isCoveringMap_exp.const_of_comp (hg.sub hh) _ a b
  intro x y
  apply Subtype.ext
  simp only [Pi.sub_apply, Complex.exp_sub, he, div_self (Complex.exp_ne_zero _)]

variable {f : X × Y → ℂ}

private theorem log_ratio [CompactSpace Y] (hf : Continuous f) (hn : ∀ p, f p ≠ 0) (x : X) :
    ∀ᶠ z in 𝓝 x, ∀ y, f (z, y) / f (x, y) ∈ Complex.slitPlane := by
  have hc : Continuous (fun p : X × Y ↦ f p / f (x, p.2)) :=
    hf.div (hf.comp (continuous_const.prodMk continuous_snd)) (fun _ ↦ hn _)
  have hsub : ({x} : Set X) ×ˢ (univ : Set Y) ⊆
      {p : X × Y | f p / f (x, p.2) ∈ Complex.slitPlane} := by
    rintro ⟨z, y⟩ ⟨(rfl : z = x), -⟩
    change f (z, y) / f (z, y) ∈ Complex.slitPlane
    rw [div_self (hn _)]
    exact Or.inl (by simp)
  obtain ⟨U, V, hu, -, hx, hv, h⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ
      (Complex.isOpen_slitPlane.preimage hc) hsub
  exact Filter.mem_of_superset (hu.mem_nhds (hx rfl)) fun z hz y ↦
    h (show (z, y) ∈ U ×ˢ V from ⟨hz, hv (mem_univ _)⟩)

/-- Along a connected parameter space, a nonvanishing continuous family
on a compact domain has a logarithm on every slice if it does on one. -/
theorem slice [PreconnectedSpace X] [CompactSpace Y] (hf : Continuous f)
    (hn : ∀ p, f p ≠ 0) (a : X) (ha : HasContinuousLog (fun y ↦ f (a, y))) (x : X) :
    HasContinuousLog (fun y ↦ f (x, y)) := by
  let A := {z | HasContinuousLog (fun y ↦ f (z, y))}
  have local_iff (z : X) : ∀ᶠ w in 𝓝 z, z ∈ A ↔ w ∈ A := by
    filter_upwards [log_ratio hf hn z] with w hw
    have hc : Continuous (fun y ↦ Complex.log (f (w, y) / f (z, y))) :=
      ((hf.comp (continuous_const.prodMk continuous_id)).div
        (hf.comp (continuous_const.prodMk continuous_id)) (fun _ ↦ hn _)).clog hw
    constructor
    · rintro ⟨g, hg, he⟩
      refine ⟨_, hc.add hg, fun y ↦ ?_⟩
      rw [Pi.add_apply, Complex.exp_add, he, Complex.exp_log (Complex.slitPlane_ne_zero (hw y)),
        div_mul_cancel₀ _ (hn _)]
    rintro ⟨g, hg, he⟩
    refine ⟨_, hg.sub hc, fun y ↦ ?_⟩
    rw [Pi.sub_apply, Complex.exp_sub, he, Complex.exp_log (Complex.slitPlane_ne_zero (hw y)),
      div_div_cancel₀ (hn _)]
  have hA : IsClopen A := by
    constructor
    · apply isOpen_compl_iff.mp
      exact isOpen_iff_mem_nhds.mpr fun z hz ↦
        (local_iff z).mono fun _ he h ↦ hz (he.mpr h)
    exact isOpen_iff_mem_nhds.mpr fun z hz ↦ (local_iff z).mono fun _ he ↦ he.mp hz
  exact (hA.eq_univ ⟨a, ha⟩).symm.subset (mem_univ x)

private theorem specify {g : Y → ℂ} (h : HasContinuousLog g) (b : Y)
    (r : ℂ) (hr : Complex.exp r = g b) :
    ∃ v : Y → ℂ, Continuous v ∧ (∀ y, Complex.exp (v y) = g y) ∧ v b = r := by
  obtain ⟨v, hv, he⟩ := h
  refine ⟨fun y ↦ v y - v b + r, (hv.sub continuous_const).add continuous_const,
    fun y ↦ ?_, by simp⟩
  rw [Complex.exp_add, Complex.exp_sub, hr, ← he b,
    div_mul_cancel₀ _ (Complex.exp_ne_zero _), he]

/-- A nonvanishing function on a product of connected spaces, the second
compact, has a continuous logarithm if one section in each direction does. -/
theorem product [PreconnectedSpace X] [PreconnectedSpace Y] [CompactSpace Y]
    (hf : Continuous f) (hn : ∀ p, f p ≠ 0) (a : X) (b : Y)
    (ha : HasContinuousLog (fun y ↦ f (a, y))) (hb : HasContinuousLog (fun x ↦ f (x, b))) :
    HasContinuousLog f := by
  obtain ⟨u, hu, eu⟩ := hb
  choose v hv ev vb using fun x ↦ (slice hf hn a ha x).specify b (u x) (eu x)
  refine ⟨fun p ↦ v p.1 p.2, continuous_iff_continuousAt.mpr ?_, fun p ↦ ev _ _⟩
  rintro ⟨x, y⟩
  let w (p : X × Y) := Complex.log (f p / f (x, p.2)) + v x p.2
  have hw (t : Y) : ContinuousAt w (x, t) := by
    have hr : Continuous (fun p : X × Y ↦ f p / f (x, p.2)) :=
      hf.div (hf.comp (continuous_const.prodMk continuous_snd)) (fun _ ↦ hn _)
    exact (hr.continuousAt.clog (by
      dsimp only
      rw [div_self (hn _)]
      exact Or.inl (by simp))).add ((hv x).comp continuous_snd).continuousAt
  have hw' : ContinuousAt (fun p : X × Y ↦ w (p.1, b)) (x, y) :=
    ContinuousAt.comp (f := fun p : X × Y ↦ (p.1, b)) (g := w) (hw b)
      (continuous_fst.prodMk continuous_const).continuousAt
  have hc : ContinuousAt (fun p : X × Y ↦ w p - w (p.1, b) + u p.1) (x, y) :=
    ((hw y).sub hw').add (hu.comp continuous_fst).continuousAt
  apply hc.congr
  filter_upwards [continuous_fst.continuousAt.preimage_mem_nhds (log_ratio hf hn x)]
    with ⟨z, t⟩ hz
  have hze : Continuous (fun s ↦ w (z, s)) :=
    (((hf.comp (continuous_const.prodMk continuous_id)).div
      (hf.comp (continuous_const.prodMk continuous_id)) (fun _ ↦ hn _)).clog hz).add (hv x)
  have he (s) : Complex.exp (w (z, s)) = Complex.exp (v z s) := by
    unfold w
    dsimp only
    rw [ev, Complex.exp_add, ev, Complex.exp_log (Complex.slitPlane_ne_zero (hz s)),
      div_mul_cancel₀ _ (hn _)]
  have h := sub_const hze (hv z) he t b
  change w (z, t) - v z t = w (z, b) - v z b at h
  rw [vb, sub_eq_sub_iff_sub_eq_sub] at h
  change w (z, t) - w (z, b) + u z = v z t
  rw [h, sub_add_cancel]

end HasContinuousLog

end TopologyByExample
