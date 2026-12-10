/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.MetricSpace.Defs
public import Mathlib.Topology.MetricSpace.Pseudo.Constructions
import Mathlib.Tactic

/-!
# Connected neighborhoods at the limiting seam

Consider a sequence of layers joining full copies of a locally connected space. Suppose
each layer consists of connected panels meeting the two adjacent seams, and the diameters
of the panels tend uniformly to zero. The limiting seam has connected neighborhoods.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1672

/-- Small connected panels between consecutive seams give connected neighborhoods at the
limiting seam. The last cover hypothesis says that sufficiently low nonzero points belong
to panels of arbitrarily late index. -/
theorem bottom_connected_nhds {T Y : Type*} [MetricSpace T] [MetricSpace Y]
    [LocallyConnectedSpace Y] {o : T} {τ : ℕ → T} (hτ : Tendsto τ atTop (𝓝 o))
    {X : Set (T × Y)} {J : ℕ → Type*} (P : (n : ℕ) → J n → Set (T × Y))
    (hsub : ∀ n i, P n i ⊆ X) (hconn : ∀ n i, IsPreconnected (P n i))
    (hthrough : ∀ n y, ∃ i, (τ n, y) ∈ P n i)
    (htouch : ∀ n i, ∃ y, (τ (n + 1), y) ∈ P n i)
    (hsmall : ∀ r > 0, ∀ᶠ n in atTop, ∀ i, ∀ a ∈ P n i, ∀ b ∈ P n i, dist a b < r)
    (hcover : ∀ N : ℕ, ∃ δ > 0, ∀ z ∈ X, dist z.1 o < δ →
      z.1 = o ∨ ∃ n ≥ N, ∃ i, z ∈ P n i)
    (z : X) (hz : z.val.1 = o) (U : Set X) (hU : U ∈ 𝓝 z) :
    ∃ V ∈ 𝓝 z, IsPreconnected V ∧ V ⊆ U := by
  classical
  obtain ⟨⟨t, y⟩, hzX⟩ := z
  change t = o at hz
  subst t
  obtain ⟨ε, hε, hεU⟩ := Metric.mem_nhds_iff.mp hU
  obtain ⟨A, hAε, hAo, hyA, hAc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    ‹LocallyConnectedSpace Y› y (ball y (ε / 4)) (ball_mem_nhds _ (by positivity))
  obtain ⟨s, hs, hsA⟩ := Metric.mem_nhds_iff.mp (hAo.mem_nhds hyA)
  let r := min (s / 4) (ε / 8)
  have hr : 0 < r := lt_min (by positivity) (by positivity)
  have hrs : r ≤ s / 4 := min_le_left _ _
  have hrε : r ≤ ε / 8 := min_le_right _ _
  have htail : ∀ᶠ n in atTop, dist (τ n) o < ε / 4 := hτ (ball_mem_nhds o (by positivity))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (htail.and (hsmall r hr))
  obtain ⟨δ, hδ, hδX⟩ := hcover N
  let p := (o, y)
  let K := X ∩ closedBall p (ε / 2)
  let C := connectedComponentIn K (τ N, y)
  have hCK : C ⊆ K := connectedComponentIn_subset _ _
  have hattach {H : Set (T × Y)} (hc : IsPreconnected H) (hHK : H ⊆ K) {a : T × Y}
      (haH : a ∈ H) (haC : a ∈ C) : H ⊆ C := by
    change H ⊆ connectedComponentIn K (τ N, y)
    rw [connectedComponentIn_eq haC]
    exact hc.subset_connectedComponentIn haH hHK
  let arc (n : ℕ) := Prod.mk (τ n) '' A
  have harc (n : ℕ) : IsPreconnected (arc n) :=
    hAc.2.image _ (continuous_const.prodMk continuous_id).continuousOn
  have harcK (n : ℕ) (hn : N ≤ n) : arc n ⊆ K := by
    rintro _ ⟨v, hv, rfl⟩
    obtain ⟨i, hi⟩ := hthrough n v
    refine ⟨hsub n i hi, ?_⟩
    change max (dist (τ n) o) (dist v y) ≤ ε / 2
    have ht : dist (τ n) o < ε / 4 := (hN n hn).1
    have hv' : dist v y < ε / 4 := hAε hv
    exact max_le (by linarith) (by linarith)
  have hseams (n : ℕ) (hn : N ≤ n) : arc n ⊆ C := by
    induction n, hn using Nat.le_induction with
    | base =>
      have ha : (τ N, y) ∈ arc N := mem_image_of_mem _ hyA
      exact hattach (harc _) (harcK _ le_rfl) ha (mem_connectedComponentIn (harcK _ le_rfl ha))
    | succ n hn ih =>
      obtain ⟨i, hi⟩ := hthrough n y
      have hPK : P n i ⊆ K := by
        intro a ha
        refine ⟨hsub n i ha, ?_⟩
        have h₁ := (hN n hn).2 i a ha (τ n, y) hi
        have h₂ : dist (τ n, y) p < ε / 4 := by simpa [p] using (hN n hn).1
        change dist a p ≤ ε / 2
        linarith [dist_triangle a (τ n, y) p]
      have hPC := hattach (hconn n i) hPK hi (ih (mem_image_of_mem _ hyA))
      obtain ⟨v, hv⟩ := htouch n i
      have hvsmall := (hN n hn).2 i (τ (n + 1), v) hv (τ n, y) hi
      have hva : v ∈ A := hsA (show dist v y < s by
        have := (le_max_right _ _).trans_lt hvsmall
        change dist v y < r at this
        linarith)
      exact hattach (harc _) (harcK _ (Nat.le_succ_of_le hn)) (mem_image_of_mem _ hva) (hPC hv)
  let V : Set X := Subtype.val ⁻¹' closure C
  refine ⟨V, ?_, ?_, ?_⟩
  · apply Metric.mem_nhds_iff.mpr
    refine ⟨min δ r, lt_min hδ hr, ?_⟩
    rintro ⟨⟨t, v⟩, hvX⟩ hv
    change dist (t, v) p < min δ r at hv
    have ht : dist t o < δ := (le_max_left _ _).trans_lt (hv.trans_le (min_le_left _ _))
    have hvr : dist v y < r := (le_max_right _ _).trans_lt (hv.trans_le (min_le_right _ _))
    change (t, v) ∈ closure C
    rcases hδX (t, v) hvX ht with hzero | ⟨n, hn, i, hi⟩
    · change t = o at hzero
      subst t
      apply mem_closure_of_tendsto (hτ.prodMk_nhds (tendsto_const_nhds (x := v)))
      exact eventually_atTop.mpr ⟨N, fun n hn ↦ hseams n hn
        (mem_image_of_mem _ (hsA (show dist v y < s by linarith)))⟩
    · have hPK : P n i ⊆ K := by
        intro a ha
        refine ⟨hsub n i ha, ?_⟩
        change dist a p ≤ ε / 2
        have h₁ := (hN n hn).2 i a ha (t, v) hi
        have h₂ := hv.trans_le (min_le_right _ _)
        linarith [dist_triangle a (t, v) p]
      obtain ⟨b, hb⟩ := htouch n i
      have hba : b ∈ A := hsA (show dist b y < s by
        have h₁ := (le_max_right _ _).trans_lt ((hN n hn).2 i (τ (n + 1), b) hb (t, v) hi)
        change dist b v < r at h₁
        linarith [dist_triangle b v y])
      have hbC := hseams (n + 1) (Nat.le_succ_of_le hn) (mem_image_of_mem _ hba)
      exact subset_closure (hattach (hconn n i) hPK hb hbC hi)
  · apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
    rw [show Subtype.val '' V = X ∩ closure C from Subtype.image_preimage_coe X (closure C)]
    exact isPreconnected_connectedComponentIn.subset_closure
      (fun a ha ↦ ⟨(hCK ha).1, subset_closure ha⟩) inter_subset_right
  · intro a ha
    apply hεU
    have hc := closure_minimal (hCK.trans inter_subset_right) isClosed_closedBall ha
    change dist a.val p ≤ ε / 2 at hc
    change dist a.val p < ε
    linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1672
