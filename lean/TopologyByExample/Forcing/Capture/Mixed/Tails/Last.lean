/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Climb.Both
public import TopologyByExample.Forcing.Capture.Mixed.Tails.Advance

/-!
# Passing from single models to arbitrary towers at limits

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages
open NoNewReals (IsChain)

open CaptureNoNew

open CaptureFlow

open NoNewReals (names mem_names)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}
  {Λ : Layout M}

namespace History

variable {hi : i ∈ Λ.δ} (h : History Λ X hi)

include h

/-- Handle a tower with a last member. First reflect an extension
meeting the earlier requirements into that member, then apply the
single-model assertion. -/
theorem last (hg : IsGeneric (Λ.hor hi) G)
    (ht : IsChain M.carrier θ T) (hs : ∀ N ∈ T, X ⊆ N ∧ i ∈ N)
    (ih : Shorter hg X θ T) (hk : K ∈ T) (hmax : ∀ N ∈ T, K ∉ N)
    (hf : Layout.OnTower hg {K}) : Layout.OnTower hg T := by
  intro a hai ha hu hc
  let U := Λ.hor hi
  have c := between (Λ.old_live hg ha hu) (Λ.live hg) ha hi hu
  have hw := ht.below hk
  have hh := ih _ ((ZFSet.rank_lt_of_mem (ht.coherent K hk)).trans (ZFSet.rank_lt_of_mem hk))
    hw (fun N hn ↦ hs _ (ZFSet.mem_inter.mp hn).1) a hai ha hu
    (fun N hn ↦ hc _ (ZFSet.mem_inter.mp hn).1)
  have hn := ht.model _ hk
  obtain ⟨hx, hik⟩ := hs K hk
  have hb := h.guide.knows hn hx hi hik
  have hm := h.guide.knows_old hg hn hx hik ha (hc _ hk) hu
  have hp := h.guide.knows_here hg hn hx hik
  have he := family_mem hg hn hb.points hb.top (ht.coherent _ hk) hw.countable
  have h₁ := family_mono U G (show T ∩ K ⊆ T from fun _ h ↦ (ZFSet.mem_inter.mp h).1)
  have h₂ := family_mono U G (show ({K} : ZFSet) ⊆ T from fun _ h ↦
    (ZFSet.mem_singleton.mp h).symm ▸ hk)
  have hK : Λ.view hg K ∈ family U G T := (lifts_family _ _ _ _).mpr ⟨_, hk, rfl⟩
  refine interval_of_strengthening c fun x hx hx' p hpm hr ↦ ?_
  obtain ⟨y, hy, hyK, hyx, r, hrp, hry⟩ := hh.thin c (Λ.live hg).normal hm hp he
    hx (hx' _ hK) (fun _ hv ↦ hx' _ (h₁ hv)) (masters_anti _ h₁ hpm)
    ((mem_masters.mp hpm).2 _ hK) hr
  have h' := hf a hai ha hu (by simpa only [ZFSet.mem_singleton, forall_eq] using hc K hk)
  have huy : ∀ N ∈ family U G {K}, y ∈ N := by
    intro N hn
    obtain ⟨L, hL, rfl⟩ := (lifts_family _ _ _ _).mp hn
    rwa [ZFSet.mem_singleton.mp hL]
  obtain ⟨d, hd, hdr, hdy⟩ := h'.strengthen hyx.mem_left huy
    (masters_anti _ h₂ ((masters_value _ _).down hrp hpm)) hry
  refine ⟨_, mem_masters.mpr ⟨hdy.mem_left, fun N hn ↦ ?_⟩, hdr.trans (c.mono hrp), hdy.trans hyx⟩
  obtain ⟨L, hL, rfl⟩ := (lifts_family _ _ _ _).mp hn
  rcases ht.total L hL K hk with h | rfl | h
  · exact (mem_masters.mp ((masters_value _ _).down hdy hy)).2 _
      ((lifts_family _ _ _ _).mpr ⟨_, ZFSet.mem_inter.mpr ⟨hL, h⟩, rfl⟩)
  · exact (mem_masters.mp hd).2 _ ((lifts_family _ _ _ _).mpr
      ⟨_, ZFSet.mem_singleton.mpr rfl, rfl⟩)
  exact (hmax _ hL h).elim

/-- At a limit stage it suffices to prove the interval assertion
for each single model at all starting cuts. -/
theorem towers (hl : Limit i) (one : ∀ G, ∀ hg : IsGeneric (Λ.hor hi) G,
    ∀ θ K, Model M.carrier θ K → X ⊆ K → i ∈ K → Layout.OnTower hg {K}) :
    Λ.TowerLaw X hi := by
  intro G hg a ha hu θ T S ht hs he
  have eq : S = family (Λ.hor hi) G T :=
    ZFSet.ext fun x ↦ (he x).trans (lifts_family _ _ _ x).symm
  subst S
  rcases ((Λ.ord.mem ha).subset_iff_eq_or_mem (Λ.ord.mem hi)).mp hu with rfl | hai
  · rw [old_here]
    exact interval_refl _ _
  suffices hv : ∀ T, IsChain M.carrier θ T → (∀ N ∈ T, X ⊆ N ∧ i ∈ N) →
      Layout.OnTower hg T from hv T ht (fun K hk ↦ ⟨(hs K hk).1, (hs K hk).2.1⟩)
        _ hai ha hu (fun K hk ↦ (hs K hk).2.2)
  intro U
  induction hρ : U.rank using WellFoundedLT.induction generalizing U with
  | ind ρ ih =>
    subst hρ
    intro hU hX
    have hi' : Shorter hg X θ U := fun S hS ↦ ih _ hS S rfl
    by_cases hn : ∀ N ∈ U, ∃ K ∈ U, N ∈ K
    swap
    · push Not at hn
      obtain ⟨K, hk, hmax⟩ := hn
      exact h.last hg hU hX hi' hk hmax (one _ hg _ _ (hU.model _ hk) (hX _ hk).1 (hX _ hk).2)
    intro j hji hj hj' hjK
    by_cases hne : ∃ N, N ∈ U
    swap
    · refine interval_empty (between (Λ.old_live hg hj hj') (Λ.live hg) hj hi hj') ?_
      rintro ⟨N, hN⟩
      obtain ⟨K, hK, -⟩ := (lifts_family _ _ _ _).mp hN
      exact hne ⟨_, hK⟩
    obtain ⟨s, hc⟩ := climb_both hU (trans Λ.mem hi) (Λ.ord.mem hi) hl hne hn hjK hji
    let w : Walk Λ X := ⟨i, hi, h, G, hg, θ, U, j, s, hX⟩
    exact w.finish_all hi' hc hj hj'

end History

end TopologyByExample.Forcing.CaptureMixed
