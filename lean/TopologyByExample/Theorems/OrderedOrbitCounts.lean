/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.OmegaOnePlusOnePlusReverseOmega
public import TopologyByExample.Spaces.ScatteredOmegaOneNatTail
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo
import all TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo
public import TopologyByExample.Theorems.SparseTwin013

/-!
# `TopologyByExample.Theorems.OrderedOrbitCounts`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.FiniteOrbitsRank
section _Consolidated_001

/-!
# Scattered spaces with finitely many orbits

Each nonempty derivative of a scattered space loses at least one orbit at the
next step. The successive differences are discrete in their subspace topologies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem map_derivative (f : X ≃ₜ X) (n : ℕ) :
    MapsTo f (cbDerivedSetIter n univ) (cbDerivedSetIter n univ) := by
  induction n with
  | zero => exact fun _ _ ↦ trivial
  | succ n ih =>
    intro x hx
    rw [cbDerivedSetIter] at hx ⊢
    refine ⟨ih hx.1,?_⟩
    have hh : MapsTo f (cbDerivedSetIter n univ \ {x}) (cbDerivedSetIter n univ \ {f x}) :=
      fun y hy ↦ ⟨ih hy.1,fun he ↦ hy.2 (f.injective he)⟩
    exact hh.closure f.continuous hx.2

/-- The number of orbits bounds the first empty derivative. -/
theorem cbDerivedSetIter_card_orbits_eq_empty [ScatteredSpace X] [FinitelyManyOrbitsSpace X] :
    cbDerivedSetIter (Nat.card (Quotient (homeoOrbitSetoid X))) (univ : Set X) = ∅ := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  let q := Quotient.mk (homeoOrbitSetoid X)
  let D := fun n ↦ cbDerivedSetIter n (univ : Set X)
  have hl (n : ℕ) (hn : (D n).Nonempty) : q '' D (n + 1) ⊂ q '' D n := by
    have he : D (n + 1) = cbDerivedSet (D n) := by simp [D,cbDerivedSetIter]
    have hs : D (n + 1) ⊆ D n := by rw [he]; exact fun _ hx ↦ hx.1
    obtain ⟨x,hx,U,hu,hsub⟩ := ScatteredSpace.exists_isolated hn
    refine ⟨image_mono hs,fun h ↦ ?_⟩
    obtain ⟨y,hy,hq⟩ := h (mem_image_of_mem q hx)
    obtain ⟨f,hf⟩ := Quotient.exact hq
    have hm : x ∈ D (n + 1) := hf ▸ map_derivative f (n + 1) hy
    rw [he] at hm
    obtain ⟨z,hz,hz',hne⟩ := mem_closure_iff_nhds.mp hm.2 U hu
    exact hne (hsub ⟨hz,hz'⟩)
  have hb (n : ℕ) (hn : (D n).Nonempty) :
      n + (q '' D n).ncard ≤ Nat.card (Quotient (homeoOrbitSetoid X)) := by
    induction n with
    | zero =>
      rw [zero_add,← ncard_univ]
      exact ncard_le_ncard (subset_univ _)
    | succ n ih =>
      have hn' : (D n).Nonempty := by
        obtain ⟨x,hx⟩ := hn
        simp only [D,cbDerivedSetIter] at hx
        exact ⟨x,hx.1⟩
      have := ncard_lt_ncard (hl n hn') (toFinite _)
      have := ih hn'
      omega
  by_contra h
  have hn := ne_empty_iff_nonempty.mp h
  have hle := hb _ hn
  have hp := (ncard_pos (toFinite _)).mpr (hn.image q)
  unfold D at hle
  omega

/-- Scattered spaces with finitely many homeomorphism orbits have finite rank. -/
theorem finiteCantorBendixsonRankSpace_of_scattered_finitelyManyOrbits
    [ScatteredSpace X] [FinitelyManyOrbitsSpace X] : FiniteCantorBendixsonRankSpace X :=
  ⟨_,cbDerivedSetIter_card_orbits_eq_empty⟩

/-- The points removed by a single derivative form a discrete subspace. -/
theorem isDiscrete_sdiff_cbDerivedSet (S : Set X) : IsDiscrete (S \ cbDerivedSet S) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
  let U := (closure (S \ {x}))ᶜ
  have hU : IsOpen U := isClosed_closure.isOpen_compl
  have hxu : x ∈ U := fun h ↦ hx.2 ⟨hx.1,h⟩
  refine ⟨U,hU,Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr ⟨hxu,hx⟩)⟩
  exact by_contra fun h ↦ hy.1 (subset_closure ⟨hy.2.1,h⟩)

/-- Finite Cantor–Bendixson rank implies countable dimension without separation axioms. -/
theorem countableDimensionalSpace_of_finiteCantorBendixsonRank
    [FiniteCantorBendixsonRankSpace X] : CountableDimensionalSpace X := by
  let D := fun n ↦ cbDerivedSetIter n (univ : Set X)
  refine ⟨fun n ↦ D n \ cbDerivedSet (D n),eq_univ_of_forall fun x ↦ ?_,fun n ↦ ?_⟩
  · obtain ⟨n,hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
    by_contra hx
    have hm (k : ℕ) : x ∈ D k := by
      induction k with
      | zero => exact mem_univ x
      | succ k ih =>
        change x ∈ cbDerivedSet (D k)
        exact by_contra fun h ↦ hx (mem_iUnion.mpr ⟨k,ih,h⟩)
    exact (show x ∈ (∅ : Set X) from hn ▸ hm n).elim
  · have := isDiscrete_iff_discreteTopology.mp (isDiscrete_sdiff_cbDerivedSet (D n))
    infer_instance

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.OrderedOrbitCounts
section _Consolidated_002

/-!
# Homeomorphism orbits and finite rank in ordered examples

Countable extent and finite Cantor–Bendixson rank imply the Lindelöf property.
This obstructs finite rank in spaces containing a countably compact noncompact
subspace. In contrast, the long ray has only two orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter
open scoped OnePoint

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem closed_derivative {S : Set X} (hs : IsClosed S) :
    IsClosed (cbDerivedSet S) := by
  apply isClosed_of_closure_subset
  intro x hx
  have hsub : cbDerivedSet S ⊆ S := fun _ h ↦ h.1
  refine ⟨hs.closure_subset (closure_mono hsub hx), ?_⟩
  by_contra h
  apply h (closure_mono _ hx)
  exact fun y hy ↦ ⟨hy.1, fun he ↦ h ((show y = x from he) ▸ hy.2)⟩

/-- A countable subcover of the nonisolated points leaves a closed discrete
remainder. Iterate down the finite derivative sequence. -/
theorem lindelofSpace_of_finiteRank_countableExtent [FiniteCantorBendixsonRankSpace X]
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X := by
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
  let D (m : ℕ) := cbDerivedSetIter m (univ : Set X)
  have hd (m : ℕ) : IsClosed (D m) := by
    induction m with
    | zero => exact isClosed_univ
    | succ m ih => exact closed_derivative ih
  suffices IsLindelof (D 0) from isLindelof_univ_iff.mp this
  have hl : IsLindelof (D n) := by simp [D, hn]
  clear hn
  induction n with
  | zero => exact hl
  | succ n ih =>
    apply ih
    apply isLindelof_iff_countable_subcover.mpr
    intro ι U ho hc
    obtain ⟨s, hs, hcov⟩ := hl.elim_countable_subcover U ho (fun _ h ↦ hc h.1)
    let A := D n \ ⋃ i ∈ s, U i
    have ha : IsClosed A := (hd n).sdiff (isOpen_biUnion fun i _ ↦ ho i)
    have ha' : IsDiscrete A := (isDiscrete_sdiff_cbDerivedSet (D n)).mono
      (fun _ hx ↦ ⟨hx.1, fun h ↦ hx.2 (hcov h)⟩)
    have hcount := countableExtent_iff.mp he _ ha ha'
    obtain ⟨t, ht, hcov'⟩ := hcount.isLindelof.elim_countable_subcover U ho
      (fun _ h ↦ hc h.1)
    refine ⟨s ∪ t, hs.union ht, fun x hx ↦ ?_⟩
    by_cases h : x ∈ ⋃ i ∈ s, U i
    · exact (biUnion_subset_biUnion_left subset_union_left) h
    exact (biUnion_subset_biUnion_left subset_union_right) (hcov' ⟨hx, h⟩)

/-- Continuous injections reflect finite rank. -/
theorem finiteRank_of_continuous_injective {f : X → Y} (hf : Continuous f)
    (hi : Function.Injective f) (h : FiniteCantorBendixsonRankSpace Y) :
    FiniteCantorBendixsonRankSpace X := by
  obtain ⟨n, hn⟩ := h.exists_cbDerivedSetIter_eq_empty
  have hm (m : ℕ) : MapsTo f (cbDerivedSetIter m univ) (cbDerivedSetIter m univ) := by
    induction m with
    | zero => exact fun _ _ ↦ trivial
    | succ m ih =>
      intro x hx
      rw [cbDerivedSetIter] at hx ⊢
      have hs : MapsTo f (cbDerivedSetIter m univ \ {x}) (cbDerivedSetIter m univ \ {f x}) :=
        fun _ hy ↦ ⟨ih hy.1, fun he ↦ hy.2 (hi he)⟩
      exact ⟨ih hx.1, hs.closure hf hx.2⟩
  exact ⟨n, eq_empty_of_forall_notMem fun x hx ↦ by simpa [hn] using hm n hx⟩

theorem not_finiteRank_of_countablyCompact [CountablyCompactSpace X] (h : ¬ CompactSpace X) :
    ¬ FiniteCantorBendixsonRankSpace X := by
  intro _
  have := lindelofSpace_of_finiteRank_countableExtent (X := X)
    (countableExtent_of_limitPointCompact limitPointCompact_of_countablyCompactSpace)
  exact h LindelofSpace.compactSpace

theorem OmegaOne.not_finiteRank : ¬ FiniteCantorBendixsonRankSpace OmegaOne :=
  not_finiteRank_of_countablyCompact OmegaOne.not_compactSpace

theorem ClosedOrdinalCPlus.not_finiteRank :
    ¬ FiniteCantorBendixsonRankSpace ClosedOrdinalCPlus.Space :=
  fun h ↦ not_finiteRank_of_countablyCompact ClosedOrdinalCPlus.CPlus.not_compactSpace
    (finiteRank_of_continuous_injective WithTop.continuous_coe WithTop.coe_injective h)

theorem DeletedTychonoffPlank.not_finiteRank :
    ¬ FiniteCantorBendixsonRankSpace DeletedTychonoffPlank :=
  fun h ↦ OmegaOne.not_finiteRank (finiteRank_of_continuous_injective
    DeletedTychonoffPlank.isOpenEmbedding_mkCoe_zero.continuous
    DeletedTychonoffPlank.isOpenEmbedding_mkCoe_zero.injective h)

theorem DeletedOrdinalSquare.not_finiteRank :
    ¬ FiniteCantorBendixsonRankSpace DeletedOrdinalSquare :=
  fun h ↦ OmegaOne.not_finiteRank (finiteRank_of_continuous_injective
    DeletedOrdinalSquare.continuous_diagonal (fun _ _ e ↦ WithTop.coe_injective
      (congrArg (fun z : DeletedOrdinalSquare ↦ z.val.1) e)) h)

theorem OmegaOnePlusOneDoubledEndpoint.not_finiteRank :
    ¬ FiniteCantorBendixsonRankSpace OmegaOnePlusOneDoubledEndpoint :=
  fun h ↦ OmegaOne.not_finiteRank (finiteRank_of_continuous_injective
    OmegaOnePlusOneDoubledEndpoint.isOpenEmbedding_embed.continuous
    OmegaOnePlusOneDoubledEndpoint.isOpenEmbedding_embed.injective h)

namespace OmegaOnePlusOnePlusReverseOmega

theorem not_finiteRank : ¬ FiniteCantorBendixsonRankSpace OmegaOnePlusOnePlusReverseOmega := by
  have hc : Continuous ofTop := by
    apply OrderTopology.continuous_iff.mpr
    intro z
    rcases eq_ofTop_or_eq_ofNat z with ⟨a, rfl⟩ | ⟨n, rfl⟩
    · have hi : ofTop ⁻¹' Ioi (ofTop a) = Ioi a := by ext; exact ofTop_lt_ofTop
      have hj : ofTop ⁻¹' Iio (ofTop a) = Iio a := by ext; exact ofTop_lt_ofTop
      rw [hi, hj]
      exact ⟨isOpen_Ioi, isOpen_Iio⟩
    · have hi : ofTop ⁻¹' Ioi (ofNat n) = ∅ :=
        eq_empty_of_forall_notMem fun _ ↦ not_ofNat_lt_ofTop
      have hj : ofTop ⁻¹' Iio (ofNat n) = univ :=
        eq_univ_of_forall fun a ↦ ofTop_lt_ofNat a n
      rw [hi, hj]
      exact ⟨isOpen_empty, isOpen_univ⟩
  exact fun h ↦ OmegaOne.not_finiteRank (finiteRank_of_continuous_injective WithTop.continuous_coe
    WithTop.coe_injective (finiteRank_of_continuous_injective hc (fun _ _ ↦ ofTop_inj.mp) h))

end OmegaOnePlusOnePlusReverseOmega

theorem ScatteredOmegaOneInterval.not_finiteRank :
    ¬ FiniteCantorBendixsonRankSpace ScatteredOmegaOneInterval := by
  let D (n : ℕ) := cbDerivedSetIter n (univ : Set ScatteredOmegaOneInterval)
  have step (n : ℕ) : ∃ a : OmegaOne, ∀ b, a ≤ b →
      (⟨0, b⟩ : ScatteredOmegaOneInterval) ∈ D n := by
    induction n with
    | zero => exact ⟨⊥, fun _ _ ↦ trivial⟩
    | succ n ih =>
      obtain ⟨a, ha⟩ := ih
      obtain ⟨b, hb⟩ := exists_gt a
      refine ⟨b, fun c hc ↦ ⟨ha c (hb.le.trans hc), mem_closure_iff.mpr ?_⟩⟩
      intro U ho hx
      have hlt := hb.trans_le hc
      exact ⟨⟨0, a⟩, (ScatteredOmegaOneInterval.isOpen_iff.mp ho).1 0 c a hx hlt,
        ha a le_rfl, fun he ↦ hlt.ne (congrArg ScatteredOmegaOneInterval.level he)⟩
  rintro ⟨n, hn⟩
  obtain ⟨a, ha⟩ := step n
  exact (show D n = ∅ from hn).subset (ha a le_rfl)

theorem ScatteredOmegaOneDoubleTop.not_finiteRank :
    ¬ FiniteCantorBendixsonRankSpace ScatteredOmegaOneDoubleTop :=
  fun h ↦ ScatteredOmegaOneInterval.not_finiteRank (finiteRank_of_continuous_injective
    ScatteredOmegaOneDoubleTop.continuous_base ScatteredOmegaOneDoubleTop.base_injective h)

theorem ScatteredOmegaOneNatTail.not_finiteRank :
    ¬ FiniteCantorBendixsonRankSpace ScatteredOmegaOneNatTail :=
  fun h ↦ ScatteredOmegaOneInterval.not_finiteRank (finiteRank_of_continuous_injective
    ScatteredOmegaOneNatTail.continuous_base ScatteredOmegaOneNatTail.base_injective h)

/-- The old part is open, so the derivative there is unchanged. -/
theorem onePoint_finiteRank_iff :
    FiniteCantorBendixsonRankSpace (OnePoint X) ↔ FiniteCantorBendixsonRankSpace X := by
  refine ⟨finiteRank_of_continuous_injective OnePoint.continuous_coe OnePoint.coe_injective, ?_⟩
  rintro ⟨n, hn⟩
  have h (m : ℕ) : OnePoint.some ⁻¹' cbDerivedSetIter m (univ : Set (OnePoint X)) ⊆
      cbDerivedSetIter m univ := by
    induction m with
    | zero => exact subset_univ _
    | succ m ih =>
      intro x hx
      rw [cbDerivedSetIter] at hx ⊢
      refine ⟨ih hx.1, closure_mono ?_
        (OnePoint.isOpenMap_coe.preimage_closure_subset_closure_preimage hx.2)⟩
      exact fun _ hy ↦ ⟨ih hy.1, fun he ↦ hy.2 (congrArg OnePoint.some he)⟩
  have hsub : cbDerivedSetIter n (univ : Set (OnePoint X)) ⊆ {∞} := by
    rintro (_ | x) hx
    · exact rfl
    · exact (hn.subset (h n (a := x) hx)).elim
  refine ⟨n + 1, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  rw [cbDerivedSetIter] at hx
  have hs : cbDerivedSetIter n (univ : Set (OnePoint X)) ⊆ {x} := by
    rw [show x = ∞ from hsub hx.1]
    exact hsub
  simpa [sdiff_eq_empty.mpr hs] using hx.2

/-- The bottom point and any one interior point meet all orbits. -/
theorem LongRay.finitelyManyOrbits : FinitelyManyOrbitsSpace LongRay := by
  let p : OpenLongRay := default
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨{⊥, p.val}, (finite_singleton _).insert _, fun x ↦ ?_⟩
  rcases eq_or_lt_of_le (bot_le : ⊥ ≤ x) with rfl | hx
  · exact ⟨⊥, Or.inl rfl, Homeomorph.refl _, rfl⟩
  let q : OpenLongRay := ⟨x, hx⟩
  obtain ⟨e, he⟩ := SpaceProperties.OpenLongRayHomeo.homogeneous_openLongRay.out p q
  let f : OpenLongRay ≃o OpenLongRay :=
    { toEquiv := e.toEquiv
      map_rel_iff' := (SpaceProperties.OpenLongRayHomeo.increasing e).le_iff_le }
  let s := OrderIso.sumLexIicIoi (⊥ : LongRay)
  let g := (s.symm.trans ((OrderIso.refl _).sumLexCongr f)).trans s
  refine ⟨p.val, Or.inr rfl, g.toHomeomorph, ?_⟩
  change s (((OrderIso.refl _).sumLexCongr f) (s.symm p.val)) = x
  rw [OrderIso.sumLexIicIoi_symm_apply_Ioi]
  exact congrArg Subtype.val he


private theorem closed_iter (n : ℕ) : IsClosed (cbDerivedSetIter n (univ : Set X)) := by
  induction n with
  | zero => exact isClosed_univ
  | succ n ih => exact closed_derivative ih

private theorem misses_previous {x : X} {n : ℕ} (hx : x ∉ cbDerivedSetIter (n + 1) univ) :
    x ∉ closure (cbDerivedSetIter n univ \ {x}) := by
  intro h
  exact hx ⟨(closed_iter n).closure_subset (closure_mono sdiff_subset h), h⟩

/-- At a pair the point ranks are at most additive. -/
private theorem product_bound (k : ℕ) (x : X) (y : Y) (n m : ℕ) (he : n + m = k)
    (hx : x ∉ cbDerivedSetIter (n + 1) univ) (hy : y ∉ cbDerivedSetIter (m + 1) univ) :
    (x, y) ∉ cbDerivedSetIter (k + 1) univ := by
  induction k using Nat.strong_induction_on generalizing n m x y with
  | ind k ih =>
    intro hp
    rw [cbDerivedSetIter] at hp
    obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, hab, hne⟩ := mem_closure_iff.mp hp.2 _
      (isClosed_closure.isOpen_compl.prod isClosed_closure.isOpen_compl)
      (show (x, y) ∈ (closure (cbDerivedSetIter n univ \ {x}))ᶜ ×ˢ
        (closure (cbDerivedSetIter m univ \ {y}))ᶜ from ⟨misses_previous hx, misses_previous hy⟩)
    have hax : a ∉ cbDerivedSetIter (n + 1) univ := by
      rw [cbDerivedSetIter]
      intro h
      by_cases e : a = x
      · exact ha (e ▸ h.2)
      exact ha (subset_closure ⟨h.1, e⟩)
    have hby : b ∉ cbDerivedSetIter (m + 1) univ := by
      rw [cbDerivedSetIter]
      intro h
      by_cases e : b = y
      · exact hb (e ▸ h.2)
      exact hb (subset_closure ⟨h.1, e⟩)
    by_cases e : a = x
    · have hb' : b ∉ cbDerivedSetIter m univ :=
        fun h ↦ hb (subset_closure ⟨h, fun e' ↦ hne (Prod.ext e e')⟩)
      cases m with
      | zero => exact hb' trivial
      | succ m =>
        obtain rfl : k = (n + m) + 1 := by omega
        exact ih (n + m) (by omega) a b n m rfl hax hb' hab
    · have ha' : a ∉ cbDerivedSetIter n univ := fun h ↦ ha (subset_closure ⟨h, e⟩)
      cases n with
      | zero => exact ha' trivial
      | succ n =>
        obtain rfl : k = (n + m) + 1 := by omega
        exact ih (n + m) (by omega) a b n m rfl ha' hby hab

theorem product_finiteRank_iff [Nonempty X] [Nonempty Y] :
    FiniteCantorBendixsonRankSpace (X × Y) ↔
      FiniteCantorBendixsonRankSpace X ∧ FiniteCantorBendixsonRankSpace Y := by
  constructor
  · intro h
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨y⟩ := ‹Nonempty Y›
    exact ⟨finiteRank_of_continuous_injective (continuous_id.prodMk (continuous_const (y := y)))
        (fun _ _ e ↦ congrArg Prod.fst e) h,
      finiteRank_of_continuous_injective ((continuous_const (y := x)).prodMk continuous_id)
        (fun _ _ e ↦ congrArg Prod.snd e) h⟩
  rintro ⟨⟨n, hn⟩, ⟨m, hm⟩⟩
  refine ⟨n + m + 1, eq_empty_of_forall_notMem ?_⟩
  rintro ⟨x, y⟩
  apply product_bound _ x y n m rfl
  · simp [cbDerivedSetIter, hn, cbDerivedSet]
  · simp [cbDerivedSetIter, hm, cbDerivedSet]


open TopologicalSpace

private theorem onePoint_firstCountable [FirstCountableTopology X]
    (h : (𝓝 (∞ : OnePoint X)).IsCountablyGenerated) :
    FirstCountableTopology (OnePoint X) := by
  constructor
  rintro (_ | x)
  · exact h
  change (𝓝 (x : OnePoint X)).IsCountablyGenerated
  rw [← OnePoint.isOpenEmbedding_coe.map_nhds_eq]
  infer_instance

theorem onePoint_fixes_infty [FirstCountableTopology X]
    (h : ¬ FirstCountableTopology (OnePoint X)) (e : OnePoint X ≃ₜ OnePoint X) : e ∞ = ∞ := by
  cases ht : e ∞ with
  | infty => rfl
  | coe x =>
    exfalso
    apply h
    apply onePoint_firstCountable
    rw [← e.symm_apply_apply ∞, ← e.symm.map_nhds_eq, ht,
      ← OnePoint.isOpenEmbedding_coe.map_nhds_eq]
    infer_instance

theorem onePoint_hfpp [FirstCountableTopology X] (h : ¬ FirstCountableTopology (OnePoint X)) :
    HomeomorphismFixedPointProperty (OnePoint X) :=
  ⟨fun e ↦ ⟨∞, onePoint_fixes_infty h e⟩⟩

theorem onePoint_not_openOrbits [FirstCountableTopology X]
    (h : ¬ FirstCountableTopology (OnePoint X)) : ¬ OpenOrbitsSpace (OnePoint X) := by
  intro ho
  have ha : IsOpen ({∞} : Set (OnePoint X)) := by
    convert ho.out ∞ using 1
    ext x
    exact ⟨fun e ↦ ⟨Homeomorph.refl _, (show x = ∞ from e).symm⟩,
      fun ⟨f, hf⟩ ↦ hf.symm.trans (onePoint_fixes_infty h f)⟩
  apply h
  apply onePoint_firstCountable
  rw [(isOpen_singleton_iff_nhds_eq_pure _).mp ha]
  infer_instance


/-- The two endpoints force a crossing of the diagonal. -/
theorem fixedPointProperty_of_connected_completeLinearlyOrderable [PreconnectedSpace X]
    (h : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) : FixedPointProperty X := by
  obtain ⟨o, ho⟩ := h
  let := o
  exact ⟨fun f hf ↦ intermediate_value_univ₂ (a := ⊤) (b := ⊥) hf continuous_id le_top bot_le⟩


namespace OmegaOnePlusOnePlusReverseOmega

private theorem countable_neighbourhood {x : OmegaOnePlusOnePlusReverseOmega} (hx : x ≠ ofTop ⊤) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ U.Countable := by
  rcases eq_ofTop_or_eq_ofNat x with ⟨a, rfl⟩ | ⟨n, rfl⟩
  · cases a using WithTop.recTopCoe with
    | top => exact (hx rfl).elim
    | coe a =>
      refine ⟨Iic (ofTop a), isOpen_Iic_ofTop_coe _, mem_Iic.mpr le_rfl,
        ((OmegaOne.countable_Iic a).image fun b ↦ ofTop b).mono ?_⟩
      intro x h
      rcases eq_ofTop_or_eq_ofNat x with ⟨b, rfl⟩ | ⟨n, rfl⟩
      · cases b using WithTop.recTopCoe with
        | top => exact ((WithTop.coe_lt_top a).not_ge (ofTop_le_ofTop.mp h)).elim
        | coe b => exact ⟨b, WithTop.coe_le_coe.mp (ofTop_le_ofTop.mp h), rfl⟩
      exact (not_ofNat_le_ofTop h).elim
  exact ⟨_, isOpen_singleton_ofNat _, rfl, countable_singleton _⟩

theorem hfpp : HomeomorphismFixedPointProperty OmegaOnePlusOnePlusReverseOmega := by
  refine ⟨fun e ↦ ⟨ofTop ⊤, ?_⟩⟩
  by_contra h
  obtain ⟨U, ho, hx, hc⟩ := countable_neighbourhood h
  have hi : Function.Injective (fun a : OmegaOne ↦ e (ofTop a)) :=
    fun _ _ he ↦ WithTop.coe_injective (ofTop_inj.mp (e.injective he))
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hc.preimage hi)
  obtain ⟨_, ⟨hu, hgt⟩, b, rfl⟩ := mem_closure_iff.mp top_mem_closure _
    ((ho.preimage e.continuous).inter isOpen_Ioi)
    ⟨hx, ofTop_lt_ofTop.mpr (WithTop.coe_lt_top a)⟩
  exact (WithTop.coe_lt_coe.mp (ofTop_lt_ofTop.mp hgt)).not_ge (ha hu)

end OmegaOnePlusOnePlusReverseOmega

namespace ClosedOrdinalCPlus

theorem hfpp : HomeomorphismFixedPointProperty Space := by
  refine ⟨fun e ↦ ⟨⊤, ?_⟩⟩
  by_contra h
  obtain ⟨a, ha⟩ := WithTop.ne_top_iff_exists.mp h
  obtain ⟨b, hb⟩ := exists_gt a
  let S := {c : CPlus | e c < (b : Space)}
  have hs : Cardinal.mk S ≤ Cardinal.continuum := by
    have he (c : S) : e c.val ≠ ⊤ := ne_top_of_lt c.property
    let f (c : S) : Iio b :=
      ⟨(e c.val).untop (he c), mem_Iio.mpr (WithTop.coe_lt_coe.mp (by
        rw [WithTop.coe_untop]
        exact c.property))⟩
    refine (Cardinal.mk_le_of_injective (f := f) ?_).trans (CPlus.card_Iio_le_continuum b)
    intro c d heq
    apply Subtype.ext
    apply WithTop.coe_injective
    apply e.injective
    simpa [f] using congrArg (fun x : Iio b ↦ (x.val : Space)) heq
  obtain ⟨c, hc⟩ := CPlus.bddAbove_of_card_le_continuum hs
  have ht : e ⊤ < (b : Space) := by rw [← ha]; exact WithTop.coe_lt_coe.mpr hb
  have hm : ∀ᶠ d : CPlus in atTop, e d < (b : Space) :=
    ((e.continuous.tendsto ⊤).comp WithTop.tendsto_coe_atTop).eventually
      (isOpen_Iio.eventually_mem ht)
  obtain ⟨d, hd, hgt⟩ := (hm.and (eventually_gt_atTop c)).exists
  exact hgt.not_ge (hc hd)

end ClosedOrdinalCPlus


private theorem longRay_fixes_bot (e : LongRay ≃ₜ LongRay) : e ⊥ = ⊥ := by
  rcases e.continuous.strictMono_of_inj e.injective with h | h
  · apply le_antisymm _ bot_le
    simpa using h.monotone (bot_le : ⊥ ≤ e.symm ⊥)
  obtain ⟨x, hx⟩ := exists_gt (e ⊥)
  obtain ⟨y, rfl⟩ := e.surjective x
  exact (hx.not_ge (h.antitone bot_le)).elim

theorem LongRay.hfpp : HomeomorphismFixedPointProperty LongRay :=
  ⟨fun e ↦ ⟨⊥, longRay_fixes_bot e⟩⟩

theorem LongRay.not_openOrbits : ¬ OpenOrbitsSpace LongRay := by
  intro h
  have hx : (⊥ : LongRay) ∈ closure (Ioi ⊥) := by
    rw [closure_Ioi' (exists_gt (⊥ : LongRay))]
    exact self_mem_Ici
  obtain ⟨x, ⟨e, he⟩, hgt⟩ := mem_closure_iff.mp hx _ (h.out ⊥) ⟨Homeomorph.refl _, rfl⟩
  exact (show ⊥ < x from hgt).ne ((longRay_fixes_bot e).symm.trans he)

end TopologyByExample

end
end _Consolidated_002
