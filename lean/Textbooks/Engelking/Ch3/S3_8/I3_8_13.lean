import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_3.I1_3_9
import Engelking.Ch1.S1_5.I1_5_10
open Set Topology
namespace Engelking

universe u

/-! Outline. `A(𝔪)` is compact (any open cover has a member containing the accumulation point, whose
complement is finite) and Hausdorff, hence regular, so it is Lindelöf. Every non-accumulation point
is isolated, so a dense set must contain all of the uncountably many such points. For the Niemytzki
plane, separability is already known; for the Lindelöf failure, the points of the line `L₁` are
relatively discrete, so a countable subcover would have to contain all of `L₁`, which is impossible. -/

/-- A point `x ≠ x₀` of `A(𝔪)` is isolated: the singleton is open. -/
private lemma aSpace_isOpen_singleton_of_ne {m : Cardinal.{u}} {z : ASpace m} (hz : z ≠ none) :
    IsOpen ({z} : Set (ASpace m)) :=
  (isOpen_aSpace_iff m _).2 (Or.inl fun h => hz (Set.mem_singleton_iff.1 h).symm)

/-- The complement of a singleton of `A(𝔪)` is open. -/
private lemma aSpace_isOpen_compl_singleton {m : Cardinal.{u}} (z : ASpace m) :
    IsOpen ({z}ᶜ : Set (ASpace m)) := by
  by_cases hz : z = none
  · subst hz
    exact (isOpen_aSpace_iff m _).2 (Or.inl fun h => h (Set.mem_singleton _))
  · exact (isOpen_aSpace_iff m _).2 (Or.inr (by rw [compl_compl]; exact Set.finite_singleton z))

/-- `A(𝔪)` is compact. -/
private lemma aSpace_compact (m : Cardinal.{u}) : CompactSpace (ASpace m) := by
  classical
  refine ⟨?_⟩
  rw [isCompact_iff_finite_subcover]
  intro ι U hU hcov
  obtain ⟨i0, hi0⟩ := Set.mem_iUnion.1 (hcov (Set.mem_univ (none : ASpace m)))
  have hfin : (U i0)ᶜ.Finite :=
    ((isOpen_aSpace_iff m (U i0)).1 (hU i0)).resolve_left (fun h => h hi0)
  obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hU (fun x _ => hcov (Set.mem_univ x))
  refine ⟨insert i0 t, fun x _ => ?_⟩
  by_cases hx : x ∈ U i0
  · exact Set.mem_iUnion₂.2 ⟨i0, Finset.mem_insert_self _ _, hx⟩
  · obtain ⟨i, hi, hxi⟩ := Set.mem_iUnion₂.1 (ht hx)
    exact Set.mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, hxi⟩

/-- `A(𝔪)` is Hausdorff. -/
private lemma aSpace_t2 (m : Cardinal.{u}) : T2Space (ASpace m) := by
  refine ⟨fun x y hxy => ?_⟩
  by_cases hx : x = none
  · subst hx
    have hy : y ≠ none := fun h => hxy h.symm
    exact ⟨{y}ᶜ, {y}, aSpace_isOpen_compl_singleton y, aSpace_isOpen_singleton_of_ne hy,
      fun h => hxy (Set.mem_singleton_iff.1 h), rfl, disjoint_compl_left⟩
  · by_cases hy : y = none
    · subst hy
      exact ⟨{x}, {x}ᶜ, aSpace_isOpen_singleton_of_ne hx, aSpace_isOpen_compl_singleton x,
        rfl, fun h => hxy (Set.mem_singleton_iff.1 h).symm, disjoint_compl_right⟩
    · exact ⟨{x}, {y}, aSpace_isOpen_singleton_of_ne hx, aSpace_isOpen_singleton_of_ne hy,
        rfl, rfl, Set.disjoint_singleton.2 hxy⟩

/-- Engelking 3.8.13. For an uncountable cardinal `m`, the space `A(m)` is a Lindelöf space. -/
theorem aSpace_isLindelofSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 < m) :
    IsLindelofSpace (ASpace m) := by
  -- the uncountability hypothesis is not needed for the Lindelöf property
  have _ := hm
  rw [isLindelofSpace_iff_mathlib]
  have := aSpace_compact m
  have := aSpace_t2 m
  exact ⟨inferInstance, inferInstance⟩

/-- Engelking 3.8.13. For an uncountable cardinal `m`, the space `A(m)` is not separable. -/
theorem aSpace_not_separable (m : Cardinal.{u}) (hm : Cardinal.aleph0 < m) :
    ¬ Separable (ASpace m) := by
  rw [separable_iff]
  rintro ⟨D, hD, hdense⟩
  -- every isolated point (any point other than the accumulation point) lies in a dense set
  have hsub : ∀ d : DiscreteSpace m, (Option.some d : ASpace m) ∈ D := by
    intro d
    obtain ⟨y, hyD, hyU⟩ := hdense.exists_mem_open
      (aSpace_isOpen_singleton_of_ne (Option.some_ne_none d)) (Set.singleton_nonempty _)
    rw [Set.mem_singleton_iff.1 hyU] at hyD
    exact hyD
  have hinj : Function.Injective
      (fun d : DiscreteSpace m => (⟨Option.some d, hsub d⟩ : D)) := by
    intro a b hab
    exact Option.some_injective _ (congrArg Subtype.val hab)
  have : Countable D := hD.to_subtype
  have hc : Countable (DiscreteSpace m) := hinj.countable
  have hle : m ≤ Cardinal.aleph0 := by
    rw [← mk_discreteSpace m]
    exact Cardinal.mk_le_aleph0_iff.2 hc
  exact absurd hm (not_lt.2 hle)

/-- Engelking 3.8.13. The Niemytzki plane is separable. -/
theorem niemytzkiPlane_separable : Separable NiemytzkiPlane :=
  separable_niemytzkiPlane

/-- Engelking 3.8.13. The Niemytzki plane is not a Lindelöf space. -/
theorem niemytzkiPlane_not_isLindelofSpace : ¬ IsLindelofSpace NiemytzkiPlane := by
  intro h
  have hL : LindelofSpace NiemytzkiPlane := (isLindelofSpace_iff_mathlib.1 h).2
  -- the line `L₁` is closed, so its complement `L₂` is open
  have hL1 : IsClosed niemytzkiL1 := niemytzki_isClosed_of_subset_line subset_rfl
  have hL2 : IsOpen {z : NiemytzkiPlane | 0 < z.1.2} := by
    have heq : {z : NiemytzkiPlane | 0 < z.1.2} = niemytzkiL1ᶜ := by
      ext z
      show 0 < z.1.2 ↔ ¬ z.1.2 = 0
      exact ⟨fun h => h.ne', fun h => lt_of_le_of_ne z.2 (Ne.symm h)⟩
    rw [heq]
    exact hL1.isOpen_compl
  -- each point of `L₁` has an open neighbourhood meeting `L₁` only in itself
  choose W hWo hxW hWline using fun x : {x : NiemytzkiPlane // x.1.2 = 0} =>
    niemytzki_open_nbhd_line x.2
  let U : Option {x : NiemytzkiPlane // x.1.2 = 0} → Set NiemytzkiPlane :=
    fun o => Option.elim o {z : NiemytzkiPlane | 0 < z.1.2} W
  have hUo : ∀ o, IsOpen (U o) := by
    intro o
    cases o with
    | none => exact hL2
    | some x => exact hWo x
  have hcov : (Set.univ : Set NiemytzkiPlane) ⊆ ⋃ o, U o := by
    intro z _
    by_cases hz : z.1.2 = 0
    · exact Set.mem_iUnion.2 ⟨some ⟨z, hz⟩, hxW ⟨z, hz⟩⟩
    · exact Set.mem_iUnion.2 ⟨none, lt_of_le_of_ne z.2 (Ne.symm hz)⟩
  have hu : IsLindelof (Set.univ : Set NiemytzkiPlane) := by
    have := hL
    exact isLindelof_univ
  obtain ⟨r, hrc, hrcov⟩ := hu.elim_countable_subcover U hUo hcov
  -- every point of `L₁` is one of the chosen indices
  have hsurj : ∀ x : {x : NiemytzkiPlane // x.1.2 = 0}, some x ∈ r := by
    intro x
    obtain ⟨o, ho, hzo⟩ := Set.mem_iUnion₂.1 (hrcov (Set.mem_univ x.1))
    cases o with
    | none =>
      have h0 : (0 : ℝ) < x.1.1.2 := hzo
      have h1 : x.1.1.2 = 0 := x.2
      linarith
    | some y =>
      have hxy : x = y := Subtype.ext (hWline y x.1 hzo x.2)
      rw [hxy]
      exact ho
  -- so `L₁` is countable
  have hcountL1 : (Set.univ : Set {x : NiemytzkiPlane // x.1.2 = 0}).Countable :=
    (hrc.preimage (Option.some_injective _)).mono (fun x _ => hsurj x)
  have hcountL1' : Countable {x : NiemytzkiPlane // x.1.2 = 0} :=
    Set.countable_univ_iff.1 hcountL1
  -- but `L₁` is uncountable: the embedding `t ↦ (t, 0)` is injective
  let emb : ℝ → {x : NiemytzkiPlane // x.1.2 = 0} :=
    fun t => ⟨(Subtype.mk ((t, 0) : ℝ × ℝ) (le_refl (0 : ℝ)) : NiemytzkiPlane), rfl⟩
  have hemb : Function.Injective emb := by
    intro a b hab
    exact congrArg (fun x : {x : NiemytzkiPlane // x.1.2 = 0} => x.1.1.1) hab
  have hcountR : Countable ℝ := hemb.countable
  exact Cardinal.not_countable_real (Set.countable_univ_iff.2 hcountR)
