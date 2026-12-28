/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CompactProfiles
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.Resolved.ProfileOpenArms
import TopologyByExample.Theorems.CompactHausdorffBatch12GruenhageKoszmider
import Mathlib.Tactic

/-!
# Completely normal Eberlein continua are hereditarily paracompact

A discrete set in a subspace of c₀ can be partitioned according to a uniform
isolating radius. In each part the finitely many large coordinates of a point
give point-finite neighbourhoods. For a completely normal continuum, the
variation argument refines them into countably many disjoint families.
Normality in each open subspace now gives collectionwise Hausdorffness,
which suffices for hereditary paracompactness of a completely normal Eberlein
compactum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.ProfileEberleinContinua

open ProfileOpenArms CompactHausdorff CompactProfiles

variable {X I Γ : Type} [TopologicalSpace X]

private theorem uniform_radii [TopologicalSpace I] [DiscreteTopology I] {u : I → Γ → ℝ}
    (he : IsEmbedding u) (i : I) :
    ∃ n : ℕ, ∀ j, (∀ s, |u j s - u i s| < 1 / ((n : ℝ) + 1)) → j = i := by
  by_contra! h
  choose f hf hn using h
  have ht : Tendsto f atTop (𝓝 i) := by
    apply he.tendsto_nhds_iff.mpr
    apply tendsto_pi_nhds.mpr
    intro s
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    filter_upwards [(tendsto_one_div_add_atTop_nhds_zero_nat
      (𝕜 := ℝ)).eventually_lt_const hε] with n h
    rw [Real.dist_eq]
    exact (hf n s).trans h
  obtain ⟨n, hm⟩ := (ht.eventually ((isOpen_discrete {i}).eventually_mem
    (mem_singleton i))).exists
  exact hn n hm

private theorem point_finite {e : X → Γ → ℝ} (he : Continuous e)
    (hfin : ∀ x (r : ℝ), 0 < r → {s | r ≤ |e x s|}.Finite)
    {r : ℝ} (hr : 0 < r) (p : I → X)
    (hs : ∀ i j, (∀ s, |e (p j) s - e (p i) s| < r) → j = i) :
    ∃ V : I → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, p i ∈ V i) ∧
      ∀ x, {i | x ∈ V i}.Finite := by
  classical
  let A (i : I) := {s | r / 2 ≤ |e (p i) s|}
  let V (i : I) := {x | ∀ s ∈ A i, |e x s - e (p i) s| < r / 4}
  have hA (i : I) : (A i).Finite := hfin (p i) _ (by positivity)
  refine ⟨V, ?_, ?_, ?_⟩
  · intro i
    have h : V i = ⋂ s ∈ A i, {x | |e x s - e (p i) s| < r / 4} := by ext; simp [V]
    rw [h]
    exact (hA i).isOpen_biInter fun s _ ↦ isOpen_lt
      (((continuous_apply s).comp he).sub continuous_const).abs continuous_const
  · intro i s _
    rw [sub_self, abs_zero]
    positivity
  intro x
  have hin : InjOn A {i | x ∈ V i} := by
    intro i hi j hj heq
    refine (hs i j ?_).symm
    intro s
    by_cases h : s ∈ A i
    · have hi' := hi s h
      have hj' := hj s (heq ▸ h)
      have ht := abs_sub_le (e (p j) s) (e x s) (e (p i) s)
      rw [abs_sub_comm (e (p j) s) (e x s)] at ht
      linarith
    have hi' := lt_of_not_ge (show ¬ r / 2 ≤ |e (p i) s| from h)
    have hj' := lt_of_not_ge (show ¬ r / 2 ≤ |e (p j) s| from (show s ∉ A j from heq ▸ h))
    exact (abs_sub _ _).trans_lt (by linarith)
  have hsub : A '' {i | x ∈ V i} ⊆ 𝒫 {s | r / 4 ≤ |e x s|} := by
    rintro _ ⟨i, hi, rfl⟩ s hs'
    have h := hi s hs'
    have h' : r / 2 ≤ |e (p i) s| := hs'
    have ht := abs_abs_sub_abs_le_abs_sub (e x s) (e (p i) s)
    change r / 4 ≤ |e x s|
    linarith [neg_le_abs (|e x s| - |e (p i) s|)]
  exact Set.Finite.of_finite_image
    ((hfin x _ (show 0 < r / 4 by positivity)).powerset.subset hsub) hin

private theorem colored [CompactSpace X] [T2Space X] [PreconnectedSpace X]
    [CompletelyNormalSpace X] [EberleinCompactSpace X] [TopologicalSpace I] [DiscreteTopology I]
    {p : I → X} (hp : IsEmbedding p) : Colored p := by
  obtain ⟨-, -, Γ, e, he, hfin⟩ := EberleinCompactSpace.out (X := X)
  choose c hc using uniform_radii (he.comp hp)
  choose W hw hw' using fun i : I ↦ hp.isInducing.isOpen_iff.mp (isOpen_discrete {i})
  apply combine c
  intro n
  let J := {i | c i = n}
  let q : J → X := fun i ↦ p i.val
  have hq (i j : J) (h : ∀ s, |e (q j) s - e (q i) s| < 1 / ((n : ℝ) + 1)) :
      j = i := by
    apply Subtype.ext
    apply hc i.val j.val
    rw [show c i.val = n from i.property]
    exact h
  obtain ⟨V, ho, hv, ht⟩ := point_finite he.continuous hfin (by positivity) q hq
  apply of_point_finite q (U := fun i ↦ V i ∩ W i.val) (fun i ↦ (ho i).inter (hw i.val))
  · intro i
    exact ⟨hv i, show i.val ∈ p ⁻¹' W i.val by rw [hw']; exact mem_singleton _⟩
  · intro i j hij h
    have h' : j.val ∈ p ⁻¹' W i.val := h.2
    rw [hw'] at h'
    exact hij (Subtype.ext (show j.val = i.val from h').symm)
  exact fun x ↦ (ht x).subset fun _ hx ↦ hx.1


private theorem separate_colors [NormalSpace X] {D : Set X} (hd : IsClosed D)
    [DiscreteTopology D] (c : D → ℕ) :
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n)) ∧ (∀ i, i.val ∈ V (c i)) ∧
      Pairwise fun m n ↦ Disjoint (V m) (V n) := by
  have sep (n : ℕ) : ∃ U W : Set X, IsOpen U ∧ IsOpen W ∧
      (∀ i, c i = n → i.val ∈ U) ∧ (∀ i, c i ≠ n → i.val ∈ W) ∧ Disjoint U W := by
    let A := {i | c i = n}
    have hcl := hd.isClosedEmbedding_subtypeVal.isClosedMap
    obtain ⟨U, W, hu, hw, ha, hb, h⟩ :=
      normal_separation (hcl _ (isClosed_discrete A)) (hcl _ (isClosed_discrete Aᶜ))
        (disjoint_image_of_injective Subtype.val_injective disjoint_compl_right)
    exact ⟨U, W, hu, hw, fun i hi ↦ ha ⟨i, hi, rfl⟩, fun i hi ↦ hb ⟨i, hi, rfl⟩, h⟩
  choose U W hu hw hmem hn h using sep
  let V (n : ℕ) := U n ∩ ⋂ m ∈ Iio n, W m
  have hlt (m n : ℕ) (hmn : m < n) : Disjoint (V m) (V n) :=
    (h m).mono inter_subset_left fun _ hx ↦ mem_iInter₂.mp hx.2 m hmn
  exact ⟨V, fun n ↦ (hu n).inter ((finite_Iio n).isOpen_biInter fun m _ ↦ hw m),
    fun i ↦ ⟨hmem (c i) i rfl, mem_iInter₂.mpr fun m hm ↦ hn m i (ne_of_gt hm)⟩,
    fun {m n} hmn ↦ (lt_or_gt_of_ne hmn).elim (hlt m n) fun h ↦ (hlt n m h).symm⟩

/-- A completely normal Eberlein continuum is hereditarily paracompact. -/
public theorem hereditarilyParacompact [EberleinCompactSpace X] [CompletelyNormalSpace X]
    [PreconnectedSpace X] : HereditarilyParacompactSpace X := by
  have : CompactSpace X := EberleinCompactSpace.out.1
  have : T2Space X := EberleinCompactSpace.out.2.1
  apply eberleinCompact_completelyNormal_hereditarilyParacompact_of_open_cwh_type0
  intro O _ D hd hdisc
  let p : D → X := fun i ↦ i.val.val
  have hp : IsEmbedding p := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  obtain ⟨c, V, hv, hx, hpair⟩ := colored hp
  obtain ⟨W, hw, hw', hne⟩ := separate_colors hd c
  refine ⟨fun i ↦ W (c i) ∩ Subtype.val ⁻¹' V i,
    fun i ↦ (hw _).inter ((hv i).preimage continuous_subtypeVal),
    fun i ↦ ⟨hw' i, hx i⟩, ?_⟩
  intro i j hij
  by_cases he : c i = c j
  · exact ((hpair i j he hij).preimage Subtype.val).mono inter_subset_right inter_subset_right
  exact (hne he).mono inter_subset_left inter_subset_left

/-- TBE-OP-5801, the case of weight greater than the continuum. -/
public theorem op5801 : ¬ CompactProfile0000000011111100010000000111 := by
  rintro ⟨X, _, _, _, _, h, _, _, _⟩
  exact h hereditarilyParacompact

/-- TBE-OP-5874, the case of cardinality at most continuum without first countability. -/
public theorem op5874 : ¬ CompactProfile0011000011111100010000000111 := by
  rintro ⟨X, _, _, _, _, _, h, _, _, _⟩
  exact h hereditarilyParacompact

/-- TBE-OP-5881, the first-countable case. -/
public theorem op5881 : ¬ CompactProfile0011000111111100010000000111 := by
  rintro ⟨X, _, _, _, _, h, _, _, _⟩
  exact h hereditarilyParacompact

assert_standard_axioms hereditarilyParacompact
assert_standard_axioms op5801
assert_standard_axioms op5874
assert_standard_axioms op5881

end TopologyByExample.OpenProblems.Resolved.ProfileEberleinContinua
