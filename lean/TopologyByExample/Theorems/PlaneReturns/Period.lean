/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneReturns.Vary
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Changing the last step of a short orbit

A small correction supported near the end of a periodic orbit
can be chosen so that its inverse avoids the original return map.
Earlier points of the same orbit are left intact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns
variable {X : Type} [MetricSpace X] {U V K : Set X} {g : X ≃ₜ X}
  {H : Isotopy X} {ε : ℝ} {n : ℕ}

theorem Small.mono (h : Small H U ε) (hu : U ⊆ V) : Small H V ε :=
  ⟨fun t y hy ↦ h.support t y (fun h ↦ hy (hu h)), h.near⟩

theorem Small.inverse (h : Small H U ε) : Small H.inverse U ε := by
  refine ⟨Isotopy.inverse_mem_supportedIn h.support, fun t x ↦ ?_⟩
  have hn := h.near t ((H.map t).symm x)
  rw [(H.map t).apply_symm_apply, dist_comm] at hn
  exact hn

theorem last_step (hp : Planar K) (hk : IsCompact K) (hv : IsOpen V) (hs : K ⊆ V)
    (ha : ∀ x ∈ K, ∀ j < n, (g ^ (j + 1)) x ∉ V) (hε : 0 < ε) :
    ∃ J : Isotopy X, Small J V ε ∧ ∀ x ∈ K, (g.trans (J.map 1) ^ (n + 1)) x ≠ x := by
  obtain ⟨H, hH, hd, hh⟩ := hp.avoidable hk hv hs (g ^ (n + 1)).continuous hε
  have h : Small H V ε := ⟨hH, hd⟩
  let J := H.inverse
  refine ⟨J, h.inverse, fun x hx ↦ ?_⟩
  have same (j : ℕ) (hj : j ≤ n) : (g.trans (J.map 1) ^ j) x = (g ^ j) x := by
    induction j with
    | zero => simp
    | succ j ih =>
      rw [pow_succ', Homeomorph.mul_apply, ih (by omega), Homeomorph.trans_apply,
        pow_succ', Homeomorph.mul_apply]
      apply h.inverse.support
      simpa only [pow_succ', Homeomorph.mul_apply] using ha x hx j hj
  rw [pow_succ', Homeomorph.mul_apply, same _ le_rfl, Homeomorph.trans_apply]
  intro he
  apply hh x hx
  rw [pow_succ', Homeomorph.mul_apply]
  exact ((H.map 1).symm_apply_eq.mp he).symm

variable [CompactSpace X] {D : Set X} {f : X ≃ₜ X} {F : Isotopy.supportedIn U}

theorem period_dense (hd : IsCompact D) (hp : Planar D) (ho : IsOpen U)
    (hh : ∀ x ∈ D, (changed f F ^ (n + 1)) x ∈ D → (changed f F ^ (n + 1)) x ∈ U)
    (ha : ∀ j < n, ∀ x ∈ D, (changed f F ^ (j + 1)) x ≠ x) :
    closure {G : Isotopy.supportedIn U | ∀ x ∈ D, (changed f G ^ (n + 1)) x ≠ x} ∈ 𝓝 F := by
  have hP : IsOpen {p : Isotopy.supportedIn U × X | (changed f p.1 ^ (n + 1)) p.2 ≠ p.2} :=
    isOpen_ne_fun (continuous_power f U (n + 1)) continuous_snd
  refine local_to_compact hP hd (fun x hx ↦ ?_)
  by_cases he : (changed f F ^ (n + 1)) x = x
  case neg => exact stable hP hd he
  have hx' : x ∈ U := he ▸ hh x hx (he.symm ▸ hx)
  let T := (fun j ↦ (changed f F ^ (j + 1)) x) '' Iio n
  have ht : IsClosed T := ((finite_Iio n).image _).isClosed
  have hxt : x ∉ T := by
    rintro ⟨j, hj, hj'⟩
    exact ha j hj x hx hj'
  obtain ⟨r, hr, hr'⟩ := nhds_basis_closedBall.mem_iff.mp ((ho.sdiff ht).mem_nhds ⟨hx', hxt⟩)
  have hw : ∀ᶠ p : Isotopy.supportedIn U × X in 𝓝 (F, x),
      ∀ j ∈ Iio n, (changed f p.1 ^ (j + 1)) p.2 ∉ closedBall x r := by
    refine (eventually_all_finite (finite_Iio n)).mpr fun j hj ↦ ?_
    have hn : (changed f F ^ (j + 1)) x ∈ (closedBall x r)ᶜ :=
      fun h ↦ (hr' h).2 (mem_image_of_mem _ hj)
    exact ((continuous_power f U (j + 1)).tendsto (F, x)).eventually
      (isClosed_closedBall.isOpen_compl.eventually_mem hn)
  obtain ⟨A, hA, B, hB, h⟩ := mem_nhds_prod_iff.mp hw
  obtain ⟨s, hs, hsub⟩ := nhds_basis_closedBall.mem_iff.mp (inter_mem hB (ball_mem_nhds x hr))
  let K := D ∩ closedBall x s
  have hk : IsCompact K := hd.inter_right isClosed_closedBall
  have hs' : K ⊆ ball x r := fun _ hy ↦ (hsub hy.2).2
  refine ⟨K, inter_mem self_mem_nhdsWithin
    (mem_nhdsWithin_of_mem_nhds (closedBall_mem_nhds x hs)), hk, mem_of_superset hA ?_⟩
  intro G hg
  refine vary (P := fun g ↦ ∀ y ∈ K, (g ^ (n + 1)) y ≠ y) (fun ε hε ↦ ?_)
  have h' (y) (hy : y ∈ K) (j) (hj : j < n) :
      (changed f G ^ (j + 1)) y ∉ ball x r :=
    fun hb ↦ h (show (G, y) ∈ _ from ⟨hg, (hsub hy.2).1⟩) j hj (ball_subset_closedBall hb)
  obtain ⟨J, hJ, hm⟩ := last_step (hp.mono inter_subset_left) hk isOpen_ball hs' h' hε
  exact ⟨J, hJ.mono (ball_subset_closedBall.trans (hr'.trans sdiff_subset)), hm⟩

end TopologyByExample.FixedPointIndex.PlaneReturns
