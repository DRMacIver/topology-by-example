/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Maps.Proper.Basic
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.ProductCovering
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.SparseTwin010
import TopologyByExample.Theorems.TinyBundle011
import TopologyByExample.Theorems.TinyBundle018
import TopologyByExample.Theorems.TinyBundle019
import TopologyByExample.Theorems.TinyBundle027
import TopologyByExample.Theorems.TinyBundle041
import Mathlib.Topology.Compactness.LocallyCompact
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Order.IsLUB
import Mathlib.Tactic.TypeStar

/-!
# Pinched cylinders

In the cylinder over a space `X`, identify successive terms of a sequence `d` at
successively higher levels. The marked vertical lines form one path component if
`X` is totally separated. When `d` has dense range, their union is dense, so the
quotient is connected. The negative levels still contain closed copies of `X`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.PinchedCylinder

variable {X : Type*} (d : ℕ → X)

/-- The two points to identify at level `n`. They may already coincide. -/
def pair (n : ℕ) : Set (X × ℝ) := {(d n, (n : ℝ)), (d (n + 1), (n : ℝ))}

private theorem snd_eq {n : ℕ} {p : X × ℝ} (h : p ∈ pair d n) : p.2 = n := by
  rcases h with rfl | h
  · rfl
  · exact congrArg Prod.snd (mem_singleton_iff.mp h)

private theorem index_eq {m n : ℕ} {p : X × ℝ}
    (hm : p ∈ pair d m) (hn : p ∈ pair d n) : m = n :=
  Nat.cast_injective (R := ℝ) ((snd_eq d hm).symm.trans (snd_eq d hn))

/-- Identify the two points in each pair, leaving all other points alone. -/
def pinching : Setoid (X × ℝ) where
  r p q := p = q ∨ ∃ n, p ∈ pair d n ∧ q ∈ pair d n
  iseqv := by
    refine ⟨fun _ ↦ Or.inl rfl, ?_, ?_⟩
    · rintro _ _ (rfl | ⟨n, hp, hq⟩)
      · exact Or.inl rfl
      · exact Or.inr ⟨n, hq, hp⟩
    · rintro p q r (rfl | ⟨m, hp, hq⟩) h
      · exact h
      rcases h with rfl | ⟨n, hq', hr⟩
      · exact Or.inr ⟨m, hp, hq⟩
      obtain rfl := index_eq d hq hq'
      exact Or.inr ⟨m, hp, hr⟩

/-- The pinched cylinder for the sequence `d`. -/
def Space := Quotient (pinching d)

/-- The quotient map from the cylinder. -/
def mk : X × ℝ → Space d := Quotient.mk (pinching d)

/-- Two representatives agree exactly when equal or in a common pair. -/
theorem mk_eq_mk {p q : X × ℝ} :
    mk d p = mk d q ↔ p = q ∨ ∃ n, p ∈ pair d n ∧ q ∈ pair d n :=
  Quotient.eq

/-- The two consecutive marked lines meet at the prescribed level. -/
theorem pinch (n : ℕ) : mk d (d n, (n : ℝ)) = mk d (d (n + 1), (n : ℝ)) :=
  (mk_eq_mk d).mpr (.inr ⟨n, .inl rfl, .inr rfl⟩)

/-- The quotient map is surjective. -/
theorem surjective_mk : Surjective (mk d) := Quotient.mk_surjective

/-- Every fibre of the quotient map is finite. -/
theorem finite_fibre (y : Space d) : (mk d ⁻¹' {y}).Finite := by
  obtain ⟨p, rfl⟩ := surjective_mk d y
  by_cases hp : ∃ n, p ∈ pair d n
  · obtain ⟨n, hn⟩ := hp
    refine (((finite_singleton (d (n + 1), (n : ℝ))).insert (d n, (n : ℝ))) :
      (pair d n).Finite).subset ?_
    intro q hq
    rcases (mk_eq_mk d).mp hq with rfl | ⟨m, hm, hp⟩
    · exact hn
    obtain rfl := index_eq d hp hn
    exact hm
  refine (finite_singleton p).subset ?_
  intro q hq
  exact ((mk_eq_mk d).mp hq).resolve_right fun ⟨n, _, h⟩ ↦ hp ⟨n, h⟩

/-- Height is unchanged by every identification. -/
def height : Space d → ℝ := Quotient.lift Prod.snd (by
  rintro p q (rfl | ⟨n, hp, hq⟩)
  · rfl
  exact (snd_eq d hp).trans (snd_eq d hq).symm)

/-- The height of a point is the second coordinate of any representative. -/
theorem height_mk (p : X × ℝ) : height d (mk d p) = p.2 := rfl

/-- Every real number occurs as a height. -/
theorem surjective_height : Surjective (height d) := fun t ↦ ⟨mk d (d 0, t), rfl⟩

instance : Nontrivial (Space d) := (surjective_height d).nontrivial

/-- Saturation adds just the pairs meeting a set. -/
theorem saturation (S : Set (X × ℝ)) :
    mk d ⁻¹' (mk d '' S) = S ∪ ⋃ n, {p ∈ pair d n | (S ∩ pair d n).Nonempty} := by
  ext p
  constructor
  · rintro ⟨q, hq, he⟩
    rcases (mk_eq_mk d).mp he with rfl | ⟨n, hqn, hpn⟩
    · exact .inl hq
    exact .inr (mem_iUnion.mpr ⟨n, hpn, q, hq, hqn⟩)
  · rintro (hp | hp)
    · exact mem_image_of_mem _ hp
    obtain ⟨n, hpn, q, hq, hqn⟩ := mem_iUnion.mp hp
    exact ⟨q, hq, (mk_eq_mk d).mpr (.inr ⟨n, hqn, hpn⟩)⟩

variable [TopologicalSpace X]

instance : TopologicalSpace (Space d) :=
  inferInstanceAs (TopologicalSpace (Quotient (pinching d)))

/-- The topology of the pinched cylinder is the quotient topology. -/
theorem isQuotientMap_mk : IsQuotientMap (mk d) := isQuotientMap_quotient_mk'

/-- The projection is continuous. -/
theorem continuous_mk : Continuous (mk d) := (isQuotientMap_mk d).continuous

/-- The height is a continuous real function. -/
theorem continuous_height : Continuous (height d) :=
  (isQuotientMap_mk d).continuous_iff.mpr continuous_snd

/-- The height function witnesses failure of pseudocompactness. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace (Space d) := by
  intro h
  have hb : BddAbove (range (height d)) :=
    (h.bddAbove_and_bddBelow_range ⟨_, continuous_height d⟩).1
  rw [(surjective_height d).range_eq] at hb
  exact not_bddAbove_univ hb

/-- Only finitely many of the identified pairs meet a sufficiently small neighbourhood. -/
theorem locallyFinite_pair : LocallyFinite (pair d) := by
  intro p
  obtain ⟨N, hN⟩ := exists_nat_gt p.2
  refine ⟨Prod.snd ⁻¹' Iio (N : ℝ), (isOpen_Iio.preimage continuous_snd).mem_nhds hN,
    (finite_Iio N).subset ?_⟩
  rintro n ⟨q, hq, h⟩
  change q.2 < (N : ℝ) at h
  rw [snd_eq d hq] at h
  exact Nat.cast_lt.mp h

/-- Over a T₁ space the quotient map is closed. -/
theorem isClosedMap_mk [T1Space X] : IsClosedMap (mk d) := by
  intro S hS
  apply (isQuotientMap_mk d).isClosed_preimage.mp
  rw [saturation]
  let G (n : ℕ) := {p ∈ pair d n | (S ∩ pair d n).Nonempty}
  have hG : ∀ n, G n ⊆ pair d n := fun _ _ h ↦ h.1
  refine hS.union (((locallyFinite_pair d).subset hG).isClosed_iUnion ?_)
  intro n
  refine Set.Finite.isClosed (Set.Finite.subset ?_ (hG n))
  exact (finite_singleton (d (n + 1), (n : ℝ))).insert (d n, (n : ℝ))

instance [T1Space X] : T1Space (Space d) where
  t1 y := (isQuotientMap_mk d).isClosed_preimage.mp (finite_fibre d y).isClosed

/-- The projection is proper over every T₁ base. -/
theorem isProperMap_mk [T1Space X] : IsProperMap (mk d) :=
  isProperMap_iff_isClosedMap_and_compact_fibers.mpr
    ⟨continuous_mk d, isClosedMap_mk d, fun y ↦ (finite_fibre d y).isCompact⟩

/-- Closedness of the product of the quotient map with itself transfers the
Hausdorff property. -/
theorem t2Space [T2Space X] : T2Space (Space d) := by
  rw [t2_iff_isClosed_diagonal]
  have he : diagonal (Space d) = Prod.map (mk d) (mk d) '' diagonal (X × ℝ) := by
    ext ⟨y, z⟩
    constructor
    · intro e
      change y = z at e
      subst z
      obtain ⟨p, rfl⟩ := surjective_mk d y
      exact ⟨(p, p), rfl, rfl⟩
    rintro ⟨⟨p, q⟩, h, he⟩
    change p = q at h
    subst q
    exact (congrArg Prod.fst he).symm.trans (congrArg Prod.snd he)
  rw [he]
  exact ((isProperMap_mk d).prodMap (isProperMap_mk d)).isClosedMap _ isClosed_diagonal

/-- A regular T₁ base gives a regular quotient by shrinking around each compact fibre. -/
theorem regularSpace [T1Space X] [RegularSpace X] : RegularSpace (Space d) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro y U hU
  have h : mk d ⁻¹' U ∈ 𝓝ˢ (mk d ⁻¹' {y}) := by
    rw [← (isClosedMap_mk d).comap_nhds_eq (continuous_mk d) y]
    exact preimage_mem_comap hU
  obtain ⟨V, hV, hsub, hcl⟩ := (finite_fibre d y).isCompact.exists_isOpen_closure_subset h
  refine ⟨mk d '' closure V, ?_, isClosedMap_mk d _ isClosed_closure,
    image_subset_iff.mpr hcl⟩
  have ho := isClosedMap_iff_kernImage.mp (isClosedMap_mk d) hV
  refine mem_of_superset (ho.mem_nhds (fun _ he ↦ hsub he)) ?_
  intro z hz
  obtain ⟨p, rfl⟩ := surjective_mk d z
  exact mem_image_of_mem _ (subset_closure (hz rfl))

/-- Perfect normality passes from the original space to the pinched cylinder. -/
theorem perfectlyNormalSpace [T1Space X] [PerfectlyNormalSpace X] :
    PerfectlyNormalSpace (Space d) := by
  have : PerfectlyNormalSpace (X × ℝ) := Morita.perfectlyNormalSpace_prod_of_metrizable X ℝ
  have : NormalSpace (Space d) :=
    normalSpace_of_closed_continuous_surjective (continuous_mk d) (isClosedMap_mk d)
      (surjective_mk d)
  refine { closed_gdelta := ?_ }
  intro F hF
  obtain ⟨U, hU, hc, he⟩ := PerfectlyNormalSpace.closed_gdelta
    (hF.preimage (continuous_mk d))
  refine ⟨kernImage (mk d) '' U, ?_, hc.image _, ?_⟩
  · rintro _ ⟨V, hV, rfl⟩
    exact isClosedMap_iff_kernImage.mp (isClosedMap_mk d) (hU V hV)
  ext y
  constructor
  · intro hy
    apply mem_sInter.mpr
    rintro _ ⟨V, hV, rfl⟩ p rfl
    have hp : p ∈ mk d ⁻¹' F := hy
    rw [he] at hp
    exact mem_sInter.mp hp V hV
  intro hy
  obtain ⟨p, rfl⟩ := surjective_mk d y
  change p ∈ mk d ⁻¹' F
  rw [he]
  exact mem_sInter.mpr fun V hV ↦ (mem_sInter.mp hy _ (mem_image_of_mem _ hV)) rfl

/-- Every level outside the natural numbers is a closed copy of the original T₁ space. -/
theorem isClosedEmbedding_level [T1Space X] {t : ℝ} (ht : ∀ n : ℕ, t ≠ n) :
    IsClosedEmbedding (fun x ↦ mk d (x, t)) := by
  refine .of_continuous_injective_isClosedMap
    ((continuous_mk d).comp (continuous_id.prodMk continuous_const)) ?_
    ((isClosedMap_mk d).comp (isClosedMap_prodMk_right _))
  intro x y he
  rcases (mk_eq_mk d).mp he with h | ⟨n, hx, _⟩
  · exact congrArg Prod.fst h
  exact (ht n (snd_eq d hx)).elim

/-- The level of height −1 is a closed copy of the original T₁ space. -/
theorem isClosedEmbedding_base [T1Space X] :
    IsClosedEmbedding (fun x ↦ mk d (x, -1)) :=
  isClosedEmbedding_level d fun n ↦ ne_of_lt (lt_of_lt_of_le neg_one_lt_zero (Nat.cast_nonneg n))

/-- A compact neighbourhood of a fibre gives a compact neighbourhood downstairs. -/
theorem weaklyLocallyCompactSpace [T1Space X] [WeaklyLocallyCompactSpace X] :
    WeaklyLocallyCompactSpace (Space d) := by
  refine ⟨fun y ↦ ?_⟩
  obtain ⟨K, hK, hsub⟩ := exists_compact_superset (finite_fibre d y).isCompact
  refine ⟨mk d '' K, hK.image (continuous_mk d), ?_⟩
  have ho := (isClosedMap_iff_kernImage.mp (isClosedMap_mk d)) (isOpen_interior (s := K))
  refine mem_of_superset (ho.mem_nhds (fun _ h ↦ hsub h)) ?_
  intro z hz
  obtain ⟨p, rfl⟩ := surjective_mk d z
  exact mem_image_of_mem _ (interior_subset (hz rfl))

/-- A closed copy of the base detects failure of weak local compactness. -/
theorem not_weaklyLocallyCompactSpace [T1Space X] (h : ¬WeaklyLocallyCompactSpace X) :
    ¬WeaklyLocallyCompactSpace (Space d) :=
  fun _ ↦ h (isClosedEmbedding_base d).weaklyLocallyCompactSpace

/-- Finite fibres and closedness transfer first countability to the quotient. -/
theorem firstCountableTopology [T1Space X] [FirstCountableTopology X] :
    FirstCountableTopology (Space d) := by
  have aux (S : Set (X × ℝ)) (hS : S.Finite) : (𝓝ˢ S).IsCountablyGenerated := by
    induction S, hS using Set.Finite.induction_on with
    | empty => rw [nhdsSet_empty]; infer_instance
    | insert _ _ ih => rw [nhdsSet_insert]; infer_instance
  refine ⟨fun y ↦ ?_⟩
  rw [← (𝓝 y).map_comap_of_surjective (surjective_mk d),
    (isClosedMap_mk d).comap_nhds_eq (continuous_mk d) y]
  have := aux _ (finite_fibre d y)
  infer_instance

/-- The complements of the images of the complements of finite unions of basic open
sets form a countable base when the original space is second countable. -/
theorem secondCountableTopology [T1Space X] [SecondCountableTopology X] :
    SecondCountableTopology (Space d) := by
  obtain ⟨B, hB, _, hb⟩ := exists_countable_basis (X × ℝ)
  let V (F : Set (Set (X × ℝ))) := kernImage (mk d) (⋃₀ F)
  refine IsTopologicalBasis.secondCountableTopology ?_ ((countable_ofPred_finite_subset hB).image V)
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨F, ⟨_, hFB⟩, rfl⟩
    exact isClosedMap_iff_kernImage.mp (isClosedMap_mk d)
      (isOpen_sUnion fun _ h ↦ hb.isOpen (hFB h))
  intro y U hy hU
  let S := mk d ⁻¹' {y}
  have aux (p : X × ℝ) (hp : p ∈ S) : ∃ W ∈ B, p ∈ W ∧ W ⊆ mk d ⁻¹' U :=
    hb.isOpen_iff.mp (hU.preimage (continuous_mk d)) p
      (show mk d p ∈ U from (show mk d p = y from hp).symm ▸ hy)
  choose! W hW hmem hsub using aux
  refine ⟨V (W '' S), ⟨W '' S, ⟨(finite_fibre d y).image W, ?_⟩, rfl⟩, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact hW p hp
  · intro p hp
    exact mem_sUnion.mpr ⟨W p, mem_image_of_mem _ hp, hmem p hp⟩
  · intro z hz
    obtain ⟨p, rfl⟩ := surjective_mk d z
    obtain ⟨_, ⟨q, hq, rfl⟩, hp⟩ := mem_sUnion.mp (hz rfl)
    exact hsub q hq hp

/-- A dense sequence in the base gives separability of the pinched cylinder. -/
theorem separableSpace (hd : DenseRange d) : SeparableSpace (Space d) := by
  have : SeparableSpace X := SeparableSpace.of_denseRange d hd
  exact (isQuotientMap_mk d).separableSpace

/-- A closed horizontal copy rules out the Lindelöf property if it fails in the base. -/
theorem not_lindelofSpace [T1Space X] (h : ¬LindelofSpace X) : ¬LindelofSpace (Space d) :=
  fun _ ↦ h (isClosedEmbedding_base d).LindelofSpace

/-- A closed horizontal copy reflects σ-compactness. -/
theorem not_sigmaCompactSpace [T1Space X] (h : ¬SigmaCompactSpace X) :
    ¬SigmaCompactSpace (Space d) :=
  fun _ ↦ h (isClosedEmbedding_base d).sigmaCompactSpace

/-- The cylinder over a σ-compact space stays σ-compact after pinching. -/
theorem sigmaCompactSpace [SigmaCompactSpace X] : SigmaCompactSpace (Space d) := by
  rw [← isSigmaCompact_univ_iff, ← (surjective_mk d).range_eq]
  exact isSigmaCompact_range (continuous_mk d)

/-- A horizontal copy reflects perfect normality. -/
theorem not_perfectlyNormalSpace [T1Space X] (h : ¬PerfectlyNormalSpace X) :
    ¬PerfectlyNormalSpace (Space d) :=
  fun _ ↦ h (isClosedEmbedding_base d).isInducing.perfectlyNormalSpace

/-- The line over any point is parametrised continuously. -/
theorem continuous_line (x : X) : Continuous (fun t : ℝ ↦ mk d (x, t)) :=
  (continuous_mk d).comp (continuous_const.prodMk continuous_id)

/-- All points on a single vertical line can be joined within the cylinder. -/
theorem joined_line (x : X) (s t : ℝ) : Joined (mk d (x, s)) (mk d (x, t)) :=
  (PathConnectedSpace.joined s t).map (continuous_line d x)

/-- All marked vertical lines lie in one path component. -/
theorem joined_mark (n : ℕ) (t : ℝ) : Joined (mk d (d 0, 0)) (mk d (d n, t)) := by
  induction n generalizing t with
  | zero => exact joined_line d _ _ _
  | succ n ih =>
    have h := ih n
    rw [pinch] at h
    exact h.trans (joined_line d _ _ _)

/-- Enumerating the whole base gives a path-connected quotient. -/
theorem pathPreconnectedSpace (hd : Surjective d) : PathPreconnectedSpace (Space d) := by
  have aux (y : Space d) : Joined (mk d (d 0, 0)) y := by
    obtain ⟨⟨x, t⟩, rfl⟩ := surjective_mk d y
    obtain ⟨n, rfl⟩ := hd x
    exact joined_mark d n t
  exact ⟨fun x y ↦ (aux x).symm.trans (aux y)⟩

private theorem clopen_avoiding [TotallySeparatedSpace X] {x : X}
    {F : Set X} (hF : F.Finite) (hx : x ∉ F) :
    ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ ∀ y ∈ F, y ∉ U := by
  induction F, hF using Set.Finite.induction_on with
  | empty => exact ⟨univ, isClopen_univ, mem_univ _, fun _ h ↦ h.elim⟩
  | @insert a F _ _ ih =>
    obtain ⟨U, hU, hxU, hFU⟩ := ih fun h ↦ hx (.inr h)
    obtain ⟨V, hV, hxV, haV⟩ := exists_isClopen_of_totally_separated
      (show x ≠ a from fun e ↦ hx (.inl e))
    refine ⟨U ∩ V, hU.inter hV, ⟨hxU, hxV⟩, ?_⟩
    rintro y (rfl | hy) h
    · exact haV h.2
    · exact hFU y hy h.1

/-- A path in the pinched cylinder over a totally separated space cannot leave a
vertical line whose foot is outside the sequence. -/
theorem eq_of_joined_unmarked [TotallySeparatedSpace X] {x y : X} {s t : ℝ}
    (hx : x ∉ range d) (h : Joined (mk d (x, s)) (mk d (y, t))) : x = y := by
  by_contra hxy
  obtain ⟨p⟩ := h
  obtain ⟨B, hB⟩ := (isCompact_range ((continuous_height d).comp p.continuous)).bddAbove
  obtain ⟨N, hN⟩ := exists_nat_gt B
  obtain ⟨U, hU, hxU, hFU⟩ := clopen_avoiding
    (((finite_Iic N).image d).insert y) (x := x) (by
      rintro (he | ⟨n, _, he⟩)
      · exact hxy he
      · exact hx ⟨n, he⟩)
  let A (V : Set X) := mk d '' (V ×ˢ (univ : Set ℝ))
  have hc (V : Set X) (hV : IsClosed V) : IsClosed (A V) :=
    isClosedMap_mk d _ (hV.prod isClosed_univ)
  have hs : range p ⊆ A U ∪ A Uᶜ := by
    intro z _
    obtain ⟨w, rfl⟩ := surjective_mk d z
    by_cases hw : w.1 ∈ U
    · exact .inl (mem_image_of_mem _ ⟨hw, mem_univ _⟩)
    · exact .inr (mem_image_of_mem _ ⟨hw, mem_univ _⟩)
  obtain ⟨_, ⟨u, rfl⟩, ⟨a, ha, ea⟩, ⟨b, hb, eb⟩⟩ :=
    isPreconnected_closed_iff.mp (isPreconnected_range p.continuous)
      _ _ (hc _ hU.isClosed) (hc _ hU.compl.isClosed) hs
      ⟨_, p.source_mem_range, mem_image_of_mem _ ⟨hxU, mem_univ _⟩⟩
      ⟨_, p.target_mem_range, mem_image_of_mem _ ⟨hFU y (.inl rfl), mem_univ _⟩⟩
  rcases (mk_eq_mk d).mp (ea.trans eb.symm) with rfl | ⟨n, hn, _⟩
  · exact hb.1 ha.1
  have hlt : n < N := by
    apply (Nat.cast_lt (α := ℝ)).mp
    rw [← snd_eq d hn, ← height_mk d a, ea]
    exact lt_of_le_of_lt (hB (mem_range_self u)) hN
  rcases hn with rfl | hn
  · exact hFU (d n) (.inr ⟨n, hlt.le, rfl⟩) ha.1
  rw [mem_singleton_iff] at hn
  subst a
  exact hFU (d (n + 1)) (.inr ⟨n + 1, hlt, rfl⟩) ha.1

/-- Over a totally separated space the marked lines form one path component,
and each unmarked line forms another. -/
theorem joined_iff [TotallySeparatedSpace X] (x y : X) (s t : ℝ) :
    Joined (mk d (x, s)) (mk d (y, t)) ↔ x = y ∨ x ∈ range d ∧ y ∈ range d := by
  constructor
  · intro h
    by_cases he : x = y
    · exact .inl he
    exact .inr ⟨Classical.byContradiction fun hx ↦ he (eq_of_joined_unmarked d hx h),
      Classical.byContradiction fun hy ↦ he (eq_of_joined_unmarked d hy h.symm).symm⟩
  rintro (rfl | ⟨⟨m, rfl⟩, ⟨n, rfl⟩⟩)
  · exact joined_line d _ _ _
  exact (joined_mark d m s).symm.trans (joined_mark d n t)

/-- Over a totally separated space path connectedness requires an enumeration. -/
theorem pathPreconnectedSpace_iff [TotallySeparatedSpace X] :
    PathPreconnectedSpace (Space d) ↔ Surjective d := by
  refine ⟨fun _ x ↦ ?_, pathPreconnectedSpace d⟩
  rcases (joined_iff d (d 0) x 0 0).mp (PathPreconnectedSpace.joined _ _) with e | h
  · exact ⟨0, e⟩
  exact h.2

/-- Uncountably many lines over a totally separated space preclude path connectedness. -/
theorem not_pathPreconnectedSpace [TotallySeparatedSpace X] [Uncountable X] :
    ¬PathPreconnectedSpace (Space d) := by
  intro h
  exact not_countable_univ (((pathPreconnectedSpace_iff d).mp h).range_eq ▸ countable_range d)

/-- If the sequence is dense, the union of the marked vertical lines is dense. -/
theorem dense_marked (hd : DenseRange d) :
    Dense (⋃ n, range (fun t : ℝ ↦ mk d (d n, t))) := by
  have h : Dense (range d ×ˢ (univ : Set ℝ)) := hd.prod dense_univ
  refine ((surjective_mk d).denseRange.dense_image (continuous_mk d) h).mono ?_
  rintro _ ⟨⟨x, t⟩, ⟨⟨n, rfl⟩, _⟩, rfl⟩
  exact mem_iUnion.mpr ⟨n, t, rfl⟩

/-- Consecutive marked lines meet, giving connectedness for a dense sequence. -/
theorem preconnectedSpace (hd : DenseRange d) : PreconnectedSpace (Space d) := by
  rw [preconnectedSpace_iff_univ, ← (dense_marked d hd).closure_eq]
  apply IsPreconnected.closure
  refine IsPreconnected.iUnion_of_chain
    (fun n ↦ isPreconnected_range (continuous_line d (d n))) ?_
  exact fun n ↦ ⟨_, ⟨(n : ℝ), rfl⟩, (n : ℝ), (pinch d n).symm⟩

/-- Quotients preserve local path connectedness. -/
theorem locallyPathConnectedSpace [LocallyPathConnectedSpace X] :
    LocallyPathConnectedSpace (Space d) := by
  have : LocallyPathConnectedSpace ℝ :=
    locallyPathConnectedSpace_of_orderTopology_of_pathPreconnectedSpace
  exact (isQuotientMap_mk d).locallyPathConnectedSpace

/-- Local connectedness passes to the quotient. -/
theorem locallyConnectedSpace [LocallyConnectedSpace X] :
    LocallyConnectedSpace (Space d) := by
  have : LocallyConnectedSpace ℝ := locallyConnectedSpace_of_orderTopology_of_preconnectedSpace
  exact (isQuotientMap_mk d).isCoinducing.locallyConnectedSpace

omit [TopologicalSpace X] in
private theorem injOn_negative :
    InjOn (mk d) {p | p.2 < 0} := by
  intro p hp q _ he
  rcases (mk_eq_mk d).mp he with h | ⟨n, hn, _⟩
  · exact h
  exact ((not_lt.mpr (Nat.cast_nonneg n)) ((snd_eq d hn) ▸ (show p.2 < 0 from hp))).elim

/-- The entire strip of levels at most −1 is a closed subspace of the quotient. -/
theorem isClosedEmbedding_strip [T1Space X] :
    IsClosedEmbedding (fun p : X × Iic (-1 : ℝ) ↦ mk d (p.1, p.2)) := by
  let i : X × Iic (-1 : ℝ) → X × ℝ := Prod.map id Subtype.val
  have hi : IsClosedEmbedding i :=
    IsClosedEmbedding.id.prodMap isClosed_Iic.isClosedEmbedding_subtypeVal
  have hs (p : X × Iic (-1 : ℝ)) : (i p).2 < 0 :=
    lt_of_le_of_lt p.2.property neg_one_lt_zero
  exact .of_continuous_injective_isClosedMap ((continuous_mk d).comp hi.continuous)
    (fun p q h ↦ hi.injective (injOn_negative d (hs p) (hs q) h))
    ((isClosedMap_mk d).comp hi.isClosedMap)

/-- A closed strip forces countable paracompactness of the original space when
the pinched cylinder is normal. -/
theorem countablyParacompactSpace_of_normalSpace [T1Space X] [NormalSpace (Space d)] :
    CountablyParacompactSpace X := by
  have : NormalSpace (X × Iic (-1 : ℝ)) := (isClosedEmbedding_strip d).normalSpace
  obtain ⟨u, _, hu, hlim⟩ :=
    exists_seq_strictMono_tendsto (⟨-1, le_rfl⟩ : Iic (-1 : ℝ))
  exact countablyParacompactSpace_of_normalSpace_prod_of_tendsto (fun n ↦ (hu n).ne) hlim

/-- The cylinder over a normal countably paracompact T₁ space stays normal after pinching. -/
theorem normalSpace [T1Space X] [NormalSpace X] [CountablyParacompactSpace X] :
    NormalSpace (Space d) := by
  have : NormalSpace (X × ℝ) := normalSpace_prod_real_of_countablyParacompactSpace
  exact normalSpace_of_closed_continuous_surjective (continuous_mk d) (isClosedMap_mk d)
    (surjective_mk d)

/-- Normality of the pinched cylinder detects both normality and countable
paracompactness of a T₁ base. -/
theorem normalSpace_iff [T1Space X] :
    NormalSpace (Space d) ↔ NormalSpace X ∧ CountablyParacompactSpace X := by
  constructor
  · intro h
    exact ⟨(isClosedEmbedding_base d).normalSpace, countablyParacompactSpace_of_normalSpace d⟩
  rintro ⟨_, _⟩
  exact normalSpace d

/-- A normal countably paracompact T₁ base gives a countably paracompact quotient. -/
theorem countablyParacompactSpace [T1Space X] [NormalSpace X] [CountablyParacompactSpace X] :
    CountablyParacompactSpace (Space d) := by
  have : NormalSpace (X × ℝ) := normalSpace_prod_real_of_countablyParacompactSpace
  have : CountablyParacompactSpace (X × ℝ) := ProductCovering.countablyParacompactSpace_prod
  have : NormalSpace ((X × ℝ) × unitInterval) :=
    countablyParacompactSpace_iff_normalSpace_prod_unitInterval.mp inferInstance
  have hp := (isProperMap_mk d).prodMap (isProperMap_id (X := unitInterval))
  have : NormalSpace (Space d × unitInterval) :=
    normalSpace_of_closed_continuous_surjective hp.continuous hp.isClosedMap (by
      rintro ⟨y, t⟩
      obtain ⟨p, rfl⟩ := surjective_mk d y
      exact ⟨(p, t), rfl⟩)
  exact countablyParacompactSpace_of_normalSpace_prod_unitInterval

/-- No pairs are identified below height zero. -/
theorem isOpenEmbedding_negative :
    IsOpenEmbedding (fun p : X × Iio (0 : ℝ) ↦ mk d (p.1, p.2)) := by
  let i : X × Iio (0 : ℝ) → X × ℝ := Prod.map id Subtype.val
  have hi : IsOpenEmbedding i := IsOpenEmbedding.id.prodMap isOpen_Iio.isOpenEmbedding_subtypeVal
  refine .of_continuous_injective_isOpenMap ((continuous_mk d).comp hi.continuous) ?_ ?_
  · intro p q h
    exact hi.injective (injOn_negative d (show (i p).2 < 0 from p.2.property)
      (show (i q).2 < 0 from q.2.property) h)
  intro U hU
  apply (isQuotientMap_mk d).isOpen_preimage.mp
  change IsOpen (mk d ⁻¹' ((mk d ∘ i) '' U))
  rw [Set.image_comp]
  have he : mk d ⁻¹' (mk d '' (i '' U)) = i '' U := by
    refine Subset.antisymm ?_ (subset_preimage_image _ _)
    rintro p ⟨_, ⟨q, hq, rfl⟩, e⟩
    have hp : p.2 < 0 := by
      rw [← height_mk d p, ← e]
      exact q.2.property
    exact ⟨q, hq, injOn_negative d (show (i q).2 < 0 from q.2.property) hp e⟩
  rw [he]
  exact hi.isOpenMap U hU

/-- The open part below zero projects openly onto the base. -/
theorem not_locallyConnectedSpace (h : ¬LocallyConnectedSpace X) :
    ¬LocallyConnectedSpace (Space d) := by
  intro he
  have : LocallyConnectedSpace (X × Iio (0 : ℝ)) :=
    (isOpenEmbedding_negative d).locallyConnectedSpace
  exact h (isQuotientMap_fst (Y := Iio (0 : ℝ))).isCoinducing.locallyConnectedSpace

/-- The negative part and Katětov's theorem obstruct complete normality. -/
theorem not_completelyNormalSpace (h : ¬PerfectlyNormalSpace X) :
    ¬CompletelyNormalSpace (Space d) := by
  intro he
  have : CompletelyNormalSpace (X × Iio (0 : ℝ)) :=
    (isOpenEmbedding_negative d).isInducing.completelyNormalSpace
  obtain ⟨u, _, hu, hlim⟩ :=
    exists_seq_strictMono_tendsto (⟨-1, neg_one_lt_zero⟩ : Iio (0 : ℝ))
  exact not_completelyNormalSpace_prod h hlim (fun n ↦ (hu n).ne) this

/-- Deleting countably many points leaves a whole vertical half-line when the
base is uncountable. -/
theorem not_hasCountableDispersionSet [Uncountable X] :
    ¬HasCountableDispersionSet (Space d) := by
  intro h
  obtain ⟨D, hD, ht⟩ := h.exists_set
  let i (p : X × Iio (0 : ℝ)) := mk d (p.1, p.2)
  have hc : (Prod.fst '' (i ⁻¹' D)).Countable :=
    (hD.preimage (isOpenEmbedding_negative d).injective).image _
  have hne : Prod.fst '' (i ⁻¹' D) ≠ univ := by
    intro he
    rw [he] at hc
    exact not_countable_univ hc
  obtain ⟨x, hx⟩ := Set.nonempty_compl.mpr hne
  let f (t : ℝ) := mk d (x, t)
  have hsub : f '' Iio 0 ⊆ Dᶜ := by
    rintro _ ⟨t, h, rfl⟩ hD'
    exact hx ⟨(x, ⟨t, h⟩), hD', rfl⟩
  have hs := ht _ hsub (isPreconnected_Iio.image f (continuous_line d x).continuousOn)
  obtain ⟨t, ht⟩ := exists_lt (-1 : ℝ)
  have he := hs (mem_image_of_mem f (ht.trans neg_one_lt_zero : t ∈ Iio 0))
    (mem_image_of_mem f (neg_one_lt_zero : (-1 : ℝ) ∈ Iio 0))
  exact ht.ne (congrArg (height d) he)

/-- For a countable totally disconnected T₁ base, the union of all rational
levels is a countable dispersion set. -/
theorem hasCountableDispersionSet [T1Space X] [Countable X] [TotallyDisconnectedSpace X] :
    HasCountableDispersionSet (Space d) := by
  let D := range (fun p : X × ℚ ↦ mk d (p.1, p.2))
  refine ⟨D, countable_range _, ?_⟩
  intro S hS h
  have hq (a : Space d) (ha : a ∈ S) (r : ℚ) : height d a ≠ r := by
    obtain ⟨⟨x, t⟩, rfl⟩ := surjective_mk d a
    intro he
    change t = (r : ℝ) at he
    subst t
    exact hS ha ⟨(x, r), rfl⟩
  have hle (a b : Space d) (ha : a ∈ S) (hb : b ∈ S) : height d a ≤ height d b := by
    by_contra! hlt
    obtain ⟨r, hr, hr'⟩ := exists_rat_btwn hlt
    obtain ⟨c, hc, he⟩ := h.intermediate_value hb ha (continuous_height d).continuousOn
      (show (r : ℝ) ∈ Icc _ _ from ⟨hr.le, hr'.le⟩)
    exact hq c hc r he
  intro a ha b hb
  have hn (n : ℕ) : height d a ≠ n := by
    simpa only [Rat.cast_natCast] using hq a ha (n : ℚ)
  have ht := (isClosedEmbedding_level d hn).isEmbedding.isTotallyDisconnected_range.mpr
    (inferInstance : TotallyDisconnectedSpace X)
  refine ht S ?_ h ha hb
  intro c hc
  obtain ⟨⟨x, t⟩, rfl⟩ := surjective_mk d c
  have he : height d a = t := le_antisymm (hle _ _ ha hc) (hle _ _ hc ha)
  exact ⟨x, by rw [he]⟩

/-- No pinched cylinder is totally path disconnected. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace (Space d) := by
  intro h
  have he := h.eq_of_joined _ _ (joined_line d (d 0) 0 1)
  exact zero_ne_one (congrArg (height d) he)

end TopologyByExample.PinchedCylinder
