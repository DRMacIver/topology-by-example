/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FinitePointedPower
public import TopologyByExample.Spaces.SigmaProduct.LargeIndex
public import TopologyByExample.Theorems.SparseTwin022
public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Topology.InductiveDimension.Classes
import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# Σ-powers of a compact metrizable group

For a compact metrizable group `M` and an index type `I`, the Σ-power `sigmaProduct I M` is the
subspace of `I → M` of the functions with countable support. We record its cardinality and the
values that do not need `M` to be discrete.

## Main statements

* `TopologyByExample.SigmaPowers.normalSpace`: Σ-powers are normal.
* `TopologyByExample.SigmaPowers.ccc`: they satisfy the countable chain condition.
* `TopologyByExample.SigmaPowers.not_compact`, `not_locallyCompact`, `not_completelyNormal`: the
  failures for uncountable `I`.
* `TopologyByExample.SigmaPowers.pathPreconnected`, `locallyPathConnected`: the two properties
  pass from `M` to its Σ-powers.
* `TopologyByExample.SigmaPowers.card_continuum`, `card_power`, `card_large`: the cardinalities.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.SigmaPowers

open SigmaProduct

variable {I M : Type} [Group M] [TopologicalSpace M]

/-- The truncation of a function to a finite set of coordinates. -/
private noncomputable def cut (x : I → M) (F : Finset I) : sigmaProduct I M :=
  pad (F : Set I) F.countable_toSet fun i ↦ x i

omit [TopologicalSpace M] in
private theorem cut_of_mem (x : I → M) {F : Finset I} {i : I} (h : i ∈ F) :
    (cut x F).val i = x i := padFun_of_mem (fun j : (F : Set I) ↦ x j) h

omit [TopologicalSpace M] in
private theorem cut_of_notMem (x : I → M) {F : Finset I} {i : I} (h : i ∉ F) :
    (cut x F).val i = 1 := padFun_of_notMem (fun j : (F : Set I) ↦ x j) h

private theorem tendsto_cut (x : I → M) :
    Tendsto (fun F ↦ (cut x F).val) atTop (𝓝 x) := by
  refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop ({i} : Finset I)] with F hF
  exact (cut_of_mem x (hF (Finset.mem_singleton_self i))).symm

/-- A Σ-power is dense in the full power. -/
theorem dense : Dense (sigmaProduct I M : Set (I → M)) := fun x ↦
  mem_closure_of_tendsto (tendsto_cut x) (Eventually.of_forall fun F ↦ (cut x F).property)

/-- The circle group has more than one element. -/
instance : Nontrivial Circle := by
  refine ⟨1, Circle.exp Real.pi, fun h ↦ ?_⟩
  have h' := congrArg (Subtype.val : Circle → ℂ) h
  norm_num [Circle.coe_exp, Complex.exp_pi_mul_I] at h'

/-! ### Compactness -/

/-- A Σ-power of a nontrivial compact Hausdorff group over an uncountable set is not compact. -/
theorem not_compact [T2Space M] [Nontrivial M] [Uncountable I] :
    ¬ CompactSpace (sigmaProduct I M) := by
  intro h
  have hc : IsClosed (sigmaProduct I M : Set (I → M)) :=
    (isCompact_iff_compactSpace.mpr h).isClosed
  obtain ⟨m, hm⟩ := exists_ne (1 : M)
  have hx : (fun _ : I ↦ m) ∈ (sigmaProduct I M : Set (I → M)) := by
    rw [← hc.closure_eq]
    exact dense _
  exact not_countable_univ ((show (mulSupport fun _ : I ↦ m).Countable from hx).mono
    fun _ _ ↦ hm)

/-- A Σ-power of a nontrivial compact Hausdorff group over an uncountable set is not locally
compact. -/
theorem not_locallyCompact [T2Space M] [Nontrivial M] [Uncountable I] :
    ¬ LocallyCompactSpace (sigmaProduct I M) := by
  classical
  intro _
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds (1 : sigmaProduct I M)
  obtain ⟨U, hU, hUK⟩ := (mem_nhds_subtype _ _ _).1 hKn
  obtain ⟨V, hVU, hV, h1V⟩ := mem_nhds_iff.1 hU
  obtain ⟨F, u, hu, hFV⟩ := isOpen_pi_iff.1 hV _ h1V
  obtain ⟨m, hm⟩ := exists_ne (1 : M)
  let z : I → M := fun i ↦ if i ∈ F then 1 else m
  have hz : z ∈ Subtype.val '' K := by
    refine (hK.image continuous_subtypeVal).isClosed.mem_of_tendsto (tendsto_cut z)
      (Eventually.of_forall fun G ↦ mem_image_of_mem _ (hUK (hVU (hFV fun i hi ↦ ?_))))
    have h1 : (cut z G).val i = 1 := by
      by_cases hG : i ∈ G
      · rw [cut_of_mem z hG]; exact ite_eq_left hi
      · exact cut_of_notMem z hG
    rw [h1]
    exact (hu i hi).2
  obtain ⟨y, -, hy⟩ := hz
  refine not_countable_univ ((F.countable_toSet.union y.property).mono fun i _ ↦ ?_)
  by_cases hi : i ∈ F
  · exact Or.inl hi
  · refine Or.inr ?_
    rw [mem_mulSupport, hy]
    simpa [z, hi] using hm

/-! ### Normality -/

/-- If finitely many coordinates of `p` can be approximated by points of a closed set `C` whose
supports lie in the countable set `J` whenever the coordinates do, then the truncation of `p` to
`J` lies in `C`. -/
private theorem pad_mem {C : Set (sigmaProduct I M)} (hC : IsClosed C)
    {J : Set I} (hJ : J.Countable) (p : I → M) {W : ℕ → M → Set M}
    (hW : ∀ m, (𝓝 m).HasBasis (fun _ ↦ True) fun n ↦ W n m) (c : Finset I → ℕ → sigmaProduct I M)
    (hcC : ∀ F n, c F n ∈ C) (hcp : ∀ F n, ∀ i ∈ F, ∀ k ≤ n, (c F n).val i ∈ W k (p i))
    (hcJ : ∀ F : Finset I, (F : Set I) ⊆ J → ∀ n, mulSupport (c F n).val ⊆ J) :
    pad J hJ (fun i : J ↦ p i) ∈ C := by
  classical
  let q : Finset I × ℕ → sigmaProduct I M := fun a ↦ c (a.1.filter (· ∈ J)) a.2
  refine hC.mem_of_tendsto (f := q) (b := atTop) ?_ (Eventually.of_forall fun a ↦ hcC _ _)
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro i
  rw [pad_val]
  by_cases hi : i ∈ J
  · rw [padFun_of_mem _ hi, (hW (p i)).tendsto_right_iff]
    intro k _
    filter_upwards [eventually_ge_atTop (({i} : Finset I), k)] with a ha
    exact hcp _ _ i (Finset.mem_filter.mpr ⟨ha.1 (Finset.mem_singleton_self i), hi⟩) k ha.2
  · rw [padFun_of_notMem _ hi]
    refine tendsto_const_nhds.congr fun a ↦ ?_
    by_contra h
    exact hi (hcJ _ (fun j hj ↦ (Finset.mem_filter.1 hj).2) a.2 (Ne.symm h))

/-- Disjoint closed subsets of a Σ-power of a metrizable group have disjoint closures in the full
power. -/
theorem disjoint_closure [MetrizableSpace M] {A B : Set (sigmaProduct I M)} (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) :
    Disjoint (closure (Subtype.val '' A)) (closure (Subtype.val '' B)) := by
  let _ : MetricSpace M := metrizableSpaceMetric M
  let W : ℕ → M → Set M := fun n m ↦ Metric.ball m (1 / ((n : ℝ) + 1))
  have hW (m : M) : (𝓝 m).HasBasis (fun _ ↦ True) fun n ↦ W n m :=
    Metric.nhds_basis_ball_inv_nat_succ
  rw [Set.disjoint_left]
  intro p hpA hpB
  have key {C : Set (sigmaProduct I M)} (hC : p ∈ closure (Subtype.val '' C)) (F : Finset I)
      (n : ℕ) : ∃ x ∈ C, ∀ i ∈ F, ∀ k ≤ n, x.val i ∈ W k (p i) := by
    have hn : (F : Set I).pi (fun i ↦ W n (p i)) ∈ 𝓝 p :=
      set_pi_mem_nhds F.finite_toSet fun i _ ↦ (hW (p i)).mem_of_mem trivial
    obtain ⟨_, hx, x, hxC, rfl⟩ := mem_closure_iff_nhds.mp hC _ hn
    exact ⟨x, hxC, fun i hi k hk ↦ Metric.ball_subset_ball
      (Nat.one_div_le_one_div hk) (hx i hi)⟩
  choose a haA hap using key hpA
  choose b hbB hbp using key hpB
  obtain ⟨J, hJ, hJF⟩ := exists_countable_closed_off
    (fun F ↦ (⋃ n, mulSupport (a F n).val) ∪ ⋃ n, mulSupport (b F n).val)
    (fun F ↦ (countable_iUnion fun n ↦ (a F n).property).union
      (countable_iUnion fun n ↦ (b F n).property))
  exact disjoint_left.1 hAB
    (pad_mem hA hJ p hW a haA hap fun F hF n ↦
      (subset_iUnion (fun n ↦ mulSupport (a F n).val) n).trans
        (subset_union_left.trans (hJF F hF)))
    (pad_mem hB hJ p hW b hbB hbp fun F hF n ↦
      (subset_iUnion (fun n ↦ mulSupport (b F n).val) n).trans
        (subset_union_right.trans (hJF F hF)))

/-- Σ-powers of compact metrizable groups are normal. -/
theorem normalSpace [CompactSpace M] [MetrizableSpace M] : NormalSpace (sigmaProduct I M) := by
  refine ⟨fun A B hA hB hAB ↦ ?_⟩
  exact ((normal_separation isClosed_closure isClosed_closure
    (disjoint_closure hA hB hAB)).preimage continuous_subtypeVal).mono
    (fun x hx ↦ subset_closure (mem_image_of_mem _ hx))
    (fun x hx ↦ subset_closure (mem_image_of_mem _ hx))

/-! ### The countable chain condition and complete normality -/

/-- Σ-powers of compact metrizable groups satisfy the countable chain condition. -/
theorem ccc [CompactSpace M] [MetrizableSpace M] :
    ∀ S : Set (Set (sigmaProduct I M)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S hS hd
  let g : FinitePointedPower (Additive M) I → sigmaProduct I M := fun x ↦
    ⟨fun i ↦ (x.val i).toMul, (show (Function.support x.val).Finite from x.property).countable⟩
  have hg : Continuous g := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    exact (continuous_toMul (X := M)).comp
      ((continuous_apply (A := fun _ : I ↦ Additive M) i).comp continuous_subtypeVal)
  have : SecondCountableTopology (Additive M) := inferInstanceAs (SecondCountableTopology M)
  have : MetrizableSpace (Additive M) := inferInstanceAs (MetrizableSpace M)
  refine (countable_setOf_preimage_nonempty_of_ccc hg FinitePointedPower.ccc
    (fun s hs ↦ (hS s hs).1) hd).mono
    fun s hs ↦ (⟨hs, ?_⟩ : s ∈ {s ∈ S | (g ⁻¹' s).Nonempty})
  obtain ⟨ho, x, hx⟩ := hS s hs
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 ho
  obtain ⟨y, hyV, hy⟩ := (FinitePointedPower.dense (B := Additive M) (ι := I)).inter_open_nonempty
    ((fun (z : I → Additive M) i ↦ (z i).toMul) ⁻¹' V)
    (hV.preimage (continuous_pi fun i ↦ continuous_toMul.comp (continuous_apply i)))
    ⟨fun i ↦ Additive.ofMul (x.val i), hx⟩
  exact ⟨⟨y, hy⟩, hyV⟩

/-- A Σ-power of a nontrivial compact metrizable group over an uncountable set is not completely
normal: it contains the product of a Σ-power, which is not perfectly normal, and an infinite compact
metrizable space. -/
theorem not_completelyNormal [CompactSpace M] [MetrizableSpace M] [Nontrivial M] [Uncountable I] :
    ¬ CompletelyNormalSpace (sigmaProduct I M) := by
  intro h
  have hI : ¬ Countable I := not_countable_iff.mpr ‹_›
  obtain ⟨e⟩ : Nonempty (I ⊕ ℕ ≃ I) := by
    rw [← Cardinal.eq, mk_sum, lift_id, lift_id, mk_nat]
    exact add_eq_left (aleph0_le_mk I) (aleph0_le_mk I)
  let r : sigmaProduct (I ⊕ ℕ) M → sigmaProduct I M := fun x ↦
    ⟨x.val ∘ e.symm, x.property.preimage e.symm.injective⟩
  have hr : IsInducing r := by
    refine IsInducing.of_comp (g := fun y : sigmaProduct I M ↦ y.val ∘ e) ?_ ?_ ?_
    · exact Continuous.subtype_mk (continuous_pi fun i ↦
        (continuous_apply (A := fun _ : I ⊕ ℕ ↦ M) (e.symm i)).comp continuous_subtypeVal) _
    · exact continuous_pi fun i ↦ (continuous_apply (e i)).comp continuous_subtypeVal
    · have he : (fun y : sigmaProduct I M ↦ y.val ∘ e) ∘ r = Subtype.val := by
        funext x j
        simp [r]
      rw [he]
      exact IsInducing.subtypeVal
  have hp : CompletelyNormalSpace (sigmaProduct I M × (ℕ → M)) :=
    (hr.comp (isEmbedding_glue (J := I) (M := M)).isInducing).completelyNormalSpace
  refine not_completelyNormalSpace_prod_of_firstCountable (X := sigmaProduct I M) (Y := ℕ → M)
    (not_perfectlyNormalSpace hI) (fun hd ↦ ?_) hp
  have : Finite (ℕ → M) := finite_of_compact_of_discrete
  exact not_finite (ℕ → M)

/-! ### Paths and clopen sets -/

/-- Points of a Σ-power are joined inside a box as soon as their coordinates are. -/
private theorem joinedIn {U : I → Set M} {x y : sigmaProduct I M}
    (h : ∀ i, JoinedIn (U i) (x.val i) (y.val i)) :
    JoinedIn {z : sigmaProduct I M | ∀ i, z.val i ∈ U i} x y := by
  classical
  have hγ (i : I) : ∃ γ : Path (x.val i) (y.val i), (∀ t, γ t ∈ U i) ∧
      (x.val i = 1 → y.val i = 1 → ∀ t, γ t = 1) := by
    by_cases hi : x.val i = 1 ∧ y.val i = 1
    · refine ⟨(Path.refl (1 : M)).cast hi.1 hi.2, fun t ↦ ?_, fun _ _ _ ↦ rfl⟩
      have hm := (h i).source_mem
      rw [hi.1] at hm
      exact hm
    · exact ⟨(h i).somePath, (h i).somePath_mem, fun h₁ h₂ ↦ (hi ⟨h₁, h₂⟩).elim⟩
  choose γ hU h1 using hγ
  refine ⟨⟨⟨fun t ↦ ⟨fun i ↦ γ i t, (x.property.union y.property).mono fun i hi ↦ ?_⟩, ?_⟩, ?_, ?_⟩,
    fun t i ↦ hU i t⟩
  · by_contra hn
    have hn' := not_or.mp hn
    exact hi (h1 i (not_not.mp hn'.1) (not_not.mp hn'.2) t)
  · exact (continuous_pi fun j ↦ (γ j).continuous).subtype_mk _
  · exact Subtype.ext (funext fun i ↦ (γ i).source)
  · exact Subtype.ext (funext fun i ↦ (γ i).target)

/-- Σ-powers of path connected groups are path connected. -/
theorem pathPreconnected [PathConnectedSpace M] : PathPreconnectedSpace (sigmaProduct I M) :=
  ⟨fun x y ↦ (joinedIn (U := fun _ ↦ univ) (x := x) (y := y)
    fun _ ↦ joinedIn_univ.mpr (PathConnectedSpace.joined _ _)).joined⟩

/-- Σ-powers of path connected and locally path connected groups are locally path connected. -/
theorem locallyPathConnected [PathConnectedSpace M] [LocallyPathConnectedSpace M] :
    LocallyPathConnectedSpace (sigmaProduct I M) := by
  classical
  refine ⟨fun x ↦ hasBasis_self.mpr fun s hs ↦ ?_⟩
  obtain ⟨V, hV, hVs⟩ := (mem_nhds_subtype _ _ _).1 hs
  rw [nhds_pi, Filter.mem_pi] at hV
  obtain ⟨F, hF, u, hu, hFV⟩ := hV
  choose w hw hwu using fun i ↦ (path_connected_basis (x.val i)).mem_iff.mp (hu i)
  let U : I → Set M := fun i ↦ if i ∈ F then w i else univ
  have hU (i : I) : IsPathConnected (U i) := by
    by_cases hi : i ∈ F
    · simpa only [U, ite_eq_left hi] using (hw i).2
    · simpa only [U, ite_eq_right hi] using isPathConnected_univ
  have hx (i : I) : x.val i ∈ U i := by
    by_cases hi : i ∈ F
    · simpa only [U, ite_eq_left hi] using mem_of_mem_nhds (hw i).1
    · simp only [U, ite_eq_right hi, mem_univ]
  refine ⟨{z | ∀ i, z.val i ∈ U i}, ?_, ⟨x, hx, fun {y} hy ↦
    joinedIn fun i ↦ (hU i).joinedIn _ (hx i) _ (hy i)⟩, ?_⟩
  · refine mem_of_superset (continuous_subtypeVal.continuousAt.preimage_mem_nhds
      (set_pi_mem_nhds hF fun i _ ↦ (hw i).1)) fun z hz i ↦ ?_
    by_cases hi : i ∈ F
    · simpa only [U, ite_eq_left hi] using hz i hi
    · simp only [U, ite_eq_right hi, mem_univ]
  · refine fun z hz ↦ hVs (hFV fun i hi ↦ hwu i ?_)
    have h := hz i
    rwa [show U i = w i from ite_eq_left hi] at h

/-- Σ-powers of a totally disconnected compact Hausdorff group are zero-dimensional. -/
theorem zeroDimensional [CompactSpace M] [T2Space M] [TotallyDisconnectedSpace M] :
    ZeroDimensionalSpace (sigmaProduct I M) := by
  have hb : IsTopologicalBasis {s : Set (I → M) | IsClopen s} :=
    zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp inferInstance
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs.isOpen) fun x U hx hU ↦ ?_
  obtain ⟨V, hV, rfl⟩ := hU
  obtain ⟨W, hW, hxW, hWV⟩ := hb.exists_subset_of_mem_open hx hV
  exact ⟨_, IsClopen.preimage hW continuous_subtypeVal, hxW, preimage_mono hWV⟩

/-! ### Cardinality -/

omit [TopologicalSpace M] in
private theorem card_ge [Nontrivial M] : #I ≤ #(sigmaProduct I M) := by
  classical
  obtain ⟨m, hm⟩ := exists_ne (1 : M)
  exact mk_le_of_injective (single_injective (I := I) hm)

omit [TopologicalSpace M] in
/-- A point of a Σ-power is determined by the countable graph of its restriction to its support. -/
private theorem card_le {κ : Cardinal.{0}} (hκ : κ ^ ℵ₀ = κ) (hI : #I ≤ κ) (hM : #M ≤ κ)
    (h0 : ℵ₀ ≤ κ) : #(sigmaProduct I M) ≤ κ := by
  let g : sigmaProduct I M → {t : Set (I × M) // #t ≤ ℵ₀} := fun x ↦
    ⟨(fun i ↦ (i, x.val i)) '' mulSupport x.val, (x.property.image _).le_aleph0⟩
  have hg : Injective g := by
    intro x y hxy
    have key {x y : sigmaProduct I M} (h : (g x).val = (g y).val) (i : I) (hi : x.val i ≠ 1) :
        x.val i = y.val i := by
      obtain ⟨j, -, hj⟩ : (i, x.val i) ∈ (g y).val := h ▸ ⟨i, hi, rfl⟩
      obtain ⟨rfl, h2⟩ := Prod.ext_iff.mp hj
      exact h2.symm
    refine Subtype.ext (funext fun i ↦ ?_)
    have h := congrArg Subtype.val hxy
    by_cases hi : x.val i = 1
    · by_contra hn
      exact hn (key h.symm i fun h' ↦ hn (hi.trans h'.symm)).symm
    · exact key h i hi
  calc #(sigmaProduct I M) ≤ _ := mk_le_of_injective hg
    _ ≤ max #(I × M) ℵ₀ ^ ℵ₀ := mk_bounded_set_le _ _
    _ ≤ κ ^ ℵ₀ := by
      refine power_le_power_right (max_le ?_ h0)
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' hI hM).trans (mul_eq_self h0).le
    _ = κ := hκ

variable [CompactSpace M] [MetrizableSpace M]

omit [Group M] in
private theorem card_factor : #M ≤ 𝔠 := by
  exact cardinal_mk_le_continuum_of_secondCountable_t0

/-- Over an index set of cardinality `𝔠` the Σ-power has cardinality `𝔠`. -/
theorem card_continuum [Nontrivial M] (h : #I = 𝔠) : #(sigmaProduct I M) = 𝔠 :=
  le_antisymm (card_le continuum_power_aleph0 h.le card_factor aleph0_le_continuum)
    (h ▸ card_ge)

/-- Over an index set of cardinality `2 ^ 𝔠` the Σ-power has cardinality `2 ^ 𝔠`. -/
theorem card_power [Nontrivial M] (h : #I = 2 ^ 𝔠) : #(sigmaProduct I M) = 2 ^ 𝔠 :=
  le_antisymm (card_le (by rw [← power_mul, continuum_mul_aleph0]) h.le
    (card_factor.trans (cantor _).le) (aleph0_le_continuum.trans (cantor _).le)) (h ▸ card_ge)

omit [TopologicalSpace M] [CompactSpace M] [MetrizableSpace M] in
/-- Over a larger index set the Σ-power has more than `2 ^ 𝔠` points. -/
theorem card_large [Nontrivial M] (h : 2 ^ 𝔠 < #I) : ¬ #(sigmaProduct I M) ≤ 2 ^ 𝔠 :=
  not_le_of_gt (h.trans_le card_ge)

end TopologyByExample.SigmaPowers
