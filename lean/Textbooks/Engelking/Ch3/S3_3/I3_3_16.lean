import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_4.I1_4_17
import Engelking.Ch2.S2_3.I2_3_36
import Engelking.Ch3.S3_3.I3_3_7

open Set Topology

namespace Engelking

universe u

/-! ### Helpers on the spaces `A(𝔪)` (as in 3.1.25.c) -/

private theorem aSpace_compact (m : Cardinal.{u}) : CompactSpace (ASpace m) := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcov => ?_⟩
  obtain ⟨i0, hi0⟩ := mem_iUnion.1 (hcov (mem_univ (none : ASpace m)))
  have hfin : (U i0)ᶜ.Finite := by
    rcases (isOpen_aSpace_iff m (U i0)).1 (hU i0) with h | h
    · exact absurd hi0 h
    · exact h
  choose g hg using fun x : ASpace m => mem_iUnion.1 (hcov (mem_univ x))
  refine ⟨insert i0 (hfin.toFinset.image g), fun x _ => ?_⟩
  by_cases hx : x ∈ U i0
  · exact mem_iUnion₂.2 ⟨i0, Finset.mem_insert_self _ _, hx⟩
  · have hxF : x ∈ hfin.toFinset := (Set.Finite.mem_toFinset hfin).2 hx
    exact mem_iUnion₂.2 ⟨g x, Finset.mem_insert_of_mem (Finset.mem_image_of_mem g hxF), hg x⟩

private theorem aSpace_t2 (m : Cardinal.{u}) : T2Space (ASpace m) := by
  refine ⟨fun x y hxy => ?_⟩
  by_cases hx : x = none
  · subst hx
    have hy : y ≠ none := fun h => hxy h.symm
    have hOu : IsOpen ({y}ᶜ : Set (ASpace m)) :=
      (isOpen_aSpace_iff m _).2 (Or.inr (by rw [compl_compl]; exact finite_singleton y))
    have hOv : IsOpen ({y} : Set (ASpace m)) :=
      (isOpen_aSpace_iff m _).2 (Or.inl fun h => hy (mem_singleton_iff.1 h).symm)
    exact ⟨{y}ᶜ, {y}, hOu, hOv, mem_compl_singleton_iff.2 (fun h => hy (mem_singleton_iff.1 h).symm),
      mem_singleton y, disjoint_compl_left⟩
  · have hOu : IsOpen ({x} : Set (ASpace m)) :=
      (isOpen_aSpace_iff m _).2 (Or.inl fun h => hx (mem_singleton_iff.1 h).symm)
    have hOv : IsOpen ({x}ᶜ : Set (ASpace m)) :=
      (isOpen_aSpace_iff m _).2 (Or.inr (by rw [compl_compl]; exact finite_singleton x))
    exact ⟨{x}, {x}ᶜ, hOu, hOv, mem_singleton x, mem_compl_singleton_iff.2 hxy.symm,
      disjoint_compl_right⟩

private instance instT2ASpace (m : Cardinal.{u}) : T2Space (ASpace m) := aSpace_t2 m

private instance instCompactASpace (m : Cardinal.{u}) : CompactSpace (ASpace m) :=
  aSpace_compact m

private theorem aSpace_isOpen_singleton_of_ne {m : Cardinal.{u}} {z : ASpace m} (hz : z ≠ none) :
    IsOpen ({z} : Set (ASpace m)) :=
  (isOpen_aSpace_iff m _).2 (Or.inl fun h => hz (Set.mem_singleton_iff.1 h).symm)

private theorem aSpace_isOpen_compl_singleton {m : Cardinal.{u}} (z : ASpace m) :
    IsOpen ({z}ᶜ : Set (ASpace m)) := by
  by_cases hz : z = none
  · subst hz
    exact (isOpen_aSpace_iff m _).2 (Or.inl fun h => h (Set.mem_singleton _))
  · exact (isOpen_aSpace_iff m _).2 (Or.inr (by rw [compl_compl]; exact Set.finite_singleton z))

/-- Auxiliary: a locally compact space in the sense of the Hausdorff-closure definition, from the
Mathlib notion for a Hausdorff space. -/
private theorem isLocallyCompactSpace_of_locallyCompactSpace {X : Type u} [TopologicalSpace X]
    [T2Space X] [LocallyCompactSpace X] : IsLocallyCompactSpace X := by
  intro x
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds x
  have hsub : closure (interior K) ⊆ K := closure_minimal interior_subset hK.isClosed
  refine ⟨interior K, ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 hKn⟩, ?_⟩
  exact ⟨inferInstance, isCompact_iff_compactSpace.1 (hK.of_isClosed_subset isClosed_closure hsub)⟩

/-- Auxiliary: a locally compact space (Engelking's sense) is weakly locally compact in Mathlib's
sense. -/
private theorem weaklyLocallyCompact_of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X]
    (h : IsLocallyCompactSpace X) : WeaklyLocallyCompactSpace X := by
  refine ⟨fun x => ?_⟩
  obtain ⟨U, hU, hc⟩ := h x
  obtain ⟨hUo, hUx⟩ : IsOpen U ∧ x ∈ U := hU
  exact ⟨closure U, isCompact_iff_compactSpace.2 (show T2Space _ ∧ CompactSpace _ from hc).2,
    Filter.mem_of_superset (hUo.mem_nhds hUx) subset_closure⟩

/-! ### The quotient ℝ/N of Example 1.4.17 -/

/-- Engelking 3.3.16. The map `f : ℝ → Y` of Example 1.4.17 is onto `Y`. -/
theorem example1417Map_surjective : Function.Surjective example1417Map := by
  intro b
  rcases b with _ | ⟨x, hx⟩
  · exact ⟨1, example1417Map_of_mem (show (1 : ℝ) ∈ posIntegers from ⟨1, Nat.one_pos, by norm_num⟩)⟩
  · exact ⟨x, example1417Map_of_not_mem hx⟩

/-- Engelking 3.3.16. The map `f : ℝ → Y` of Example 1.4.17 is a closed mapping. -/
theorem isClosedMapping_example1417Map : IsClosedMapping example1417Map :=
  example1417Map_isClosedMapping

/-- Engelking 3.3.16. In Example 1.4.17 the map `f` identifies exactly the points of the set `N`
of positive integers to one point, and it keeps every other point apart. -/
theorem example1417Map_eq_iff (x y : ℝ) :
    example1417Map x = example1417Map y ↔ x = y ∨ (x ∈ posIntegers ∧ y ∈ posIntegers) := by
  constructor
  · intro h
    by_cases hx : x ∈ posIntegers <;> by_cases hy : y ∈ posIntegers
    · exact Or.inr ⟨hx, hy⟩
    · rw [example1417Map_of_mem hx, example1417Map_of_not_mem hy] at h
      simp at h
    · rw [example1417Map_of_not_mem hx, example1417Map_of_mem hy] at h
      simp at h
    · rw [example1417Map_of_not_mem hx, example1417Map_of_not_mem hy] at h
      exact Or.inl (congrArg Subtype.val (Option.some_injective _ h))
  · rintro (rfl | ⟨hx, hy⟩)
    · rfl
    · rw [example1417Map_of_mem hx, example1417Map_of_mem hy]

/-- Engelking 3.3.16. In Example 1.4.17 the map `f` is a quotient mapping, so `Y` is the quotient
space `ℝ/N` obtained by identifying `N` to a point. -/
theorem isQuotientMapping_example1417Map : IsQuotientMapping example1417Map := by
  obtain ⟨hc, hcl⟩ := isClosedMapping_iff.1 isClosedMapping_example1417Map
  exact isQuotientMapping_iff.2 ⟨hc, hcl.isQuotientMap hc example1417Map_surjective⟩

/-- Engelking 3.3.16. The space `Y` of Example 1.4.17 has no countable base at the point `y₀`. -/
theorem not_exists_countable_isBaseAt_example1417 :
    ¬ ∃ B : Set (Set Example1417Space),
      IsBaseAt (show Example1417Space from none) B ∧ B.Countable := by
  rintro ⟨B, hB, hc⟩
  exact not_isBaseAt_y0_example1417_of_countable _ rfl B hc hB

/-- Engelking 3.3.16. The space `Y` of Example 1.4.17 is not locally compact. This follows from
Corollary 3.3.7 and the failure of a countable base at `y₀`. -/
theorem not_isLocallyCompactSpace_example1417 : ¬ IsLocallyCompactSpace Example1417Space := by
  intro h
  have hcont : Continuous example1417Map := continuous_coinduced_rng
  have hw := weight_le_weight_of_isLocallyCompactSpace_of_isContinuousImage (X := ℝ)
    (Y := Example1417Space) h ⟨example1417Map, hcont, example1417Map_surjective⟩
  rw [weight_real_eq_aleph0] at hw
  exact absurd hw (not_le.2 aleph0_lt_weight_example1417)

/-! ### Identifying a closed subset of the space Z of Example 2.3.36 to a point -/

/-- Engelking 3.3.16 (local construction). The subspace `Z = A(ℵ₀) × A(𝔠) \ {(x₀, y₀)}` of
Example 2.3.36, where `x₀` and `y₀` are the accumulation points (`none`). -/
-- LOCAL DEF
def exampleZSet : Set (ASpace Cardinal.aleph0 × ASpace Cardinal.continuum) :=
  {p | ¬ (p.1 = none ∧ p.2 = none)}

/-- Engelking 3.3.16 (local construction). The closed subset `A = (X \ {x₀}) × {y₀}` of `Z`
from the proof in Example 2.3.36. -/
-- LOCAL DEF
def exampleZA : Set ↥exampleZSet := {z | z.1.2 = none}

/-- Auxiliary: `Z` is an open subset of the product, its complement being the single point
`(x₀, y₀)`. -/
private theorem isOpen_exampleZSet : IsOpen exampleZSet := by
  have h : exampleZSet =
      (fun p : ASpace Cardinal.aleph0 × ASpace Cardinal.continuum => p.1) ⁻¹'
          ({none} : Set (ASpace Cardinal.aleph0))ᶜ ∪
        (fun p : ASpace Cardinal.aleph0 × ASpace Cardinal.continuum => p.2) ⁻¹'
          ({none} : Set (ASpace Cardinal.continuum))ᶜ := by
    ext ⟨a, b⟩
    simp only [exampleZSet, Set.mem_ofPred_eq, Set.mem_union, Set.mem_preimage, Set.mem_compl_iff]
    tauto
  rw [h]
  exact ((aSpace_isOpen_compl_singleton _).preimage continuous_fst).union
    ((aSpace_isOpen_compl_singleton _).preimage continuous_snd)

/-- Auxiliary: `A` is closed in `Z`. -/
private theorem closed_exampleZA_aux : IsClosed exampleZA := by
  have hsing : IsClosed ({none} : Set (ASpace Cardinal.continuum)) := isClosed_singleton
  exact hsing.preimage (continuous_snd.comp continuous_subtype_val)

/-- Auxiliary: any point of `Z` outside `A` is separated from `A` by open sets of `Z`. -/
private theorem sep_of_not_mem_A {z : ↥exampleZSet} (hz : z ∉ exampleZA) :
    ∃ U V : Set ↥exampleZSet, IsOpen U ∧ IsOpen V ∧ exampleZA ⊆ U ∧ z ∈ V ∧ Disjoint U V := by
  have hb : z.1.2 ≠ none := fun h => hz h
  have hcont : Continuous (fun w : ↥exampleZSet => w.1.2) := continuous_snd.comp continuous_subtype_val
  refine ⟨{w | w.1.2 ≠ z.1.2}, {w | w.1.2 = z.1.2},
    (aSpace_isOpen_compl_singleton z.1.2).preimage hcont,
    (aSpace_isOpen_singleton_of_ne hb).preimage hcont, ?_, rfl, ?_⟩
  · intro w hw
    have hw' : w.1.2 = none := hw
    show w.1.2 ≠ z.1.2
    intro h
    exact hb (h.symm.trans hw')
  · exact Set.disjoint_left.2 fun w h1 h2 => h1 h2

/-- Auxiliary: the set `A` is saturated when it lies in the set.-/
private theorem sat_of_subset {U : Set ↥exampleZSet} (hU : exampleZA ⊆ U) :
    ∀ z w : ↥exampleZSet, collapseSetoid exampleZA z w → z ∈ U → w ∈ U := by
  intro z w h hz
  rcases collapseSetoid_rel.1 h with rfl | ⟨-, hw⟩
  · exact hz
  · exact hU hw

/-- Auxiliary: a set disjoint from `A` is saturated. -/
private theorem sat_of_disjoint {U : Set ↥exampleZSet} (hU : ∀ z ∈ U, z ∉ exampleZA) :
    ∀ z w : ↥exampleZSet, collapseSetoid exampleZA z w → z ∈ U → w ∈ U := by
  intro z w h hz
  rcases collapseSetoid_rel.1 h with rfl | ⟨hzA, -⟩
  · exact hz
  · exact absurd hzA (hU z hz)

/-- Auxiliary: the quotient map `Z → Z/A`. -/
private noncomputable abbrev qZ : ↥exampleZSet → collapseSpace exampleZA :=
  Quotient.mk (collapseSetoid exampleZA)

/-- Auxiliary: a saturated set is the full preimage of its image. -/
private theorem preimage_image_of_sat {U : Set ↥exampleZSet}
    (hsat : ∀ z w : ↥exampleZSet, collapseSetoid exampleZA z w → z ∈ U → w ∈ U) :
    qZ ⁻¹' (qZ '' U) = U := by
  ext w
  constructor
  · rintro ⟨z, hz, hzw⟩
    exact hsat z w (Quotient.exact hzw) hz
  · intro hw
    exact ⟨w, hw, rfl⟩

/-- Auxiliary: the image of a saturated open set is open. -/
private theorem isOpen_image_qZ {U : Set ↥exampleZSet} (hU : IsOpen U)
    (hsat : ∀ z w : ↥exampleZSet, collapseSetoid exampleZA z w → z ∈ U → w ∈ U) :
    IsOpen (qZ '' U) := by
  have hc : IsCoinducing qZ := ((isQuotientMap_iff qZ).1 isQuotientMap_quotient_mk').1
  exact hc.isOpen_preimage.1 (by rw [preimage_image_of_sat hsat]; exact hU)

/-- Auxiliary: the images of disjoint sets, one of which is saturated, are disjoint. -/
private theorem disjoint_image_qZ {U V : Set ↥exampleZSet} (hUV : Disjoint U V)
    (hsat : ∀ z w : ↥exampleZSet, collapseSetoid exampleZA z w → z ∈ U → w ∈ U) :
    Disjoint (qZ '' U) (qZ '' V) := by
  rw [Set.disjoint_left]
  rintro _ ⟨z, hz, rfl⟩ ⟨w, hw, hzw⟩
  exact Set.disjoint_left.1 hUV (hsat z w (Quotient.exact hzw).symm hz) hw

/-- Auxiliary: the non-separation of `A` and `B` in `Z`, the core of the example (as in 2.3.36,
for the spaces `A(ℵ₀)` and `A(𝔠)`). -/
private theorem not_separate_AB :
    ¬ ∃ U V : Set ↥exampleZSet, IsOpen U ∧ IsOpen V ∧ exampleZA ⊆ U ∧
      {z : ↥exampleZSet | z.1.1 = none} ⊆ V ∧ Disjoint U V := by
  rintro ⟨U, V, hU, hV, hAU, hBV, hUV⟩
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hV
  have hA : ∀ s : DiscreteSpace Cardinal.aleph0,
      ∃ (u : Set (ASpace Cardinal.aleph0)) (v : Set (ASpace Cardinal.continuum)),
        IsOpen u ∧ IsOpen v ∧ (some s : ASpace Cardinal.aleph0) ∈ u ∧
          (none : ASpace Cardinal.continuum) ∈ v ∧ u ×ˢ v ⊆ O := by
    intro s
    have hz : ((some s : ASpace Cardinal.aleph0), (none : ASpace Cardinal.continuum)) ∈ exampleZSet :=
      fun h => Option.some_ne_none _ h.1
    exact isOpen_prod_iff.1 hO _ _ (hAU (show (⟨_, hz⟩ : ↥exampleZSet) ∈ exampleZA from rfl))
  choose u v hu hv hsu hnv hsub using hA
  have hcof : ∀ s, (v s)ᶜ.Finite := fun s =>
    ((isOpen_aSpace_iff _ (v s)).1 (hv s)).resolve_left (fun h => h (hnv s))
  have : Countable (DiscreteSpace Cardinal.aleph0) :=
    Cardinal.mk_le_aleph0_iff.1 (mk_discreteSpace _).le
  have hbad : ∀ s, {t : DiscreteSpace Cardinal.continuum |
      (some t : ASpace Cardinal.continuum) ∉ v s}.Finite :=
    fun s => (hcof s).preimage (Option.some_injective _).injOn
  have hcount : (⋃ s, {t : DiscreteSpace Cardinal.continuum |
      (some t : ASpace Cardinal.continuum) ∉ v s}).Countable :=
    Set.countable_iUnion fun s => (hbad s).countable
  obtain ⟨y, hy⟩ : ∃ y : DiscreteSpace Cardinal.continuum, y ∉ ⋃ s, {t : DiscreteSpace Cardinal.continuum |
      (some t : ASpace Cardinal.continuum) ∉ v s} := by
    by_contra hcon
    push Not at hcon
    have huniv : (Set.univ : Set (DiscreteSpace Cardinal.continuum)).Countable :=
      Set.Countable.mono (fun t _ => hcon t) hcount
    rw [Set.countable_univ_iff] at huniv
    have hle := Cardinal.mk_le_aleph0_iff.2 huniv
    rw [mk_discreteSpace] at hle
    exact absurd hle (not_le.2 Cardinal.aleph0_lt_continuum)
  have hvy : ∀ s, (some y : ASpace Cardinal.continuum) ∈ v s := fun s => by
    by_contra h
    exact hy (Set.mem_iUnion.2 ⟨s, h⟩)
  have hO1 : ∀ s, ((some s : ASpace Cardinal.aleph0), (some y : ASpace Cardinal.continuum)) ∈ O :=
    fun s => hsub s (Set.mk_mem_prod (hsu s) (hvy s))
  have hzB : ((none : ASpace Cardinal.aleph0), (some y : ASpace Cardinal.continuum)) ∈ exampleZSet :=
    fun h => Option.some_ne_none _ h.2
  obtain ⟨u', v', hu', hv', hinf, hyy, hsub'⟩ :=
    isOpen_prod_iff.1 hO' _ _ (hBV (show (⟨_, hzB⟩ : ↥exampleZSet) ∈
      {z : ↥exampleZSet | z.1.1 = none} from rfl))
  have hfin : (u')ᶜ.Finite := ((isOpen_aSpace_iff _ u').1 hu').resolve_left (fun h => h hinf)
  obtain ⟨s, hs⟩ : ∃ s : DiscreteSpace Cardinal.aleph0, (some s : ASpace Cardinal.aleph0) ∈ u' := by
    by_contra hcon
    push Not at hcon
    have : Infinite (DiscreteSpace Cardinal.aleph0) :=
      Cardinal.infinite_iff.2 (mk_discreteSpace _).ge
    have hfin' : (Set.univ : Set (DiscreteSpace Cardinal.aleph0)).Finite :=
      (hfin.preimage (Option.some_injective _).injOn).subset fun s _ => hcon s
    exact Set.infinite_univ hfin'
  have hO2 : ((some s : ASpace Cardinal.aleph0), (some y : ASpace Cardinal.continuum)) ∈ O' :=
    hsub' (Set.mk_mem_prod hs hyy)
  have hzZ : ((some s : ASpace Cardinal.aleph0), (some y : ASpace Cardinal.continuum)) ∈ exampleZSet :=
    fun h => Option.some_ne_none _ h.1
  exact Set.disjoint_left.1 hUV (show (⟨_, hzZ⟩ : ↥exampleZSet) ∈ Subtype.val ⁻¹' O from hO1 s)
    (show (⟨_, hzZ⟩ : ↥exampleZSet) ∈ Subtype.val ⁻¹' O' from hO2)

/-- Auxiliary: the quotient `Z/A` is Hausdorff. -/
private theorem t2_collapse_exampleZA : T2Space (collapseSpace exampleZA) := by
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨p, rfl⟩ := Quotient.exists_rep x
  obtain ⟨p', rfl⟩ := Quotient.exists_rep y
  by_cases hpA : p ∈ exampleZA <;> by_cases hpA' : p' ∈ exampleZA
  · exact absurd (Quotient.sound (collapseSetoid_rel.2 (Or.inr ⟨hpA, hpA'⟩))) hxy
  · obtain ⟨U, V, hU, hV, hAU, hpV, hUV⟩ := sep_of_not_mem_A hpA'
    exact ⟨_, _, isOpen_image_qZ hU (sat_of_subset hAU),
      isOpen_image_qZ hV (sat_of_disjoint (fun z hz hzA => Set.disjoint_left.1 hUV (hAU hzA) hz)),
      ⟨p, hAU hpA, rfl⟩, ⟨p', hpV, rfl⟩, disjoint_image_qZ hUV (sat_of_subset hAU)⟩
  · obtain ⟨U, V, hU, hV, hAU, hpV, hUV⟩ := sep_of_not_mem_A hpA
    exact ⟨_, _, isOpen_image_qZ hV (sat_of_disjoint (fun z hz hzA => Set.disjoint_left.1 hUV (hAU hzA) hz)),
      isOpen_image_qZ hU (sat_of_subset hAU),
      ⟨p, hpV, rfl⟩, ⟨p', hAU hpA', rfl⟩, disjoint_image_qZ hUV.symm
        (sat_of_disjoint (fun z hz hzA => Set.disjoint_left.1 hUV (hAU hzA) hz))⟩
  · have hne : p ≠ p' := fun h => hxy (congrArg _ h)
    obtain ⟨U0, V0, hU0, hV0, hp, hp', hUV0⟩ := t2_separation hne
    have hAc : IsOpen (exampleZAᶜ) := closed_exampleZA_aux.isOpen_compl
    exact ⟨_, _, isOpen_image_qZ (hU0.inter hAc) (sat_of_disjoint (fun z hz => hz.2)),
      isOpen_image_qZ (hV0.inter hAc) (sat_of_disjoint (fun z hz => hz.2)),
      ⟨p, ⟨hp, hpA⟩, rfl⟩, ⟨p', ⟨hp', hpA'⟩, rfl⟩,
      disjoint_image_qZ (Disjoint.mono inter_subset_left inter_subset_left hUV0)
        (sat_of_disjoint (fun z hz => hz.2))⟩

/-- Engelking 3.3.16. The space `Z` of Example 2.3.36 is locally compact. -/
theorem isLocallyCompactSpace_exampleZ' : IsLocallyCompactSpace ↥exampleZSet := by
  have : LocallyCompactSpace (ASpace Cardinal.aleph0 × ASpace Cardinal.continuum) := inferInstance
  have : LocallyCompactSpace ↥exampleZSet := isOpen_exampleZSet.locallyCompactSpace
  exact isLocallyCompactSpace_of_locallyCompactSpace

/-- Engelking 3.3.16. The set `A` of Example 2.3.36 is a closed subset of `Z`. -/
theorem isClosed_exampleZA : IsClosed exampleZA := closed_exampleZA_aux

/-- Engelking 3.3.16. The quotient `Z/A`, obtained by identifying the closed set `A` to a point,
is not regular. -/
theorem not_isRegularSpace_collapseSpace_exampleZA :
    ¬ IsRegularSpace (collapseSpace exampleZA) := by
  rintro ⟨-, hR⟩
  have hne : Nonempty (DiscreteSpace Cardinal.aleph0) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_discreteSpace]
    exact Cardinal.aleph0_ne_zero
  obtain ⟨s0⟩ := hne
  let p : ↥exampleZSet := ⟨((some s0 : ASpace Cardinal.aleph0), (none : ASpace Cardinal.continuum)),
    fun h => Option.some_ne_none _ h.1⟩
  have hpA : p ∈ exampleZA := rfl
  have hsing : IsClosed ({none} : Set (ASpace Cardinal.aleph0)) := isClosed_singleton
  have hB : IsClosed {z : ↥exampleZSet | z.1.1 = none} :=
    hsing.preimage (continuous_fst.comp continuous_subtype_val)
  have hBsat : ∀ z ∈ {z : ↥exampleZSet | z.1.1 = none}, z ∉ exampleZA :=
    fun z hz hzA => z.2 ⟨hz, hzA⟩
  have hpre : qZ ⁻¹' (qZ '' {z : ↥exampleZSet | z.1.1 = none}) = {z : ↥exampleZSet | z.1.1 = none} :=
    preimage_image_of_sat (sat_of_disjoint hBsat)
  have hc : IsCoinducing qZ := ((isQuotientMap_iff qZ).1 isQuotientMap_quotient_mk').1
  have hFc : IsClosed (qZ '' {z : ↥exampleZSet | z.1.1 = none}) :=
    hc.isClosed_preimage.1 (by rw [hpre]; exact hB)
  have ha : qZ p ∉ qZ '' {z : ↥exampleZSet | z.1.1 = none} := by
    rintro ⟨b, hb, hbp⟩
    rcases collapseSetoid_rel.1 (Quotient.exact hbp) with h | ⟨hbA, -⟩
    · rw [h] at hb
      exact Option.some_ne_none _ hb
    · exact b.2 ⟨hb, hbA⟩
  obtain ⟨U1, U2, hU1, hU2, hpU1, hFU2, hdisj⟩ := hR (qZ p) _ hFc ha
  refine not_separate_AB ⟨qZ ⁻¹' U1, qZ ⁻¹' U2, hU1.preimage continuous_quotient_mk',
    hU2.preimage continuous_quotient_mk', ?_, ?_, ?_⟩
  · intro z hz
    show qZ z ∈ U1
    have hzp : qZ z = qZ p := Quotient.sound (collapseSetoid_rel.2 (Or.inr ⟨hz, hpA⟩))
    rw [hzp]
    exact hpU1
  · intro z hz
    exact hFU2 ⟨z, hz, rfl⟩
  · exact (Set.disjoint_iff_inter_eq_empty.2 hdisj).preimage qZ

/-- Engelking 3.3.16. The quotient `Z/A`, obtained by identifying the closed set `A` to a point,
is not locally compact. -/
theorem not_isLocallyCompactSpace_collapseSpace_exampleZA :
    ¬ IsLocallyCompactSpace (collapseSpace exampleZA) := by
  intro hLC
  have := t2_collapse_exampleZA
  have := weaklyLocallyCompact_of_isLocallyCompactSpace hLC
  exact not_isRegularSpace_collapseSpace_exampleZA (isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩)

end Engelking
