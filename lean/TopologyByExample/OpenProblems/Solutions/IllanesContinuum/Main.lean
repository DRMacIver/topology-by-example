/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.IllanesContinuum.Claims
public import TopologyByExample.OpenProblems.Solutions.IllanesContinuum.Circle

/-!
# Illanes's continuum admits no continuous surjection onto its hyperspace of subcontinua

This file completes the proof that the continuum `X` of `Defs` is not mapped continuously onto
its hyperspace of subcontinua, following A. Illanes, *A continuum whose hyperspace of subcontinua
is not its continuous image*, Proc. Amer. Math. Soc. 135 (2007), no. 12, 4019–4022. The published
version was not read; the argument follows the author's preprint of the same title (dated
7 April 2005), whose numbering we use. Nothing here is claimed as new.

We work with a map `g : X → NonemptyCompacts X` that is continuous, connected-valued and takes
every connected value (`IsSurj`), and derive a contradiction.

* `exists_mem_SX_eq_Snc`: some point of the circle `S` is mapped to `S`. As in the preprint, arcs
  of `S` are limits of subcontinua of the first ray, so they are images of points, which lie on
  `S` by Claim 1 (`confine_seq`); the arcs converge to `S`.
* `Main.exists_q₀`, `Main.exists_w`: a point `q₀` with `{σ q₀}` not among the countably many
  values of `g` at `0` and at the peaks; for each `n`, a point `w n` of `S` mapped to `{σ q₀}`,
  obtained as a cluster point of preimages of points of the `n`-th ray converging to `σ q₀`,
  with a "peak" `ζ n` (`0` or some `z k`) from which those preimages accumulate
  (property `Main.Acc`, the input to Claim 2).
* `no_surjection`: the circle of angles minus the closed set of angles of points of `S` mapped
  to `S` contains an open arc around a cluster point of the `w n`; three of the `w n` lie in it,
  and two of them, `w n` and `w r`, have their peaks on the same side. Claim 2 (`claim2`) along
  the arc from each of them to a point near an endpoint of the arc gives a subset of `S` near
  `S` that is a limit of connected subsets of both rays `R_n` and `R_r`; the one-side lemma and
  `eq_univ_of_oneSide` force it to be `S` (`Main.eq_Snc_of_two_rays`), a contradiction.

The organisation by the property `Main.Acc`, the explicit pigeonhole on sides, and the final
step through the one-side condition (instead of the preprint's description of the limits of
subcontinua of a packman) are our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.IllanesContinuum

namespace Main

/-- A cluster point of a sequence in a closed set lies in the set. -/
theorem mem_of_mapClusterPt {α : Type*} [TopologicalSpace α] {s : Set α} (hs : IsClosed s)
    {u : ℕ → α} {a : α} (ha : MapClusterPt a atTop u) (hu : ∀ n, u n ∈ s) : a ∈ s := by
  have := (mapClusterPt_atTop_iff_forall_mem_closure.1 ha) 0
  exact hs.closure_subset_iff.2 (by rintro _ ⟨n, -, rfl⟩; exact hu n) this

/-- The map `σ` is injective. -/
theorem σ_injective : Function.Injective σ := fun a b h => by
  simpa using congrArg θX h

/-- A nonempty compact set inside the circle and containing it is the circle. -/
theorem eq_Snc_of_subset {K : NonemptyCompacts X} (h₁ : (K : Set X) ⊆ SX) (h₂ : SX ⊆ K) :
    K = Snc := NonemptyCompacts.ext (subset_antisymm h₁ h₂)

/-- The arcs `J j` of the circle, of angles `z 0 + [1/(j+3), 1 - 1/(j+3)]`. -/
def J (j : ℕ) : NonemptyCompacts X :=
  ⟨⟨arcX (z 0) (1 / ((j : ℝ) + 3)) (1 - 1 / ((j : ℝ) + 3)),
    (isCompact_Icc.image (continuous_const.add (AddCircle.continuous_mk' 1))).image
      continuous_σ⟩, by
    refine ⟨σ (z 0 + ((1 / ((j : ℝ) + 3) : ℝ) : Circ)), _, ⟨1 / ((j : ℝ) + 3), ⟨le_rfl, ?_⟩,
      rfl⟩, rfl⟩
    have : (0 : ℝ) ≤ j := Nat.cast_nonneg j
    rw [le_sub_iff_add_le, ← add_div, div_le_one (by positivity)]
    linarith⟩

/-- The underlying set of `J j`. -/
theorem coe_J (j : ℕ) :
    (J j : Set X) = arcX (z 0) (1 / ((j : ℝ) + 3)) (1 - 1 / ((j : ℝ) + 3)) := rfl

/-- The endpoints of the arcs `J j` lie in `(0, 1)`, in order. -/
theorem J_bounds (j : ℕ) : 0 < 1 / ((j : ℝ) + 3) ∧ 1 / ((j : ℝ) + 3) ≤ 1 - 1 / ((j : ℝ) + 3) ∧
    1 - 1 / ((j : ℝ) + 3) < 1 := by
  have : (0 : ℝ) ≤ j := Nat.cast_nonneg j
  refine ⟨by positivity, ?_, by have : 0 < 1 / ((j : ℝ) + 3) := by positivity
                                linarith⟩
  rw [le_sub_iff_add_le, ← add_div, div_le_one (by positivity)]
  linarith

/-- Arcs of the circle lie in the circle. -/
theorem arcX_subset_SX (c : Circ) (y₁ y₂ : ℝ) : arcX c y₁ y₂ ⊆ SX := by
  rintro _ ⟨θ, -, rfl⟩; exact ⟨θ, rfl⟩

/-- Each arc `J j` is the image of a point of the circle. -/
theorem exists_mem_SX_eq_J {g : X → NonemptyCompacts X} (hG : IsSurj g) (j : ℕ) :
    ∃ p ∈ SX, g p = J j := by
  obtain ⟨hy0, hy12, hy2⟩ := J_bounds j
  have hL : ∀ k : ℕ, ∃ L : NonemptyCompacts X, IsConnected (L : Set X) ∧ (L : Set X) ⊆ RX 0 ∧
      dist L (J j) ≤ 1 / ((k : ℝ) + 1) := by
    intro k
    obtain ⟨L, hLc, hLconn, hLR, h1, h2⟩ := approx 0 hy0.le hy12 (by linarith)
      (ε := 1 / ((k : ℝ) + 1)) (by positivity)
    exact ⟨⟨⟨L, hLc⟩, hLconn.nonempty⟩, hLconn, hLR,
      dist_le_of_subset_thickening (by positivity) h1 h2⟩
  choose L hLconn hLR hLd using hL
  have hT : Tendsto L atTop (𝓝 (J j)) := by
    rw [tendsto_iff_dist_tendsto_zero]
    exact squeeze_zero (fun _ => dist_nonneg) hLd tendsto_one_div_add_atTop_nhds_zero_nat
  choose p hp using fun k => hG.surj (L k) (hLconn k)
  obtain ⟨p₀, hcl, hp₀⟩ := exists_mapClusterPt_of_tendsto hG.cont hT hp
  have hc : σ (z 0) ∉ (g p₀ : Set X) := by
    rw [hp₀, coe_J]
    rintro ⟨θ, ⟨t, ht, rfl⟩, h⟩
    exact add_coe_ne_of_mem hy0 hy2 ht (σ_injective h)
  refine ⟨p₀, (confine_seq hG (p := p) (fun m h => ?_) hcl ?_ ⟨z 0, rfl⟩ hc).1, hp₀⟩
  · obtain ⟨x, hx⟩ := (L m).nonempty
    rw [hp m] at h
    exact Set.disjoint_left.1 (disjoint_RX_SX 0) (hLR m hx) (h hx)
  · rw [hp₀, coe_J]; exact arcX_subset_SX _ _ _

/-- The arcs `J j` converge to the circle. -/
theorem tendsto_J : Tendsto J atTop (𝓝 Snc) := by
  rw [tendsto_iff_dist_tendsto_zero]
  have hb : ∀ j : ℕ, dist (J j) Snc ≤ 2 / ((j : ℝ) + 3) := by
    intro j
    obtain ⟨hy0, hy12, hy2⟩ := J_bounds j
    have hpos : (0 : ℝ) < 2 / ((j : ℝ) + 3) := by positivity
    refine dist_le_of_subset_thickening hpos.le ?_ ?_
    · rw [coe_Snc, coe_J]
      exact (arcX_subset_SX _ _ _).trans (self_subset_thickening hpos _)
    · rintro _ ⟨θ, rfl⟩
      obtain ⟨t, ht, hd⟩ := exists_near_arc (z 0) θ hy0.le hy12 (by linarith)
      refine mem_thickening_iff.2 ⟨σ (z 0 + (t : Circ)), ⟨_, ⟨t, ht, rfl⟩, rfl⟩, ?_⟩
      rw [dist_σ]
      refine hd.trans_lt ?_
      rw [max_lt_iff]
      have : 1 / ((j : ℝ) + 3) < 2 / ((j : ℝ) + 3) :=
        div_lt_div_of_pos_right (by norm_num) (by positivity)
      constructor <;> linarith
  refine squeeze_zero (fun _ => dist_nonneg) hb ?_
  have : Tendsto (fun j : ℕ => 2 * (1 / ((j : ℝ) + 3))) atTop (𝓝 (2 * 0)) := by
    refine (tendsto_one_div_add_atTop_nhds_zero_nat.comp (tendsto_add_atTop_nat 2)).const_mul 2
      |>.congr fun j => ?_
    simp only [Function.comp, Nat.cast_add]; norm_num; ring
  simpa [div_eq_mul_inv] using this

end Main

open Main

/-- Some point of the circle is mapped to the circle. -/
theorem exists_mem_SX_eq_Snc {g : X → NonemptyCompacts X} (hG : IsSurj g) :
    ∃ p ∈ SX, g p = Snc := by
  choose p hpS hp using exists_mem_SX_eq_J hG
  obtain ⟨p₀, hcl, hp₀⟩ := exists_mapClusterPt_of_tendsto hG.cont tendsto_J hp
  exact ⟨p₀, mem_of_mapClusterPt isClosed_SX hcl hpS, hp₀⟩


namespace Main

variable {g : X → NonemptyCompacts X}

/-- The point of the circle opposite `θ` is not `σ θ`. -/
theorem σ_add_half_ne (θ : Circ) : σ (θ + ((1 / 2 : ℝ) : Circ)) ≠ σ θ := by
  intro h
  have h1 := congrArg θX h
  simp only [θX_σ, add_eq_left] at h1
  have := congrArg (‖·‖) h1
  simp only [norm_zero] at this
  rw [(AddCircle.norm_coe_eq_abs_iff (1 : ℝ) one_ne_zero).2 (by norm_num)] at this
  norm_num at this

/-- A point `q₀` of the circle such that `{σ q₀}` is neither `g (σ 0)` nor any `g (σ (z k))`. -/
theorem exists_q₀ (g : X → NonemptyCompacts X) :
    ∃ q₀ : Circ, (g (σ 0) : Set X) ≠ {σ q₀} ∧ ∀ k, (g (σ (z k)) : Set X) ≠ {σ q₀} := by
  set G : Option ℕ → Set X := fun o => (g (σ (o.elim 0 z)) : Set X)
  have hsub : ∀ o, {q : Circ | G o = {σ q}}.Subsingleton := fun o a ha b hb =>
    σ_injective (Set.singleton_eq_singleton_iff.1 ((show G o = _ from ha).symm.trans hb))
  have hc : (⋃ o, {q : Circ | G o = {σ q}}).Countable :=
    countable_iUnion fun o => (hsub o).countable
  have hnc : ¬ (univ : Set Circ).Countable := by
    intro h
    have : Countable Circ := countable_univ_iff.1 h
    have : Countable (Ico (0 : ℝ) (0 + 1)) := (AddCircle.equivIco 1 0).symm.injective.countable
    have h1 := Cardinal.mk_le_aleph0_iff.2 this
    rw [Cardinal.mk_Ico_real (by norm_num)] at h1
    exact absurd h1 (not_le.2 Cardinal.aleph0_lt_continuum)
  by_contra h
  push Not at h
  refine hnc (hc.mono fun q _ => ?_)
  by_cases h0 : (g (σ 0) : Set X) = {σ q}
  · exact mem_iUnion.2 ⟨none, h0⟩
  · obtain ⟨k, hk⟩ := h q h0
    exact mem_iUnion.2 ⟨some k, hk⟩

/-- Property (Acc) of a point `w` and a "peak" `ζ`, for the ray `R_n`: for every closed set `A`
of angles missing `ζ`, points of rays `R_N` with `z N` uniformly away from `A`, arbitrarily close
to `w`, are mapped into `R_n`. -/
def Acc (g : X → NonemptyCompacts X) (n : ℕ) (w : X) (ζ : Circ) : Prop :=
  ∀ A : Set Circ, IsClosed A → ζ ∉ A → ∃ μ > 0, ∀ η > 0, ∃ N₀ : ℕ, ∃ p ∈ RX N₀,
    (∀ a ∈ A, μ ≤ ‖a - z N₀‖) ∧ dist p w < η ∧ (g p : Set X) ⊆ RX n

/-- Step 4 of the argument: for each `n`, a point `w` of the circle mapped to `{σ q₀}`, with a
peak `ζ ∈ {0} ∪ range z` for which property (Acc) holds. -/
theorem exists_w (hG : IsSurj g) (q₀ : Circ) (n : ℕ) :
    ∃ w ∈ SX, (g w : Set X) = {σ q₀} ∧ ∃ ζ : Circ, (ζ = 0 ∨ ∃ k, ζ = z k) ∧ Acc g n w ζ := by
  obtain ⟨y, hy0, hy1, hy⟩ := exists_chart (z n) q₀
  set q : ℕ → X := fun m => PX n (2 * (m : ℝ) + y) with hqdef
  have hq : Tendsto q atTop (𝓝 (σ q₀)) := by
    rw [tendsto_iff_dist_tendsto_zero]
    refine squeeze_zero (fun _ => dist_nonneg) (fun m => ?_)
      tendsto_one_div_add_atTop_nhds_zero_nat
    have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg m
    have hs : 0 ≤ 2 * (m : ℝ) + y := by positivity
    rw [hqdef, dist_PX_σ n hs]
    have : tri (2 * (m : ℝ) + y) = y := by simpa using tri_even (m : ℤ) hy0 hy1.le
    rw [this, hy, sub_self, norm_zero, max_eq_right (hgt_pos n hs).le]
    refine (hgt_le n hs).trans ?_
    exact one_div_le_one_div_of_le (by positivity) (by linarith)
  have hT : Tendsto (fun m => ({q m} : NonemptyCompacts X)) atTop
      (𝓝 ({σ q₀} : NonemptyCompacts X)) :=
    (NonemptyCompacts.isometry_singleton.continuous.tendsto _).comp hq
  choose p hp using fun m => hG.surj ({q m} : NonemptyCompacts X)
    (by simpa using isConnected_singleton)
  obtain ⟨w, hcl, hw⟩ := exists_mapClusterPt_of_tendsto hG.cont hT hp
  have hqR : ∀ m, q m ∈ RX n := fun m =>
    ⟨_, by simp only [mem_Ici]; positivity, rfl⟩
  have hgR : ∀ m, (g (p m) : Set X) ⊆ RX n := fun m => by
    rw [hp m]; simpa using hqR m
  have hpS : ∀ m, ¬ (g (p m) : Set X) ⊆ SX := fun m h => by
    rw [hp m] at h
    exact Set.disjoint_left.1 (disjoint_RX_SX n) (hqR m) (h (by simp))
  have hgw : (g w : Set X) = {σ q₀} := by rw [hw]; simp
  have hc : σ (q₀ + ((1 / 2 : ℝ) : Circ)) ∉ (g w : Set X) := by
    rw [hgw]; exact σ_add_half_ne q₀
  obtain ⟨hwS, δ, hδ, hδ'⟩ :=
    confine_seq hG hpS hcl (by rw [hgw]; simp [SX]) ⟨_, rfl⟩ hc
  refine ⟨w, hwS, hgw, ?_⟩
  set F : Filter ℕ := atTop ⊓ comap p (𝓝 w) with hF
  have hFne : F.NeBot := by
    have : (map p F).NeBot := by
      rw [hF, Filter.push_pull, inf_comm]; exact hcl
    exact this.of_map
  have hdist : ∀ ε > 0, ∀ᶠ m in F, dist (p m) w < ε := fun ε hε =>
    (tendsto_comap.mono_left inf_le_right).eventually (ball_mem_nhds w hε)
  by_cases hk : ∃ k, ∃ᶠ m in F, p m ∈ RX k
  · obtain ⟨k, hk⟩ := hk
    refine ⟨z k, Or.inr ⟨k, rfl⟩, fun A hA hzA => ?_⟩
    obtain ⟨μ, hμ, hball⟩ := Metric.isOpen_iff.1 hA.isOpen_compl (z k) hzA
    refine ⟨μ, hμ, fun η hη => ?_⟩
    obtain ⟨m, hm1, hm2⟩ := (hk.and_eventually (hdist η hη)).exists
    refine ⟨k, p m, hm1, fun a ha => ?_, hm2, hgR m⟩
    by_contra h
    push Not at h
    exact hball (mem_ball.2 (by rwa [dist_eq_norm])) ha
  · push Not at hk
    refine ⟨0, Or.inl rfl, fun A hA h0A => ?_⟩
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hA.isOpen_compl 0 h0A
    obtain ⟨N₁, hN₁⟩ := eventually_atTop.1
      (tendsto_z.eventually (ball_mem_nhds (0 : Circ) (half_pos hε)))
    refine ⟨ε / 2, half_pos hε, fun η hη => ?_⟩
    have hev : ∀ᶠ m in F, (∀ k ∈ Finset.range N₁, p m ∉ RX k) ∧ dist (p m) w < min η δ :=
      ((Filter.eventually_all_finset _).2 fun k _ => hk k).and
        (hdist _ (lt_min hη hδ))
    obtain ⟨m, hm1, hm2⟩ := hev.exists
    rcases mem_SX_or_RX (p m) with hS | ⟨N₀, hN₀⟩
    · exact absurd (hδ' m hS) (not_le.2 (hm2.trans_le (min_le_right _ _)))
    have hN : N₁ ≤ N₀ := by
      by_contra h
      exact hm1 N₀ (Finset.mem_range.2 (not_le.1 h)) hN₀
    refine ⟨N₀, p m, hN₀, fun a ha => ?_, hm2.trans_le (min_le_left _ _), hgR m⟩
    have h1 : ε ≤ ‖a‖ := by
      by_contra h
      exact hball (mem_ball.2 (by rw [dist_zero_right]; exact not_le.1 h)) ha
    have h2 : ‖z N₀‖ < ε / 2 := by simpa using hN₁ N₀ hN
    have := norm_sub_norm_le a (z N₀)
    linarith


/-- Step 8 of the argument: a closed subset of the circle that is a limit of connected subsets
of two distinct rays `R_n`, `R_r`, and is within a third of `‖z n - z r‖` of the circle, is the
circle. -/
theorem eq_Snc_of_two_rays {x₀ : X} {n r : ℕ} (hnr : n ≠ r) (h₁ : (g x₀ : Set X) ⊆ SX)
    (hn : ∀ ε > 0, ∃ L : Set X, IsConnected L ∧ L ⊆ RX n ∧ L ⊆ thickening ε (g x₀ : Set X) ∧
      (g x₀ : Set X) ⊆ thickening ε L)
    (hr : ∀ ε > 0, ∃ L : Set X, IsConnected L ∧ L ⊆ RX r ∧ L ⊆ thickening ε (g x₀ : Set X) ∧
      (g x₀ : Set X) ⊆ thickening ε L)
    (hd : dist (g x₀) Snc < ‖z n - z r‖ / 3) : g x₀ = Snc := by
  have hA : IsClosed (g x₀ : Set X) := (g x₀).isCompact.isClosed
  have huniv : θX '' (g x₀ : Set X) = univ := by
    refine eq_univ_of_oneSide (z_injective.ne hnr) (oneSide n hA h₁ hn) (oneSide r hA h₁ hr)
      fun x => ?_
    have := subset_thickening_of_dist_lt (by rwa [dist_comm] : dist Snc (g x₀) < _)
      (show σ x ∈ (Snc : Set X) from ⟨x, rfl⟩)
    obtain ⟨y, hy, hxy⟩ := mem_thickening_iff.1 this
    exact ⟨θX y, ⟨y, hy, rfl⟩, (norm_sub_θX_le_dist x y).trans_lt hxy⟩
  refine eq_Snc_of_subset h₁ ?_
  rintro _ ⟨θ, rfl⟩
  obtain ⟨y, hy, hyθ⟩ : θ ∈ θX '' (g x₀ : Set X) := huniv ▸ mem_univ θ
  rw [← hyθ, σ_θX (h₁ hy)]
  exact hy

/-- The arc `κ + [a, t]` is closed. -/
theorem isClosed_arc (κ : Circ) (a t : ℝ) :
    IsClosed ((fun u : ℝ => κ + (u : Circ)) '' Icc a t) :=
  (isCompact_Icc.image (continuous_const.add (AddCircle.continuous_mk' 1))).isClosed

/-- Claim 2 applied on the left of `t`: along `σ (κ + u)`, `u ∈ [a, t]`. -/
theorem claim2_left (hG : IsSurj g) (n : ℕ) {κ ζ : Circ} {α β a t : ℝ} (hαa : α < a)
    (hat : a ≤ t) (htβ : t < β) (hne : ∀ u ∈ Ioo α β, g (σ (κ + (u : Circ))) ≠ Snc)
    (hb : (g (σ (κ + (t : Circ))) : Set X) ⊆ SX) (hacc : Acc g n (σ (κ + (t : Circ))) ζ)
    (hside : ∀ u ∈ Ioc α t, κ + (u : Circ) ≠ ζ) :
    (g (σ (κ + (a : Circ))) : Set X) ⊆ SX ∧
      ∀ ε > 0, ∃ L : Set X, IsConnected L ∧ L ⊆ RX n ∧
        L ⊆ thickening ε (g (σ (κ + (a : Circ))) : Set X) ∧
        (g (σ (κ + (a : Circ))) : Set X) ⊆ thickening ε L := by
  have hζA : ζ ∉ (fun u : ℝ => κ + (u : Circ)) '' Icc a t := by
    rintro ⟨u, hu, hu'⟩
    exact hside u ⟨by linarith [hu.1], hu.2⟩ hu'
  obtain ⟨μ, hμ, hacc'⟩ := hacc _ (isClosed_arc κ a t) hζA
  have h := claim2 hG n κ (e := 1) hat
    (fun u hu => by rw [one_mul]; exact hne u ⟨by linarith [hu.1], by linarith [hu.2]⟩)
    (by rw [one_mul]; exact hb) ⟨μ, hμ, fun η hη => ?_⟩
  · simpa only [one_mul] using h
  · obtain ⟨N₀, p, hp, hμ', hd, hgp⟩ := hacc' η hη
    exact ⟨N₀, p, hp, fun u hu => by rw [one_mul]; exact hμ' _ ⟨u, hu, rfl⟩,
      by rw [one_mul]; exact hd, hgp⟩

/-- Claim 2 applied on the right of `t`: along `σ (κ + u)`, `u ∈ [t, a]`, traversed backwards. -/
theorem claim2_right (hG : IsSurj g) (n : ℕ) {κ ζ : Circ} {α β a t : ℝ} (hαt : α < t)
    (hta : t ≤ a) (haβ : a < β) (hne : ∀ u ∈ Ioo α β, g (σ (κ + (u : Circ))) ≠ Snc)
    (hb : (g (σ (κ + (t : Circ))) : Set X) ⊆ SX) (hacc : Acc g n (σ (κ + (t : Circ))) ζ)
    (hside : ∀ u ∈ Ico t β, κ + (u : Circ) ≠ ζ) :
    (g (σ (κ + (a : Circ))) : Set X) ⊆ SX ∧
      ∀ ε > 0, ∃ L : Set X, IsConnected L ∧ L ⊆ RX n ∧
        L ⊆ thickening ε (g (σ (κ + (a : Circ))) : Set X) ∧
        (g (σ (κ + (a : Circ))) : Set X) ⊆ thickening ε L := by
  have hζA : ζ ∉ (fun u : ℝ => κ + (u : Circ)) '' Icc t a := by
    rintro ⟨u, hu, hu'⟩
    exact hside u ⟨hu.1, by linarith [hu.2]⟩ hu'
  obtain ⟨μ, hμ, hacc'⟩ := hacc _ (isClosed_arc κ t a) hζA
  have h := claim2 hG n κ (e := -1) (a := -a) (b := -t) (by linarith)
    (fun u hu => by
      rw [neg_one_mul]; exact hne (-u) ⟨by linarith [hu.2], by linarith [hu.1]⟩)
    (by rw [neg_one_mul, neg_neg]; exact hb) ⟨μ, hμ, fun η hη => ?_⟩
  · simpa only [neg_one_mul, neg_neg] using h
  · obtain ⟨N₀, p, hp, hμ', hd, hgp⟩ := hacc' η hη
    exact ⟨N₀, p, hp, fun u hu => by
      rw [neg_one_mul]; exact hμ' _ ⟨-u, ⟨by linarith [hu.2], by linarith [hu.1]⟩, rfl⟩,
      by rw [neg_one_mul, neg_neg]; exact hd, hgp⟩

/-- Near a parameter where `u ↦ g (σ (κ + u))` takes the value `S`, it stays close to `S`. -/
theorem exists_near_Snc (hG : IsSurj g) {κ : Circ} {α : ℝ}
    (hα : g (σ (κ + (α : Circ))) = Snc) {ε : ℝ} (hε : 0 < ε) :
    ∃ ρ > 0, ∀ u : ℝ, |u - α| < ρ → dist (g (σ (κ + (u : Circ)))) Snc < ε := by
  have hc : Continuous fun u : ℝ => g (σ (κ + (u : Circ))) :=
    hG.cont.comp (continuous_σ.comp (continuous_const.add (AddCircle.continuous_mk' 1)))
  obtain ⟨ρ, hρ, h⟩ := Metric.continuous_iff.1 hc α ε hε
  exact ⟨ρ, hρ, fun u hu => by
    have := h u (by rwa [Real.dist_eq]); rwa [hα] at this⟩

/-- Pigeonhole: of three indices, each on one of two sides, two share a side. -/
theorem pigeon {γ : Type*} {P Q : γ → Prop} {x₁ x₂ x₃ : γ} (h₁ : P x₁ ∨ Q x₁)
    (h₂ : P x₂ ∨ Q x₂) (h₃ : P x₃ ∨ Q x₃) :
    ((P x₁ ∧ P x₂) ∨ (Q x₁ ∧ Q x₂)) ∨ ((P x₁ ∧ P x₃) ∨ (Q x₁ ∧ Q x₃)) ∨
      ((P x₂ ∧ P x₃) ∨ (Q x₂ ∧ Q x₃)) := by
  rcases h₁ with h₁ | h₁ <;> rcases h₂ with h₂ | h₂ <;> rcases h₃ with h₃ | h₃ <;> tauto

end Main

/-- No map from `X` to its nonempty compact subsets is continuous, connected-valued and onto the
connected ones. -/
theorem no_surjection : ¬ ∃ g : X → NonemptyCompacts X, IsSurj g := by
  rintro ⟨g, hG⟩
  obtain ⟨q₀, hq0, hqz⟩ := exists_q₀ g
  choose w hwS hw ζ hζ hacc using exists_w hG q₀
  have hwζ : ∀ n, θX (w n) ≠ ζ n := by
    intro n h
    have hwn : w n = σ (ζ n) := by rw [← h, σ_θX (hwS n)]
    rcases hζ n with h0 | ⟨k, hk⟩
    · exact hq0 (by rw [← hw n, hwn, h0])
    · exact hqz k (by rw [← hw n, hwn, hk])
  set K' : Set Circ := θX '' ({x | g x = Snc} ∩ SX) with hK'def
  have hK'c : IsClosed K' :=
    (((isClosed_eq hG.cont continuous_const).inter isClosed_SX).isCompact.image
      continuous_θX).isClosed
  have hK'ne : K'.Nonempty := by
    obtain ⟨p, hpS, hp⟩ := exists_mem_SX_eq_Snc hG
    exact ⟨θX p, p, ⟨hp, hpS⟩, rfl⟩
  have hK' : ∀ θ, θ ∉ K' → g (σ θ) ≠ Snc := fun θ hθ h => hθ ⟨σ θ, ⟨h, θ, rfl⟩, rfl⟩
  have hK'S : ∀ θ, θ ∈ K' → g (σ θ) = Snc := by
    rintro θ ⟨x, ⟨hx, hxS⟩, rfl⟩
    rw [σ_θX hxS]; exact hx
  obtain ⟨w₀, -, hw₀⟩ := isCompact_univ.exists_mapClusterPt (f := atTop) (u := w) (by simp)
  have hw₀S : w₀ ∈ SX := mem_of_mapClusterPt isClosed_SX hw₀ hwS
  have hgw₀ : (g w₀ : Set X) = {σ q₀} := by
    have : g w₀ = g (w 0) := mem_of_mapClusterPt (isClosed_eq hG.cont continuous_const) hw₀
      (fun n => NonemptyCompacts.ext ((hw n).trans (hw 0).symm))
    rw [this, hw 0]
  have hθw₀ : θX w₀ ∉ K' := by
    intro h
    have h1 := hK'S _ h
    rw [σ_θX hw₀S] at h1
    have h2 : σ (q₀ + ((1 / 2 : ℝ) : Circ)) ∈ (g w₀ : Set X) := by rw [h1]; exact ⟨_, rfl⟩
    rw [hgw₀] at h2
    exact σ_add_half_ne q₀ h2
  obtain ⟨κ, -, α, u₀, β, hα0, hαu, huβ, hβ1, hKα, hKβ, hκu, harc⟩ :=
    exists_arc hK'c hK'ne hθw₀
  have hne : ∀ u ∈ Ioo α β, g (σ (κ + (u : Circ))) ≠ Snc := fun u hu => hK' _ (harc u hu)
  have hfreq : ∃ᶠ n in atTop, ∃ t ∈ Ioo α β, κ + (t : Circ) = θX (w n) := by
    refine (mapClusterPt_iff_frequently.1 hw₀ _
      (ball_mem_nhds w₀ (lt_min (sub_pos.2 hαu) (sub_pos.2 huβ)))).mono fun n hn => ?_
    refine exists_mem_arc_of_norm_lt κ (u₀ := u₀) _ ?_
    rw [hκu, norm_sub_rev]
    refine (norm_sub_θX_le_dist _ _).trans_lt ?_
    rw [σ_θX hw₀S, dist_comm]
    exact hn
  -- the key: two distinct indices on the same side give a contradiction
  have key : ∀ n r : ℕ, ∀ tn tr : ℝ, n ≠ r → tn ∈ Ioo α β → κ + (tn : Circ) = θX (w n) →
      tr ∈ Ioo α β → κ + (tr : Circ) = θX (w r) →
      ((∀ u ∈ Ioc α tn, κ + (u : Circ) ≠ ζ n) ∧ (∀ u ∈ Ioc α tr, κ + (u : Circ) ≠ ζ r)) ∨
      ((∀ u ∈ Ico tn β, κ + (u : Circ) ≠ ζ n) ∧ (∀ u ∈ Ico tr β, κ + (u : Circ) ≠ ζ r)) →
      False := by
    intro n r tn tr hnr htn htn' htr htr' hside
    have hδ : 0 < ‖z n - z r‖ := norm_pos_iff.2 (sub_ne_zero.2 (z_injective.ne hnr))
    have hσn : σ (κ + (tn : Circ)) = w n := by rw [htn', σ_θX (hwS n)]
    have hσr : σ (κ + (tr : Circ)) = w r := by rw [htr', σ_θX (hwS r)]
    have hbn : (g (σ (κ + (tn : Circ))) : Set X) ⊆ SX := by
      rw [hσn, hw n]; simp [SX]
    have hbr : (g (σ (κ + (tr : Circ))) : Set X) ⊆ SX := by
      rw [hσr, hw r]; simp [SX]
    have han : Acc g n (σ (κ + (tn : Circ))) (ζ n) := by rw [hσn]; exact hacc n
    have har : Acc g r (σ (κ + (tr : Circ))) (ζ r) := by rw [hσr]; exact hacc r
    rcases hside with ⟨hsn, hsr⟩ | ⟨hsn, hsr⟩
    · obtain ⟨ρ, hρ, hρ'⟩ := exists_near_Snc hG (hK'S _ hKα) (by positivity : 0 < ‖z n - z r‖ / 3)
      set m := min tn tr
      have hαm : α < m := lt_min htn.1 htr.1
      set a := α + min (ρ / 2) (m - α)
      have hαa : α < a := by have := lt_min (half_pos hρ) (sub_pos.2 hαm); linarith
      have ham : a ≤ m := by have := min_le_right (ρ / 2) (m - α); linarith
      have haρ : |a - α| < ρ := by
        rw [abs_of_pos (by linarith)]
        have := min_le_left (ρ / 2) (m - α); linarith
      have h1 := claim2_left hG n hαa (ham.trans (min_le_left _ _)) htn.2 hne hbn han hsn
      have h2 := claim2_left hG r hαa (ham.trans (min_le_right _ _)) htr.2 hne hbr har hsr
      exact hne a ⟨hαa, by linarith [htn.2, min_le_left tn tr]⟩
        (eq_Snc_of_two_rays hnr h1.1 h1.2 h2.2 (hρ' a haρ))
    · obtain ⟨ρ, hρ, hρ'⟩ := exists_near_Snc hG (hK'S _ hKβ) (by positivity : 0 < ‖z n - z r‖ / 3)
      set m := max tn tr
      have hmβ : m < β := max_lt htn.2 htr.2
      set a := β - min (ρ / 2) (β - m)
      have haβ : a < β := by have := lt_min (half_pos hρ) (sub_pos.2 hmβ); linarith
      have hma : m ≤ a := by have := min_le_right (ρ / 2) (β - m); linarith
      have haρ : |a - β| < ρ := by
        rw [abs_of_neg (by linarith)]
        have := min_le_left (ρ / 2) (β - m); linarith
      have h1 := claim2_right hG n htn.1 ((le_max_left _ _).trans hma) haβ hne hbn han hsn
      have h2 := claim2_right hG r htr.1 ((le_max_right _ _).trans hma) haβ hne hbr har hsr
      exact hne a ⟨by linarith [htn.1, le_max_left tn tr], haβ⟩
        (eq_Snc_of_two_rays hnr h1.1 h1.2 h2.2 (hρ' a haρ))
  -- three distinct indices
  have hside : ∀ n t, t ∈ Ioo α β → κ + (t : Circ) = θX (w n) →
      (∀ u ∈ Ioc α t, κ + (u : Circ) ≠ ζ n) ∨ (∀ u ∈ Ico t β, κ + (u : Circ) ≠ ζ n) :=
    fun n t ht ht' => side_of_ne (by linarith) ht (by rw [ht']; exact hwζ n)
  obtain ⟨n₁, -, t₁, ht₁, ht₁'⟩ := frequently_atTop.1 hfreq 0
  obtain ⟨n₂, h₂, t₂, ht₂, ht₂'⟩ := frequently_atTop.1 hfreq (n₁ + 1)
  obtain ⟨n₃, h₃, t₃, ht₃, ht₃'⟩ := frequently_atTop.1 hfreq (n₂ + 1)
  rcases pigeon (P := fun x : ℕ × ℝ => ∀ u ∈ Ioc α x.2, κ + (u : Circ) ≠ ζ x.1)
    (Q := fun x : ℕ × ℝ => ∀ u ∈ Ico x.2 β, κ + (u : Circ) ≠ ζ x.1)
    (x₁ := (n₁, t₁)) (x₂ := (n₂, t₂)) (x₃ := (n₃, t₃)) (hside n₁ t₁ ht₁ ht₁')
    (hside n₂ t₂ ht₂ ht₂') (hside n₃ t₃ ht₃ ht₃') with h | h | h
  · exact key n₁ n₂ t₁ t₂ (by omega) ht₁ ht₁' ht₂ ht₂' h
  · exact key n₁ n₃ t₁ t₃ (by omega) ht₁ ht₁' ht₃ ht₃' h
  · exact key n₂ n₃ t₂ t₃ (by omega) ht₂ ht₂' ht₃ ht₃' h

end TopologyByExample.OpenProblems.Solutions.IllanesContinuum
