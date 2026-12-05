import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_5
open Set Topology
namespace Engelking

universe u

/-- For a mapping `f` of a subspace `A` and a point `x`, the set of all points of `Y` that are
limit points of `f` along every neighbourhood of `x`: the intersection of the closures of the
images `f(A ∩ U)` over all neighbourhoods `U` of `x`. -/
private def clusterSet {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {A : Set X}
    (f : A → Y) (x : X) : Set Y :=
  ⋂ s : {s : Set X // s ∈ 𝓝 x}, closure (f '' (Subtype.val ⁻¹' s.1))

private theorem mem_clusterSet {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {A : Set X} (f : A → Y) (x : X) (y : Y) :
    y ∈ clusterSet f x ↔ ∀ s : Set X, s ∈ 𝓝 x → y ∈ closure (f '' (Subtype.val ⁻¹' s)) := by
  simp only [clusterSet, mem_iInter, Subtype.forall]

/-- A dense subspace meets every neighbourhood. -/
private theorem nonempty_preimage_of_nhds {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : Dense A) {x : X} {s : Set X} (hs : s ∈ 𝓝 x) : (Subtype.val ⁻¹' s : Set A).Nonempty := by
  obtain ⟨a, haA, has⟩ := hA.inter_nhds_nonempty hs
  exact ⟨⟨a, haA⟩, has⟩

/-- The sets `closure (f (A ∩ U))` have the finite intersection property, so by compactness of
`Y` their intersection is nonempty. -/
private theorem clusterSet_nonempty {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {A : Set X} (hA : Dense A) (f : A → Y) (hY : Engelking.IsCompactSpace Y) (x : X) :
    (clusterSet f x).Nonempty := by
  have := hY.2
  have key := (Engelking.compactSpace_iff_closed_fip (X := Y)).1 inferInstance
    (S := {s : Set X // s ∈ 𝓝 x})
    (fun s => closure (f '' (Subtype.val ⁻¹' s.1))) (fun s => isClosed_closure) ?_
  · exact key
  · refine ⟨⟨⟨univ, Filter.univ_mem⟩⟩, fun T hT => ?_⟩
    have hW : (⋂ s ∈ T, s.1) ∈ 𝓝 x := (Filter.biInter_finset_mem T).2 fun s _ => s.2
    obtain ⟨a, ha⟩ := nonempty_preimage_of_nhds hA hW
    have ha' : (a : X) ∈ ⋂ s ∈ T, s.1 := ha
    refine ⟨f a, ?_⟩
    simp only [mem_iInter]
    intro s hs
    apply subset_closure
    refine ⟨a, ?_, rfl⟩
    exact (mem_iInter₂.1 ha') s hs

/-- If `x ∈ X`, `y₁, y₂` both lie in `clusterSet f x`, and `Y` is compact Hausdorff, then `y₁ = y₂`.
This is the step where the disjoint-closure condition is used. -/
private theorem clusterSet_subsingleton {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {A : Set X} (f : A → Y) (hY : Engelking.IsCompactSpace Y)
    (H : ∀ B₁ B₂ : Set Y, IsClosed B₁ → IsClosed B₂ → Disjoint B₁ B₂ →
      Disjoint (closure (Subtype.val '' (f ⁻¹' B₁))) (closure (Subtype.val '' (f ⁻¹' B₂))))
    (x : X) {y₁ y₂ : Y} (h₁ : y₁ ∈ clusterSet f x) (h₂ : y₂ ∈ clusterSet f x) : y₁ = y₂ := by
  by_contra hne
  have := hY.2
  have := hY.1
  obtain ⟨u, hy₁u, hu, v, hy₂v, hv, huv⟩ := exists_open_nhds_disjoint_closure hne
  have hdisj := H (closure u) (closure v) isClosed_closure isClosed_closure
    huv
  -- Key step: if `x` lies outside the closure of the preimage of `B ⊇ u`, then a point of
  -- `clusterSet f x` in `u` is impossible.
  have aux : ∀ (B u : Set Y), IsOpen u → u ⊆ B → ∀ y : Y, y ∈ clusterSet f x → y ∈ u →
      x ∉ closure (Subtype.val '' (f ⁻¹' B)) → False := by
    intro B u hu' hsub y hy hyu hx
    have hUc : (closure (Subtype.val '' (f ⁻¹' B)))ᶜ ∈ 𝓝 x :=
      isOpen_compl_iff.2 isClosed_closure |>.mem_nhds hx
    have hy' := (mem_clusterSet f x y).1 hy _ hUc
    have hsub' : closure (f '' (Subtype.val ⁻¹' (closure (Subtype.val '' (f ⁻¹' B)))ᶜ))
        ⊆ uᶜ := by
      apply closure_minimal _ hu'.isClosed_compl
      rintro _ ⟨a, ha, rfl⟩ hfa
      exact ha (subset_closure ⟨a, hsub hfa, rfl⟩)
    exact hsub' hy' hyu
  by_cases hx : x ∈ closure (Subtype.val '' (f ⁻¹' closure u))
  · have hx' := Set.disjoint_left.1 hdisj hx
    exact aux (closure v) v hv subset_closure y₂ h₂ hy₂v hx'
  · exact aux (closure u) u hu subset_closure y₁ h₁ hy₁u hx

/-- Engelking 3.2.1. Let `A` be a dense subspace of `X` and `f : A → Y` a continuous map into a
compact space `Y`. Then `f` is continuously extendable over `X` if and only if, for every pair of
disjoint closed subsets `B₁, B₂` of `Y`, the preimages `f⁻¹(B₁)` and `f⁻¹(B₂)` have disjoint closures
in `X`. -/
theorem isContinuouslyExtendable_iff_disjoint_closures_preimage
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (A : Set X) (hA : Dense A) (f : A → Y) (hf : Continuous f)
    (hY : Engelking.IsCompactSpace Y) :
    Engelking.IsContinuouslyExtendable A f ↔
      ∀ B₁ B₂ : Set Y, IsClosed B₁ → IsClosed B₂ → Disjoint B₁ B₂ →
        Disjoint (closure (Subtype.val '' (f ⁻¹' B₁))) (closure (Subtype.val '' (f ⁻¹' B₂))) := by
  -- Continuity of `f` is not needed for this equivalence; referenced only to keep the signature.
  have _hfCont : Continuous f := hf
  constructor
  · rintro ⟨F, hF, hFf⟩ B₁ B₂ h₁ h₂ hdis
    have hval : ∀ B : Set Y, IsClosed B →
        closure (Subtype.val '' (f ⁻¹' B)) ⊆ F ⁻¹' B := by
      intro B hB
      apply closure_minimal _ (hB.preimage hF)
      rintro _ ⟨a, ha, rfl⟩
      have hFa : F a = f a := congrFun hFf a
      show F a ∈ B
      rw [hFa]
      exact ha
    exact Disjoint.mono (hval B₁ h₁) (hval B₂ h₂) (hdis.preimage F)
  · intro H
    have hsing : ∀ x : X, ∃! y : Y, y ∈ clusterSet f x := by
      intro x
      obtain ⟨y₀, hy₀⟩ := clusterSet_nonempty hA f hY x
      exact ⟨y₀, hy₀, fun y hy => clusterSet_subsingleton f hY H x hy hy₀⟩
    choose F hF hu using hsing
    refine ⟨F, ?_, ?_⟩
    · -- Continuity: use the finite reduction of Lemma 3.1.5 in the compact space `Y`.
      refine continuous_iff_continuousAt.2 fun x => ?_
      show Filter.Tendsto F (𝓝 x) (𝓝 (F x))
      rw [tendsto_nhds]
      intro V hV hFxV
      have hsub : (⋂ s : {s : Set X // s ∈ 𝓝 x},
          closure (f '' (Subtype.val ⁻¹' s.1))) ⊆ V := by
        intro y hy
        have hyc : y ∈ clusterSet f x := hy
        have := hu x y hyc
        rw [this]
        exact hFxV
      obtain ⟨T, hT⟩ := Engelking.exists_finset_iInter_subset_of_compactSpace (X := Y) hV hY
        (fun s : {s : Set X // s ∈ 𝓝 x} => closure (f '' (Subtype.val ⁻¹' s.1)))
        (fun s => isClosed_closure) hsub
      have hW : (⋂ s ∈ T, s.1) ∈ 𝓝 x := (Filter.biInter_finset_mem T).2 fun s _ => s.2
      have hUx : interior (⋂ s ∈ T, s.1) ∈ 𝓝 x := interior_mem_nhds.2 hW
      have hsub2 : closure (f '' (Subtype.val ⁻¹' interior (⋂ s ∈ T, s.1))) ⊆
          ⋂ s ∈ T, closure (f '' (Subtype.val ⁻¹' s.1)) :=
        subset_iInter₂ fun s hs => closure_mono
          (image_mono (preimage_mono (interior_subset.trans (iInter₂_subset s hs))))
      filter_upwards [hUx] with z hz
      have hzU : interior (⋂ s ∈ T, s.1) ∈ 𝓝 z :=
        isOpen_interior.mem_nhds hz
      have hFz : F z ∈ closure (f '' (Subtype.val ⁻¹' interior (⋂ s ∈ T, s.1))) :=
        (mem_clusterSet f z (F z)).1 (hF z) _ hzU
      exact hT (hsub2 hFz)
    · funext a
      have hfa : f a ∈ clusterSet f (a : X) := by
        rw [mem_clusterSet]
        intro s hs
        have has : (a : X) ∈ s := mem_of_mem_nhds hs
        exact subset_closure ⟨a, has, rfl⟩
      exact (hu (a : X) (f a) hfa).symm

end Engelking
