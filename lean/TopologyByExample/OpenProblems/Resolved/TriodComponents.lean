/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TriodGaps
import TopologyByExample.Theorems.IrreducibleBetween

/-!
# Components of spaces which are cleavable over the triod

Let `f` be a map of a compact metrizable space to the simple triod which respects a generic
colouring. Then `f` is injective on every connected closed set. We construct gaps at the points of
components, and show that there is at most one bad point: the centre of a component which is a
triod, or an inner point of a component which is a limit of points outside of the component.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TriodCleavable

/-! ### Cutting connected sets at a point -/

section Cut

variable {X : Type} [TopologicalSpace X] {K : Set X} {g : X → ℝ}

theorem isPreconnected_le (hK : IsPreconnected K) (hg : Continuous g) {s : ℝ}
    (hs : (K ∩ g ⁻¹' {s}).Subsingleton) : IsPreconnected (K ∩ {x | g x ≤ s}) := by
  rw [isPreconnected_closed_iff]
  have key : ∀ A B : Set X, IsClosed A → IsClosed B → K ∩ {x | g x ≤ s} ⊆ A ∪ B →
      ((K ∩ {x | g x ≤ s}) ∩ A).Nonempty → ((K ∩ {x | g x ≤ s}) ∩ B).Nonempty →
      (∀ x ∈ K, g x = s → x ∈ A) → ((K ∩ {x | g x ≤ s}) ∩ (A ∩ B)).Nonempty := by
    intro A B hA hB hAB hA' hB' hp
    have hle : IsClosed {x | g x ≤ s} := isClosed_le hg continuous_const
    have hge : IsClosed {x | s ≤ g x} := isClosed_le continuous_const hg
    have hcov : K ⊆ (A ∩ {x | g x ≤ s} ∪ {x | s ≤ g x}) ∪ (B ∩ {x | g x ≤ s}) := by
      intro x hx
      rcases le_total (g x) s with h | h
      · rcases hAB ⟨hx, h⟩ with h' | h'
        · exact .inl (.inl ⟨h', h⟩)
        · exact .inr ⟨h', h⟩
      · exact .inl (.inr h)
    obtain ⟨x, hx, hx1, hx2⟩ := isPreconnected_closed_iff.1 hK
      (A ∩ {x | g x ≤ s} ∪ {x | s ≤ g x}) (B ∩ {x | g x ≤ s})
      ((hA.inter hle).union hge) (hB.inter hle) hcov
      (hA'.mono fun x (hx : x ∈ (K ∩ {x | g x ≤ s}) ∩ A) ↦ ⟨hx.1.1, .inl ⟨hx.2, hx.1.2⟩⟩)
      (hB'.mono fun x (hx : x ∈ (K ∩ {x | g x ≤ s}) ∩ B) ↦ ⟨hx.1.1, hx.2, hx.1.2⟩)
    rcases hx1 with h1 | h1
    · exact ⟨x, ⟨hx, h1.2⟩, h1.1, hx2.1⟩
    · exact ⟨x, ⟨hx, hx2.2⟩, hp x hx (le_antisymm hx2.2 h1), hx2.1⟩
  intro A B hA hB hAB hA' hB'
  by_cases hp : ∀ x ∈ K, g x = s → x ∈ A
  · exact key A B hA hB hAB hA' hB' hp
  · push Not at hp
    obtain ⟨p, hpK, hps, hpA⟩ := hp
    rw [inter_comm A B]
    refine key B A hB hA (union_comm A B ▸ hAB) hB' hA' fun x hx hxs ↦ ?_
    rw [hs ⟨hx, hxs⟩ ⟨hpK, hps⟩]
    exact (hAB ⟨hpK, hps.le⟩).resolve_left hpA

theorem isPreconnected_ge (hK : IsPreconnected K) (hg : Continuous g) {s : ℝ}
    (hs : (K ∩ g ⁻¹' {s}).Subsingleton) : IsPreconnected (K ∩ {x | s ≤ g x}) := by
  have h := isPreconnected_le (g := fun x ↦ -g x) (s := -s) hK hg.neg
    (hs.anti fun x hx ↦ ⟨hx.1, neg_injective hx.2⟩)
  simpa only [neg_le_neg_iff] using h

theorem isPreconnected_Icc (hK : IsPreconnected K) (hg : Continuous g) {s t : ℝ}
    (hs : (K ∩ g ⁻¹' {s}).Subsingleton) (ht : (K ∩ g ⁻¹' {t}).Subsingleton) :
    IsPreconnected (K ∩ g ⁻¹' Icc s t) := by
  have h := isPreconnected_le (isPreconnected_ge hK hg hs) hg (s := t)
    (ht.anti fun x hx ↦ ⟨hx.1.1, hx.2⟩)
  convert h using 1
  ext x
  exact ⟨fun hx ↦ ⟨⟨hx.1, hx.2.1⟩, hx.2.2⟩, fun hx ↦ ⟨hx.1.1, hx.1.2, hx.2⟩⟩

variable [CompactSpace X] [T2Space X]

theorem isPreconnected_le_of_frequently (hK : IsPreconnected K) (hKc : IsClosed K)
    (hg : Continuous g) {r : ℝ}
    (hr : ∀ r', r < r' → ∃ s ∈ Ioo r r', (K ∩ g ⁻¹' {s}).Subsingleton) :
    IsPreconnected (K ∩ {x | g x ≤ r}) := by
  let I := {s : ℝ // r < s ∧ (K ∩ g ⁻¹' {s}).Subsingleton}
  have : Nonempty I := by
    obtain ⟨s, hs, hs'⟩ := hr (r + 1) (lt_add_one r)
    exact ⟨⟨s, hs.1, hs'⟩⟩
  have h := isPreconnected_iInter_of_directed (s := fun s : I ↦ K ∩ {x | g x ≤ s.val})
    (fun s ↦ hKc.inter (isClosed_le hg continuous_const))
    (fun s ↦ isPreconnected_le hK hg s.property.2) (directed_of_isDirected_ge fun s t hst x hx ↦
      ⟨hx.1, le_trans (show g x ≤ _ from hx.2) (show Subtype.val _ ≤ Subtype.val _ from hst)⟩)
  convert h using 1
  ext x
  simp only [mem_iInter]
  refine ⟨fun hx s ↦ ⟨hx.1, le_trans hx.2 s.property.1.le⟩, fun hx ↦ ⟨(hx this.some).1, ?_⟩⟩
  change g x ≤ r
  by_contra! hlt
  obtain ⟨s, hs, hs'⟩ := hr _ hlt
  exact ((hx ⟨s, hs.1, hs'⟩).2 : g x ≤ s).not_gt hs.2

theorem isPreconnected_ge_of_frequently (hK : IsPreconnected K) (hKc : IsClosed K)
    (hg : Continuous g) {r : ℝ}
    (hr : ∀ r', r' < r → ∃ s ∈ Ioo r' r, (K ∩ g ⁻¹' {s}).Subsingleton) :
    IsPreconnected (K ∩ {x | r ≤ g x}) := by
  have h := isPreconnected_le_of_frequently (g := fun x ↦ -g x) (r := -r) hK hKc hg.neg
    fun r' hr' ↦ by
      obtain ⟨s, hs, hs'⟩ := hr (-r') (by linarith)
      refine ⟨-s, ⟨by linarith [hs.2], by linarith [hs.1]⟩, ?_⟩
      exact hs'.anti fun x hx ↦ ⟨hx.1, neg_injective hx.2⟩
  simpa only [neg_le_neg_iff] using h

end Cut

variable {X : Type} [MetricSpace X] [CompactSpace X] {f : X → Tri} {S : Set X}

/-- A map which respects a generic colouring is injective on closed connected sets. -/
theorem Generic.injOn (hf : Generic f S ∅) {K : Set X} (hK : IsPreconnected K)
    (hKc : IsClosed K) : InjOn f K := by
  have hg : ∀ i, Continuous fun x ↦ (f x).val i := fun i ↦ (Tri.continuous_coord i).comp hf.cont
  have key : ∀ i a b, 0 ≤ a → a < b →
      ∃ s ∈ Ioo a b, ((fun x ↦ (f x).val i) ⁻¹' {s}).Subsingleton := by
    intro i a b ha hab
    by_contra! hc
    refine not_small_of_values (fun w : Tri ↦ w.val i) hab (fun s hs ↦ ?_) hf.doubled
    obtain ⟨x, hx, y, hy, hxy⟩ := hc s hs
    have hx' : (f x).val i = s := hx
    have hy' : (f y).val i = s := hy
    exact ⟨f x, ⟨x, y, notMem_empty _, notMem_empty _, hxy, rfl,
      (Tri.ext_pos (hx'.trans hy'.symm) (hx' ▸ ha.trans_lt hs.1)).symm⟩, hx'⟩
  have hle : ∀ (L : Set X), IsPreconnected L → IsClosed L → ∀ i r, 0 ≤ r →
      IsPreconnected (L ∩ {x | (f x).val i ≤ r}) ∧ IsClosed (L ∩ {x | (f x).val i ≤ r}) := by
    intro L hL hLc i r hr
    refine ⟨isPreconnected_le_of_frequently hL hLc (hg i) fun r' hr' ↦ ?_,
      hLc.inter (isClosed_le (hg i) continuous_const)⟩
    obtain ⟨s, hs, hs'⟩ := key i r r' hr hr'
    exact ⟨s, hs, hs'.anti inter_subset_right⟩
  intro x hx y hy hxy
  have h1 : IsPreconnected (K ∩ f ⁻¹' {f x}) := by
    by_cases h0 : ∃ i, 0 < (f x).val i
    · obtain ⟨i, hi⟩ := h0
      obtain ⟨h2, h3⟩ := hle K hK hKc i _ hi.le
      have h4 := isPreconnected_ge_of_frequently h2 h3 (hg i) (r := (f x).val i) fun r' hr' ↦ by
        obtain ⟨s, hs, hs'⟩ := key i (max 0 r') _ (le_max_left _ _) (max_lt hi hr')
        exact ⟨s, ⟨(le_max_right _ _).trans_lt hs.1, hs.2⟩, hs'.anti inter_subset_right⟩
      convert h4 using 1
      ext z
      constructor
      · rintro ⟨hz, hz'⟩
        rw [mem_preimage, mem_singleton_iff] at hz'
        exact ⟨⟨hz, (congrArg (fun w : Tri ↦ w.val i) hz').le⟩,
          (congrArg (fun w : Tri ↦ w.val i) hz').ge⟩
      · rintro ⟨⟨hz, hz1⟩, hz2⟩
        exact ⟨hz, (Tri.ext_pos (le_antisymm hz2 hz1) hi).symm⟩
    · push Not at h0
      obtain ⟨h2, h2'⟩ := hle K hK hKc 0 0 le_rfl
      obtain ⟨h3, h3'⟩ := hle _ h2 h2' 1 0 le_rfl
      obtain ⟨h4, h4'⟩ := hle _ h3 h3' 2 0 le_rfl
      convert h4 using 1
      ext z
      constructor
      · rintro ⟨hz, hz'⟩
        rw [mem_preimage, mem_singleton_iff] at hz'
        have h5 : ∀ i, (f z).val i ≤ 0 := fun i ↦ hz' ▸ h0 i
        exact ⟨⟨⟨hz, h5 0⟩, h5 1⟩, h5 2⟩
      · rintro ⟨⟨⟨hz, hz0⟩, hz1⟩, hz2⟩
        refine ⟨hz, Subtype.ext (funext fun i ↦ ?_)⟩
        have h5 : (f z).val i ≤ 0 := by
          fin_cases i
          · exact hz0
          · exact hz1
          · exact hz2
        exact le_antisymm (h5.trans (Tri.nonneg _ _)) ((h0 i).trans (Tri.nonneg _ _))
  have h2 : Small (f ⁻¹' {f x}) := by
    refine (hf.closed (f ⁻¹' {f x}) (isClosed_singleton.preimage hf.cont) ?_).mono
      (sdiff_empty (s := f ⁻¹' {f x})).ge
    by_cases h : x ∈ S
    · exact .inl fun z hz ↦ hf.cleave _ _ (Eq.symm hz) h
    · exact .inr (Set.disjoint_left.2 fun z hz hzS ↦ h (hf.cleave _ _ hz hzS))
  exact subsingleton_of_small h1 (h2.mono inter_subset_right) ⟨hx, rfl⟩ ⟨hy, hxy.symm⟩

/-! ### Gaps at the points of components -/

theorem exists_radius {Y : Type} [MetricSpace Y] {K O : Set X} (hK : IsClosed K) (hO : IsOpen O)
    {g : X → Y} (hg : Continuous g) (hi : InjOn g K) {b : X} (hb : b ∈ K) (hbO : b ∈ O) :
    ∃ ε, 0 < ε ∧ ∀ x ∈ K, dist (g x) (g b) < ε → x ∈ O := by
  have h1 : g b ∉ g '' (K \ O) := by
    rintro ⟨x, hx, hxb⟩
    exact hx.2 (hi hx.1 hb hxb ▸ hbO)
  obtain ⟨ε, hε, h2⟩ := Metric.mem_nhds_iff.1
    (((hK.sdiff hO).isCompact.image hg).isClosed.isOpen_compl.mem_nhds h1)
  refine ⟨ε, hε, fun x hx hxb ↦ ?_⟩
  by_contra hxO
  exact h2 (Metric.mem_ball.2 hxb) ⟨x, ⟨hx, hxO⟩, rfl⟩

theorem exists_linear_gap {K O : Set X} (hK : IsPreconnected K) (hKc : IsClosed K)
    (hO : IsOpen O) {g : X → ℝ} (hg : Continuous g) (hi : InjOn g K) {b lo hi' : X} (hb : b ∈ K)
    (hbO : b ∈ O) (hlo : lo ∈ K) (hhi : hi' ∈ K) (h1 : g lo < g b) (h2 : g b < g hi') :
    ∃ G : Gap X 2, G.b = b ∧ G.support ⊆ K ∩ O := by
  obtain ⟨ε, hε, hεO⟩ := exists_radius hKc hO hg hi hb hbO
  obtain ⟨c, hc0, hc⟩ := exists_between (max_lt (sub_lt_self (g b) hε) h1)
  obtain ⟨c', hc1, hc2⟩ := exists_between hc
  obtain ⟨d', hd1, hd2⟩ := exists_between (lt_min (lt_add_of_pos_right (g b) hε) h2)
  obtain ⟨d, hd3, hd4⟩ := exists_between hd2
  have hs : ∀ s, (K ∩ g ⁻¹' {s}).Subsingleton := fun s x hx y hy ↦
    hi hx.1 hy.1 (hx.2.trans hy.2.symm)
  have hval : ∀ s ∈ Icc (g lo) (g hi'), ∃ x ∈ K, g x = s := fun s hs ↦
    hK.intermediate_value hlo hhi hg.continuousOn hs
  have hlc : g lo < c := (le_max_right _ _).trans_lt hc0
  have hdh : d < g hi' := hd4.trans_le (min_le_right _ _)
  have hcε : g b - ε < c := (le_max_left _ _).trans_lt hc0
  have hdε : d < g b + ε := hd4.trans_le (min_le_left _ _)
  obtain ⟨p, hp, hpc⟩ := hval c ⟨hlc.le, by linarith⟩
  obtain ⟨p', hp', hpc'⟩ := hval c' ⟨by linarith, by linarith⟩
  obtain ⟨q', hq', hqd'⟩ := hval d' ⟨by linarith, by linarith⟩
  obtain ⟨q, hq, hqd⟩ := hval d ⟨by linarith, hdh.le⟩
  refine ⟨⟨K ∩ g ⁻¹' Icc c' d', ![p', q'], ![K ∩ g ⁻¹' Icc c c', K ∩ g ⁻¹' Icc d' d], b,
    (hKc.inter (isClosed_Icc.preimage hg)).isCompact, isPreconnected_Icc hK hg (hs _) (hs _),
    ?_, ?_, ?_, ?_, ?_, ?_, ⟨hb, hc2.le, hd1.le⟩, ?_⟩, rfl, ?_⟩
  · refine Fin.forall_fin_two.2 ⟨isPreconnected_Icc hK hg (hs _) (hs _),
      isPreconnected_Icc hK hg (hs _) (hs _)⟩
  · refine Fin.forall_fin_two.2 ⟨⟨hp', ?_⟩, ⟨hq', ?_⟩⟩
    · change g p' ∈ Icc c' d'
      exact ⟨by linarith, by linarith⟩
    · change g q' ∈ Icc c' d'
      exact ⟨by linarith, by linarith⟩
  · refine Fin.forall_fin_two.2 ⟨⟨hp', ?_⟩, ⟨hq', ?_⟩⟩
    · change g p' ∈ Icc c c'
      exact ⟨by linarith, by linarith⟩
    · change g q' ∈ Icc d' d
      exact ⟨by linarith, by linarith⟩
  · refine Fin.forall_fin_two.2 ⟨fun x hx hx' ↦ ?_, fun x hx hx' ↦ ?_⟩
    · exact hi hx.1 hp' ((le_antisymm hx.2.2 hx'.2.1).trans hpc'.symm)
    · exact hi hx.1 hq' ((le_antisymm hx'.2.2 hx.2.1).trans hqd'.symm)
  · have h3 : Disjoint (K ∩ g ⁻¹' Icc c c') (K ∩ g ⁻¹' Icc d' d) :=
      Set.disjoint_left.2 fun x hx hx' ↦ by linarith [hx.2.2, hx'.2.1]
    exact Fin.forall_fin_two.2 ⟨Fin.forall_fin_two.2 ⟨fun h ↦ (h rfl).elim, fun _ ↦ h3⟩,
      Fin.forall_fin_two.2 ⟨fun _ ↦ h3.symm, fun h ↦ (h rfl).elim⟩⟩
  · refine Fin.forall_fin_two.2 ⟨⟨p, ⟨hp, ?_⟩, p', ⟨hp', ?_⟩, ?_⟩,
      ⟨q, ⟨hq, ?_⟩, q', ⟨hq', ?_⟩, ?_⟩⟩
    · change g p ∈ Icc c c'
      exact ⟨by linarith, by linarith⟩
    · change g p' ∈ Icc c c'
      exact ⟨by linarith, by linarith⟩
    · rintro rfl
      linarith
    · change g q ∈ Icc d' d
      exact ⟨by linarith, by linarith⟩
    · change g q' ∈ Icc d' d
      exact ⟨by linarith, by linarith⟩
    · rintro rfl
      linarith
  · refine Fin.forall_fin_two.2 ⟨?_, ?_⟩
    · rintro (rfl : b = p')
      linarith
    · rintro (rfl : b = q')
      linarith
  · have h4 : ∀ x ∈ K, c ≤ g x → g x ≤ d → x ∈ K ∩ O := fun x hx hx1 hx2 ↦
      ⟨hx, hεO x hx (by rw [Real.dist_eq, abs_lt]; constructor <;> linarith)⟩
    refine union_subset (fun x hx ↦ h4 x hx.1 ?_ ?_) (iUnion_subset (Fin.forall_fin_two.2
      ⟨fun x hx ↦ h4 x hx.1 hx.2.1 ?_, fun x hx ↦ h4 x hx.1 ?_ hx.2.2⟩))
    · linarith [hx.2.1]
    · linarith [hx.2.2]
    · linarith [hx.2.2]
    · linarith [hx.2.1]

theorem dist_lt_of_coord {t z : Tri} {ε : ℝ} (hε : 0 < ε) (hz : ∀ i, z.val i = 0)
    (h : ∀ i, t.val i < ε) : dist t z < ε := by
  rw [Subtype.dist_eq, dist_pi_lt_iff hε]
  intro i
  rw [hz i, Real.dist_eq, sub_zero, abs_of_nonneg (Tri.nonneg t i)]
  exact h i

theorem exists_triod_gap {K O : Set X} (hK : IsPreconnected K) (hKc : IsClosed K)
    (hO : IsOpen O) (hf : Continuous f) (hi : InjOn f K) {b : X} (hb : b ∈ K) (hbO : b ∈ O)
    (hb0 : ∀ i, (f b).val i = 0) (hx : ∀ i, ∃ x ∈ K, 0 < (f x).val i) :
    ∃ G : Gap X 3, G.b = b ∧ G.support ⊆ K ∩ O := by
  obtain ⟨ε, hε, hεO⟩ := exists_radius hKc hO hf hi hb hbO
  choose x hxK hx0 using hx
  obtain ⟨ρ, hρ, hρ'⟩ : ∃ ρ, 0 < ρ ∧ ∀ i, 2 * ρ < min ε ((f (x i)).val i) := by
    have h1 : ∀ i, 0 < min ε ((f (x i)).val i) := fun i ↦ lt_min hε (hx0 i)
    obtain ⟨i₀, hi₀⟩ := Finite.exists_min fun i ↦ min ε ((f (x i)).val i)
    exact ⟨min ε ((f (x i₀)).val i₀) / 3, by linarith [h1 i₀], fun i ↦ by
      linarith [h1 i₀, hi₀ i]⟩
  have hg : ∀ i, Continuous fun x ↦ (f x).val i := fun i ↦ (Tri.continuous_coord i).comp hf
  have hs : ∀ i s, 0 < s → (K ∩ (fun x ↦ (f x).val i) ⁻¹' {s}).Subsingleton := by
    intro i s hs x hx y hy
    have h1 : (f x).val i = s := hx.2
    have h2 : (f y).val i = s := hy.2
    exact hi hx.1 hy.1 (Tri.ext_pos (h1.trans h2.symm) (h1 ▸ hs))
  have hval : ∀ i, ∀ s ∈ Icc 0 (2 * ρ), ∃ x ∈ K, (f x).val i = s := fun i s hs ↦
    hK.intermediate_value hb (hxK i) (hg i).continuousOn
      ⟨(hb0 i).le.trans hs.1, hs.2.trans ((hρ' i).le.trans (min_le_right _ _))⟩
  choose y hyK hy using fun i ↦ hval i ρ ⟨hρ.le, by linarith⟩
  choose q hqK hq using fun i ↦ hval i (2 * ρ) ⟨by linarith, le_rfl⟩
  have hYc : IsClosed (K ∩ {x | ∀ i, (f x).val i ≤ ρ}) := by
    refine hKc.inter ?_
    simp only [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_le (hg i) continuous_const
  have hYp : IsPreconnected (K ∩ {x | ∀ i, (f x).val i ≤ ρ}) := by
    have h1 := isPreconnected_le hK (hg 0) (hs 0 ρ hρ)
    have h2 := isPreconnected_le h1 (hg 1) ((hs 1 ρ hρ).anti
      (inter_subset_inter_left _ inter_subset_left))
    have h3 := isPreconnected_le h2 (hg 2) ((hs 2 ρ hρ).anti (inter_subset_inter_left _
      (inter_subset_left.trans inter_subset_left)))
    convert h3 using 1
    ext z
    refine ⟨fun hz ↦ ⟨⟨⟨hz.1, hz.2 0⟩, hz.2 1⟩, hz.2 2⟩, ?_⟩
    rintro ⟨⟨⟨hz, hz0⟩, hz1⟩, hz2⟩
    refine ⟨hz, fun i ↦ ?_⟩
    fin_cases i
    · exact hz0
    · exact hz1
    · exact hz2
  have hA : ∀ i, y i ∈ K ∩ (fun x ↦ (f x).val i) ⁻¹' Icc ρ (2 * ρ) := fun i ↦
    ⟨hyK i, by rw [mem_preimage, hy i]; exact ⟨le_rfl, by linarith⟩⟩
  refine ⟨⟨K ∩ {x | ∀ i, (f x).val i ≤ ρ}, y, fun i ↦ K ∩ (fun x ↦ (f x).val i) ⁻¹' Icc ρ (2 * ρ),
    b, hYc.isCompact, hYp, fun i ↦ isPreconnected_Icc hK (hg i) (hs _ _ hρ) (hs _ _ (by linarith)),
    fun i ↦ ⟨hyK i, fun j ↦ ?_⟩, hA, fun i z hz hz' ↦ ?_, fun i j hij ↦ ?_, fun i ↦ ?_,
    ⟨hb, fun i ↦ (hb0 i).trans_le hρ.le⟩, fun i h ↦ ?_⟩, rfl, ?_⟩
  · by_cases hij : j = i
    · rw [hij, hy i]
    · rw [Tri.eq_zero hij (hy i ▸ hρ)]
      exact hρ.le
  · exact hs i ρ hρ ⟨hz.1, le_antisymm (hz'.2 i) hz.2.1⟩ ⟨hyK i, hy i⟩
  · refine Set.disjoint_left.2 fun z hz hz' ↦ ?_
    have h1 : ρ ≤ (f z).val i := hz.2.1
    have h2 : ρ ≤ (f z).val j := hz'.2.1
    rw [Tri.eq_zero (Ne.symm hij) (hρ.trans_le h1)] at h2
    exact h2.not_gt hρ
  · refine ⟨y i, hA i, q i, ⟨hqK i, by rw [mem_preimage, hq i]; exact ⟨by linarith, le_rfl⟩⟩,
      fun h ↦ ?_⟩
    have h1 := hy i
    rw [h, hq i] at h1
    linarith
  · have h1 := hy i
    rw [← h, hb0 i] at h1
    exact hρ.ne h1
  · have h4 : ∀ z ∈ K, (∀ i, (f z).val i ≤ 2 * ρ) → z ∈ K ∩ O := fun z hz hz' ↦
      ⟨hz, hεO z hz (dist_lt_of_coord hε hb0 fun i ↦
        (hz' i).trans_lt ((hρ' i).trans_le (min_le_left _ _)))⟩
    refine union_subset (fun z hz ↦ h4 z hz.1 fun i ↦ (hz.2 i).trans (by linarith))
      (iUnion_subset fun i z hz ↦ h4 z hz.1 fun j ↦ ?_)
    by_cases hij : j = i
    · exact hij ▸ hz.2.2
    · rw [Tri.eq_zero hij (hρ.trans_le hz.2.1)]
      linarith

/-! ### Bad points -/

/-- The point `b` is the centre of the set `K`, which has points in all three legs. -/
def Centre (f : X → Tri) (K : Set X) (b : X) : Prop :=
  (∀ i, (f b).val i = 0) ∧ ∀ i, ∃ x ∈ K, 0 < (f x).val i

/-- The point `b` is an inner point of an arc in the set `K`. -/
def Inner (K : Set X) (b : X) : Prop :=
  ∃ (L : Set X) (g : X → ℝ), L ⊆ K ∧ IsPreconnected L ∧ IsClosed L ∧ Continuous g ∧ InjOn g L ∧
    b ∈ L ∧ (∃ x ∈ L, g x < g b) ∧ ∃ x ∈ L, g b < g x

/-- The bad points. -/
def Bad (f : X → Tri) (b : X) : Prop :=
  Centre f (connectedComponent b) b ∨
    Inner (connectedComponent b) b ∧ b ∈ closure (connectedComponent b)ᶜ

theorem Bad.exists_gap (hf : Generic f S ∅) {b : X} (hb : Bad f b) {O : Set X} (hO : IsOpen O)
    (hbO : b ∈ O) : ∃ (n : ℕ) (G : Gap X n), G.b = b ∧ G.support ⊆ connectedComponent b ∩ O ∧
      (3 ≤ n ∨ 2 ≤ n ∧ b ∈ closure (connectedComponent b)ᶜ) := by
  have hc := isClosed_connectedComponent (x := b)
  have hp := isPreconnected_connectedComponent (x := b)
  rcases hb with ⟨h0, h1⟩ | ⟨⟨L, g, hLK, hL, hLc, hg, hgL, hbL, ⟨x, hx, hxb⟩, y, hy, hby⟩, hcl⟩
  · obtain ⟨G, hG, hG'⟩ := exists_triod_gap hp hc hO hf.cont (hf.injOn hp hc)
      mem_connectedComponent hbO h0 h1
    exact ⟨3, G, hG, hG', .inl le_rfl⟩
  · obtain ⟨G, hG, hG'⟩ := exists_linear_gap hL hLc hO hg hgL hbL hbO hx hy hxb hby
    exact ⟨2, G, hG, hG'.trans (inter_subset_inter_left _ hLK), .inr ⟨le_rfl, hcl⟩⟩

omit [CompactSpace X] in
theorem mem_closure_compl_union {b b' : X} (h : b ∈ closure (connectedComponent b)ᶜ) :
    b ∈ closure (connectedComponent b ∪ connectedComponent b')ᶜ := by
  by_cases hbb : b ∈ connectedComponent b'
  · rwa [connectedComponent_eq hbb, union_self]
  · rw [compl_union, inter_comm]
    exact IsOpen.inter_closure (isClosed_connectedComponent (x := b')).isOpen_compl ⟨hbb, h⟩

/-- There is at most one bad point. -/
theorem Bad.eq (h : IsCleavableOver X Tri) (hf : Generic f S ∅) {b b' : X} (hb : Bad f b)
    (hb' : Bad f b') : b = b' := by
  by_contra hne
  obtain ⟨O, O', hO, hO', hbO, hbO', hd⟩ := t2_separation hne
  obtain ⟨n, G, rfl, hG, hn⟩ := hb.exists_gap hf hO hbO
  obtain ⟨n', G', rfl, hG', hn'⟩ := hb'.exists_gap hf hO' hbO'
  refine no_two_gaps h G G' (connectedComponent G.b ∪ connectedComponent G'.b)ᶜ ?_ ?_
    (hd.mono (hG.trans inter_subset_right) (hG'.trans inter_subset_right))
    (hn.imp_right fun h ↦ ⟨h.1, mem_closure_compl_union h.2⟩)
    (hn'.imp_right fun h ↦ ⟨h.1, ?_⟩)
  · exact Set.disjoint_left.2 fun x hx hx' ↦ hx (.inl (hG hx').1)
  · exact Set.disjoint_left.2 fun x hx hx' ↦ hx (.inr (hG' hx').1)
  · rw [union_comm]
    exact mem_closure_compl_union h.2

/-- The centre of a component is not a limit of points outside of the component. -/
theorem Centre.notMem_closure (h : IsCleavableOver X Tri) (hf : Generic f S ∅) {b : X}
    (hb : Centre f (connectedComponent b) b) : b ∉ closure (connectedComponent b)ᶜ := by
  have hc := isClosed_connectedComponent (x := b)
  have hp := isPreconnected_connectedComponent (x := b)
  obtain ⟨G, hG, hG'⟩ := exists_triod_gap hp hc isOpen_univ hf.cont (hf.injOn hp hc)
    mem_connectedComponent (mem_univ b) hb.1 hb.2
  have h1 := not_mem_closure h G (connectedComponent b)ᶜ
    (Set.disjoint_left.2 fun x hx hx' ↦ hx (hG' hx').1)
  rwa [hG] at h1

end TopologyByExample.OpenProblems.Resolved.TriodCleavable
