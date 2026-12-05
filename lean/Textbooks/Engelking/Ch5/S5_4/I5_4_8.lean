import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_4.I5_4_1
import Engelking.Ch5.S5_4.I5_4_6
import Engelking.Ch5.S5_4.I5_4_7
open Set Topology
namespace Engelking

universe u

/-- Two disjoint closed sets form a discrete family when indexed by `ULift Bool`: the index `true`
stands for the first set and `false` for the second. The neighbourhood used at a point is the complement
of the set not containing it. -/
private theorem i548_discrete_pair {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    DiscreteFamily (fun b : ULift.{u} Bool => if b.down then A else B) := by
  intro x
  by_cases hxB : x ∈ B
  · -- `x ∉ A`, so `Aᶜ` is a neighbourhood of `x` missing `A`, hence meeting only the second set.
    refine ⟨Aᶜ, ⟨hA.isOpen_compl, fun hxA => Set.disjoint_left.1 hAB hxA hxB⟩, ?_⟩
    intro s hs t ht
    have key : ∀ b : ULift.{u} Bool, (Aᶜ ∩ (if b.down then A else B)).Nonempty → b.down = false := by
      rintro b ⟨y, hy1, hy2⟩
      cases h : b.down
      · rfl
      · rw [h] at hy2
        simp at hy2
        exact (hy1 hy2).elim
    exact ULift.ext ((key s hs).trans (key t ht).symm)
  · -- `x ∉ B`, so `Bᶜ` is a neighbourhood of `x` missing `B`, hence meeting only the first set.
    refine ⟨Bᶜ, ⟨hB.isOpen_compl, hxB⟩, ?_⟩
    intro s hs t ht
    have key : ∀ b : ULift.{u} Bool, (Bᶜ ∩ (if b.down then A else B)).Nonempty → b.down = true := by
      rintro b ⟨y, hy1, hy2⟩
      cases h : b.down
      · rw [h] at hy2
        simp at hy2
        exact (hy1 hy2).elim
      · rfl
    exact ULift.ext ((key s hs).trans (key t ht).symm)

/-- In a collectionwise normal space, two disjoint closed sets have disjoint open neighbourhoods. -/
private theorem i548_separate {X : Type u} [TopologicalSpace X] (hCWN : IsCollectionwiseNormal X)
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V := by
  obtain ⟨-, hC⟩ := hCWN
  obtain ⟨V, hVo, hVF, hVd⟩ := hC (ULift.{u} Bool) (fun b => if b.down then A else B)
    (fun b => by split_ifs <;> assumption) (i548_discrete_pair hA hB hAB)
  refine ⟨V (ULift.up true), V (ULift.up false), hVo _, hVo _, ?_, ?_, ?_⟩
  · simpa using hVF (ULift.up true)
  · simpa using hVF (ULift.up false)
  · refine Set.disjoint_left.2 fun x hx1 hx2 => ?_
    obtain ⟨U, hU, hsub⟩ := hVd x
    have h := hsub (show ULift.up true ∈ {s : ULift.{u} Bool | (U ∩ V s).Nonempty} from ⟨x, hU.2, hx1⟩)
      (show ULift.up false ∈ {s : ULift.{u} Bool | (U ∩ V s).Nonempty} from ⟨x, hU.2, hx2⟩)
    simp at h

/-- Engelking 5.4.8 (Alexandroff's metrization criterion). A topological space is metrizable exactly when it is
collectionwise normal and has a point-regular base. -/
theorem isMetrizable_iff_collectionwiseNormal_and_exists_isPointRegularBase
    (X : Type u) [TopologicalSpace X] :
    IsMetrizable X ↔ IsCollectionwiseNormal X ∧ ∃ 𝓑 : Set (Set X), IsPointRegularBase 𝓑 := by
  constructor
  · intro hM
    -- Metrizable spaces are collectionwise normal (Bing), and have a regular base (5.4.6), which is
    -- in particular point-regular.
    have hCWN : IsCollectionwiseNormal X :=
      ((isMetrizable_iff_collectionwiseNormal_and_development X).1 hM).1
    obtain ⟨-, 𝓑, h𝓑⟩ := (isMetrizable_iff_t1_and_exists_isRegularBase X).1 hM
    exact ⟨hCWN, 𝓑, h𝓑.isPointRegularBase⟩
  · rintro ⟨hCWN, 𝓑, h𝓑⟩
    -- Collectionwise normal spaces are `T₂`: distinct points are separated by singletons.
    have hT1 : T1Space X := hCWN.1
    have : T2Space X := by
      refine (t2Space_iff X).2 fun x y hxy => ?_
      obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ :=
        i548_separate hCWN isClosed_singleton isClosed_singleton (Set.disjoint_singleton.2 hxy)
      exact ⟨U, V, hU, hV, Set.singleton_subset_iff.1 hxU, Set.singleton_subset_iff.1 hyV, hUV⟩
    -- Lemma 5.4.7 gives a development, and Bing's criterion then gives metrizability.
    obtain ⟨W, hW⟩ := ((hausdorff_tfae_pointRegularBase_weaklyParacompact_development X).1.1 ⟨𝓑, h𝓑⟩).2
    exact (isMetrizable_iff_collectionwiseNormal_and_development X).2 ⟨hCWN, W, hW⟩

end Engelking
