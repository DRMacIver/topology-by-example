import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.5.D.functionally-closed-union-intersection (auxiliary construction). The pointwise
product of two maps `X → I`, as a map `X → I`. -/
-- LOCAL DEF
def mulI (f g : X → unitInterval) : X → unitInterval :=
  fun x => ⟨(f x : ℝ) * (g x : ℝ), unitInterval.mul_mem (f x).2 (g x).2⟩

/-- Engelking 1.5.D.functionally-closed-union-intersection (auxiliary construction). The pointwise
average of two maps `X → I`, as a map `X → I`. -/
-- LOCAL DEF
noncomputable def avgI (f g : X → unitInterval) : X → unitInterval :=
  fun x => ⟨((f x : ℝ) + (g x : ℝ)) / 2, by
    have h1 := (f x).2
    have h2 := (g x).2
    exact ⟨by linarith [h1.1, h2.1], by linarith [h1.2, h2.2]⟩⟩

/-- Engelking 1.5.D.functionally-closed-union-intersection. For continuous `f, g : X → I`, the
pointwise product is continuous. -/
theorem continuous_mulI {f g : X → unitInterval} (hf : Continuous f) (hg : Continuous g) :
    Continuous (mulI f g) := by
  refine Continuous.subtype_mk ?_ _
  exact (continuous_subtype_val.comp hf).mul (continuous_subtype_val.comp hg)

/-- Engelking 1.5.D.functionally-closed-union-intersection. For continuous `f, g : X → I`, the
pointwise average is continuous. -/
theorem continuous_avgI {f g : X → unitInterval} (hf : Continuous f) (hg : Continuous g) :
    Continuous (avgI f g) := by
  refine Continuous.subtype_mk ?_ _
  exact (((continuous_subtype_val.comp hf).add (continuous_subtype_val.comp hg))).div_const 2

omit [TopologicalSpace X] in
/-- Engelking 1.5.D.functionally-closed-union-intersection. The zero set of the pointwise product
of `f` and `g` is the union of the zero sets of `f` and `g`. -/
theorem preimage_zero_mulI_eq_union (f g : X → unitInterval) :
    mulI f g ⁻¹' {0} = f ⁻¹' {0} ∪ g ⁻¹' {0} := by
  ext x
  simp only [mem_preimage, mem_singleton_iff, mem_union, mulI, Subtype.ext_iff,
    Set.Icc.coe_zero]
  exact mul_eq_zero

omit [TopologicalSpace X] in
/-- Engelking 1.5.D.functionally-closed-union-intersection. The zero set of the pointwise average
of `f` and `g` is the intersection of the zero sets of `f` and `g`. -/
theorem preimage_zero_avgI_eq_inter (f g : X → unitInterval) :
    avgI f g ⁻¹' {0} = f ⁻¹' {0} ∩ g ⁻¹' {0} := by
  ext x
  have h1 := (f x).2
  have h2 := (g x).2
  simp only [mem_preimage, mem_singleton_iff, mem_inter_iff, avgI, Subtype.ext_iff,
    Set.Icc.coe_zero]
  constructor
  · intro h
    exact ⟨by linarith [h1.1, h2.1], by linarith [h1.1, h2.1]⟩
  · rintro ⟨h3, h4⟩
    rw [h3, h4]
    norm_num

/-- Engelking 1.5.D.functionally-closed-union-intersection. The union of two functionally closed
sets is functionally closed. -/
theorem isFunctionallyClosed_union {A B : Set X} (hA : IsFunctionallyClosed A)
    (hB : IsFunctionallyClosed B) :
    IsFunctionallyClosed (A ∪ B) := by
  obtain ⟨f, hf, rfl⟩ := hA
  obtain ⟨g, hg, rfl⟩ := hB
  exact ⟨mulI f g, continuous_mulI hf hg, (preimage_zero_mulI_eq_union f g).symm⟩

/-- Engelking 1.5.D.functionally-closed-union-intersection. The intersection of two functionally
closed sets is functionally closed. -/
theorem isFunctionallyClosed_inter {A B : Set X} (hA : IsFunctionallyClosed A)
    (hB : IsFunctionallyClosed B) :
    IsFunctionallyClosed (A ∩ B) := by
  obtain ⟨f, hf, rfl⟩ := hA
  obtain ⟨g, hg, rfl⟩ := hB
  exact ⟨avgI f g, continuous_avgI hf hg, (preimage_zero_avgI_eq_inter f g).symm⟩

/-- Engelking 1.5.D.functionally-closed-union-intersection. The union of finitely many functionally
closed sets is functionally closed. -/
theorem isFunctionallyClosed_biUnion_finset {ι : Type v} (s : Finset ι) (A : ι → Set X)
    (hA : ∀ i ∈ s, IsFunctionallyClosed (A i)) :
    IsFunctionallyClosed (⋃ i ∈ s, A i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, Set.iUnion_false, Set.iUnion_empty]
    exact ⟨fun _ => 1, continuous_const, by ext x; simp⟩
  | insert a s ha ih =>
    rw [Finset.set_biUnion_insert]
    exact isFunctionallyClosed_union (hA a (Finset.mem_insert_self a s))
      (ih fun i hi => hA i (Finset.mem_insert_of_mem hi))

/-- Engelking 1.5.D.functionally-closed-union-intersection. The intersection of finitely many
functionally closed sets is functionally closed. -/
theorem isFunctionallyClosed_biInter_finset {ι : Type v} (s : Finset ι) (A : ι → Set X)
    (hA : ∀ i ∈ s, IsFunctionallyClosed (A i)) :
    IsFunctionallyClosed (⋂ i ∈ s, A i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, Set.iInter_false, Set.iInter_univ]
    exact ⟨fun _ => 0, continuous_const, by ext x; simp⟩
  | insert a s ha ih =>
    rw [Finset.set_biInter_insert]
    exact isFunctionallyClosed_inter (hA a (Finset.mem_insert_self a s))
      (ih fun i hi => hA i (Finset.mem_insert_of_mem hi))

end Engelking
