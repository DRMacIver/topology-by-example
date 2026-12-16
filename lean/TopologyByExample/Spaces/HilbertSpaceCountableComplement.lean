/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.InnerProductSpace.l2Space
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.WithTopology
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.EmbeddedArcs

/-!
# The Hilbert space `ℓ²` with the countable complement topology

`TopologyByExample.HilbertCountableComplement` is the Hilbert space `ℓ²` of square summable real
sequences, whose open sets are the empty set and the norm open sets with countable complement.

Since the topology is coarser than the norm topology, norm continuous paths are continuous. For a
countable set `C` and points `p ≠ q` outside `C`, a one parameter family of parabolic arcs from `p`
to `q` has pairwise disjoint members off the endpoints, so one of them misses `C`; this makes the
space arc connected and locally arc connected. The compact sets have nowhere dense norm closure
(an infinite uniformly discrete set in a compact set would give an open cover with no finite
subcover), so the space is neither `σ`-compact (Baire) nor weakly locally compact. A designated
point with cocountable neighbourhoods gives a winning strategy in the Rothberger game.

## Main results

* `HilbertCountableComplement.injectivelyPathConnectedSpace`,
  `.locallyInjectivelyPathConnectedSpace`
* `HilbertCountableComplement.not_embeddedArcConnected`
* `HilbertCountableComplement.preirreducibleSpace`, `.t1Space`, `.wins_history`
* `HilbertCountableComplement.not_sigmaCompactSpace`, `.not_weaklyLocallyCompactSpace`

This file was written by Claude (Anthropic's AI model) and Gemini (Google's AI model) working
under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

/-- The Hilbert space `ℓ²` of square summable real sequences. -/
abbrev Ell2 : Type := lp (fun _ : ℕ => ℝ) 2

/-- The topology on `ℓ²` whose nonempty open sets are the norm open sets with countable
complement. -/
@[instance_reducible]
def countableComplementNorm : TopologicalSpace Ell2 where
  IsOpen s := _root_.IsOpen s ∧ (s.Nonempty → sᶜ.Countable)
  isOpen_univ := ⟨isOpen_univ, by simp⟩
  isOpen_inter s t hs ht :=
    ⟨hs.1.inter ht.1, by
      rintro ⟨x, hxs, hxt⟩
      rw [compl_inter]
      exact (hs.2 ⟨x, hxs⟩).union (ht.2 ⟨x, hxt⟩)⟩
  isOpen_sUnion S h :=
    ⟨isOpen_sUnion fun s hs ↦ (h s hs).1, by
      rintro ⟨x, t, hts, hxt⟩
      rw [compl_sUnion]
      exact ((h t hts).2 ⟨x, hxt⟩).mono (sInter_subset_of_mem (mem_image_of_mem _ hts))⟩

/-- The Hilbert space `ℓ²` whose open sets are the empty set and the norm open sets with countable
complement. -/
abbrev HilbertCountableComplement : Type :=
  WithTopology Ell2 countableComplementNorm

namespace HilbertCountableComplement

/-- The identity map from `ℓ²` to the space. -/
abbrev toX : Ell2 → HilbertCountableComplement := WithTopology.toTopology _

/-- The identity map from the space to `ℓ²`. -/
abbrev ofX : HilbertCountableComplement → Ell2 := WithTopology.ofTopology

theorem toX_injective : Function.Injective toX := WithTopology.toTopology_injective _

theorem ofX_injective : Function.Injective ofX := WithTopology.ofTopology_injective _

/-- The open sets of the space. -/
theorem isOpen_iff {s : Set HilbertCountableComplement} :
    IsOpen s ↔ IsOpen (toX ⁻¹' s) ∧ ((toX ⁻¹' s).Nonempty → (toX ⁻¹' s)ᶜ.Countable) :=
  Iff.rfl

/-- The identity from the norm topology is continuous. -/
theorem continuous_toX : Continuous toX :=
  continuous_def.2 fun _ hs ↦ (isOpen_iff.1 hs).1

/-- Complements of preimages are countable if the complement is. -/
theorem countable_compl {u : Set HilbertCountableComplement} (h : (toX ⁻¹' u)ᶜ.Countable) :
    uᶜ.Countable :=
  h.preimage ofX_injective

/-- `ℓ²` is uncountable. -/
instance : Uncountable Ell2 :=
  Function.Injective.uncountable (f := fun a : ℝ ↦ lp.single 2 0 a) fun a b h ↦ by
    simpa using congrArg (fun f : Ell2 ↦ f 0) h

/-- The space is nonempty and uncountable. -/
instance : Uncountable HilbertCountableComplement :=
  toX_injective.uncountable

/-- The space is T₁. -/
instance t1Space : T1Space HilbertCountableComplement where
  t1 x := by
    rw [← isOpen_compl_iff, isOpen_iff]
    have hc : (toX ⁻¹' ({x} : Set HilbertCountableComplement))ᶜᶜ.Countable := by
      rw [compl_compl]
      exact ((Set.subsingleton_singleton.preimage toX_injective).finite).countable
    refine ⟨?_, fun _ ↦ hc⟩
    rw [← isClosed_compl_iff, preimage_compl, compl_compl]
    exact (Set.subsingleton_singleton.preimage toX_injective).isClosed

/-- Any two nonempty open sets meet: the space is hyperconnected. -/
instance preirreducibleSpace : PreirreducibleSpace HilbertCountableComplement := by
  refine ⟨fun u v hu hv ⟨x, _, hxu⟩ ⟨y, _, hyv⟩ ↦ ?_⟩
  by_contra hne
  have h1 := (isOpen_iff.1 hu).2 ⟨ofX x, hxu⟩
  have h2 := (isOpen_iff.1 hv).2 ⟨ofX y, hyv⟩
  apply not_countable_univ (α := Ell2)
  refine (h1.union h2).mono fun z _ ↦ ?_
  by_contra hz
  simp only [mem_union, mem_compl_iff, not_or, not_not] at hz
  exact hne ⟨toX z, mem_univ _, hz.1, hz.2⟩

/-- The space is nontrivial. -/
instance : Nontrivial HilbertCountableComplement :=
  ⟨⟨toX 0, toX (lp.single 2 0 1), fun h ↦ by
    simpa using congrArg (fun f : Ell2 ↦ f 0) (toX_injective h)⟩⟩

/-- The second player wins the Rothberger game with full history. -/
theorem wins_history : CoverGames.Wins .point .one .history HilbertCountableComplement :=
  CoverGames.strategic_of_cocountable (toX 0) fun _ hu hx ↦
    countable_compl ((isOpen_iff.1 hu).2 ⟨0, hx⟩)

/-- The second player wins the Rothberger selection game. -/
theorem wins_sequence : CoverGames.Wins .point .one .sequence HilbertCountableComplement :=
  wins_history.selection

section Arcs

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Coordinates with respect to two orthogonal nonzero vectors are unique. -/
theorem coord_unique {d u : E} (hd : d ≠ 0) (hu : u ≠ 0) (hdu : inner ℝ d u = 0) {t t' s s' : ℝ}
    (h : t • d + s • u = t' • d + s' • u) : t = t' ∧ s = s' := by
  have h1 := congrArg (fun z ↦ inner ℝ z d) h
  have h2 := congrArg (fun z ↦ inner ℝ z u) h
  have hud : inner ℝ u d = 0 := by rw [real_inner_comm]; exact hdu
  simp only [inner_add_left, inner_smul_left, hdu, hud, real_inner_self_eq_norm_sq] at h1 h2
  have hd2 : ‖d‖ ^ 2 ≠ 0 := by positivity
  have hu2 : ‖u‖ ^ 2 ≠ 0 := by positivity
  constructor
  · simpa [hd2] using h1
  · simpa [hu2] using h2

/-- A nonzero vector orthogonal to a given vector, in the presence of two orthonormal vectors. -/
theorem exists_orthogonal {e : ℕ → E} (he : Orthonormal ℝ e) (d : E) :
    ∃ u : E, u ≠ 0 ∧ inner ℝ d u = 0 := by
  by_cases h0 : inner ℝ d (e 0) = 0
  · exact ⟨e 0, he.ne_zero 0, h0⟩
  · refine ⟨inner ℝ d (e 1) • e 0 - inner ℝ d (e 0) • e 1, ?_, ?_⟩
    · intro hu
      have := congrArg (fun z ↦ inner ℝ (e 1) z) hu
      have h10 : inner ℝ (e 1) (e 0) = 0 := he.inner_eq_zero (by norm_num)
      have h11 : inner ℝ (e 1) (e 1) = 1 := by simp [he.norm_eq_one]
      have h' : inner ℝ d (e 0) = 0 ∨ e 1 = 0 := by
        simpa [inner_sub_right, inner_smul_right, h10, h11] using this
      exact h'.elim h0 (he.ne_zero 1)
    · rw [inner_sub_right, inner_smul_right, inner_smul_right, mul_comm, sub_self]

/-- The arc `γ a`, joining `p` to `p + d`, bulging in direction `u` with height proportional to
`a`. -/
def arc (p d u : E) (a : ℝ) (t : unitInterval) : E :=
  p + (t : ℝ) • d + (a * ((t : ℝ) * (1 - t))) • u

theorem continuous_arc (p d u : E) (a : ℝ) : Continuous (arc p d u a) := by
  unfold arc
  fun_prop

/-- Two arcs through the same point other than the endpoints have the same parameter. -/
theorem arc_eq_arc {p d u : E} (hd : d ≠ 0) (hu : u ≠ 0) (hdu : inner ℝ d u = 0) {a a' : ℝ}
    {t t' : unitInterval} (h : arc p d u a t = arc p d u a' t')
    (hne : (t : ℝ) * (1 - t) ≠ 0) : a = a' := by
  unfold arc at h
  have h' : (t : ℝ) • d + (a * ((t : ℝ) * (1 - t))) • u
      = (t' : ℝ) • d + (a' * ((t' : ℝ) * (1 - t'))) • u := by
    simp only [add_assoc] at h
    exact add_left_cancel h
  obtain ⟨ht, hs⟩ := coord_unique hd hu hdu h'
  have ht' : t = t' := Subtype.ext ht
  subst ht'
  exact mul_right_cancel₀ hne hs

end Arcs

/-- Between two points outside a countable set there is an injective norm continuous path
avoiding the set. -/
theorem exists_injective_path_avoiding {C : Set Ell2} (hC : C.Countable) {p q : Ell2}
    (hpq : p ≠ q) (hp : p ∉ C) (hq : q ∉ C) :
    ∃ γ : unitInterval → Ell2, Continuous γ ∧ Function.Injective γ ∧ γ 0 = p ∧ γ 1 = q ∧
      ∀ t, γ t ∉ C := by
  classical
  have he : Orthonormal ℝ (fun n : ℕ ↦ (lp.single 2 n (1 : ℝ) : Ell2)) := by
    rw [orthonormal_iff_ite]
    intro i j
    simp [lp.inner_single_left, lp.single_apply, Pi.single_apply]
  set d : Ell2 := q - p with hd_def
  have hd : d ≠ 0 := sub_ne_zero.2 (Ne.symm hpq)
  obtain ⟨u, hu, hdu⟩ := exists_orthogonal he d
  have hne : ∀ (a : ℝ) (t : unitInterval), arc p d u a t ∈ C → (t : ℝ) * (1 - t) ≠ 0 := by
    intro a t hc h0
    have : (t : ℝ) = 0 ∨ (t : ℝ) = 1 := by
      rcases mul_eq_zero.1 h0 with h | h
      · exact Or.inl h
      · exact Or.inr (by linarith)
    unfold arc at hc
    rcases this with h | h
    · exact hp (by simpa [h] using hc)
    · exact hq (by simpa [h, hd_def] using hc)
  -- the parameters `a` for which the arc `a` meets `C`
  let bad : Set ℝ := ⋃ c ∈ C, {a | ∃ t : unitInterval, arc p d u a t = c}
  have hbad : bad.Countable := by
    refine hC.biUnion fun c hc ↦ ?_
    refine (Set.Subsingleton.finite ?_).countable
    rintro a ⟨t, ht⟩ a' ⟨t', ht'⟩
    have hc1 : arc p d u a t ∈ C := ht ▸ hc
    exact arc_eq_arc hd hu hdu (ht.trans ht'.symm) (hne a t hc1)
  obtain ⟨a, ha⟩ : ∃ a : ℝ, a ∉ bad := by
    by_contra h
    exact not_countable_univ (α := ℝ) (hbad.mono fun a _ ↦ not_not.1 fun ha ↦ h ⟨a, ha⟩)
  refine ⟨arc p d u a, continuous_arc p d u a, ?_, ?_, ?_, ?_⟩
  · intro t t' h
    unfold arc at h
    have h' : (t : ℝ) • d + (a * ((t : ℝ) * (1 - t))) • u
        = (t' : ℝ) • d + (a * ((t' : ℝ) * (1 - t'))) • u := by
      simp only [add_assoc] at h
      exact add_left_cancel h
    exact Subtype.ext (coord_unique hd hu hdu h').1
  · simp [arc]
  · simp [arc, hd_def]
  · intro t ht
    exact ha (mem_iUnion₂.2 ⟨_, ht, t, rfl⟩)

/-- Every open subset of `HilbertCountableComplement` is injectively path connected. -/
theorem injectivelyPathConnectedSpace_of_isOpen {U : Set HilbertCountableComplement}
    (hU : IsOpen U) :
    InjectivelyPathConnectedSpace U := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hC : (toX ⁻¹' U)ᶜ.Countable := (isOpen_iff.1 hU).2 ⟨ofX x.val, x.property⟩
  have hpq : ofX x.val ≠ ofX y.val := fun h ↦ hxy (Subtype.ext (ofX_injective h))
  obtain ⟨γ, hγc, hγi, hγ0, hγ1, hγU⟩ :=
    exists_injective_path_avoiding hC hpq (not_not.2 x.property) (not_not.2 y.property)
  refine ⟨⟨⟨fun t ↦ ⟨toX (γ t), not_not.1 (hγU t)⟩,
      (continuous_toX.comp hγc).subtype_mk _⟩,
      Subtype.ext (by simpa using congrArg toX hγ0),
      Subtype.ext (by simpa using congrArg toX hγ1)⟩,
    fun t t' h ↦ hγi (toX_injective (congrArg Subtype.val h))⟩

/-- The space is injectively path connected. -/
instance injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace
    HilbertCountableComplement := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨γ, hγc, hγi, hγ0, hγ1, _⟩ :=
    exists_injective_path_avoiding countable_empty (ofX_injective.ne hxy)
      (notMem_empty _) (notMem_empty _)
  exact ⟨⟨⟨fun t ↦ toX (γ t), continuous_toX.comp hγc⟩,
      by simpa using congrArg toX hγ0, by simpa using congrArg toX hγ1⟩,
    toX_injective.comp hγi⟩

/-- The space is locally injectively path connected: every open set is injectively path
connected. -/
instance locallyInjectivelyPathConnectedSpace :
    LocallyInjectivelyPathConnectedSpace HilbertCountableComplement :=
  ⟨fun _ U hU hx ↦ ⟨U, hU, hx, Subset.rfl, injectivelyPathConnectedSpace_of_isOpen hU⟩⟩

/-- The space is not connected by embedded arcs: any two nonempty open sets have countable
complements, so their traces on an uncountable set meet. -/
theorem not_embeddedArcConnected : ¬ ArcConnectedSpace HilbertCountableComplement := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne HilbertCountableComplement
  obtain ⟨p, hp⟩ := h.exists_arc x y hxy
  obtain ⟨u, v, hu, hv, h0u, h1v, huv⟩ := t2_separation (show (0 : unitInterval) ≠ 1 by simp)
  obtain ⟨U, hU, rfl⟩ := hp.isInducing.isOpen_iff.1 hu
  obtain ⟨V, hV, rfl⟩ := hp.isInducing.isOpen_iff.1 hv
  have hUc : Uᶜ.Countable := countable_compl ((isOpen_iff.1 hU).2 ⟨ofX (p 0), h0u⟩)
  have hVc : Vᶜ.Countable := countable_compl ((isOpen_iff.1 hV).2 ⟨ofX (p 1), h1v⟩)
  have hrange : (range p).Countable := by
    refine (hUc.union hVc).mono ?_
    rintro _ ⟨t, rfl⟩
    by_contra hz
    simp only [mem_union, mem_compl_iff, not_or, not_not] at hz
    exact Set.disjoint_left.1 huv hz.1 hz.2
  have huniv : (univ : Set unitInterval).Countable :=
    (hrange.preimage hp.injective).mono (fun t _ ↦ show p t ∈ range p from ⟨t, rfl⟩)
  have : Uncountable unitInterval :=
    Cardinal.aleph0_lt_mk_iff.1 (by
      change Cardinal.aleph0 < Cardinal.mk (Icc (0 : ℝ) 1)
      rw [Cardinal.mk_Icc_real zero_lt_one]
      exact Cardinal.aleph0_lt_continuum)
  exact not_countable_univ (α := unitInterval) huniv

/-- A uniformly separated subset of `ℓ²` is closed in the norm topology. -/
private theorem isClosed_of_uniformly_separated {S : Set Ell2} {ε : ℝ} (hε : 0 < ε)
    (hsep : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → ε ≤ dist x y) : IsClosed S := by
  rw [← isOpen_compl_iff, Metric.isOpen_iff]
  intro z hz
  by_cases hball : ∃ y ∈ S, dist z y < ε / 2
  · obtain ⟨y, hyS, hzy⟩ := hball
    have hpos : 0 < dist z y := dist_pos.2 fun h ↦ hz (h ▸ hyS)
    refine ⟨min (ε / 2) (dist z y), lt_min (half_pos hε) hpos, fun w hw hwS ↦ ?_⟩
    rw [Metric.mem_ball, lt_min_iff] at hw
    by_cases hwy : w = y
    · rw [hwy, dist_comm] at hw
      exact lt_irrefl _ hw.2
    · have h1 := hsep w hwS y hyS hwy
      have h2 : dist w y ≤ dist z w + dist z y := dist_triangle_left w y z
      rw [dist_comm z w] at h2
      linarith
  · push Not at hball
    refine ⟨ε / 2, half_pos hε, fun w hw hwS ↦ ?_⟩
    have h1 := hball w hwS
    have h2 : dist w z < ε / 2 := Metric.mem_ball.1 hw
    rw [dist_comm] at h2
    linarith

/-- Every compact subset of `HilbertCountableComplement` is totally bounded in `ℓ²`. -/
theorem totallyBounded_of_isCompact {K : Set HilbertCountableComplement} (hK : IsCompact K) :
    TotallyBounded (toX ⁻¹' K) := by
  classical
  by_contra hntb
  rw [Metric.totallyBounded_iff] at hntb
  push Not at hntb
  obtain ⟨ε, hε, hstep⟩ := hntb
  -- Build a sequence in `toX ⁻¹' K` with pairwise distances `≥ ε`.
  have hnext : ∀ (n : ℕ) (f : Fin n → Ell2),
      ∃ x ∈ toX ⁻¹' K, ∀ i : Fin n, ε ≤ dist x (f i) := by
    intro n f
    have h := hstep (range f) (finite_range f)
    rw [not_subset] at h
    obtain ⟨x, hxK, hxcov⟩ := h
    refine ⟨x, hxK, fun i ↦ ?_⟩
    by_contra hlt
    exact hxcov (mem_iUnion₂.2 ⟨f i, mem_range_self i, Metric.mem_ball.2 (not_le.1 hlt)⟩)
  let seq : ℕ → Ell2 := WellFounded.fix Nat.lt_wfRel.wf fun n ih ↦
    (hnext n (fun i : Fin n ↦ ih i.val i.isLt)).choose
  have hseq_spec : ∀ n : ℕ, seq n ∈ toX ⁻¹' K ∧ ∀ i < n, ε ≤ dist (seq n) (seq i) := by
    intro n
    have hdef : seq n = (hnext n (fun i : Fin n ↦ seq i.val)).choose :=
      WellFounded.fix_eq Nat.lt_wfRel.wf _ n
    have hspec := (hnext n (fun i : Fin n ↦ seq i.val)).choose_spec
    rw [← hdef] at hspec
    exact ⟨hspec.1, fun i hi ↦ hspec.2 ⟨i, hi⟩⟩
  have hsep : ∀ x ∈ range seq, ∀ y ∈ range seq, x ≠ y → ε ≤ dist x y := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hne
    rcases lt_trichotomy m n with hlt | rfl | hgt
    · rw [dist_comm]; exact (hseq_spec n).2 m hlt
    · exact (hne rfl).elim
    · exact (hseq_spec m).2 n hgt
  set R : Set Ell2 := range seq
  have hR_closed : IsClosed R := isClosed_of_uniformly_separated hε hsep
  have hR_count : R.Countable := countable_range seq
  -- Open cover: `U 0 = ofX ⁻¹' Rᶜ`, `U (n + 1) = ofX ⁻¹' (R \ {seq n})ᶜ`.
  let U : ℕ → Set HilbertCountableComplement
    | 0 => ofX ⁻¹' Rᶜ
    | n + 1 => ofX ⁻¹' (R \ {seq n})ᶜ
  have hU_open : ∀ n, IsOpen (U n) := by
    intro n
    cases n with
    | zero =>
      rw [isOpen_iff]
      refine ⟨hR_closed.isOpen_compl, fun _ ↦ ?_⟩
      change Rᶜᶜ.Countable
      rw [compl_compl]
      exact hR_count
    | succ n =>
      rw [isOpen_iff]
      have hsub : IsClosed (R \ {seq n}) :=
        isClosed_of_uniformly_separated hε fun x hx y hy ↦ hsep x hx.1 y hy.1
      refine ⟨hsub.isOpen_compl, fun _ ↦ ?_⟩
      change (R \ {seq n})ᶜᶜ.Countable
      rw [compl_compl]
      exact hR_count.mono sdiff_subset
  have hU_cov : K ⊆ ⋃ n, U n := by
    intro z _
    by_cases hz : ofX z ∈ R
    · obtain ⟨n, hn⟩ := hz
      exact mem_iUnion.2 ⟨n + 1, by simp [U, hn]⟩
    · exact mem_iUnion.2 ⟨0, hz⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hU_open hU_cov
  -- Pick `m` larger than all indices in `t`.
  let m : ℕ := t.sup id + 1
  have hmK : toX (seq m) ∈ K := (hseq_spec m).1
  obtain ⟨j, hjt, hmj⟩ := mem_iUnion₂.1 (ht hmK)
  cases j with
  | zero =>
    exact hmj (mem_range_self m)
  | succ k =>
    have hkm : k < m := Nat.lt_of_le_of_lt (Nat.le_succ k)
      (Nat.lt_succ_of_le (Finset.le_sup (f := id) hjt))
    have hneq : seq m ≠ seq k := fun h ↦ by
      have := (hseq_spec m).2 k hkm
      rw [h, dist_self] at this
      linarith
    exact hmj ⟨mem_range_self m, hneq⟩

/-- Every compact subset of `HilbertCountableComplement` has nowhere dense norm closure in `ℓ²`. -/
theorem interior_closure_eq_empty_of_isCompact {K : Set HilbertCountableComplement}
    (hK : IsCompact K) : interior (closure (toX ⁻¹' K)) = ∅ := by
  by_contra hne
  obtain ⟨z, hz⟩ := ne_empty_iff_nonempty.1 hne
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 isOpen_interior z hz
  have hball_cl : Metric.ball z r ⊆ closure (toX ⁻¹' K) := hball.trans interior_subset
  let e : ℕ → Ell2 := fun n ↦ lp.single 2 n (1 : ℝ)
  have he_norm : ∀ n, ‖e n‖ = 1 := fun n ↦ by simp [e, lp.norm_single]
  have he_dist : ∀ m n, m ≠ n → 1 ≤ dist (e m) (e n) := by
    intro m n hmn
    rw [dist_eq_norm]
    have h1 : ‖(e m - e n) m‖ ≤ ‖e m - e n‖ := lp.norm_apply_le_norm (by norm_num) (e m - e n) m
    have hval : (e m - e n) m = 1 := by
      simp [e, lp.single_apply, hmn]
    simpa [hval] using h1
  -- For each `n`, pick `s n ∈ toX ⁻¹' K` within `r / 8` of `z + (r / 2) • e n`.
  have hex : ∀ n : ℕ, ∃ s ∈ toX ⁻¹' K, dist s (z + (r / 2) • e n) < r / 8 := by
    intro n
    have hy : z + (r / 2) • e n ∈ closure (toX ⁻¹' K) := by
      apply hball_cl
      rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul,
        Real.norm_of_nonneg (by positivity), he_norm n, mul_one]
      linarith
    rw [Metric.mem_closure_iff] at hy
    obtain ⟨s, hsK, hs⟩ := hy (r / 8) (by positivity)
    exact ⟨s, hsK, by rwa [dist_comm]⟩
  choose s hsK hsdist using hex
  have hs_sep : ∀ m n, m ≠ n → r / 4 ≤ dist (s m) (s n) := by
    intro m n hmn
    have h1 : r / 2 ≤ dist (z + (r / 2) • e m) (z + (r / 2) • e n) := by
      rw [dist_add_left, dist_eq_norm, ← smul_sub, norm_smul,
        Real.norm_of_nonneg (by positivity), ← dist_eq_norm]
      have := he_dist m n hmn
      nlinarith
    have h2 : dist (z + (r / 2) • e m) (z + (r / 2) • e n) ≤
        dist (z + (r / 2) • e m) (s m) + dist (s m) (s n) + dist (s n) (z + (r / 2) • e n) :=
      dist_triangle4 _ _ _ _
    have h3 : dist (z + (r / 2) • e m) (s m) < r / 8 := by rw [dist_comm]; exact hsdist m
    have h4 : dist (s n) (z + (r / 2) • e n) < r / 8 := hsdist n
    linarith
  have htb := totallyBounded_of_isCompact hK
  rw [Metric.totallyBounded_iff] at htb
  obtain ⟨t, htfin, htcov⟩ := htb (r / 8) (by positivity)
  have hmap : ∀ n : ℕ, ∃ y ∈ t, dist (s n) y < r / 8 := fun n ↦ by
    obtain ⟨y, hyt, hy⟩ := mem_iUnion₂.1 (htcov (hsK n))
    exact ⟨y, hyt, Metric.mem_ball.1 hy⟩
  choose g hg_mem hg_dist using hmap
  have hne_inj : ¬ Function.Injective g := fun hinj ↦
    infinite_univ (α := ℕ) ((htfin.preimage hinj.injOn).subset (fun n _ ↦ hg_mem n))
  rw [Function.Injective] at hne_inj
  push Not at hne_inj
  obtain ⟨m, n, hgeq, hmn⟩ := hne_inj
  have h1 := hs_sep m n hmn
  have h2 : dist (s m) (s n) ≤ dist (s m) (g m) + dist (g n) (s n) := by
    rw [hgeq]; exact dist_triangle _ _ _
  have h3 := hg_dist m
  have h4 : dist (g n) (s n) < r / 8 := by rw [dist_comm]; exact hg_dist n
  linarith

/-- The space is not `σ`-compact, by the Baire category theorem in `ℓ²`. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace HilbertCountableComplement := by
  intro h
  have hdense :
      Dense (⋂ n : ℕ, (closure (toX ⁻¹' compactCovering HilbertCountableComplement n))ᶜ) :=
    dense_iInter_of_isOpen
      (fun n ↦ isClosed_closure.isOpen_compl)
      (fun n ↦ by
        rw [dense_iff_closure_eq, closure_compl,
          interior_closure_eq_empty_of_isCompact (isCompact_compactCovering _ n), compl_empty])
  obtain ⟨z, hz⟩ := hdense.nonempty
  have hmem : toX z ∈ ⋃ n, compactCovering HilbertCountableComplement n := by
    rw [iUnion_compactCovering]; exact mem_univ _
  obtain ⟨n, hn⟩ := mem_iUnion.1 hmem
  exact (mem_iInter.1 hz n) (subset_closure hn)

/-- A set in `ℓ²` with countable complement is dense in `ℓ²`. -/
private theorem dense_of_countable_compl {S : Set Ell2} (hS : Sᶜ.Countable) : Dense S := by
  rw [Metric.dense_iff]
  intro z r hr
  let f : Ioo (0 : ℝ) r → Ell2 := fun t ↦ z + t.val • lp.single 2 0 (1 : ℝ)
  have hf_inj : Function.Injective f := by
    intro a b hab
    dsimp only [f] at hab
    have hab' := add_left_cancel hab
    have h0 := congrArg (fun x : Ell2 ↦ x 0) hab'
    exact Subtype.ext (by simpa [lp.single_apply] using h0)
  have : Uncountable (Ioo (0 : ℝ) r) :=
    Cardinal.aleph0_lt_mk_iff.1 (by
      rw [Cardinal.mk_Ioo_real hr]
      exact Cardinal.aleph0_lt_continuum)
  by_contra hdisj
  have hsub : range f ⊆ Sᶜ := by
    rintro _ ⟨t, rfl⟩ hmem
    apply hdisj
    refine ⟨f t, ?_, hmem⟩
    have hdist : dist (f t) z = t.val := by
      simp [f, dist_eq_norm, norm_smul, Real.norm_of_nonneg (le_of_lt t.property.1),
        lp.norm_single]
    rw [Metric.mem_ball, hdist]
    exact t.property.2
  have hcount : (univ : Set (Ioo (0 : ℝ) r)).Countable :=
    ((hS.mono hsub).preimage hf_inj).mono (fun t _ ↦ show f t ∈ range f from ⟨t, rfl⟩)
  exact not_countable_univ (α := Ioo (0 : ℝ) r) hcount

/-- The space is not weakly locally compact: any compact neighbourhood contains a nonempty open
set, whose norm closure is all of `ℓ²`. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace HilbertCountableComplement := by
  intro h
  obtain ⟨K, hKcomp, hKnhds⟩ := h.exists_compact_mem_nhds (toX 0)
  obtain ⟨U, hUK, hUopen, h0U⟩ := mem_nhds_iff.1 hKnhds
  have hUc : (toX ⁻¹' U)ᶜ.Countable := (isOpen_iff.1 hUopen).2 ⟨0, h0U⟩
  have hdense : Dense (toX ⁻¹' K) :=
    (dense_of_countable_compl hUc).mono (preimage_mono hUK)
  have hempty := interior_closure_eq_empty_of_isCompact hKcomp
  rw [hdense.closure_eq, interior_univ] at hempty
  exact Set.univ_nonempty.ne_empty hempty

end HilbertCountableComplement

end TopologyByExample
