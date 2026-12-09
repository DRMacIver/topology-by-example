/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.IllanesContinuum.Packman
public import TopologyByExample.OpenProblems.Solutions.IllanesContinuum.Hyper

/-!
# Illanes's continuum: Claims 1 and 2 of the preprint

This file proves the two claims about a would-be map `g : X → NonemptyCompacts X` (continuous,
connected-valued, onto the connected sets) that drive the argument of A. Illanes, *A continuum
whose hyperspace of subcontinua is not its continuous image*, Proc. Amer. Math. Soc. 135 (2007),
no. 12, 4019–4022. The published version was not read; the argument follows the author's 2005
preprint of the same title, whose numbering of the claims we keep.

* `confine` (Claim 1, in a general form): if `g p₀` is a subset of the circle missing some point
  `c` of it, then `g` maps every small continuum through `p₀` into the circle. The union of the
  images is a continuum close to `g p₀`, hence missing `c`, and meeting the circle, so it lies in
  the circle by the terminal property of the circle. The preprint uses a peak `z_n` for `c`; any
  missing point works.
* `confine_seq`: the two consequences of Claim 1 used in the preprint, for a cluster point of a
  sequence whose images are not inside the circle.
* `claim2` (Claim 2): along an arc of the circle none of whose points is mapped onto the circle,
  the images first stay in the circle (the preprint appeals here to the proof of a theorem in
  Nadler's book; we argue directly with a chain of unions and the terminal property), and then the
  image of the far endpoint is approximated by connected subsets of a ray, obtained by lifting the
  arc to a nearby ray (the preprint uses a retraction onto the circle at this point; we compare
  Hausdorff distances instead).

The statements and proofs are not claimed as new; the general form of Claim 1 and the direct
arguments in Claim 2 are our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.IllanesContinuum

/-- The hypotheses on a would-be surjection, transported to `NonemptyCompacts X`: `g` is
continuous, its values are connected, and it takes every connected value. -/
structure IsSurj (g : X → NonemptyCompacts X) : Prop where
  cont : Continuous g
  conn : ∀ x, IsConnected (g x : Set X)
  surj : ∀ L : NonemptyCompacts X, IsConnected (L : Set X) → ∃ x, g x = L

variable {g : X → NonemptyCompacts X}

/-- Claim 1 of the preprint, in a general form ("confinement"): if `g p₀` lies in the circle and
misses some point of it, then `g` maps every small continuum through `p₀` into the circle. -/
theorem confine (hG : IsSurj g) {p₀ : X} (h₁ : (g p₀ : Set X) ⊆ SX) {c : X} (hc : c ∈ SX)
    (hc' : c ∉ (g p₀ : Set X)) :
    ∃ δ > 0, ∀ B : Set X, IsCompact B → IsConnected B → p₀ ∈ B → B ⊆ ball p₀ δ →
      ∀ p ∈ B, (g p : Set X) ⊆ SX := by
  have hρ : 0 < infDist c (g p₀ : Set X) :=
    ((g p₀).isCompact.isClosed.notMem_iff_infDist_pos (g p₀).nonempty).1 hc'
  obtain ⟨δ, hδ, hδ'⟩ := Metric.continuous_iff.1 hG.cont p₀ _ hρ
  refine ⟨δ, hδ, fun B hB hBc hp₀ hBδ => ?_⟩
  set C : Set X := ⋃ p ∈ B, (g p : Set X)
  have hCc : IsCompact C := isCompact_biUnion_nc hB hG.cont.continuousOn
  have hCconn : IsConnected C :=
    isConnected_biUnion_nc hBc hG.cont.continuousOn fun p _ => hG.conn p
  have hcC : c ∉ C := by
    intro hcC
    obtain ⟨p, hp, hcp⟩ := mem_iUnion₂.1 hcC
    have hd := hδ' p (hBδ hp)
    have := (mem_thickening_iff_infDist_lt (g p₀).nonempty).1
      (subset_thickening_of_dist_lt hd hcp)
    exact lt_irrefl _ this
  have hCS : C ⊆ SX := by
    by_contra hCS
    obtain ⟨x, hx⟩ := (g p₀).nonempty
    exact hcC (terminal hCc.isClosed hCconn ⟨x, mem_biUnion hp₀ hx, h₁ hx⟩ hCS hc)
  exact fun p hp => (subset_biUnion_of_mem (u := fun p => (g p : Set X)) hp).trans hCS

/-- The two consequences of Claim 1 drawn in the preprint: a cluster point of points whose
images are not inside the circle, at which the image is a proper subset of the circle, lies on
the circle, and the points of the sequence on the circle stay away from it. -/
theorem confine_seq (hG : IsSurj g) {p : ℕ → X} (hp : ∀ m, ¬ (g (p m) : Set X) ⊆ SX) {p₀ : X}
    (hcl : MapClusterPt p₀ atTop p) (h₁ : (g p₀ : Set X) ⊆ SX) {c : X} (hc : c ∈ SX)
    (hc' : c ∉ (g p₀ : Set X)) :
    p₀ ∈ SX ∧ ∃ δ > 0, ∀ m, p m ∈ SX → δ ≤ dist (p m) p₀ := by
  obtain ⟨δ, hδ, hconf⟩ := confine hG h₁ hc hc'
  have hp₀ : p₀ ∈ SX := by
    by_contra hp₀
    obtain ⟨δ', hδ', hB⟩ := local_arc_ray hp₀ hδ
    obtain ⟨m, hm⟩ := (mapClusterPt_iff_frequently.1 hcl _ (ball_mem_nhds p₀ hδ')).exists
    rw [mem_ball, dist_comm] at hm
    obtain ⟨B, hBc, hBconn, hp₀B, hmB, hBδ⟩ := hB (p m) hm
    exact hp m (hconf B hBc hBconn hp₀B hBδ _ hmB)
  refine ⟨hp₀, δ, hδ, fun m hm => ?_⟩
  by_contra hlt
  replace hlt := not_le.1 hlt
  obtain ⟨B, hBc, hBconn, hp₀B, hmB, hBδ⟩ := local_arc_circle hp₀ hm
  refine hp m (hconf B hBc hBconn hp₀B (hBδ.trans ?_) _ hmB)
  exact closedBall_subset_ball (by rwa [dist_comm])

/-- The Hausdorff extended distance between nonempty compact sets is finite. -/
theorem hausdorffEDist_nc_ne_top (K L : NonemptyCompacts X) :
    hausdorffEDist (K : Set X) (L : Set X) ≠ ⊤ :=
  hausdorffEDist_ne_top_of_nonempty_of_bounded K.nonempty L.nonempty K.isCompact.isBounded
    L.isCompact.isBounded

/-- A chain argument with the terminal property of the circle: if, arbitrarily close to `t₀`,
there are parameters `t` such that the sets `γ u`, `u` between `t₀` and `t`, include one meeting
the circle and one not inside it, then the circle lies in `γ t₀`. -/
theorem SX_subset_of_chain {γ : ℝ → NonemptyCompacts X} {I : Set ℝ} (hγ : ContinuousOn γ I)
    (hconn : ∀ u ∈ I, IsConnected (γ u : Set X)) {t₀ : ℝ} (ht₀ : t₀ ∈ I)
    (h : ∀ η > 0, ∃ t, |t - t₀| < η ∧ uIcc t₀ t ⊆ I ∧
      (∃ u ∈ uIcc t₀ t, ((γ u : Set X) ∩ SX).Nonempty) ∧ ∃ u ∈ uIcc t₀ t, ¬ (γ u : Set X) ⊆ SX) :
    SX ⊆ (γ t₀ : Set X) := by
  refine subset_of_chain hγ ht₀ fun η hη x hx => ?_
  obtain ⟨t, htη, htI, ⟨u₁, hu₁, y, hy⟩, u₂, hu₂, hu₂S⟩ := h η hη
  have hγ' : ContinuousOn γ (uIcc t₀ t) := hγ.mono htI
  have hE := terminal (isCompact_biUnion_nc isCompact_uIcc hγ').isClosed
    (isConnected_biUnion_nc Packman.isConnected_uIcc' hγ' fun u hu => hconn u (htI hu))
    ⟨y, mem_biUnion hu₁ hy.1, hy.2⟩
    (fun hsub => hu₂S ((subset_biUnion_of_mem (u := fun u => (γ u : Set X)) hu₂).trans hsub)) hx
  obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.1 hE
  exact ⟨u, htI hu, (abs_sub_left_of_mem_uIcc hu).trans_lt htη, hxu⟩

/-- Claim 2 of the preprint, for the path `t ↦ σ (c₀ + e t)` on `[a, b]` (applied with
`e = ±1`): if no point of the path is mapped to the circle, the endpoint `b` is mapped into the
circle, and points of rays `R_N` (with `z N` uniformly away from the path) arbitrarily close to
the endpoint `b` are mapped into `R_n`, then the other endpoint is mapped into the circle, to a
limit of connected subsets of `R_n`. -/
theorem claim2 (hG : IsSurj g) (n : ℕ) (c₀ : Circ) {e : ℝ} {a b : ℝ}
    (hab : a ≤ b) (hne : ∀ t ∈ Icc a b, g (σ (c₀ + ((e * t : ℝ) : Circ))) ≠ Snc)
    (hb : (g (σ (c₀ + ((e * b : ℝ) : Circ))) : Set X) ⊆ SX)
    (hacc : ∃ μ > 0, ∀ η > 0, ∃ N₀ : ℕ, ∃ p ∈ RX N₀,
      (∀ t ∈ Icc a b, μ ≤ ‖c₀ + ((e * t : ℝ) : Circ) - z N₀‖) ∧
      dist p (σ (c₀ + ((e * b : ℝ) : Circ))) < η ∧ (g p : Set X) ⊆ RX n) :
    (g (σ (c₀ + ((e * a : ℝ) : Circ))) : Set X) ⊆ SX ∧
      ∀ ε > 0, ∃ L : Set X, IsConnected L ∧ L ⊆ RX n ∧
        L ⊆ thickening ε (g (σ (c₀ + ((e * a : ℝ) : Circ))) : Set X) ∧
        (g (σ (c₀ + ((e * a : ℝ) : Circ))) : Set X) ⊆ thickening ε L := by
  set φ : ℝ → X := fun t => σ (c₀ + ((e * t : ℝ) : Circ))
  have hφ : Continuous φ := continuous_σ.comp (continuous_const.add
    ((AddCircle.continuous_mk' (1 : ℝ)).comp (continuous_const.mul continuous_id)))
  have hgφ : Continuous fun t => g (φ t) := hG.cont.comp hφ
  have hab' : a ∈ Icc a b := left_mem_Icc.2 hab
  -- (2a): the whole path is mapped into the circle.
  have hgood : ∀ t ∈ Icc a b, (g (φ t) : Set X) ⊆ SX := by
    by_contra hbad
    push Not at hbad
    set Bad := {t ∈ Icc a b | ¬ (g (φ t) : Set X) ⊆ SX}
    have hBne : Bad.Nonempty := by
      obtain ⟨t, ht, ht'⟩ := hbad; exact ⟨t, ht, ht'⟩
    have hBbdd : BddAbove Bad := ⟨b, fun t ht => ht.1.2⟩
    set t₀ := sSup Bad
    have ht₀ : t₀ ∈ Icc a b := by
      obtain ⟨t, ht⟩ := id hBne
      exact ⟨ht.1.1.trans (le_csSup hBbdd ht), csSup_le hBne fun u hu => hu.1.2⟩
    have hopen : IsOpen {t : ℝ | ¬ (g (φ t) : Set X) ⊆ SX} :=
      ((NonemptyCompacts.isClosed_subsets_of_isClosed isClosed_SX).preimage hgφ).isOpen_compl
    have ht₀good : (g (φ t₀) : Set X) ⊆ SX := by
      by_contra ht₀bad
      have hlt : t₀ < b := lt_of_le_of_ne ht₀.2 (fun h => ht₀bad (by rw [h]; exact hb))
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hopen t₀ ht₀bad
      set t := min (t₀ + ε / 2) b
      have ht : t ∈ Bad := by
        refine ⟨⟨ht₀.1.trans (le_min (by linarith) hlt.le), min_le_right _ _⟩, hball ?_⟩
        rw [mem_ball, Real.dist_eq, abs_lt]
        constructor
        · have := le_min (show t₀ ≤ t₀ + ε / 2 by linarith) hlt.le; linarith
        · have := min_le_left (t₀ + ε / 2) b; linarith
      have := le_csSup hBbdd ht
      have := lt_min (show t₀ < t₀ + ε / 2 by linarith) hlt
      linarith
    have hS : SX ⊆ (g (φ t₀) : Set X) := by
      refine SX_subset_of_chain (γ := fun t => g (φ t)) hgφ.continuousOn
        (fun u _ => hG.conn _) ht₀ fun η hη => ?_
      obtain ⟨t, ht, htη⟩ := exists_lt_of_lt_csSup hBne (show t₀ - η < t₀ by linarith)
      have htt₀ : t ≤ t₀ := le_csSup hBbdd ht
      refine ⟨t, ?_, uIcc_subset_Icc ht₀ ht.1, ?_, t, right_mem_uIcc, ht.2⟩
      · rw [abs_lt]; constructor <;> linarith
      · obtain ⟨x, hx⟩ := (g (φ t₀)).nonempty
        exact ⟨t₀, left_mem_uIcc, x, hx, ht₀good hx⟩
    exact hne t₀ ht₀ (NonemptyCompacts.ext (subset_antisymm ht₀good hS))
  refine ⟨hgood a hab', ?_⟩
  -- (2b)
  have hf : Continuous fun t => dist (g (φ t)) Snc := hgφ.dist continuous_const
  obtain ⟨t₁, ht₁, ht₁min⟩ :=
    isCompact_Icc.exists_isMinOn (nonempty_Icc.2 hab) hf.continuousOn
  set ε₀ := dist (g (φ t₁)) Snc
  have hε₀ : 0 < ε₀ := dist_pos.2 (hne t₁ ht₁)
  intro ε hε
  obtain ⟨δ', hδ', hunif⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous hG.cont) (min ε ε₀) (lt_min hε hε₀)
  obtain ⟨μ, hμ, hacc⟩ := hacc
  obtain ⟨N₀, q, hq, hz, hqd, hqg⟩ := hacc (min (μ / 2) (δ' / 2)) (by positivity)
  obtain ⟨ψ, hψc, hψb, hψ⟩ := lift N₀ c₀ hab hμ hz hq hqd
  have hclose : ∀ t ∈ Icc a b, dist (g (ψ t)) (g (φ t)) < min ε ε₀ :=
    fun t ht => hunif (hψ t ht).2
  have hγ : ContinuousOn (fun t => g (ψ t)) (Icc a b) := hG.cont.comp_continuousOn hψc
  have hRa : (g (ψ a) : Set X) ⊆ RX n := by
    by_contra hbad
    set Bad := Icc a b ∩ (fun t => g (ψ t)) ⁻¹' {K | ¬ (K : Set X) ⊆ RX n}
    have hBcl : IsClosed Bad := hγ.preimage_isClosed_of_isClosed isClosed_Icc
      (NonemptyCompacts.isOpen_subsets_of_isOpen (isOpen_RX n)).isClosed_compl
    have hBne : Bad.Nonempty := ⟨a, hab', hbad⟩
    have hBbdd : BddAbove Bad := ⟨b, fun t ht => ht.1.2⟩
    set t₀ := sSup Bad
    have ht₀B : t₀ ∈ Bad := hBcl.csSup_mem hBne hBbdd
    have ht₀ : t₀ ∈ Icc a b := ht₀B.1
    have hlt : t₀ < b := lt_of_le_of_ne ht₀.2 (by
      intro h; apply ht₀B.2; change (g (ψ t₀) : Set X) ⊆ RX n; rw [h, hψb]; exact hqg)
    have hright : ∀ t ∈ Ioc t₀ b, (g (ψ t) : Set X) ⊆ RX n := by
      intro t ht
      by_contra h
      have := le_csSup hBbdd ⟨⟨ht₀.1.trans ht.1.le, ht.2⟩, h⟩
      linarith [ht.1]
    have hcl : (g (ψ t₀) : Set X) ⊆ closure (RX n) := by
      have hF : IsClosed (Icc t₀ b ∩ (fun t => g (ψ t)) ⁻¹' {K | (K : Set X) ⊆ closure (RX n)}) :=
        (hγ.mono (Icc_subset_Icc ht₀.1 le_rfl)).preimage_isClosed_of_isClosed isClosed_Icc
          (NonemptyCompacts.isClosed_subsets_of_isClosed isClosed_closure)
      have hsub : Ioc t₀ b ⊆
          Icc t₀ b ∩ (fun t => g (ψ t)) ⁻¹' {K | (K : Set X) ⊆ closure (RX n)} :=
        fun t ht => ⟨Ioc_subset_Icc_self ht, (hright t ht).trans subset_closure⟩
      have := closure_minimal hsub hF
      rw [closure_Ioc hlt.ne] at this
      exact (this (left_mem_Icc.2 hlt.le)).2
    have hmeet : ((g (ψ t₀) : Set X) ∩ SX).Nonempty := by
      obtain ⟨x, hx, hxR⟩ := not_subset.1 ht₀B.2
      exact ⟨x, hx, ((closure_RX_subset n) (hcl hx)).resolve_left hxR⟩
    have hS : SX ⊆ (g (ψ t₀) : Set X) := by
      refine SX_subset_of_chain hγ (fun u _ => hG.conn _) ht₀ fun η hη => ?_
      set t := min b (t₀ + η / 2)
      have ht : t ∈ Ioc t₀ b := ⟨lt_min hlt (by linarith), min_le_left _ _⟩
      refine ⟨t, ?_, uIcc_subset_Icc ht₀ ⟨ht₀.1.trans ht.1.le, ht.2⟩, ⟨t₀, left_mem_uIcc, hmeet⟩,
        t, right_mem_uIcc, fun hsub => ?_⟩
      · rw [abs_lt]; constructor
        · linarith [ht.1]
        · have := min_le_right b (t₀ + η / 2); linarith
      · obtain ⟨x, hx⟩ := (g (ψ t)).nonempty
        exact Set.disjoint_left.1 (disjoint_RX_SX n) (hright t ht hx) (hsub hx)
    have hle : dist (g (φ t₀)) Snc ≤ dist (g (ψ t₀)) (g (φ t₀)) := by
      rw [TopologicalSpace.NonemptyCompacts.dist_eq, TopologicalSpace.NonemptyCompacts.dist_eq]
      refine hausdorffDist_le_of_infDist hausdorffDist_nonneg (fun x hx => ?_) (fun x hx => ?_)
      · rw [infDist_zero_of_mem (show x ∈ (Snc : Set X) from hgood t₀ ht₀ hx)]
        exact hausdorffDist_nonneg
      · exact infDist_le_hausdorffDist_of_mem (hS hx) (hausdorffEDist_nc_ne_top _ _)
    have h1 := hclose t₀ ht₀
    have h2 : ε₀ ≤ dist (g (φ t₀)) Snc := ht₁min ht₀
    have h3 := min_le_right ε ε₀
    linarith
  refine ⟨g (ψ a), hG.conn _, hRa, subset_thickening_of_dist_lt ((hclose a hab').trans_le
    (min_le_left _ _)), subset_thickening_of_dist_lt ?_⟩
  rw [dist_comm]; exact (hclose a hab').trans_le (min_le_left _ _)

end TopologyByExample.OpenProblems.Solutions.IllanesContinuum
