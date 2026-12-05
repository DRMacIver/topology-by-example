import Engelking.Glossary.Ch4
import Engelking.Ch3.S3_10.I3_10_3
import Engelking.Ch4.S4_1.I4_1_17
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.4.16 (Vainštein's lemma). Let `f : X → Y` be a closed mapping of a metrizable space `X`
onto `Y`. If the character of `Y` at a point `y` is at most `ℵ₀`, then the frontier of the fibre
`f⁻¹(y)` is compact. Here `frontier` is the boundary, as in Mathlib, and `charAt y` is `χ(y, Y)`. -/
theorem isCompact_frontier_preimage_singleton_of_charAt_le_aleph0
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsMetrizable X) {f : X → Y} (hf : IsClosedMapping f) (hsurj : Function.Surjective f)
    (y : Y) (hy : charAt y ≤ Cardinal.aleph0) :
    IsCompact (frontier (f ⁻¹' {y})) := by
  classical
  -- Fix a metric inducing the topology of `X`; compactness is read off from sequences.
  have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  let _inst : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨hcont, hclos⟩ := hf
  -- The fibre over `y` is closed, since `{y}` is the image of a closed point.
  obtain ⟨x0, hx0⟩ := hsurj y
  have hy_closed : IsClosed ({y} : Set Y) := by
    have h := hclos {x0} isClosed_singleton
    rwa [Set.image_singleton, hx0] at h
  have hS : IsClosed (f ⁻¹' {y}) := hy_closed.preimage hcont
  -- A countable base at `y`, enumerated by `ℕ`.
  obtain ⟨B, hB, hBle⟩ := charAt_le_iff.1 hy
  have hBc : B.Countable := Cardinal.mk_le_aleph0_iff.1 hBle
  have hBne : B.Nonempty := by
    obtain ⟨U, hU, -⟩ := hB.2 Set.univ ⟨isOpen_univ, Set.mem_univ y⟩
    exact ⟨U, hU⟩
  obtain ⟨V, hVB⟩ := hBc.exists_eq_range hBne
  have hVn : ∀ n, V n ∈ 𝓝 y := fun n => by
    have h : V n ∈ B := hVB ▸ Set.mem_range_self n
    exact (hB.1 _ h).mem_nhds
  have hVbase : ∀ W ∈ 𝓝 y, ∃ n, V n ⊆ W := by
    intro W hW
    obtain ⟨U, hU, -, hUW⟩ := hB.2 (interior W)
      ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 hW⟩
    have hU' : U ∈ Set.range V := hVB ▸ hU
    obtain ⟨n, rfl⟩ := hU'
    exact ⟨n, hUW.trans interior_subset⟩
  -- Every point of the frontier of the fibre lies in the fibre.
  have hfr_sub : ∀ x, x ∈ frontier (f ⁻¹' {y}) → x ∈ f ⁻¹' {y} := by
    intro x hx
    have h := frontier_subset_closure hx
    rwa [hS.closure_eq] at h
  have hfr_int : ∀ x, x ∈ frontier (f ⁻¹' {y}) → x ∉ interior (f ⁻¹' {y}) := by
    intro x hx
    rw [frontier] at hx
    exact hx.2
  -- Main step: every sequence in the frontier has a cluster point, which lies in the frontier.
  have key : ∀ x : ℕ → X, (∀ n, x n ∈ frontier (f ⁻¹' {y})) →
      ∃ p ∈ frontier (f ⁻¹' {y}), ∀ n : ℕ, ∃ᶠ m in Filter.atTop,
        dist (x m) p < 1 / ((n : ℝ) + 1) := by
    intro x hx
    -- Perturb each `x n` to a point `x' n` outside the fibre, close to `x n`, with image in `V n`.
    have hex : ∀ n : ℕ, ∃ z : X, dist z (x n) < 1 / ((n : ℝ) + 1) ∧ f z ∈ V n ∧ f z ≠ y := by
      intro n
      by_contra hno
      push Not at hno
      have hT : Metric.ball (x n) (1 / ((n : ℝ) + 1)) ∩ f ⁻¹' V n ∈ 𝓝 (x n) := by
        refine Filter.inter_mem (Metric.ball_mem_nhds _ (by positivity)) ?_
        exact hcont.continuousAt.preimage_mem_nhds (by
          rw [show f (x n) = y from hfr_sub _ (hx n)]
          exact hVn n)
      have hSn : f ⁻¹' {y} ∈ 𝓝 (x n) := by
        apply Filter.mem_of_superset hT
        intro z hz
        show f z = y
        exact hno z (Metric.mem_ball.1 hz.1) hz.2
      exact hfr_int _ (hx n) (mem_interior_iff_mem_nhds.2 hSn)
    choose x' hd hfV hfy using hex
    -- The set of the `x' n` is not closed, since its image accumulates at `y` but misses it.
    have hnotcl : ¬ IsClosed (Set.range x') := by
      intro hc
      have h1 : IsClosed (f '' Set.range x') := hclos _ hc
      have hyc : y ∈ closure (f '' Set.range x') := by
        rw [mem_closure_iff_nhds]
        intro W hW
        obtain ⟨n, hn⟩ := hVbase W hW
        exact ⟨f (x' n), hn (hfV n), Set.mem_image_of_mem f (Set.mem_range_self n)⟩
      rw [h1.closure_eq] at hyc
      obtain ⟨z, ⟨n, rfl⟩, hz⟩ := hyc
      exact hfy n hz
    -- Hence there is a point `p` of the closure of the range which is not in the range.
    obtain ⟨p, hpcl, hpn⟩ : ∃ p, p ∈ closure (Set.range x') ∧ p ∉ Set.range x' := by
      by_contra hcon
      push Not at hcon
      exact hnotcl (isClosed_of_closure_subset fun q hq => hcon q hq)
    -- `p` is a cluster point of the sequence `x'`.
    have hc1 : ∀ U : Set X, IsOpen U → p ∈ U → ∀ N : ℕ, ∃ n, N ≤ n ∧ x' n ∈ U := by
      intro U hU hpU N
      have hfin : (x' '' Set.Iio N).Finite := (Set.finite_Iio N).image x'
      have hW : IsOpen (U ∩ (x' '' Set.Iio N)ᶜ) := hU.inter hfin.isClosed.isOpen_compl
      have hpW : p ∈ U ∩ (x' '' Set.Iio N)ᶜ := by
        refine ⟨hpU, fun h => hpn ?_⟩
        obtain ⟨n, _, hn⟩ := h
        exact ⟨n, hn⟩
      obtain ⟨z, ⟨hzU, hzE⟩, n, rfl⟩ := mem_closure_iff.1 hpcl _ hW hpW
      by_cases hn : N ≤ n
      · exact ⟨n, hn, hzU⟩
      · exact absurd (Set.mem_image_of_mem x' (Set.mem_Iio.2 (not_le.1 hn))) hzE
    -- Transfer the cluster property from `x'` to `x`, using `dist (x n) (x' n) < 1 / (n + 1)`.
    have hc2 : ∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ m, N ≤ m ∧ dist (x m) p < ε := by
      intro ε hε N
      obtain ⟨M0, hM0⟩ := exists_nat_one_div_lt (half_pos hε)
      obtain ⟨m, hm, hmball⟩ := hc1 (Metric.ball p (ε / 2)) Metric.isOpen_ball
        (Metric.mem_ball_self (half_pos hε)) (max N M0)
      have hmN : N ≤ m := le_trans (le_max_left _ _) hm
      have hmM : M0 ≤ m := le_trans (le_max_right _ _) hm
      have hb : (1 : ℝ) / ((m : ℝ) + 1) ≤ 1 / ((M0 : ℝ) + 1) := by
        apply one_div_le_one_div_of_le (by positivity)
        have : (M0 : ℝ) ≤ m := by exact_mod_cast hmM
        linarith
      have h1 := hd m
      rw [dist_comm] at h1
      have h2 := Metric.mem_ball.1 hmball
      have htri := dist_triangle (x m) (x' m) p
      refine ⟨m, hmN, ?_⟩
      linarith
    -- The cluster point lies in the frontier, since the frontier is closed.
    have hpF : p ∈ frontier (f ⁻¹' {y}) := by
      have hFc : IsClosed (frontier (f ⁻¹' {y})) := isClosed_frontier
      rw [← hFc.closure_eq, Metric.mem_closure_iff]
      intro ε hε
      obtain ⟨m, -, hm⟩ := hc2 ε hε 0
      exact ⟨x m, hx m, by rw [dist_comm]; exact hm⟩
    refine ⟨p, hpF, fun n => Filter.frequently_atTop.2 fun N => ?_⟩
    obtain ⟨m, hm, hmd⟩ := hc2 (1 / ((n : ℝ) + 1)) (by positivity) N
    exact ⟨m, hm, hmd⟩
  -- Sequential compactness of the frontier gives compactness.
  refine isCompact_iff_isSeqCompact.2 ?_
  intro x hx
  obtain ⟨p, hpF, hp⟩ := key x hx
  obtain ⟨φ, hφ, hφP⟩ := Filter.extraction_forall_of_frequently
    (P := fun n k => dist (x k) p < 1 / ((n : ℝ) + 1)) hp
  refine ⟨p, hpF, φ, hφ, ?_⟩
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨M, hM⟩ := exists_nat_one_div_lt hε
  refine ⟨M, fun n hn => ?_⟩
  have h1 : dist (x (φ n)) p < 1 / ((n : ℝ) + 1) := hφP n
  have h2 : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 / ((M : ℝ) + 1) := by
    apply one_div_le_one_div_of_le (by positivity)
    have : (M : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  simp only [Function.comp_apply]
  linarith

end Engelking
