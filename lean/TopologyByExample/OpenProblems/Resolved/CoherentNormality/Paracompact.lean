/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Forcing.CoherentNormality.Principles
public import TopologyByExample.OpenProblems.Resolved.Helpers.MaMetaLindelof
import TopologyByExample.Theorems.CompactHausdorffBatch12GruenhageKoszmider
import TopologyByExample.Theorems.CompactHausdorffBatch7Yakovlev
import TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions
import TopologyByExample.Forcing.CoherentNormality.Separation

/-!
# Paracompactness from the colouring principle

The colouring principle implies that every normal, locally compact, metalindelöf Hausdorff space
is paracompact, and that every completely normal Corson compactum is hereditarily paracompact. The
separation principle implies that every normal first countable `T₁` space is `ℵ₁`-collectionwise
Hausdorff.

The first proof is the one by Gruenhage and Koszmider of the same theorem from `MA(ℵ₁)`, as
formalised in `TopologyByExample.OpenProblems.Resolved.Helpers.MaMetaLindelof`. Their induction uses
Martin's axiom only through the property `SepProp ℵ₁`, which is derived here from the colouring
principle.

## References

* G. Gruenhage and P. Koszmider, *The Arkhangel'skiĭ–Tall problem under Martin's Axiom*,
  Fund. Math. 149 (1996), 275–285.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver. It adapts proofs written by Claude (Anthropic's AI model) working under the
direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Topology Cardinal Order

namespace TopologyByExample.CoherentNormality

open OrdinalCombinatorics MaMetaLindelof OpenProblems

/-- The colouring principle gives the separation property of Gruenhage and Koszmider for families
indexed by `ω₁`. -/
theorem ColouringPrinciple.sepProp_aleph1 (h : ColouringPrinciple) (X : Type) [TopologicalSpace X]
    [T2Space X] : SepProp (ℵ₁ : Cardinal.{0}) X := by
  classical
  intro T hT B Y hBc hBpc hYc hY
  have hcof : Order.cof (ℵ₁ : Cardinal.{0}).ord.ToType = ℵ₁ := by
    rw [Ordinal.cof_toType, isRegular_aleph_one.cof_ord]
  obtain ⟨e⟩ : Nonempty (T ↪ OrdinalCombinatorics.OmegaOne) := by
    rw [← Cardinal.le_def]
    exact ((Cardinal.mk_set_le T).trans (Cardinal.mk_ord_toType _).le).trans
      (by simp)
  have hcen (A : Set T)
      (hA : ∀ H : Finset T, (∀ a ∈ H, a ∈ A) → ∃ x, ∀ a ∈ H, x ∈ B a.val) : A.Countable := by
    -- a centred family of compact sets has a common point
    rcases A.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
    · exact countable_empty
    obtain ⟨x, -, hx⟩ := (hBc a.val a.property).inter_iInter_nonempty
      (fun b : A ↦ B b.val.val) (fun b ↦ (hBc _ b.val.property).isClosed) fun F ↦ by
        obtain ⟨x, hx⟩ := hA (insert a (F.map (Function.Embedding.subtype _))) (by
          intro b hb
          rcases Finset.mem_insert.mp hb with rfl | hb
          · exact ha
          obtain ⟨b, -, rfl⟩ := Finset.mem_map.mp hb
          exact b.property)
        exact ⟨x, hx a (Finset.mem_insert_self _ _), mem_iInter₂.mpr fun b hb ↦
          hx b.val (Finset.mem_insert_of_mem (Finset.mem_map_of_mem _ hb))⟩
    refine ((hBpc x).preimage Subtype.val_injective).mono fun (t : T) ht ↦ ?_
    exact ⟨t.property, mem_iInter.mp hx ⟨t, ht⟩⟩
  obtain ⟨c, hc⟩ := ColouringPrinciple.of_sets h (ι := T) e e.injective
    (fun t : T ↦ B t.val) (fun t : T ↦ Y t.val)
    hcen (fun t : T ↦ hYc t.val t.property)
    (fun (t : T) F htF ↦ by
      have h := hY t.val t.property (F.map (Function.Embedding.subtype _)) (by
        intro β hβ
        obtain ⟨s, hs, rfl⟩ := Finset.mem_map.1 hβ
        exact ⟨s.property, fun h ↦ htF (Subtype.ext h ▸ hs)⟩)
      convert h using 2
      ext x
      simp)
  refine sepProp_conclusion_of_coloring B Y c ?_ hc
  exact exists_isStationary_fiber (by rw [hcof]; exact aleph0_lt_aleph_one.ne') hT c
    (by rw [hcof, mk_nat]; exact aleph0_lt_aleph_one)

/-- **Gruenhage–Koszmider, from the colouring principle.** Every normal, locally compact,
metalindelöf Hausdorff space is paracompact. -/
theorem ColouringPrinciple.paracompactSpace (h : ColouringPrinciple) (X : Type)
    [TopologicalSpace X] [NormalSpace X] [LocallyCompactSpace X] [T2Space X]
    (hml : IsMetaLindelof X) : ParacompactSpace X := by
  obtain ⟨ι, W, hWo, -, hWcl, -, hWpc, hWcov⟩ :=
    exists_pointCountable_sigmaCompact_refinement hml {Set.univ} (by simp) (by simp)
  refine gk_induction (fun Y _ _ κ hκ hreg ↦ ?_) #ι hWo hWcl hWpc hWcov le_rfl hml
  rcases (show ℵ₁ ≤ κ from succ_aleph0 ▸ Order.succ_le_of_lt hκ).eq_or_lt with h' | h'
  · subst h'
    exact h.sepProp_aleph1 Y
  · exact sepProp_of_aleph1_lt h' hreg Y

/-- The colouring principle implies that every completely normal Corson compactum is hereditarily
paracompact. -/
theorem ColouringPrinciple.hp (h : ColouringPrinciple) : UniverseProperty.Hp := by
  intro X _ _ _ _ _
  rw [CompactHausdorff.hereditarilyParacompactSpace_iff_open_paracompact]
  intro U hUo
  have : NormalSpace U := completelyNormalSpace_iff_forall_normalSpace.1 inferInstance U
  have : LocallyCompactSpace U := hUo.locallyCompactSpace
  refine h.paracompactSpace U fun 𝒰 h𝒰o h𝒰cov ↦ ?_
  choose O hO hOeq using fun V : 𝒰 ↦ isOpen_induced_iff.1 (h𝒰o V.val V.property)
  obtain ⟨κ, W, hWo, hWref, hWpc, hWcov⟩ :=
    CompactHausdorff.corsonCompact_hereditarilyMetaLindelof (X := X) (I := 𝒰)
      (U := fun V ↦ O V ∩ U) fun V ↦ (hO V).inter hUo
  refine ⟨κ, fun k ↦ Subtype.val ⁻¹' W k, fun x ↦ hWpc x.val,
    fun k ↦ ⟨(hWo k).preimage continuous_subtypeVal, ?_⟩, ?_⟩
  · obtain ⟨V, hWV⟩ := hWref k
    exact ⟨V.val, V.property, fun x hx ↦ hOeq V ▸ (hWV hx).1⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨V, hV, hxV⟩ := mem_sUnion.1 (h𝒰cov.symm ▸ mem_univ x)
    have hxI : x.val ∈ ⋃ V' : 𝒰, (O V' ∩ U) := mem_iUnion.2 ⟨⟨V, hV⟩,
      show x ∈ Subtype.val ⁻¹' O ⟨V, hV⟩ from (hOeq ⟨V, hV⟩).symm ▸ hxV, x.property⟩
    rw [← hWcov] at hxI
    obtain ⟨k, hk⟩ := mem_iUnion.mp hxI
    exact mem_iUnion.mpr ⟨k, hk⟩

/-- The separation principle implies that every normal first countable `T₁` space is
`ℵ₁`-collectionwise Hausdorff. -/
theorem SeparationPrinciple.f (h : SeparationPrinciple) : UniverseProperty.F :=
  fun _ _ _ _ _ _ hD hd hc ↦ h.exists_disjoint_open hD hd hc

end TopologyByExample.CoherentNormality
