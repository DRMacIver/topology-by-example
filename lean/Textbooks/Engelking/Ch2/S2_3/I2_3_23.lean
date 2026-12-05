import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_1.I1_1_15
import Engelking.Ch2.S2_3.I2_3_11
import Engelking.Ch2.S2_3.I2_3_13
import Engelking.Ch2.S2_3.I2_3_20

open Set Topology

namespace Engelking

universe u

/-- A discrete space is Tychonoff: the indicator of a point is a continuous function. -/
private theorem isTychonoff_of_discrete (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    IsTychonoff X := by
  classical
  refine ⟨inferInstance, fun x F _ hx => ?_⟩
  refine ⟨fun y => if y = x then 0 else 1, continuous_of_discreteTopology, by simp, ?_⟩
  intro y hy
  have hyx : y ≠ x := fun h => hx (h ▸ hy)
  simp [hyx]

/-- The weight of a discrete space is its cardinality. -/
private theorem weight_of_discrete (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    weight X = Cardinal.mk X := by
  apply le_antisymm
  · have hB : IsBase (Set.range fun x : X => ({x} : Set X)) := by
      refine ⟨?_, fun V _ _ => ⟨(fun x => ({x} : Set X)) '' V, ?_, ?_⟩⟩
      · rintro _ ⟨x, rfl⟩
        exact isOpen_discrete _
      · rintro _ ⟨x, _, rfl⟩
        exact ⟨x, rfl⟩
      · ext y
        simp
    exact (weight_le_mk hB).trans Cardinal.mk_range_le
  · obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
    have hsing : ∀ x : X, ({x} : Set X) ∈ B := by
      intro x
      obtain ⟨A, hAB, hA⟩ := hB.2 {x} (isOpen_discrete _) (Set.singleton_nonempty x)
      have hxA : x ∈ ⋃₀ A := by
        rw [← hA]
        exact Set.mem_singleton x
      obtain ⟨U, hUA, hxU⟩ := Set.mem_sUnion.1 hxA
      have hUsub : U ⊆ {x} := by
        rw [hA]
        exact Set.subset_sUnion_of_mem hUA
      have hU : U = {x} := Set.Subset.antisymm hUsub (Set.singleton_subset_iff.2 hxU)
      have := hAB hUA
      rwa [hU] at this
    have hinj : Function.Injective (fun x : X => (⟨{x}, hsing x⟩ : B)) := fun x y h => by
      have := congrArg Subtype.val h
      exact Set.singleton_injective this
    rw [← hcard]
    exact Cardinal.mk_le_of_injective hinj

/-- A continuous injection cannot increase the weight: pulling back a base of the target along
an embedding gives a base of the source. -/
private theorem weight_le_of_isEmbedding {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Topology.IsEmbedding f) : weight X ≤ weight Y := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hB' : IsBase ((fun U : Set Y => f ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.1 U hU).preimage hf.continuous
    · intro V hV hne
      obtain ⟨W, hW, rfl⟩ := (hf.isInducing.isOpen_iff).1 hV
      have hWne : W.Nonempty := by
        obtain ⟨x, hx⟩ := hne
        exact ⟨f x, hx⟩
      obtain ⟨A, hAB, hA⟩ := hB.2 W hW hWne
      refine ⟨(fun U : Set Y => f ⁻¹' U) '' A, ?_, ?_⟩
      · rintro _ ⟨U, hU, rfl⟩
        exact ⟨U, hAB hU, rfl⟩
      · rw [hA]
        ext x
        simp
  calc weight X ≤ Cardinal.mk ((fun U : Set Y => f ⁻¹' U) '' B) := weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight Y := hcard

/-- A Tychonoff space of weight at most `m` carries a family of continuous functions to `I`,
indexed by `m.out`, that separates points and closed sets. Following the book, take the
functionally open sets `{g ≠ 0}` as a base, extract a sub-base of size at most `m` (1.1.15),
and index the functions by it. -/
private theorem exists_family_of_isTychonoff {Y : Type u} [TopologicalSpace Y] {m : Cardinal.{u}}
    (hT : IsTychonoff Y) (hw : weight Y ≤ m) :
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

/-- Engelking 2.3.23. For an infinite cardinal `m`, the Tychonoff cube `I^m` is a Tychonoff space. -/
theorem isTychonoff_tychonoffCube (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsTychonoff (TychonoffCube m) := by
  have _unused := hm
  exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 2.3.23. For an infinite cardinal `m`, every Tychonoff space of weight `m` embeds
in the Tychonoff cube `I^m`. -/
theorem isEmbeddableIn_tychonoffCube (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (Y : Type u) [TopologicalSpace Y] (hY : IsTychonoffOfWeight m Y) :
    IsEmbeddableIn Y (TychonoffCube m) := by
  have _unused := hm
  obtain ⟨hT, hw⟩ := hY
  obtain ⟨fam, hcont, hsep, hsepc⟩ := exists_family_of_isTychonoff hT hw.le
  unfold IsEmbeddableIn
  exact ⟨diagonalMap fam, isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets fam hcont
    hsep hsepc⟩

/-- Engelking 2.3.23. For an infinite cardinal `m`, the Tychonoff cube `I^m` has weight exactly `m`. -/
theorem weight_tychonoffCube (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    weight (TychonoffCube m) = m := by
  apply le_antisymm
  · have hwU : weight (ULift.{u} unitInterval) ≤ Cardinal.aleph0 :=
      secondCountable_iff.2 inferInstance
    have hcube : weight (TychonoffCube m) ≤ weight (m.out → ULift.{u} unitInterval) :=
      weight_le_of_isEmbedding (Homeomorph.piCongrRight
        (fun _ : m.out => (Homeomorph.ulift.{u, 0} (X := unitInterval)).symm)).isEmbedding
    have hP : weight (m.out → ULift.{u} unitInterval) ≤ m :=
      weight_pi_le_of_forall_weight_le (X := fun _ : m.out => ULift.{u} unitInterval) hm
        (fun _ => hwU.trans hm) (Cardinal.mk_out m).le
    exact hcube.trans hP
  · let _inst : TopologicalSpace m.out := ⊥
    have _disc : DiscreteTopology m.out := ⟨rfl⟩
    have hD : IsTychonoff m.out ∧ weight m.out = m :=
      ⟨isTychonoff_of_discrete m.out, by rw [weight_of_discrete, Cardinal.mk_out]⟩
    obtain ⟨f, hf⟩ := isEmbeddableIn_tychonoffCube m hm m.out hD
    exact (le_of_eq hD.2.symm).trans (weight_le_of_isEmbedding hf)
/-- Engelking 2.3.23. For an infinite cardinal `m`, the Tychonoff cube `I^m` is universal for the
Tychonoff spaces of weight `m`. -/
theorem tychonoffCube_isUniversalFor (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsUniversalFor (IsTychonoffOfWeight m) (TychonoffCube m) := by
  unfold IsUniversalFor
  refine And.intro (And.intro (isTychonoff_tychonoffCube m hm) (weight_tychonoffCube m hm)) ?_
  intro Y _ hY
  exact isEmbeddableIn_tychonoffCube m hm Y hY

end Engelking
