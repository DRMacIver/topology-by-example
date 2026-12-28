/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformPaths.Geometry
public import TopologyByExample.Theorems.Connectedness
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic.FieldSimp

/-!
# Markers for the parallel turns

One real marker distinguishes a turn midpoint from its parallel approximations,
and distinguishes the midpoints on the spiral from one another. Off phase zero
it is continuous with countable range, so is constant on connected sets there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.UniformPaths

open scoped OnePoint unitInterval

/-- A continuous real function with countable range is constant on a connected set. -/
lemma const_on_connected {A : Type*} [TopologicalSpace A] {s : Set A} {f : A → ℝ}
    (hs : IsPreconnected s) (hf : ContinuousOn f s) (hc : (f '' s).Countable)
    {x y : A} (hx : x ∈ s) (hy : y ∈ s) : f x = f y := by
  have h := (hs.image _ hf).ordConnected
  exact le_antisymm
    (Cardinal.Real.Icc_countable_iff.mp
      (hc.mono (h.out (mem_image_of_mem _ hy) (mem_image_of_mem _ hx))))
    (Cardinal.Real.Icc_countable_iff.mp
      (hc.mono (h.out (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))))

/-- The phase at each midpoint. -/
def middle : Phase := ((1/2 : ℝ) : Phase)

lemma middle_ne_zero : middle ≠ 0 := by
  unfold middle
  rw [Ne, AddCircle.coe_eq_zero_iff_of_mem_Ico (by constructor <;> norm_num)]
  norm_num

/-- The sum of the normalized turn markers. -/
def mark (x : X) : ℝ :=
  (x.val.2.2.2.1 + x.val.2.2.2.2.1) / dist (phase x) 0

lemma mark_turn (i k : K) (t : I) (ht : phase (turn i k t) ≠ 0) :
    mark (turn i k t) = rate i + rate i * rate k := by
  let d := dist (phase (turn i k t)) 0
  have hd : d ≠ 0 := (dist_pos.mpr ht).ne'
  change (d * rate i + d * rate i * rate k) / d = _
  rw [div_eq_iff hd]
  ring

lemma mark_centre (n : ℕ) (k : K) : mark (centre n k) = rate n + rate n * rate k :=
  mark_turn _ _ _ middle_ne_zero

lemma mark_distinguishes (n k : ℕ) : mark (centre n k) ≠ mark (centre n ∞) := by
  rw [mark_centre, mark_centre, rate_infty, mul_zero, add_zero]
  exact (lt_add_of_pos_right _ (mul_pos (rate_pos n) (rate_pos k))).ne'

lemma mark_inj : Injective (fun n => mark (centre n ∞)) := by
  intro n k h
  change mark (centre n ∞) = mark (centre k ∞) at h
  rw [mark_centre, mark_centre, rate_infty, mul_zero, mul_zero, add_zero, add_zero] at h
  exact OnePoint.coe_injective (rate_injective h)

private lemma mark_countable : (range mark).Countable := by
  let := countable_K
  refine ((countable_range (fun p : K × K => rate p.1 + rate p.1 * rate p.2)).insert 0).mono ?_
  rintro _ ⟨x, rfl⟩
  by_cases hx : phase x = 0
  · exact Or.inl (by simp [mark, hx])
  rcases cases_X x with ⟨i, k, t, rfl⟩ | ⟨p, t, rfl⟩
  · exact Or.inr ⟨(i, k), (mark_turn i k t hx).symm⟩
  · exact (hx rfl).elim

private lemma mark_continuous : ContinuousOn mark {x | phase x ≠ 0} :=
  (continuous_subtypeVal.snd.snd.snd.fst.add
    continuous_subtypeVal.snd.snd.snd.snd.fst).continuousOn.div
    (continuous_phase.dist continuous_const).continuousOn
    fun _ h => (dist_pos.mpr h).ne'

variable {A : Type*} [TopologicalSpace A] [LocallyConnectedSpace A] {g : A → X}

lemma mark_locally_constant (hg : Continuous g) {x : A} (hx : phase (g x) ≠ 0) :
    ∀ᶠ y in 𝓝 x, mark (g y) = mark (g x) := by
  have ho : IsOpen {y | phase (g y) ≠ 0} :=
    isOpen_ne_fun (continuous_phase.comp hg) continuous_const
  obtain ⟨s, hs, hs', hxs, hsc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    ‹LocallyConnectedSpace A› x _ (ho.mem_nhds hx)
  have h : ContinuousOn (mark ∘ g) s := mark_continuous.comp hg.continuousOn hs
  filter_upwards [hs'.mem_nhds hxs] with y hy
  exact const_on_connected hsc.isPreconnected h
    (mark_countable.mono (by rintro _ ⟨z, _, rfl⟩; exact ⟨g z, rfl⟩)) hy hxs

/-- Only finitely many spiral midpoints lie in an image of a compact locally connected space. -/
lemma eventually_miss [CompactSpace A] (hg : Continuous g) :
    ∀ᶠ n : ℕ in atTop, centre n ∞ ∉ range g := by
  let s := {x | phase (g x) = middle}
  have hs : IsCompact s := (isClosed_eq (continuous_phase.comp hg) continuous_const).isCompact
  obtain ⟨t, -, ht⟩ := hs.elim_nhds_subcover (fun x => {y | mark (g y) = mark (g x)})
    (fun _ hx => mark_locally_constant hg (ne_of_eq_of_ne hx middle_ne_zero))
  let b := (fun n => mark (centre n ∞)) ⁻¹' ((mark ∘ g) '' (t : Set A))
  have hb : b.Finite := (t.finite_toSet.image _).preimage mark_inj.injOn
  rw [← Nat.cofinite_eq_atTop]
  filter_upwards [hb.eventually_cofinite_notMem] with n hn
  rintro ⟨x, hx⟩
  have hxs : x ∈ s := by change phase (g x) = middle; rw [hx]; rfl
  obtain ⟨y, hy, he⟩ := mem_iUnion₂.mp (ht hxs)
  exact hn ⟨y, hy, (Eq.symm he).trans (congrArg mark hx)⟩

lemma interval_locallyConnected : LocallyConnectedSpace I :=
  locallyConnectedSpace_of_orderTopology

end TopologyByExample.UniformPaths
