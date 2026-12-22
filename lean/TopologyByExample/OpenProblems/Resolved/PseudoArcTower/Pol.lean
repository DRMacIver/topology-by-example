/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.OpenProblems.Resolved.PseudoArcTower.Tower
import TopologyByExample.OpenProblems.Resolved.PseudoArcTower.Core
import TopologyByExample.Spaces.PseudoArc
import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesOperators
import Mathlib.Topology.Separation.PerfectlyNormal
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Fixed points without paths between countable and strong infinite dimension

There is a compact metrizable space with the fixed-point property which is totally path
disconnected, weakly infinite-dimensional and not countable-dimensional.

The space is a scaled tower of the pseudo-arc. The factors vanish exactly off a totally
disconnected subset of the countable power which is not countable-dimensional, so every other
point of the tower has finite support. Weak infinite dimension follows since the
complement of a totally disconnected set is countable-dimensional. The core lies over a set of
sequences of reals meeting every closed set with full first projection. Its odd coordinates
record the distances to the complements of open sets defining the core.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Metric Filter

namespace TopologyByExample.PseudoArcTower

open PolishSpaces OpenProblems.FrontierMined

local notation "C" => PseudoArcConstruction.carrier
local notation "S" => (ℕ → PseudoArcConstruction.carrier)
local notation "R" => (ℕ → ℝ)

/-! ### Dimension of a tower -/

section Dimension

variable {P : Set (ℝ × ℝ)} (F : Factors P)

/-- The points of the tower at which no scale vanishes. -/
private def full : Set F.Tower := {x | ∀ n, F.height n x ≠ 0}

/-- Normalized coordinates of a point without vanishing scales. -/
private noncomputable def norm (x : full F) (n : ℕ) : P :=
  ⟨(F.height n x.val)⁻¹ • x.val.val n, F.inv_smul_mem (x.property n)⟩

private theorem continuous_norm (hc : IsCompact P) : Continuous (norm F) := by
  refine continuous_pi fun n ↦ Continuous.subtype_mk ?_ _
  exact (((F.continuous_height hc n).comp continuous_subtypeVal).inv₀
    fun x : full F ↦ x.property n).smul
    ((continuous_apply n).comp (continuous_subtypeVal.comp continuous_subtypeVal))

private theorem norm_pt (p : ℕ → P) (hp : F.pt p ∈ full F) : norm F ⟨F.pt p, hp⟩ = p := by
  refine funext fun n ↦ Subtype.ext ?_
  have h := hp n
  change (F.height n (F.pt p))⁻¹ • (F.scale n p • (p n : ℝ × ℝ)) = p n
  rw [F.height_pt] at h ⊢
  exact inv_smul_smul₀ h _

private theorem pt_norm (x : full F) : F.pt (norm F x) = x.val := by
  obtain ⟨⟨_, p, rfl⟩, hp⟩ := x
  exact congrArg F.pt (norm_pt F p hp)

private theorem mem_full (p : ℕ → P) : F.pt p ∈ full F ↔ ∀ n, F.rho n p ≠ 0 := by
  constructor
  · intro h n h0
    refine h n ?_
    rw [F.height_pt]
    exact Finset.prod_eq_zero (Finset.mem_range.mpr n.lt_succ_self) h0
  · intro h n
    rw [F.height_pt]
    exact Finset.prod_ne_zero_iff.mpr fun i _ ↦ h i

private theorem full_td (hc : IsCompact P)
    (h : IsTotallyDisconnected {p : ℕ → P | ∀ n, F.rho n p ≠ 0}) :
    IsTotallyDisconnected (full F) := by
  apply totallyDisconnectedSpace_subtype_iff.mp
  refine ⟨fun s _ hs x hx y hy ↦ ?_⟩
  have he : norm F x = norm F y := by
    refine h (norm F '' s) ?_ (hs.image _ (continuous_norm F hc).continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
    rintro _ ⟨z, -, rfl⟩
    refine (mem_full F _).mp ?_
    rw [pt_norm]
    exact z.property
  exact Subtype.ext ((pt_norm F x).symm.trans ((congrArg F.pt he).trans (pt_norm F y)))

private theorem embedding_full (hc : IsCompact P) :
    IsEmbedding fun p : {p : ℕ → P | ∀ n, F.rho n p ≠ 0} ↦ F.pt p.val := by
  let j : {p : ℕ → P | ∀ n, F.rho n p ≠ 0} → full F :=
    fun p ↦ ⟨F.pt p.val, (mem_full F _).mpr p.property⟩
  have hj : Continuous j := (F.continuous_pt.comp continuous_subtypeVal).subtype_mk _
  have he : norm F ∘ j = Subtype.val := funext fun p ↦ norm_pt F p.val _
  exact IsEmbedding.subtypeVal.comp
    (IsEmbedding.of_comp hj (continuous_norm F hc) (he ▸ IsEmbedding.subtypeVal))

private theorem dim_fin (n : ℕ) : CountableDimensionalSpace (Fin n → ℝ × ℝ) := by
  induction n with
  | zero => exact countableDimensional_of_subsingleton
  | succ n ih =>
    have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
    have : CountableDimensionalSpace ℝ := embeddableInRealLine_countableDimensional
    have : CountableDimensionalSpace (ℝ × ℝ) := prod_countableDimensional
    have : CountableDimensionalSpace ((ℝ × ℝ) × (Fin n → ℝ × ℝ)) := prod_countableDimensional
    let f : (Fin (n + 1) → ℝ × ℝ) → (ℝ × ℝ) × (Fin n → ℝ × ℝ) := fun x ↦ (x 0, fun i ↦ x i.succ)
    let g : (ℝ × ℝ) × (Fin n → ℝ × ℝ) → Fin (n + 1) → ℝ × ℝ := fun z ↦ Fin.cons z.1 z.2
    have hf : Continuous f := by fun_prop
    have hg : Continuous g := continuous_pi fun i ↦ by
      refine Fin.cases ?_ (fun j ↦ ?_) i
      · exact continuous_fst
      · exact (continuous_apply j).comp continuous_snd
    have hl : Function.LeftInverse g f := fun x ↦ funext fun i ↦ by
      refine Fin.cases rfl (fun _ ↦ rfl) i
    exact countableDimensionalSpace_of_isEmbedding (hl.isEmbedding hg hf)

private theorem height_zero {m n : ℕ} (h : m ≤ n) {x : F.Tower} (hm : F.height m x = 0) :
    F.height n x = 0 := by
  obtain ⟨p, rfl⟩ := F.surjective_pt x
  rw [F.height_pt] at hm ⊢
  exact F.scale_eq_zero h hm

private theorem dim_slice (hc : IsCompact P) (n : ℕ) :
    CountableDimensionalSpace {x : F.Tower | F.height n x = 0} := by
  have := F.compactSpace hc
  have hK : IsClosed {x : F.Tower | F.height n x = 0} :=
    isClosed_eq (F.continuous_height hc n) continuous_const
  have : CompactSpace {x : F.Tower | F.height n x = 0} :=
    isCompact_iff_compactSpace.mp hK.isCompact
  let f : {x : F.Tower | F.height n x = 0} → Fin n → ℝ × ℝ := fun x i ↦ x.val.val i
  have hf : Continuous f := continuous_pi fun i ↦
    (continuous_apply i.val).comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have hz (x : {x : F.Tower | F.height n x = 0}) (m : ℕ) (hm : n ≤ m) : x.val.val m = 0 := by
    obtain ⟨p, -, he⟩ := F.exists_coord m x.val
    rw [he, height_zero F hm x.property, zero_smul]
  have hi : Function.Injective f := fun x y h ↦ by
    refine Subtype.ext (Subtype.ext (funext fun m ↦ ?_))
    rcases lt_or_ge m n with hm | hm
    · exact congrFun h ⟨m, hm⟩
    · rw [hz x m hm, hz y m hm]
  have := dim_fin n
  exact countableDimensionalSpace_of_isEmbedding (hf.isClosedEmbedding hi).isEmbedding

private theorem dim_compl (hc : IsCompact P) :
    CountableDimensionalSpace ((full F)ᶜ : Set F.Tower) := by
  refine countableDimensional_of_countable_cover
    (fun n : ℕ ↦ {x : ((full F)ᶜ : Set F.Tower) | F.height n x.val = 0}) ?_ fun n ↦ ?_
  · refine eq_univ_of_forall fun x ↦ ?_
    have hx : ¬∀ n, F.height n x.val ≠ 0 := x.property
    push Not at hx
    exact mem_iUnion.mpr hx
  · have := dim_slice F hc n
    let f : {x : ((full F)ᶜ : Set F.Tower) | F.height n x.val = 0} →
        {x : F.Tower | F.height n x = 0} := fun x ↦ ⟨x.val.val, x.property⟩
    have hf : IsEmbedding f := (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp
      (show IsEmbedding (fun x : {x : ((full F)ᶜ : Set F.Tower) | F.height n x.val = 0} ↦
        x.val.val) from IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
    exact countableDimensionalSpace_of_isEmbedding hf

end Dimension

/-! ### The system of equations -/

/-- First plane coordinates of the even terms. -/
private def even (p : S) (n : ℕ) : ℝ := (p (2 * n)).val.1

private theorem continuous_even : Continuous even := by
  unfold even
  fun_prop

/-- The odd terms lie over prescribed functions of the even ones. -/
private def graph (d : ℕ → C(R, ℝ)) : Set S := {p | ∀ k, (p (2 * k + 1)).val.1 = d k (even p)}

private theorem isClosed_graph (d : ℕ → C(R, ℝ)) : IsClosed (graph d) := by
  unfold graph
  rw [ofPred_forall]
  refine isClosed_iInter fun k ↦ isClosed_eq ?_ ((d k).continuous.comp continuous_even)
  fun_prop

private theorem exists_solution (d : ℕ → C(R, ℝ)) (hd : ∀ k x, d k x ∈ Icc (0 : ℝ) 1)
    (h : ℕ → C(S, ℝ)) (h0 : ∀ n p, (p (2 * n + 2)).val = (0, 0) → h n p ≤ 0)
    (h1 : ∀ n p, (p (2 * n + 2)).val = (1, 0) → 0 ≤ h n p) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    ∃ p ∈ graph d, even p 0 = t ∧ ∀ n, h n p = 0 := by
  have hex (m : ℕ) : ∃ f : C(S, ℝ), (∀ p, (p m).val = (0, 0) → f p ≤ 0) ∧
      (∀ p, (p m).val = (1, 0) → 0 ≤ f p) ∧
      (∀ p, f p = 0 → (∀ k, m = 2 * k + 1 → (p (2 * k + 1)).val.1 = d k (even p)) ∧
        (∀ n, m = 2 * n + 2 → h n p = 0) ∧ (m = 0 → even p 0 = t)) := by
    obtain rfl | ⟨k, rfl⟩ | ⟨n, rfl⟩ :
        m = 0 ∨ (∃ k, m = 2 * k + 1) ∨ ∃ n, m = 2 * n + 2 := by
      rcases Nat.even_or_odd' m with ⟨k, rfl | rfl⟩
      · rcases k with _ | k
        · exact Or.inl rfl
        · exact Or.inr (Or.inr ⟨k, rfl⟩)
      · exact Or.inr (Or.inl ⟨k, rfl⟩)
    · refine ⟨⟨fun p ↦ (p 0).val.1 - t, by fun_prop⟩, fun p hp ↦ ?_, fun p hp ↦ ?_, fun p hp ↦
        ⟨fun k hk ↦ by omega, fun n hn ↦ by omega, fun _ ↦ sub_eq_zero.mp hp⟩⟩
      · change (p 0).val.1 - t ≤ 0
        rw [hp]
        linarith [ht.1]
      · change 0 ≤ (p 0).val.1 - t
        rw [hp]
        linarith [ht.2]
    · refine ⟨⟨fun p ↦ (p (2 * k + 1)).val.1 - d k (even p),
        (by fun_prop : Continuous fun p : S ↦ (p (2 * k + 1)).val.1).sub
          ((d k).continuous.comp continuous_even)⟩, fun p hp ↦ ?_, fun p hp ↦ ?_, fun p hp ↦
        ⟨fun j hj ↦ ?_, fun n hn ↦ by omega, fun _ ↦ by omega⟩⟩
      · change (p (2 * k + 1)).val.1 - d k (even p) ≤ 0
        rw [hp]
        linarith [(hd k (even p)).1]
      · change 0 ≤ (p (2 * k + 1)).val.1 - d k (even p)
        rw [hp]
        linarith [(hd k (even p)).2]
      · obtain rfl : k = j := by omega
        exact sub_eq_zero.mp hp
    · refine ⟨h n, h0 n, h1 n, fun p hp ↦ ⟨fun j hj ↦ by omega, fun j hj ↦ ?_,
        fun _ ↦ by omega⟩⟩
      obtain rfl : n = j := by omega
      exact hp
  choose f hf0 hf1 hf using hex
  obtain ⟨p, hp⟩ := exists_common_zero PseudoArcConstruction.isCompact_carrier
    PseudoArcConstruction.isConnected_carrier PseudoArcConstruction.zero_mem_carrier
    PseudoArcConstruction.one_mem_carrier f hf0 hf1
  exact ⟨p, fun k ↦ (hf _ p (hp _)).1 k rfl, (hf 0 p (hp 0)).2.2 rfl,
    fun n ↦ (hf _ p (hp _)).2.1 n rfl⟩

/-! ### The core -/

/-- A subset of the pseudo-arc in a vertical line has at most one point if it is connected. -/
private theorem fibre_subsingleton {A : Set C} (hA : IsPreconnected A)
    (h : ∀ x ∈ A, ∀ y ∈ A, x.val.1 = y.val.1) : A.Subsingleton := by
  intro x hx y hy
  have hJ : IsPreconnected ((fun z : C ↦ z.val.2) '' A) := hA.image _ (by fun_prop)
  have hmem (t : unitInterval) :
      ((x.val.1, AffineMap.lineMap x.val.2 y.val.2 (t : ℝ)) : ℝ × ℝ) ∈ C := by
    have hs : AffineMap.lineMap x.val.2 y.val.2 (t : ℝ) ∈ uIcc x.val.2 y.val.2 := by
      rw [← segment_eq_uIcc, segment_eq_image_lineMap]
      exact mem_image_of_mem _ t.property
    obtain ⟨z, hz, he⟩ := hJ.ordConnected.uIcc_subset (mem_image_of_mem _ hx)
      (mem_image_of_mem _ hy) hs
    rw [← he, h x hx z hz]
    exact z.property
  refine PseudoArcConstruction.totallyPathDisconnectedSpace.eq_of_joined x y
    ⟨⟨⟨fun t ↦ ⟨_, hmem t⟩, ?_⟩, ?_, ?_⟩⟩
  · refine Continuous.subtype_mk (continuous_const.prodMk ?_) _
    exact AffineMap.lineMap_continuous.comp continuous_subtypeVal
  · exact Subtype.ext (Prod.ext rfl (by simp))
  · exact Subtype.ext (Prod.ext (h x hx y hy) (by simp))

private theorem core_td {M : Set R} (hinj : ∀ x ∈ M, ∀ y ∈ M, x 0 = y 0 → x = y)
    (htd : IsTotallyDisconnected ((fun x : R ↦ x 0) '' M)) (d : ℕ → C(R, ℝ)) :
    IsTotallyDisconnected {p | p ∈ graph d ∧ even p ∈ M} := by
  intro s hs hc
  have he : ∀ x ∈ s, ∀ y ∈ s, even x = even y := by
    intro x hx y hy
    refine hinj _ (hs hx).2 _ (hs hy).2 ?_
    refine htd ((fun p ↦ even p 0) '' s) ?_ (hc.image _
      ((continuous_apply 0).comp continuous_even).continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
    rintro _ ⟨p, hp, rfl⟩
    exact ⟨even p, (hs hp).2, rfl⟩
  intro x hx y hy
  funext n
  refine fibre_subsingleton (hc.image (fun p : S ↦ p n) (by fun_prop)) ?_
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  rintro _ ⟨u, hu, rfl⟩ _ ⟨v, hv, rfl⟩
  rcases Nat.even_or_odd' n with ⟨k, rfl | rfl⟩
  · exact congrFun (he u hu v hv) k
  · change (u _).val.1 = (v _).val.1
    rw [(hs hu).1 k, (hs hv).1 k, he u hu v hv]

private theorem partition_function {L A B : Set S} (h : IsPartitionBetween L A B) :
    ∃ f : C(S, ℝ), (∀ p ∈ A, f p ≤ 0) ∧ (∀ p ∈ B, 0 ≤ f p) ∧ ∀ p, f p = 0 → p ∈ L := by
  obtain ⟨-, U, V, hU, hV, hd, hA, hB, he⟩ := h
  have hz := perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.mp
    (inferInstance : PerfectlyNormalSpace S)
  obtain ⟨u, hu, hu'⟩ := hz Uᶜ hU.isClosed_compl
  obtain ⟨v, hv, hv'⟩ := hz Vᶜ hV.isClosed_compl
  have hu0 (p : S) : p ∉ U ↔ u p = 0 := Set.ext_iff.mp hu p
  have hv0 (p : S) : p ∉ V ↔ v p = 0 := Set.ext_iff.mp hv p
  refine ⟨v - u, fun p hp ↦ ?_, fun p hp ↦ ?_, fun p hp ↦ ?_⟩
  · rw [ContinuousMap.sub_apply, (hv0 p).mp (disjoint_left.mp hd (hA hp))]
    linarith [(hu' p).1]
  · rw [ContinuousMap.sub_apply, (hu0 p).mp (disjoint_right.mp hd (hB hp))]
    linarith [(hv' p).1]
  · rw [ContinuousMap.sub_apply, sub_eq_zero] at hp
    by_contra hL
    rcases he.symm.subset (show p ∈ Lᶜ from hL) with hpU | hpV
    · exact (hu0 p).mpr (hp.symm.trans ((hv0 p).mp (disjoint_left.mp hd hpU))) hpU
    · exact (hv0 p).mpr (hp.trans ((hu0 p).mp (disjoint_right.mp hd hpV))) hpV

private theorem core_not_countableDimensional {M : Set R}
    (hM : ∀ K ⊆ {x : R | ∀ n, x n ∈ Prod.fst '' C}, IsClosed K →
      Icc (0 : ℝ) 1 ⊆ (fun x : R ↦ x 0) '' K → (K ∩ M).Nonempty)
    (d : ℕ → C(R, ℝ)) (hd : ∀ k x, d k x ∈ Icc (0 : ℝ) 1) :
    ¬CountableDimensionalSpace {p | p ∈ graph d ∧ even p ∈ M} := by
  intro h
  obtain ⟨A, hA, hz⟩ := h.out
  have hz' (n : ℕ) : ZeroDimensionalSpace (Subtype.val '' A n) :=
    (Homeomorph.zeroDimensionalSpace_iff
      (IsEmbedding.subtypeVal.homeomorphImage (A n))).mp (hz n)
  have hclosed (n : ℕ) (e : ℝ × ℝ) : IsClosed {p : S | (p n).val = e} :=
    isClosed_eq (by fun_prop) continuous_const
  choose L hL hLA using fun n : ℕ ↦ exists_partitionBetween_disjoint_of_zeroDimensional (hz' n)
    (hclosed (2 * n + 2) (0, 0)) (hclosed (2 * n + 2) (1, 0))
    (disjoint_left.mpr fun p (h0 : _ = _) (h1 : _ = _) ↦ by
      simpa using congrArg Prod.fst (h0.symm.trans h1))
  choose f hf0 hf1 hf using fun n ↦ partition_function (hL n)
  let W : Set S := graph d ∩ ⋂ n, {p | f n p = 0}
  have hW : IsClosed W := (isClosed_graph d).inter
    (isClosed_iInter fun n ↦ isClosed_eq (f n).continuous continuous_const)
  obtain ⟨x, ⟨p, hp, rfl⟩, hx⟩ := hM (even '' W)
    (by rintro _ ⟨p, -, rfl⟩ n; exact mem_image_of_mem _ (p (2 * n)).property)
    (hW.isCompact.image continuous_even).isClosed (by
      intro t ht
      obtain ⟨p, hp, h0, hn⟩ := exists_solution d hd f hf0 hf1 ht
      exact ⟨even p, mem_image_of_mem _ ⟨hp, mem_iInter.mpr hn⟩, h0⟩)
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hA.symm.subset (mem_univ ⟨p, hp.1, hx⟩))
  exact disjoint_left.mp (hLA n) (hf n p (mem_iInter.mp hp.2 n)) ⟨_, hn, rfl⟩

/-! ### Factors vanishing off the core -/

private def trunc (n : ℕ) (p : S) (i : Fin n) : C := p i

private theorem continuous_trunc (n : ℕ) : Continuous (trunc n) :=
  continuous_pi fun i ↦ continuous_apply i.val

private noncomputable def near (T : Set S) (n : ℕ) (p : S) : ℝ :=
  max 0 (1 - (n + 1 : ℝ) * infDist (trunc n p) (trunc n '' T))

private noncomputable def factors (T : Set S) : Factors C where
  rho n := ⟨fun p ↦ near T n p * max 0 (if Even n ∧ n ≠ 0 then (p (n - 1)).val.1 else 1), by
    refine Continuous.mul (continuous_const.max (continuous_const.sub (continuous_const.mul
      ((continuous_infDist_pt _).comp (continuous_trunc n))))) (continuous_const.max ?_)
    split_ifs <;> fun_prop⟩
  nonneg n p := mul_nonneg (le_max_left _ _) (le_max_left _ _)
  dep n p p' h := by
    have ht : trunc n p = trunc n p' := funext fun i ↦ h i i.isLt
    change near T n p * _ = near T n p' * _
    rw [near, near, ht]
    split_ifs with hn
    · rw [h (n - 1) (by omega)]
    · rfl

private theorem near_ne_zero {T : Set S} (hT : IsClosed T) (hne : T.Nonempty) {p : S} :
    (∀ n, near T n p ≠ 0) ↔ p ∈ T := by
  constructor
  · intro h
    have ha (n : ℕ) : ∃ q ∈ T, dist (trunc n p) (trunc n q) < 1 / (n + 1 : ℝ) := by
      have hlt : (0 : ℝ) < 1 - (n + 1 : ℝ) * infDist (trunc n p) (trunc n '' T) := by
        by_contra! hle
        exact h n (max_eq_left hle)
      have : infDist (trunc n p) (trunc n '' T) < 1 / (n + 1 : ℝ) := by
        rw [lt_div_iff₀ (by positivity), mul_comm]
        linarith
      obtain ⟨_, ⟨q, hq, rfl⟩, he⟩ := (infDist_lt_iff (hne.image _)).mp this
      exact ⟨q, hq, he⟩
    choose q hq hd using ha
    refine hT.mem_of_tendsto (b := atTop) (f := q) ?_ (Eventually.of_forall hq)
    refine tendsto_pi_nhds.mpr fun i ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    filter_upwards [eventually_gt_atTop i,
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually (gt_mem_nhds hε)] with n hn hn'
    rw [dist_comm]
    exact (dist_le_pi_dist (trunc n p) (trunc n (q n)) ⟨i, hn⟩).trans_lt ((hd n).trans hn')
  · intro h n
    rw [near, infDist_zero_of_mem (mem_image_of_mem _ h)]
    norm_num

private theorem rho_ne_zero {T : Set S} (hT : IsClosed T) (hne : T.Nonempty) {p : S} :
    (∀ n, (factors T).rho n p ≠ 0) ↔ p ∈ T ∧ ∀ k, 0 < (p (2 * k + 1)).val.1 := by
  have hr (n : ℕ) : (factors T).rho n p =
    near T n p * max 0 (if Even n ∧ n ≠ 0 then (p (n - 1)).val.1 else 1) := rfl
  simp only [hr, mul_ne_zero_iff, forall_and, near_ne_zero hT hne]
  refine and_congr_right fun _ ↦ ⟨fun h k ↦ ?_, fun h n ↦ ?_⟩
  · by_contra! hle
    refine h (2 * k + 2) ?_
    rw [ite_eq_left ⟨⟨k + 1, by omega⟩, by omega⟩]
    exact max_eq_left hle
  · split_ifs with hn
    · obtain ⟨⟨k, hk⟩, h0⟩ := hn
      obtain ⟨j, rfl⟩ : ∃ j, n = 2 * j + 2 := ⟨k - 1, by omega⟩
      exact (lt_max_of_lt_right (h j)).ne'
    · norm_num

/-- There is a compact metrizable space with the fixed-point property, with no nonconstant
paths, which is weakly infinite-dimensional but not countable-dimensional. -/
public theorem exists_compact : ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧
    MetrizableSpace X ∧ TotallyPathDisconnectedSpace X ∧ FixedPointProperty X ∧
    ¬CountableDimensionalSpace X ∧ WeaklyInfiniteDimensionalSpace X := by
  have hc := PseudoArcConstruction.isCompact_carrier
  have hQ : IsCompact {x : R | ∀ n, x n ∈ Prod.fst '' C} := by
    have := isCompact_univ_pi (X := fun _ : ℕ ↦ ℝ) fun _ ↦ hc.image continuous_fst
    simpa [Set.pi] using this
  obtain ⟨M, hG, hinj, htd, hM⟩ := exists_core hQ
  obtain ⟨U, hU, rfl⟩ := hG.eq_iInter_nat
  choose d hd hd' using fun k ↦ perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.mp
    (inferInstance : PerfectlyNormalSpace R) (U k)ᶜ (hU k).isClosed_compl
  obtain ⟨p₀, hp₀, -⟩ := exists_solution d hd' (fun _ ↦ 0) (fun _ _ _ ↦ le_rfl)
    (fun _ _ _ ↦ le_rfl) (left_mem_Icc.mpr (zero_le_one (α := ℝ)))
  let F := factors (graph d)
  have hcore : {p : S | ∀ n, F.rho n p ≠ 0} = {p | p ∈ graph d ∧ even p ∈ ⋂ k, U k} := by
    ext p
    refine (rho_ne_zero (isClosed_graph d) ⟨p₀, hp₀⟩).trans (and_congr_right fun hp ↦ ?_)
    rw [mem_iInter]
    refine forall_congr' fun k ↦ ?_
    have hk : even p ∉ U k ↔ d k (even p) = 0 := Set.ext_iff.mp (hd k) (even p)
    rw [hp k, ← not_iff_not, hk]
    exact ⟨fun h ↦ (not_lt.mp h).antisymm (hd' k _).1, fun h ↦ h.symm ▸ lt_irrefl _⟩
  have := F.compactSpace hc
  refine ⟨F.Tower, inferInstance, inferInstance, inferInstance,
    F.totallyPathDisconnectedSpace PseudoArcConstruction.totallyPathDisconnectedSpace,
    F.fixedPointProperty hc PseudoArcConstruction.isConnected_carrier
      PseudoArcConstruction.zero_mem_carrier PseudoArcConstruction.one_mem_carrier
      fun ε hε ↦ ?_, fun _ ↦ ?_, weaklyInfiniteDimensional_of_td_remainder
        (full_td F hc (hcore ▸ core_td hinj htd d)) (dim_compl F hc)⟩
  · obtain ⟨n, hn⟩ := PseudoArcConstruction.exists_metricCrooked hε
    let q := (PseudoArcConstruction.stage n).intervalMap
    refine ⟨⟨fun x ↦ (q x : ℝ), continuous_subtypeVal.comp q.continuous⟩,
      fun x ↦ (q x).property,
      congrArg Subtype.val (PseudoArcConstruction.stage n).intervalMap_zero,
      congrArg Subtype.val (PseudoArcConstruction.stage n).intervalMap_one, fun x y h ↦ ?_⟩
    obtain ⟨i, hx, hy⟩ := (PseudoArcConstruction.stage n).intervalMap_fiber_link
      (iInter_subset _ n) (Subtype.ext h)
    exact hn.hasMesh i x.val hx y.val hy
  · have h := countableDimensionalSpace_of_isEmbedding (embedding_full F hc)
    rw [hcore] at h
    exact core_not_countableDimensional hM d hd' h

/-- A positive answer to TBE-OP-11618. The witness is compact. -/
public theorem op11618 : PolishObstructionRowMUA11618 := by
  obtain ⟨X, t, hc, hm, hp, hf, hn, hw⟩ := exists_compact
  let := metrizableSpaceMetric X
  exact ⟨X, t, inferInstance, inferInstance, hp, hf, hn, hw⟩

end TopologyByExample.PseudoArcTower
