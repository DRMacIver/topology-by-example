import Engelking.Glossary.Ch6
import Engelking.Ch1.S1_1.I1_1_15
import Engelking.Ch6.S6_2.I6_2_14
import Engelking.Ch2.S2_3.I2_3_13
import Engelking.Ch2.S2_3.I2_3_20
open Set Topology
namespace Engelking

universe u

/-- A non-empty discrete space is zero-dimensional: the open sets form a base of clopen sets. -/
private theorem isZeroDimensional_of_discrete_aux (X : Type u) [TopologicalSpace X]
    [DiscreteTopology X] [Nonempty X] : IsZeroDimensional X :=
  ⟨‹Nonempty X›, inferInstance, {U : Set X | IsOpen U}, isBase_isOpen,
    fun U _ => isClopen_discrete U⟩

/-- Engelking 2.3.20-style weight bound (auxiliary): a continuous injection-embedding cannot increase
the weight. Pulling back a base of the target along the embedding gives a base of the source. -/
private theorem weight_le_of_isEmbedding_aux {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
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

/-- A map to `TwoPoint` whose preimage of `true` is a clopen set `U` is continuous. -/
private theorem continuous_of_clopen_aux {Y : Type u} [TopologicalSpace Y] {U : Set Y}
    (hU : IsClopen U) (f : Y → TwoPoint) (hf : ∀ y, f y = true ↔ y ∈ U) : Continuous f := by
  rw [continuous_discrete_rng]
  intro b
  by_cases hb : b = (true : TwoPoint)
  · have hpre : f ⁻¹' {b} = U := by
      ext y
      rw [Set.mem_preimage, Set.mem_singleton_iff, hb]
      exact hf y
    rw [hpre]
    exact hU.isOpen
  · have hb' : b = (false : TwoPoint) := (Bool.eq_false_iff (b := b)).2 hb
    have hpre : f ⁻¹' {b} = Uᶜ := by
      ext y
      rw [Set.mem_preimage, Set.mem_singleton_iff, hb']
      exact (Bool.eq_false_iff (b := f y)).trans (not_congr (hf y))
    rw [hpre]
    exact hU.compl.isOpen

/-- Engelking 6.2.16, the embedding step. A zero-dimensional space `Y` of weight at most `m`
embeds in the Cantor cube `D^m`. The book's argument: take a base of clopen sets indexed by a set
of size at most `m`, use the indicator functions of its members, and apply the diagonal theorem. -/
private theorem isEmbeddableIn_cantorCube_aux (m : Cardinal.{u}) (Y : Type u) [TopologicalSpace Y]
    (hY : IsZeroDimensional Y) (hw : weight Y ≤ m) : IsEmbeddableIn Y (CantorCube m) := by
  classical
  obtain ⟨_, _, B, hB, hcl⟩ := hY
  obtain ⟨B₀, hB₀, hcard, hsub⟩ := exists_isBase_subset_card_le_of_weight_le hw hB
  have hcl₀ : ∀ U ∈ B₀, IsClopen U := fun U hU => hcl U (hsub hU)
  have hle : Cardinal.mk B₀ ≤ Cardinal.mk m.out := hcard.trans (Cardinal.mk_out m).ge
  obtain ⟨ι⟩ := (Cardinal.le_def _ _).1 hle
  -- the member of the base indexed by `s`, or the empty set if `s` is not in the image of `ι`
  let g : m.out → Set Y := Function.extend ι (fun U : B₀ => (U : Set Y)) (fun _ => ∅)
  have hgι : ∀ U : B₀, g (ι U) = U :=
    fun U => ι.injective.extend_apply _ _ _
  have hclopen : ∀ s, IsClopen (g s) := by
    intro s
    by_cases hs : ∃ U : B₀, ι U = s
    · obtain ⟨U, rfl⟩ := hs
      rw [hgι U]
      exact hcl₀ U U.2
    · rw [show g s = ∅ from Function.extend_apply' _ _ _ hs]
      exact isClopen_empty
  -- the indicator functions
  let fam : m.out → Y → TwoPoint := fun s y => if y ∈ g s then true else false
  have hchar : ∀ s y, fam s y = true ↔ y ∈ g s := by
    intro s y
    by_cases h : y ∈ g s
    · have e : fam s y = true := by
        simp [fam, h]
        rfl
      exact ⟨fun _ => h, fun _ => e⟩
    · have e : fam s y = false := by
        simp [fam, h]
        rfl
      exact ⟨fun h' => absurd (e.symm.trans h') Bool.false_ne_true, fun h' => absurd h' h⟩
  have hcont : ∀ s, Continuous (fam s) := fun s =>
    continuous_of_clopen_aux (hclopen s) (fam s) (fun y => hchar s y)
  have hsepc : FamilySeparatesPointsAndClosedSets (Y := fun _ : m.out => TwoPoint) fam := by
    intro x F hF hxF
    obtain ⟨U, hUB, hxU, hUF⟩ := (isBase_iff_forall_isNbhd.1 hB₀).2 x Fᶜ ⟨hF.isOpen_compl, hxF⟩
    have hgU : g (ι ⟨U, hUB⟩) = U := hgι ⟨U, hUB⟩
    have hTrue : ∀ y, y ∈ U → fam (ι ⟨U, hUB⟩) y = true := fun y hy =>
      (hchar _ y).2 (by rw [hgU]; exact hy)
    have hFalse : ∀ y, y ∉ U → fam (ι ⟨U, hUB⟩) y = false := fun y hy =>
      (Bool.eq_false_iff (b := fam (ι ⟨U, hUB⟩) y)).2 (fun h => hy (by
        have hm' := (hchar _ y).1 h
        rwa [hgU] at hm'))
    refine ⟨ι ⟨U, hUB⟩, ?_⟩
    intro hmem
    have hsub0 : fam (ι ⟨U, hUB⟩) '' F ⊆ {false} := by
      rintro _ ⟨y, hyF, rfl⟩
      exact Set.mem_singleton_iff.2 (hFalse y (fun hyU => hUF hyU hyF))
    have h0 := closure_minimal hsub0 isClosed_singleton hmem
    have h1 : fam (ι ⟨U, hUB⟩) x = false := Set.mem_singleton_iff.1 h0
    have h2 : fam (ι ⟨U, hUB⟩) x = true := hTrue x hxU
    rw [h2] at h1
    exact Bool.noConfusion (h1 : (true : Bool) = false)
  have hsep : FamilySeparatesPoints fam := by
    intro x y hxy
    obtain ⟨s, hs⟩ := hsepc x {y} isClosed_singleton (fun h => hxy (Set.mem_singleton_iff.1 h))
    refine ⟨s, fun h => hs ?_⟩
    rw [Set.image_singleton, h]
    exact subset_closure (Set.mem_singleton _)
  unfold IsEmbeddableIn
  exact ⟨diagonalMap fam, isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets
    (Y := fun _ : m.out => TwoPoint) fam hcont hsep hsepc⟩

/-- Engelking 6.2.16. The Cantor cube `D^m` is universal, in the sense of 2.3.D.universal, for the
zero-dimensional spaces of weight `m`, where `m` is an infinite cardinal. -/
theorem cantorCube_isUniversalFor_zeroDimensional (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsUniversalFor (fun (Y : Type u) [TopologicalSpace Y] => IsZeroDimensional Y ∧ weight Y = m)
      (CantorCube m) := by
  have hm0 : m ≠ 0 := (Cardinal.aleph0_pos.trans_le hm).ne'
  have hne : Nonempty m.out := Cardinal.mk_ne_zero_iff.1 (by rw [Cardinal.mk_out]; exact hm0)
  have hTPne : Nonempty TwoPoint := ⟨(false : TwoPoint)⟩
  have hTPfin : Finite TwoPoint := inferInstanceAs (Finite Bool)
  -- the Cantor cube is zero-dimensional: a product of clopen bases of the factors is a clopen base
  have hzd : IsZeroDimensional (CantorCube m) := by
    refine isZeroDimensional_iff.2 ⟨⟨fun _ => (false : TwoPoint)⟩, inferInstance, ?_⟩
    refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
      (isTopologicalBasis_pi (T := fun _ : m.out => {C : Set TwoPoint | IsClopen C})
        (fun _ => zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 inferInstance))
    rintro S ⟨U, F, hU, rfl⟩
    have hU' : ∀ a ∈ F, IsClopen (U a) := fun a ha => hU a ha
    exact ⟨isClosed_set_pi fun a ha => (hU' a (Finset.mem_coe.1 ha)).isClosed,
      isOpen_set_pi F.finite_toSet fun a ha => (hU' a (Finset.mem_coe.1 ha)).isOpen⟩
  have hwULift : weight (ULift.{u} TwoPoint) ≤ m :=
    (weight_le_mk (X := ULift.{u} TwoPoint) isBase_isOpen).trans (Cardinal.mk_le_aleph0.trans hm)
  have hw : weight (CantorCube m) = m := by
    apply le_antisymm
    · -- transfer to the product of `ULift`-copies, which lie in the universe of the index set
      exact (weight_le_of_isEmbedding_aux (Homeomorph.piCongrRight
        (fun _ : m.out => (Homeomorph.ulift.{u, 0} (X := TwoPoint)).symm)).isEmbedding).trans
        (weight_pi_le_of_forall_weight_le hm (fun _ => hwULift) (Cardinal.mk_out m).le)
    · let _inst : TopologicalSpace m.out := ⊥
      have _disc : DiscreteTopology m.out := ⟨rfl⟩
      have hwD : weight m.out ≤ m := by
        have hset : {s : Set m.out | ∃ x, s = {x}} = Set.range (fun x : m.out => ({x} : Set m.out)) :=
          Set.ext fun s => ⟨fun ⟨x, hx⟩ => ⟨x, hx.symm⟩, fun ⟨x, hx⟩ => ⟨x, hx.symm⟩⟩
        have hb : IsBase {s : Set m.out | ∃ x, s = {x}} := by
          rw [hset]
          exact isBase_iff_isTopologicalBasis.2 (by
            rw [← hset]
            exact isTopologicalBasis_singletons m.out)
        exact (weight_le_mk hb).trans (Cardinal.mk_le_of_surjective (f := fun x : m.out =>
          (⟨{x}, x, rfl⟩ : {s : Set m.out | ∃ x, s = {x}})) (fun ⟨s, x, hx⟩ => ⟨x, Subtype.ext hx.symm⟩)
          |>.trans (Cardinal.mk_out m).le)
      obtain ⟨e, he⟩ := isEmbeddableIn_cantorCube_aux m m.out
        (isZeroDimensional_of_discrete_aux m.out) hwD
      obtain ⟨B, hB, hcardB⟩ := exists_isBase_mk_eq_weight (X := CantorCube m)
      -- each point of the discrete space is the preimage of a member of a base of the cube
      have key : ∀ x : m.out, ∃ V : Set (CantorCube m), V ∈ B ∧ e ⁻¹' V = {x} := by
        intro x
        obtain ⟨W, hWo, hWe⟩ := he.isInducing.isOpen_iff.1 (isOpen_discrete ({x} : Set m.out))
        have hxW : e x ∈ W := by
          have hx : x ∈ e ⁻¹' W := by
            rw [hWe]
            exact Set.mem_singleton x
          exact hx
        obtain ⟨V, hVB, hxV, hVW⟩ := (isBase_iff_forall_isNbhd.1 hB).2 (e x) W ⟨hWo, hxW⟩
        refine ⟨V, hVB, ?_⟩
        apply Set.Subset.antisymm
        · intro z hz
          have hzW : z ∈ e ⁻¹' W := Set.preimage_mono hVW hz
          rw [hWe] at hzW
          exact hzW
        · intro z hz
          rw [Set.mem_singleton_iff] at hz
          rw [hz]
          exact hxV
      choose g hgB hgpre using key
      have hinj : Function.Injective g := fun x y hxy => by
        have h : ({x} : Set m.out) = {y} := by
          rw [← hgpre x, ← hgpre y, hxy]
        exact Set.singleton_injective h
      have hle : Cardinal.mk m.out ≤ Cardinal.mk B :=
        Cardinal.mk_le_of_injective (f := fun x => (⟨g x, hgB x⟩ : B)) (fun x y hxy =>
          hinj (congrArg Subtype.val hxy))
      rw [Cardinal.mk_out] at hle
      rw [← hcardB]
      exact hle
  exact ⟨⟨hzd, hw⟩, fun Y _ hY => isEmbeddableIn_cantorCube_aux m Y hY.1 hY.2.le⟩

end Engelking
