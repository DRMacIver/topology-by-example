/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.GenericBook
public import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.IndependentSplitting.GenericBook
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerQSet.Book
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# An iteration with prescribed limit stages and free successor stages

Under GCH there is a finite support iteration of length `ω₂` with the following properties. At the
stages which are not successors it uses relations with a given first-order property. At the
successor stages every active iterand satisfies a given definable condition, and every name which
satisfies the condition at all late stages is used cofinally often.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel IndependentSplitting

/-- The ordinals below `ω₂` which are not successors. -/
@[expose] noncomputable def limitStages (N : Set ZFSet.{u}) [TransitiveModel N] : ZFSet.{u} :=
  ZFSet.sep (fun α ↦ ¬ ∃ γ ∈ α, α = insert γ γ) (aleph2In N)

section

variable {N : Set ZFSet.{u}} [TransitiveModel N]

theorem limitStages_mem : limitStages N ∈ N :=
  sep_mem_of_definable (by zfdef) aleph2In_mem

theorem limitStages_subset : limitStages N ⊆ aleph2In N := ZFSet.sep_subset

theorem exists_eq_of_notMem_limitStages {α : ZFSet.{u}} (hα : α ∈ aleph2In N)
    (h : α ∉ limitStages N) : ∃ γ ∈ α, α = insert γ γ := by
  by_contra h'
  exact h (ZFSet.mem_sep.mpr ⟨hα, h'⟩)

theorem insert_notMem_limitStages (γ : ZFSet.{u}) : insert γ γ ∉ limitStages N :=
  fun h ↦ (ZFSet.mem_sep.mp h).2 ⟨γ, ZFSet.mem_insert _ _, rfl⟩

private theorem insert_inj {γ δ : ZFSet.{u}} (h : insert γ γ = insert δ δ) : γ = δ := by
  rcases ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert γ γ : γ ∈ insert δ δ) with h1 | h1
  · exact h1
  rcases ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert δ δ : δ ∈ insert γ γ) with h2 | h2
  · exact h2.symm
  · exact (ZFSet.mem_asymm h1 h2).elim

/-- Before each successor there is a last ordinal which is not a successor. -/
theorem exists_prev {δ : ZFSet.{u}} (hδ : δ ∈ aleph2In N) (h : δ ∉ limitStages N) :
    ∃ θ ∈ limitStages N, θ ∈ δ ∧ ∀ ζ ∈ limitStages N, ζ ∈ δ → ζ ∈ θ ∨ ζ = θ := by
  induction δ using ZFSet.inductionOn with
  | _ δ ih =>
  obtain ⟨γ, hγ, rfl⟩ := exists_eq_of_notMem_limitStages hδ h
  by_cases hT : γ ∈ limitStages N
  · exact ⟨γ, hT, hγ, fun ζ _ hζ ↦ (ZFSet.mem_insert_iff.mp hζ).symm⟩
  obtain ⟨θ, hθ, hθγ, h'⟩ := ih γ hγ (isOrdinal_aleph2In.isTransitive _ hδ hγ) hT
  refine ⟨θ, hθ, ZFSet.mem_insert_of_mem _ hθγ, fun ζ hζ hζγ ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hζγ with rfl | hζγ
  exacts [(hT hζ).elim, h' ζ hζ hζγ]

/-- Above every ordinal below `ω₂` there is one which is not a successor. -/
theorem exists_limitStage_above {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In N) : ∃ α ∈ limitStages N, β ∈ α := by
  obtain ⟨α, hα, h⟩ := exists_limitOrd_above hβ
  have h' := mem_limitOrdsOmega2.mp hα
  refine ⟨α, ZFSet.mem_sep.mpr ⟨h'.1, fun ⟨γ, hγ, he⟩ ↦ ?_⟩, h⟩
  have h1 := h'.2.2.2 γ hγ
  rw [he] at h1
  exact ZFSet.mem_irrefl _ h1

end

/-- If in every iteration each stage which is not a successor has a relation on `ω₁` with a
first-order property of the generic filter, the ordinal of the stage and a parameter, then some
iteration uses relations with this property at these stages, uses at the other stages only
relations whose names satisfy the definable condition `A`, and uses each name which satisfies `A`
at all late stages cofinally often. -/
theorem exists_book' (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΦ : PureFormula Φ) {c : ZFSet.{u}}
    (hc : c ∈ M.carrier) {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hA : Definable3 M.carrier fun α l F ↦
      α ∈ aleph2In M.carrier ∧ F ∈ fsNicePreorders M.carrier ∧ A α l F)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∃ R ∈ (M.extend _ hK).carrier,
        R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        Φ (M.extend _ hK).carrier (stageEnv R (genericSet (B.poset (B.index_lt hα)) K)
          (aleph1In M.carrier) (ZFSet.pair α c))) :
    ∃ B : Book M, (∀ α ∈ limitStages M.carrier, ∀ (hα : α ∈ aleph2In M.carrier)
      (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hα)) K),
        Φ (M.extend _ hK).carrier (stageEnv (B.rel hα K) (genericSet (B.poset (B.index_lt hα)) K)
          (aleph1In M.carrier) (ZFSet.pair α c))) ∧
      (∀ β ∈ aleph2In M.carrier, β ∉ limitStages M.carrier → B.Good β →
        A β (fsIterLe M.carrier B.f β) (apply B.f β)) ∧
      ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ α ∈ aleph2In M.carrier, α₀ ∈ α → A α (fsIterLe M.carrier B.f α) F) →
        ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ α ∉ limitStages M.carrier ∧ apply B.f α = F := by
  obtain ⟨φ, hφ⟩ := exists_formula_filter hΦ
  obtain ⟨raw, hr, hrf, hrh⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hGCH
  have hri := isFunction_of_isFunc hrf
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have hbad : b3FBad M.carrier ∈ fsNicePreorders M.carrier := b3FBad_mem_fsNicePreorders
  have hTM : limitStages M.carrier ∈ M.carrier := limitStages_mem
  let G (α l F : ZFSet.{u}) : Prop := (∃ γ ∈ α, α = insert γ γ ∧ ZFSet.pair γ F ∈ raw) ∧
    α ∈ aleph2In M.carrier ∧ F ∈ fsNicePreorders M.carrier ∧ A α l F
  have hG : Definable3 M.carrier G := by
    have h : Definable2 M.carrier fun α F : ZFSet.{u} ↦
        ∃ γ ∈ α, α = insert γ γ ∧ ZFSet.pair γ F ∈ raw := by zfdef
    exact ((h.reindex (fun | 0 => 0 | _ => 2)).and hA).of_iff fun _ _ ↦ Iff.rfl
  have hE : DefinablePred M.carrier (fun ρ ↦ ∃ F ∈ M.carrier, G (ρ 0) (ρ 1) F) :=
    (DefinablePred.reindex hG (fun | 0 => 1 | 1 => 2 | _ => 0)).ex
  let P (α l F : ZFSet.{u}) : Prop :=
    (α ∈ limitStages M.carrier ∧ FSBook.Loc M.carrier φ (ZFSet.pair α c) α l ∅ F) ∨
    (α ∉ limitStages M.carrier ∧
      (G α l F ∨ ((¬ ∃ F' ∈ M.carrier, G α l F') ∧ F = b3FBad M.carrier)))
  have hP : Definable3 M.carrier P := by
    have hT : DefinablePred M.carrier (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ∈ limitStages M.carrier) :=
      (show Definable1 M.carrier (· ∈ limitStages M.carrier) by zfdef).reindex fun _ ↦ 0
    exact (((hT.and (FSBook.definable_loc_pair (M := M.carrier) φ hc 0 1 2 0)).or
      (hT.not.and (DefinablePred.or hG
        (hE.not.and (DefinablePred.eq_const (trans hNM hbad) 2)))))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, hu, hs⟩ := FSBook.exists_choice (M := M.carrier) hNM FSBook.empty_nice hP
  obtain ⟨book, hb, hbf, hbC⟩ := b3_exists_dynamic_fsBook hC hu
  let B : Book M := ⟨book, hb, hbf⟩
  have hfree (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (hT : α ∉ limitStages M.carrier) :
      G α (fsIterLe M.carrier book α) (apply book α) ∨
        ((¬ ∃ F' ∈ M.carrier, G α (fsIterLe M.carrier book α) F') ∧
          apply book α = b3FBad M.carrier) := by
    refine ((hs _ _ _ (hbC α hα) ?_).resolve_left fun h ↦ hT h.1).2
    by_cases h : ∃ F' ∈ M.carrier, G α (fsIterLe M.carrier book α) F'
    · obtain ⟨F, -, hF⟩ := h
      exact ⟨F, hF.2.2.1, .inr ⟨hT, .inl hF⟩⟩
    · exact ⟨_, hbad, .inr ⟨hT, .inr ⟨h, rfl⟩⟩⟩
  refine ⟨B, fun α hT hα ↦ ?_, fun β hβ hT hg ↦ ?_, fun F hF α₀ hα₀ h ↦ ?_⟩
  · have hpM := pair_mem (trans aleph2In_mem hα) hc
    have hreal (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hα)) K) (F : ZFSet.{u})
        (hF : F ∈ fsNicePreorders M.carrier) : Realize (M.extend _ hK).carrier φ
          (FSBook.env' F (genericSet (B.poset (B.index_lt hα)) K) (aleph1In M.carrier)
            (ZFSet.pair α c)) ↔ Φ (M.extend _ hK).carrier (stageEnv (fsEvalRel M.carrier F
              (genericSet (B.poset (B.index_lt hα)) K)) (genericSet (B.poset (B.index_lt hα)) K)
                (aleph1In M.carrier) (ZFSet.pair α c)) := by
      have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      have hG : genericSet (B.poset (B.index_lt hα)) K ∈ (M.extend _ hK).carrier :=
        genericSet_mem_genericExtension _ hK.toIsFilter
      exact hφ M.carrier _ (trans (M := (M.extend _ hK).carrier)) F (hs (trans hNM hF)) hF _ hG
        (hs aleph1In_mem) _ (hs hpM) (fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs hF hG)
    have hF := apply_mem_codomain hbf hα
    obtain ⟨F, hFN, hFl⟩ := FSBook.exists_loc_of_realize M φ hpM hb hbf hα
      (Q := fun K hK R ↦ Φ (M.extend _ hK).carrier (stageEnv R
        (genericSet (B.poset (B.index_lt hα)) K) (aleph1In M.carrier) (ZFSet.pair α c)))
          hreal (hex B α hα)
    have hl := ((hs _ _ _ (hbC α hα) ⟨F, hFN, .inl ⟨hT, hFl⟩⟩).resolve_right fun h ↦ h.1 hT).2
    exact fun K hK ↦ (hreal K hK _ hF).mp
      ((FSBook.loc_iff_realize M hb hbf hpM hF hα).mp hl K hK)
  · rcases hfree β hβ hT with h | ⟨-, h⟩
    · exact h.2.2.2
    · let P := fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)
      have hg : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) := hg
      rw [h] at hg
      exact (b3_not_fsIsPreorder_fBad P.one_mem_P (P.le_refl ∅ P.one_mem_P) hg.1).elim
  · obtain ⟨γ, hγ, hα₀γ, hrγ⟩ := hrh F hF α₀ hα₀
    have hα : insert γ γ ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 γ hγ
    have hlt : α₀ ∈ insert γ γ := ZFSet.mem_insert_of_mem _ hα₀γ
    have hp : ZFSet.pair γ F ∈ raw :=
      hrγ ▸ pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hγ)
    have hFG : G (insert γ γ) (fsIterLe M.carrier book (insert γ γ)) F :=
      ⟨⟨γ, ZFSet.mem_insert _ _, rfl, hp⟩, hα, hF, h _ hα hlt⟩
    refine ⟨_, hα, hlt, insert_notMem_limitStages γ, ?_⟩
    rcases hfree _ hα (insert_notMem_limitStages γ) with ⟨⟨δ, -, he, h'⟩, -⟩ | ⟨h', -⟩
    · obtain rfl := insert_inj he
      exact hri.2 _ _ _ h' hp
    · exact (h' ⟨F, trans hNM hF, hFG⟩).elim

end TopologyByExample.Forcing.MixedTower
