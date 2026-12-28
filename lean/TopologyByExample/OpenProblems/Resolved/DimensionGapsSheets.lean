/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsMesh
import Mathlib.Tactic

/-!
# Matching two labels over a component

If a pair of points matching on one sheet converges to its frontier, the tag forces
agreement of the height and of the other label. Thus the union of the two matching
relations is closed. We may also test an earlier label on components on which the
corresponding recording vector stays away from zero.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Metric
open scoped Uniformity

namespace TopologyByExample.OpenProblems.Resolved.Tagged

local notation "I" => unitInterval
variable {X : Type} [UniformSpace X] {t : X → I} {a b : X → Seq}
  {s r : Row} {A B : Alphabet}

/-- One row, viewed on a uniform space. -/
structure View (s : Row) (A : Alphabet) (t : X → I) (a b : X → Seq) : Prop where
  /-- The coordinate map is uniformly continuous. -/
  uc : UniformContinuous fun x ↦ s.atHeight (t x) (a x)
  /-- Every point obeys the tagging rule. -/
  legal : ∀ x, s.Legal A (t x) (a x) (b x)

namespace View

variable (v : View s A t a b)

include v

/-- The height is uniformly continuous. -/
theorem height : UniformContinuous t := uniformContinuous_fst.comp v.uc

/-- The original label is continuous. -/
theorem label (j : ℕ) : Continuous (fun x ↦ a x j) :=
  (continuous_apply j).comp v.uc.continuous.snd.fst

/-- Uniform control of the recording vector forces exact label agreement. -/
theorem agree (j : ℕ) {δ : ℝ} (hδ : 0 < δ) :
    ∀ᶠ p : X × X in 𝓤 X, δ ≤ |s.d j (t p.1)| → a p.1 j = a p.2 j := by
  classical
  let f (x : X) := (s.atHeight (t x) (a x)).2.2 j
  have hf : UniformContinuous f := (Pi.uniformContinuous_proj _ j).comp
    (uniformContinuous_snd.comp (uniformContinuous_snd.comp v.uc))
  filter_upwards [hf (dist_mem_uniformity hδ)] with p hp h
  change dist (f p.1) (f p.2) < δ at hp
  rw [dist_eq_norm] at hp
  by_contra hne
  have he := (lp.norm_apply_le_norm one_ne_zero (f p.1 - f p.2) (a p.1 j)).trans_lt hp
  change ‖(lp.single 1 (a p.1 j) (s.d j (t p.1)) : DimensionGap.Supports.Spine C) (a p.1 j) -
    (lp.single 1 (a p.2 j) (s.d j (t p.2)) : DimensionGap.Supports.Spine C) (a p.1 j)‖ < δ at he
  rw [lp.single_apply_self, lp.single_apply_ne _ _ _ hne, sub_zero, Real.norm_eq_abs] at he
  exact he.not_ge h

/-- On an active support the label is locally fixed. -/
theorem fixed {x : X} {j : ℕ} (hx : t x ∈ s.U j) : ∀ᶠ y in 𝓝 x, a y j = a x j := by
  have h := v.agree j (abs_pos.mpr ((s.nz j _).mpr hx))
  filter_upwards [tendsto_left_nhds_uniformity.eventually h] with y hy
  exact (hy le_rfl).symm

end View

/-- Matching on one component, with an auxiliary test at level `j`. -/
def Match (s : Row) (t : X → I) (a : X → Seq) (n : ℕ)
    (D : I → ℝ) (L : X → C) (δ : ℝ) : Set (X × X) :=
  {p | t p.1 ∈ s.U n ∧ t p.2 ∈ connectedComponentIn (s.U n) (t p.1) ∧
    a p.1 n = a p.2 n ∧
      ((∀ u ∈ connectedComponentIn (s.U n) (t p.1), δ ≤ |D u|) → L p.1 = L p.2)}

variable {n : ℕ} {D : I → ℝ} {L : X → C} {δ : ℝ}

local instance : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology

private theorem open_match (v : View s A t a b)
    (hL : ∀ x, δ ≤ |D (t x)| → ∀ᶠ y in 𝓝 x, L y = L x) :
    IsOpen (Match s t a n D L δ) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro ⟨x, y⟩ ⟨hx, hy, he, h⟩
  let K := connectedComponentIn (s.U n) (t x)
  have ho : IsOpen K := (s.op n).connectedComponentIn
  have aux (z : X) (hz : t z ∈ K) :
      ∀ᶠ w in 𝓝 z, t w ∈ K ∧ a w n = a z n ∧ ((∀ u ∈ K, δ ≤ |D u|) → L w = L z) := by
    refine ((v.height.continuous.tendsto z).eventually (ho.eventually_mem hz)).and
      ((v.fixed (connectedComponentIn_subset _ _ hz)).and ?_)
    by_cases hf : ∀ u ∈ K, δ ≤ |D u|
    · exact (hL z (hf _ hz)).mono fun _ hw _ ↦ hw
    exact Eventually.of_forall fun _ hh ↦ absurd hh hf
  filter_upwards [(continuous_fst.tendsto (x,y)).eventually (aux x (mem_connectedComponentIn hx)),
    (continuous_snd.tendsto (x,y)).eventually (aux y hy)] with p hp hq
  refine ⟨connectedComponentIn_subset _ _ hp.1, ?_, hp.2.1.trans (he.trans hq.2.1.symm), ?_⟩
  · rw [← connectedComponentIn_eq hp.1]
    exact hq.1
  · intro h'
    rw [← connectedComponentIn_eq hp.1] at h'
    exact (hp.2.2 h').trans ((h h').trans (hq.2.2 h').symm)

private theorem closure_match (v : View s A t a b) (hL : Continuous L)
    (hcode : ∀ x y, tag n (t x) (a x) (b x) = tag n (t y) (a y) (b y) → L x = L y)
    {p : X × X} (hp : p ∈ closure (Match s t a n D L δ)) :
    p ∈ Match s t a n D L δ ∨ (t p.1 = t p.2 ∧ b p.1 n = b p.2 n ∧ L p.1 = L p.2 ∧
      t p.1 ∈ frontier (s.U n)) := by
  have ht := v.height.continuous
  have h₁ : t p.1 ∈ closure (s.U n) := (ht.comp continuous_fst).closure_preimage_subset _ <|
    closure_mono (s := Match s t a n D L δ) (fun _ h ↦ h.1) hp
  have h₂ : t p.2 ∈ closure (s.U n) := (ht.comp continuous_snd).closure_preimage_subset _ <|
    closure_mono (s := Match s t a n D L δ) (fun _ h ↦
      connectedComponentIn_subset (s.U n) _ h.2.1) hp
  have he : a p.1 n = a p.2 n :=
    closure_minimal (s := Match s t a n D L δ) (fun _ h ↦ h.2.2.1)
      (isClosed_eq ((v.label n).comp continuous_fst) ((v.label n).comp continuous_snd)) hp
  by_cases hx : t p.1 ∈ s.U n
  · have hy : t p.2 ∈ s.U n := by
      by_contra hy
      have h := (v.legal p.2 n).2 (by rw [(s.op n).frontier_eq]; exact ⟨h₂, hy⟩)
      rw [← he, (v.legal p.1 n).1 hx] at h
      contradiction
    left
    refine ⟨hx, ?_, he, ?_⟩
    · obtain ⟨q, ⟨hq, hq'⟩, hm⟩ := mem_closure_iff.mp hp
        ((t ⁻¹' connectedComponentIn (s.U n) (t p.1)) ×ˢ
        (t ⁻¹' connectedComponentIn (s.U n) (t p.2)))
        (((s.op n).connectedComponentIn.preimage ht).prod
          ((s.op n).connectedComponentIn.preimage ht))
        ⟨mem_connectedComponentIn hx, mem_connectedComponentIn hy⟩
      rw [connectedComponentIn_eq hq, connectedComponentIn_eq hm.2.1, ← connectedComponentIn_eq hq']
      exact mem_connectedComponentIn hy
    · intro h
      by_contra hne
      have hf := ((s.op n).connectedComponentIn.preimage (ht.comp continuous_fst)).mem_nhds
        (x := p) (mem_connectedComponentIn hx)
      have hn := (isClosed_eq (hL.comp continuous_fst)
        (hL.comp continuous_snd)).isOpen_compl.mem_nhds (x := p) hne
      obtain ⟨q, hm, hq, hne'⟩ := ((mem_closure_iff_frequently.mp hp).and_eventually
        (eventually_mem_set.mpr (inter_mem hf hn))).exists
      apply hne'
      apply hm.2.2.2
      change t q.1 ∈ connectedComponentIn (s.U n) (t p.1) at hq
      rwa [← connectedComponentIn_eq hq]
  · right
    have hx' : t p.1 ∈ frontier (s.U n) := by rw [(s.op n).frontier_eq]; exact ⟨h₁, hx⟩
    have hy : t p.2 ∉ s.U n := by
      intro hy
      have h := (v.legal p.1 n).2 hx'
      rw [he, (v.legal p.2 n).1 hy] at h
      contradiction
    have hy' : t p.2 ∈ frontier (s.U n) := by rw [(s.op n).frontier_eq]; exact ⟨h₂, hy⟩
    have h := Option.some.inj (((v.legal p.1 n).2 hx').symm.trans
      ((congrArg A.read he).trans ((v.legal p.2 n).2 hy')))
    refine ⟨congrArg Prod.fst h, ?_, hcode _ _ h, hx'⟩
    simpa [tag, take] using congrFun (congrArg (fun z : Tag ↦ z.2.2) h) n

private theorem recover (v : View s A t a b) (_w : View r B t b a)
    (hc : ∀ z, z ∈ s.U n ∨ z ∈ r.U n) (hL : Continuous L)
    (hcode : ∀ x y, tag n (t x) (a x) (b x) = tag n (t y) (a y) (b y) → L x = L y) :
    closure (Match s t a n D L δ) ⊆ Match s t a n D L δ ∪ Match r t b n D L δ := by
  intro p hp
  rcases closure_match v hL hcode hp with h | ⟨e, hb, hl, hx⟩
  · exact Or.inl h
  · rw [(s.op n).frontier_eq] at hx
    have h := (hc _).resolve_left hx.2
    exact Or.inr ⟨h, e ▸ mem_connectedComponentIn h, hb, fun _ ↦ hl⟩

/-- Matching in either row gives a clopen test, even with an extra label constraint. -/
theorem clopen_union (v : View s A t a b) (w : View r B t b a)
    (hc : ∀ z, z ∈ s.U n ∨ z ∈ r.U n) {j : ℕ} (hj : j < n) (hδ : 0 < δ) :
    IsClopen (Match s t a n (s.d j) (fun x ↦ a x j) δ ∪
      Match r t b n (s.d j) (fun x ↦ a x j) δ) := by
  have hf (x : X) (hx : δ ≤ |s.d j (t x)|) : ∀ᶠ y in 𝓝 x, a y j = a x j :=
    v.fixed ((s.nz _ _).mp (abs_pos.mp (hδ.trans_le hx)))
  refine ⟨closure_subset_iff_isClosed.mp ?_, (open_match v hf).union (open_match w hf)⟩
  rw [closure_union]
  refine union_subset (recover v w hc (v.label j) ?_) ?_
  · intro x y e
    simpa only [tag, take, ite_eq_left hj] using congrFun (congrArg (fun z : Tag ↦ z.2.1) e) j
  · rw [union_comm]
    apply recover w v (fun z ↦ (hc z).symm) (v.label j)
    intro x y e
    have h : j < n + 1 := by omega
    simpa only [tag, take, ite_eq_left h] using congrFun (congrArg (fun z : Tag ↦ z.2.2) e) j

private theorem uniform_piece (v : View s A t a b) (n : ℕ) {η : ℝ} (hη : 0 < η) :
    ∀ᶠ p : X × X in 𝓤 X, η ≤ |s.d n (t p.1)| →
      t p.1 ∈ s.U n ∧ t p.2 ∈ connectedComponentIn (s.U n) (t p.1) ∧ a p.1 n = a p.2 n := by
  let K := {z : I | η ≤ |s.d n z|}
  have hk : IsCompact K := (isClosed_le continuous_const (s.cont n).abs).isCompact
  have hs : K ⊆ s.U n := fun z hz ↦ (s.nz _ _).mp (abs_pos.mp (hη.trans_le hz))
  obtain ⟨ε, hε, h⟩ := lebesgue_number_lemma_of_metric (c := connectedComponentIn (s.U n))
    hk (fun _ ↦ (s.op n).connectedComponentIn)
    (fun z hz ↦ mem_iUnion.mpr ⟨z, mem_connectedComponentIn (hs hz)⟩)
  filter_upwards [v.agree n hη, v.height (dist_mem_uniformity hε)] with p hp he hx
  obtain ⟨z, hz⟩ := h _ hx
  refine ⟨hs hx, ?_, hp hx⟩
  rw [← connectedComponentIn_eq (hz (mem_ball_self hε))]
  apply hz
  rw [mem_ball, dist_comm]
  exact he

/-- The matching relation contains an entourage for the ambient uniformity. -/
theorem uniform_union (v : View s A t a b) (w : View r B t b a)
    (hc : ∀ z, z ∈ s.U n ∨ z ∈ r.U n) (j : ℕ) (hδ : 0 < δ) :
    Match s t a n (s.d j) (fun x ↦ a x j) δ ∪
      Match r t b n (s.d j) (fun x ↦ a x j) δ ∈ 𝓤 X := by
  obtain ⟨z, -, hz⟩ := isCompact_univ.exists_isMinOn univ_nonempty
    (((s.cont n).abs.max (r.cont n).abs).continuousOn)
  have hη : 0 < max |s.d n z| |r.d n z| := by
    rcases hc z with h | h
    · exact lt_max_of_lt_left (abs_pos.mpr ((s.nz _ _).mpr h))
    · exact lt_max_of_lt_right (abs_pos.mpr ((r.nz _ _).mpr h))
  filter_upwards [uniform_piece v n hη, uniform_piece w n hη, v.agree j hδ] with p hp hq he
  rcases le_max_iff.mp (hz (mem_univ (t p.1))) with h | h
  · obtain ⟨h₁, h₂, h₃⟩ := hp h
    exact Or.inl ⟨h₁, h₂, h₃, fun h' ↦ he (h' _ (mem_connectedComponentIn h₁))⟩
  · obtain ⟨h₁, h₂, h₃⟩ := hq h
    exact Or.inr ⟨h₁, h₂, h₃, fun h' ↦ he (h' _ (mem_connectedComponentIn h₁))⟩

end TopologyByExample.OpenProblems.Resolved.Tagged
