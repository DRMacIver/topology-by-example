import Engelking.Glossary.Ch2
open Set Topology
namespace Engelking

universe u

/-! Local constructions for this item: the discrete space `D(𝔪)` and the one-point extension
`A(𝔪)`. Neither is in the glossary, so they are defined here. -/

/-- LOCAL DEF: the discrete space `D(𝔪)` of cardinality `𝔪`, on the chosen type `𝔪.out`. -/
def DiscreteD (m : Cardinal.{u}) : Type u := m.out

instance (m : Cardinal.{u}) : TopologicalSpace (DiscreteD m) := ⊥

instance (m : Cardinal.{u}) : DiscreteTopology (DiscreteD m) := ⟨rfl⟩

/-- LOCAL DEF: the Alexandroff one-point extension `A(𝔪)` of `D(𝔪)`, as Mathlib's `OnePoint`. -/
abbrev AlexD (m : Cardinal.{u}) : Type u := OnePoint (DiscreteD m)

/-! Helper lemmas. They only serve the proofs below. -/

/-- A discrete space is homeomorphic to `D` of its own cardinality. -/
private noncomputable def homeoDiscrete (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    X ≃ₜ DiscreteD (Cardinal.mk X) :=
  { toEquiv := (Classical.choice (Cardinal.eq.1 (Cardinal.mk_out (Cardinal.mk X)))).symm
    continuous_toFun := continuous_of_discreteTopology
    continuous_invFun := continuous_of_discreteTopology }

/-- The cardinality of `A(𝔪)` is `𝔪` when `𝔪` is infinite. -/
private lemma card_alexD {m : Cardinal.{u}} (hm : Cardinal.aleph0 < m) :
    Cardinal.mk (AlexD m) = m := by
  have hD : Cardinal.mk (DiscreteD m) = m := Cardinal.mk_out m
  have h1 : Cardinal.mk (AlexD m) = Cardinal.mk (Option (DiscreteD m)) := rfl
  rw [h1, Cardinal.mk_option, hD, Cardinal.add_one_eq hm.le]

/-- Every subspace of `A(𝔪)` has cardinality at most `𝔪`. -/
private lemma card_le_of_subset {m : Cardinal.{u}} (hm : Cardinal.aleph0 < m)
    (M : Set (AlexD m)) : Cardinal.mk M ≤ m := by
  exact (Cardinal.mk_set_le M).trans (card_alexD hm).le

/-- A point of a subspace `M` other than `∞` is isolated in `M`. -/
private lemma isOpen_singleton_of_ne_infty {m : Cardinal.{u}} (M : Set (AlexD m)) (x : M)
    (hx : x.1 ≠ OnePoint.infty) : IsOpen ({x} : Set M) := by
  obtain ⟨d, hd⟩ := OnePoint.ne_infty_iff_exists.1 hx
  rw [isOpen_induced_iff]
  refine ⟨{x.1}, ?_, ?_⟩
  · have h2 : ({x.1} : Set (AlexD m)) = OnePoint.some '' {d} := by
      rw [Set.image_singleton, hd]
    rw [h2, OnePoint.isOpen_image_coe]
    exact isOpen_discrete _
  · ext y
    simp only [Set.mem_preimage, Set.mem_singleton_iff]
    constructor
    · intro h
      exact Subtype.ext h
    · intro h
      rw [h]

/-- If `∞ ∈ M` and only finitely many points of `M` lie in `D(𝔪)`, then `∞` is isolated in `M`. -/
private lemma isOpen_singleton_infty {m : Cardinal.{u}} (M : Set (AlexD m))
    (hinf : OnePoint.infty ∈ M) (S : Set (DiscreteD m))
    (hS : ∀ d, d ∈ S ↔ OnePoint.some d ∈ M) (hfin : S.Finite) :
    IsOpen ({⟨OnePoint.infty, hinf⟩} : Set M) := by
  rw [isOpen_induced_iff]
  refine ⟨(OnePoint.some '' S)ᶜ, ?_, ?_⟩
  · exact (hfin.image OnePoint.some).isClosed.isOpen_compl
  · ext y
    simp only [Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff]
    constructor
    · intro hy
      refine Subtype.ext ?_
      show y.1 = OnePoint.infty
      by_contra hne
      obtain ⟨d, hd⟩ := OnePoint.ne_infty_iff_exists.1 hne
      apply hy
      refine ⟨d, (hS d).2 ?_, hd⟩
      rw [hd]
      exact y.2
    · intro hy
      rw [hy]
      exact OnePoint.infty_notMem_image_coe

private lemma discrete_of_isOpen_singletons {X : Type u} [TopologicalSpace X]
    (h : ∀ x : X, IsOpen ({x} : Set X)) : DiscreteTopology X :=
  ⟨eq_bot_of_singletons_open h⟩

/-- If `∞ ∈ M`, then `M` is homeomorphic to the one-point compactification of the set
`S = {d | d ∈ M}` of its points in `D(𝔪)`. -/
private noncomputable def homeoOnePointOfMem {m : Cardinal.{u}} (M : Set (AlexD m))
    (hinf : OnePoint.infty ∈ M) (S : Set (DiscreteD m))
    (hS : ∀ d, d ∈ S ↔ OnePoint.some d ∈ M) : OnePoint S ≃ₜ M := by
  have hmem : ∀ p : OnePoint S, OnePoint.map (Subtype.val : S → DiscreteD m) p ∈ M := by
    intro p
    induction p using OnePoint.rec with
    | infty => exact hinf
    | coe s => exact (hS s.1).1 s.2
  have hT : Filter.Tendsto (Subtype.val : S → DiscreteD m) (Filter.coclosedCompact S)
      (Filter.coclosedCompact (DiscreteD m)) := by
    rw [Filter.hasBasis_coclosedCompact.tendsto_right_iff]
    rintro K ⟨_, hKk⟩
    rw [Filter.hasBasis_coclosedCompact.eventually_iff]
    have hfK : K.Finite := hKk.finite_of_discrete
    have hfL : (Subtype.val ⁻¹' K : Set S).Finite := hfK.preimage Subtype.val_injective.injOn
    exact ⟨Subtype.val ⁻¹' K, ⟨hfL.isClosed, hfL.isCompact⟩, fun x hx => hx⟩
  have hcont : Continuous (fun p : OnePoint S => (⟨OnePoint.map (Subtype.val : S → DiscreteD m) p,
      hmem p⟩ : M)) :=
    Continuous.subtype_mk (OnePoint.continuous_map continuous_subtype_val hT) hmem
  have hinj : Function.Injective (fun p : OnePoint S => (⟨OnePoint.map (Subtype.val : S → DiscreteD m) p,
      hmem p⟩ : M)) := by
    intro p q hpq
    have h : OnePoint.map (Subtype.val : S → DiscreteD m) p =
        OnePoint.map (Subtype.val : S → DiscreteD m) q := congrArg Subtype.val hpq
    induction p using OnePoint.rec <;> induction q using OnePoint.rec
    · rfl
    · simp at h
    · simp at h
    · have hs : _ = _ := Subtype.ext (by simpa using h)
      rw [hs]
  have hsurj : Function.Surjective (fun p : OnePoint S => (⟨OnePoint.map (Subtype.val : S → DiscreteD m) p,
      hmem p⟩ : M)) := by
    rintro ⟨x, hx⟩
    induction x using OnePoint.rec with
    | infty => exact ⟨OnePoint.infty, rfl⟩
    | coe d => exact ⟨OnePoint.some ⟨d, (hS d).2 hx⟩, rfl⟩
  let e : OnePoint S ≃ M :=
    Equiv.ofBijective _ ⟨hinj, hsurj⟩
  exact Continuous.homeoOfEquivCompactToT2 (f := e) hcont

/-- Engelking 2.1.D.hereditarily-normal-not-perfectly-normal.
Every subspace of `A(m)`, for `m` above `ℵ₀`, is homeomorphic to some `D(n)` or `A(n)` with
`n ≤ m`. -/
theorem subspace_alexD_homeomorph {m : Cardinal.{u}} (hm : Cardinal.aleph0 < m)
    (M : Set (AlexD m)) :
    ∃ n : Cardinal.{u}, n ≤ m ∧
      (Nonempty (M ≃ₜ DiscreteD n) ∨ Nonempty (M ≃ₜ AlexD n)) := by
  by_cases hinf : (OnePoint.infty : AlexD m) ∈ M
  · by_cases hfin : (OnePoint.some ⁻¹' M : Set (DiscreteD m)).Finite
    · have : DiscreteTopology M := discrete_of_isOpen_singletons (fun x => by
        by_cases hx : x.1 = OnePoint.infty
        · have hx' : x = ⟨OnePoint.infty, hinf⟩ := Subtype.ext hx
          rw [hx']
          exact isOpen_singleton_infty M hinf _ (fun d => Iff.rfl) hfin
        · exact isOpen_singleton_of_ne_infty M x hx)
      exact ⟨Cardinal.mk M, card_le_of_subset hm M, Or.inl ⟨homeoDiscrete M⟩⟩
    · refine ⟨Cardinal.mk (OnePoint.some ⁻¹' M : Set (DiscreteD m)), ?_, Or.inr ⟨?_⟩⟩
      · exact (Cardinal.mk_set_le _).trans (Cardinal.mk_out m).le
      · exact (homeoOnePointOfMem M hinf _ (fun d => Iff.rfl)).symm.trans
          (Homeomorph.onePointCongr (homeoDiscrete _))
  · have : DiscreteTopology M := discrete_of_isOpen_singletons (fun x =>
      isOpen_singleton_of_ne_infty M x (fun h => hinf (by rw [← h]; exact x.2)))
    exact ⟨Cardinal.mk M, card_le_of_subset hm M, Or.inl ⟨homeoDiscrete M⟩⟩

/-- Engelking 2.1.D.hereditarily-normal-not-perfectly-normal.
For an infinite cardinal `m` above `ℵ₀`, the space `A(m)` is hereditarily normal. -/
theorem isHereditarilyNormal_alexD {m : Cardinal.{u}} (hm : Cardinal.aleph0 < m) :
    IsHereditarilyNormal (AlexD m) := by
  rw [Engelking.isHereditarilyNormal_iff]
  intro M
  rw [Engelking.isNormalSpace_iff_t4Space]
  obtain ⟨_, _, h⟩ := subspace_alexD_homeomorph hm M
  rcases h with h | h
  · exact (Classical.choice h).symm.t4Space
  · exact (Classical.choice h).symm.t4Space

/-- Engelking 2.1.D.hereditarily-normal-not-perfectly-normal.
For `m` above `ℵ₀`, the space `A(m)` is not perfectly normal. -/
theorem not_isPerfectlyNormal_alexD {m : Cardinal.{u}} (hm : Cardinal.aleph0 < m) :
    ¬ IsPerfectlyNormal (AlexD m) := by
  intro hPN
  obtain ⟨T, hTo, hTc, hTeq⟩ := hPN.2 _ OnePoint.isClosed_infty
  have hcover : (Set.univ : Set (DiscreteD m)) ⊆
      ⋃ U ∈ T, (OnePoint.some ⁻¹' U)ᶜ := by
    intro d _
    have hd : OnePoint.some d ∉ ⋂₀ T := by
      rw [← hTeq, Set.mem_singleton_iff]
      exact OnePoint.coe_ne_infty d
    obtain ⟨U, hUT, hdU⟩ : ∃ U ∈ T, OnePoint.some d ∉ U := by
      by_contra hc
      exact hd (Set.mem_sInter.2 fun U hU => by_contra fun h' => hc ⟨U, hU, h'⟩)
    exact Set.mem_biUnion hUT hdU
  have hfin : ∀ U ∈ T, ((OnePoint.some ⁻¹' U : Set (DiscreteD m))ᶜ).Finite := by
    intro U hU
    have hinf : OnePoint.infty ∈ U := by
      have h0 : OnePoint.infty ∈ ({OnePoint.infty} : Set (AlexD m)) := rfl
      rw [hTeq] at h0
      exact Set.mem_sInter.1 h0 U hU
    exact ((OnePoint.isOpen_iff_of_mem' hinf).1 (hTo U hU)).1.finite_of_discrete
  have hcount : Countable (DiscreteD m) := by
    rw [← Set.countable_univ_iff]
    exact Set.Countable.mono hcover
      (Set.Countable.biUnion hTc fun U hU => (hfin U hU).countable)
  have hle : Cardinal.mk (DiscreteD m) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.2 hcount
  have heq : Cardinal.mk (DiscreteD m) = m := Cardinal.mk_out m
  rw [heq] at hle
  exact absurd hm (not_lt.2 hle)

/-- Engelking 2.1.D.hereditarily-normal-not-perfectly-normal.
The implication "hereditarily normal implies perfectly normal" does not hold for all spaces in
universe `u`; `A(m)` for `m` above `ℵ₀` is a counterexample. -/
theorem not_forall_isHereditarilyNormal_imp_isPerfectlyNormal :
    ¬ ∀ (X : Type u) [TopologicalSpace X], IsHereditarilyNormal X → IsPerfectlyNormal X := by
  intro h
  exact not_isPerfectlyNormal_alexD Cardinal.aleph0_lt_aleph_one
    (h (AlexD (Cardinal.aleph 1)) (isHereditarilyNormal_alexD Cardinal.aleph0_lt_aleph_one))

end Engelking
