/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Operators.Product
public import Mathlib.Topology.MetricSpace.Pseudo.Pi

/-!
# Staircases over a compact metric space

Let `H` be a compact metric space and `ρ` a function from `H` to the countable ordinals. The
staircase of `ρ` is the subspace of `ω₁ × H` consisting of the points `(a, z)` with `ρ z ≤ a`. It
is strongly collectionwise normal. If it is weakly infinite-dimensional then so is `H`. If every
set of the form `{z | ρ z ≤ a}` is zero-dimensional, then the staircase is zero-dimensional. The
construction is modelled on Dowker's normal space of small inductive dimension zero and positive
covering dimension.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Staircase

variable {H : Type} [MetricSpace H]

/-- The subspace of `ω₁ × H` of all points above the graph of `ρ`. -/
@[expose] def Stairs (ρ : H → OmegaOne) : Type := {p : OmegaOne × H // ρ p.2 ≤ p.1}

variable {ρ : H → OmegaOne}

instance : TopologicalSpace (Stairs ρ) :=
  inferInstanceAs (TopologicalSpace {p : OmegaOne × H // ρ p.2 ≤ p.1})

/-- The height of a point. -/
@[expose] def height (p : Stairs ρ) : OmegaOne := p.val.1

/-- The projection to the compact space. -/
@[expose] def base (p : Stairs ρ) : H := p.val.2

/-- The point of given height and projection. -/
@[expose] def pt (a : OmegaOne) (z : H) (h : ρ z ≤ a) : Stairs ρ := ⟨(a, z), h⟩

theorem continuous_height : Continuous (height (ρ := ρ)) :=
  continuous_fst.comp continuous_subtypeVal

theorem continuous_base : Continuous (base (ρ := ρ)) :=
  continuous_snd.comp continuous_subtypeVal

private theorem tendsto_pt {p : ℕ → Stairs ρ} {a : OmegaOne} {z : H} (h : ρ z ≤ a)
    (h1 : Tendsto (fun n ↦ height (p n)) atTop (𝓝 a))
    (h2 : Tendsto (fun n ↦ base (p n)) atTop (𝓝 z)) : Tendsto p atTop (𝓝 (pt a z h)) :=
  tendsto_subtype_rng.2 (h1.prodMk_nhds h2)

/-- A set that contains pairs near all high points of a fibre contains all pairs of points that are
high enough and project close enough to the fibre. -/
theorem exists_tail (z : H) (b : OmegaOne) (W : Set (Stairs ρ × Stairs ρ))
    (hW : ∀ d, b ≤ d → ∀ h : ρ z ≤ d, W ∈ 𝓝 (pt d z h, pt d z h)) :
    ∃ c, ∃ ε > 0, ∀ p q : Stairs ρ, c < height p → c < height q → dist (base p) z < ε →
      dist (base q) z < ε → (p, q) ∈ W := by
  by_contra hc
  push Not at hc
  have hpos (k : ℕ) : (0 : ℝ) < 1 / (k + 1) := Nat.one_div_pos_of_nat
  choose P Q hP hQ hPz hQz hPQ using fun (c : OmegaOne) (k : ℕ) ↦ hc c (1 / (k + 1)) (hpos k)
  let s : ℕ → OmegaOne := fun n ↦
    Nat.rec (max b (ρ z)) (fun k c ↦ max (height (P c k)) (height (Q c k))) n
  have hs (k : ℕ) : s (k + 1) = max (height (P (s k) k)) (height (Q (s k) k)) := rfl
  have hm : Monotone s := monotone_nat_of_le_succ fun k ↦
    ((hP (s k) k).le.trans (le_max_left _ _)).trans (hs k).ge
  have hbdd := OmegaOne.bddAbove_of_countable (countable_range s)
  have hlim := tendsto_atTop_ciSup hm hbdd
  have h0 : max b (ρ z) ≤ ⨆ n, s n := le_ciSup hbdd 0
  have hlim' := hlim.comp (tendsto_add_atTop_nat 1)
  have hz (R : OmegaOne → ℕ → Stairs ρ) (hR : ∀ c k, dist (base (R c k)) z < 1 / (k + 1)) :
      Tendsto (fun k ↦ base (R (s k) k)) atTop (𝓝 z) := by
    rw [tendsto_iff_dist_tendsto_zero]
    exact squeeze_zero (fun _ ↦ dist_nonneg) (fun k ↦ (hR (s k) k).le)
      tendsto_one_div_add_atTop_nhds_zero_nat
  have h1 := tendsto_pt (p := fun k ↦ P (s k) k) ((le_max_right _ _).trans h0)
    (tendsto_of_tendsto_of_tendsto_of_le_of_le hlim hlim' (fun k ↦ (hP (s k) k).le)
      fun k ↦ (le_max_left _ _).trans (hs k).ge) (hz P hPz)
  have h2 := tendsto_pt (p := fun k ↦ Q (s k) k) ((le_max_right _ _).trans h0)
    (tendsto_of_tendsto_of_tendsto_of_le_of_le hlim hlim' (fun k ↦ (hQ (s k) k).le)
      fun k ↦ (le_max_right _ _).trans (hs k).ge) (hz Q hQz)
  have h3 : ∀ᶠ k in atTop, (P (s k) k, Q (s k) k) ∈ W := (h1.prodMk_nhds h2)
    (hW _ ((le_max_left _ _).trans h0) ((le_max_right _ _).trans h0))
  obtain ⟨k, hk⟩ := h3.exists
  exact hPQ (s k) k hk

/-! ### Strong collectionwise normality -/

/-- The points of height at most `a`. -/
@[expose] def low (ρ : H → OmegaOne) (a : OmegaOne) : Set (Stairs ρ) := {p | height p ≤ a}

theorem isClopen_low (a : OmegaOne) : IsClopen (low ρ a) :=
  ⟨isClosed_Iic.preimage continuous_height, (OmegaOne.isOpen_Iic a).preimage continuous_height⟩

/-- The low part in the product of a compact ordinal and a subset of `H`. -/
private def lowMap (a : OmegaOne) (p : low ρ a) : Iic a × {z // ρ z ≤ a} :=
  (⟨height p.val, p.property⟩, ⟨base p.val, p.val.property.trans p.property⟩)

private theorem isInducing_lowMap (a : OmegaOne) : IsInducing (lowMap (ρ := ρ) a) := by
  have h0 : IsInducing (Subtype.val : Stairs ρ → OmegaOne × H) := ⟨rfl⟩
  have h1 : IsInducing fun p : low ρ a ↦ p.val.val := h0.comp .subtypeVal
  have h2 : Continuous (lowMap (ρ := ρ) a) :=
    ((continuous_height.comp continuous_subtypeVal).subtype_mk _).prodMk
      ((continuous_base.comp continuous_subtypeVal).subtype_mk _)
  exact .of_comp h2 (continuous_subtypeVal.prodMap continuous_subtypeVal) h1

omit [MetricSpace H] in
private theorem injective_lowMap (a : OmegaOne) : Function.Injective (lowMap (ρ := ρ) a) := by
  intro p q h
  have h1 : height p.val = height q.val := congrArg (fun t ↦ t.1.val) h
  have h2 : base p.val = base q.val := congrArg (fun t ↦ t.2.val) h
  exact Subtype.ext (Subtype.ext (Prod.ext h1 h2))

private theorem metrizable_low (a : OmegaOne) : MetrizableSpace (low ρ a) := by
  have : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
  have : MetrizableSpace (Iic a) := inferInstance
  exact (IsEmbedding.mk (isInducing_lowMap a) (injective_lowMap a)).metrizableSpace

/-- The staircase is zero-dimensional if the lower level sets of the function are. -/
theorem zeroDimensionalSpace (h : ∀ a, ZeroDimensionalSpace {z // ρ z ≤ a}) :
    ZeroDimensionalSpace (Stairs ρ) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) fun p U hp hU ↦ ?_
  have : ZeroDimensionalSpace (low ρ (height p)) :=
    zeroDimensionalSpace_of_isInducing (isInducing_lowMap _)
  obtain ⟨V, hV, hpV, hVU⟩ := exists_isClopen_mem_of_isOpen (X := low ρ (height p))
    (x := ⟨p, le_refl (height p)⟩) (hU.preimage continuous_subtypeVal) hp
  refine ⟨Subtype.val '' V, ⟨?_, ?_⟩, ⟨_, hpV, rfl⟩, image_subset_iff.2 hVU⟩
  · exact (isClopen_low _).isClosed.isClosedMap_subtypeVal V hV.isClosed
  · exact (isClopen_low _).isOpen.isOpenMap_subtypeVal V hV.isOpen

/-- A staircase over a compact metric space is strongly collectionwise normal. -/
theorem stronglyCollectionwiseNormalSpace [CompactSpace H] :
    StronglyCollectionwiseNormalSpace (Stairs ρ) := by
  refine ⟨fun R hR ↦ ?_⟩
  have hW (d : OmegaOne) (z : H) (h : ρ z ≤ d) :
      {t : Stairs ρ × Stairs ρ | R t.1 t.2} ∈ 𝓝 (pt d z h, pt d z h) := by
    obtain ⟨U, hU, hm, hr⟩ := hR (pt d z h)
    exact mem_of_superset (prod_mem_nhds (hU.mem_nhds hm) (hU.mem_nhds hm))
      fun t ht ↦ hr _ ht.1 _ ht.2
  choose c ε hε hc using fun z ↦ exists_tail z ⊥ _ fun d _ h ↦ hW d z h
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun z ↦ Metric.ball z (ε z))
    (fun z ↦ Metric.isOpen_ball) fun z _ ↦ mem_iUnion.2 ⟨z, Metric.mem_ball_self (hε z)⟩
  obtain ⟨δ, hδ, hleb⟩ := lebesgue_number_lemma_of_metric (ι := t) isCompact_univ
    (c := fun z ↦ Metric.ball z.val (ε z)) (fun z ↦ Metric.isOpen_ball)
    (by rwa [iUnion_subtype])
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (t.finite_toSet.image c).countable
  have := metrizable_low (ρ := ρ) b
  have : StronglyCollectionwiseNormalSpace (low ρ b) := by
    let := metrizableSpaceMetric (low ρ b)
    have : FullyT4Space (low ρ b) := fullyT4_of_r1_paracompact
    exact strongCollectionwise_of_fullyT4
  obtain ⟨S, hS, hSR⟩ := StronglyCollectionwiseNormalSpace.root
    (fun p q : low ρ b ↦ R p.val q.val) fun p ↦ by
      obtain ⟨U, hU, hm, hr⟩ := hR p.val
      exact ⟨Subtype.val ⁻¹' U, hU.preimage continuous_subtypeVal, hm,
        fun y hy z hz ↦ hr _ hy _ hz⟩
  refine ⟨fun p q ↦ (∃ hp : p ∈ low ρ b, ∃ hq : q ∈ low ρ b, S ⟨p, hp⟩ ⟨q, hq⟩) ∨
    (p ∉ low ρ b ∧ q ∉ low ρ b ∧ dist (base p) (base q) < δ), fun p ↦ ?_, ?_⟩
  · by_cases hp : p ∈ low ρ b
    · obtain ⟨U, hU, hm, hr⟩ := hS ⟨p, hp⟩
      refine ⟨Subtype.val '' U, (isClopen_low b).isOpen.isOpenMap_subtypeVal U hU,
        ⟨_, hm, rfl⟩, ?_⟩
      rintro _ ⟨y, hy, rfl⟩ _ ⟨z, hz, rfl⟩
      exact Or.inl ⟨y.property, z.property, hr y hy z hz⟩
    · refine ⟨(low ρ b)ᶜ ∩ base ⁻¹' Metric.ball (base p) (δ / 2),
        (isClopen_low b).isClosed.isOpen_compl.inter
          (Metric.isOpen_ball.preimage continuous_base),
        ⟨hp, Metric.mem_ball_self (half_pos hδ)⟩, fun y hy z hz ↦ Or.inr ⟨hy.1, hz.1, ?_⟩⟩
      have h1 : dist (base y) (base p) < δ / 2 := hy.2
      have h2 : dist (base z) (base p) < δ / 2 := hz.2
      have h3 := dist_triangle_right (base y) (base z) (base p)
      linarith
  · rintro x y z (⟨hx, hy, h1⟩ | ⟨hx, hy, h1⟩) (⟨hy', hz, h2⟩ | ⟨hy', hz, h2⟩)
    · exact hSR _ _ _ h1 h2
    · exact (hy' hy).elim
    · exact (hy hy').elim
    · obtain ⟨i, hi⟩ := hleb (base y) trivial
      have hci : c i.val ≤ b := hb (mem_image_of_mem _ i.property)
      refine hc i.val x z (hci.trans_lt (not_le.1 hx)) (hci.trans_lt (not_le.1 hz)) ?_ ?_
      · exact hi h1
      · exact hi (Metric.mem_ball'.2 h2)

/-! ### Weak infinite dimension -/

/-- The points of `H` with a neighbourhood whose high part belongs to a set. -/
private def core (U : Set (Stairs ρ)) : Set H :=
  {z | ∃ c, ∃ ε > 0, ∀ p : Stairs ρ, c < height p → dist (base p) z < ε → p ∈ U}

private theorem isOpen_core (U : Set (Stairs ρ)) : IsOpen (core U) := by
  rw [Metric.isOpen_iff]
  rintro z ⟨c, ε, hε, h⟩
  refine ⟨ε / 2, half_pos hε, fun w hw ↦ ⟨c, ε / 2, half_pos hε, fun p hp hpw ↦ h p hp ?_⟩⟩
  have h1 : dist w z < ε / 2 := hw
  have h2 := dist_triangle (base p) w z
  linarith

private theorem mem_core {U : Set (Stairs ρ)} (hU : IsOpen U) {z : H} (b : OmegaOne)
    (h : ∀ d, b ≤ d → ∀ h : ρ z ≤ d, pt d z h ∈ U) : z ∈ core U := by
  obtain ⟨c, ε, hε, hc⟩ := exists_tail z b (U ×ˢ U) fun d hd h' ↦
    prod_mem_nhds (hU.mem_nhds (h d hd h')) (hU.mem_nhds (h d hd h'))
  exact ⟨c, ε, hε, fun p hp hpz ↦ (hc p p hp hp hpz hpz).1⟩

private theorem disjoint_core {U V : Set (Stairs ρ)} (h : Disjoint U V) :
    Disjoint (core U) (core V) := by
  rw [disjoint_left]
  rintro z ⟨c, ε, hε, h1⟩ ⟨c', ε', hε', h2⟩
  have hd : max (max c c') (ρ z) < Order.succ (max (max c c') (ρ z)) := Order.lt_succ _
  let p := pt (Order.succ (max (max c c') (ρ z))) z ((le_max_right _ _).trans hd.le)
  refine disjoint_left.1 h (h1 p ?_ ?_) (h2 p ?_ ?_)
  · exact ((le_max_left _ _).trans (le_max_left _ _)).trans_lt hd
  · exact (dist_self z).trans_lt hε
  · exact ((le_max_right _ _).trans (le_max_left _ _)).trans_lt hd
  · exact (dist_self z).trans_lt hε'

/-- Countably many closed sets, each meeting a fibre in arbitrarily high points, have a common
point in the fibre. -/
private theorem exists_common {z : H} {F : ℕ → Set (Stairs ρ)} (hF : ∀ i, IsClosed (F i))
    (h : ∀ i b, ∃ d, b ≤ d ∧ ∃ h : ρ z ≤ d, pt d z h ∈ F i) :
    ∃ d, ∃ h : ρ z ≤ d, ∀ i, pt d z h ∈ F i := by
  choose f hf hz hm using h
  let s : ℕ → OmegaOne := fun n ↦ Nat.rec (ρ z) (fun k c ↦ f (Nat.unpair k).1 c) n
  have hs (k : ℕ) : s (k + 1) = f (Nat.unpair k).1 (s k) := rfl
  have hsm : Monotone s := monotone_nat_of_le_succ fun k ↦ (hf _ (s k)).trans (hs k).ge
  have hbdd := OmegaOne.bddAbove_of_countable (countable_range s)
  have hlim := tendsto_atTop_ciSup hsm hbdd
  have h0 : ρ z ≤ ⨆ n, s n := le_ciSup hbdd 0
  refine ⟨_, h0, fun i ↦ ?_⟩
  have ht := tendsto_pt (p := fun k ↦ pt (s k) z (hsm (Nat.zero_le k))) h0 hlim tendsto_const_nhds
  refine (hF i).mem_of_frequently_of_tendsto ?_ ht
  refine frequently_atTop.2 fun N ↦ ⟨Nat.pair i N + 1, ?_, ?_⟩
  · exact (Nat.right_le_pair i N).trans (Nat.le_succ _)
  · have h1 : s (Nat.pair i N + 1) = f i (s (Nat.pair i N)) := by rw [hs, Nat.unpair_pair]
    simp only [h1]
    exact hm _ _

/-- If a staircase over `H` is weakly infinite-dimensional, then so is `H`. -/
theorem weaklyInfiniteDimensionalSpace [h : WeaklyInfiniteDimensionalSpace (Stairs ρ)] :
    WeaklyInfiniteDimensionalSpace H := by
  refine ⟨fun A B hAB ↦ ?_⟩
  obtain ⟨L, hL, hLe⟩ := h.out (fun n ↦ base ⁻¹' A n) (fun n ↦ base ⁻¹' B n) fun n ↦
    ⟨(hAB n).1.preimage continuous_base, (hAB n).2.1.preimage continuous_base,
      (hAB n).2.2.preimage _⟩
  choose hLc U V hU hV hUV hAU hBV hE using hL
  refine ⟨fun n ↦ (core (U n) ∪ core (V n))ᶜ, fun n ↦ ⟨?_, core (U n), core (V n), isOpen_core _,
    isOpen_core _, disjoint_core (hUV n), ?_, ?_, (compl_compl _).symm⟩, ?_⟩
  · exact ((isOpen_core _).union (isOpen_core _)).isClosed_compl
  · exact fun z hz ↦ mem_core (hU n) ⊥ fun d _ h ↦ hAU n hz
  · exact fun z hz ↦ mem_core (hV n) ⊥ fun d _ h ↦ hBV n hz
  · refine eq_empty_iff_forall_notMem.2 fun z hz ↦ ?_
    have hz' (n : ℕ) : z ∉ core (U n) ∧ z ∉ core (V n) := by
      have := mem_iInter.1 hz n
      exact not_or.1 this
    let F : ℕ → Set (Stairs ρ) := fun i ↦
      if (Nat.unpair i).1 = 0 then (U (Nat.unpair i).2)ᶜ else (V (Nat.unpair i).2)ᶜ
    have hout {O : Set (Stairs ρ)} (ho : IsOpen O) (hzO : z ∉ core O) (b : OmegaOne) :
        ∃ d, b ≤ d ∧ ∃ h : ρ z ≤ d, pt d z h ∈ Oᶜ := by
      by_contra hc
      push Not at hc
      exact hzO (mem_core ho b fun d hd h ↦ not_not.1 (hc d hd h))
    obtain ⟨d, hd, hF⟩ := exists_common (z := z) (F := F) (fun i ↦ by
        simp only [F]
        split_ifs
        · exact (hU _).isClosed_compl
        · exact (hV _).isClosed_compl) fun i b ↦ by
      simp only [F]
      split_ifs
      · exact hout (hU _) (hz' _).1 b
      · exact hout (hV _) (hz' _).2 b
    have hmem : pt d z hd ∈ ⋂ n, L n := by
      refine mem_iInter.2 fun n ↦ ?_
      have h1 := hF (Nat.pair 0 n)
      have h2 := hF (Nat.pair 1 n)
      simp only [F, Nat.unpair_pair, one_ne_zero, ite_true, ite_false] at h1 h2
      by_contra hc
      have h3 : pt d z hd ∈ U n ∪ V n := by rw [hE n]; exact hc
      exact h3.elim h1 h2
    rw [hLe] at hmem
    exact hmem

end TopologyByExample.OpenProblems.Resolved.Staircase
