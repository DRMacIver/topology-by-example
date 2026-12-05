import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_10.I3_10_12
import Engelking.Ch3.S3_10.I3_10_22

open Set Topology

namespace Engelking

universe u

/-- Helper: a family whose members are contained in a locally finite family is locally finite. -/
private theorem locallyFiniteFamily_mono_helper {X : Type*} [TopologicalSpace X] {S : Type*}
    (A C : S → Set X) (hsub : ∀ s, A s ⊆ C s) (hC : LocallyFiniteFamily C) :
    LocallyFiniteFamily A := by
  intro x
  obtain ⟨U, hU, hfin⟩ := hC x
  exact ⟨U, hU, hfin.subset fun s hs => hs.mono (inter_subset_inter_right _ (hsub s))⟩

/-- Engelking 3.10.26. The Cartesian product of a pseudocompact space and a pseudocompact k-space
is pseudocompact. -/
theorem isPseudocompactSpace_prod {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsPseudocompactSpace X) (hY : IsPseudocompactSpace Y) (hYk : IsKSpace Y) :
    IsPseudocompactSpace (X × Y) := by
  have hXc := isTychonoff_iff.1 hX.1
  have hYc := isTychonoff_iff.1 hY.1
  have : T1Space X := hXc.1
  have : CompletelyRegularSpace X := hXc.2
  have : T1Space Y := hYc.1
  have : CompletelyRegularSpace Y := hYc.2
  have hXT2 : T2Space X := by
    have := isTychonoff_iff_t35Space.1 hX.1
    infer_instance
  have hXYT : IsTychonoff (X × Y) := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  -- Condition (ii) of 3.10.22 for the two factors.
  have hiiX : ∀ (S : Type u) (A : S → Set X), (∀ s, IsOpen (A s)) → (∀ s, (A s).Nonempty) →
      LocallyFiniteFamily A → Finite S := by
    have T := tfae_isPseudocompactSpace_locallyFinite.{u, u} hX.1
    exact (T.out 1 2).mp hX
  have hiiY : ∀ (S : Type u) (A : S → Set Y), (∀ s, IsOpen (A s)) → (∀ s, (A s).Nonempty) →
      LocallyFiniteFamily A → Finite S := by
    have T := tfae_isPseudocompactSpace_locallyFinite.{u, u} hY.1
    exact (T.out 1 2).mp hY
  -- Condition (ii) of 3.10.22 for the product.
  have hiiXY : ∀ (S : Type u) (A : S → Set (X × Y)), (∀ s, IsOpen (A s)) →
      (∀ s, (A s).Nonempty) → LocallyFiniteFamily A → Finite S := by
    intro S A hopen hne hlf
    by_contra hfin
    have hinf : Infinite S := not_finite_iff_infinite.mp hfin
    have hS : Cardinal.aleph0 ≤ Cardinal.mk S := Cardinal.infinite_iff.1 hinf
    -- Every nonempty open set of the product contains a nonempty open box.
    have hbox : ∀ s, ∃ (u : Set X) (v : Set Y), IsOpen u ∧ IsOpen v ∧ (u ×ˢ v).Nonempty ∧
        u ×ˢ v ⊆ A s := by
      intro s
      obtain ⟨⟨x, y⟩, hxy⟩ := hne s
      obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := isOpen_prod_iff.1 (hopen s) x y hxy
      exact ⟨u, v, hu, hv, ⟨(x, y), hxu, hyv⟩, huv⟩
    choose U V hUo hVo hUVne hUVsub using hbox
    have hloc : LocallyFiniteFamily (fun s => U s ×ˢ V s) :=
      locallyFiniteFamily_mono_helper (fun s => U s ×ˢ V s) A hUVsub hlf
    obtain ⟨S₀, hS₀inf, hcase⟩ :=
      exists_infinite_locallyFinite_fst_or_snd_of_locallyFinite_prod hYk hS U V hUVne hloc
    rcases hcase with hUlf | hVlf
    · have hfinS₀ : Finite S₀ :=
        hiiX S₀ (fun s : S₀ => U s) (fun s => hUo s) (fun s => (hUVne s).fst) hUlf
      exact hS₀inf (Set.finite_coe_iff.mp hfinS₀)
    · have hfinS₀ : Finite S₀ :=
        hiiY S₀ (fun s : S₀ => V s) (fun s => hVo s) (fun s => (hUVne s).snd) hVlf
      exact hS₀inf (Set.finite_coe_iff.mp hfinS₀)
  have T := tfae_isPseudocompactSpace_locallyFinite.{u, u} hXYT
  exact (T.out 2 1).mp hiiXY

end Engelking
