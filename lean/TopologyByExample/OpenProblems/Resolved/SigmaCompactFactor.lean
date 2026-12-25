/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.InvariantLength
import Mathlib.Topology.EMetricSpace.Paracompact
import TopologyByExample.Theorems.GroupCellularity

/-!
# Continuous functions on subgroups of σ-compact groups

Let `S` be a subgroup of a σ-compact subgroup of a topological group `G`, and let `f` be a
continuous real function on `S`. We show that `f` is continuous for a left invariant pseudometric
that is continuous on `G`. This is the main part of the theorem of Tkachenko that `S` is
`ℝ`-factorizable.

The proof has two steps. By countable cellularity, the closure `C` of an open set of a σ-compact
group is invariant under the elements of length zero, for some length function. Then the complement
of `C` is open for another length function. Here we use compact subsets of the group, and countably
many conjugations by elements of length zero.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.InvariantLength

variable {T : Type*} [Group T] [τ : TopologicalSpace T] [IsTopologicalGroup T]

/-- The left invariant pseudometric of a length function. -/
@[instance_reducible]
def IsLength.pseudoMetric {ν : T → ℝ} (hν : IsLength ν) : PseudoMetricSpace T where
  dist x y := ν (y⁻¹ * x)
  dist_self x := by rw [inv_mul_cancel, hν.one]
  dist_comm x y := hν.comm _ _
  dist_triangle x y z := by
    rw [add_comm]
    exact hν.triangle _ _ _

/-- The topology of a length function on a σ-compact group is second countable. -/
theorem IsLength.exists_topology [SigmaCompactSpace T] {ν : T → ℝ} (hν : IsLength ν) :
    ∃ σ : TopologicalSpace T, @SecondCountableTopology T σ ∧
      ∀ U, IsOpen[σ] U ↔ ∀ x ∈ U, ∃ ε > 0, ∀ y, ν (x⁻¹ * y) < ε → y ∈ U := by
  have hU (U : Set T) : IsOpen[hν.pseudoMetric.toUniformSpace.toTopologicalSpace] U ↔
      ∀ x ∈ U, ∃ ε > 0, ∀ y, ν (x⁻¹ * y) < ε → y ∈ U :=
    @Metric.isOpen_iff T hν.pseudoMetric U
  have hle : τ ≤ hν.pseudoMetric.toUniformSpace.toTopologicalSpace := by
    intro U h
    refine isOpen_iff_mem_nhds.2 fun x hx ↦ ?_
    obtain ⟨ε, hε, h1⟩ := (hU U).1 h x hx
    have h2 : Continuous fun y ↦ ν (x⁻¹ * y) := hν.continuous.comp (continuous_const_mul x⁻¹)
    refine mem_of_superset ((isOpen_lt h2 continuous_const).mem_nhds ?_) h1
    change ν (x⁻¹ * x) < ε
    rwa [inv_mul_cancel, hν.one]
  have hs : @SigmaCompactSpace T hν.pseudoMetric.toUniformSpace.toTopologicalSpace := by
    refine @SigmaCompactSpace.mk T (_) ?_
    have h1 := @IsSigmaCompact.image T T τ (_) _ (continuous_id_of_le hle) _
      (isSigmaCompact_univ (X := T))
    simpa using h1
  exact ⟨_, @EMetric.secondCountable_of_sigmaCompact T hν.pseudoMetric.toPseudoEMetricSpace hs, hU⟩

variable [SigmaCompactSpace T]

/-- Every family of balls has a countable subfamily with the same union. -/
theorem IsLength.exists_countable {ν : T → ℝ} (hν : IsLength ν) {ι : Type*} (x : ι → T)
    (ε : ι → ℝ) : ∃ X : Set ι, X.Countable ∧ ∀ i y, ν ((x i)⁻¹ * y) < ε i →
      ∃ j ∈ X, ν ((x j)⁻¹ * y) < ε j := by
  have htri := hν.triangle
  obtain ⟨σ, hσ, hσo⟩ := hν.exists_topology
  obtain ⟨X, hX, hXU⟩ := @TopologicalSpace.isOpen_iUnion_countable T σ hσ _
    (fun i ↦ {y | ν ((x i)⁻¹ * y) < ε i}) fun i ↦ (hσo _).2 fun y hy ↦
      ⟨ε i - ν ((x i)⁻¹ * y), sub_pos.2 hy, fun z hz ↦ by
        have := htri (x i) y z
        change _ < _
        linarith⟩
  refine ⟨X, hX, fun i y hy ↦ ?_⟩
  have h1 : y ∈ ⋃ i, {y | ν ((x i)⁻¹ * y) < ε i} := mem_iUnion.2 ⟨i, hy⟩
  rw [← hXU] at h1
  obtain ⟨j, hj, h2⟩ := mem_iUnion₂.1 h1
  exact ⟨j, hj, h2⟩

/-- An open set that is invariant under the elements of length zero is open for some length
function. -/
private theorem exists_open_of_invariant {ν : T → ℝ} (hν : IsLength ν) {U : Set T} (hU : IsOpen U)
    (hinv : ∀ g ∈ U, ∀ n, ν n = 0 → g * n ∈ U) :
    ∃ μ : T → ℝ, IsLength μ ∧ ∀ y ∈ U, ∃ δ > 0, ∀ z, μ (y⁻¹ * z) < δ → z ∈ U := by
  let K := compactCovering T
  have hK (m) : IsCompact (K m) := isCompact_compactCovering T m
  have hKcov (y : T) : ∃ m, y ∈ K m := by
    rw [← mem_iUnion, iUnion_compactCovering]
    trivial
  have hV (x : U) : ∃ V : Set T, IsOpen V ∧ 1 ∈ V ∧ ∀ v ∈ V, ∀ w ∈ V, x.val * v * w ∈ U := by
    obtain ⟨V, h1, h2, h3⟩ := exists_open_nhds_one_split (M := T)
      (s := (fun g ↦ x.val * g) ⁻¹' U)
      ((hU.preimage (continuous_const_mul _)).mem_nhds (by simp [x.property]))
    exact ⟨V, h1, h2, fun v hv w hw ↦ by simpa [mul_assoc] using h3 v hv w hw⟩
  choose V hVo hV1 hVV using hV
  have hε (m : ℕ) (x : U) : ∃ ε > 0, ∀ y ∈ K m, ν (x.val⁻¹ * y) < ε →
      ∃ v ∈ V x, ∃ n, ν n = 0 ∧ y = x.val * v * n := by
    let O : Set T := ⋃ n ∈ {n | ν n = 0}, (fun y ↦ x.val⁻¹ * (y * n⁻¹)) ⁻¹' V x
    have hO : IsOpen O := isOpen_biUnion fun n _ ↦ (hVo x).preimage (by fun_prop)
    have hOm (y) (hy : y ∈ O) : ∃ v ∈ V x, ∃ n, ν n = 0 ∧ y = x.val * v * n := by
      obtain ⟨n, hn, h⟩ := mem_iUnion₂.1 hy
      exact ⟨_, h, n, hn, by group⟩
    rcases (K m \ O).eq_empty_or_nonempty with h | h
    · exact ⟨1, one_pos, fun y hy _ ↦ hOm y (sdiff_eq_empty.1 h hy)⟩
    · obtain ⟨z, hz, hmin⟩ := ((hK m).diff hO).exists_isMinOn h
        (hν.continuous.comp (continuous_const_mul x.val⁻¹)).continuousOn
      refine ⟨ν (x.val⁻¹ * z), (hν.nonneg _).lt_of_ne fun h0 ↦ hz.2 ?_, fun y hy hlt ↦ hOm y ?_⟩
      · refine mem_iUnion₂.2 ⟨x.val⁻¹ * z, h0.symm, ?_⟩
        change x.val⁻¹ * (z * (x.val⁻¹ * z)⁻¹) ∈ V x
        rw [mul_inv_rev, inv_inv, mul_inv_cancel_left, inv_mul_cancel]
        exact hV1 x
      · by_contra hyO
        exact absurd (hmin ⟨hy, hyO⟩) (not_le.2 hlt)
  choose ε hε0 hεy using hε
  have hcount (m : ℕ) : ∃ X : Set U, X.Countable ∧ ∀ y ∈ U, ∃ x ∈ X, ν (x.val⁻¹ * y) < ε m x := by
    obtain ⟨X, hX, h⟩ := hν.exists_countable (fun x : U ↦ x.val) (ε m)
    refine ⟨X, hX, fun y hy ↦ h ⟨y, hy⟩ y ?_⟩
    rw [inv_mul_cancel, hν.one]
    exact hε0 _ _
  choose X hX hXy using hcount
  have hW (x : U) (j : ℕ) : ∃ W ∈ 𝓝 (1 : T), ∀ n ∈ K j, ∀ w ∈ W, n * w * n⁻¹ ∈ V x := by
    obtain ⟨A, B, -, hB, hA', hB', hAB⟩ := generalized_tube_lemma (hK j)
      (isCompact_singleton (x := (1 : T))) ((hVo x).preimage (f := fun p : T × T ↦
        p.1 * p.2 * p.1⁻¹) (by fun_prop)) (by
        rintro ⟨n, w⟩ ⟨-, rfl⟩
        change n * 1 * n⁻¹ ∈ V x
        rw [mul_one, mul_inv_cancel]
        exact hV1 x)
    exact ⟨B, hB.mem_nhds (hB' rfl), fun n hn w hw ↦ @hAB (n, w) ⟨hA' hn, hw⟩⟩
  choose W hW1 hW2 using hW
  have (m : ℕ) : Countable (X m) := (hX m).to_subtype
  obtain ⟨μ, hμ, hμW⟩ := exists_isLength (fun p : (Σ m, X m) × ℕ ↦ W p.1.2.val p.2)
    fun p ↦ hW1 _ _
  refine ⟨μ, hμ, fun y hy ↦ ?_⟩
  obtain ⟨m, hm⟩ := hKcov y
  obtain ⟨x, hx, h1⟩ := hXy m y hy
  obtain ⟨v, hv, n, hn, rfl⟩ := hεy m x y hm h1
  obtain ⟨j, hj⟩ := hKcov n
  obtain ⟨δ, hδ, h2⟩ := hμW (⟨m, x, hx⟩, j)
  refine ⟨δ, hδ, fun z hz ↦ ?_⟩
  have h3 := hVV x v hv _ (hW2 x j n hj _ (h2 _ hz))
  have h4 := hinv _ h3 n hn
  convert! h4 using 1
  group

/-- The closure of an open set is invariant under the elements of length zero, for some length
function. -/
private theorem exists_invariant {O : Set T} (hO : IsOpen O) :
    ∃ μ : T → ℝ, IsLength μ ∧ ∀ g ∈ closure O, ∀ n, μ n = 0 → g * n ∈ closure O := by
  let 𝒜 : Set (Set T) := {A | A ⊆ O ∧ ∃ (ν : T → ℝ) (x : T) (δ : ℝ), IsLength ν ∧ 0 < δ ∧
    A = {y | ν (x⁻¹ * y) < δ}}
  obtain ⟨S, hS⟩ := zorn_subset {S : Set (Set T) | S ⊆ 𝒜 ∧ S.PairwiseDisjoint id}
    fun c hc hchain ↦ ⟨⋃₀ c, ⟨sUnion_subset fun s hs ↦ (hc hs).1,
      (pairwiseDisjoint_sUnion hchain.directedOn).2 fun s hs ↦ (hc hs).2⟩,
      fun s hs ↦ subset_sUnion_of_mem hs⟩
  obtain ⟨hS𝒜, hSd⟩ := hS.prop
  have hopen {ν : T → ℝ} (hν : IsLength ν) (x : T) (δ : ℝ) : IsOpen {y | ν (x⁻¹ * y) < δ} :=
    isOpen_lt (hν.continuous.comp (continuous_const_mul _)) continuous_const
  have hself {ν : T → ℝ} (hν : IsLength ν) (x : T) {δ : ℝ} (hδ : 0 < δ) :
      x ∈ {y | ν (x⁻¹ * y) < δ} := by
    change ν (x⁻¹ * x) < δ
    rwa [inv_mul_cancel, hν.one]
  have hc : S.Countable := GroupCellularity.sigmaCCC S (fun A hA ↦ by
    obtain ⟨-, ν, x, δ, hν, hδ, rfl⟩ := hS𝒜 hA
    exact ⟨hopen hν x δ, x, hself hν x hδ⟩) hSd
  have := hc.to_subtype
  choose hAO ν x δ hν hδ hA using fun A : S ↦ hS𝒜 A.property
  obtain ⟨μ, hμ, hμν⟩ := exists_dominating ν hν
  have hzero (A : S) (n : T) (hn : μ n = 0) : ν A n = 0 := by
    refine le_antisymm (le_of_forall_pos_lt_add fun ε hε ↦ ?_) ((hν A).nonneg n)
    obtain ⟨η, hη, h⟩ := hμν A ε hε
    rw [zero_add]
    exact h n (hn ▸ hη)
  have hcl : closure O = closure (⋃₀ S) := by
    refine (closure_minimal (fun p hp ↦ ?_) isClosed_closure).antisymm
      (closure_mono (sUnion_subset fun A hA ↦ (hS𝒜 hA).1))
    by_contra hpS
    obtain ⟨ν', hν', h⟩ := exists_isLength
      (fun _ : Unit ↦ (fun g ↦ p * g) ⁻¹' (O ∩ (closure (⋃₀ S))ᶜ))
      fun _ ↦ ((hO.inter isClosed_closure.isOpen_compl).preimage
        (continuous_const_mul p)).mem_nhds (by simp [hp, hpS])
    obtain ⟨η, hη, h1⟩ := h ()
    let A : Set T := {y | ν' (p⁻¹ * y) < η}
    have hA' (y) (hy : y ∈ A) : y ∈ O ∩ (closure (⋃₀ S))ᶜ := by
      have h2 := h1 _ hy
      rwa [mem_preimage, mul_inv_cancel_left] at h2
    have h2 : insert A S ⊆ S := hS.le_of_ge ⟨insert_subset ⟨fun y hy ↦ (hA' y hy).1, ν', p, η,
      hν', hη, rfl⟩ hS𝒜, hSd.insert fun B hB _ ↦ disjoint_left.2 fun y hy hyB ↦
        (hA' y hy).2 (subset_closure (mem_sUnion_of_mem hyB hB))⟩ (subset_insert _ _)
    exact hpS (subset_closure (mem_sUnion_of_mem (hself hν' p hη) (h2 (mem_insert _ _))))
  refine ⟨μ, hμ, fun g hg n hn ↦ ?_⟩
  rw [hcl] at hg ⊢
  refine map_mem_closure (f := fun y ↦ y * n) (continuous_mul_const n) hg fun y ⟨A, hAS, hy⟩ ↦
    ⟨A, hAS, ?_⟩
  have h1 := hA ⟨A, hAS⟩
  change A = _ at h1
  rw [h1] at hy ⊢
  have h2 := (hν ⟨A, hAS⟩).mul_le ((x ⟨A, hAS⟩)⁻¹ * y) n
  rw [hzero _ n hn, add_zero, mul_assoc] at h2
  exact h2.trans_lt hy

/-- The closure of an open set of a σ-compact group is closed for some length function. -/
private theorem exists_closed {O : Set T} (hO : IsOpen O) : ∃ μ : T → ℝ, IsLength μ ∧
    ∀ y ∉ closure O, ∃ δ > 0, ∀ z, μ (y⁻¹ * z) < δ → z ∉ closure O := by
  obtain ⟨ν, hν, h⟩ := exists_invariant hO
  refine exists_open_of_invariant hν isClosed_closure.isOpen_compl fun g hg n hn hgn ↦ hg ?_
  have h1 := h _ hgn n⁻¹ (by rw [hν.inv, hn])
  rwa [mul_inv_cancel_right] at h1

/-- A continuous function on a dense subset of a σ-compact group is continuous for some length
function. -/
private theorem exists_length_dense {S : Set T} (hS : Dense S) {f : T → ℝ} (hf : ContinuousOn f S) :
    ∃ μ : T → ℝ, IsLength μ ∧
      ∀ x ∈ S, ∀ ε > 0, ∃ δ > 0, ∀ y ∈ S, μ (x⁻¹ * y) < δ → |f y - f x| < ε := by
  have h1 (s : ℚ) : ∃ A, IsOpen A ∧ S ∩ f ⁻¹' Ioi (s : ℝ) = S ∩ A :=
    (continuousOn_iff'.1 hf _ isOpen_Ioi).imp fun A h ↦ ⟨h.1, by simpa [inter_comm] using h.2⟩
  have h2 (s : ℚ) : ∃ A, IsOpen A ∧ S ∩ f ⁻¹' Iio (s : ℝ) = S ∩ A :=
    (continuousOn_iff'.1 hf _ isOpen_Iio).imp fun A h ↦ ⟨h.1, by simpa [inter_comm] using h.2⟩
  choose A hA hAf using h1
  choose B hB hBf using h2
  have hAm {s : ℚ} {y : T} (hy : y ∈ S) : y ∈ A s ↔ s < f y := by
    have := Set.ext_iff.1 (hAf s) y
    simpa [hy] using this.symm
  have hBm {s : ℚ} {y : T} (hy : y ∈ S) : y ∈ B s ↔ f y < s := by
    have := Set.ext_iff.1 (hBf s) y
    simpa [hy] using this.symm
  have hdis (s : ℚ) : Disjoint (A s) (B s) := by
    rw [disjoint_iff_inter_eq_empty, ← not_nonempty_iff_eq_empty]
    intro h
    obtain ⟨y, ⟨h3, h4⟩, h5⟩ := hS.inter_open_nonempty _ ((hA s).inter (hB s)) h
    exact lt_asymm ((hAm h5).1 h3) ((hBm h5).1 h4)
  choose μ hμ hμA using fun s ↦ exists_closed (hA s)
  choose κ hκ hκB using fun s ↦ exists_closed (hB s)
  obtain ⟨ν, hν, h⟩ := exists_dominating (Sum.elim μ κ) (by rintro (s | s); exacts [hμ s, hκ s])
  refine ⟨ν, hν, fun x hx ε hε ↦ ?_⟩
  obtain ⟨s, hs1, hs2⟩ := exists_rat_btwn (lt_add_of_pos_right (f x) hε)
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (sub_lt_self (f x) hε)
  obtain ⟨δ₁, hδ₁, h3⟩ := hμA s x fun hc ↦
    disjoint_left.1 ((hdis s).closure_left (hB s)) hc ((hBm hx).2 hs1)
  obtain ⟨δ₂, hδ₂, h4⟩ := hκB r x fun hc ↦
    disjoint_left.1 ((hdis r).symm.closure_left (hA r)) hc ((hAm hx).2 hr2)
  obtain ⟨η₁, hη₁, h5⟩ := h (.inl s) δ₁ hδ₁
  obtain ⟨η₂, hη₂, h6⟩ := h (.inr r) δ₂ hδ₂
  refine ⟨min η₁ η₂, lt_min hη₁ hη₂, fun y hy hlt ↦ abs_sub_lt_iff.2 ⟨?_, ?_⟩⟩
  · have h7 := h3 y (h5 _ (hlt.trans_le (min_le_left _ _)))
    have h8 : f y ≤ s := not_lt.1 fun h8 ↦ h7 (subset_closure ((hAm hy).2 h8))
    linarith
  · have h7 := h4 y (h6 _ (hlt.trans_le (min_le_right _ _)))
    have h8 : r ≤ f y := not_lt.1 fun h8 ↦ h7 (subset_closure ((hBm hy).2 h8))
    linarith

/-- A continuous function on a subgroup of a σ-compact subgroup is continuous for some length
function on the whole group. -/
theorem exists_length_subgroup {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    {S Q : Subgroup G} (hQ : IsSigmaCompact (Q : Set G)) (hSQ : S ≤ Q) {f : G → ℝ}
    (hf : ContinuousOn f S) : ∃ μ : G → ℝ, IsLength μ ∧
      ∀ x ∈ S, ∀ ε > 0, ∃ δ > 0, ∀ y ∈ S, μ (x⁻¹ * y) < δ → |f y - f x| < ε := by
  let T : Subgroup G := S.topologicalClosure ⊓ Q
  have hT : IsSigmaCompact (T : Set G) := by
    obtain ⟨K, hK, hKQ⟩ := hQ
    refine ⟨fun n ↦ closure (S : Set G) ∩ K n, fun n ↦ (hK n).inter_left isClosed_closure, ?_⟩
    rw [← inter_iUnion, hKQ]
    rfl
  have : SigmaCompactSpace T := isSigmaCompact_iff_sigmaCompactSpace.1 hT
  have hST : S ≤ T := le_inf S.le_topologicalClosure hSQ
  have hd : Dense {t : T | t.val ∈ S} := fun t ↦ by
    rw [closure_subtype]
    have h1 : Subtype.val '' {t : T | t.val ∈ S} = (S : Set G) := by
      ext g
      exact ⟨by rintro ⟨t, ht, rfl⟩; exact ht, fun hg ↦ ⟨⟨g, hST hg⟩, hg, rfl⟩⟩
    rw [h1]
    exact t.property.1
  obtain ⟨ν, hν, h⟩ := exists_length_dense hd (f := fun t ↦ f t.val)
    (hf.comp continuous_subtypeVal.continuousOn fun t ht ↦ ht)
  have hU (n : ℕ) : ∃ U ∈ 𝓝 (1 : G), ∀ t : T, t.val ∈ U → ν t < 1 / ((n : ℝ) + 1) := by
    have h1 := hν.ball_mem_nhds (δ := 1 / ((n : ℝ) + 1)) (by positivity)
    rw [nhds_subtype_eq_comap, mem_comap] at h1
    obtain ⟨U, hU, h2⟩ := h1
    exact ⟨U, hU, fun t ht ↦ h2 ht⟩
  choose U hU hUν using hU
  obtain ⟨μ, hμ, hμU⟩ := exists_isLength U hU
  refine ⟨μ, hμ, fun x hx ε hε ↦ ?_⟩
  obtain ⟨δ, hδ, h1⟩ := h ⟨x, hST hx⟩ hx ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  obtain ⟨η, hη, h2⟩ := hμU n
  exact ⟨η, hη, fun y hy hlt ↦ h1 ⟨y, hST hy⟩ hy
    ((hUν n (⟨x, hST hx⟩⁻¹ * ⟨y, hST hy⟩) (h2 _ hlt)).trans hn)⟩

end TopologyByExample.OpenProblems.Resolved.InvariantLength
