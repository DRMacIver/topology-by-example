/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrRetract.Lists

/-!
# Passing the list property to a limit

If the second parameter is persistent, it suffices to preserve finitely
many elements of the common kernel when approximating a list. One
counterexample per slot would otherwise refute the approximating list.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrRetract

variable {D : Type} [AddCommGroup D] {H : AddSubgroup D} {r : D → H}
    {m k : ℕ} {b c d : Dual H} {W : Fin k → Dual D}

theorem still_lifts (h : (b, W) ∈ closure (Lists r m k)) (i : Fin k) :
    (W i).comp H.subtype = b := by
  ext x
  let F (p : Dual H × (Fin k → Dual D)) := p.2 i x.val
  let G (p : Dual H × (Fin k → Dual D)) := p.1 x
  have hF : Continuous F := (eval_continuous x.val).comp
    ((continuous_apply i).comp continuous_snd)
  have hG : Continuous G := (eval_continuous x).comp continuous_fst
  have hsub : Lists r m k ⊆ {p | F p = G p} := fun _ hp ↦ DFunLike.congr_fun (hp.1 i) x
  exact closure_minimal hsub (isClosed_eq hF hG) h

theorem still_covers (h : (c + d, W) ∈ closure (Lists r m k))
    (hd : Persistent r m d) {y z : Fin m → Dual D} (hy : Good r c y) (hz : Good r d z) :
    ∃ i, K y ⊓ K z ≤ (W i).ker := by
  classical
  by_contra! hn
  have hx (i) : ∃ x ∈ K y ⊓ K z, W i x ≠ 0 := by
    by_contra! h'
    exact hn i (fun x hx ↦ h' x hx)
  choose x hx hne using hx
  let S := Finset.univ.image x
  have hs : d ∈ stage r m S := by
    refine ⟨z, hz, fun a ha ↦ ?_⟩
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp ha
    exact (hx i).2
  let V := Dual H × (Fin k → Dual D)
  have ht : Tendsto (fun p : V ↦ p.1 - c) (𝓝 (c + d, W)) (𝓝 d) := by
    have h' : Continuous (fun p : V ↦ p.1 - c) := continuous_fst.sub continuous_const
    simpa using h'.tendsto (c + d, W)
  have hV : ∀ᶠ p : V in 𝓝 (c + d, W), ∀ i, p.2 i (x i) ≠ 0 := by
    refine Filter.eventually_all.mpr fun i ↦ ?_
    have hc : Continuous (fun p : V ↦ p.2 i (x i)) :=
      (eval_continuous (x i)).comp ((continuous_apply i).comp continuous_snd)
    exact (hc.tendsto (c + d, W)).eventually (eventually_ne_nhds (hne i))
  obtain ⟨p, ⟨hp, hp'⟩, hg⟩ := mem_closure_iff_nhds.mp h _ ((ht.eventually (hd S hs)).and hV)
  obtain ⟨z', hz', hs'⟩ := hp
  obtain ⟨i, hi⟩ := hg.2 c (p.1 - c) (add_sub_cancel _ _) y z' hy hz'
  exact hp' i (hi ⟨(hx i).1, hs' (Finset.mem_image_of_mem _ (Finset.mem_univ i))⟩)

end TopologyByExample.OpenProblems.Resolved.BohrRetract
