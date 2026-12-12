/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ScatteredHeight.Cones
public import TopologyByExample.Theorems.ParacompactScattered

/-!
# Recovering the combinatorial data from a locally compact scattered space

A point has a compact clopen neighbourhood meeting its rank and all higher ranks
only at that point. Compactness then gives the finite deletions needed to recover
the neighbourhood filter from these choices.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal OnePoint

namespace TopologyByExample.OpenProblems.Weiss

open CardinalInvariantsAndPartitions

variable {X : Type} [TopologicalSpace X]

/-- Every neighbourhood in a locally compact Hausdorff scattered space contains a compact
open neighbourhood. -/
theorem exists_compact_open [LocallyCompactSpace X] [T2Space X] [ScatteredSpace X]
    {x : X} {S : Set X} (hS : S ∈ 𝓝 x) :
    ∃ V, IsCompact V ∧ IsOpen V ∧ x ∈ V ∧ V ⊆ S := by
  obtain ⟨W, hWS, ho, hx⟩ := mem_nhds_iff.mp hS
  obtain ⟨K, hc, hi, hK⟩ := exists_compact_subset ho hx
  let z : K := ⟨x, interior_subset hi⟩
  let V : Set K := Subtype.val ⁻¹' interior K
  have hv : IsOpen V := isOpen_interior.preimage continuous_subtypeVal
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  have : ScatteredSpace K :=
    ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  obtain ⟨A, ha, hz, hd⟩ :=
    exists_isClopen_separator_of_paracompactSpace_of_t2Space_of_scatteredSpace
      (isClosed_singleton (x := z)) hv.isClosed_compl
      (disjoint_singleton_left.mpr (fun h ↦ h hi))
  refine ⟨Subtype.val '' A, ha.isClosed.isCompact.image continuous_subtypeVal, ?_,
    ⟨z, hz (mem_singleton _), rfl⟩, ?_⟩
  · obtain ⟨B, hb, he⟩ := isOpen_induced_iff.mp ha.isOpen
    have eq : Subtype.val '' A = B ∩ interior K := by
      ext y
      constructor
      · rintro ⟨w, hw, rfl⟩
        exact ⟨show w ∈ Subtype.val ⁻¹' B from he.symm.subset hw,
          by_contra fun hn ↦ disjoint_left.mp hd hw hn⟩
      · rintro ⟨hy, hyK⟩
        exact ⟨⟨y, interior_subset hyK⟩, he.subset hy, rfl⟩
    rw [eq]
    exact hb.inter isOpen_interior
  · rintro _ ⟨y, _, rfl⟩
    exact hWS (hK y.property)

/-- Every open set meeting the β-th derivative contains a point of rank exactly β. -/
theorem open_meets_level [ScatteredSpace X] {β : Ordinal.{0}} {V : Set X}
    (ho : IsOpen V) (hn : (V ∩ iteratedDerivedSet univ β).Nonempty) :
    (V ∩ level X β).Nonempty := by
  obtain ⟨z, ⟨hz, hzd⟩, S, hs, h⟩ := ScatteredSpace.exists_isolated hn
  refine ⟨z, hz, hzd, ?_⟩
  rw [iteratedDerivedSet_succ, relDerivedSet_apply, mem_inter_iff, mem_derivedSet]
  intro he
  obtain ⟨w, ⟨⟨hw, hwv⟩, hwd⟩, hne⟩ :=
    accPt_iff_nhds.mp he.1 _ (inter_mem hs (ho.mem_nhds hz))
  exact hne (h ⟨hw, hwv, hwd⟩)

/-- A choice of ranks recovers the entire derivative sequence. -/
theorem derivative_eq {r : X → Ordinal.{0}} (hr : ∀ x, x ∈ level X (r x))
    (β : Ordinal.{0}) (x : X) :
    x ∈ iteratedDerivedSet (univ : Set X) β ↔ β ≤ r x := by
  constructor
  · exact fun hx ↦ le_of_not_gt fun h ↦
      (hr x).2 (iteratedDerivedSet_antitone _ (Order.succ_le_of_lt h) hx)
  · exact fun h ↦ iteratedDerivedSet_antitone _ h (hr x).1

/-- The rank fibres are the differences between consecutive derivatives. -/
theorem level_eq {r : X → Ordinal.{0}}
    (hr : ∀ β, ∀ x : X, x ∈ iteratedDerivedSet (univ : Set X) β ↔ β ≤ r x)
    (β : Ordinal.{0}) : level X β = {x | r x = β} := by
  ext x
  simp only [level, Set.mem_sdiff, hr, Order.add_one_le_iff, not_lt, mem_ofPred_eq]
  exact ⟨fun h ↦ h.2.antisymm h.1, fun h ↦ ⟨h.ge, h.le⟩⟩

/-- Compactness of an isolating cone makes every neighbourhood of its centre
contain the complement in the cone of finitely many lower cones. -/
private theorem finite_deletion {r : X → Ordinal.{0}} {U : X → Set X}
    (hc : ∀ x, IsCompact (U x)) (ho : ∀ x, IsOpen (U x)) (hu : ∀ x, x ∈ U x)
    (hl : ∀ x y, y ∈ U x → y ≠ x → r y < r x)
    {x : X} {S : Set X} (hS : IsOpen S) (hx : x ∈ S) : ContainsBasic r U x S := by
  have hsub : U x \ S ⊆ ⋃ y ∈ {y | r y < r x}, U y := by
    rintro y ⟨hy, hn⟩
    exact mem_iUnion₂.mpr ⟨y, hl x y hy (fun he ↦ hn (he.symm ▸ hx)), hu y⟩
  obtain ⟨F, hf, hfin, hF⟩ :=
    ((hc x).diff hS).elim_finite_subcover_image (fun y _ ↦ ho y) hsub
  exact ⟨F, hfin, fun _ hy ↦ hf hy, fun _ hz ↦ by_contra fun hn ↦ hz.2 (hF ⟨hz.1, hn⟩)⟩

/-- Every locally compact Hausdorff scattered space admits a cone family on its
underlying set with its actual Cantor–Bendixson ranks. -/
theorem exists_cones [LocallyCompactSpace X] [T2Space X] [ScatteredSpace X]
    {r : X → Ordinal.{0}} (hr : ∀ x, x ∈ level X (r x)) :
    ∃ U : X → Set X, IsConeFamily r U := by
  have hex (x : X) : ∃ V, IsCompact V ∧ IsOpen V ∧ x ∈ V ∧
      ∀ y ∈ V, y ≠ x → r y < r x := by
    obtain ⟨S, hs, hi⟩ := level_isolating (hr x)
    obtain ⟨V, hc, ho, hx, hsub⟩ := exists_compact_open hs
    exact ⟨V, hc, ho, hx, fun y hy hne ↦ lt_of_not_ge fun h ↦
      hne (hi ⟨hsub hy, (derivative_eq hr (r x) y).mpr h⟩)⟩
  choose U hc ho hu hl using hex
  refine ⟨U, hu, fun {x y} ↦ hl x y, ?_, ?_⟩
  · intro x y
    apply finite_deletion hc ho hu hl _ Iff.rfl
    by_cases hxy : x ∈ U y
    · simpa only [hxy, iff_true] using! ho y
    · simpa only [hxy, iff_false] using! (hc y).isClosed.isOpen_compl
  · intro x β hb F hf hF
    have hop := (ho x).sdiff (hf.isClosed_biUnion (fun y _ ↦ (hc y).isClosed))
    have hx : x ∈ U x \ ⋃ y ∈ F, U y := by
      refine ⟨hu x, ?_⟩
      intro h
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp h
      have hlt := hF y hy
      exact hlt.asymm (hl y x hxy (fun he ↦ hlt.ne (congrArg r he.symm)))
    obtain ⟨z, hz, hzl⟩ := open_meets_level hop ⟨x, hx, (derivative_eq hr β x).mpr hb.le⟩
    exact ⟨z, hz, (level_eq (derivative_eq hr) β).subset hzl⟩

/-- The existence assertion underlying TBE-OP-0092 is equivalent to combinatorial
data with countable fibres, all ranks below ω₃, and no higher ranks. -/
theorem lcs_iff_cones :
    LcsSpaceCountableWidthHeightOmegaThree ↔
      ∃ (X : Type) (r : X → Ordinal.{0}) (U : X → Set X),
        range r = Iio (Ordinal.omega 3) ∧
        (∀ β, #{x | r x = β} ≤ ℵ₀) ∧ IsConeFamily r U := by
  constructor
  · rintro ⟨X, t, hc, ht, hs, hw, he, hn⟩
    choose r hr using exists_level (X := X)
    obtain ⟨U, hU⟩ := exists_cones hr
    refine ⟨X, r, U, ?_, ?_, hU⟩
    · ext β
      constructor
      · rintro ⟨x, rfl⟩
        exact lt_of_not_ge fun h ↦
          he.subset ((derivative_eq hr _ x).mpr h)
      · intro hb
        obtain ⟨x, hx⟩ := level_nonempty β (hn β hb)
        exact ⟨x, (level_eq (derivative_eq hr) β).subset hx⟩
    · intro β
      rw [← level_eq (derivative_eq hr) β]
      exact hw β
  · rintro ⟨X, r, U, he, hw, hU⟩
    obtain ⟨t, hc, ht, hs, hd⟩ := IsConeFamily.realize r U hU
    refine ⟨X, t, hc, ht, hs, ?_, ?_, ?_⟩
    · intro β
      change #(level X β) ≤ ℵ₀
      rw [level_eq hd]
      exact hw β
    · apply eq_empty_of_forall_notMem
      intro x hx
      have hlt : r x < Ordinal.omega 3 := he.subset (mem_range_self x)
      exact hlt.not_ge ((hd _ _).mp hx)
    · intro β hb
      obtain ⟨x, hx⟩ := he.symm.subset hb
      exact ⟨x, (hd β x).mpr hx.ge⟩

end TopologyByExample.OpenProblems.Weiss
