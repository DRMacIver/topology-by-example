import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_2.I8_2_2
import Engelking.Ch1.S1_1.I1_1_15
import Engelking.Ch2.S2_3.I2_3_20
open Set Topology
namespace Engelking

universe u

/-- Engelking 2.3.23 (auxiliary, for every cardinal `m`): a Tychonoff space `Y` of weight at most
`m` carries a family `{f_s}_{s ∈ m}` of continuous maps `Y → I` which separates points and closed
sets. The base of functionally open sets is pruned to a subfamily of cardinality at most `m`; each
retained member `{g ≠ 0}` is indexed by a point of `m` (other indices get the zero function). -/
private theorem exists_family_of_isTychonoff_weight_le {Y : Type u} [TopologicalSpace Y]
    {m : Cardinal.{u}} (hT : IsTychonoff Y) (hw : weight Y ≤ m) :
    ∃ f : m.out → Y → unitInterval, (∀ s, Continuous (f s)) ∧
      FamilySeparatesPoints f ∧ FamilySeparatesPointsAndClosedSets f := by
  obtain ⟨hT1, hTy⟩ := hT
  have _h1 := hT1
  -- The functionally open sets form a base.
  let Fn : Set (Set Y) := {U | ∃ g : Y → unitInterval, Continuous g ∧ U = {y | g y ≠ 0}}
  have hFn : IsBase Fn := by
    rw [isBase_iff_forall_isNbhd]
    refine ⟨?_, ?_⟩
    · rintro _ ⟨g, hg, rfl⟩
      exact (isOpen_ne (x := (0 : unitInterval))).preimage hg
    · intro x V hxV
      obtain ⟨f, hf, hfx, hf1⟩ := hTy x Vᶜ hxV.1.isClosed_compl (fun h => h hxV.2)
      refine ⟨{y | unitInterval.symm (f y) ≠ 0},
        ⟨fun y => unitInterval.symm (f y), unitInterval.continuous_symm.comp hf, rfl⟩, ?_, ?_⟩
      · show unitInterval.symm (f x) ≠ 0
        rw [hfx, unitInterval.symm_zero]
        exact one_ne_zero
      · intro y hy
        by_contra hyV
        have h1 : f y = 1 := hf1 y hyV
        have hy' : unitInterval.symm (f y) ≠ 0 := hy
        rw [h1, unitInterval.symm_one] at hy'
        exact hy' rfl
  obtain ⟨B₀, hB₀, hcard, hsub⟩ := exists_isBase_subset_card_le_of_weight_le hw hFn
  have hG : ∀ U ∈ B₀, ∃ g : Y → unitInterval, Continuous g ∧ U = {y | g y ≠ 0} :=
    fun U hU => hsub hU
  choose! g hgc hgU using hG
  -- An injection of the base into the index set `m.out`.
  have hle : Cardinal.mk B₀ ≤ Cardinal.mk m.out := hcard.trans (Cardinal.mk_out m).ge
  obtain ⟨ι⟩ := (Cardinal.le_def _ _).1 hle
  let fam : m.out → Y → unitInterval :=
    Function.extend ι (fun U : B₀ => g U.1) (fun _ => fun _ => 0)
  have hfam : ∀ (U : Set Y) (hU : U ∈ B₀), fam (ι ⟨U, hU⟩) = g U :=
    fun U hU => Function.Injective.extend_apply ι.injective _ _ _
  have hcont : ∀ s, Continuous (fam s) := by
    intro s
    by_cases hs : ∃ U : B₀, ι U = s
    · rcases hs with ⟨⟨U, hU⟩, rfl⟩
      rw [hfam U hU]
      exact hgc U hU
    · rw [show fam s = fun _ => 0 from Function.extend_apply' _ _ _ hs]
      exact continuous_const
  have hsepc : FamilySeparatesPointsAndClosedSets (Y := fun _ : m.out => unitInterval) fam := by
    intro x F hF hxF
    obtain ⟨U, hUB, hxU, hUF⟩ := (isBase_iff_forall_isNbhd.1 hB₀).2 x Fᶜ
      ⟨hF.isOpen_compl, hxF⟩
    have hx0 : g U x ≠ 0 := by
      have h := hxU
      rw [hgU U hUB] at h
      exact h
    refine ⟨ι ⟨U, hUB⟩, ?_⟩
    rw [hfam U hUB]
    intro hmem
    have hsub0 : g U '' F ⊆ {0} := by
      rintro _ ⟨y, hyF, rfl⟩
      rw [Set.mem_singleton_iff]
      by_contra hne
      have hyU : y ∈ U := by
        rw [hgU U hUB]
        exact hne
      exact hUF hyU hyF
    have h0 := closure_minimal hsub0 isClosed_singleton hmem
    exact hx0 (Set.mem_singleton_iff.1 h0)
  have hsep : FamilySeparatesPoints (Y := fun _ : m.out => unitInterval) fam := by
    intro x y hxy
    obtain ⟨s, hs⟩ := hsepc x {y} isClosed_singleton
      (fun h => hxy (Set.mem_singleton_iff.1 h))
    refine ⟨s, fun h => hs ?_⟩
    rw [Set.image_singleton, h]
    exact subset_closure (Set.mem_singleton _)
  exact ⟨fam, hcont, hsep, hsepc⟩

/-- Engelking 8.2.D.weight-embedding. Every Tychonoff space `X` of weight at most `m` is
embeddable (as a subspace) in the Tychonoff cube `I^m` of weight `m`. -/
theorem tychonoff_isEmbeddableIn_tychonoffCube_of_weight_le {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (m : Cardinal.{u}) (hm : weight X ≤ m) :
    IsEmbeddableIn X (TychonoffCube m) := by
  obtain ⟨fam, hcont, hsep, hsepc⟩ := exists_family_of_isTychonoff_weight_le hX hm
  unfold IsEmbeddableIn
  exact ⟨diagonalMap fam, isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets fam hcont
    hsep hsepc⟩

end Engelking
