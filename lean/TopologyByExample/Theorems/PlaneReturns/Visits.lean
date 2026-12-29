/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneReturns.Samples
public import TopologyByExample.Theorems.PlaneReturns.Tower
import Mathlib.Tactic.Push
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Excluding quadruple visits throughout a compact planar set

Use one small orbit neighbourhood at a time. The condition of
missing at least one of the three later visits on a compact part
is open, so finite combinations retain local density.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns
variable {X : Type} [MetricSpace X] [CompactSpace X] {D U : Set X}
  {f : X ≃ₜ X} {F : Isotopy.supportedIn U} {i j k : ℕ}

theorem open_miss (f : X ≃ₜ X) (U : Set X) (hd : IsCompact D) (i j k : ℕ) :
    IsOpen {p : Isotopy.supportedIn U × X | Miss (changed f p.1) D i j k p.2} := by
  have ho (n) := hd.isClosed.isOpen_compl.preimage (continuous_power f U n)
  exact (ho i).union ((ho j).union (ho k))

theorem visits_dense (hd : IsCompact D) (hp : Planar D) (ho : IsOpen U)
    (hi : 0 < i) (hj : i < j) (hk : j < k)
    (hh : ∀ n, 0 < n → n ≤ k → ∀ x ∈ D, (changed f F ^ n) x ∈ D → (changed f F ^ n) x ∈ U)
    (ha : ∀ x ∈ D, AperiodicTo (changed f F) k x) :
    closure {G : Isotopy.supportedIn U | ∀ x ∈ D, Miss (changed f G) D i j k x} ∈ 𝓝 F := by
  have hP := open_miss f U hd i j k
  refine local_to_compact hP hd (fun x hx ↦ ?_)
  by_cases he : Miss (changed f F) D i j k x
  · exact stable hP hd he
  unfold Miss at he
  push Not at he
  obtain ⟨S, hs, ht⟩ := tower_near (ha x hx)
  obtain ⟨A, ha', hi'⟩ := land_near ho (hh i hi (by omega) x hx he.1)
  obtain ⟨B, hb, hj'⟩ := land_near ho (hh j (by omega) hk.le x hx he.2.1)
  obtain ⟨C, hc, hk'⟩ := land_near ho (hh k (by omega) le_rfl x hx he.2.2)
  let W := S ∩ (A ∩ (B ∩ C))
  have hw : W ∈ 𝓝 x := inter_mem hs (inter_mem ha' (inter_mem hb hc))
  obtain ⟨e, hemb, hs'⟩ := hp
  obtain ⟨p, _, rfl⟩ := hs' hx
  obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp (hemb.continuous.continuousAt.preimage_mem_nhds hw)
  have hw' : e '' ball p r ⊆ W := image_subset_iff.mpr hsub
  obtain ⟨s, h₁, h₂⟩ := nhds_basis_closedBall.mem_iff.mp
    ((hemb.isOpenMap _ isOpen_ball).mem_nhds (mem_image_of_mem e (mem_ball_self hr)))
  let K := D ∩ closedBall (e p) s
  have hK : IsCompact K := hd.inter_right isClosed_closedBall
  have hku : K ⊆ e '' ball p r := fun _ h ↦ h₂ h.2
  refine ⟨K, inter_mem self_mem_nhdsWithin
    (mem_nhdsWithin_of_mem_nhds (closedBall_mem_nhds _ h₁)), hK, ?_⟩
  filter_upwards [ht, hi', hj', hk'] with G hg hga hgb hgc
  refine vary (P := fun g ↦ ∀ y ∈ K, Miss g D i j k y) (fun ε hε ↦ ?_)
  have hplane : K ⊆ e '' {x | x 2 = 0} := inter_subset_left.trans hs'
  exact samples hemb hK hplane hr hku hd ⟨_, hemb, hs'⟩ hi hj hk
    (hg.mono fun _ hy ↦ (hw' hy).1)
    (fun _ hy ↦ hga (hw' hy).2.1) (fun _ hy ↦ hgb (hw' hy).2.2.1)
    (fun _ hy ↦ hgc (hw' hy).2.2.2) hε

end TopologyByExample.FixedPointIndex.PlaneReturns
