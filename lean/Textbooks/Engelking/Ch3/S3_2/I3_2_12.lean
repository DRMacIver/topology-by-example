import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_2.I1_2_6
import Engelking.Ch3.S3_2.I3_2_11
open Set Topology
namespace Engelking

/-- The equivalence relation of an injective map is the equality relation. -/
private theorem setoid_ker_eq_bot_of_injective_aux {X Y : Type*} {f : X → Y}
    (hf : Function.Injective f) : Setoid.ker f = ⊥ :=
  Setoid.ker_eq_bot_iff.2 hf

/-- The equality relation on any space is a closed equivalence relation: the saturation of a
closed set under equality is the set itself. -/
private theorem isClosedEquivalence_bot_aux (X : Type*) [TopologicalSpace X] :
    IsClosedEquivalence (⊥ : Setoid X) := by
  refine isClosedEquivalence_iff_union.2 fun A hA => ?_
  have h : {x | ∃ a ∈ A, (⊥ : Setoid X) a x} = A := by
    ext x
    simp
  rw [h]
  exact hA

/-- The cardinal of the closed unit interval is the continuum. -/
private theorem unitInterval_infinite_aux : Infinite unitInterval :=
  Cardinal.infinite_iff.2 (by rw [Cardinal.mk_unitInterval]; exact Cardinal.aleph0_le_continuum)

/-- Engelking 3.2.12. Let `X = D(𝔠)` be the discrete space of cardinality the continuum. Any two
injective maps `f₁ : X → I` and `f₂ : X → I ⊕ {2}` determine the same equivalence relation. -/
theorem setoid_ker_eq_of_injective_discreteSpace_continuum
    (f₁ : DiscreteSpace Cardinal.continuum.{0} → unitInterval)
    (f₂ : DiscreteSpace Cardinal.continuum.{0} → unitInterval ⊕ Unit)
    (hinj₁ : Function.Injective f₁) (hinj₂ : Function.Injective f₂) :
    Setoid.ker f₁ = Setoid.ker f₂ := by
  rw [setoid_ker_eq_bot_of_injective_aux hinj₁, setoid_ker_eq_bot_of_injective_aux hinj₂]

/-- Engelking 3.2.12. For an injective map `f₁ : D(𝔠) → I`, the equivalence relation `E(f₁)`
is the equality relation on `D(𝔠)`. -/
theorem setoid_ker_eq_bot_of_injective_discreteSpace_continuum
    (f₁ : DiscreteSpace Cardinal.continuum.{0} → unitInterval)
    (hinj₁ : Function.Injective f₁) :
    Setoid.ker f₁ = ⊥ :=
  setoid_ker_eq_bot_of_injective_aux hinj₁

/-- Engelking 3.2.12. For an injective map `f₂ : D(𝔠) → I ⊕ {2}`, the equivalence relation `E(f₂)`
is the equality relation on `D(𝔠)`. -/
theorem setoid_ker_eq_bot_of_injective_discreteSpace_continuum_sum_unit
    (f₂ : DiscreteSpace Cardinal.continuum.{0} → unitInterval ⊕ Unit)
    (hinj₂ : Function.Injective f₂) :
    Setoid.ker f₂ = ⊥ :=
  setoid_ker_eq_bot_of_injective_aux hinj₂

/-- Engelking 3.2.12. There are one-to-one maps of `D(𝔠)` onto `I` and onto `I ⊕ {2}`, so the
closed equivalence relation above is determined by mappings onto the two distinct compact spaces. -/
theorem exists_bijective_discreteSpace_continuum :
    (∃ f₁ : DiscreteSpace Cardinal.continuum.{0} → unitInterval, Function.Bijective f₁) ∧
      ∃ f₂ : DiscreteSpace Cardinal.continuum.{0} → unitInterval ⊕ Unit, Function.Bijective f₂ := by
  have hI : Cardinal.mk (DiscreteSpace Cardinal.continuum.{0}) = Cardinal.mk unitInterval := by
    rw [mk_discreteSpace, Cardinal.mk_unitInterval]
  have hS : Cardinal.mk (DiscreteSpace Cardinal.continuum.{0}) = Cardinal.mk (unitInterval ⊕ Unit) := by
    rw [mk_discreteSpace, Cardinal.mk_sum, Cardinal.mk_unitInterval]
    simp only [Cardinal.lift_id, Cardinal.mk_unit]
    exact (Cardinal.add_one_eq Cardinal.aleph0_le_continuum).symm
  obtain ⟨e₁⟩ := Cardinal.eq.1 hI
  obtain ⟨e₂⟩ := Cardinal.eq.1 hS
  exact ⟨⟨e₁, e₁.bijective⟩, ⟨e₂, e₂.bijective⟩⟩

/-- Engelking 3.2.12. The equality relation on the discrete space `D(𝔠)` is a closed equivalence
relation. -/
theorem isClosedEquivalence_bot_discreteSpace_continuum :
    IsClosedEquivalence (⊥ : Setoid (DiscreteSpace Cardinal.continuum.{0})) :=
  isClosedEquivalence_bot_aux _

/-- Engelking 3.2.12. The closed unit interval `I` is a compact space in Engelking's sense. -/
theorem isCompactSpace_unitInterval_example3212 : IsCompactSpace unitInterval :=
  ⟨inferInstance, inferInstance⟩

/-- Engelking 3.2.12. The sum `I ⊕ {2}` of the closed unit interval and a one-point space is a compact
space in Engelking's sense. The sum is written as the two-summand disjoint sum `I ⊕ Unit`. -/
theorem isCompactSpace_unitInterval_sum_unit :
    IsCompactSpace (unitInterval ⊕ Unit) :=
  ⟨inferInstance, inferInstance⟩

/-- Engelking 3.2.12. The compact spaces `I` and `I ⊕ {2}` are not homeomorphic, so the two mappings
of the example are onto distinct compact spaces. The sum is written as `I ⊕ Unit`. -/
theorem not_nonempty_homeomorph_unitInterval_sum_unit :
    ¬ Nonempty (unitInterval ≃ₜ (unitInterval ⊕ Unit)) := by
  rintro ⟨h⟩
  have hcl : IsClopen (h ⁻¹' range (Sum.inr : Unit → unitInterval ⊕ Unit)) :=
    isClopen_range_inr.preimage h.continuous
  have hsub := isPreconnected_univ.subset_isClopen hcl
    ⟨h.symm (Sum.inr ()), mem_univ _, ⟨(), by simp⟩⟩
  have hx := hsub (mem_univ (h.symm (Sum.inl 0)))
  obtain ⟨u, hu⟩ := hx
  simp at hu

/-- Engelking 3.2.12. Let `Y` be the closed interval `I` with the topology of Example 1.2.6. The
identity-valued map `f : I → Y`, `f(x) = x`, is continuous. -/
theorem continuous_unitInterval_to_example126Space :
    Continuous (toExample126Space unitInterval) := by
  have := unitInterval_infinite_aux
  refine continuous_iff_isClosed.2 fun F hF => ?_
  have hFc : F ∈ finiteClosedFamily unitInterval :=
    ((finiteClosedFamily_closedFamilyAxioms (X := unitInterval)).isClosed_topologyOfClosedSets_iff).mp hF
  show IsClosed ((id : unitInterval → unitInterval) ⁻¹' F)
  rcases hFc with hfin | huniv
  · exact hfin.isClosed
  · have hF' : F = univ := huniv
    subst hF'
    exact isClosed_univ

/-- Engelking 3.2.12. The continuous map `f : I → Y`, `f(x) = x`, and the identity of `I` determine the
same equivalence relation on `I`, namely the equality relation. -/
theorem setoid_ker_example126Space_eq_setoid_ker_id :
    Setoid.ker (toExample126Space unitInterval) =
      Setoid.ker (id : unitInterval → unitInterval) := by
  rw [setoid_ker_eq_bot_of_injective_aux (f := toExample126Space unitInterval) (fun _ _ h => h),
    setoid_ker_eq_bot_of_injective_aux (f := (id : unitInterval → unitInterval))
      Function.injective_id]

/-- Engelking 3.2.12. The equality relation on the closed interval `I` is a closed equivalence
relation, as determined by the identity of `I`. -/
theorem isClosedEquivalence_setoid_ker_id_unitInterval :
    IsClosedEquivalence (Setoid.ker (id : unitInterval → unitInterval)) := by
  rw [setoid_ker_eq_bot_of_injective_aux (f := (id : unitInterval → unitInterval))
    Function.injective_id]
  exact isClosedEquivalence_bot_aux _

/-- Engelking 3.2.12. The equality relation on the closed interval `I`, as determined by the continuous map
`f : I → Y` with `f(x) = x` into the space `Y` of Example 1.2.6, is a closed equivalence relation. -/
theorem isClosedEquivalence_setoid_ker_example126Space :
    IsClosedEquivalence (Setoid.ker (toExample126Space unitInterval)) := by
  rw [setoid_ker_eq_bot_of_injective_aux (f := toExample126Space unitInterval) (fun _ _ h => h)]
  exact isClosedEquivalence_bot_aux _

/-- Engelking 3.2.12. The space `Y` of Example 1.2.6 on the closed interval `I` is not a Hausdorff
space, so the Hausdorff assumption in the preceding theorem cannot be dropped. -/
theorem not_t2Space_example126Space_unitInterval :
    ¬ T2Space (Example126Space unitInterval) := by
  intro hT2
  have := unitInterval_infinite_aux
  let x₀ : Example126Space unitInterval := toExample126Space unitInterval 0
  let x₁ : Example126Space unitInterval := toExample126Space unitInterval 1
  have hne : x₀ ≠ x₁ := fun h => zero_ne_one (show (0 : unitInterval) = 1 from h)
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hne
  obtain ⟨z, hz1, hz2⟩ := nonempty_inter_of_isOpen_topologyOfFiniteClosedFamily (X := unitInterval) hU hV
    ⟨x₀, hxU⟩ ⟨x₁, hyV⟩
  exact Set.disjoint_left.1 hUV hz1 hz2

/-- Engelking 3.2.12. The closed interval `I` and the space `Y` of Example 1.2.6 on `I` are not homeomorphic,
although the same closed equivalence relation (the equality relation) is determined by a continuous map
`I → Y` and by the identity of `I`. -/
theorem not_nonempty_homeomorph_unitInterval_example126Space :
    ¬ Nonempty (unitInterval ≃ₜ Example126Space unitInterval) := by
  rintro ⟨h⟩
  exact not_t2Space_example126Space_unitInterval h.t2Space

end Engelking
