/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Analysis.Complex.CoveringMap

/-!
# Extendable connectivity functions have the Cantor intermediate value property

Let `F : I² → I` be a connectivity function and `f t = F (t, 0)`. The proof does not go through
peripheral continuity. It rests on two facts about `F`.

* Limits of connected sets of a definite size on which `F` takes values in a closed set `K` are
  again mapped into `K`: the pieces can be joined near a second limit point, far from the first.
* If `F a < k < F b`, then some component of the level set `F ⁻¹' {k}` separates `a` from `b`.
  Otherwise, delete from the square all complementary domains of the components of the level set
  which contain neither `a` nor `b`. What is left, minus the level set, is connected, by the first
  fact and the unicoherence of the square, and this contradicts the intermediate value property.

So for each `k` in the given Cantor set there is a continuum, on which `F = k`, meeting the bottom
edge between `x` and `y`, and of diameter bounded below. The points of the bottom edge lying on
such continua form a closed set which `f` maps onto the Cantor set, so it is uncountable and
contains a Cantor set.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4683

private instance : LocallyPathConnectedSpace I :=
  (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace

/-- The graph of `F` over every connected set is connected. -/
private def Conn (F : I × I → I) : Prop :=
  ∀ C : Set (I × I), IsConnected C → IsConnected ((fun a => (a, F a)) '' C)

private theorem Conn.image {F : I × I → I} (hF : Conn F) {C : Set (I × I)}
    (hC : IsPreconnected C) : IsPreconnected (F '' C) := by
  rcases C.eq_empty_or_nonempty with rfl | hne
  · simpa using isPreconnected_empty
  have := (hF C ⟨hne, hC⟩).isPreconnected.image Prod.snd continuous_snd.continuousOn
  rwa [image_image] at this

private theorem Conn.not_isolated {F : I × I → I} (hF : Conn F) {M U : Set (I × I)} {V : Set I}
    (hM : IsPreconnected M) {q r : I × I} (hq : q ∈ M) (hr : r ∈ M) (hrq : r ≠ q)
    (hU : IsOpen U) (hV : IsOpen V) (hqU : q ∈ U) (hqV : F q ∈ V)
    (h : ∀ z ∈ M, z ∈ U → F z ∈ V → z = q) : False := by
  have hG := (hF M ⟨⟨q, hq⟩, hM⟩).isPreconnected
  obtain ⟨g, ⟨z, hz, rfl⟩, hg1, hg2⟩ := hG (U ×ˢ V) {(q, F q)}ᶜ (hU.prod hV)
    isClosed_singleton.isOpen_compl (by
      rintro _ ⟨z, hz, rfl⟩
      by_cases hzq : z = q
      · subst hzq
        exact Or.inl ⟨hqU, hqV⟩
      · exact Or.inr fun h' => hzq (congrArg Prod.fst h'))
    ⟨(q, F q), ⟨q, hq, rfl⟩, hqU, hqV⟩
    ⟨(r, F r), ⟨r, hr, rfl⟩, fun h' => hrq (congrArg Prod.fst h')⟩
  obtain rfl := h z hz hg1.1 hg1.2
  exact hg2 rfl

private theorem isClosed_component {F : I × I → I} (hF : Conn F) {K : Set I} (hK : IsClosed K)
    (z : I × I) : IsClosed (connectedComponentIn (F ⁻¹' K) z) := by
  by_cases hz : z ∈ F ⁻¹' K
  swap
  · rw [connectedComponentIn_eq_empty hz]
    exact isClosed_empty
  refine isClosed_of_closure_subset fun q hq => ?_
  set C := connectedComponentIn (F ⁻¹' K) z with hC
  have hzC : z ∈ C := mem_connectedComponentIn hz
  have hins : IsPreconnected (insert q C) :=
    isPreconnected_connectedComponentIn.subset_closure (subset_insert _ _)
      (insert_subset hq subset_closure)
  by_cases hzq : z = q
  · exact hzq ▸ hzC
  have hqK : F q ∈ K := by
    by_contra hqK
    refine hF.not_isolated hins (mem_insert _ _) (mem_insert_of_mem _ hzC) hzq isOpen_univ
      hK.isOpen_compl (mem_univ _) hqK fun w hw _ hwK => ?_
    rcases mem_insert_iff.1 hw with rfl | hw
    · rfl
    · exact absurd (connectedComponentIn_subset _ _ hw) hwK
  exact hins.subset_connectedComponentIn (mem_insert_of_mem _ hzC)
    (insert_subset hqK (connectedComponentIn_subset _ _)) (mem_insert _ _)

private theorem isPreconnected_ball (c : I) (δ : ℝ) : IsPreconnected (ball c δ) := by
  refine IsInducing.subtypeVal.isPreconnected_image.1 ?_
  have : (Subtype.val : I → ℝ) '' ball c δ = ball (c : ℝ) δ ∩ Icc 0 1 := by
    ext t
    constructor
    · rintro ⟨s, hs, rfl⟩
      exact ⟨hs, s.property⟩
    · rintro ⟨ht, ht'⟩
      exact ⟨⟨t, ht'⟩, ht, rfl⟩
  rw [this]
  exact ((convex_ball _ _).inter (convex_Icc _ _)).isPreconnected

private theorem isPreconnected_ball_prod (c : I × I) (δ : ℝ) : IsPreconnected (ball c δ) := by
  rw [← ball_prod_same]
  exact (isPreconnected_ball _ _).prod (isPreconnected_ball _ _)

/-- Limits of connected sets of definite size keep their values in closed sets. -/
private theorem limit_mem {F : I × I → I} (hF : Conn F) {K : Set I} (hK : IsClosed K)
    {S : ℕ → Set (I × I)} (hS : ∀ n, IsPreconnected (S n)) {z a b : ℕ → I × I}
    (hz : ∀ n, z n ∈ S n) (ha : ∀ n, a n ∈ S n) (hb : ∀ n, b n ∈ S n) {z0 a0 b0 : I × I}
    (tz : Tendsto z atTop (𝓝 z0)) (ta : Tendsto a atTop (𝓝 a0)) (tb : Tendsto b atTop (𝓝 b0))
    (hab : a0 ≠ b0) (hSK : ∀ᶠ n in atTop, ∀ w ∈ S n, F w ∈ K) : F z0 ∈ K := by
  obtain ⟨r, r0, hr, tr, hr0⟩ : ∃ (r : ℕ → I × I) (r0 : I × I), (∀ n, r n ∈ S n) ∧
      Tendsto r atTop (𝓝 r0) ∧ z0 ≠ r0 := by
    by_cases h : z0 = a0
    · exact ⟨b, b0, hb, tb, h ▸ hab⟩
    · exact ⟨a, a0, ha, ta, h⟩
  set δ := dist z0 r0 / 2 with hδ
  have hδ0 : 0 < δ := by
    have := dist_pos.2 hr0
    positivity
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hSK.and (Metric.tendsto_nhds.1 tr δ hδ0))
  set U : Set (I × I) := ⋃ n, (ball r0 δ ∪ S (n + N))
  have hU : IsPreconnected U := by
    refine isPreconnected_iUnion ⟨r0, mem_iInter.2 fun n => Or.inl (mem_ball_self hδ0)⟩ fun n => ?_
    exact (isPreconnected_ball_prod r0 δ).union (r (n + N)) (hN _ (Nat.le_add_left _ _)).2
      (hr _) (hS _)
  have hzU : z0 ∈ closure U :=
    mem_closure_of_tendsto (tz.comp (tendsto_add_atTop_nat N))
      (Eventually.of_forall fun n => mem_iUnion.2 ⟨n, Or.inr (hz _)⟩)
  have hM : IsPreconnected (insert z0 U) :=
    hU.subset_closure (subset_insert _ _) (insert_subset hzU subset_closure)
  by_contra hzK
  have hr0U : r0 ∈ U := mem_iUnion.2 ⟨0, Or.inl (mem_ball_self hδ0)⟩
  refine hF.not_isolated hM (mem_insert _ _) (mem_insert_of_mem _ hr0U) hr0.symm
    (isOpen_ball (x := z0) (ε := δ)) hK.isOpen_compl (mem_ball_self hδ0) hzK
    fun w hw hwz hwK => ?_
  rcases mem_insert_iff.1 hw with rfl | hw
  · rfl
  obtain ⟨n, hw | hw⟩ := mem_iUnion.1 hw
  · have h1 := dist_triangle_left z0 r0 w
    rw [mem_ball] at hw hwz
    linarith
  · exact absurd ((hN _ (Nat.le_add_left _ _)).1 w hw) hwK

/-- The complement of a small square is connected. -/
private theorem isPreconnected_compl_closedBall (c : I × I) {ρ : ℝ} (hρ : ρ < 1 / 2) :
    IsPreconnected (closedBall c ρ)ᶜ := by
  have far : ∀ d : I, ∃ e : I, ρ < dist e d := by
    intro d
    by_contra! h
    have h1 := dist_triangle_right (0 : I) 1 d
    have h2 : dist (0 : I) 1 = 1 := by
      rw [Subtype.dist_eq]
      norm_num
    linarith [h 0, h 1]
  obtain ⟨e1, he1⟩ := far c.1
  obtain ⟨e2, he2⟩ := far c.2
  have mem : ∀ p : I × I, p ∈ (closedBall c ρ)ᶜ ↔ ρ < dist p.1 c.1 ∨ ρ < dist p.2 c.2 := by
    intro p
    rw [mem_compl_iff, mem_closedBall, not_le, Prod.dist_eq, lt_max_iff]
  refine isPreconnected_of_forall (e1, e2) fun p hp => ?_
  rcases (mem p).1 hp with h | h
  · refine ⟨{p.1} ×ˢ univ ∪ univ ×ˢ {e2}, ?_, Or.inr ⟨mem_univ _, rfl⟩,
      Or.inl ⟨rfl, mem_univ _⟩, ?_⟩
    · rintro q (⟨hq, -⟩ | ⟨-, hq⟩)
      · exact (mem q).2 (Or.inl (by rwa [mem_singleton_iff.1 hq]))
      · exact (mem q).2 (Or.inr (by rwa [mem_singleton_iff.1 hq]))
    · exact (isPreconnected_singleton.prod isPreconnected_univ).union (p.1, e2)
        ⟨rfl, mem_univ _⟩ ⟨mem_univ _, rfl⟩ (isPreconnected_univ.prod isPreconnected_singleton)
  · refine ⟨univ ×ˢ {p.2} ∪ {e1} ×ˢ univ, ?_, Or.inr ⟨rfl, mem_univ _⟩,
      Or.inl ⟨mem_univ _, rfl⟩, ?_⟩
    · rintro q (⟨-, hq⟩ | ⟨hq, -⟩)
      · exact (mem q).2 (Or.inr (by rwa [mem_singleton_iff.1 hq]))
      · exact (mem q).2 (Or.inl (by rwa [mem_singleton_iff.1 hq]))
    · exact (isPreconnected_univ.prod isPreconnected_singleton).union (e1, p.2)
        ⟨mem_univ _, rfl⟩ ⟨rfl, mem_univ _⟩ (isPreconnected_singleton.prod isPreconnected_univ)

private theorem eq_of_exp {g : I × I → ℝ} {S : Set (I × I)} (hS : IsPreconnected S)
    (hg : ContinuousOn g S) (h : ∀ z ∈ S, Circle.exp (g z) = 1) {a b : I × I} (ha : a ∈ S)
    (hb : b ∈ S) : g a = g b := by
  have key : ∀ a ∈ S, ∀ b ∈ S, ¬ g a < g b := by
    intro a ha b hb hab
    obtain ⟨m, hm⟩ := Circle.exp_eq_one.1 (h a ha)
    obtain ⟨n, hn⟩ := Circle.exp_eq_one.1 (h b hb)
    have hπ := Real.pi_pos
    have hmn : m < n := by
      rw [hm, hn] at hab
      exact_mod_cast lt_of_mul_lt_mul_right hab (by positivity)
    have hstep : (m : ℝ) + 1 ≤ n := by exact_mod_cast hmn
    have : g a + Real.pi ∈ Icc (g a) (g b) := by
      refine ⟨by linarith, ?_⟩
      rw [hm, hn]
      nlinarith
    obtain ⟨z, hz, hzg⟩ := hS.intermediate_value ha hb hg this
    obtain ⟨j, hj⟩ := Circle.exp_eq_one.1 (h z hz)
    have : (2 * j : ℝ) = 2 * m + 1 := by
      have : (2 * j : ℝ) * Real.pi = (2 * m + 1) * Real.pi := by
        rw [hzg, hm] at hj
        linear_combination -hj
      exact mul_right_cancel₀ hπ.ne' this
    have : 2 * j = 2 * m + 1 := by exact_mod_cast this
    lia
  exact le_antisymm (not_lt.1 (key b hb a ha)) (not_lt.1 (key a ha b hb))

/-- Janiszewski's theorem for the square. -/
private theorem janiszewski {E₁ E₂ : Set (I × I)} (h₁ : IsClosed E₁) (h₂ : IsClosed E₂)
    (hd : Disjoint E₁ E₂) {a b : I × I} (c₁ : b ∈ connectedComponentIn E₁ᶜ a)
    (c₂ : b ∈ connectedComponentIn E₂ᶜ a) : b ∈ connectedComponentIn (E₁ ∪ E₂)ᶜ a := by
  by_contra hbO
  have ha₁ : a ∈ E₁ᶜ := connectedComponentIn_nonempty_iff.1 ⟨b, c₁⟩
  have ha₂ : a ∈ E₂ᶜ := connectedComponentIn_nonempty_iff.1 ⟨b, c₂⟩
  have ha : a ∈ (E₁ ∪ E₂)ᶜ := by
    rw [compl_union]
    exact ⟨ha₁, ha₂⟩
  set W := (E₁ ∪ E₂)ᶜ with hW
  have hWo : IsOpen W := (h₁.union h₂).isOpen_compl
  set O := connectedComponentIn W a with hO
  have haO : a ∈ O := mem_connectedComponentIn ha
  have hfr : ∀ z ∈ frontier O, z ∈ E₁ ∨ z ∈ E₂ := by
    intro z hz
    rw [hWo.connectedComponentIn.frontier_eq] at hz
    by_contra h
    have hzW : z ∈ W := h
    obtain ⟨w, hw1, hw2⟩ := mem_closure_iff.1 hz.1 _ hWo.connectedComponentIn
      (mem_connectedComponentIn hzW)
    refine hz.2 ?_
    rw [connectedComponentIn_eq hw2, ← connectedComponentIn_eq hw1]
    exact mem_connectedComponentIn hzW
  obtain ⟨u, hu0, hu1, -⟩ := exists_continuous_zero_one_of_isClosed h₂ h₁ hd.symm
  set θ : I × I → ℝ := fun z => 2 * Real.pi * u z with hθ
  have θc : Continuous θ := continuous_const.mul u.continuous
  have θ₂ : ∀ z ∈ E₂, θ z = 0 := fun z hz => by
    simp [hθ, hu0 hz]
  have θ₁ : ∀ z ∈ E₁, θ z = 2 * Real.pi := fun z hz => by
    simp [hθ, hu1 hz]
  classical
  have hc : Continuous (O.piecewise (fun z => Circle.exp (θ z)) fun _ => 1) := by
    refine continuous_piecewise (fun z hz => ?_) (Circle.exp.continuous.comp θc).continuousOn
      continuousOn_const
    rcases hfr z hz with h | h
    · rw [θ₁ z h, Circle.exp_two_pi]
    · rw [θ₂ z h, Circle.exp_zero]
  have : ContractibleSpace I := (convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩
  obtain ⟨g, ⟨-, hg⟩, -⟩ := Circle.isCoveringMap_exp.existsUnique_continuousMap_lifts
    ⟨_, hc⟩ a (θ a) (by simp [haO])
  have hge : ∀ z, Circle.exp (g z) = O.piecewise (fun z => Circle.exp (θ z)) (fun _ => 1) z :=
    fun z => congrFun hg z
  have side : ∀ (E : Set (I × I)) (v : ℝ), Circle.exp v = 1 → b ∈ connectedComponentIn Eᶜ a →
      (∀ z ∈ Eᶜ, z ∈ frontier O → θ z = v) → g a - θ a = g b - v := by
    intro E v hv hc hfrv
    have haE : a ∈ Eᶜ := connectedComponentIn_nonempty_iff.1 ⟨b, hc⟩
    have hsub := connectedComponentIn_subset Eᶜ a
    have cont : ContinuousOn (fun z => g z - O.piecewise θ (fun _ => v) z)
        (connectedComponentIn Eᶜ a) := by
      refine g.continuous.continuousOn.sub (ContinuousOn.piecewise (fun z hz => ?_)
        θc.continuousOn continuousOn_const)
      exact hfrv z (hsub hz.1) hz.2
    have := eq_of_exp isPreconnected_connectedComponentIn cont (fun z _ => ?_)
      (mem_connectedComponentIn haE) hc
    · simpa [haO, hbO] using this
    · rw [sub_eq_add_neg, Circle.exp_add, Circle.exp_neg, hge]
      by_cases hz : z ∈ O
      · simp [hz]
      · simp [hz, hv]
  have e₁ := side E₁ 0 Circle.exp_zero c₁ fun z hz hzf => θ₂ z ((hfr z hzf).resolve_left hz)
  have e₂ := side E₂ (2 * Real.pi) Circle.exp_two_pi c₂ fun z hz hzf =>
    θ₁ z ((hfr z hzf).resolve_right hz)
  have := Real.pi_pos
  linarith

/-- A closed set separating two points of the square has a component which does. -/
private theorem separating_component {T : Set (I × I)} (hT : IsClosed T) {a b : I × I}
    (ha : a ∉ T) (hsep : b ∉ connectedComponentIn Tᶜ a) :
    ∃ z ∈ T, b ∉ connectedComponentIn (connectedComponentIn T z)ᶜ a := by
  set 𝒮 : Set (Set (I × I)) :=
    {T' | T' ⊆ T ∧ IsClosed T' ∧ b ∉ connectedComponentIn T'ᶜ a} with h𝒮
  obtain ⟨m, hmT, hm⟩ := zorn_superset_nonempty 𝒮 (fun c hc hch hne => by
    refine ⟨⋂₀ c, ⟨?_, isClosed_sInter fun s hs => (hc hs).2.1, fun h => ?_⟩,
      fun s hs => sInter_subset_of_mem hs⟩
    · obtain ⟨s, hs⟩ := hne
      exact (sInter_subset_of_mem hs).trans (hc hs).1
    have hop : IsOpen (⋂₀ c)ᶜ := (isClosed_sInter fun s hs => (hc hs).2.1).isOpen_compl
    have haI : a ∈ (⋂₀ c)ᶜ := connectedComponentIn_nonempty_iff.1 ⟨b, h⟩
    have hpc : IsPathConnected (connectedComponentIn (⋂₀ c)ᶜ a) :=
      hop.connectedComponentIn.isConnected_iff_isPathConnected.1
        (isConnected_connectedComponentIn_iff.2 haI)
    obtain ⟨γ, hγ⟩ := hpc.joinedIn a (mem_connectedComponentIn haI) b h
    have : Nonempty c := hne.to_subtype
    obtain ⟨⟨s, hs⟩, hsγ⟩ := (isCompact_range γ.continuous).elim_directed_cover
      (fun s : c => (s : Set (I × I))ᶜ) (fun s => (hc s.property).2.1.isOpen_compl) (by
        rintro _ ⟨t, rfl⟩
        have := connectedComponentIn_subset _ _ (hγ t)
        rw [mem_compl_iff, mem_sInter] at this
        push Not at this
        obtain ⟨s, hs, h⟩ := this
        exact mem_iUnion.2 ⟨⟨s, hs⟩, h⟩) (by
        rintro ⟨s, hs⟩ ⟨t, ht⟩
        rcases hch.total hs ht with h | h
        · exact ⟨⟨s, hs⟩, Subset.rfl, compl_subset_compl.2 h⟩
        · exact ⟨⟨t, ht⟩, compl_subset_compl.2 h, Subset.rfl⟩)
    refine (hc hs).2.2 ?_
    exact (isPreconnected_range γ.continuous).subset_connectedComponentIn
      ⟨0, γ.source⟩ hsγ ⟨1, γ.target⟩) T ⟨Subset.rfl, hT, hsep⟩
  obtain ⟨hmsub, hmc, hmsep⟩ := hm.prop
  have ham : a ∉ m := fun h => ha (hmsub h)
  have hmpre : IsPreconnected m := by
    rw [isPreconnected_iff_subset_of_fully_disjoint_closed hmc]
    intro u v hu hv hcov hd
    by_contra! h
    obtain ⟨h1, h2⟩ := h
    have small : ∀ e : Set (I × I), IsClosed e → ¬ m ⊆ e →
        b ∈ connectedComponentIn (m ∩ e)ᶜ a := by
      intro e he hme
      by_contra hcon
      exact hme ((hm.2 (y := m ∩ e) ⟨inter_subset_left.trans hmsub, hmc.inter he, hcon⟩
        inter_subset_left).trans inter_subset_right)
    have := janiszewski (hmc.inter hu) (hmc.inter hv)
      (hd.mono inter_subset_right inter_subset_right) (small u hu h1) (small v hv h2)
    rw [← inter_union_distrib_left, inter_eq_left.2 hcov] at this
    exact hmsep this
  obtain ⟨z, hz⟩ : m.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    intro h
    apply hmsep
    rw [h, compl_empty, connectedComponentIn_univ, PreconnectedSpace.connectedComponent_eq_univ]
    exact mem_univ _
  refine ⟨z, hmsub hz, fun h => hmsep ?_⟩
  exact connectedComponentIn_mono a
    (compl_subset_compl.2 (hmpre.subset_connectedComponentIn hz hmsub)) h

/-- The frontier of a union of complementary domains, of components of a level set, which meet a
closed set `T₀` lies in the level set, if the rest of `T₀` does. -/
private theorem frontier_domains {F : I × I → I} (hF : Conn F) {a b : I × I} {k : I} (hab : a ≠ b)
    {T₀ : Set (I × I)} (hT₀c : IsClosed T₀) {𝒟' : Set (Set (I × I) × Set (I × I))}
    (h𝒟' : ∀ p ∈ 𝒟', (∃ z ∈ F ⁻¹' {k}, ∃ w, p.1 = connectedComponentIn (F ⁻¹' {k}) z ∧
      p.2 = connectedComponentIn p.1ᶜ w ∧ a ∉ p.2 ∧ b ∉ p.2) ∧ (p.2 ∩ T₀).Nonempty)
    (hR'o : IsOpen (⋃ p ∈ 𝒟', p.2)) (hdiff : T₀ \ (⋃ p ∈ 𝒟', p.2) ⊆ F ⁻¹' {k}) :
    frontier (⋃ p ∈ 𝒟', p.2) ⊆ F ⁻¹' {k} := by
  set M := F ⁻¹' {k} with hM
  set R' : Set (I × I) := ⋃ p ∈ 𝒟', p.2 with hR'
  intro q hq
  rw [hR'o.frontier_eq] at hq
  obtain ⟨y, hy, ty⟩ := mem_closure_iff_seq_limit.1 hq.1
  have data : ∀ n, ∃ p ∈ 𝒟', y n ∈ p.2 := fun n => by
    simpa only [hR', mem_iUnion₂, exists_prop] using hy n
  choose p hp hyp using data
  choose s hsp hsT using fun n => (h𝒟' _ (hp n)).2
  choose z hzM w hC hD haD hbD using fun n => (h𝒟' _ (hp n)).1
  have hqD : ∀ n, q ∉ (p n).2 := fun n h => hq.2 (mem_iUnion₂.2 ⟨p n, hp n, h⟩)
  -- points of the boundaries of these domains accumulate at `q`
  have hbd : ∀ n, ∃ r ∈ (p n).1, dist r q ≤ dist (y n) q := by
    intro n
    by_contra! h
    have hsub : closedBall q (dist (y n) q) ⊆ (p n).1ᶜ := fun r hr hrC =>
      (h r hrC).not_ge hr
    have hball : IsPreconnected (closedBall q (dist (y n) q)) := by
      have : closedBall q (dist (y n) q) =
          closedBall q.1 (dist (y n) q) ×ˢ closedBall q.2 (dist (y n) q) :=
        (closedBall_prod_same _ _ _).symm
      rw [this]
      have h1 : ∀ (e : I) (t : ℝ), IsPreconnected (closedBall e t) := by
        intro e t
        refine IsInducing.subtypeVal.isPreconnected_image.1 ?_
        have : (Subtype.val : I → ℝ) '' closedBall e t = closedBall (e : ℝ) t ∩ Icc 0 1 := by
          ext x
          constructor
          · rintro ⟨s, hs, rfl⟩
            exact ⟨hs, s.property⟩
          · rintro ⟨hx, hx'⟩
            exact ⟨⟨x, hx'⟩, hx, rfl⟩
        rw [this]
        exact ((convex_closedBall _ _).inter (convex_Icc _ _)).isPreconnected
      exact (h1 _ _).prod (h1 _ _)
    have h2 := hball.subset_connectedComponentIn (x := y n) (mem_closedBall.2 le_rfl) hsub
    have h3 : (p n).2 = connectedComponentIn (p n).1ᶜ (y n) := by
      have := hyp n
      rw [hD n] at this ⊢
      exact connectedComponentIn_eq this
    exact hqD n (h3 ▸ h2 (mem_closedBall_self dist_nonneg))
  choose r hrC hrq using hbd
  have tr : Tendsto r atTop (𝓝 q) := by
    rw [tendsto_iff_dist_tendsto_zero]
    exact squeeze_zero (fun _ => dist_nonneg) hrq (tendsto_iff_dist_tendsto_zero.1 ty)
  have hCpre : ∀ n, IsPreconnected (p n).1 := fun n => by
    rw [hC n]
    exact isPreconnected_connectedComponentIn
  have hCM : ∀ n, (p n).1 ⊆ M := fun n => by
    rw [hC n]
    exact connectedComponentIn_subset _ _
  by_cases hbig : ∃ ρ > 0, ∃ᶠ n in atTop, ∃ e ∈ (p n).1, ρ ≤ dist e (r n)
  · obtain ⟨ρ, hρ, hfreq⟩ := hbig
    obtain ⟨φ, hφ, he⟩ := extraction_of_frequently_atTop hfreq
    choose e heC hed using he
    obtain ⟨e0, -, ψ, hψ, te⟩ := isCompact_univ.tendsto_subseq (x := e) fun _ => mem_univ _
    have tr' : Tendsto (fun n => r (φ (ψ n))) atTop (𝓝 q) :=
      tr.comp (hφ.comp hψ).tendsto_atTop
    have hne : q ≠ e0 := by
      have : ρ ≤ dist e0 q :=
        ge_of_tendsto' (te.dist tr') fun n => hed (ψ n)
      rintro rfl
      rw [dist_self] at this
      exact hρ.not_ge this
    exact limit_mem hF isClosed_singleton (S := fun n => (p (φ (ψ n))).1) (fun n => hCpre _)
      (z := fun n => r (φ (ψ n))) (a := fun n => r (φ (ψ n))) (b := fun n => e (ψ n))
      (fun n => hrC _) (fun n => hrC _) (fun n => heC _) tr' tr' te hne
      (Eventually.of_forall fun n w hw => hCM _ hw)
  · push Not at hbig
    obtain ⟨t, -, φ, hφ, ts⟩ := isCompact_univ.tendsto_subseq (x := s) fun _ => mem_univ _
    have htT : t ∈ T₀ :=
      hT₀c.mem_of_tendsto ts (Eventually.of_forall fun n => hsT _)
    have hqt : q = t := by
      refine dist_le_zero.1 (le_of_forall_pos_le_add fun ε hε => ?_)
      rw [zero_add]
      have h4 := dist_pos.2 hab
      set ρ := min (ε / 4) (min (dist a b / 3) (1 / 4)) with hρ
      have hρ0 : 0 < ρ := lt_min (by positivity) (lt_min (by positivity) (by norm_num))
      have hρε : ρ ≤ ε / 4 := min_le_left _ _
      have hρab : ρ ≤ dist a b / 3 := (min_le_right _ _).trans (min_le_left _ _)
      have hρh : ρ < 1 / 2 :=
        ((min_le_right _ _).trans (min_le_right _ _)).trans_lt (by norm_num)
      have small : ∀ᶠ n in atTop, dist (y n) (s n) ≤ ε / 2 := by
        refine (hbig ρ hρ0).mono fun n hn => ?_
        have hsub : (closedBall (r n) ρ)ᶜ ⊆ (p n).1ᶜ :=
          compl_subset_compl.2 fun e he => mem_closedBall.2 (hn e he).le
        have hin : (p n).2 ⊆ closedBall (r n) ρ := by
          intro g hg
          by_contra hgb
          have h5 := (isPreconnected_compl_closedBall (r n) hρh).subset_connectedComponentIn
            (x := g) hgb hsub
          have h6 : (p n).2 = connectedComponentIn (p n).1ᶜ g := by
            rw [hD n] at hg ⊢
            exact connectedComponentIn_eq hg
          have h7 : a ∈ closedBall (r n) ρ := by
            by_contra h
            exact haD n (h6 ▸ h5 h)
          have h8 : b ∈ closedBall (r n) ρ := by
            by_contra h
            exact hbD n (h6 ▸ h5 h)
          have h9 := dist_triangle_right a b (r n)
          rw [mem_closedBall] at h7 h8
          linarith
        have h1 := hin (hyp n)
        have h2 := hin (hsp n)
        rw [mem_closedBall] at h1 h2
        have := dist_triangle_right (y n) (s n) (r n)
        linarith
      have := le_of_tendsto ((ty.comp hφ.tendsto_atTop).dist ts)
        (hφ.tendsto_atTop.eventually small)
      linarith
    subst hqt
    refine hdiff ⟨htT, hq.2⟩

/-- Some component of a level set separates points on opposite sides of the level. -/
private theorem level_separates {F : I × I → I} (hF : Conn F) {a b : I × I} {k : I}
    (ha : F a < k) (hb : k < F b) :
    ∃ z, F z = k ∧ b ∉ connectedComponentIn (connectedComponentIn (F ⁻¹' {k}) z)ᶜ a := by
  by_contra! hcon
  set M := F ⁻¹' {k} with hM
  have haM : a ∉ M := ha.ne
  have hbM : b ∉ M := hb.ne'
  have hab : a ≠ b := fun h => by
    rw [h] at ha
    exact lt_asymm ha hb
  have cl : ∀ z, IsClosed (connectedComponentIn M z) := isClosed_component hF isClosed_singleton
  have aC : ∀ z, a ∈ (connectedComponentIn M z)ᶜ := fun z h =>
    haM (connectedComponentIn_subset _ _ h)
  -- the complementary domains of components of the level set which miss `a` and `b`
  set 𝒟 : Set (Set (I × I) × Set (I × I)) := {p | ∃ z ∈ M, ∃ w,
    p.1 = connectedComponentIn M z ∧ p.2 = connectedComponentIn p.1ᶜ w ∧ a ∉ p.2 ∧ b ∉ p.2} with h𝒟
  set R : Set (I × I) := ⋃ p ∈ 𝒟, p.2 with hR
  set N : Set (I × I) := (M ∪ R)ᶜ with hN
  have haR : a ∉ R := by
    simp only [hR, mem_iUnion, not_exists]
    rintro p ⟨z, -, w, -, -, h, -⟩
    exact h
  have hbR : b ∉ R := by
    simp only [hR, mem_iUnion, not_exists]
    rintro p ⟨z, -, w, -, -, -, h⟩
    exact h
  have haN : a ∈ N := fun h => h.elim haM haR
  have hbN : b ∈ N := fun h => h.elim hbM hbR
  have hNpre : IsPreconnected N := by
    intro V W hV hW hcov ⟨c, hcN, hcV⟩ ⟨d, hdN, hdW⟩
    by_contra hemp
    set V' := V \ closure (W ∩ N)
    set W' := W \ closure (V ∩ N)
    -- shrink `V` and `W` to disjoint open sets covering `N`
    have sepV : ∀ z ∈ N, z ∈ V → z ∉ closure (W ∩ N) := by
      intro z hz hzV hzc
      obtain ⟨y, hyV, hyW, hyN⟩ := mem_closure_iff.1 hzc V hV hzV
      exact hemp ⟨y, hyN, hyV, hyW⟩
    have sepW : ∀ z ∈ N, z ∈ W → z ∉ closure (V ∩ N) := by
      intro z hz hzW hzc
      obtain ⟨y, hyW, hyV, hyN⟩ := mem_closure_iff.1 hzc W hW hzW
      exact hemp ⟨y, hyN, hyV, hyW⟩
    have hsn : SeparatedNhds (V ∩ N) (W ∩ N) := by
      refine separatedNhds_iff_disjoint.2 (completely_normal ?_ ?_)
      · exact disjoint_left.2 fun z hz h => sepW z h.2 h.1 hz
      · exact disjoint_left.2 fun z hz h => sepV z hz.2 hz.1 h
    obtain ⟨A, B, hA, hB, hVA, hWB, hAB⟩ := hsn
    set T₀ := (A ∪ B)ᶜ with hT₀
    have hT₀c : IsClosed T₀ := (hA.union hB).isClosed_compl
    have hNAB : N ⊆ A ∪ B := fun z hz =>
      (hcov hz).imp (fun h => hVA ⟨h, hz⟩) (fun h => hWB ⟨h, hz⟩)
    have hT₀N : T₀ ⊆ M ∪ R := fun z hz => by
      by_contra h
      exact hz (hNAB h)
    have hcA : c ∈ A := hVA ⟨hcV, hcN⟩
    have hdB : d ∈ B := hWB ⟨hdW, hdN⟩
    have hsep₀ : d ∉ connectedComponentIn T₀ᶜ c := by
      intro h
      rw [hT₀, compl_compl] at h
      have hsub : connectedComponentIn (A ∪ B) c ⊆ A :=
        isPreconnected_connectedComponentIn.subset_left_of_subset_union hA hB hAB
          (connectedComponentIn_subset _ _)
          ⟨c, mem_connectedComponentIn (Or.inl hcA), hcA⟩
      exact disjoint_left.1 hAB (hsub h) hdB
    set 𝒟' := {p ∈ 𝒟 | (p.2 ∩ T₀).Nonempty} with h𝒟'
    set R' : Set (I × I) := ⋃ p ∈ 𝒟', p.2 with hR'
    have hR'R : R' ⊆ R := biUnion_subset_biUnion_left fun p hp => hp.1
    have hR'o : IsOpen R' := by
      refine isOpen_biUnion fun p hp => ?_
      obtain ⟨z, -, w, h1, h2, -, -⟩ := hp.1
      rw [h2, h1]
      exact (cl z).isOpen_compl.connectedComponentIn
    have hdiff : T₀ \ R' ⊆ M := by
      rintro z ⟨hz, hzR⟩
      refine (hT₀N hz).resolve_right fun h => hzR ?_
      obtain ⟨p, hp, hzp⟩ := mem_iUnion₂.1 h
      exact mem_iUnion₂.2 ⟨p, ⟨hp, z, hzp, hz⟩, hzp⟩
    have hfr : frontier R' ⊆ M := by
      refine frontier_domains hF hab hT₀c (𝒟' := 𝒟') (fun p hp => ⟨hp.1, hp.2⟩) hR'o hdiff
    set T := T₀ \ R' ∪ frontier R'
    have hTM : T ⊆ M := union_subset hdiff hfr
    have hTc : IsClosed T := (hT₀c.sdiff hR'o).union isClosed_frontier
    have hcT : c ∉ T := fun h => hcN (Or.inl (hTM h))
    have hsep : d ∉ connectedComponentIn Tᶜ c := by
      intro h
      apply hsep₀
      set O := connectedComponentIn Tᶜ c with hO
      have hcO : c ∈ O := mem_connectedComponentIn hcT
      have hOT : O ⊆ Tᶜ := connectedComponentIn_subset _ _
      have hcR : c ∉ closure R' := by
        intro hc
        have : c ∈ frontier R' := by
          rw [hR'o.frontier_eq]
          exact ⟨hc, fun h => hcN (Or.inr (hR'R h))⟩
        exact hcT (Or.inr this)
      have hOR : O ⊆ (closure R')ᶜ := by
        refine isPreconnected_connectedComponentIn.subset_left_of_subset_union
          isClosed_closure.isOpen_compl hR'o
          (disjoint_compl_left.mono_right subset_closure) (fun z hz => ?_) ⟨c, hcO, hcR⟩
        by_cases hzR : z ∈ R'
        · exact Or.inr hzR
        · refine Or.inl fun hzc => hOT hz (Or.inr ?_)
          rw [hR'o.frontier_eq]
          exact ⟨hzc, hzR⟩
      have hOT₀ : O ⊆ T₀ᶜ := fun z hz hzT =>
        hOT hz (Or.inl ⟨hzT, fun h => hOR hz (subset_closure h)⟩)
      exact isPreconnected_connectedComponentIn.subset_connectedComponentIn hcO hOT₀ h
    obtain ⟨z, hz, hzsep⟩ := separating_component hTc hcT hsep
    have hsubz : connectedComponentIn T z ⊆ connectedComponentIn M z :=
      isPreconnected_connectedComponentIn.subset_connectedComponentIn
        (mem_connectedComponentIn hz) ((connectedComponentIn_subset _ _).trans hTM)
    have hCsep : d ∉ connectedComponentIn (connectedComponentIn M z)ᶜ c := fun h =>
      hzsep (connectedComponentIn_mono c (compl_subset_compl.2 hsubz) h)
    have dom : ∀ e ∈ N, e ∉ connectedComponentIn (connectedComponentIn M z)ᶜ a → False := by
      intro e heN he
      have heC : e ∈ (connectedComponentIn M z)ᶜ := fun h =>
        heN (Or.inl (connectedComponentIn_subset _ _ h))
      refine heN (Or.inr (mem_iUnion₂.2 ⟨(connectedComponentIn M z,
        connectedComponentIn (connectedComponentIn M z)ᶜ e), ?_,
        mem_connectedComponentIn heC⟩))
      refine ⟨z, hTM hz, e, rfl, rfl, fun h => he ?_, fun h => he ?_⟩
      · rw [← connectedComponentIn_eq h]
        exact mem_connectedComponentIn heC
      · rw [connectedComponentIn_eq (hcon z (hTM hz)), ← connectedComponentIn_eq h]
        exact mem_connectedComponentIn heC
    refine dom c hcN fun hc => dom d hdN fun hd => hCsep ?_
    rw [← connectedComponentIn_eq hc]
    exact hd
  have himg := hF.image hNpre
  have hk : k ∈ F '' N :=
    himg.ordConnected.out ⟨a, haN, rfl⟩ ⟨b, hbN, rfl⟩ ⟨ha.le, hb.le⟩
  obtain ⟨z, hz, hzk⟩ := hk
  exact hz (Or.inl hzk)

/-- The point of the bottom edge above `t`. -/
private def bot (t : I) : I × I := (t, 0)

private theorem continuous_bot : Continuous bot := continuous_id.prodMk continuous_const

/-- The values of `F` on a segment of the bottom edge form an interval. -/
private theorem darboux {F : I × I → I} (hF : Conn F) (u v c : I) (h1 : F (bot u) ≤ c)
    (h2 : c ≤ F (bot v)) : ∃ w ∈ uIcc u v, F (bot w) = c := by
  have := hF.image (isPreconnected_uIcc.image bot continuous_bot.continuousOn (s := uIcc u v))
  have hc : c ∈ F '' (bot '' uIcc u v) :=
    this.ordConnected.out ⟨_, ⟨u, left_mem_uIcc, rfl⟩, rfl⟩ ⟨_, ⟨v, right_mem_uIcc, rfl⟩, rfl⟩
      ⟨h1, h2⟩
  obtain ⟨_, ⟨w, hw, rfl⟩, h⟩ := hc
  exact ⟨w, hw, h⟩

private theorem sub_Icc {x y u v : I} (hu : u ∈ Icc x y) (hv : v ∈ Icc x y) :
    uIcc u v ⊆ Icc x y :=
  ordConnected_Icc.uIcc_subset hu hv

/-- A separating component of a level set crosses the bottom edge. -/
private theorem cross {F : I × I → I} (hF : Conn F) {x y u v k : I} (hu : u ∈ Icc x y)
    (hv : v ∈ Icc x y) (h1 : F (bot u) < k) (h2 : k < F (bot v)) :
    ∃ (C : Set (I × I)) (w : I), IsPreconnected C ∧ (∀ z ∈ C, F z = k) ∧
      bot v ∉ connectedComponentIn Cᶜ (bot u) ∧ w ∈ Icc x y ∧ bot w ∈ C := by
  obtain ⟨z, -, hz⟩ := level_separates hF h1 h2
  set C := connectedComponentIn (F ⁻¹' {k}) z
  obtain ⟨w, hw, hwC⟩ : ∃ w ∈ uIcc u v, bot w ∈ C := by
    by_contra! h
    refine hz ((isPreconnected_uIcc.image bot continuous_bot.continuousOn
      (s := uIcc u v)).subset_connectedComponentIn ⟨u, left_mem_uIcc, rfl⟩ ?_
        ⟨v, right_mem_uIcc, rfl⟩)
    rintro _ ⟨w, hw, rfl⟩
    exact h w hw
  exact ⟨C, w, isPreconnected_connectedComponentIn, fun _ h => connectedComponentIn_subset _ _ h,
    hz, sub_Icc hu hv hw, hwC⟩

/-- A nondegenerate continuum, meeting the bottom edge, on which `F` is constant. -/
private theorem guard {F : I × I → I} (hF : Conn F) {x y u v c₁ c₂ : I} (hu : u ∈ Icc x y)
    (hv : v ∈ Icc x y) (h1 : F (bot u) ≤ c₁) (h12 : c₁ < c₂) (h2 : c₂ ≤ F (bot v)) :
    ∃ (C : Set (I × I)) (w : I) (p : I × I) (c : I), IsPreconnected C ∧
      (∀ z ∈ C, F z = c) ∧ c₁ < c ∧ c < c₂ ∧ w ∈ Icc x y ∧ bot w ∈ C ∧ p ∈ C ∧ p ≠ bot w := by
  obtain ⟨u', hu', e1⟩ := darboux hF u v c₁ h1 (h12.le.trans h2)
  obtain ⟨v', hv', e2⟩ := darboux hF u v c₂ (h1.trans h12.le) h2
  obtain ⟨c, hc1, hc2⟩ := exists_between h12
  obtain ⟨C, w, hCp, hCc, hsep, hw, hwC⟩ := cross hF (sub_Icc hu hv hu') (sub_Icc hu hv hv')
    (k := c) (e1 ▸ hc1) (e2 ▸ hc2)
  have hu'C : bot u' ∉ C := fun h => by
    rw [← e1, hCc _ h] at hc1
    exact lt_irrefl _ hc1
  have hv'C : bot v' ∉ C := fun h => by
    rw [← e2, hCc _ h] at hc2
    exact lt_irrefl _ hc2
  obtain ⟨p, hp, hpw⟩ : ∃ p ∈ C, p ≠ bot w := by
    by_contra! h
    have d1 : 0 < dist (bot u') (bot w) := dist_pos.2 fun h' => hu'C (h' ▸ hwC)
    have d2 : 0 < dist (bot v') (bot w) := dist_pos.2 fun h' => hv'C (h' ▸ hwC)
    set ρ := min (min (dist (bot u') (bot w) / 2) (dist (bot v') (bot w) / 2)) (1 / 4) with hρ
    have hρ0 : 0 < ρ := lt_min (lt_min (by positivity) (by positivity)) (by norm_num)
    have hρh : ρ < 1 / 2 := (min_le_right _ _).trans_lt (by norm_num)
    have hρ1 : ρ ≤ dist (bot u') (bot w) / 2 := (min_le_left _ _).trans (min_le_left _ _)
    have hρ2 : ρ ≤ dist (bot v') (bot w) / 2 := (min_le_left _ _).trans (min_le_right _ _)
    have hsub : (closedBall (bot w) ρ)ᶜ ⊆ Cᶜ := compl_subset_compl.2 fun z hz => by
      rw [h z hz]
      exact mem_closedBall_self hρ0.le
    have m1 : bot u' ∈ (closedBall (bot w) ρ)ᶜ := by
      rw [mem_compl_iff, mem_closedBall, not_le]
      linarith
    have m2 : bot v' ∈ (closedBall (bot w) ρ)ᶜ := by
      rw [mem_compl_iff, mem_closedBall, not_le]
      linarith
    exact hsep ((isPreconnected_compl_closedBall _ hρh).subset_connectedComponentIn m1 hsub m2)
  exact ⟨C, w, p, c, hCp, hCc, hc1, hc2, hw, hwC, hp, hpw⟩

/-- The points of the bottom edge through which a large level continuum passes. -/
private def marks (F : I × I → I) (K : Set I) (x y : I) (ρ : ℝ) : Set I :=
  {z | z ∈ Icc x y ∧ F (bot z) ∈ K ∧
    ∃ w, ρ ≤ dist (bot z) w ∧ w ∈ connectedComponentIn (F ⁻¹' {F (bot z)}) (bot z)}

private theorem isClosed_marks {F : I × I → I} (hF : Conn F) {K : Set I} (hK : IsCompact K)
    (x y : I) {ρ : ℝ} (hρ0 : 0 < ρ) : IsClosed (marks F K x y ρ) := by
  refine IsSeqClosed.isClosed fun z z0 hz tz => ?_
  choose e he heC using fun n => (hz n).2.2
  obtain ⟨⟨k, e0⟩, ⟨hk, -⟩, φ, hφ, tk⟩ := (hK.prod isCompact_univ).tendsto_subseq
    (x := fun n => (F (bot (z n)), e n)) fun n => ⟨(hz n).2.1, mem_univ _⟩
  have tF : Tendsto (fun n => F (bot (z (φ n)))) atTop (𝓝 k) :=
    (continuous_fst.tendsto _).comp tk
  have te : Tendsto (fun n => e (φ n)) atTop (𝓝 e0) := (continuous_snd.tendsto _).comp tk
  have ta : Tendsto (fun n => bot (z (φ n))) atTop (𝓝 (bot z0)) :=
    (continuous_bot.tendsto _).comp (tz.comp hφ.tendsto_atTop)
  have hfar : ρ ≤ dist (bot z0) e0 := ge_of_tendsto' (ta.dist te) fun n => he (φ n)
  have hne : bot z0 ≠ e0 := dist_pos.1 (hρ0.trans_le hfar)
  set S : ℕ → Set (I × I) := fun n =>
    connectedComponentIn (F ⁻¹' {F (bot (z (φ n)))}) (bot (z (φ n)))
  have hSa : ∀ n, bot (z (φ n)) ∈ S n := fun n => mem_connectedComponentIn rfl
  have hSe : ∀ n, e (φ n) ∈ S n := fun n => heC (φ n)
  have hSF : ∀ n, ∀ w ∈ S n, F w = F (bot (z (φ n))) := fun n w hw =>
    connectedComponentIn_subset _ _ hw
  set A : ℕ → Set (I × I) := fun N => closure (⋃ n, S (n + N))
  set L := ⋂ N, A N with hL
  have hLa : bot z0 ∈ L := mem_iInter.2 fun N =>
    mem_closure_of_tendsto (ta.comp (tendsto_add_atTop_nat N))
      (Eventually.of_forall fun n => mem_iUnion.2 ⟨n, hSa _⟩)
  have hLe : e0 ∈ L := mem_iInter.2 fun N =>
    mem_closure_of_tendsto (te.comp (tendsto_add_atTop_nat N))
      (Eventually.of_forall fun n => mem_iUnion.2 ⟨n, hSe _⟩)
  have hLF : ∀ w ∈ L, F w = k := by
    intro w hw
    have : ∀ j : ℕ, ∃ i ≥ j, ∃ v ∈ S i, dist v w < 1 / ((j : ℝ) + 1) := by
      intro j
      obtain ⟨v, hv, hd⟩ := Metric.mem_closure_iff.1 (mem_iInter.1 hw j) (1 / ((j : ℝ) + 1))
        (by positivity)
      obtain ⟨i, hi⟩ := mem_iUnion.1 hv
      exact ⟨i + j, Nat.le_add_left _ _, v, hi, by rwa [dist_comm]⟩
    choose i hi v hv hvw using this
    have ti : Tendsto i atTop atTop := tendsto_atTop_mono hi tendsto_id
    have tv : Tendsto v atTop (𝓝 w) := by
      rw [tendsto_iff_dist_tendsto_zero]
      exact squeeze_zero (fun _ => dist_nonneg) (fun j => (hvw j).le)
        tendsto_one_div_add_atTop_nhds_zero_nat
    have hball : ∀ ε > 0, F w ∈ closedBall k ε := by
      intro ε hε
      refine limit_mem hF isClosed_closedBall (S := fun j => S (i j))
        (fun j => isPreconnected_connectedComponentIn) hv (fun j => hSa _) (fun j => hSe _) tv
        (ta.comp ti) (te.comp ti) hne ?_
      refine (ti.eventually (Metric.tendsto_nhds.1 tF ε hε)).mono fun j hj u hu => ?_
      rw [hSF _ u hu]
      exact mem_closedBall.2 hj.le
    exact dist_le_zero.1 (le_of_forall_pos_le_add fun ε hε => by
      rw [zero_add]
      exact mem_closedBall.1 (hball ε hε))
  have hLc : IsClosed L := isClosed_iInter fun N => isClosed_closure
  have hLpre : IsPreconnected L := by
    rw [isPreconnected_iff_subset_of_fully_disjoint_closed hLc]
    intro u v hu hv hcov hd
    obtain ⟨U, V, hU, hV, huU, hvV, hUV⟩ := normal_separation hu hv hd
    have hLUV : L ⊆ U ∪ V := hcov.trans (union_subset_union huU hvV)
    obtain ⟨N, hN⟩ : ∃ N, A N ⊆ U ∪ V := by
      refine exists_subset_nhds_of_isCompact' (V := A) ?_ (fun N => isClosed_closure.isCompact)
        (fun N => isClosed_closure) ((hU.union hV).mem_nhdsSet.2 hLUV)
      refine directed_of_isDirected_le fun N M h => closure_mono (iUnion_subset fun n => ?_)
      refine subset_iUnion_of_subset (n + (M - N)) (by rw [Nat.add_assoc, Nat.sub_add_cancel h])
    have side : ∀ (U V : Set (I × I)) (v : Set (I × I)), IsOpen U → IsOpen V → Disjoint U V →
        A N ⊆ U ∪ V → bot z0 ∈ U → v ⊆ V → L ∩ v = ∅ := by
      intro U V v hU hV hUV hN ha hvV
      obtain ⟨N', hN'⟩ := eventually_atTop.1 (ta.eventually (hU.mem_nhds ha))
      have hsub : (⋃ n, S (n + max N N')) ⊆ U := by
        refine iUnion_subset fun n => ?_
        refine isPreconnected_connectedComponentIn.subset_left_of_subset_union hU hV hUV
          (fun w hw => hN (subset_closure (mem_iUnion.2 ⟨n + max N N' - N, ?_⟩)))
          ⟨_, hSa _, hN' _ (le_add_left (le_max_right _ _))⟩
        rwa [Nat.sub_add_cancel (le_add_left (le_max_left N N'))]
      refine eq_empty_of_forall_notMem fun w hw => ?_
      have h1 : w ∈ closure U := closure_mono hsub (mem_iInter.1 hw.1 (max N N'))
      exact disjoint_left.1 (hUV.closure_left hV) h1 (hvV hw.2)
    rcases hcov hLa with h | h
    · refine Or.inl fun w hw => (hcov hw).resolve_right fun hwv => ?_
      exact (side U V v hU hV hUV hN (huU h) hvV).subset ⟨hw, hwv⟩
    · refine Or.inr fun w hw => (hcov hw).resolve_left fun hwu => ?_
      rw [union_comm] at hN
      exact (side V U u hV hU hUV.symm hN (hvV h) huU).subset ⟨hw, hwu⟩
  have hz0 : F (bot z0) = k := hLF _ hLa
  refine ⟨isClosed_Icc.mem_of_tendsto tz (Eventually.of_forall fun n => (hz n).1), hz0 ▸ hk,
    e0, hfar, ?_⟩
  rw [hz0]
  exact hLpre.subset_connectedComponentIn hLa (fun w hw => hLF w hw) hLe

private theorem main {F : I × I → I} (hF : Conn F) {x y s t : I} (hs : s ∈ Icc x y)
    (ht : t ∈ Icc x y) {K : Set I} (hK : IsCompact K) {m n : I} (hmn : ∀ k ∈ K, k ∈ Icc m n)
    (hsm : F (bot s) < m) (hnt : n < F (bot t)) :
    ∃ Z : Set I, IsClosed Z ∧ Z ⊆ Icc x y ∧ (∀ z ∈ Z, F (bot z) ∈ K) ∧
      ∀ k ∈ K, ∃ z ∈ Z, F (bot z) = k := by
  obtain ⟨a₁, ha1, ha1'⟩ := exists_between hsm
  obtain ⟨n₁, hn1, hn1'⟩ := exists_between hnt
  have hmt : m ≤ n → m ≤ F (bot t) := fun h => h.trans hnt.le
  rcases K.eq_empty_or_nonempty with rfl | ⟨k₀, hk₀⟩
  · exact ⟨∅, isClosed_empty, empty_subset _, by simp, by simp⟩
  have hmn' : m ≤ n := (hmn k₀ hk₀).1.trans (hmn k₀ hk₀).2
  obtain ⟨P, p₀, p₁, cP, hP, hPc, -, hcP, hp0, hp0P, hp1P, hp01⟩ :=
    guard hF hs ht le_rfl hsm (hmt hmn')
  obtain ⟨Q, q₀, q₁, cQ, hQ, hQc, hcQ, -, hq0, hq0Q, hq1Q, hq01⟩ :=
    guard hF hs ht (hsm.le.trans hmn') hnt le_rfl
  have d1 : 0 < dist p₁ (bot p₀) := dist_pos.2 hp01
  have d2 : 0 < dist q₁ (bot q₀) := dist_pos.2 hq01
  set ρ := min (min (dist p₁ (bot p₀) / 3) (dist q₁ (bot q₀) / 3)) (1 / 4) with hρ
  have hρ0 : 0 < ρ := lt_min (lt_min (by positivity) (by positivity)) (by norm_num)
  have hρh : ρ < 1 / 2 := (min_le_right _ _).trans_lt (by norm_num)
  have hρ1 : ρ ≤ dist p₁ (bot p₀) / 3 := (min_le_left _ _).trans (min_le_left _ _)
  have hρ2 : ρ ≤ dist q₁ (bot q₀) / 3 := (min_le_left _ _).trans (min_le_right _ _)
  refine ⟨marks F K x y ρ, ?_, fun z hz => hz.1, fun z hz => hz.2.1, fun k hk => ?_⟩
  swap
  · have h1 : F (bot p₀) < k := by
      rw [hPc _ hp0P]
      exact hcP.trans_le (hmn k hk).1
    have h2 : k < F (bot q₀) := by
      rw [hQc _ hq0Q]
      exact (hmn k hk).2.trans_lt hcQ
    obtain ⟨C, w, hCp, hCc, hsep, hw, hwC⟩ := cross hF hp0 hq0 h1 h2
    have hwk : F (bot w) = k := hCc _ hwC
    obtain ⟨e, heC, he⟩ : ∃ e ∈ C, ρ ≤ dist (bot w) e := by
      by_contra! h
      have hsub : (closedBall (bot w) ρ)ᶜ ⊆ Cᶜ := compl_subset_compl.2 fun z hz =>
        mem_closedBall'.2 (h z hz).le
      -- each guard leaves the small square, so reaches its connected complement
      have reach : ∀ (G : Set (I × I)) (g₀ g₁ : I × I) (c : I), IsPreconnected G →
          (∀ z ∈ G, F z = c) → c ≠ k → g₀ ∈ G → g₁ ∈ G → 3 * ρ ≤ dist g₁ g₀ →
          ∃ g ∈ (closedBall (bot w) ρ)ᶜ, g ∈ connectedComponentIn Cᶜ g₀ := by
        intro G g₀ g₁ c hG hGc hck hg0 hg1 hd
        have hGC : G ⊆ Cᶜ := fun z hz h => hck ((hGc z hz).symm.trans (hCc z h))
        have hG' := hG.subset_connectedComponentIn hg0 hGC
        by_cases h0 : g₀ ∈ closedBall (bot w) ρ
        · refine ⟨g₁, fun h1 => ?_, hG' hg1⟩
          have := dist_triangle_right g₁ g₀ (bot w)
          rw [mem_closedBall] at h0 h1
          linarith
        · exact ⟨g₀, h0, hG' hg0⟩
      obtain ⟨g, hg, cg⟩ := reach P (bot p₀) p₁ cP hP hPc (hcP.trans_le (hmn k hk).1).ne hp0P hp1P
        (by linarith)
      obtain ⟨g', hg', cg'⟩ := reach Q (bot q₀) q₁ cQ hQ hQc ((hmn k hk).2.trans_lt hcQ).ne' hq0Q
        hq1Q (by linarith)
      have hgg := (isPreconnected_compl_closedBall (bot w) hρh).subset_connectedComponentIn hg hsub
        hg'
      apply hsep
      have h3 : g' ∈ connectedComponentIn Cᶜ (bot p₀) := by
        rw [connectedComponentIn_eq cg]
        exact hgg
      rw [connectedComponentIn_eq h3, ← connectedComponentIn_eq cg']
      refine mem_connectedComponentIn fun h => ?_
      rw [hCc _ h] at h2
      exact lt_irrefl _ h2
    refine ⟨w, ⟨hw, hwk ▸ hk, e, he, ?_⟩, hwk⟩
    rw [hwk]
    exact hCp.subset_connectedComponentIn hwC (fun z hz => hCc z hz) heC
  · exact isClosed_marks hF hK x y hρ0

open TopologyByExample.OpenProblems.PearlTopologyProceedings1 in
/-- Extendable connectivity functions have the Cantor intermediate value property. -/
theorem proved : PearlG14ExtendableConnectivityFunctionHasCivp := by
  intro f F _ hF hFf x y K hxy ⟨e⟩ hbetween
  have hFc : Conn F := hF
  have hKc : IsCompact K := by
    have : CompactSpace K := e.symm.compactSpace
    exact isCompact_iff_compactSpace.2 this
  have hKne : K.Nonempty := ⟨_, (e.symm fun _ => false).property⟩
  obtain ⟨m, hm⟩ := hKc.exists_isLeast hKne
  obtain ⟨n, hn⟩ := hKc.exists_isGreatest hKne
  have hmn : ∀ k ∈ K, k ∈ Icc m n := fun k hk => ⟨hm.2 hk, hn.2 hk⟩
  have hbot : ∀ t, F (bot t) = f t := hFf
  have hx : x ∈ Icc x y := left_mem_Icc.2 hxy.le
  have hy : y ∈ Icc x y := right_mem_Icc.2 hxy.le
  have hxK : f x ∉ K := fun h => by
    rcases hbetween _ h with h | h
    · exact lt_irrefl _ h.1
    · exact lt_irrefl _ h.2
  have hyK : f y ∉ K := fun h => by
    rcases hbetween _ h with h | h
    · exact lt_irrefl _ h.2
    · exact lt_irrefl _ h.1
  obtain ⟨s, t, hs, ht, hsm, hnt⟩ : ∃ s t, s ∈ Icc x y ∧ t ∈ Icc x y ∧
      F (bot s) < m ∧ n < F (bot t) := by
    rcases lt_trichotomy (f x) (f y) with h | h | h
    · refine ⟨x, y, hx, hy, ?_, ?_⟩
      · rw [hbot]
        rcases hbetween m hm.1 with h' | h'
        · exact h'.1
        · exact absurd (h'.1.trans h'.2) h.asymm
      · rw [hbot]
        rcases hbetween n hn.1 with h' | h'
        · exact h'.2
        · exact absurd (h'.1.trans h'.2) h.asymm
    · rcases hbetween m hm.1 with h' | h'
      · exact absurd (h'.1.trans h'.2) (h ▸ lt_irrefl _)
      · exact absurd (h'.1.trans h'.2) (h ▸ lt_irrefl _)
    · refine ⟨y, x, hy, hx, ?_, ?_⟩
      · rw [hbot]
        rcases hbetween m hm.1 with h' | h'
        · exact absurd (h'.1.trans h'.2) h.asymm
        · exact h'.1
      · rw [hbot]
        rcases hbetween n hn.1 with h' | h'
        · exact absurd (h'.1.trans h'.2) h.asymm
        · exact h'.2
  obtain ⟨Z, hZc, hZI, hZK, hZ⟩ := main hFc hs ht hKc hmn hsm hnt
  have hZunc : ¬ Z.Countable := by
    intro h
    have hKcount : K.Countable := by
      refine (h.image fun z => F (bot z)).mono fun k hk => ?_
      obtain ⟨z, hz, h⟩ := hZ k hk
      exact ⟨z, hz, h⟩
    have : Countable K := hKcount.to_subtype
    have : Countable (ℕ → Bool) := e.symm.injective.countable
    obtain ⟨q, hq⟩ := exists_surjective_nat (ℕ → Bool)
    obtain ⟨j, hj⟩ := hq fun i => !(q i i)
    exact Bool.self_ne_not _ (congrFun hj j)
  obtain ⟨g, hg, gc, gi⟩ := hZc.exists_nat_bool_injection_of_not_countable hZunc
  refine ⟨range g, ⟨(gc.isClosedEmbedding gi).isEmbedding.toHomeomorph.symm⟩, ?_, ?_⟩
  · intro t ht
    have htZ := hg ht
    have hI := hZI htZ
    have hK' := hZK t htZ
    rw [hbot] at hK'
    exact ⟨lt_of_le_of_ne hI.1 fun h => hxK (h ▸ hK'),
      lt_of_le_of_ne hI.2 fun h => hyK (h ▸ hK')⟩
  · rintro _ ⟨t, ht, rfl⟩
    rw [← hbot]
    exact hZK t (hg ht)

end TopologyByExample.OpenProblems.Resolved.TbeOp4683
