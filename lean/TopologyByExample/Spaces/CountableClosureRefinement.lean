/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SmallClasses
public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Instances.Rat
public import TopologyByExample.Theorems.Metacompactness
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Compactness.Paracompact
public import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# Refinements of the real line by deleting convergent sequences

Given an injective map `f : W → ℝ` and a relation `r` on `W`, the space `Refined f r` carries the
topology in which a set `U` is open when every `x ∈ U` has a neighbourhood of the form
`{y | dist (f y) (f x) < ε, f y ∉ S, r y x}` inside `U`, where `f x ∉ S` and `closure S` is
countable. Ranges of convergent sequences (without their limits) are such sets `S`, so the space
is sequentially discrete; it is finer than the topology pulled back from `ℝ`, so it is
anticompact. If moreover each set `{x | ¬ r d x}` is countable, the space is hereditarily
separable: in a subset `A`, the points of `A` having a neighbourhood meeting `A` in a countable
set are countably many, and outside them every neighbourhood meets `A` in uncountably many points,
so that deleting a set with countable closure leaves points of any countable set dense in `A` for
the topology of `ℝ`.

The declarations are in the namespace `TopologyByExample.CountableClosureRefinement`. It also
defines the refined real line `RefinedReal` and the refined `ω₁`, `RefinedOmegaOne`, in which every
neighbourhood of `α` may be restricted to ordinals `β ≤ α`; the initial segments then show that the
refined `ω₁` is not Lindelöf. Split into the levels `ℚ + (k + 1)√2` and the rest, the refined line
`LevelledLine`, whose neighbourhoods of `x` may be restricted to points of level at most that of
`x`, is not countably metacompact. Finally `RefinedReal` is countable dense homogeneous, since
homeomorphisms of the real line preserve the sets of countable closure, and it is not paracompact,
since it is Hausdorff but not normal.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.CountableClosureRefinement

/-- The underlying type `W`, to be given the refined topology determined by `f` and `r`. -/
@[nolint unusedArguments]
def Refined {W : Type} (_f : W → ℝ) (_r : W → W → Prop) : Type := W

namespace Refined

variable {W : Type} {f : W → ℝ} {r : W → W → Prop}

/-- The refined topology. -/
instance : TopologicalSpace (Refined f r) where
  IsOpen U := ∀ x ∈ U, ∃ ε > 0, ∃ S : Set ℝ, f x ∉ S ∧ (closure S).Countable ∧
    ∀ y, dist (f y) (f x) < ε → f y ∉ S → r y x → y ∈ U
  isOpen_univ x _ := ⟨1, one_pos, ∅, notMem_empty _, by simp, fun y _ _ _ ↦ mem_univ y⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨ε, hε, S, hxS, hS, hSU⟩ := hU x hx.1
    obtain ⟨δ, hδ, T, hxT, hT, hTV⟩ := hV x hx.2
    refine ⟨min ε δ, lt_min hε hδ, S ∪ T, fun h ↦ h.elim hxS hxT, ?_, fun y hy hyST hyr ↦
      ⟨hSU y (hy.trans_le (min_le_left _ _)) (fun h ↦ hyST (Or.inl h)) hyr,
        hTV y (hy.trans_le (min_le_right _ _)) (fun h ↦ hyST (Or.inr h)) hyr⟩⟩
    rw [closure_union]
    exact hS.union hT
  isOpen_sUnion 𝒰 h𝒰 x hx := by
    obtain ⟨U, hU𝒰, hxU⟩ := mem_sUnion.1 hx
    obtain ⟨ε, hε, S, hxS, hS, hSU⟩ := h𝒰 U hU𝒰 x hxU
    exact ⟨ε, hε, S, hxS, hS, fun y h1 h2 h3 ↦ mem_sUnion_of_mem (hSU y h1 h2 h3) hU𝒰⟩

/-- The defining description of the open sets. -/
theorem isOpenIff {U : Set (Refined f r)} :
    IsOpen U ↔ ∀ x ∈ U, ∃ ε > 0, ∃ S : Set ℝ, f x ∉ S ∧ (closure S).Countable ∧
      ∀ y, dist (f y) (f x) < ε → f y ∉ S → r y x → y ∈ U :=
  Iff.rfl

/-- The map `f` is continuous for the refined topology. -/
theorem continuousF : Continuous (fun x : Refined f r ↦ f x) := by
  refine continuous_def.2 fun V hV x hx ↦ ?_
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV (f x) hx
  exact ⟨ε, hε, ∅, notMem_empty _, by simp, fun y hy _ _ ↦ hball hy⟩

/-- Deleting the preimage of a set with countable closure gives an open set. -/
theorem isOpenDelete {S : Set ℝ} (hS : (closure S).Countable) :
    IsOpen {y : Refined f r | f y ∉ S} :=
  fun _ hy ↦ ⟨1, one_pos, S, hy, hS, fun _ _ h _ ↦ h⟩

/-- The refined space is sequentially discrete. -/
theorem sequentiallyDiscreteSpace (hf : Injective f) :
    SequentiallyDiscreteSpace (Refined f r) := by
  refine ⟨fun u x hu ↦ ?_⟩
  have hv : Tendsto (fun n ↦ f (u n)) atTop (𝓝 (f x)) :=
    (continuousF.tendsto x).comp hu
  set S : Set ℝ := range (fun n ↦ f (u n)) \ {f x} with hSdef
  have hS : (closure S).Countable := by
    refine ((countable_range fun n ↦ f (u n)).insert (f x)).mono ?_
    exact (closure_mono sdiff_subset).trans
      (hv.isCompact_insert_range.isClosed.closure_subset_iff.2 (subset_insert _ _))
  filter_upwards [hu ((isOpenDelete (r := r) hS).mem_nhds (by simp [hSdef]))] with n hn
  apply hf
  by_contra hne
  exact hn ⟨mem_range_self n, hne⟩

/-- The refined space is anticompact. -/
theorem anticompactSpace (hf : Injective f) : AnticompactSpace (Refined f r) := by
  have hsd := sequentiallyDiscreteSpace (r := r) hf
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  let e := Set.Infinite.natEmbedding K hinf
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  let g : K → ℝ := fun k ↦ f k.val
  have hg : Continuous g := continuousF.comp continuous_subtypeVal
  have hginj : Injective g := fun a b h ↦ Subtype.val_injective (hf h)
  have hemb := hg.isClosedEmbedding hginj
  obtain ⟨p, ⟨k, hk, rfl⟩, φ, hφ, hlim⟩ := (hK.image (continuousF (r := r))).tendsto_subseq
    (x := fun n ↦ f (e n).val) fun n ↦ mem_image_of_mem _ (e n).property
  have hlimK : Tendsto (fun n ↦ e (φ n)) atTop (𝓝 (⟨k, hk⟩ : K)) :=
    hemb.isInducing.tendsto_nhds_iff.2 hlim
  have hev := hsd.eventually_eq_of_tendsto _ _ ((continuous_subtypeVal.tendsto _).comp hlimK)
  obtain ⟨N, hN⟩ := eventually_atTop.1 hev
  have h1 := hN N le_rfl
  have h2 := hN (N + 1) (Nat.le_succ N)
  simp only [comp_apply] at h1 h2
  have := hφ.injective (e.injective (Subtype.val_injective (h1.trans h2.symm)))
  omega

/-- The refined space is hereditarily separable when each set `{x | ¬ r d x}` is countable. -/
theorem hereditarilySeparableSpace (hf : Injective f) (hr : ∀ d, {x | ¬ r d x}.Countable) :
    HereditarilySeparableSpace (Refined f r) := by
  refine ⟨fun A ↦ ?_⟩
  suffices h : ∃ D ⊆ A, D.Countable ∧ A ⊆ closure D by
    obtain ⟨D, hDA, hD, hAD⟩ := h
    refine ⟨⟨Subtype.val ⁻¹' D, hD.preimage Subtype.val_injective, Subtype.dense_iff.2 ?_⟩⟩
    rwa [Subtype.image_preimage_coe, inter_eq_right.2 hDA]
  set B := countableBasis ℝ
  have hB := isBasis_countableBasis ℝ
  set A₀ : Set (Refined f r) := {a ∈ A | ∃ b ∈ B, f a ∈ b ∧ (A ∩ f ⁻¹' b).Countable}
  have hA₀ : A₀.Countable := by
    refine ((countable_countableBasis ℝ).mono (sep_subset B fun b ↦ (A ∩ f ⁻¹' b).Countable)
      |>.biUnion fun b hb ↦ hb.2).mono ?_
    rintro a ⟨haA, b, hbB, hab, hbc⟩
    exact mem_biUnion ⟨hbB, hbc⟩ ⟨haA, hab⟩
  obtain ⟨D', hD', hD'A, hAD'⟩ := exists_countable_dense_subset (f '' A)
  set D₀ : Set (Refined f r) := A₀ ∪ (A ∩ f ⁻¹' D')
  have hD₀ : D₀.Countable := hA₀.union ((hD'.preimage hf).mono inter_subset_right)
  set E : Set (Refined f r) := A ∩ ⋃ d ∈ D₀, {x | ¬ r d x}
  have hE : E.Countable := (hD₀.biUnion fun d _ ↦ hr d).mono inter_subset_right
  refine ⟨D₀ ∪ E, union_subset (union_subset (sep_subset _ _) inter_subset_left)
    inter_subset_left, hD₀.union hE, fun a haA ↦ mem_closure_iff.2 fun O hO haO ↦ ?_⟩
  by_cases haD : a ∈ D₀ ∪ E
  · exact ⟨a, haO, haD⟩
  obtain ⟨ε, hε, S, -, hS, hSO⟩ := hO a haO
  have hunc : ¬ (A ∩ f ⁻¹' Metric.ball (f a) ε).Countable := by
    intro hc
    obtain ⟨b, hbB, hab, hbball⟩ :=
      hB.exists_subset_of_mem_open (Metric.mem_ball_self hε) Metric.isOpen_ball
    exact haD (Or.inl (Or.inl ⟨haA, b, hbB, hab,
      hc.mono (inter_subset_inter_right _ (preimage_mono hbball))⟩))
  obtain ⟨b', ⟨hb'A, hb'ball⟩, hb'S⟩ : ((A ∩ f ⁻¹' Metric.ball (f a) ε) \
      f ⁻¹' closure S).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
    exact hunc ((hS.preimage hf).mono hemp)
  obtain ⟨z, ⟨hzball, hzS⟩, hzD'⟩ := mem_closure_iff.1 (hAD' (mem_image_of_mem f hb'A))
    (Metric.ball (f a) ε ∩ (closure S)ᶜ) (Metric.isOpen_ball.inter isClosed_closure.isOpen_compl)
    ⟨hb'ball, hb'S⟩
  obtain ⟨d, hdA, rfl⟩ := hD'A hzD'
  have hdD₀ : d ∈ D₀ := Or.inr ⟨hdA, hzD'⟩
  have hrd : r d a := by
    by_contra hrd
    exact haD (Or.inr ⟨haA, mem_biUnion hdD₀ hrd⟩)
  exact ⟨d, hSO d hzball (fun h ↦ hzS (subset_closure h)) hrd, Or.inl hdD₀⟩

end Refined

/-- The refined real line. -/
abbrev RefinedReal : Type := Refined (id : ℝ → ℝ) fun _ _ ↦ True

/-- An injection of the countable ordinals into the reals. -/
theorem existsOmegaOneEmbedding : Nonempty (OmegaOne ↪ ℝ) := by
  rw [← Cardinal.le_def]
  change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType ≤ _
  rw [Cardinal.mk_toType, Ordinal.card_omega, Cardinal.mk_real]
  exact Cardinal.aleph_one_le_continuum

/-- A fixed injection of the countable ordinals into the reals. -/
noncomputable def omegaOneEmbedding : OmegaOne ↪ ℝ := existsOmegaOneEmbedding.some

/-- The refined `ω₁`. -/
abbrev RefinedOmegaOne : Type := Refined (omegaOneEmbedding : OmegaOne → ℝ) (· ≤ ·)

/-- The refined `ω₁` is not Lindelöf. -/
theorem refinedOmegaOneNotLindelof : ¬ LindelofSpace RefinedOmegaOne := by
  intro h
  have hopen : ∀ a : OmegaOne, IsOpen {x : RefinedOmegaOne | @LE.le OmegaOne _ x a} := fun a x hx ↦
    ⟨1, one_pos, ∅, notMem_empty _, by simp, fun y _ _ hyx ↦ le_trans hyx hx⟩
  obtain ⟨t, ht, hcover⟩ := (isLindelof_univ (X := RefinedOmegaOne)).elim_countable_subcover
    (fun a : OmegaOne ↦ {x : RefinedOmegaOne | @LE.le OmegaOne _ x a}) hopen
    fun x _ ↦ mem_iUnion.2 ⟨x, le_refl (α := OmegaOne) x⟩
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable ht
  obtain ⟨c, hc⟩ := exists_gt b
  obtain ⟨a, hat, hca⟩ := mem_iUnion₂.1 (hcover (mem_univ (α := RefinedOmegaOne) c))
  exact absurd ((show c ≤ a from hca).trans (hb hat)) (not_le.2 hc)

namespace Refined

variable {W : Type} {f : W → ℝ} {r : W → W → Prop}

/-- A set on which the relation `r` always holds contains a countable set dense in it. -/
theorem existsCountableDense (hf : Injective f) (B : Set (Refined f r))
    (hB : ∀ x ∈ B, ∀ y ∈ B, r y x) : ∃ D ⊆ B, D.Countable ∧ B ⊆ closure D := by
  set Bs := countableBasis ℝ
  have hBs := isBasis_countableBasis ℝ
  set A₀ : Set (Refined f r) := {a ∈ B | ∃ b ∈ Bs, f a ∈ b ∧ (B ∩ f ⁻¹' b).Countable}
  have hA₀ : A₀.Countable := by
    refine ((countable_countableBasis ℝ).mono (sep_subset Bs fun b ↦ (B ∩ f ⁻¹' b).Countable)
      |>.biUnion fun b hb ↦ hb.2).mono ?_
    rintro a ⟨haB, b, hbB, hab, hbc⟩
    exact mem_biUnion ⟨hbB, hbc⟩ ⟨haB, hab⟩
  obtain ⟨D', hD', hD'B, hBD'⟩ := exists_countable_dense_subset (f '' B)
  refine ⟨A₀ ∪ (B ∩ f ⁻¹' D'), union_subset (sep_subset _ _) inter_subset_left,
    hA₀.union ((hD'.preimage hf).mono inter_subset_right), fun a haB ↦
      mem_closure_iff.2 fun O hO haO ↦ ?_⟩
  by_cases haD : a ∈ A₀
  · exact ⟨a, haO, Or.inl haD⟩
  obtain ⟨ε, hε, S, -, hS, hSO⟩ := hO a haO
  have hunc : ¬ (B ∩ f ⁻¹' Metric.ball (f a) ε).Countable := by
    intro hc
    obtain ⟨b, hbB, hab, hbball⟩ :=
      hBs.exists_subset_of_mem_open (Metric.mem_ball_self hε) Metric.isOpen_ball
    exact haD ⟨haB, b, hbB, hab, hc.mono (inter_subset_inter_right _ (preimage_mono hbball))⟩
  obtain ⟨b', ⟨hb'B, hb'ball⟩, hb'S⟩ : ((B ∩ f ⁻¹' Metric.ball (f a) ε) \
      f ⁻¹' closure S).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
    exact hunc ((hS.preimage hf).mono hemp)
  obtain ⟨z, ⟨hzball, hzS⟩, hzD'⟩ := mem_closure_iff.1 (hBD' (mem_image_of_mem f hb'B))
    (Metric.ball (f a) ε ∩ (closure S)ᶜ) (Metric.isOpen_ball.inter isClosed_closure.isOpen_compl)
    ⟨hb'ball, hb'S⟩
  obtain ⟨d, hdB, rfl⟩ := hD'B hzD'
  exact ⟨d, hSO d hzball (fun h ↦ hzS (subset_closure h)) (hB a haB d hdB), Or.inr ⟨hdB, hzD'⟩⟩

/-- The refined space is hereditarily separable when it is the union of countably many pieces
on each of which the relation `r` always holds. -/
theorem hereditarilySeparableSpaceOfPieces (hf : Injective f) (piece : W → ℕ)
    (hpiece : ∀ x y, piece y = piece x → r y x) : HereditarilySeparableSpace (Refined f r) := by
  refine ⟨fun A ↦ ?_⟩
  have hk : ∀ k : ℕ, ∃ D ⊆ A ∩ {x | piece x = k}, D.Countable ∧
      A ∩ {x | piece x = k} ⊆ closure D := fun k ↦
    existsCountableDense hf _ fun x hx y hy ↦ hpiece x y (hy.2.trans hx.2.symm)
  choose D hDA hD hAD using hk
  refine ⟨⟨Subtype.val ⁻¹' ⋃ k, D k, (countable_iUnion hD).preimage Subtype.val_injective,
    Subtype.dense_iff.2 ?_⟩⟩
  rw [Subtype.image_preimage_coe, inter_eq_right.2 (iUnion_subset fun k ↦ (hDA k).trans
    inter_subset_left)]
  intro a ha
  exact closure_mono (subset_iUnion D (piece a)) (hAD (piece a) ⟨ha, rfl⟩)

end Refined

/-- The point `x` lies in the level `k + 1`: `x ∈ ℚ + (k + 1) √2`. -/
def InLevel (k : ℕ) (x : ℝ) : Prop := ∃ q : ℚ, x = q + (k + 1) * √2

/-- A real number lies in at most one positive level. -/
theorem inLevelUnique {j k : ℕ} {x : ℝ} (hj : InLevel j x) (hk : InLevel k x) : j = k := by
  obtain ⟨q, rfl⟩ := hj
  obtain ⟨q', hq'⟩ := hk
  by_contra hjk
  have hirr : Irrational (((j : ℤ) - k : ℤ) * √2) :=
    irrational_sqrt_two.intCast_mul (sub_ne_zero.2 (by exact_mod_cast hjk))
  apply hirr.ne_rat (q' - q)
  push_cast
  linarith

open Classical in
/-- The level of a real number. -/
noncomputable def level (x : ℝ) : ℕ :=
  if h : ∃ k, InLevel k x then Nat.find h + 1 else 0

/-- The level of a point of `ℚ + (k + 1) √2` is `k + 1`. -/
theorem levelOfInLevel {k : ℕ} {x : ℝ} (h : InLevel k x) : level x = k + 1 := by
  classical
  have hex : ∃ k, InLevel k x := ⟨k, h⟩
  simp only [level, hex, ↓reduceDIte]
  congr 1
  exact inLevelUnique (Nat.find_spec hex) h

/-- A point of level `k + 1` lies in `ℚ + (k + 1) √2`. -/
theorem inLevelOfLevel {k : ℕ} {x : ℝ} (h : level x = k + 1) : InLevel k x := by
  classical
  by_cases hex : ∃ k, InLevel k x
  · obtain ⟨j, hj⟩ := hex
    rw [levelOfInLevel hj] at h
    exact (Nat.succ_injective h) ▸ hj
  · simp only [level, hex, ↓reduceDIte] at h
    omega

/-- Each positive level is countable. -/
theorem countableInLevel (k : ℕ) : {x | InLevel k x}.Countable :=
  (countable_range fun q : ℚ ↦ (q : ℝ) + (k + 1) * √2).mono <| by
    rintro _ ⟨q, hq⟩
    exact ⟨q, hq.symm⟩

/-- Each positive level is dense. -/
theorem denseInLevel (k : ℕ) : Dense {x | InLevel k x} := by
  have h : DenseRange fun q : ℚ ↦ (q : ℝ) + (k + 1) * √2 :=
    (Homeomorph.addRight ((k + 1 : ℝ) * √2)).surjective.denseRange.comp Rat.denseRange_cast
      (Homeomorph.addRight _).continuous
  refine h.mono ?_
  rintro _ ⟨q, hq⟩
  exact ⟨q, hq.symm⟩

/-- The refined real line with levels. -/
abbrev LevelledLine : Type := Refined (id : ℝ → ℝ) fun y x ↦ level y ≤ level x

/-- The cover by the open sets of points of level at most `n` has no point-finite open
refinement. -/
theorem notCountablyMetacompact : ¬ CountablyMetacompactSpace LevelledLine := by
  rintro ⟨h⟩
  let U : ℕ → Set LevelledLine := fun n ↦ {x | level x ≤ n}
  have hUo : ∀ n, IsOpen (U n) := fun n x hx ↦
    ⟨1, one_pos, ∅, notMem_empty _, by simp, fun y _ _ hyx ↦ le_trans hyx hx⟩
  obtain ⟨V, hVo, hVcov, hpf, href⟩ := h (range U) (countable_range U)
    (fun _ ⟨n, hn⟩ ↦ hn ▸ hUo n) (eq_univ_of_forall fun x ↦
      ⟨U (level x), ⟨_, rfl⟩, show level x ≤ level x from le_rfl⟩)
  have hmem : ∀ x : LevelledLine, ∃ v ∈ V, x ∈ v := fun x ↦ by
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVcov ▸ mem_univ x)
    exact ⟨v, hv, hxv⟩
  choose vx hvxV hxvx using hmem
  have hnb := fun x ↦ hVo (vx x) (hvxV x) x (hxvx x)
  choose ε hε S hxS hS hSv using hnb
  let O : ℕ → Set ℝ := fun n ↦ ⋃ x ∈ {x | InLevel n x}, Metric.ball x (ε x)
  have hOo : ∀ n, IsOpen (O n) := fun n ↦ isOpen_biUnion fun _ _ ↦ Metric.isOpen_ball
  have hOd : ∀ n, Dense (O n) := fun n ↦ (denseInLevel n).mono fun x hx ↦
    mem_biUnion hx (Metric.mem_ball_self (hε x))
  let C : Set ℝ := (⋃ n, ⋃ x ∈ {x | InLevel n x}, closure (S x)) ∪ ⋃ n, {x | InLevel n x}
  have hC : C.Countable := (countable_iUnion fun n ↦ (countableInLevel n).biUnion
    fun x _ ↦ hS x).union (countable_iUnion countableInLevel)
  have : Countable C := hC.to_subtype
  let G : ℕ ⊕ C → Set ℝ := fun i ↦ Sum.elim O (fun c ↦ ({(c : ℝ)}ᶜ : Set ℝ)) i
  have hGd : Dense (⋂ i, G i) := dense_iInter_of_isOpen
    (fun i ↦ by cases i with
      | inl n => exact hOo n
      | inr c => exact isOpen_compl_singleton)
    (fun i ↦ by cases i with
      | inl n => exact hOd n
      | inr c => exact dense_compl_singleton _)
  obtain ⟨z, hz⟩ := hGd.nonempty
  have hzC : z ∉ C := fun hzC ↦ mem_iInter.1 hz (Sum.inr ⟨z, hzC⟩) rfl
  have hz0 : level z = 0 := by
    by_contra h0
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero h0
    exact hzC (Or.inr (mem_iUnion.2 ⟨k, inLevelOfLevel hk⟩))
  have hzn : ∀ n, ∃ x, InLevel n x ∧ z ∈ vx x := by
    intro n
    obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.1 (mem_iInter.1 hz (Sum.inl n))
    refine ⟨x, hx, hSv x z hzx (fun hzS ↦ hzC (Or.inl (mem_iUnion.2 ⟨n,
      mem_biUnion hx (subset_closure hzS)⟩))) ?_⟩
    change level z ≤ level x
    rw [hz0]
    exact Nat.zero_le _
  choose xn hxn hzxn using hzn
  have hfin := hpf z
  have : Finite {v : V | z ∈ (v : Set LevelledLine)} := hfin.to_subtype
  let g : ℕ → {v : V | z ∈ (v : Set LevelledLine)} := fun n ↦ ⟨⟨vx (xn n), hvxV _⟩, hzxn n⟩
  obtain ⟨v, hv⟩ := Finite.exists_infinite_fiber g
  obtain ⟨u, ⟨m, rfl⟩, hvu⟩ := href v.val.val v.val.property
  apply (Set.infinite_coe_iff.1 hv)
  refine (Set.finite_lt_nat (m + 1)).subset fun n hn ↦ ?_
  have hgn : g n = v := hn
  have hxv : xn n ∈ v.val.val := by
    rw [← hgn]
    exact hxvx _
  have hlev : level (xn n) ≤ m := hvu hxv
  rw [levelOfInLevel (hxn n)] at hlev
  change n < m + 1
  omega

namespace RefinedReal

/-- A real number as a point of the refined real line. -/
def ofReal (x : ℝ) : RefinedReal := x

/-- A point of the refined real line as a real number. -/
def toReal (x : RefinedReal) : ℝ := x

/-- A homeomorphism of the real line is continuous for the refined topology. -/
theorem continuousOfHomeomorph (h : ℝ ≃ₜ ℝ) :
    Continuous (fun x : RefinedReal ↦ ofReal (h (toReal x))) := by
  refine continuous_def.2 fun U hU ↦ Refined.isOpenIff.2 fun x hx ↦ ?_
  obtain ⟨ε, hε, S, hxS, hS, hSU⟩ := Refined.isOpenIff.1 hU _ hx
  obtain ⟨δ, hδ, hball⟩ := Metric.continuous_iff.1 h.continuous (toReal x) ε hε
  refine ⟨δ, hδ, h ⁻¹' S, hxS, ?_, fun y hy hyS _ ↦
    hSU (ofReal (h (toReal y))) (hball (toReal y) hy) hyS trivial⟩
  rw [← h.preimage_closure]
  exact hS.preimage h.injective

/-- A homeomorphism of the real line as a homeomorphism of the refined real line. -/
noncomputable def liftHomeomorph (h : ℝ ≃ₜ ℝ) : RefinedReal ≃ₜ RefinedReal where
  toFun x := ofReal (h (toReal x))
  invFun x := ofReal (h.symm (toReal x))
  left_inv x := h.left_inv (toReal x)
  right_inv x := h.right_inv (toReal x)
  continuous_toFun := continuousOfHomeomorph h
  continuous_invFun := continuousOfHomeomorph h.symm

/-- A dense subset of the refined real line is dense in the real line. -/
theorem denseReal {D : Set RefinedReal} (hD : Dense D) : Dense (toReal '' D) :=
  (Function.Surjective.denseRange (f := toReal) fun y ↦ ⟨ofReal y, rfl⟩).dense_image
    Refined.continuousF hD

/-- The refined real line is countable dense homogeneous. -/
theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace RefinedReal := by
  refine ⟨fun D₁ D₂ h1c h1d h2c h2d ↦ ?_⟩
  obtain ⟨h, hh⟩ := PolishSpaces.realLine_countableDenseHomogeneous.out (toReal '' D₁)
    (toReal '' D₂) (h1c.image _) (denseReal h1d) (h2c.image _) (denseReal h2d)
  refine ⟨liftHomeomorph h, ?_⟩
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    have : h (toReal x) ∈ toReal '' D₂ := hh ▸ ⟨toReal x, ⟨x, hx, rfl⟩, rfl⟩
    obtain ⟨z, hz, hzx⟩ := this
    change ofReal (h (toReal x)) ∈ D₂
    rw [← hzx]
    exact hz
  · intro hy
    have : toReal y ∈ h '' (toReal '' D₁) := hh ▸ ⟨y, hy, rfl⟩
    obtain ⟨_, ⟨x, hx, rfl⟩, hxy⟩ := this
    exact ⟨x, hx, hxy⟩

/-- The refined real line is not paracompact. -/
theorem notParacompactSpace : ¬ ParacompactSpace RefinedReal := by
  intro _
  have : T2Space RefinedReal := T2Space.of_injective_continuous (f := toReal)
    (fun _ _ h ↦ h) Refined.continuousF
  set F' : Set ℝ := range fun n : ℕ ↦ 1 / ((n : ℝ) + 1) with hF'
  have hF'c : (closure F').Countable := by
    refine ((countable_range fun n : ℕ ↦ 1 / ((n : ℝ) + 1)).insert (0 : ℝ)).mono ?_
    exact (tendsto_one_div_add_atTop_nhds_zero_nat.isCompact_insert_range).isClosed
      |>.closure_subset_iff.2 (subset_insert _ _)
  have hFc : IsClosed {y : RefinedReal | toReal y ∈ F'} := by
    rw [← isOpen_compl_iff]
    exact Refined.isOpenDelete hF'c
  have hdisj : Disjoint {y : RefinedReal | toReal y ∈ F'} {ofReal 0} := by
    rw [disjoint_singleton_right]
    rintro ⟨n, hn⟩
    have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    exact this.ne' hn
  obtain ⟨U, V, hU, hV, hFU, h0V, hUV⟩ := NormalSpace.normal _ _ hFc isClosed_singleton hdisj
  obtain ⟨ε, hε, S, -, hS, hSV⟩ := Refined.isOpenIff.1 hV (ofReal 0) (h0V rfl)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  set p : ℝ := 1 / ((n : ℝ) + 1)
  have hpU : ofReal p ∈ U := hFU ⟨n, rfl⟩
  obtain ⟨δ, hδ, S', -, hS', hS'U⟩ := Refined.isOpenIff.1 hU (ofReal p) hpU
  have hp0 : 0 < p := by positivity
  have hWo : IsOpen (Metric.ball (0 : ℝ) ε ∩ Metric.ball p δ) :=
    Metric.isOpen_ball.inter Metric.isOpen_ball
  have hpW : p ∈ Metric.ball (0 : ℝ) ε ∩ Metric.ball p δ := by
    refine ⟨?_, Metric.mem_ball_self hδ⟩
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos hp0]
    exact hn
  obtain ⟨y, ⟨hy0, hyp⟩, hyC⟩ := ((hS.union hS').dense_compl ℝ).inter_open_nonempty _ hWo
    ⟨p, hpW⟩
  have hyV : ofReal y ∈ V :=
    hSV (ofReal y) hy0 (fun h ↦ hyC (Or.inl (subset_closure h))) trivial
  have hyU : ofReal y ∈ U :=
    hS'U (ofReal y) hyp (fun h ↦ hyC (Or.inr (subset_closure h))) trivial
  exact hUV.ne_of_mem hyU hyV rfl

end RefinedReal

end TopologyByExample.CountableClosureRefinement
