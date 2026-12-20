/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.LeafBundle016

/-!
# A real line with many cocountable limits

The real line is common to all the copies of the one-point extension.
Each added point lies in its own open copy. Two distinct added points
cannot be limits of one sequence since no sequence in the common part
converges to an added point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ManyLimits

open RealsCocountablePoint

/-- A separate limit for every subset of the line. -/
inductive Space
  /-- An ordinary real point. -/
  | pt (x : ℝ)
  /-- A cocountable limit. -/
  | tip (s : Set ℝ)

open Space

instance : Nontrivial Space := ⟨pt 0, tip ∅, by simp⟩

/-- Include a copy of the real line with one cocountable point. -/
def copy (s : Set ℝ) : RealsCocountablePoint → Space :=
  fun u ↦ Option.elim u (tip s) pt

instance : TopologicalSpace Space where
  IsOpen U := ∀ s, IsOpen (copy s ⁻¹' U)
  isOpen_univ := by simp
  isOpen_inter U V hu hv s := (hu s).inter (hv s)
  isOpen_sUnion S hs s := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun u h ↦ hs u h s

private theorem incl (s : Set ℝ) : Continuous (copy s) :=
  continuous_def.mpr fun _ h ↦ h s

/-- Test radial closedness on each of the one-point extensions. -/
theorem pseudo : RadialMore.Pseudo Space := by
  refine ⟨fun A h ↦ isOpen_compl_iff.mp fun s ↦ ?_⟩
  exact (RadialMore.pseudo_reals.out _ (h.preimage (incl s))).isOpen_compl

instance : SeparableSpace Space := by
  have hd : DenseRange pt := by
    rintro (x|s)
    · exact subset_closure (mem_range_self x)
    have ht := image_closure_subset_closure_image (incl s)
      (show tip s ∈ copy s '' closure (range ofReal) from ⟨infty, dense_range_ofReal infty, rfl⟩)
    rw [← range_comp] at ht
    exact ht
  exact hd.separableSpace ((incl ∅).comp continuous_ofReal)

private def fold : Space → RealsCocountablePoint
  | pt x => ofReal x
  | tip _ => infty

private theorem continuous_fold : Continuous fold := by
  refine continuous_def.mpr fun U h s ↦ ?_
  have hf : fold ∘ copy s = id := funext fun x ↦ by cases x <;> rfl
  rw [← preimage_comp, hf, preimage_id]
  exact h

private theorem copy_open (s : Set ℝ) : IsOpen (insert (tip s) (range pt)) := by
  intro t
  by_cases ht : t = s
  · subst t
    rw [eq_univ_of_forall (fun x ↦ show x ∈ copy s ⁻¹' insert (tip s) (range pt) from by
      rcases eq_infty_or_exists x with rfl|⟨r,rfl⟩
      · exact mem_insert _ _
      exact mem_insert_of_mem _ (mem_range_self r))]
    exact isOpen_univ
  have he : copy t ⁻¹' insert (tip s) (range pt) = range ofReal := by
    ext x
    rcases eq_infty_or_exists x with rfl|⟨r,rfl⟩
    · exact iff_of_false (fun h ↦ h.elim (fun e ↦ ht (Space.tip.inj e))
        (fun ⟨x,hx⟩ ↦ by cases hx)) infty_notMem_range
    exact iff_of_true (mem_insert_of_mem _ (mem_range_self r)) (mem_range_self r)
  rw [he]
  exact isOpen_range_ofReal

/-- The added points are separated by the failure of real sequences to reach them. -/
theorem unique : UniqueSequentialLimitsSpace Space := by
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  have he := SinglePointUnique.reals.eq_of_tendsto
    ((continuous_fold.tendsto a).comp ha) ((continuous_fold.tendsto b).comp hb)
  match a, b with
  | pt x, pt y => exact congrArg pt (ofReal_injective he)
  | pt x, tip _ => exact (ofReal_ne_infty x he).elim
  | tip _, pt y => exact (ofReal_ne_infty y he.symm).elim
  | tip s, tip t =>
    by_contra hn
    have h : ∀ᶠ n in atTop, u n ∈ range pt := by
      filter_upwards [ha.eventually ((copy_open s).eventually_mem (mem_insert _ _)),
        hb.eventually ((copy_open t).eventually_mem (mem_insert _ _))] with n h1 h2
      rcases h1 with e|h
      · exact h2.resolve_left fun e' ↦ hn (e.symm.trans e')
      exact h
    obtain ⟨N,hN⟩ := eventually_atTop.mp h
    choose v hv using fun n ↦ hN (n + N) (Nat.le_add_left N n)
    apply not_tendsto_ofReal_infty v
    exact (((continuous_fold.tendsto _).comp ha).comp
      (tendsto_add_atTop_nat N)).congr' (Eventually.of_forall fun n ↦ congrArg fold (hv n).symm)

/-- The new points alone outnumber the continuum. -/
theorem large : ¬#Space ≤ 𝔠 := by
  intro h
  have hi := (mk_le_of_injective (f := tip) (fun _ _ ↦ Space.tip.inj)).trans h
  rw [mk_set, mk_real] at hi
  exact (cantor 𝔠).not_ge hi

end TopologyByExample.ManyLimits
