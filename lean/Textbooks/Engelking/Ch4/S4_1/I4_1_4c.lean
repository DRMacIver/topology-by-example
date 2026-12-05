import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_1.I4_1_P_first_countable
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.4c. For an uncountable cardinal `𝔪`, the space `A(𝔪)` is not first-countable at
its distinguished point. -/
theorem not_firstCountable_aSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 < m) :
    ¬ FirstCountable (ASpace m) := by
  intro h
  -- A countable base at the distinguished point `none` would give a countable family of
  -- open sets containing `none`.
  have hc : charAt (X := ASpace m) none ≤ Cardinal.aleph0 := (charAt_le_character (X := ASpace m) none).trans h
  obtain ⟨B, hB, hcard⟩ := charAt_le_iff.1 hc
  have hBc : B.Countable := Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hcard)
  -- Every member of the base is open and contains `none`, so its complement is finite.
  have hfin : ∀ U ∈ B, Uᶜ.Countable := by
    intro U hU
    have hUo : IsOpen U := (hB.1 U hU).1
    have hn : (none : ASpace m) ∈ U := (hB.1 U hU).2
    exact ((isOpen_aSpace_iff m U).1 hUo).resolve_left (fun h' => h' hn) |>.countable
  -- Hence the union `T` of all these complements is countable.
  set T : Set (ASpace m) := ⋃ U ∈ B, Uᶜ with hTdef
  have hT : T.Countable := hBc.biUnion hfin
  -- Some discrete point `d` has `some d ∉ T`, since the discrete part is uncountable.
  have hex : ∃ d : DiscreteSpace m, (some d : ASpace m) ∉ T := by
    by_contra hall
    have hall' : ∀ d : DiscreteSpace m, (some d : ASpace m) ∈ T := fun d =>
      by_contra fun hd => hall ⟨d, hd⟩
    have hsub : (Set.univ : Set (DiscreteSpace m)) ⊆ (Option.some : DiscreteSpace m → ASpace m) ⁻¹' T :=
      fun d _ => hall' d
    have hcount : (Set.univ : Set (DiscreteSpace m)).Countable :=
      Set.Countable.mono hsub (hT.preimage (Option.some_injective _))
    have hC : Countable (DiscreteSpace m) := Set.countable_univ_iff.1 hcount
    have hle : Cardinal.mk (DiscreteSpace m) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.2 hC
    rw [mk_discreteSpace] at hle
    exact absurd hle (not_le.2 hm)
  obtain ⟨d, hd⟩ := hex
  -- The complement of the single point `some d` is an open neighbourhood of `none`; a base
  -- member inside it would miss `some d`, which forces `some d ∈ T`.
  have hnbhd : IsNbhd (X := ASpace m) none ({(some d : ASpace m)}ᶜ) := by
    refine ⟨(isOpen_aSpace_iff m _).2 (Or.inr ?_), ?_⟩
    · rw [compl_compl]
      exact Set.finite_singleton _
    · exact fun hmem => by cases Set.mem_singleton_iff.1 hmem
  obtain ⟨V, hV, hnV, hVsub⟩ := hB.2 _ hnbhd
  have hdV : (some d : ASpace m) ∈ Vᶜ := fun hmem => hVsub hmem (Set.mem_singleton _)
  exact hd (mem_iUnion₂.2 ⟨V, hV, hdV⟩)

/-- Engelking 4.1.4c. For an uncountable cardinal `𝔪`, the space `A(𝔪)` is not metrizable, since
every metrizable space is first-countable. -/
theorem not_isMetrizable_aSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 < m) :
    ¬ IsMetrizable (ASpace m) := by
  intro h
  have hM : TopologicalSpace.MetrizableSpace (ASpace m) := isMetrizable_iff_metrizableSpace.1 h
  exact not_firstCountable_aSpace m hm (firstCountable_iff.2 inferInstance)

end Engelking
