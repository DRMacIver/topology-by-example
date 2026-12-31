/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Lists

/-!
# The covering property in the limit

A failure of the covering condition would be witnessed by finitely
many points. Persistence gives approximating tests that retain those
points, contradicting the finite list condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {r : D → E} {N : ℕ} [NeZero N]
  {m k l : ℕ} {b c d : Dual E} {W : Fin k → Fin l → Dual D}

theorem still_good (hD : ∀ x : D, N • x = 0) (h : (b, W) ∈ closure (Lists r m k l))
    (i : Fin k) : Good r b (W i) := by
  let F (p : Dual E × (Fin k → Fin l → Dual D)) := (p.1, p.2 i)
  have hF : Continuous F := continuous_fst.prodMk ((continuous_apply i).comp continuous_snd)
  have hs : Lists r m k l ⊆ F ⁻¹' {p | Good r p.1 p.2} := fun _ hp ↦ hp.1 i
  exact closure_minimal hs ((closed_good hD).preimage hF) h

theorem still_covers (h : (c + d, W) ∈ closure (Lists r m k l))
    (hd : Persistent r m d) {y z : Fin m → Dual D} (hy : Good r c y) (hz : Good r d z) :
    ∃ i, K y ⊓ K z ≤ K (W i) := by
  classical
  by_contra! hn
  have hx (i) : ∃ x ∈ K y ⊓ K z, ∃ j, W i j x ≠ 0 := by
    by_contra! h'
    exact hn i (fun x hx ↦ mem_K.mpr (h' x hx))
  choose x hx j hne using hx
  let S := Finset.univ.image x
  have hs : d ∈ stage r m S := by
    refine ⟨z, hz, fun a ha ↦ ?_⟩
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp ha
    exact (hx i).2
  let V := Dual E × (Fin k → Fin l → Dual D)
  have ht : Tendsto (fun p : V ↦ p.1 - c) (𝓝 (c + d, W)) (𝓝 d) := by
    have h' : Continuous (fun p : V ↦ p.1 - c) := continuous_fst.sub continuous_const
    simpa using h'.tendsto (c + d, W)
  have hV : ∀ᶠ p : V in 𝓝 (c + d, W), ∀ i, p.2 i (j i) (x i) ≠ 0 := by
    refine Filter.eventually_all.mpr fun i ↦ ?_
    have hc : Continuous (fun p : V ↦ p.2 i (j i) (x i)) :=
      (eval_continuous (x i)).comp
        ((continuous_apply (j i)).comp ((continuous_apply i).comp continuous_snd))
    exact (hc.tendsto (c + d, W)).eventually (eventually_ne_nhds (hne i))
  obtain ⟨p, ⟨hp, hp'⟩, hg⟩ := mem_closure_iff_nhds.mp h _ ((ht.eventually (hd S hs)).and hV)
  obtain ⟨z', hz', hs'⟩ := hp
  obtain ⟨i, hi⟩ := hg.2 c (p.1 - c) (add_sub_cancel _ _) y z' hy hz'
  have hw : x i ∈ K (p.2 i) :=
    hi ⟨(hx i).1, hs' (Finset.mem_image_of_mem _ (Finset.mem_univ i))⟩
  exact hp' i (mem_K.mp hw (j i))

end TopologyByExample.OpenProblems.Resolved.BohrLocal
