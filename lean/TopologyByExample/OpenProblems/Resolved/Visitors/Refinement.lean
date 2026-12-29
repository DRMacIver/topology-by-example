/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Visitors.Words
public import TopologyByExample.OpenProblems.Resolved.Visitors.Rectangles
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# The sequential group topology on the word stages

Division is continuous for the final topology by the compact rectangle
argument. Sequential closedness suffices there because the compact stages
are parametrized by Fréchet–Urysohn spaces.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Visitors


@[expose] public noncomputable section



variable {Z : Type} [t : TopologicalSpace Z] {K : ℕ → Set Z}

theorem from_final : @Continuous Z Z (finalSpace K) t id := by
  refine @Continuous.mk _ _ (finalSpace K) t _ (fun U hu ↦ ?_)
  exact fun _ _ _ h ↦ mem_nhdsWithin_of_mem_nhds (hu.mem_nhds h)

theorem into_final {X : Type} [u : TopologicalSpace X] {f : X → Z}
    (hf : Continuous f) {n : ℕ} (hr : ∀ x, f x ∈ K n) :
    @Continuous X Z u (finalSpace K) f := by
  refine @Continuous.mk _ _ u (finalSpace K) _ (fun U hu ↦ ?_)
  obtain ⟨V, hv, he⟩ := open_ambient hu n
  rw [show f ⁻¹' U = f ⁻¹' V from Set.ext fun x ↦ (he _ (hr x)).symm]
  exact hv.preimage hf

theorem sequential_final [T2Space Z] (hp : ∀ n, Param (K n)) :
    @SequentialSpace Z (finalSpace K) := by
  refine @SequentialSpace.mk _ (finalSpace K) (fun S hs ↦ @IsClosed.mk _ (finalSpace K) S ?_)
  intro n x hx h
  obtain ⟨X, u, f, hm, hf, he⟩ := hp n
  have hft := into_final hf (K := K) (n := n) (fun x ↦ he ▸ mem_range_self _)
  have : FrechetUrysohnSpace X := hm.frechet
  have hc : IsClosed (f ⁻¹' S) := (@IsSeqClosed.preimage X Z u (finalSpace K) _ _ hs
    (@Continuous.seqContinuous X Z u (finalSpace K) _ hft)).isClosed
  have : CompactSpace X := hm.1
  have hcs : IsClosed (K n ∩ S) := by
    rw [← he, inter_comm, ← image_preimage_eq_inter_range]
    exact (hc.isCompact.image hf).isClosed
  refine mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr
    ⟨_, hcs.isOpen_compl.mem_nhds (show x ∉ K n ∩ S from fun he ↦ h he.2), ?_⟩
  exact fun y hy hys ↦ hy.1 ⟨hy.2, hys⟩

variable [Group Z]

private theorem of_div [ContinuousDiv Z] : IsTopologicalGroup Z := by
  have : ContinuousInv Z :=
    ⟨by simpa only [one_div, id_eq] using
      continuous_div'.comp₂ (continuous_const (y := (1 : Z))) (continuous_id (X := Z))⟩
  have : ContinuousMul Z :=
    ⟨by simpa only [Pi.inv_apply, div_inv_eq_mul] using
      continuous_div'.comp₂ (continuous_fst (X := Z) (Y := Z)) continuous_snd.inv⟩
  exact ⟨⟩

theorem group_final [IsTopologicalGroup Z] [T2Space Z]
    (hp : ∀ n, Param (K n)) (hm : Monotone K) (hu : ∀ x, ∃ n, x ∈ K n)
    (hd : ∀ n, ∀ x ∈ K n, ∀ y ∈ K n, x / y ∈ K (n + 1)) :
    @IsTopologicalGroup Z (finalSpace K) _ := by
  have h3 : T3Space Z := inferInstance
  refine @of_div Z (finalSpace K) _ (@ContinuousDiv.mk _ (finalSpace K) _ ?_)
  refine @Continuous.mk _ _ (@instTopologicalSpaceProd Z Z (finalSpace K) (finalSpace K))
    (finalSpace K) _ (fun U hU ↦ ?_)
  let R : Set (Z × Z) := {p | p.1 / p.2 ∈ U}
  have hR (n : ℕ) : ∃ O, IsOpen O ∧ ∀ p ∈ K n ×ˢ K n, p ∈ O ↔ p ∈ R := by
    obtain ⟨V, hv, he⟩ := open_ambient hU (n + 1)
    exact ⟨_, hv.preimage continuous_div', fun p hp ↦ he _ (hd n _ hp.1 _ hp.2)⟩
  refine (@isOpen_iff_forall_mem_open _
    (@instTopologicalSpaceProd Z Z (finalSpace K) (finalSpace K)) R).mpr ?_
  rintro ⟨x, y⟩ h
  obtain ⟨i, hi⟩ := hu x
  obtain ⟨j, hj⟩ := hu y
  obtain ⟨A, B, ha, hb, hx, hy, hab⟩ := rectangles (fun n ↦ (hp n).compact) hm hR
    (hm (le_max_left i j) hi) (hm (le_max_right i j) hj) h
  exact ⟨A ×ˢ B, hab, @IsOpen.prod _ _ (finalSpace K) (finalSpace K) A B ha hb, hx, hy⟩

end

end TopologyByExample.OpenProblems.Resolved.Visitors
