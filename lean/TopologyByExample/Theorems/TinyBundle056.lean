/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DendriteArcAttachments
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle043
public import TopologyByExample.Theorems.TinyBundle053

/-!
# `TopologyByExample.Theorems.TinyBundle056`

Antichain bundle of 6 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ArcAttachmentMaps
section _Consolidated_001

/-!
# Extending maps over an actual attached interval

A map on the old space and a path starting at its attachment point glue to
an actual continuous map on the attachment. If the old map and new arc are
injective and meet only at their common endpoint, the extension is injective.
The formulas retain both pieces exactly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.DendriteTheory.ArcAttachment

variable {X Y : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X]
variable [TopologicalSpace Y] (p : X) (f : C(X, Y)) (g : C(I, Y))

/-- The piecewise extension before bundling its continuity. -/
def extensionFun (z : Space p) : Y :=
  if height p z = 0 then f (projection p z) else g (height p z)

omit [T2Space X] [CompactSpace X] in
/-- The piecewise extension retains the old map. -/
theorem extensionFun_base (x : X) : extensionFun p f g (base p x) = f x := by
  simp [extensionFun, height, base, projection]

omit [T2Space X] [CompactSpace X] in
/-- The piecewise extension retains the new path when its endpoint agrees. -/
theorem extensionFun_arm (he : g 0 = f p) (t : I) : extensionFun p f g (arm p t) = g t := by
  by_cases ht : t = 0
  · subst t
    simpa only [arm_zero, extensionFun_base] using he.symm
  · simp [extensionFun, height, arm, ht]

/-- Agreement at the attachment point makes the extension continuous. -/
theorem continuous_extensionFun (he : g 0 = f p) : Continuous (extensionFun p f g) := by
  have hbase : ContinuousOn (extensionFun p f g) (range (base p)) := by
    apply ((f.continuous.comp (projection p).continuous).continuousOn).congr
    rintro z ⟨x, rfl⟩
    exact extensionFun_base p f g x
  have harm : ContinuousOn (extensionFun p f g) (range (arm p)) := by
    apply ((g.continuous.comp (height p).continuous).continuousOn).congr
    rintro z ⟨t, rfl⟩
    exact extensionFun_arm p f g he t
  apply continuousOn_univ.mp
  rw [← range_base_union_range_arm p]
  exact hbase.union_of_isClosed harm (isClosedEmbedding_base p).isClosed_range
    (isClosedEmbedding_arm p).isClosed_range

/-- The actual continuous extension across the new interval. -/
def extend (he : g 0 = f p) : C(Space p, Y) :=
  ⟨extensionFun p f g, continuous_extensionFun p f g he⟩

/-- The continuous extension agrees exactly with the old map. -/
theorem extend_base (he : g 0 = f p) (x : X) : extend p f g he (base p x) = f x :=
  extensionFun_base p f g x

/-- The continuous extension agrees exactly with the new path. -/
theorem extend_arm (he : g 0 = f p) (t : I) : extend p f g he (arm p t) = g t :=
  extensionFun_arm p f g he t

/-- The range of the extension is exactly the union of its two prescribed ranges. -/
theorem range_extend (he : g 0 = f p) : range (extend p f g he) = range f ∪ range g := by
  ext y
  constructor
  · rintro ⟨z, rfl⟩
    have hz : z ∈ range (base p) ∪ range (arm p) := range_base_union_range_arm p ▸ mem_univ z
    rcases hz with ⟨x, rfl⟩ | ⟨t, rfl⟩
    · rw [extend_base]
      exact Or.inl (mem_range_self x)
    · rw [extend_arm]
      exact Or.inr (mem_range_self t)
  · rintro (⟨x, rfl⟩ | ⟨t, rfl⟩)
    · exact ⟨base p x, extend_base p f g he x⟩
    · exact ⟨arm p t, extend_arm p f g he t⟩

/-- Gluing an injective old map to a disjoint new arc gives an injective extension. -/
theorem injective_extend (he : g 0 = f p) (hf : Function.Injective f)
    (hg : Function.Injective g) (hinter : range f ∩ range g ⊆ {f p}) :
    Function.Injective (extend p f g he) := by
  have hcross (x : X) (t : I) (hxt : f x = g t) : base p x = arm p t := by
    have hxf : f x = f p := mem_singleton_iff.mp (hinter
      ⟨mem_range_self x, t, hxt.symm⟩)
    have hx : x = p := hf hxf
    have ht : t = 0 := hg (hxt.symm.trans (hxf.trans he.symm))
    rw [hx, ht, arm_zero]
  intro z w hzw
  have hz : z ∈ range (base p) ∪ range (arm p) := range_base_union_range_arm p ▸ mem_univ z
  have hw : w ∈ range (base p) ∪ range (arm p) := range_base_union_range_arm p ▸ mem_univ w
  rcases hz with ⟨x, rfl⟩ | ⟨t, rfl⟩
  · rcases hw with ⟨y, rfl⟩ | ⟨u, rfl⟩
    · rw [extend_base, extend_base] at hzw
      exact congrArg (base p) (hf hzw)
    · rw [extend_base, extend_arm] at hzw
      exact hcross x u hzw
  · rcases hw with ⟨y, rfl⟩ | ⟨u, rfl⟩
    · rw [extend_arm, extend_base] at hzw
      exact (hcross y t hzw.symm).symm
    · rw [extend_arm, extend_arm] at hzw
      exact congrArg (arm p) (hg hzw)

end TopologyByExample.DendriteTheory.ArcAttachment
end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ArcAttachmentPorts
section _Consolidated_002

/-!
# Retained countable ports on successive arc attachments

The compact linear cover of the old space extends by adding the new interval.
Its rational-coordinate points are enumerated by retaining the old ports at
even indices and placing the rational points of the new interval at odd
indices. The resulting ports meet every nondegenerate subcontinuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.DendriteTheory

/-- The rational points of the closed unit interval. -/
def rationalIntervalSet : Set I := (Subtype.val : I → ℝ) ⁻¹' range (fun q : ℚ ↦ (q : ℝ))

/-- Rational interval points form a countable set. -/
theorem countable_rationalIntervalSet : rationalIntervalSet.Countable :=
  (countable_range (fun q : ℚ ↦ (q : ℝ))).preimage Subtype.val_injective

/-- Zero is a rational interval point. -/
theorem zero_mem_rationalIntervalSet : (0 : I) ∈ rationalIntervalSet := ⟨0, by simp⟩

/-- A sequence enumerating precisely all rational interval points. -/
def rationalIntervalPort : ℕ → I :=
  (countable_rationalIntervalSet.exists_eq_range ⟨0, zero_mem_rationalIntervalSet⟩).choose

/-- The rational port sequence has the specified range. -/
theorem range_rationalIntervalPort : range rationalIntervalPort = rationalIntervalSet :=
  (countable_rationalIntervalSet.exists_eq_range ⟨0, zero_mem_rationalIntervalSet⟩).choose_spec.symm

namespace ArcAttachment

variable {X : Type*} [MetricSpace X] [CompactSpace X]
variable (D : CountableLinearCover X) (p : X)

/-- The horizontal lift of an old compact cover member. -/
def basePiece (n : ℕ) : Set (Space p) := {z | height p z = 0 ∧ projection p z ∈ D.piece n}

omit [CompactSpace X] in
/-- Each horizontal cover member is closed. -/
theorem isClosed_basePiece (n : ℕ) : IsClosed (basePiece D p n) :=
  (isClosed_eq (height p).continuous continuous_const).inter
    ((D.compact n).isClosed.preimage (projection p).continuous)

/-- The old coordinate is continuous on the lifted piece. -/
def baseCoordinate (n : ℕ) : C(basePiece D p n, ℝ) :=
  (D.coordinate n).comp
    ⟨fun z ↦ ⟨projection p z.val, z.property.2⟩,
      ((projection p).continuous.comp continuous_subtypeVal).subtype_mk _⟩

omit [CompactSpace X] in
/-- The lifted coordinate is injective. -/
theorem injective_baseCoordinate (n : ℕ) : Function.Injective (baseCoordinate D p n) := by
  intro z w he
  have hx := congrArg Subtype.val (D.injective n he)
  exact Subtype.ext (Subtype.ext (Prod.ext hx (z.property.1.trans w.property.1.symm)))

/-- An actual compact linear cover of the attached space. -/
def linearCover : CountableLinearCover (Space p) where
  piece
    | 0 => projection p ⁻¹' {p}
    | n + 1 => basePiece D p n
  compact
    | 0 => (isClosed_singleton.preimage (projection p).continuous).isCompact
    | n + 1 => (isClosed_basePiece D p n).isCompact
  covers z := by
    rcases z.property with ht | hx
    · obtain ⟨n, hn⟩ := D.covers z.val.1
      exact ⟨n + 1, ht, hn⟩
    · exact ⟨0, hx⟩
  coordinate
    | 0 => ⟨fun z ↦ (height p z.val : ℝ),
        continuous_subtypeVal.comp ((height p).continuous.comp continuous_subtypeVal)⟩
    | n + 1 => baseCoordinate D p n
  injective
    | 0 => by
      intro z w he
      exact Subtype.ext (Subtype.ext
        (Prod.ext (z.property.trans w.property.symm) (Subtype.ext he)))
    | n + 1 => injective_baseCoordinate D p n

/-- Retain the old ports and enumerate the new interval's rational points. -/
def nextPort (q : ℕ → X) (n : ℕ) : Space p :=
  if n % 2 = 0 then base p (q (n / 2)) else arm p (rationalIntervalPort (n / 2))

omit [CompactSpace X] in
/-- Even ports retain the old points exactly. -/
theorem nextPort_even (q : ℕ → X) (n : ℕ) : nextPort p q (2 * n) = base p (q n) := by
  have hm : 2 * n % 2 = 0 := by omega
  have hd : 2 * n / 2 = n := by omega
  simp only [nextPort, hm, hd, ↓reduceIte]

omit [CompactSpace X] in
/-- Odd ports enumerate the new interval's rational points. -/
theorem nextPort_odd (q : ℕ → X) (n : ℕ) :
    nextPort p q (2 * n + 1) = arm p (rationalIntervalPort n) := by
  have hm : (2 * n + 1) % 2 ≠ 0 := by omega
  have hd : (2 * n + 1) / 2 = n := by omega
  simp only [nextPort, hm, hd, ↓reduceIte]

/-- The new ports contain all rational-coordinate points of the new cover. -/
theorem rationalSet_subset_range_nextPort (q : ℕ → X)
    (hq : D.rationalSet ⊆ range q) : (linearCover D p).rationalSet ⊆ range (nextPort p q) := by
  intro z hz
  obtain ⟨n, y, hy, rfl⟩ := mem_iUnion.mp hz
  cases n with
  | zero =>
    have hrat : height p y.val ∈ rationalIntervalSet := hy
    obtain ⟨k, hk⟩ := range_rationalIntervalPort ▸ hrat
    refine ⟨2 * k + 1, ?_⟩
    rw [nextPort_odd, hk]
    exact Subtype.ext (Prod.ext y.property.symm rfl)
  | succ n =>
    have hrat : projection p y.val ∈ D.rationalSet := mem_iUnion.mpr
      ⟨n, ⟨projection p y.val, y.property.2⟩, hy, rfl⟩
    obtain ⟨k, hk⟩ := hq hrat
    refine ⟨2 * k, ?_⟩
    rw [nextPort_even, hk]
    exact Subtype.ext (Prod.ext rfl y.property.1.symm)

end ArcAttachment
end TopologyByExample.DendriteTheory
end
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SinglePointBoundaries
section _Consolidated_003

/-!
# Open branches with a single boundary point

An open set whose closure adds at most one excluded point becomes clopen
after that point is removed. Such sets persist under actual arc attachments:
the new interval belongs to the branch exactly when its attachment point does.
This gives a way to distinguish the branches retained in an inverse limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X]

/-- An open branch whose closure adds at most one excluded point. -/
structure PointBoundary (U : Set X) (c : X) : Prop where
  /-- The branch is open. -/
  isOpen : IsOpen U
  /-- The specified point does not belong to the branch. -/
  not_mem : c ∉ U
  /-- There are no other boundary points. -/
  closure_subset : closure U ⊆ insert c U

/-- A branch with a single boundary point is clopen in the punctured space. -/
theorem PointBoundary.isClopen_puncture {U : Set X} {c : X} (h : PointBoundary U c) :
    IsClopen ((Subtype.val : ({c}ᶜ : Set X) → X) ⁻¹' U) := by
  refine ⟨?_, h.isOpen.preimage continuous_subtypeVal⟩
  apply isClosed_of_closure_subset
  intro x hx
  have hc : x.val ∈ closure U :=
    (closure_minimal (preimage_mono subset_closure)
      (isClosed_closure.preimage continuous_subtypeVal)) hx
  rcases h.closure_subset hc with he | hm
  · exact False.elim (x.property (mem_singleton_iff.mpr he))
  · exact hm

/-- In a second-countable locally connected space, a puncture has countably many components. -/
theorem countable_puncture_components [T1Space X] [SecondCountableTopology X]
    [LocallyConnectedSpace X] (c : X) : Countable (ConnectedComponents ({c}ᶜ : Set X)) := by
  let : LocallyConnectedSpace ({c}ᶜ : Set X) :=
    isClosed_singleton.isOpen_compl.locallyConnectedSpace
  let : SeparableSpace (ConnectedComponents ({c}ᶜ : Set X)) :=
    ConnectedComponents.isQuotientMap_coe.separableSpace
  exact separableSpace_iff_countable.mp inferInstance

namespace ArcAttachment

variable [T2Space X] (p : X)

/-- The newly attached open arm has only the attachment point in its boundary. -/
theorem pointBoundary_newArm : PointBoundary {z : Space p | height p z ≠ 0} (base p p) := by
  refine ⟨(isClosed_singleton.preimage (height p).continuous).isOpen_compl, ?_, ?_⟩
  · simp [height, base]
  · intro z hz
    by_cases ht : height p z = 0
    · have hp : projection p z = p := by
        apply closure_minimal (t := projection p ⁻¹' {p}) ?_
          (isClosed_singleton.preimage (projection p).continuous) hz
        intro w hw
        exact w.property.resolve_left hw
      exact Or.inl (Subtype.ext (Prod.ext hp ht))
    · exact Or.inr ht

omit [T2Space X] in
/-- A one-point boundary is retained exactly under an actual arc attachment. -/
theorem PointBoundary.preimage_projection {U : Set X} {c : X} (h : PointBoundary U c) :
    PointBoundary (projection p ⁻¹' U) (base p c) := by
  refine ⟨h.isOpen.preimage (projection p).continuous, h.not_mem, ?_⟩
  intro z hz
  have hproj : projection p z ∈ closure U :=
    closure_minimal (preimage_mono subset_closure)
      (isClosed_closure.preimage (projection p).continuous) hz
  rcases h.closure_subset hproj with hc | hU
  · by_cases ht : height p z = 0
    · exact Or.inl (Subtype.ext (Prod.ext hc ht))
    · have hzP : projection p z = p := z.property.resolve_left ht
      have hcp : c = p := hc.symm.trans hzP
      let V : Set (Space p) := {w | height p w ≠ 0}
      have hVo : IsOpen V := (isClosed_singleton.preimage (height p).continuous).isOpen_compl
      obtain ⟨w, hwV, hwU⟩ := mem_closure_iff.mp hz V hVo ht
      have hwP : projection p w = p := w.property.resolve_left hwV
      change projection p w ∈ U at hwU
      rw [hwP, ← hcp] at hwU
      exact False.elim (h.not_mem hwU)
  · exact Or.inr hU

end ArcAttachment
end DendriteTheory

namespace SequentialInverseLimit

open DendriteTheory

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- A compatible tail of one-point boundaries gives a one-point boundary in the inverse limit. -/
theorem pointBoundary_limit (c : Limit f) (n : ℕ) (U : ∀ m, Set (X m))
    (hU : ∀ m, n ≤ m → PointBoundary (U m) (c.val m))
    (hbond : ∀ m, n ≤ m → U (m + 1) = f m ⁻¹' U m) :
    PointBoundary (projection f n ⁻¹' U n) c := by
  have hmem (m : ℕ) (hnm : n ≤ m) (z : Limit f) :
      projection f m z ∈ U m ↔ projection f n z ∈ U n := by
    induction m, hnm using Nat.le_induction with
    | base => rfl
    | succ m hnm ih =>
      rw [hbond m hnm]
      change f m (projection f (m + 1) z) ∈ U m ↔ _
      rw [bonding_projection]
      exact ih
  refine ⟨(hU n le_rfl).isOpen.preimage (projection f n).continuous,
    (hU n le_rfl).not_mem, ?_⟩
  intro z hz
  by_cases hzU : projection f n z ∈ U n
  · exact Or.inr hzU
  · apply Or.inl
    have heq (m : ℕ) (hnm : n ≤ m) : projection f m z = projection f m c := by
      have hsub : projection f n ⁻¹' U n ⊆ projection f m ⁻¹' closure (U m) :=
        fun w hw ↦ subset_closure ((hmem m hnm w).mpr hw)
      have hzcl := closure_minimal hsub
        (isClosed_closure.preimage (projection f m).continuous) hz
      rcases (hU m hnm).closure_subset hzcl with he | hu
      · exact he
      · exact False.elim (hzU ((hmem m hnm z).mp hu))
    apply Subtype.ext
    funext m
    rcases le_total n m with hnm | hmn
    · exact heq m hnm
    · exact projection_eq_of_le f hmn (heq n le_rfl)

end SequentialInverseLimit
end TopologyByExample
end
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.ChaberCountablyCompact
section _Consolidated_004

/-!
# Spaces with a `G_δ`-diagonal

A countably compact space with a `G_δ`-diagonal is compact (Chaber), so a Hausdorff space with a
`G_δ`-diagonal is strongly KC. A compactly generated space with a `G_δ`-diagonal is sequential.

The compactness theorem is first proved for an abstract sequence of "star" operations
(`compact_of_stars`), which is then instantiated by the neighbourhoods of the diagonal. The
sequentiality theorem uses, for a continuous map out of a compact Hausdorff space, a sequence of
Urysohn functions separating the diagonal from the complements of the pulled-back neighbourhoods.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.SatG

universe u

section Chaber

variable {X : Type u} [TopologicalSpace X]

/-- The abstract form of Chaber's theorem: if a countably compact space carries, for each `n`, an
operation `S n` assigning to each point an open "star" containing it, such that the stars are
symmetric, each point has a neighbourhood all of whose points lie in each other's stars, and the
stars of a point have only that point in common, then the space is compact. -/
theorem compact_of_stars [CountablyCompactSpace X] (S : ℕ → X → Set X)
    (hSo : ∀ n x, IsOpen (S n x)) (hSs : ∀ n x, x ∈ S n x)
    (hSsymm : ∀ n x y, y ∈ S n x → x ∈ S n y)
    (hSn : ∀ n z, ∃ U, IsOpen U ∧ z ∈ U ∧ ∀ x ∈ U, ∀ y ∈ U, y ∈ S n x)
    (hSe : ∀ x y, (∀ n, y ∈ S n x) → y = x) : CompactSpace X := by
  classical
  by_contra hnc
  -- an open cover with no finite subcover
  obtain ⟨𝒰, hUo, hUc, hUf⟩ : ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧ ⋃₀ 𝒰 = univ ∧
      ∀ F ⊆ 𝒰, F.Finite → ⋃₀ F ≠ univ := by
    by_contra! h
    refine hnc ⟨isCompact_of_finite_subcover fun {ι} U hU hcov => ?_⟩
    obtain ⟨F, hF𝒰, hFfin, hFcov⟩ := h (range U) (by rintro _ ⟨i, rfl⟩; exact hU i)
      (eq_univ_of_forall fun x => by
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ x))
        exact ⟨U i, mem_range_self i, hi⟩)
    have := hFfin.fintype
    choose g hg using fun A : F => hF𝒰 A.property
    refine ⟨Finset.univ.image g, fun x _ => ?_⟩
    obtain ⟨A, hA, hxA⟩ : x ∈ ⋃₀ F := hFcov ▸ mem_univ x
    exact mem_iUnion₂.2 ⟨g ⟨A, hA⟩, Finset.mem_image_of_mem _ (Finset.mem_univ _),
      (hg ⟨A, hA⟩) ▸ hxA⟩
  -- a maximal such family
  let P : Set (Set (Set X)) := {M | (∀ U ∈ M, IsOpen U) ∧ ∀ F ⊆ M, F.Finite → ⋃₀ F ≠ univ}
  obtain ⟨M, h𝒰M, hM⟩ := zorn_subset_nonempty P (fun c hcP hch hne => by
    refine ⟨⋃₀ c, ⟨fun U ⟨N, hN, hU⟩ => (hcP hN).1 U hU, fun F hFc hFfin hF => ?_⟩,
      fun s hs => subset_sUnion_of_mem hs⟩
    obtain ⟨N, hN, hFN⟩ := DirectedOn.exists_mem_subset_of_finite_of_subset_sUnion hne
      hch.directedOn hFfin hFc
    exact (hcP hN).2 F hFN hFfin hF) 𝒰 ⟨hUo, hUf⟩
  have hMo : ∀ U ∈ M, IsOpen U := hM.1.1
  have hMf : ∀ F ⊆ M, F.Finite → ⋃₀ F ≠ univ := hM.1.2
  have hMcov : ⋃₀ M = univ :=
    eq_univ_of_univ_subset (hUc ▸ sUnion_mono h𝒰M)
  have hmax : ∀ U, IsOpen U → U ∉ M → ∃ F ⊆ M, F.Finite ∧ U ∪ ⋃₀ F = univ := by
    intro U hUo' hUM
    by_contra! hn
    have hins : insert U M ∈ P := by
      refine ⟨?_, fun F hFM hFfin hF => ?_⟩
      · intro V hV
        rcases hV with rfl | hV
        · exact hUo'
        · exact hMo V hV
      · refine hn (F \ {U}) (fun V hV => ?_) (hFfin.subset sdiff_subset) ?_
        · rcases hFM hV.1 with h | h
          · exact (hV.2 h).elim
          · exact h
        · refine eq_univ_of_forall fun x => ?_
          obtain ⟨A, hA, hxA⟩ : x ∈ ⋃₀ F := hF ▸ mem_univ x
          by_cases hAU : A = U
          · exact Or.inl (hAU ▸ hxA)
          · exact Or.inr ⟨A, ⟨hA, hAU⟩, hxA⟩
    exact hUM (hM.2 hins (subset_insert _ _) (mem_insert _ _))
  have hnc' : ∀ T : Set (Set X), T ⊆ M → T.Countable → ⋃₀ T ≠ univ := by
    intro T hTM hTc hT
    have := hTc.to_subtype
    obtain ⟨t, ht⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).elim_finite_subcover
      (U := fun A : T => (A : Set X)) (fun A => hMo A (hTM A.property))
      (by rw [← sUnion_eq_iUnion, hT])
    refine hMf ((fun A : T => (A : Set X)) '' (t : Set T)) ?_ (t.finite_toSet.image _) ?_
    · rintro _ ⟨A, _, rfl⟩; exact hTM A.property
    · refine eq_univ_of_forall fun x => ?_
      obtain ⟨A, hA, hxA⟩ := mem_iUnion₂.1 (ht (mem_univ x))
      exact ⟨A, ⟨A, hA, rfl⟩, hxA⟩
  -- every point has a star in the family
  have ha : ∀ x, ∃ n, S n x ∈ M := by
    intro x
    by_contra! hx
    choose F hFM hFfin hFcov using fun n => hmax (S n x) (hSo n x) (hx n)
    obtain ⟨M0, hM0, hxM0⟩ : x ∈ ⋃₀ M := hMcov ▸ mem_univ x
    refine hnc' (insert M0 (⋃ n, F n)) (insert_subset hM0 (iUnion_subset hFM))
      ((countable_iUnion fun n => (hFfin n).countable).insert M0) (eq_univ_of_forall fun y => ?_)
    by_cases hy : y = x
    · exact ⟨M0, mem_insert _ _, hy ▸ hxM0⟩
    · obtain ⟨n, hn⟩ : ∃ n, y ∉ S n x := by
        by_contra! h
        exact hy (hSe x y h)
      have hyU : y ∈ S n x ∪ ⋃₀ F n := hFcov n ▸ mem_univ y
      rcases hyU with h | ⟨A, hA, hyA⟩
      · exact (hn h).elim
      · exact ⟨A, mem_insert_of_mem _ (mem_iUnion.2 ⟨n, hA⟩), hyA⟩
  -- the points with a given star in the family are covered by finitely many members
  have hb : ∀ n, ∃ F ⊆ M, F.Finite ∧ {x | S n x ∈ M} ⊆ ⋃₀ F := by
    intro n
    let Q : Set (Set X) := {s | s ⊆ {x | S n x ∈ M} ∧ ∀ x ∈ s, ∀ y ∈ s, x ≠ y → y ∉ S n x}
    obtain ⟨s, hs⟩ := zorn_subset Q fun c hcQ hch => by
      refine ⟨⋃₀ c, ⟨sUnion_subset fun t ht => (hcQ ht).1, ?_⟩,
        fun t ht => subset_sUnion_of_mem ht⟩
      rintro x ⟨t, ht, hx⟩ y ⟨t', ht', hy⟩ hne
      rcases hch.total ht ht' with h | h
      · exact (hcQ ht').2 x (h hx) y hy hne
      · exact (hcQ ht).2 x hx y (h hy) hne
    have hsfin : s.Finite := by
      by_contra hinf
      let f := (Set.not_finite.1 hinf |>.natEmbedding)
      let x : ℕ → X := fun k => (f k : X)
      have hxinj : Function.Injective x := Subtype.val_injective.comp f.injective
      obtain ⟨z, -, hz⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt x
        (Eventually.of_forall fun _ => mem_univ _)
      obtain ⟨U, hUo', hzU, hU⟩ := hSn n z
      have hfreq := mapClusterPt_iff_frequently.1 hz U (hUo'.mem_nhds hzU)
      obtain ⟨i, hi⟩ := hfreq.exists
      obtain ⟨k, hik, hk⟩ := (frequently_atTop.1 hfreq) (i + 1)
      have hne : x i ≠ x k := fun h => by have := hxinj h; omega
      exact hs.1.2 (x i) (f i).property (x k) (f k).property hne (hU _ hi _ hk)
    refine ⟨(fun y => S n y) '' s, ?_, hsfin.image _, ?_⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact hs.1.1 hy
    · intro y hy
      by_cases hys : y ∈ s
      · exact ⟨S n y, ⟨y, hys, rfl⟩, hSs n y⟩
      · have hnot : insert y s ∉ Q := fun hq => hys (hs.2 hq (subset_insert _ _) (mem_insert _ _))
        replace hnot : ¬ (insert y s ⊆ {x | S n x ∈ M} ∧
            ∀ x ∈ insert y s, ∀ x' ∈ insert y s, x ≠ x' → x' ∉ S n x) := hnot
        rw [not_and_or] at hnot
        rcases hnot with h | h
        · exact absurd (insert_subset hy hs.1.1) h
        · push Not at h
          obtain ⟨a, ha', b, hb', hne, hba⟩ := h
          rcases ha' with rfl | ha'
          · rcases hb' with rfl | hb'
            · exact (hne rfl).elim
            · exact ⟨S n b, ⟨b, hb', rfl⟩, hSsymm n _ _ hba⟩
          · rcases hb' with rfl | hb'
            · exact ⟨S n a, ⟨a, ha', rfl⟩, hba⟩
            · exact absurd hba (hs.1.2 a ha' b hb' hne)
  choose F hFM hFfin hFcov using hb
  refine hnc' (⋃ n, F n) (iUnion_subset hFM) (countable_iUnion fun n => (hFfin n).countable)
    (eq_univ_of_forall fun x => ?_)
  obtain ⟨n, hn⟩ := ha x
  obtain ⟨A, hA, hxA⟩ := hFcov n hn
  exact ⟨A, mem_iUnion.2 ⟨n, hA⟩, hxA⟩

/-- Around each point, a box on which the open neighbourhood `W` of the diagonal holds. -/
theorem exists_box {W : Set (X × X)} (hW : IsOpen W) (hΔ : diagonal X ⊆ W) (z : X) :
    ∃ U, IsOpen U ∧ z ∈ U ∧ U ×ˢ U ⊆ W := by
  obtain ⟨u, v, hu, hv, hzu, hzv, huv⟩ := isOpen_prod_iff.1 hW z z (hΔ rfl)
  exact ⟨u ∩ v, hu.inter hv, ⟨hzu, hzv⟩, fun p hp => huv ⟨hp.1.1, hp.2.2⟩⟩

/-- **Chaber's theorem.** A countably compact space with a `G_δ`-diagonal is compact. -/
theorem compact_of_countablyCompact_gdelta_diagonal [CountablyCompactSpace X]
    (h : IsGδ (diagonal X)) : CompactSpace X := by
  obtain ⟨W, hWo, hW⟩ := isGδ_iff_eq_iInter_nat.1 h
  have hΔ : ∀ n, diagonal X ⊆ W n := fun n => hW ▸ iInter_subset _ n
  let S : ℕ → X → Set X := fun n x => ⋃₀ {U | IsOpen U ∧ U ×ˢ U ⊆ W n ∧ x ∈ U}
  refine compact_of_stars S (fun n x => isOpen_sUnion fun U hU => hU.1) (fun n x => ?_)
    (fun n x y hy => ?_) (fun n z => ?_) (fun x y hxy => ?_)
  · obtain ⟨U, hU, hxU, hUW⟩ := exists_box (hWo n) (hΔ n) x
    exact ⟨U, ⟨hU, hUW, hxU⟩, hxU⟩
  · obtain ⟨U, ⟨hU, hUW, hxU⟩, hyU⟩ := hy
    exact ⟨U, ⟨hU, hUW, hyU⟩, hxU⟩
  · obtain ⟨U, hU, hzU, hUW⟩ := exists_box (hWo n) (hΔ n) z
    exact ⟨U, hU, hzU, fun x hx y hy => ⟨U, ⟨hU, hUW, hx⟩, hy⟩⟩
  · have hmem : (x, y) ∈ ⋂ n, W n := by
      refine mem_iInter.2 fun n => ?_
      obtain ⟨U, ⟨-, hUW, hxU⟩, hyU⟩ := hxy n
      exact hUW ⟨hxU, hyU⟩
    exact (hW ▸ hmem : (x, y) ∈ diagonal X).symm

/-- A Hausdorff space with a `G_δ`-diagonal is strongly KC: each countably compact subset is
closed. -/
theorem stronglyKC_of_gdelta_diagonal [T2Space X] (h : IsGδ (diagonal X)) : StronglyKCSpace X := by
  refine ⟨fun A hA => ?_⟩
  have : CountablyCompactSpace A := isCountablyCompact_iff_countablyCompactSpace.1 hA
  have hΔ : IsGδ (diagonal A) := by
    have : diagonal A = Prod.map (Subtype.val : A → X) Subtype.val ⁻¹' diagonal X := by
      ext p
      simp [Subtype.ext_iff]
    rw [this]
    exact h.preimage (continuous_subtypeVal.prodMap continuous_subtypeVal)
  have := compact_of_countablyCompact_gdelta_diagonal hΔ
  exact (isCompact_iff_compactSpace.2 this).isClosed

end Chaber

section CompactlyGenerated

variable {X : Type u} [TopologicalSpace X]

/-- If a space has a `G_δ`-diagonal, a sequentially closed set pulls back to a closed set along
every continuous map from a compact Hausdorff space. -/
theorem isClosed_preimage_of_isSeqClosed {K : Type u} [TopologicalSpace K] [CompactSpace K]
    [T2Space K] {f : K → X} (hf : Continuous f) (hΔ : IsGδ (diagonal X)) {A : Set X}
    (hA : IsSeqClosed A) : IsClosed (f ⁻¹' A) := by
  obtain ⟨O, hOo, hO⟩ := isGδ_iff_eq_iInter_nat.1 hΔ
  -- Urysohn functions on `K × K`
  have hex : ∀ n, ∃ e : C(K × K, ℝ), EqOn e 0 (diagonal K) ∧
      EqOn e 1 ((Prod.map f f ⁻¹' O n)ᶜ) ∧ ∀ x, e x ∈ Icc (0 : ℝ) 1 := by
    intro n
    refine exists_continuous_zero_one_of_isClosed isClosed_diagonal
      ((hOo n).preimage (hf.prodMap hf)).isClosed_compl ?_
    rw [Set.disjoint_left]
    rintro ⟨a, b⟩ (hab : a = b) hnot
    subst hab
    exact hnot (by
      have : (f a, f a) ∈ diagonal X := rfl
      rw [hO] at this
      exact mem_iInter.1 this n)
  choose e he0 he1 heI using hex
  -- `e n (a, b) = 0` forces `(f a, f b) ∈ O n`
  have hzero : ∀ n a b, e n (a, b) = 0 → (f a, f b) ∈ O n := by
    intro n a b hab
    by_contra hnot
    have h1 : e n (a, b) = 1 := by
      simpa using he1 n (show (a, b) ∈ (Prod.map f f ⁻¹' O n)ᶜ from hnot)
    rw [h1] at hab
    exact one_ne_zero hab
  refine isClosed_of_closure_subset fun t ht => ?_
  -- a sequence in the set approaching `t` for every `e n`
  have hnb : ∀ k : ℕ, ∃ b, f b ∈ A ∧ ∀ n ≤ k, e n (b, t) < 1 / ((k : ℝ) + 1) := by
    intro k
    have hopen : IsOpen {x : K | ∀ n ≤ k, e n (x, t) < 1 / ((k : ℝ) + 1)} := by
      have : {x : K | ∀ n ≤ k, e n (x, t) < 1 / ((k : ℝ) + 1)} =
          ⋂ n ∈ Finset.range (k + 1), {x | e n (x, t) < 1 / ((k : ℝ) + 1)} := by
        ext x; simp
      rw [this]
      exact isOpen_biInter_finset fun n _ =>
        isOpen_lt ((e n).continuous.comp (continuous_id.prodMk continuous_const)) continuous_const
    have htmem : t ∈ {x : K | ∀ n ≤ k, e n (x, t) < 1 / ((k : ℝ) + 1)} := by
      intro n _
      have : e n (t, t) = 0 := he0 n (show (t, t) ∈ diagonal K from rfl)
      rw [this]; positivity
    obtain ⟨b, hb, hbA⟩ := mem_closure_iff.1 ht _ hopen htmem
    exact ⟨b, hbA, hb⟩
  choose b hbA hbe using hnb
  have hlim : Tendsto (fun k => f (b k)) atTop (𝓝 (f t)) := by
    rw [tendsto_nhds]
    intro U hU hfU
    by_contra hev
    have hfreq : ∃ᶠ k in atTop, b k ∈ (f ⁻¹' U)ᶜ := by
      refine (not_eventually.1 hev).mono fun k hk => ?_
      exact hk
    have hC : IsCompact (f ⁻¹' U)ᶜ := (hU.preimage hf).isClosed_compl.isCompact
    have hne : NeBot (atTop ⊓ 𝓟 {k | b k ∈ (f ⁻¹' U)ᶜ}) := by
      rw [inf_principal_neBot_iff]
      intro V hV
      obtain ⟨k, hkV, hk⟩ := frequently_iff.1 hfreq hV
      exact ⟨k, hkV, hk⟩
    obtain ⟨c, hcC, hc⟩ := hC.exists_mapClusterPt (f := atTop ⊓ 𝓟 {k | b k ∈ (f ⁻¹' U)ᶜ})
      (u := b) (by
        rw [le_principal_iff]
        exact mem_inf_of_right (mem_principal.2 fun k hk => hk))
    have hcz : ∀ n, e n (c, t) = 0 := by
      intro n
      by_contra hn
      have hpos : 0 < e n (c, t) := lt_of_le_of_ne (heI n _).1 (Ne.symm hn)
      have hopen : {x : K | e n (c, t) / 2 < e n (x, t)} ∈ 𝓝 c := by
        refine (isOpen_lt continuous_const
          ((e n).continuous.comp (continuous_id.prodMk continuous_const))).mem_nhds ?_
        change e n (c, t) / 2 < e n (c, t)
        linarith
      have h1 := (mapClusterPt_iff_frequently.1 hc _ hopen).filter_mono inf_le_left
      obtain ⟨m, hm⟩ := exists_nat_gt (2 / e n (c, t))
      have h2 : ∀ᶠ k in atTop, e n (b k, t) < e n (c, t) / 2 := by
        filter_upwards [eventually_ge_atTop (max n m)] with k hk
        refine (hbe k n (le_trans (le_max_left _ _) hk)).trans_le ?_
        rw [div_le_iff₀ (by positivity)]
        have hmk : (m : ℝ) ≤ k := by exact_mod_cast (le_trans (le_max_right _ _) hk)
        rw [div_lt_iff₀ hpos] at hm
        nlinarith
      obtain ⟨k, hk1, hk2⟩ := (h1.and_eventually h2).exists
      have hk1' : e n (c, t) / 2 < e n (b k, t) := hk1
      linarith
    have hfc : f c = f t := by
      have : (f c, f t) ∈ diagonal X := by
        rw [hO]
        exact mem_iInter.2 fun n => hzero n c t (hcz n)
      exact this
    exact hcC (show f c ∈ U from hfc ▸ hfU)
  exact hA (fun k => hbA k) hlim

/-- A compactly generated space with a `G_δ`-diagonal is sequential. -/
theorem sequentialSpace_of_compactlyGenerated_gdelta_diagonal [CompactlyGeneratedSpace X]
    (hΔ : IsGδ (diagonal X)) : SequentialSpace X := by
  refine ⟨fun A hA => ?_⟩
  exact CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf =>
    isClosed_preimage_of_isSeqClosed hf hΔ hA

end CompactlyGenerated

end TopologyByExample.SatG
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.ArcConnectedObstructions
section _Consolidated_005

/-!
# Arc connectedness against Rothberger spaces and local countability

An arc connected weak Hausdorff Rothberger space has at most one point: injective paths are closed
embeddings, and a closed copy of the unit interval would be a Rothberger obstruction. An arc
connected space with a point having a countable neighbourhood has at most one point, since an
injective path would send an interval into the neighbourhood.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SatI

variable {X : Type*} [TopologicalSpace X]

/-- A weak Hausdorff Rothberger space contains no injective path. -/
theorem no_injective_path [WeakHausdorffSpace X] {x y : X} (p : Path x y)
    (hp : Function.Injective p) (h : CoverGames.Wins .point .one .sequence X) : False := by
  classical
  have hcl : IsClosedMap p := WeakHausdorffSpace.isClosedMap p.continuous
  let f : X → ℝ := fun z ↦ if hz : z ∈ range p then 5 * ((hz.choose : unitInterval) : ℝ) else 0
  have hf : ∀ t : unitInterval, f (p t) = 5 * (t : ℝ) := by
    intro t
    have hr : p t ∈ range p := mem_range_self t
    have : hr.choose = t := hp hr.choose_spec
    have h2 : f (p t) = 5 * ((hr.choose : unitInterval) : ℝ) := by
      simp only [f]
      split
      · rfl
      · exact absurd hr ‹_›
    rw [h2, this]
  refine CoverGames.not_rothberger_on (s := range p) (f := f) ?_ ?_ h
  · intro a b
    have hc : IsClosed (p '' {t : unitInterval | 5 * (t : ℝ) ∉ Ioo a b}) :=
      hcl _ ((isOpen_Ioo.preimage
        (by fun_prop : Continuous fun t : unitInterval ↦ 5 * (t : ℝ))).isClosed_compl)
    rw [← isClosed_compl_iff]
    convert hc using 1
    ext z
    constructor
    · rintro hz
      simp only [mem_compl_iff, mem_union, mem_preimage, not_or, not_not] at hz
      obtain ⟨hz1, hz2⟩ := hz
      obtain ⟨t, rfl⟩ := hz1
      exact ⟨t, by simpa [hf] using hz2, rfl⟩
    · rintro ⟨t, ht, rfl⟩
      simp only [mem_compl_iff, mem_union, mem_preimage, not_or, not_not]
      exact ⟨mem_range_self t, by simpa [hf] using ht⟩
  · intro z hz
    refine ⟨p ⟨z / 5, div_nonneg hz.1 (by norm_num), by linarith [hz.2]⟩,
      mem_range_self _, ?_⟩
    rw [hf]
    ring

/-- An arc connected weak Hausdorff Rothberger space has at most one point. -/
theorem subsingleton_of_rothberger [InjectivelyPathConnectedSpace X] [WeakHausdorffSpace X]
    (h : CoverGames.Wins .point .one .sequence X) : Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  exact no_injective_path p hp h

/-- An arc connected space in which every point has a countable neighbourhood has at most one
point. -/
theorem subsingleton_of_locallyCountable [InjectivelyPathConnectedSpace X]
    [h : LocallyCountableSpace X] :
    Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  obtain ⟨N, hN, hc⟩ := h.out x
  have hn : p ⁻¹' N ∈ 𝓝 (0 : unitInterval) := by
    exact p.continuous.continuousAt.preimage_mem_nhds (by simpa using hN)
  have hcount : (p ⁻¹' N).Countable := hc.preimage hp
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hn
  have hsub : Ioo 0 (min ε 1) ⊆ ((↑) : unitInterval → ℝ) '' (p ⁻¹' N) := by
    intro t ht
    have h1 : t ≤ 1 := (ht.2.trans_le (min_le_right _ _)).le
    refine ⟨⟨t, ht.1.le, h1⟩, hball ?_, rfl⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    simp only [sub_zero, Set.Icc.coe_zero]
    rw [abs_of_pos ht.1]
    exact ht.2.trans_le (min_le_left _ _)
  have := (hcount.image _).mono hsub
  simp only [Cardinal.Real.Ioo_countable_iff] at this
  exact absurd this (not_le.mpr (lt_min hε one_pos))

end TopologyByExample.SatI
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.DendriteRetractions
section _Consolidated_006

/-!
# Actual first-point retractions

The first-point gate to a closed connected set lies on every arc from the
starting point to that set. Gates are locally constant off the target and
remain in connected neighbourhoods meeting the target. This proves continuity
of the actual retraction. Its fibres are connected, and retractions onto
nested connected targets commute.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X] [T2Space X] [LocallyPathConnectedSpace X]
variable [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X)

include hX in
/-- Any point of an initial gate arc has the same gate. -/
theorem IsGate.of_mem_arcHull {K : Set X} {x p z : X} (hp : IsGate K x p)
    (hz : z ∈ arcHull x p) : IsGate K z p := by
  refine ⟨hp.1, Subset.antisymm ?_ (singleton_subset_iff.mpr
    ⟨right_mem_arcHull z p, hp.1⟩)⟩
  rintro w ⟨hw, hwK⟩
  have hm : w ∈ arcHull x p ∩ K :=
    ⟨arcHull_subset_arcHull hX hz (right_mem_arcHull x p) hw, hwK⟩
  rwa [hp.2] at hm

/-- Choose the actual first-point gate to a nonempty closed set. -/
def gateMap (K : Set X) (hK : IsClosed K) (hne : K.Nonempty) (x : X) : X :=
  (exists_gate hK hne x).choose

omit [T2Space X] [LocallyPathConnectedSpace X] in
/-- The chosen point satisfies the full gate condition. -/
theorem gateMap_isGate {K : Set X} (hK : IsClosed K) (hne : K.Nonempty) (x : X) :
    IsGate K x (gateMap K hK hne x) := (exists_gate hK hne x).choose_spec

include hX in
/-- Uniqueness identifies the chosen gate with any other gate. -/
theorem gateMap_eq_of_gate {K : Set X} (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) {x p : X} (hp : IsGate K x p) : gateMap K hK hne x = p :=
  IsGate.unique hX hconn (gateMap_isGate hK hne x) hp

include hX in
/-- The first-point map fixes every point of its target. -/
theorem gateMap_eq_self {K : Set X} (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) {x : X} (hx : x ∈ K) : gateMap K hK hne x = x :=
  gateMap_eq_of_gate hX hK hne hconn (isGate_self hx)

include hX in
/-- The gate lies on every arc from the starting point to the target. -/
theorem gateMap_mem_arcHull {K : Set X} (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) (x : X) {y : X} (hy : y ∈ K) :
    gateMap K hK hne x ∈ arcHull x y := by
  obtain ⟨q, hq⟩ := exists_gate (hK.inter (isCompact_arcHull hX x y).isClosed)
    ⟨y, hy, right_mem_arcHull x y⟩ x
  have hsub : arcHull x q ⊆ arcHull x y :=
    arcHull_subset_arcHull hX (left_mem_arcHull x y) hq.1.2
  have hqK : IsGate K x q := by
    refine ⟨hq.1.1, Subset.antisymm ?_ (singleton_subset_iff.mpr
      ⟨right_mem_arcHull x q, hq.1.1⟩)⟩
    rintro z ⟨hz, hzK⟩
    exact hq.2 ▸ ⟨hz, hzK, hsub hz⟩
  rw [gateMap_eq_of_gate hX hK hne hconn hqK]
  exact hq.1.2

include hX in
/-- The first-point map is constant on each connected subset disjoint from its target. -/
theorem gateMap_eq_on_connected_compl {K : Set X} (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) {S : Set X} (hS : IsPreconnected S) (hSK : S ⊆ Kᶜ)
    {x z : X} (hx : x ∈ S) (hz : z ∈ S) : gateMap K hK hne x = gateMap K hK hne z := by
  let p := gateMap K hK hne z
  have hp := gateMap_isGate hK hne z
  apply gateMap_eq_of_gate hX hK hne hconn
  refine ⟨hp.1, Subset.antisymm ?_ (singleton_subset_iff.mpr
    ⟨right_mem_arcHull x p, hp.1⟩)⟩
  rintro w ⟨hw, hwK⟩
  rcases arcHull_triangle_subset hX x z p hw with hw | hw
  · exact False.elim ((hSK (arcHull_subset hS hx hz hw)) hwK)
  · exact hp.2 ▸ ⟨hw, hwK⟩

include hX in
/-- The actual first-point map is continuous. -/
theorem continuous_gateMap {K : Set X} (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) : Continuous (gateMap K hK hne) := by
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hx : x ∈ K
  · change Filter.Tendsto (gateMap K hK hne) (𝓝 x) (𝓝 (gateMap K hK hne x))
    rw [gateMap_eq_self hX hK hne hconn hx]
    apply Filter.tendsto_def.mpr
    intro V hV
    obtain ⟨U, hUV, hUo, hxU, hUc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
        (inferInstance : LocallyConnectedSpace X) x V hV
    apply Filter.mem_of_superset (hUo.mem_nhds hxU)
    intro z hz
    exact hUV (arcHull_subset hUc.isPreconnected hz hxU
      (gateMap_mem_arcHull hX hK hne hconn z hx))
  · obtain ⟨U, hUK, hUo, hxU, hUc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
        (inferInstance : LocallyConnectedSpace X) x Kᶜ (hK.isOpen_compl.mem_nhds hx)
    apply (continuousAt_const (y := gateMap K hK hne x)).congr_of_eventuallyEq
    filter_upwards [hUo.mem_nhds hxU] with z hz
    exact gateMap_eq_on_connected_compl hX hK hne hconn hUc.isPreconnected hUK hz hxU

/-- The actual continuous retraction onto a nonempty closed connected target. -/
def firstPointRetraction (K : Set X) (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) : C(X, K) :=
  ⟨fun x ↦ ⟨gateMap K hK hne x, (gateMap_isGate hK hne x).1⟩,
    (continuous_gateMap hX hK hne hconn).subtype_mk _⟩

/-- The bundled first-point retraction fixes the target pointwise. -/
theorem firstPointRetraction_apply {K : Set X} (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) (x : K) : firstPointRetraction hX K hK hne hconn x.val = x :=
  Subtype.ext (gateMap_eq_self hX hK hne hconn x.property)

/-- The first-point retraction is onto its target. -/
theorem surjective_firstPointRetraction {K : Set X} (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) : Function.Surjective (firstPointRetraction hX K hK hne hconn) :=
  fun x ↦ ⟨x.val, firstPointRetraction_apply hX hK hne hconn x⟩

include hX in
/-- Every gate fibre is connected. -/
theorem hasConnectedFibers_gateMap {K : Set X} (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) : HasConnectedFibers (gateMap K hK hne) := by
  intro p
  apply isPreconnected_of_forall_pair
  intro x hx y hy
  have hpX : IsGate K x p := hx ▸ gateMap_isGate hK hne x
  have hpY : IsGate K y p := hy ▸ gateMap_isGate hK hne y
  refine ⟨arcHull x p ∪ arcHull y p, ?_, Or.inl (left_mem_arcHull x p),
    Or.inr (left_mem_arcHull y p), ?_⟩
  · rintro z (hz | hz)
    · exact gateMap_eq_of_gate hX hK hne hconn (IsGate.of_mem_arcHull hX hpX hz)
    · exact gateMap_eq_of_gate hX hK hne hconn (IsGate.of_mem_arcHull hX hpY hz)
  · exact (isPreconnected_arcHull hX x p).union p (right_mem_arcHull x p)
      (right_mem_arcHull y p) (isPreconnected_arcHull hX y p)

include hX in
/-- First-point maps onto nested connected targets commute. -/
theorem gateMap_comp_of_subset {K L : Set X} (hK : IsClosed K) (hKn : K.Nonempty)
    (hKc : IsPreconnected K) (hL : IsClosed L) (hLn : L.Nonempty) (hLc : IsPreconnected L)
    (hKL : K ⊆ L) (x : X) :
    gateMap K hK hKn (gateMap L hL hLn x) = gateMap K hK hKn x := by
  have hp := gateMap_isGate hK hKn x
  have hz := gateMap_mem_arcHull hX hL hLn hLc x (hKL hp.1)
  exact gateMap_eq_of_gate hX hK hKn hKc (IsGate.of_mem_arcHull hX hp hz)

end TopologyByExample.DendriteTheory
end
end

end _Consolidated_006
