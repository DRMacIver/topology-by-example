/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.VanDouwen.Limit

/-!
# The first array obstructs the Fréchet property

Translate each row by a marker from the zeroth row. The resulting set
accumulates at zero. Any sequence from this set tending to zero would
have to escape all bounded sets of rows. Removing the markers would
then give a forbidden diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.VanDouwen

open TopologicalSpace
open Cardinal hiding univ

private theorem initial_bit (i : ℕ × ℕ) :
    Continuous (fun x : G ↦ x.val.1 i) :=
  (continuous_apply i).comp (continuous_fst.comp continuous_subtypeVal)

variable {t : TopologicalSpace G}

theorem bit (h : Example t) (i : ℕ × ℕ) :
    @Continuous G F t _ (fun x ↦ x.val.1 i) := by
  exact continuous_le_dom h.finer (initial_bit i)

theorem escapes {r : ℕ → ℕ} (h : ∀ j, ∀ᶠ n in atTop, r n ≠ j) :
    Tendsto r atTop atTop := by
  refine tendsto_atTop.mpr fun j ↦ ?_
  filter_upwards [(eventually_all_finite (finite_Iio j)).mpr fun i _ ↦ h i] with n hn
  exact le_of_not_gt fun he ↦ hn _ he rfl

private def tag (i : ℕ × ℕ) := u 0 i.1 + u (i.1+1) i.2

theorem not_frechet (h : Example t) : ¬ @FrechetUrysohnSpace G t := by
  let _ := t
  have := h.group
  have hc : (0 : G) ∈ closure (range tag) := by
    refine isClosed_closure.mem_of_tendsto (h.null 0) (.of_forall fun r ↦ ?_)
    have hh : Tendsto (fun k ↦ tag (r,k)) atTop (𝓝 (u 0 r)) := by
      simpa only [tag,add_zero] using! (h.null (r+1)).const_add (u 0 r)
    exact mem_closure_of_tendsto hh (.of_forall fun k ↦ mem_range_self (r,k))
  intro hf
  obtain ⟨z,hz,ht⟩ := hf.closure_subset_seqClosure _ hc
  choose a ha using hz
  have hu : Tendsto (tag ∘ a) atTop (𝓝 0) := ht.congr fun n ↦ (ha n).symm
  have hr : Tendsto (fun n ↦ (a n).1) atTop atTop := by
    refine escapes fun j ↦ ?_
    have he : ∀ᶠ n in atTop, (tag (a n)).val.1 (0,j) = 0 :=
      ((bit h (0,j)).tendsto 0 |>.comp hu).eventually
        ((isOpen_discrete ({0} : Set F)).mem_nhds rfl)
    filter_upwards [he] with n hn hj
    change (u 0 (a n).1).val.1 (0,j) + (u ((a n).1+1) (a n).2).val.1 (0,j) = 0 at hn
    rw [hj,u_coord] at hn
    simp [u] at hn
  have hb : Tendsto (fun n ↦ (a n).1 + 1) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ Nat.le_succ _) hr
  apply h.diag _ hb (fun n ↦ (a n).2)
  simpa only [comp_def,tag,add_sub_cancel_left,sub_zero] using! hu.sub ((h.null 0).comp hr)

end TopologyByExample.OpenProblems.Resolved.VanDouwen
