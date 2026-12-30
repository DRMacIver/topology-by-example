/-
Copyright (c) 2026 Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman.
All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman,
  David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.Spaces.Wallace.FullTopologyMain
import Mathlib.Data.Finsupp.Ext
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Countably compact groups with small divisible or reduced part

We extend the Fraga–Rodrigues construction (arXiv:2608.17317, Theorem 1.1)
to the rational vector group indexed by the continuum. The prescribed limit points
are integral basis vectors, so every subgroup containing these vectors inherits
countable compactness. We impose integrality on all but one coordinate or on one
coordinate alone, as in the conditional solutions in `RationalCube.Divisible`.

The fusion and extension arguments adapt the local port in `Spaces.Wallace` of
Fraga and Rodrigues's Lean companion, written with Codex and ported with Claude.
The algebra adapts `RationalCube.Divisible`, written by Codex under the direction
of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

open Set Function Topology Cardinal Multiplicative Filter
open TopologyByExample.Wallace
open TriangularPreprocess FiniteCombinatorics LocalFusion FusionSchedule

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2394

open Opit2Ch38To55

private abbrev I := ContinuumIndex
private abbrev Word := I →₀ ℚ
private abbrev T := UnitAddCircle
private abbrev block := blockPositions blockSize blockSize_pos
private abbrev ultra := ConcreteData.ultrafilter blockSize blockSize_pos

private theorem local_fusion {G A : Type} [AddCommGroup G] [IsAddTorsionFree G]
    [Countable G] [Countable A] [DecidableEq G] (x : G) (hx : x ≠ 0)
    (code : A ↪ I) (d : A → ℕ → G) (hd : ∀ a, Injective (d a))
    (hb : ∀ a l, BoundedIndependent (stageIndependenceBound l) ((block l).image (d a))) :
    ∃ χ : G →+ T, χ x ≠ 0 ∧ ∀ a, Tendsto (fun n ↦ χ (d a n)) (ultra (code a)) (𝓝 0) := by
  classical
  obtain ⟨r, hr, hfin⟩ := exists_disjoint_refinement_countable
    (fun a ↦ ConcreteData.label (code a)) (fun _ _ h ↦
      ConcreteData.label_inter_finite (code.injective.ne h))
  let fresh (l : ℕ) : Finset G :=
    if h : ∃ a, l ∈ r a then (block l).image (d h.choose) else ∅
  have hf (a) (l) (hl : l ∈ r a) : fresh l = (block l).image (d a) := by
    have h : ∃ b, l ∈ r b := ⟨a, hl⟩
    have he : h.choose = a := by
      by_contra hn
      exact Set.disjoint_left.mp (hr hn) h.choose_spec hl
    simp only [fresh, dite_eq_left h, he]
  have hc (l) : (fresh l).card ≤ blockSize l := by
    unfold fresh
    split
    · exact Finset.card_image_le.trans_eq (blockPositions_card _ _ _)
    · simp
  have hi (l) : BoundedIndependent (stageIndependenceBound l) (fresh l) := by
    unfold fresh
    split
    · exact hb _ _
    · intro _ _ _ _ h
      simp at h
  obtain ⟨e, he⟩ := exists_surjective_nat G
  obtain ⟨C⟩ := exists_scheduledRunCertificate fresh e x hx hc hi he
  refine ⟨C.run.limitCharacter, C.run.limitCharacter_ne_zero_of_initial_half
    C.initial_half C.distinguished_protected, fun a ↦ ?_⟩
  let bad (l : ℕ) := (block l).filter fun n ↦ d a n ∉ C.run.retained l
  have hbad (l) (hl : l ∈ r a) : (bad l).card ≤ protectedBound l := by
    rw [← Finset.card_image_of_injective _ (hd a)]
    refine (Finset.card_le_card ?_).trans
      ((C.deleted_card_le l).trans (C.guard_card_le l))
    rw [hf a l hl]
    intro y hy
    obtain ⟨n, hn, rfl⟩ := Finset.mem_image.mp hy
    obtain ⟨hn, hno⟩ := Finset.mem_filter.mp hn
    exact Finset.mem_sdiff.mpr ⟨Finset.mem_image_of_mem _ hn, hno⟩
  let B : C.run.CodeBlocks := {
    p := ultra (code a)
    block := block
    labels := r a
    deletions := bad
    difference := d a
    retained_mem := by
      have h := ConcreteData.ultrafilter_le_density blockSize blockSize_pos (code a)
        (BlockSystem.retainedBlocks_mem_densityFilter_ofBlockPositions blockSize
          blockSize_pos bad protectedBound (hfin a).2
          (fun l ↦ Finset.filter_subset _ _) hbad tendsto_protectedBound_div_blockSize)
      simp only [BlockSystem.retainedBlocks, BlockSystem.ofBlockPositions_block] at h
      exact h
    retained_in_stage := by
      intro l n _ hn
      obtain ⟨hn, he⟩ := Finset.mem_sdiff.mp hn
      exact of_not_not fun h ↦ he (Finset.mem_filter.mpr ⟨hn, h⟩)
  }
  exact C.run.tendsto_limit_difference_zero_of_blockPositions B blockSize blockSize_pos
    (ConcreteData.ultrafilter_free _ _ _) (fun _ ↦ rfl)

private theorem card_word : #Word = 𝔠 := by
  have : Infinite I := continuumIndex_infinite
  rw [show Word = (I →₀ ℚ) from rfl, mk_finsupp_of_infinite, mk_continuumIndex, Cardinal.mkRat]
  exact max_eq_left aleph0_le_continuum

private theorem card_seq : #(InjectiveSequence' Word) = 𝔠 := by
  apply le_antisymm
  · refine (mk_subtype_le _).trans_eq ?_
    rw [mk_arrow, card_word, mk_nat]
    simpa only [lift_id] using continuum_power_aleph0
  · rw [← mk_continuumIndex]
    let u (i : I) (n : ℕ) : Word := Finsupp.single i (n : ℚ)
    have hu (i) : Injective (u i) := by
      intro n m h
      simpa [u] using congrArg (fun z : Word ↦ z i) h
    apply mk_le_of_injective (f := fun i ↦ (⟨u i, hu i⟩ : InjectiveSequence' Word))
    intro i j h
    by_contra hn
    have he := congrArg (fun s : InjectiveSequence' Word ↦ s.val 1 i) h
    simp [u, hn] at he

private def codes : I ≃ InjectiveSequence' Word :=
  Classical.choice (Cardinal.eq.mp (mk_continuumIndex.trans card_seq.symm))

private def deps (a : I) : Set I := ⋃ n, (((codes a).val n).support : Set I)

private theorem deps_countable (a : I) : (deps a).Countable :=
  countable_iUnion fun n ↦ ((codes a).val n).support.finite_toSet.countable

private def bound (a : I) := (exists_strict_upperBound_of_countable (deps_countable a)).choose
private def idx : I ↪ I := ⟨freshIndex bound, freshIndex_injective _⟩
private def pt (a : I) : Word := Finsupp.single (idx a) 1

private theorem shifted (a : I) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ l, BoundedIndependent (stageIndependenceBound l)
      ((block l).image fun n ↦ (codes a).val (φ n) - pt a) := by
  obtain ⟨φ, hφ, h⟩ := exists_boundedIndependent_subsequence_for_sizes
    (fun n ↦ (codes a).val n - pt a)
    (fun _ _ he ↦ (codes a).property (sub_left_inj.mp he))
    blockSize blockSize_pos stageIndependenceBound
  exact ⟨φ, hφ, fun l ↦ (h l).2⟩

private def prep (a : I) (n : ℕ) := (codes a).val ((shifted a).choose n)
private def delta (a : I) (n : ℕ) := prep a n - pt a

private theorem prep_mem (a : I) (n : ℕ) (i : I) (h : i ∈ (prep a n).support) :
    i ∈ deps a := mem_iUnion.mpr ⟨_, h⟩

private theorem prep_lt (a : I) (n : ℕ) (i : I) (h : i ∈ (prep a n).support) :
    i < idx a :=
  ((exists_strict_upperBound_of_countable (deps_countable a)).choose_spec i
    (prep_mem a n i h)).trans (freshIndex_spec bound a).1

private theorem local_char (D : Set I) (hD : D.Countable)
    (hcl : ∀ a, idx a ∈ D → deps a ⊆ D)
    (x : Word) (hx : x ≠ 0) (hs : (x.support : Set I) ⊆ D) :
    ∃ ψ : Word →+ T, ψ x ≠ 0 ∧
      ∀ a, idx a ∈ D → Tendsto (fun n ↦ ψ (delta a n)) (ultra a) (𝓝 0) := by
  classical
  have : Countable D := hD.to_subtype
  let A := {a : I // idx a ∈ D}
  have : Countable A := (countable_preimage_of_injective idx hD).to_subtype
  let π : Word →+ (D →₀ ℚ) := Finsupp.subtypeDomainAddMonoidHom
  let j : (D →₀ ℚ) →+ Word := Finsupp.embDomain.addMonoidHom (.subtype (· ∈ D))
  have hj : Injective j := Finsupp.embDomain_injective _
  have hπ (z : Word) (hz : (z.support : Set I) ⊆ D) : j (π z) = z := by
    change Finsupp.embDomain (.subtype (· ∈ D)) (Finsupp.subtypeDomain (· ∈ D) z) = z
    rw [← Finsupp.extendDomain_eq_embDomain_subtype]
    exact Finsupp.extendDomain_subtypeDomain z (fun _ h ↦ hz h)
  have hxπ : π x ≠ 0 := by
    intro h
    exact hx ((hπ x hs).symm.trans ((congrArg j h).trans (map_zero _)))
  let d (a : A) (n : ℕ) := π (delta a.val n)
  have hd (a : A) (n : ℕ) : j (d a n) = delta a.val n := by
    apply hπ
    intro i hi
    rcases Finset.mem_union.mp (Finsupp.support_sub hi) with h | h
    · exact hcl _ a.property (prep_mem _ _ _ h)
    · rw [pt, Finsupp.support_single _ one_ne_zero] at h
      exact (Finset.mem_singleton.mp h).symm ▸ a.property
  have hi (a : A) : Injective (d a) := by
    intro n m he
    have h := congrArg j he
    rw [hd, hd, delta, delta, sub_left_inj] at h
    exact (shifted _).choose_spec.1.injective ((codes a.val).property h)
  have hb (a : A) (l) :
      BoundedIndependent (stageIndependenceBound l) ((block l).image (d a)) := by
    apply boundedIndependent_of_image j hj
    rw [Finset.image_image, show j ∘ d a = delta a.val from funext (hd a)]
    exact (shifted _).choose_spec.2 l
  obtain ⟨χ, hχ, ht⟩ := local_fusion (π x) hxπ (.subtype (fun a ↦ idx a ∈ D)) d hi hb
  exact ⟨χ.comp π, hχ, fun a ha ↦ ht ⟨a, ha⟩⟩

private abbrev Entry := ℚ →+ T

private def rationalChar (t : T) : Entry where
  toFun q := ((q : ℝ) * Quotient.out t : ℝ)
  map_zero' := by simp
  map_add' a b := by simp [add_mul]

private theorem rationalChar_one (t : T) : rationalChar t 1 = t := by
  change ((((1 : ℚ) : ℝ) * Quotient.out t : ℝ) : UnitAddCircle) = t
  simp only [Rat.cast_one, one_mul]
  exact Quotient.out_eq t

private def partialEval (i : I) (f : ∀ j, j < i → Entry) : Word →+ T :=
  Finsupp.liftAddHom fun j ↦ if h : j < i then f j h else 0

private def step (D : Set I) (ψ : Word →+ T) (i : I) (f : ∀ j, j < i → Entry) :
    Entry := by
  classical
  exact if i ∈ D then ψ.comp (Finsupp.singleAddHom i)
    else if h : ∃ a, idx a = i then
      rationalChar ((ultra h.choose).map (partialEval i f ∘ prep h.choose)).lim
    else 0

private theorem separate (x : Word) (hx : x ≠ 0) :
    ∃ χ : Word →+ T, χ x ≠ 0 ∧
      ∀ a, Tendsto (fun n ↦ χ (prep a n)) (ultra a) (𝓝 (χ (pt a))) := by
  classical
  let D := dependencyClosure idx deps (x.support : Set I)
  have hd : D.Countable := countable_dependencyClosure idx deps deps_countable
    x.support.finite_toSet.countable
  have hs : (x.support : Set I) ⊆ D := subset_dependencyClosure _ _ _
  have hcl (a) (h : idx a ∈ D) : deps a ⊆ D :=
    dependency_subset_closure_of_index_mem idx deps _ h
  obtain ⟨ψ, hψ, ht⟩ := local_char D hd hcl x hx hs
  let g : I → Entry := WellFoundedLT.fix (step D ψ)
  have hg (i) : g i = step D ψ i fun j _ ↦ g j := WellFoundedLT.fix_eq _ _
  let χ := Finsupp.liftAddHom g
  have hχ (z : Word) (hz : (z.support : Set I) ⊆ D) : χ z = ψ z := by
    rw [show χ = _ from rfl, Finsupp.liftAddHom_apply]
    have he : ψ z = z.sum fun i q ↦ ψ (Finsupp.single i q) := by
      conv => lhs; rw [← z.sum_single, Finsupp.sum, map_sum]
      rfl
    rw [he]
    apply Finsupp.sum_congr
    intro i hi
    rw [hg, step, ite_eq_left (hz hi)]
    rfl
  refine ⟨χ, (hχ x hs).trans_ne hψ, fun a ↦ ?_⟩
  by_cases ha : idx a ∈ D
  · have he : χ (pt a) = ψ (pt a) := by
      apply hχ
      simp [pt, ha]
    rw [he]
    have h := (ht a ha).add_const (ψ (pt a))
    rw [zero_add] at h
    refine h.congr' (Eventually.of_forall fun n ↦ ?_)
    rw [delta, map_sub, sub_add_cancel]
    exact (hχ _ (fun i hi ↦ hcl a ha (prep_mem a n i hi))).symm
  · let u := partialEval (idx a) (fun j _ ↦ g j) ∘ prep a
    have hu : Tendsto u (ultra a) (𝓝 ((ultra a).map u).lim) :=
      ((ultra a).map u).le_nhds_lim
    have h : ∃ b, idx b = idx a := ⟨a, rfl⟩
    have he : χ (pt a) = ((ultra a).map u).lim := by
      change (Finsupp.liftAddHom g) (Finsupp.single (idx a) 1) = _
      rw [Finsupp.liftAddHom_apply_single, hg, step, ite_eq_right ha, dite_eq_left h,
        idx.injective h.choose_spec, rationalChar_one]
    rw [he]
    apply hu.congr'
    refine Eventually.of_forall fun n ↦ ?_
    simp only [u, partialEval, comp_apply, χ, Finsupp.liftAddHom_apply]
    apply Finsupp.sum_congr
    intro i hi
    simp [prep_lt a n i hi]

private def package : FullCharacterPackage Word where
  Code := I
  codeEquiv := codes
  subsequence a := (shifted a).choose
  subsequence_strictMono a := (shifted a).choose_spec.1
  ultrafilter := ultra
  ultrafilter_free _ := ConcreteData.ultrafilter_free _ _ _
  limitPoint := pt
  limitPoint_ne_zero _ := Finsupp.single_ne_zero.mpr one_ne_zero
  CharacterIndex := {x : Word // x ≠ 0}
  character x := (separate x.val x.property).choose
  character_detects x hx := ⟨⟨x, hx⟩, (separate x hx).choose_spec.1⟩
  character_limit a x := (separate x.val x.property).choose_spec.2 a

private theorem subgroup_topology (H : AddSubgroup Word) (hp : ∀ a, pt a ∈ H) :
    ∃ t : TopologicalSpace (Multiplicative H), @IsTopologicalGroup (Multiplicative H) t _ ∧
      @T2Space (Multiplicative H) t ∧ @CountablyCompactSpace (Multiplicative H) t := by
  let : TopologicalSpace Word := package.initialTopology
  have : IsTopologicalAddGroup Word := package.initial_isTopologicalAddGroup
  have : T2Space Word := package.initial_t2Space
  have hl : HasNonzeroLimitProperty H := by
    intro s hs
    obtain ⟨a, ha⟩ := codes.surjective ⟨H.subtype ∘ s, H.subtype_injective.comp hs⟩
    refine ⟨(shifted a).choose, ⟨pt a, hp a⟩, ultra a, (shifted a).choose_spec.1, ?_,
      ConcreteData.ultrafilter_free _ _ _, tendsto_subtype_rng.mpr ?_⟩
    · intro h
      exact package.limitPoint_ne_zero a (congrArg Subtype.val h)
    · have hh : Tendsto (fun n ↦ (codes a).val ((shifted a).choose n)) (ultra a)
          (𝓝 (pt a)) := package.prepared_tendsto_limitPoint a
      simp only [ha] at hh
      exact hh
  have : CountablyCompactSpace H := countablyCompact_of_nonzero_ultrafilter_limits hl
  exact ⟨inferInstance, inferInstance, (inferInstance : T2Space H), this⟩

private theorem no_topology (K : Type) [Group K] [Countable K] [Infinite K] :
    ¬ ∃ t : TopologicalSpace K, @IsTopologicalGroup K t _ ∧ @T2Space K t ∧
      @CountablyCompactSpace K t := by
  rintro ⟨t, hg, ht, hc⟩
  have : CompactSpace K := LindelofSpace.compactSpace
  obtain ⟨x, y, hy⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun x : K ↦ {x}) (fun _ ↦ isClosed_singleton)
    (Set.eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, rfl⟩)
  have hxy : y = x := interior_subset hy
  have ho : IsOpen ({x} : Set K) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro z (rfl : z = x)
    exact mem_interior_iff_mem_nhds.mp (hxy ▸ hy)
  have : DiscreteTopology K := (MulAction.IsPretransitive.discreteTopology_iff K x).mpr ho
  exact not_finite_iff_infinite.mpr (inferInstance : Infinite K) finite_of_compact_of_discrete

private def mixed (S : Set I) : AddSubgroup Word where
  carrier := {w | ∀ i ∈ S, ∃ k : ℤ, w i = k}
  zero_mem' := fun _ _ ↦ ⟨0, by simp⟩
  add_mem' := by
    intro x y hx hy i hi
    obtain ⟨k, hk⟩ := hx i hi
    obtain ⟨l, hl⟩ := hy i hi
    exact ⟨k+l, by rw [Finsupp.add_apply, hk, hl, Int.cast_add]⟩
  neg_mem' := by
    intro x hx i hi
    obtain ⟨k, hk⟩ := hx i hi
    exact ⟨-k, by rw [Finsupp.neg_apply, hk, Int.cast_neg]⟩

private abbrev GroupOf (S : Set I) := Multiplicative ↥(mixed S)

private theorem mixed_topology (S : Set I) :
    ∃ t : TopologicalSpace (GroupOf S), @IsTopologicalGroup (GroupOf S) t _ ∧
      @T2Space (GroupOf S) t ∧ @CountablyCompactSpace (GroupOf S) t := by
  apply subgroup_topology (mixed S)
  intro a j _
  by_cases h : j = idx a
  · exact ⟨1, by simp [pt, h]⟩
  · exact ⟨0, by simp [pt, Finsupp.single_eq_of_ne h]⟩

private def divisible (S : Set I) : Subgroup (GroupOf S) where
  carrier := {g | ∀ i ∈ S, g.toAdd.val i = 0}
  one_mem' := fun _ _ ↦ rfl
  mul_mem' := by
    intro x y hx hy i hi
    change (x.toAdd.val + y.toAdd.val) i = 0
    rw [Finsupp.add_apply, hx i hi, hy i hi, add_zero]
  inv_mem' := by
    intro x hx i hi
    change (-x.toAdd.val) i = 0
    rw [Finsupp.neg_apply, hx i hi, neg_zero]

private theorem power_apply {S : Set I} (x : GroupOf S) (n : ℕ) (i : I) :
    (x ^ n).toAdd.val i = n * x.toAdd.val i := by
  rw [toAdd_pow, AddSubgroup.coe_nsmul, Finsupp.smul_apply, nsmul_eq_mul]

private theorem maximal (S : Set I) : IsMaxDivisibleSubgroup (divisible S) := by
  constructor
  · intro x hx n hn
    let v := (n : ℚ)⁻¹ • x.toAdd.val
    have hv (i) (hi : i ∈ S) : v i = 0 := by
      simp [v, hx i hi]
    let y : GroupOf S := ofAdd ⟨v, fun i hi ↦ ⟨0, by rw [hv i hi, Int.cast_zero]⟩⟩
    refine ⟨y, hv, ?_⟩
    apply toAdd.injective
    apply Subtype.ext
    ext i
    rw [power_apply]
    change (n : ℚ) * v i = _
    rw [show v = _ from rfl, Finsupp.smul_apply, smul_eq_mul, mul_inv_cancel_left₀ (by positivity)]
  intro H h x hx i hi
  obtain ⟨k, hk⟩ := x.toAdd.property i hi
  let n := k.natAbs + 1
  obtain ⟨y, -, hy⟩ := h x hx n (Nat.succ_pos _)
  obtain ⟨l, hl⟩ := y.toAdd.property i hi
  have he : (k : ℚ) = n * (l : ℚ) := by
    rw [← hk, ← hy, power_apply, hl]
  have hd : (n : ℤ) ∣ k := ⟨l, by exact_mod_cast he⟩
  have hk0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd
    (by rw [Int.natAbs_natCast]; exact Nat.lt_succ_self _)
  rw [hk, hk0, Int.cast_zero]

private theorem coord (i : I) :
    ∃ φ : GroupOf {i} →* Multiplicative ℤ, ∀ x, x.toAdd.val i = (φ x).toAdd := by
  choose v hv using fun x : GroupOf {i} ↦ x.toAdd.property i (mem_singleton i)
  refine ⟨MonoidHom.mk' (fun x ↦ ofAdd (v x)) (fun x y ↦ ?_), hv⟩
  apply toAdd.injective
  change v (x * y) = v x + v y
  apply Int.cast_injective (α := ℚ)
  rw [Int.cast_add, ← hv, ← hv, ← hv]
  exact Finsupp.add_apply _ _ _

/-- TBE-OP-2394. Only the unrestricted rational coordinate is divisible. -/
public theorem proved2394 : DikranjanShakhmatovDivisiblePartNotInClassCZFC := by
  have : Infinite I := continuumIndex_infinite
  let a : I := Classical.choice inferInstance
  let S := ({a} : Set I)ᶜ
  let u (x : divisible S) := x.val.toAdd.val a
  have hu : Injective u := by
    intro x y he
    apply Subtype.ext
    apply toAdd.injective
    apply Subtype.ext
    ext i
    by_cases hi : i = a
    · subst i; exact he
    exact (x.property i hi).trans (y.property i hi).symm
  have hs : Surjective u := by
    intro q
    have hz (i) (hi : i ∈ S) : (Finsupp.single a q : Word) i = 0 :=
      Finsupp.single_eq_of_ne hi
    let x : GroupOf S := ofAdd ⟨Finsupp.single a q, fun i hi ↦ ⟨0, by rw [hz i hi, Int.cast_zero]⟩⟩
    exact ⟨⟨x, hz⟩, Finsupp.single_eq_same⟩
  have : Countable (divisible S) := Function.Injective.countable hu
  have : Infinite (divisible S) := Infinite.of_surjective u hs
  exact ⟨GroupOf S, inferInstance, mixed_topology S, divisible S, maximal S, no_topology _⟩

/-- TBE-OP-2398. The unique integral coordinate realizes the infinite cyclic reduced quotient. -/
public theorem proved2398 : DikranjanShakhmatovReducedPartNotInClassCZFC := by
  have : Infinite I := continuumIndex_infinite
  let i : I := Classical.choice inferInstance
  obtain ⟨φ, hφ⟩ := coord i
  have : Countable (Multiplicative ℤ) := toAdd.injective.countable
  have : Infinite (Multiplicative ℤ) := Infinite.of_injective ofAdd ofAdd.injective
  refine ⟨GroupOf {i}, inferInstance, mixed_topology {i}, divisible {i}, Multiplicative ℤ,
    inferInstance, φ, maximal {i}, ?_, ?_, no_topology _⟩
  · intro k
    have hv : Finsupp.single i (k.toAdd : ℚ) ∈ mixed {i} := by
      rintro j (rfl : j = i)
      exact ⟨k.toAdd, Finsupp.single_eq_same⟩
    let x : GroupOf {i} := ofAdd ⟨_, hv⟩
    refine ⟨x, toAdd.injective (Int.cast_injective (α := ℚ) ?_)⟩
    rw [← hφ]
    exact Finsupp.single_eq_same
  · intro x
    constructor
    · intro hx
      rintro j (rfl : j = i)
      rw [hφ, hx, toAdd_one, Int.cast_zero]
    · intro hx
      apply toAdd.injective
      apply Int.cast_injective (α := ℚ)
      rw [← hφ, toAdd_one, Int.cast_zero]
      exact hx i (mem_singleton i)

end TopologyByExample.OpenProblems.Resolved.TbeOp2394
