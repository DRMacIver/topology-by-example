/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionConnected

/-!
# First visits to a closed fibre from the left

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

variable {I : Rule} {f : Line I → ℕ} {n : ℕ} {u v : Line I}

/-- On the way to a different colour one changes colour before meeting it. -/
theorem first_hit (hf : ∀ k, IsClosed {x | f x = k}) (hu : f u ≠ n)
    (h : u.val ≤ v.val) (hv : f v = n) :
    ∃ y : Line I, y.val ∈ Icc u.val v.val ∧ f u ≠ f y ∧
      ∀ z : Line I, z.val ∈ Icc u.val y.val → f z ≠ n := by
  let T := {t ∈ Icc u.val v.val | f ⟨t⟩ = n}
  have hm : v.val ∈ T := ⟨right_mem_Icc.mpr h, hv⟩
  have ht : T.Nonempty := ⟨_, hm⟩
  have hb : BddBelow T := ⟨u.val, fun _ ha ↦ ha.1.1⟩
  let c : Line I := ⟨sInf T⟩
  have hl : u.val ≤ c.val := le_csInf ht (fun _ ha ↦ ha.1.1)
  have hr : c.val ≤ v.val := csInf_le hb hm
  have he : f c = n := by
    by_contra hn
    obtain ⟨d, hd, hs⟩ := right ((hf n).isOpen_compl.mem_nhds
      (show c ∈ {x | f x = n}ᶜ from hn))
    obtain ⟨t, ht', htt⟩ := exists_lt_of_csInf_lt ht hd
    exact hs (show (⟨t⟩ : Line I) ∈ val ⁻¹' Ico c.val d from ⟨csInf_le hb ht', htt⟩) ht'.2
  have hlt := hl.lt_of_ne (fun h' ↦ hu ((congrArg f (Line.ext h')).trans he))
  obtain ⟨y, hy, ha, hy'⟩ := left ((hf (f u)).isOpen_compl.mem_nhds
    (show c ∈ {x | f x = f u}ᶜ from fun e ↦ hu (e.symm.trans he))) hlt
  refine ⟨y, ⟨ha.le, hy'.le.trans hr⟩, fun hy' ↦ hy hy'.symm, ?_⟩
  intro z hz hz'
  have hz'' : z.val ∈ T := ⟨⟨hz.1, hz.2.trans (hy'.le.trans hr)⟩, hz'⟩
  exact (hz.2.trans_lt hy').not_ge (csInf_le hb hz'')

end TopologyByExample.LeftDeletion.Line
