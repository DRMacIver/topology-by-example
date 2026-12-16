/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Instances.RatLemmas
public import TopologyByExample.Operators.SmythPowerdomain.Basic

/-!
# `TopologyByExample.Operators.SparseTwin002`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Operators.SmythPowerdomain.Countable
section _Consolidated_001

/-!
# Countability of the Smyth hyperspace

If `Y` is second countable, so is `SmythPowerdomain Y` with the upper Vietoris topology:
the boxes `□V`, where `V` runs over the finite unions of members of a
countable basis of `Y`, form a countable subbasis generating the topology. Indeed, a compact set
`K` inside an open set `U` is covered by finitely many basic open sets contained in `U`, so every
box `□U` is the union of the boxes `□V ⊆ □U` of this countable family.

* `SmythRat.secondCountableTopology`: `SmythPowerdomain Y` is second countable;
* `SmythRat.firstCountableTopology`: `SmythPowerdomain Y` is first countable.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SmythPowerdomain

variable {Y : Type*} [TopologicalSpace Y]

/-- A compact set inside an open set is covered by finitely many members of a basis, all contained
in the open set. -/
theorem exists_finite_basis_cover {B : Set (Set Y)} (hB : IsTopologicalBasis B) {K U : Set Y}
    (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ s ⊆ B, s.Finite ∧ K ⊆ ⋃₀ s ∧ ⋃₀ s ⊆ U := by
  have hcov : K ⊆ ⋃ v ∈ {v ∈ B | v ⊆ U}, id v := fun x hx ↦ by
    obtain ⟨v, hvB, hxv, hvU⟩ := hB.exists_subset_of_mem_open (hKU hx) hU
    exact mem_biUnion ⟨hvB, hvU⟩ hxv
  obtain ⟨s, hs, hsf, hKs⟩ :=
    hK.elim_finite_subcover_image (fun v (hv : v ∈ {v ∈ B | v ⊆ U}) ↦ hB.isOpen hv.1) hcov
  refine ⟨s, fun v hv ↦ (hs hv).1, hsf, ?_, sUnion_subset fun v hv ↦ (hs hv).2⟩
  simpa [sUnion_eq_biUnion] using hKs

/-- The countable family of boxes `□V`, `V` a finite union of members of `B`. -/
def finiteUnionBoxes (B : Set (Set Y)) : Set (Set (SmythPowerdomain Y)) :=
  (fun s ↦ box (⋃₀ s)) '' {s | s.Finite ∧ s ⊆ B}

/-- For a basis `B`, the boxes of finite unions of members of `B` generate the upper Vietoris
topology. -/
theorem topology_eq_generateFrom {B : Set (Set Y)} (hB : IsTopologicalBasis B) :
    (inferInstance : TopologicalSpace (SmythPowerdomain Y)) =
      generateFrom (finiteUnionBoxes B) := by
  refine le_antisymm ?_ ?_
  · rw [le_generateFrom_iff_subset_isOpen]
    rintro _ ⟨s, ⟨-, hsB⟩, rfl⟩
    exact isOpen_box (isOpen_sUnion fun v hv ↦ hB.isOpen (hsB hv))
  · change generateFrom (finiteUnionBoxes B) ≤
      generateFrom {S : Set (SmythPowerdomain Y) | ∃ U : Set Y, IsOpen U ∧ S = box U}
    rw [le_generateFrom_iff_subset_isOpen]
    rintro _ ⟨U, hU, rfl⟩
    refine (@isOpen_iff_forall_mem_open _ (generateFrom (finiteUnionBoxes B)) _).2 fun K hK ↦ ?_
    obtain ⟨s, hsB, hsf, hKs, hsU⟩ := exists_finite_basis_cover hB K.isCompact hU hK
    exact ⟨box (⋃₀ s), fun L hL ↦ hL.trans hsU,
      isOpen_generateFrom_of_mem ⟨s, ⟨hsf, hsB⟩, rfl⟩, hKs⟩

variable [SecondCountableTopology Y]

/-- The Smyth hyperspace of a second-countable space is second countable. -/
theorem secondCountableTopology : SecondCountableTopology (SmythPowerdomain Y) := by
  obtain ⟨B, hBc, -, hB⟩ := exists_countable_basis Y
  exact ⟨⟨finiteUnionBoxes B, (countable_ofPred_finite_subset hBc).image _,
    topology_eq_generateFrom hB⟩⟩

/-- The Smyth hyperspace of a second-countable space is first countable. -/
theorem firstCountableTopology : FirstCountableTopology (SmythPowerdomain Y) := by
  have := secondCountableTopology (Y := Y)
  infer_instance

end TopologyByExample.SmythPowerdomain

end
end _Consolidated_001

-- Source: TopologyByExample.Operators.SmythPowerdomain.Rat
section _Consolidated_002

/-!
# The Smyth hyperspace of the rationals is not core-compact, locally compact or Baire

Let `P = SmythPowerdomain ℚ` (the nonempty compact subsets of `ℚ`) with the upper Vietoris topology.

* `SmythRat.not_coreCompactSpace_of_forall_cover` and
  `SmythRat.not_locallyCompactSpace_of_forall_cover`: if every open neighbourhood `W` of some
  point admits an open cover of the whole space with no finite subfamily covering `W`, the space
  is neither core-compact nor locally compact.
* `SmythRat.exists_cover_no_finite_subcover`: the point `{0}` of `P` has this property. Given
  `W ⊇ □V`, choose a closed ball `C ⊆ V` (not compact, as compact subsets of `ℚ` have empty
  interior) and an open cover `(Oᵢ)` of `C` with no finite subcover; the boxes
  `□(⋃_{i ∈ s} Oᵢ ∪ Cᶜ)`, `s` finite, cover `P` and no finitely many of them cover `□V`.
* `SmythRat.not_coreCompactSpace`, `SmythRat.not_locallyCompactSpace`.
* `SmythRat.not_baireSpace`: the boxes `□(ℚ ∖ {r})`, `r ∈ ℚ`, are countably many dense open sets
  with empty intersection.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean; the form of the cover through a non-compact closed
ball (in place of a sequence of rationals converging to an irrational) is the agents' own. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.SmythPowerdomain

section General

variable {X : Type*} [TopologicalSpace X]

/-- If every open neighbourhood `W` of `x` admits an open cover of the whole space with no finite
subfamily covering `W`, the space is not core-compact. -/
theorem not_coreCompactSpace_of_forall_cover (x : X)
    (h : ∀ W : Set X, IsOpen W → x ∈ W → ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧
      univ ⊆ ⋃₀ 𝒰 ∧ ∀ ℱ ⊆ 𝒰, ℱ.Finite → ¬ W ⊆ ⋃₀ ℱ) :
    ¬ CoreCompactSpace X := by
  intro hc
  obtain ⟨V, hV, hxV, -, hwb⟩ := hc.exists_wayBelowOpen univ isOpen_univ x trivial
  obtain ⟨𝒰, h𝒰o, h𝒰, hno⟩ := h V hV hxV
  obtain ⟨ℱ, hℱ, hfin, hVℱ⟩ := hwb 𝒰 h𝒰o h𝒰
  exact hno ℱ hℱ hfin hVℱ

/-- If every open neighbourhood `W` of `x` admits an open cover of the whole space with no finite
subfamily covering `W`, the space is not locally compact. -/
theorem not_locallyCompactSpace_of_forall_cover (x : X)
    (h : ∀ W : Set X, IsOpen W → x ∈ W → ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧
      univ ⊆ ⋃₀ 𝒰 ∧ ∀ ℱ ⊆ 𝒰, ℱ.Finite → ¬ W ⊆ ⋃₀ ℱ) :
    ¬ LocallyCompactSpace X := by
  intro hl
  obtain ⟨s, hs, -, hsc⟩ := hl.local_compact_nhds x univ Filter.univ_mem
  obtain ⟨𝒰, h𝒰o, h𝒰, hno⟩ := h (interior s) isOpen_interior (mem_interior_iff_mem_nhds.2 hs)
  obtain ⟨ℱ, hℱ, hfin, hsℱ⟩ := hsc.elim_finite_subcover_image (c := id) h𝒰o
    (by simpa [← sUnion_eq_biUnion] using (subset_univ s).trans h𝒰)
  exact hno ℱ hℱ hfin (interior_subset.trans (by simpa [← sUnion_eq_biUnion] using hsℱ))

end General

/-- The point `{q}` of the Smyth hyperspace of `ℚ`. -/
def singletonPt (q : ℚ) : SmythPowerdomain ℚ :=
  ⟨{q}, singleton_nonempty q, isCompact_singleton, isSaturated_of_t1Space _⟩

instance : Nonempty (SmythPowerdomain ℚ) := ⟨singletonPt 0⟩

/-- Every open neighbourhood `W` of `{0}` in the Smyth hyperspace of `ℚ` admits an open cover of
the whole space with no finite subfamily covering `W`. -/
theorem exists_cover_no_finite_subcover (W : Set (SmythPowerdomain ℚ)) (hW : IsOpen W)
    (h0 : singletonPt 0 ∈ W) : ∃ 𝒰 : Set (Set (SmythPowerdomain ℚ)), (∀ U ∈ 𝒰, IsOpen U) ∧
      univ ⊆ ⋃₀ 𝒰 ∧ ∀ ℱ ⊆ 𝒰, ℱ.Finite → ¬ W ⊆ ⋃₀ ℱ := by
  obtain ⟨V, hV, h0V, hVW⟩ := exists_box_subset hW h0
  obtain ⟨ε, hε, hεV⟩ := Metric.isOpen_iff.1 hV 0 (h0V rfl)
  set C : Set ℚ := Metric.closedBall 0 (ε / 2) with hC
  have hCV : C ⊆ V := (Metric.closedBall_subset_ball (by linarith)).trans hεV
  have hCc : ¬ IsCompact C := by
    intro hc
    have h := Rat.interior_compact_eq_empty hc
    have : (0 : ℚ) ∈ interior C :=
      Metric.ball_subset_interior_closedBall (Metric.mem_ball_self (by linarith))
    simp [h] at this
  obtain ⟨ι, O, hOo, hCO, hno⟩ : ∃ (ι : Type) (O : ι → Set ℚ), (∀ i, IsOpen (O i)) ∧
      C ⊆ ⋃ i, O i ∧ ∀ t : Finset ι, ¬ C ⊆ ⋃ i ∈ t, O i := by
    by_contra! H
    exact hCc (isCompact_of_finite_subcover fun O hO hCO ↦ H _ O hO hCO)
  let f : Finset ι → Set (SmythPowerdomain ℚ) := fun s ↦ box ((⋃ i ∈ s, O i) ∪ Cᶜ)
  refine ⟨f '' univ, ?_, ?_, ?_⟩
  · rintro _ ⟨s, -, rfl⟩
    exact isOpen_box ((isOpen_biUnion fun i _ ↦ hOo i).union
      Metric.isClosed_closedBall.isOpen_compl)
  · intro K _
    have hKC : IsCompact (K.val ∩ C) := K.isCompact.inter_right Metric.isClosed_closedBall
    obtain ⟨t, ht⟩ := hKC.elim_finite_subcover O hOo (inter_subset_right.trans hCO)
    refine ⟨f t, ⟨t, mem_univ _, rfl⟩, fun y hy ↦ ?_⟩
    by_cases hyC : y ∈ C
    · exact Or.inl (ht ⟨hy, hyC⟩)
    · exact Or.inr hyC
  · intro ℱ hℱ hfin hWℱ
    obtain ⟨S, -, hS, hWS⟩ := (exists_subset_image_finite_and (p := fun t ↦ W ⊆ ⋃₀ t)).1
      ⟨ℱ, hℱ, hfin, hWℱ⟩
    classical
    refine hno (hS.toFinset.sup id) fun c hc ↦ ?_
    have hmem : singletonPt c ∈ W := hVW (singleton_subset_iff.2 (hCV hc))
    obtain ⟨_, ⟨s, hsS, rfl⟩, hcs⟩ := hWS hmem
    rcases hcs rfl with hcO | hcC
    · obtain ⟨i, hi, hci⟩ := mem_iUnion₂.1 hcO
      refine mem_iUnion₂.2 ⟨i, ?_, hci⟩
      exact Finset.le_sup (f := id) (hS.mem_toFinset.2 hsS) hi
    · exact absurd hc hcC

/-- The Smyth hyperspace of `ℚ` is not core-compact. -/
theorem not_coreCompactSpace : ¬ TopologyByExample.CoreCompactSpace (SmythPowerdomain ℚ) :=
  not_coreCompactSpace_of_forall_cover (singletonPt 0) exists_cover_no_finite_subcover

/-- The Smyth hyperspace of `ℚ` is not locally compact. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace (SmythPowerdomain ℚ) :=
  not_locallyCompactSpace_of_forall_cover (singletonPt 0) exists_cover_no_finite_subcover

/-- For `r ∈ ℚ`, the box `□(ℚ ∖ {r})` is dense in the Smyth hyperspace of `ℚ`. -/
theorem dense_box_compl_singleton (r : ℚ) : Dense (box ({r}ᶜ : Set ℚ)) := by
  refine dense_iff_inter_open.2 fun U hU ⟨K, hK⟩ ↦ ?_
  obtain ⟨V, hV, hKV, hVU⟩ := exists_box_subset hU hK
  obtain ⟨v, hv⟩ := K.nonempty
  obtain ⟨s, hsV, hsr⟩ :=
    (dense_compl_singleton r).inter_open_nonempty V hV ⟨v, hKV hv⟩
  exact ⟨singletonPt s, hVU (singleton_subset_iff.2 hsV), singleton_subset_iff.2 hsr⟩

/-- The Smyth hyperspace of `ℚ` is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace (SmythPowerdomain ℚ) := by
  intro _
  have hd : Dense (⋂ r : ℚ, box ({r}ᶜ : Set ℚ)) :=
    dense_iInter_of_isOpen (fun r ↦ isOpen_box isClosed_singleton.isOpen_compl)
      dense_box_compl_singleton
  obtain ⟨K, hK⟩ := hd.nonempty
  obtain ⟨r, hr⟩ := K.nonempty
  exact hK _ ⟨r, rfl⟩ hr rfl

/-- The Smyth hyperspace of `ℚ` is not compact. -/
theorem not_compactSpace : ¬ CompactSpace (SmythPowerdomain ℚ) := by
  intro hc
  obtain ⟨𝒰, h𝒰o, hcov, hno⟩ := exists_cover_no_finite_subcover univ isOpen_univ trivial
  obtain ⟨S, hS, hSfin, hScov⟩ :=
    (isCompact_univ (X := SmythPowerdomain ℚ)).elim_finite_subcover_image
      (fun U hU ↦ h𝒰o U hU) (by simpa [sUnion_eq_biUnion] using hcov)
  exact hno S hS hSfin (by simpa [sUnion_eq_biUnion] using hScov)

/-- For any subset `A ⊆ ℕ`, `{0} ∪ {1 / (n + 1) | n ∈ A}` is a compact subset of `ℚ`. -/
private theorem isCompact_zero_inv_image (A : Set ℕ) :
    IsCompact (insert (0 : ℚ) ((fun n : ℕ ↦ (1 : ℚ) / (n + 1 : ℚ)) '' A)) := by
  refine isCompact_of_finite_subcover fun {ι} U hUo hUcov ↦ ?_
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hUcov (mem_insert 0 _))
  have h0 : (0 : ℚ) ∈ U i₀ := hi₀
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hUo i₀) 0 h0
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
  have hfin : (insert (0 : ℚ) ((fun n : ℕ ↦ (1 : ℚ) / (n + 1 : ℚ)) '' A) \ U i₀).Finite := by
    refine ((Finset.range N).finite_toSet.image (fun n : ℕ ↦ (1 : ℚ) / (n + 1 : ℚ))).subset ?_
    rintro x ⟨rfl | ⟨n, hnA, rfl⟩, hxnot⟩
    · exact (hxnot h0).elim
    · refine ⟨n, ?_, rfl⟩
      simp only [Finset.mem_coe, Finset.mem_range]
      by_contra hge
      push Not at hge
      apply hxnot
      apply hball
      simp only [Metric.mem_ball, Rat.dist_eq, Rat.cast_zero, sub_zero, Rat.cast_div, Rat.cast_one,
        Rat.cast_add, Rat.cast_natCast]
      rw [abs_of_pos (by positivity)]
      have hpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
      have hgt : 1 / ε < (n : ℝ) + 1 := lt_of_lt_of_le hN (by exact_mod_cast Nat.le_succ_of_le hge)
      rw [div_lt_iff₀ hpos]
      have hmul := (div_lt_iff₀ hε).mp hgt
      linarith
  have hsub : ∀ x ∈ insert (0 : ℚ) ((fun n : ℕ ↦ (1 : ℚ) / (n + 1 : ℚ)) '' A) \ U i₀,
      ∃ i : ι, x ∈ U i := fun x hx ↦ mem_iUnion.mp (hUcov hx.1)
  choose f hf using hsub
  classical
  refine ⟨insert i₀ (hfin.toFinset.attach.image fun x ↦ f x.val (hfin.mem_toFinset.mp x.property)),
    fun x hx ↦ ?_⟩
  by_cases hx0 : x ∈ U i₀
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hx0⟩
  · have hxmem : x ∈ insert (0 : ℚ) ((fun n : ℕ ↦ (1 : ℚ) / (n + 1 : ℚ)) '' A) \ U i₀ := ⟨hx, hx0⟩
    refine mem_iUnion₂.mpr ⟨f x hxmem, Finset.mem_insert_of_mem ?_, hf x hxmem⟩
    exact Finset.mem_image.mpr ⟨⟨x, hfin.mem_toFinset.mpr hxmem⟩, Finset.mem_attach _ _, rfl⟩

/-- The Smyth hyperspace of `ℚ` is uncountable. -/
theorem not_countable : ¬ Countable (SmythPowerdomain ℚ) := by
  intro h
  let emb : Set ℕ → SmythPowerdomain ℚ := fun A ↦
    ⟨insert (0 : ℚ) ((fun n : ℕ ↦ (1 : ℚ) / (n + 1 : ℚ)) '' A),
      ⟨0, mem_insert 0 _⟩, isCompact_zero_inv_image A, isSaturated_of_t1Space _⟩
  have hinj : Function.Injective emb := by
    intro A B hAB
    have hval : (emb A).val = (emb B).val := congrArg SmythPowerdomain.val hAB
    ext n
    have hmem (S : Set ℕ) : (1 : ℚ) / (n + 1 : ℚ) ∈ (emb S).val ↔ n ∈ S := by
      simp only [emb, mem_insert_iff, mem_image]
      constructor
      · rintro (h0 | ⟨m, hm, hmeq⟩)
        · exact absurd h0 (ne_of_gt (by positivity))
        · have hinv : ((m : ℚ) + 1) = (n : ℚ) + 1 := by
            have := congrArg Inv.inv hmeq
            simpa using this
          have : m = n := by exact_mod_cast add_right_cancel hinv
          exact this ▸ hm
      · exact fun hn ↦ Or.inr ⟨n, hn, rfl⟩
    rw [← hmem A, hval, hmem B]
  have : Countable (Set ℕ) := hinj.countable
  obtain ⟨f, hf⟩ := exists_surjective_nat (Set ℕ)
  obtain ⟨n, hn⟩ := hf {k | k ∉ f k}
  have := Set.ext_iff.mp hn n
  tauto

/-- For any compact subset `A` of the Smyth hyperspace of `X`, the union `⋃ K ∈ A, K.val` is
compact in `X`. -/
theorem isCompact_biUnion_val {X : Type*} [TopologicalSpace X] {A : Set (SmythPowerdomain X)}
    (hA : IsCompact A) : IsCompact (⋃ K ∈ A, K.val) := by
  refine isCompact_of_finite_subcover fun {ι} U hUo hUcov ↦ ?_
  let W : Finset ι → Set (SmythPowerdomain X) := fun s ↦ box (⋃ i ∈ s, U i)
  have hWo (s : Finset ι) : IsOpen (W s) :=
    isOpen_box (isOpen_biUnion fun i _ ↦ hUo i)
  have hWcov : A ⊆ ⋃ s : Finset ι, W s := by
    intro K hK
    obtain ⟨s, hs⟩ := K.isCompact.elim_finite_subcover U hUo
      (Subset.trans (subset_biUnion_of_mem hK) hUcov)
    exact mem_iUnion.mpr ⟨s, hs⟩
  obtain ⟨t, ht⟩ := hA.elim_finite_subcover W hWo hWcov
  classical
  refine ⟨t.biUnion id, fun x hx ↦ ?_⟩
  obtain ⟨K, hKA, hxK⟩ := mem_iUnion₂.mp hx
  obtain ⟨s, hst, hKs⟩ := mem_iUnion₂.mp (ht hKA)
  obtain ⟨i, his, hxi⟩ := mem_iUnion₂.mp (hKs hxK)
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_biUnion.mpr ⟨s, hst, his⟩, hxi⟩

/-- In a Hausdorff space, a point outside a compact set can be separated from it by disjoint open
sets. -/
private theorem separate_point_compact {X : Type*} [TopologicalSpace X] [T2Space X]
    {K : Set X} (hK : IsCompact K) {x : X} (hx : x ∉ K) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ K ⊆ V ∧ Disjoint U V := by
  have hsep (y : X) (hy : y ∈ K) :
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V :=
    t2_separation (fun hxy ↦ hx (hxy ▸ hy))
  choose U V hUo hVo hxU hyV hdisj using fun y : K ↦ hsep y.val y.property
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun y : K ↦ V y) hVo
    (fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hyV ⟨y, hy⟩⟩)
  refine ⟨⋂ y ∈ s, U y, ⋃ y ∈ s, V y,
    isOpen_biInter_finset fun y _ ↦ hUo y,
    isOpen_biUnion fun y _ ↦ hVo y,
    mem_iInter₂.mpr fun y _ ↦ hxU y,
    hs,
    Set.disjoint_left.mpr fun z hzU hzV ↦ ?_⟩
  obtain ⟨y, hys, hzy⟩ := mem_iUnion₂.mp hzV
  exact Set.disjoint_left.mp (hdisj y) (mem_iInter₂.mp hzU y hys) hzy

/-- For any Hausdorff space `X`, its Smyth hyperspace is coherent. -/
theorem coherentSpace_of_t2Space {X : Type*} [TopologicalSpace X] [T2Space X] :
    TopologyByExample.CoherentSpace (SmythPowerdomain X) := by
  classical
  refine ⟨fun A B hAc hAs hBc hBs ↦ isCompact_iff_ultrafilter_le_nhds.mpr fun f hf ↦ ?_⟩
  have hAf : A ∈ f := hf fun _ h ↦ h.1
  have hBf : B ∈ f := hf fun _ h ↦ h.2
  have hUA : IsCompact (⋃ M ∈ A, M.val) := isCompact_biUnion_val hAc
  let Kset : Set X :=
    {x : X | ∀ U : Set X, IsOpen U → x ∈ U → {M : SmythPowerdomain X | (M.val ∩ U).Nonempty} ∈ f}
  have hKclosed : IsClosed Kset := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    simp only [Kset, mem_compl_iff, mem_ofPred_eq, not_forall] at hx
    obtain ⟨U, hUo, hxU, hnotf⟩ := hx
    refine ⟨U, fun y hyU hyK ↦ hnotf (hyK U hUo hyU), hUo, hxU⟩
  have hKsub : Kset ⊆ ⋃ M ∈ A, M.val := by
    intro x hxK
    by_contra hxnot
    obtain ⟨U, V, hUo, hVo, hxU, hsubV, hdisj⟩ := separate_point_compact hUA hxnot
    have hboxV : box V ∈ f := Filter.mem_of_superset hAf fun M hMA ↦
      Subset.trans (subset_biUnion_of_mem hMA) hsubV
    have hhit : {M : SmythPowerdomain X | (M.val ∩ U).Nonempty} ∈ f := hxK U hUo hxU
    obtain ⟨M, hMV, y, hyM, hyU⟩ := f.nonempty_of_mem (Filter.inter_mem hboxV hhit)
    exact Set.disjoint_left.mp hdisj hyU (hMV hyM)
  have hKcomp : IsCompact Kset := hUA.of_isClosed_subset hKclosed hKsub
  have hbox_mem : ∀ U : Set X, IsOpen U → Kset ⊆ U → box U ∈ f := by
    intro U hUo hKU
    by_contra hnot
    have hcompl : {M : SmythPowerdomain X | (M.val ∩ Uᶜ).Nonempty} ∈ f := by
      have hmem : (box U)ᶜ ∈ f := Ultrafilter.compl_mem_iff_notMem.mpr hnot
      refine Filter.mem_of_superset hmem fun M hM ↦ ?_
      exact Set.not_subset.mp hM
    let g : SmythPowerdomain X → X := fun M ↦
      if h : (M.val ∩ Uᶜ).Nonempty then h.choose else M.nonempty.choose
    have hg_mem : ∀ M ∈ A ∩ {M : SmythPowerdomain X | (M.val ∩ Uᶜ).Nonempty},
        g M ∈ (⋃ M ∈ A, M.val) ∩ Uᶜ := by
      rintro M ⟨hMA, hMU⟩
      have hspec : g M ∈ M.val ∩ Uᶜ := by
        have hMU' : (M.val ∩ Uᶜ).Nonempty := hMU
        change (if h : (M.val ∩ Uᶜ).Nonempty then h.choose else M.nonempty.choose) ∈ M.val ∩ Uᶜ
        split_ifs
        exact hMU'.choose_spec
      exact ⟨mem_biUnion hMA hspec.1, hspec.2⟩
    have hmap : (f.map g : Filter X) ≤ Filter.principal (⋃ M ∈ A, M.val) := by
      rw [Filter.le_principal_iff]
      change g ⁻¹' (⋃ M ∈ A, M.val) ∈ f
      exact Filter.mem_of_superset (Filter.inter_mem hAf hcompl) fun M hM ↦ (hg_mem M hM).1
    obtain ⟨x, -, hx_lim⟩ := isCompact_iff_ultrafilter_le_nhds.mp hUA (f.map g) hmap
    have hxUc : x ∈ Uᶜ := by
      have hmemUc : Uᶜ ∈ (f.map g : Filter X) := by
        change g ⁻¹' Uᶜ ∈ f
        exact Filter.mem_of_superset (Filter.inter_mem hAf hcompl) fun M hM ↦ (hg_mem M hM).2
      exact hUo.isClosed_compl.mem_of_tendsto hx_lim hmemUc
    have hxK : x ∈ Kset := by
      intro W hWo hxW
      have hWmap : g ⁻¹' W ∈ f := hx_lim (hWo.mem_nhds hxW)
      refine Filter.mem_of_superset (Filter.inter_mem hcompl hWmap) fun M ⟨hMU, hMW⟩ ↦ ?_
      have hspec : g M ∈ M.val ∩ Uᶜ := by
        have hMU' : (M.val ∩ Uᶜ).Nonempty := hMU
        change (if h : (M.val ∩ Uᶜ).Nonempty then h.choose else M.nonempty.choose) ∈ M.val ∩ Uᶜ
        split_ifs
        exact hMU'.choose_spec
      exact ⟨g M, hspec.1, hMW⟩
    exact hxUc (hKU hxK)
  have hKne : Kset.Nonempty := by
    by_contra hne
    rw [Set.not_nonempty_iff_eq_empty] at hne
    have hmem : box (∅ : Set X) ∈ f := hbox_mem ∅ isOpen_empty (hne ▸ Subset.rfl)
    obtain ⟨M, hM⟩ := f.nonempty_of_mem hmem
    obtain ⟨x, hx⟩ := M.nonempty
    exact hM hx
  let K : SmythPowerdomain X := ⟨Kset, hKne, hKcomp, isSaturated_of_t1Space Kset⟩
  have hsub_of_lim : ∀ L : SmythPowerdomain X, (f : Filter (SmythPowerdomain X)) ≤ 𝓝 L →
      K.val ⊆ L.val := by
    intro L hL x hxK
    by_contra hxL
    obtain ⟨U, V, hUo, hVo, hxU, hsubV, hdisj⟩ := separate_point_compact L.isCompact hxL
    have hboxV : box V ∈ f := hL ((isOpen_box hVo).mem_nhds hsubV)
    have hhit : {M : SmythPowerdomain X | (M.val ∩ U).Nonempty} ∈ f := hxK U hUo hxU
    obtain ⟨M, hMV, y, hyM, hyU⟩ := f.nonempty_of_mem (Filter.inter_mem hboxV hhit)
    exact Set.disjoint_left.mp hdisj hyU (hMV hyM)
  obtain ⟨LA, hLA, hLA_lim⟩ :=
    isCompact_iff_ultrafilter_le_nhds.mp hAc f (Filter.le_principal_iff.mpr hAf)
  obtain ⟨LB, hLB, hLB_lim⟩ :=
    isCompact_iff_ultrafilter_le_nhds.mp hBc f (Filter.le_principal_iff.mpr hBf)
  have hKA : K ∈ A := by
    rw [← hAs]
    intro W ⟨hWo, hAW⟩
    obtain ⟨U, hUo, hLAU, hUW⟩ := exists_box_subset hWo (hAW hLA)
    exact hUW (Subset.trans (hsub_of_lim LA hLA_lim) hLAU)
  have hKB : K ∈ B := by
    rw [← hBs]
    intro W ⟨hWo, hBW⟩
    obtain ⟨U, hUo, hLBU, hUW⟩ := exists_box_subset hWo (hBW hLB)
    exact hUW (Subset.trans (hsub_of_lim LB hLB_lim) hLBU)
  refine ⟨K, ⟨hKA, hKB⟩, fun W hW ↦ ?_⟩
  obtain ⟨V, hVW, hVo, hKV⟩ := mem_nhds_iff.mp hW
  obtain ⟨U, hUo, hKU, hUV⟩ := exists_box_subset hVo hKV
  exact Filter.mem_of_superset (hbox_mem U hUo hKU) (Subset.trans hUV hVW)

/-- The Smyth hyperspace of `ℚ` is coherent. -/
theorem coherentSpace : TopologyByExample.CoherentSpace (SmythPowerdomain ℚ) :=
  coherentSpace_of_t2Space

/-- Arrow-form transfer theorem: the Smyth hyperspace of any Hausdorff space is coherent. -/
theorem coherentSpace_of_t2 {X : Type*} [TopologicalSpace X] (h : T2Space X) :
    TopologyByExample.CoherentSpace (SmythPowerdomain X) :=
  coherentSpace_of_t2Space

end TopologyByExample.SmythPowerdomain

end
end _Consolidated_002
