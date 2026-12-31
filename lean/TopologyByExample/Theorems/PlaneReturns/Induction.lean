/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneReturns.Visits
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Short cycles on a planar compactum

Successively remove the possible periods while maintaining an open
condition on all return targets. Keep the support fixed throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns
variable {X : Type} [MetricSpace X] {N : ℕ}

/-- All positive returns in the prescribed time window land in the patch. -/
def ReturnsIn (g : X ≃ₜ X) (D U : Set X) (N : ℕ) : Prop :=
  ∀ n, 0 < n → n ≤ N → ∀ x ∈ D, (g ^ n) x ∈ D → (g ^ n) x ∈ U

/-- The return condition together with exclusion of short periods. -/
def Ready (g : X ≃ₜ X) (D U : Set X) (N n : ℕ) : Prop :=
  ReturnsIn g D U N ∧ ∀ x ∈ D, AperiodicTo g n x

variable [CompactSpace X] {D U : Set X} {f : X ≃ₜ X} {F : Isotopy.supportedIn U}

theorem open_returns (f : X ≃ₜ X) (hd : IsCompact D) (ho : IsOpen U) (N : ℕ) :
    IsOpen {G : Isotopy.supportedIn U | ReturnsIn (changed f G) D U N} := by
  refine isOpen_iff_mem_nhds.mpr fun G hG ↦ ?_
  have h : ∀ᶠ H in 𝓝 G, ∀ n ∈ Ioc 0 N, ∀ x ∈ D,
      (changed f H ^ n) x ∉ D ∨ (changed f H ^ n) x ∈ U := by
    refine (eventually_all_finite (finite_Ioc 0 N)).mpr fun n hn ↦ ?_
    have h' := (hd.isClosed.isOpen_compl.union ho).preimage (continuous_power f U n)
    exact (open_all h' hd).eventually_mem
      (show G ∈ _ from fun x hx ↦ or_iff_not_imp_left.mpr fun h ↦
        hG n hn.1 hn.2 x hx (not_not.mp h))
  exact h.mono fun H hH n hn hn' x hx hx' ↦ (hH n ⟨hn, hn'⟩ x hx).resolve_left (not_not.mpr hx')

theorem open_ready (f : X ≃ₜ X) (hd : IsCompact D) (ho : IsOpen U) (N n : ℕ) :
    IsOpen {G : Isotopy.supportedIn U | Ready (changed f G) D U N n} := by
  refine (open_returns f hd ho N).inter
    (t := {G : Isotopy.supportedIn U | ∀ x ∈ D, AperiodicTo (changed f G) n x}) ?_
  refine isOpen_iff_mem_nhds.mpr fun G hG ↦ ?_
  have h : ∀ᶠ H in 𝓝 G, ∀ j ∈ Iio n, ∀ x ∈ D, (changed f H ^ (j + 1)) x ≠ x := by
    refine (eventually_all_finite (finite_Iio n)).mpr fun j hj ↦ ?_
    have hm : IsOpen {p : Isotopy.supportedIn U × X | (changed f p.1 ^ (j + 1)) p.2 ≠ p.2} :=
      isOpen_ne_fun (continuous_power f U (j + 1)) continuous_snd
    exact (open_all hm hd).eventually_mem
      (show G ∈ _ from fun x hx ↦ hG x hx j hj)
  exact h.mono fun H hH x hx j hj ↦ hH j hj x hx

theorem remove_periods (hd : IsCompact D) (hp : Planar D) (ho : IsOpen U)
    (hh : ReturnsIn (changed f F) D U N) (n : ℕ) (hn : n ≤ N) :
    F ∈ closure {G : Isotopy.supportedIn U | Ready (changed f G) D U N n} := by
  induction n with
  | zero => exact subset_closure ⟨hh, fun _ _ j hj ↦ (Nat.not_lt_zero j hj).elim⟩
  | succ n ih =>
    refine closure_minimal ?_ isClosed_closure (ih (by omega))
    intro G hg
    have h := period_dense hd hp ho (hg.1 _ (Nat.succ_pos _) hn)
      (fun j hj x hx ↦ hg.2 x hx j hj)
    have hw := (open_ready f hd ho N n).inter_closure ⟨hg, mem_of_mem_nhds h⟩
    apply closure_mono _ hw
    rintro H ⟨⟨hH, hH'⟩, hm⟩
    refine ⟨hH, fun x hx j hj ↦ ?_⟩
    rcases (Nat.le_of_lt_succ hj).eq_or_lt with rfl | hj'
    · exact hm x hx
    exact hH' x hx _ hj'

end TopologyByExample.FixedPointIndex.PlaneReturns
