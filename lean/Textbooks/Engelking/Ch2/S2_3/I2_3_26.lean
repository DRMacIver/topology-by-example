import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_20
import Engelking.Ch2.S2_3.I2_3_D_indicator_map

open Set Topology

namespace Engelking

universe u

-- LOCAL DEF: the property of being a `T₀`-space of weight exactly `m`. This is the `T₀` analogue
-- of `IsTychonoffOfWeight` (glossary 2.3), used only to state 2.3.26.
/-- Engelking 2.3.26 (auxiliary, LOCAL DEF). `Y` is a `T₀`-space whose weight is exactly `m`. -/
def IsT0OfWeight (m : Cardinal.{u}) : SpaceProperty.{u} :=
  fun (Y : Type u) [TopologicalSpace Y] => T0Space Y ∧ weight Y = m

/-! ### The two-point space `F` -/

theorem alex_isOpen_zero : IsOpen ({alexZero} : Set AlexandroffF) :=
  isOpen_alexandroffF_iff.2 (Or.inr (Or.inl rfl))

theorem alex_zero_ne_one : alexZero ≠ alexOne := fun h => Bool.noConfusion h

theorem alex_eq_one_of_ne_zero {z : AlexandroffF} (h : z ≠ alexZero) : z = alexOne := by
  cases z
  · exact absurd rfl h
  · rfl

theorem alex_isClosed_one : IsClosed ({alexOne} : Set AlexandroffF) := by
  rw [← isOpen_compl_iff]
  have h : ({alexOne} : Set AlexandroffF)ᶜ = {alexZero} := by
    ext z
    simp only [mem_compl_iff, mem_singleton_iff]
    constructor
    · intro h
      cases z
      · rfl
      · exact absurd rfl h
    · intro h
      rw [h]
      exact alex_zero_ne_one
  rw [h]
  exact alex_isOpen_zero

theorem alex_eq_univ_of_isOpen_of_one_mem {U : Set AlexandroffF} (hU : IsOpen U)
    (h : alexOne ∈ U) : U = univ := by
  rcases isOpen_alexandroffF_iff.1 hU with rfl | rfl | rfl
  · simp at h
  · exact absurd (Set.mem_singleton_iff.1 h) alex_zero_ne_one.symm
  · rfl

instance alexandroffF_t0Space : T0Space AlexandroffF where
  t0 := by
    intro x y h
    have h' := inseparable_iff_forall_isOpen.1 h {alexZero} alex_isOpen_zero
    cases x <;> cases y
    · rfl
    · exact (alex_zero_ne_one (Set.mem_singleton_iff.1 (h'.1 (Set.mem_singleton _))).symm).elim
    · exact (alex_zero_ne_one (Set.mem_singleton_iff.1 (h'.2 (Set.mem_singleton _))).symm).elim
    · rfl

theorem indicatorMap_apply_of_mem {X : Type*} {U : Set X} {x : X} (h : x ∈ U) :
    indicatorMap U x = alexZero := by
  simp [indicatorMap, h]

theorem indicatorMap_apply_of_not_mem {X : Type*} {U : Set X} {x : X} (h : x ∉ U) :
    indicatorMap U x = alexOne := by
  simp [indicatorMap, h]

/-- Indicator maps are continuous on open sets, with `F` as the target. -/
theorem continuous_indicatorMap_of_isOpen' {Y : Type*} [TopologicalSpace Y] {U : Set Y}
    (hU : IsOpen U) : Continuous (indicatorMap U) := by
  refine continuous_def.2 fun S hS => ?_
  rcases isOpen_alexandroffF_iff.1 hS with rfl | rfl | rfl
  · rw [preimage_empty]
    exact isOpen_empty
  · have h : indicatorMap U ⁻¹' {alexZero} = U := by
      ext y
      by_cases hy : y ∈ U
      · rw [Set.mem_preimage, indicatorMap_apply_of_mem hy, Set.mem_singleton_iff]
        exact iff_of_true rfl hy
      · rw [Set.mem_preimage, indicatorMap_apply_of_not_mem hy, Set.mem_singleton_iff]
        exact iff_of_false alex_zero_ne_one.symm hy
    rw [h]
    exact hU
  · rw [preimage_univ]
    exact isOpen_univ

/-! ### Bases -/

theorem exists_mem_base_subset {Y : Type*} [TopologicalSpace Y] {B : Set (Set Y)} (hB : IsBase B)
    {W : Set Y} (hW : IsOpen W) {x : Y} (hx : x ∈ W) : ∃ U ∈ B, x ∈ U ∧ U ⊆ W := by
  obtain ⟨A, hA, hWA⟩ := hB.2 W hW ⟨x, hx⟩
  have hx' : x ∈ ⋃₀ A := hWA ▸ hx
  obtain ⟨U, hUA, hxU⟩ := mem_sUnion.1 hx'
  exact ⟨U, hA hUA, hxU, by rw [hWA]; exact subset_sUnion_of_mem hUA⟩

/-- The family of cylinders `{x | x a = 0 for all a ∈ J}`, with `J` a finite set of indices. -/
def cylinderFamilyF (ι : Type u) : Set (Set (ι → AlexandroffF)) :=
  Set.range fun J : Finset ι => {x : ι → AlexandroffF | ∀ a ∈ J, x a = alexZero}

theorem isBase_cylinderFamilyF (ι : Type u) : IsBase (cylinderFamilyF ι) := by
  classical
  unfold cylinderFamilyF
  refine isBase_iff_isTopologicalBasis.2 (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_)
  · rintro _ ⟨J, rfl⟩
    have h : {x : ι → AlexandroffF | ∀ a ∈ J, x a = alexZero} =
        ⋂ a ∈ J, (fun x : ι → AlexandroffF => x a) ⁻¹' {alexZero} := by
      ext x
      simp
    show IsOpen {x : ι → AlexandroffF | ∀ a ∈ J, x a = alexZero}
    rw [h]
    exact isOpen_biInter_finset fun a _ =>
      (alex_isOpen_zero.preimage (continuous_apply a) :
        IsOpen ((fun x : ι → AlexandroffF => x a) ⁻¹' {alexZero}))
  · intro x V hxV hV
    obtain ⟨I, v, hv, hsub⟩ := isOpen_pi_iff.1 hV x hxV
    refine ⟨{y | ∀ a ∈ I.filter (fun a => x a = alexZero), y a = alexZero},
      ⟨I.filter (fun a => x a = alexZero), rfl⟩, ?_, ?_⟩
    · intro a ha
      exact (Finset.mem_filter.1 ha).2
    · intro y hy
      have hy' : ∀ a ∈ I.filter (fun a => x a = alexZero), y a = alexZero := hy
      refine hsub (Set.mem_pi.2 fun a ha => ?_)
      have haI : a ∈ I := Finset.mem_coe.1 ha
      by_cases hxa : x a = alexZero
      · have haJ : a ∈ I.filter (fun a => x a = alexZero) := Finset.mem_filter.2 ⟨haI, hxa⟩
        have hya : y a = x a := by rw [hy' a haJ, hxa]
        rw [hya]
        exact (hv a haI).2
      · have h1 : x a = alexOne := alex_eq_one_of_ne_zero hxa
        have hmem : alexOne ∈ v a := h1 ▸ (hv a haI).2
        rw [alex_eq_univ_of_isOpen_of_one_mem (hv a haI).1 hmem]
        exact mem_univ _

/-- The cylinder family indexed by a set of cardinality `m` has cardinality at most `m`. -/
theorem card_cylinderFamilyF_le (ι : Type u) [Infinite ι] : Cardinal.mk (cylinderFamilyF ι) ≤ Cardinal.mk ι := by
  unfold cylinderFamilyF
  exact Cardinal.mk_range_le.trans (le_of_eq (Cardinal.mk_finset_of_infinite ι))

/-- Any base of `F^ι` has cardinality at least `|ι|`: the basic set for the point with a single
`0` at `s` lies inside the coordinate set `{x | x s = 0}`, and these are pairwise distinct. -/
theorem card_le_card_of_isBase {ι : Type u} {B : Set (Set (ι → AlexandroffF))} (hB : IsBase B) :
    Cardinal.mk ι ≤ Cardinal.mk B := by
  classical
  let p : ι → (ι → AlexandroffF) := fun s t => if t = s then alexZero else alexOne
  have hO : ∀ s : ι, IsOpen {x : ι → AlexandroffF | x s = alexZero} := fun s =>
    (alex_isOpen_zero.preimage (continuous_apply s) :
      IsOpen ((fun x : ι → AlexandroffF => x s) ⁻¹' {alexZero}))
  have hex : ∀ s : ι, ∃ U ∈ B, p s ∈ U ∧ U ⊆ {x : ι → AlexandroffF | x s = alexZero} :=
    fun s => exists_mem_base_subset hB (hO s) (by simp [p] : p s ∈ {x : ι → AlexandroffF | x s = alexZero})
  choose g hgB hgp hgsub using hex
  refine Cardinal.mk_le_of_injective (f := fun s => (⟨g s, hgB s⟩ : B)) ?_
  intro s t hst
  have hst' : g s = g t := congrArg Subtype.val hst
  by_contra hne
  have ht : t ≠ s := fun h => hne h.symm
  have hmem : p s ∈ g t := hst' ▸ hgp s
  have h4 : p s t = alexZero := hgsub t hmem
  simp [p, ht, alexZero, alexOne] at h4

/-! ### The Alexandroff cube has weight `m` -/

theorem isT0OfWeight_alexandroffCube_aux (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    weight (AlexandroffCube m) = m := by
  have hinf : Infinite m.out := Cardinal.infinite_iff.2 (by rw [Cardinal.mk_out]; exact hm)
  apply le_antisymm
  · refine weight_le_iff.2 ⟨cylinderFamilyF m.out, isBase_cylinderFamilyF m.out, ?_⟩
    exact (card_cylinderFamilyF_le m.out).trans (le_of_eq (Cardinal.mk_out m))
  · refine le_csInf ⟨_, {U | IsOpen U}, isBase_isOpen, rfl⟩ ?_
    rintro κ ⟨B, hB, rfl⟩
    have h := card_le_card_of_isBase (ι := m.out) hB
    rwa [Cardinal.mk_out] at h

/-- The Alexandroff cube `F^m` is a `T₀`-space of weight `m`. -/
theorem isT0OfWeight_alexandroffCube (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsT0OfWeight m (AlexandroffCube m) :=
  ⟨inferInstance, isT0OfWeight_alexandroffCube_aux m hm⟩

/-! ### Embedding a space via the indicator maps of a base of size `m` -/

/-- If `B` is a base of `Y` and the sets `V j` run through `B`, then the map `y ↦ (indicator of
`V j` at `y`)_j` is a homeomorphic embedding into `F^ι`. -/
theorem isEmbedding_indicator {Y : Type u} [TopologicalSpace Y] [T0Space Y] {B : Set (Set Y)}
    (hB : IsBase B) {ι : Type u} (V : ι → Set Y) (hVB : ∀ j, V j ∈ B)
    (hV : ∀ U ∈ B, ∃ j, V j = U) :
    IsEmbedding (fun (y : Y) (j : ι) => indicatorMap (V j) y) := by
  have hcont : ∀ j, Continuous (indicatorMap (V j)) := fun j =>
    continuous_indicatorMap_of_isOpen' (hB.1 _ (hVB j))
  have hsepPt : ∀ x y : Y, x ≠ y → ∃ j, indicatorMap (V j) x ≠ indicatorMap (V j) y := by
    intro x y hxy
    obtain ⟨W, hW, hxor⟩ := (t0Space_iff_exists_isOpen_xor_mem Y).1 ‹T0Space Y› hxy
    rcases hxor with ⟨hxW, hyW⟩ | ⟨hyW, hxW⟩
    · obtain ⟨U, hU, hxU, hUW⟩ := exists_mem_base_subset hB hW hxW
      obtain ⟨j, rfl⟩ := hV U hU
      refine ⟨j, ?_⟩
      rw [indicatorMap_apply_of_mem hxU, indicatorMap_apply_of_not_mem (fun h => hyW (hUW h))]
      exact alex_zero_ne_one
    · obtain ⟨U, hU, hyU, hUW⟩ := exists_mem_base_subset hB hW hyW
      obtain ⟨j, rfl⟩ := hV U hU
      refine ⟨j, ?_⟩
      rw [indicatorMap_apply_of_mem hyU, indicatorMap_apply_of_not_mem (fun h => hxW (hUW h))]
      exact alex_zero_ne_one.symm
  have hsepCl : ∀ (x : Y) (F : Set Y), IsClosed F → x ∉ F →
      ∃ j, indicatorMap (V j) x ∉ closure (indicatorMap (V j) '' F) := by
    intro x F hF hxF
    obtain ⟨U, hU, hxU, hUsub⟩ := exists_mem_base_subset hB hF.isOpen_compl hxF
    obtain ⟨j, rfl⟩ := hV U hU
    refine ⟨j, ?_⟩
    rw [indicatorMap_apply_of_mem hxU]
    have hsub : indicatorMap (V j) '' F ⊆ {alexOne} := by
      rintro _ ⟨z, hz, rfl⟩
      exact mem_singleton_iff.2 (indicatorMap_apply_of_not_mem (fun hzU => hUsub hzU hz))
    intro hmem
    exact alex_zero_ne_one (mem_singleton_iff.1 (closure_minimal hsub alex_isClosed_one hmem))
  have hcontg : Continuous (fun (y : Y) (j : ι) => indicatorMap (V j) y) :=
    continuous_pi fun j => hcont j
  have hinj : Function.Injective (fun (y : Y) (j : ι) => indicatorMap (V j) y) := by
    intro x y hxy
    by_contra hne
    obtain ⟨j, hj⟩ := hsepPt x y hne
    exact hj (congrFun hxy j)
  have hind : ‹TopologicalSpace Y› = TopologicalSpace.induced
      (fun (y : Y) (j : ι) => indicatorMap (V j) y) inferInstance := by
    ext U
    rw [isOpen_induced_iff]
    constructor
    · intro hU
      have key : ∀ x ∈ U, ∃ W : Set (ι → AlexandroffF), IsOpen W ∧
          (fun (y : Y) (j : ι) => indicatorMap (V j) y) x ∈ W ∧
          ∀ z, (fun (y : Y) (j : ι) => indicatorMap (V j) y) z ∈ W → z ∈ U := by
        intro x hx
        obtain ⟨j, hj⟩ := hsepCl x Uᶜ hU.isClosed_compl (fun h => h hx)
        refine ⟨{p | p j ∉ closure (indicatorMap (V j) '' Uᶜ)}, ?_, hj, ?_⟩
        · exact (isClosed_closure.isOpen_compl).preimage (continuous_apply j)
        · intro z hz
          by_contra hzU
          exact hz (subset_closure ⟨z, hzU, rfl⟩)
      choose! W hWo hxW hWU using key
      refine ⟨⋃ x ∈ U, W x, isOpen_biUnion fun x hx => hWo x hx, ?_⟩
      ext z
      constructor
      · intro hz
        simp only [mem_preimage, mem_iUnion] at hz
        obtain ⟨x, hx, hzW⟩ := hz
        exact hWU x hx z hzW
      · intro hz
        simp only [mem_preimage, mem_iUnion]
        exact ⟨z, hz, hxW z hz⟩
    · rintro ⟨W, hW, rfl⟩
      exact hcontg.isOpen_preimage W hW
  exact ⟨⟨hind⟩, hinj⟩

/-- Engelking 2.3.26. For an infinite cardinal `m`, the Alexandroff cube `F^m` is universal for
the `T₀`-spaces of weight `m`: it is itself such a space, and every such space embeds in it. -/
theorem alexandroffCube_isUniversalFor (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsUniversalFor (IsT0OfWeight m) (AlexandroffCube m) := by
  refine ⟨isT0OfWeight_alexandroffCube m hm, fun Y _ hY => ?_⟩
  obtain ⟨hT0, hw⟩ : T0Space Y ∧ weight Y = m := hY
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hBm : Cardinal.mk B = m := hcard.trans hw
  have hiso : Cardinal.mk m.out = Cardinal.mk B := by rw [Cardinal.mk_out, hBm]
  obtain ⟨e⟩ := Cardinal.eq.1 hiso
  refine ⟨fun y j => indicatorMap ((e j).1) y, ?_⟩
  exact isEmbedding_indicator hB (fun j => (e j).1) (fun j => (e j).2)
    (fun U hU => ⟨e.symm ⟨U, hU⟩, by simp⟩)

end Engelking
