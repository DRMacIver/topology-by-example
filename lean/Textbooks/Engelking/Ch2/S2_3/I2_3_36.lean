import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_4.I1_4_20
import Engelking.Ch2.S2_2.I2_2_4
import Engelking.Ch2.S2_2.I2_2_7

open Set Topology

namespace Engelking

/-- Engelking 2.3.36 (local construction). The set `S` regarded as a discrete space `D(𝔪)`,
the underlying type of the example's discrete spaces. -/
-- LOCAL DEF
def DiscreteCopy (S : Type) : Type := S

/-- Engelking 2.3.36 (local construction). The discrete topology on `DiscreteCopy S`. -/
-- LOCAL DEF
instance discreteCopyTopology (S : Type) : TopologicalSpace (DiscreteCopy S) := ⊥

/-- Engelking 2.3.36 (local construction). Engelking's one-point space `A(𝔪)` over a set `S`
of cardinality `𝔪`: the Alexandroff extension of the discrete space on `S`, realised as Mathlib's
`OnePoint` of the discrete space. Its accumulation point is `OnePoint.infty`. -/
-- LOCAL DEF
abbrev AlexOfDiscrete (S : Type) : Type := OnePoint (DiscreteCopy S)

/-- Engelking 2.3.36 (local construction). The subspace `Z = X × Y \ {(x₀, y₀)}` of
`X × Y`, where `X = A(ℵ₀)`, `Y = A(𝔠)` and `x₀`, `y₀` are their accumulation points
`OnePoint.infty`. Here `X` is `AlexOfDiscrete ℕ` and `Y` is `AlexOfDiscrete ℝ`. -/
-- LOCAL DEF
def exampleZ : Set (AlexOfDiscrete ℕ × AlexOfDiscrete ℝ) :=
  {(OnePoint.infty, OnePoint.infty)}ᶜ

instance discreteCopy_discreteTopology (S : Type) : DiscreteTopology (DiscreteCopy S) :=
  ⟨rfl⟩

/-- Auxiliary: a point of `Z` is any pair except `(∞, ∞)`. -/
private theorem mem_exampleZ_iff {a : AlexOfDiscrete ℕ} {b : AlexOfDiscrete ℝ} :
    (a, b) ∈ exampleZ ↔ ¬ (a = OnePoint.infty ∧ b = OnePoint.infty) := by
  simp [exampleZ, Prod.ext_iff]

/-- Auxiliary: a neighbourhood of the accumulation point of a one-point space over a discrete
set misses only finitely many points of the set. -/
private theorem finite_not_mem_of_isOpen {S : Type} {Q : Set (AlexOfDiscrete S)}
    (hQ : IsOpen Q) (h : (OnePoint.infty : AlexOfDiscrete S) ∈ Q) :
    {s : S | OnePoint.some (s : DiscreteCopy S) ∉ Q}.Finite :=
  ((OnePoint.isOpen_iff_of_mem h).1 hQ).2.finite_of_discrete

/-- Engelking 2.3.36. The Cartesian product `A(ℵ₀) × A(𝔠)` is a normal space. -/
theorem isNormalSpace_prod_alexOfDiscrete :
    IsNormalSpace (AlexOfDiscrete ℕ × AlexOfDiscrete ℝ) := by
  rw [isNormalSpace_iff_t4Space]
  infer_instance

/-- Engelking 2.3.36. The subspace `Z = X × Y \ {(x₀, y₀)}` of `A(ℵ₀) × A(𝔠)` is not normal. -/
theorem not_isNormalSpace_exampleZ : ¬ IsNormalSpace ↥exampleZ := by
  rintro ⟨-, hN⟩
  -- The two disjoint closed sets: the points over the accumulation point of `Y`, and those
  -- over the accumulation point of `X`.
  have hAc : IsClosed {z : ↥exampleZ | z.1.2 = OnePoint.infty} :=
    isClosed_singleton.preimage (continuous_snd.comp continuous_subtype_val)
  have hBc : IsClosed {z : ↥exampleZ | z.1.1 = OnePoint.infty} :=
    isClosed_singleton.preimage (continuous_fst.comp continuous_subtype_val)
  have hdisj : {z : ↥exampleZ | z.1.2 = OnePoint.infty} ∩
      {z : ↥exampleZ | z.1.1 = OnePoint.infty} = ∅ := by
    ext z
    simp only [Set.mem_inter_iff, Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false,
      not_and]
    intro h1 h2
    exact (mem_exampleZ_iff (a := z.1.1) (b := z.1.2)).1 z.2 ⟨h2, h1⟩
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hN _ _ hAc hBc hdisj
  obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.1 hU
  obtain ⟨O', hO', hOV⟩ := isOpen_induced_iff.1 hV
  have memU : ∀ z : ↥exampleZ, z ∈ U ↔ z.1 ∈ O := fun z => by rw [← hOU]; rfl
  have memV : ∀ z : ↥exampleZ, z ∈ V ↔ z.1 ∈ O' := fun z => by rw [← hOV]; rfl
  -- Every point `(x, ∞)` with `x` finite lies in `U`.
  have hA_mem : ∀ x : ℕ, (OnePoint.some (x : DiscreteCopy ℕ), OnePoint.infty) ∈ O := by
    intro x
    have hzZ : (OnePoint.some (x : DiscreteCopy ℕ), (OnePoint.infty : AlexOfDiscrete ℝ)) ∈
        exampleZ := mem_exampleZ_iff.2 fun h => OnePoint.coe_ne_infty _ h.1
    have hmem := hAU (show (⟨_, hzZ⟩ : ↥exampleZ) ∈ {z : ↥exampleZ | z.1.2 = OnePoint.infty}
      from rfl)
    exact (memU _).1 hmem
  choose u v hu hv hxu hyv hsub using
    fun x : ℕ => isOpen_prod_iff.1 hO _ _ (hA_mem x)
  -- The finitely many bad points of each `v x` form a countable set; pick `y` outside it.
  have hfin : ∀ x : ℕ, {s : ℝ | OnePoint.some (s : DiscreteCopy ℝ) ∉ v x}.Finite :=
    fun x => finite_not_mem_of_isOpen (hv x) (hyv x)
  have hcount : (⋃ x : ℕ, {s : ℝ | OnePoint.some (s : DiscreteCopy ℝ) ∉ v x}).Countable :=
    Set.countable_iUnion fun x => (hfin x).countable
  obtain ⟨y, hy⟩ : ∃ y : ℝ, y ∉ ⋃ x : ℕ, {s : ℝ | OnePoint.some (s : DiscreteCopy ℝ) ∉ v x} := by
    by_contra hcon
    simp only [not_exists, not_not] at hcon
    exact Cardinal.not_countable_real (Set.Countable.mono (fun t _ => hcon t) hcount)
  have hyv' : ∀ x : ℕ, (OnePoint.some (y : DiscreteCopy ℝ)) ∈ v x := by
    intro x
    by_contra h
    exact hy (Set.mem_iUnion.2 ⟨x, h⟩)
  -- Hence the whole "row" over `y` lies in `O`, i.e. in `U`.
  have hrowO : ∀ x : ℕ,
      (OnePoint.some (x : DiscreteCopy ℕ), OnePoint.some (y : DiscreteCopy ℝ)) ∈ O :=
    fun x => hsub x (Set.mk_mem_prod (hxu x) (hyv' x))
  -- The point `(∞, y)` lies in `V`; a neighbourhood of it in `V` meets the row over `y`.
  have hzB : (OnePoint.infty, OnePoint.some (y : DiscreteCopy ℝ)) ∈ exampleZ :=
    mem_exampleZ_iff.2 fun h => OnePoint.coe_ne_infty _ h.2
  have hBy := hBV (show (⟨_, hzB⟩ : ↥exampleZ) ∈ {z : ↥exampleZ | z.1.1 = OnePoint.infty}
    from rfl)
  obtain ⟨u', v', hu', hv', hinf, hyy, hsub'⟩ :=
    isOpen_prod_iff.1 hO' _ _ ((memV _).1 hBy)
  have hfin' := finite_not_mem_of_isOpen hu' hinf
  obtain ⟨x, hx⟩ : ∃ x : ℕ, OnePoint.some (x : DiscreteCopy ℕ) ∈ u' := by
    by_contra hcon
    simp only [not_exists] at hcon
    exact Set.infinite_univ (hfin'.subset fun t _ => hcon t)
  have hzZ : (OnePoint.some (x : DiscreteCopy ℕ), OnePoint.some (y : DiscreteCopy ℝ)) ∈
      exampleZ := mem_exampleZ_iff.2 fun h => OnePoint.coe_ne_infty _ h.1
  have hboth : (⟨_, hzZ⟩ : ↥exampleZ) ∈ U ∩ V :=
    ⟨(memU _).2 (hrowO x), (memV _).2 (hsub' (Set.mk_mem_prod hx hyy))⟩
  rw [hUV] at hboth
  simp at hboth

/-- Engelking 2.3.36. Normality is not a hereditary property: some subspace of the normal
space `A(ℵ₀) × A(𝔠)` is not normal. -/
theorem not_isHereditary_isNormalSpace' : ¬ IsHereditary.{0} IsNormalSpace := by
  intro h
  exact not_isNormalSpace_exampleZ (h _ isNormalSpace_prod_alexOfDiscrete exampleZ)

end Engelking
