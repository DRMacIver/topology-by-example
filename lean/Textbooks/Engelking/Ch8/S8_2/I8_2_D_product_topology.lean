import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: in a uniform space whose topology `T` is induced by `U`, every ball `B(a, V)` with
`V ∈ U` contains a `T`-open set containing `a`. This is the usual fact that balls are neighbourhoods. -/
private lemma exists_open_sub_ball {X : Type u} {U : Set (Set (X × X))} {T : TopologicalSpace X}
    (hU : IsUniformity U) (hind : InducedBy U T) (a : X) {V : Set (X × X)} (hV : V ∈ U) :
    ∃ O : Set X, IsOpen[T] O ∧ a ∈ O ∧ O ⊆ ballOf a V := by
  have hVu : SetRel.inv V ∈ @uniformity X hU.uniformSpace := by
    rw [hU.uniformity_eq, (hU.diag V hV).2]
    exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
  have hb : ballOf a V ∈ @nhds X hU.uniformSpace.toTopologicalSpace a :=
    @SetRel.ball_mem_nhds X hU.uniformSpace a (SetRel.inv V) hVu
  have hT : hU.uniformSpace.toTopologicalSpace = T := by
    refine TopologicalSpace.ext_iff.2 fun G => ?_
    exact (isOpen_topOfUniformity_iff hU).trans (hind G).symm
  rw [hT] at hb
  obtain ⟨O, hOsub, hOopen, haO⟩ := mem_nhds_iff.1 hb
  exact ⟨O, hOopen, haO, hOsub⟩

/-- Engelking 8.2.D.product-topology. Let `(X_s, 𝒰_s)` be uniform spaces, each with the topology induced
by its uniformity. Then the topology induced on `∏_s X_s` by the product uniformity `∏_s 𝒰_s` is the
Tychonoff (product) topology. -/
theorem inducedBy_productUniformity_tychonoff {ι : Type u} {Z : ι → Type u}
    [∀ s, TopologicalSpace (Z s)] {U : ∀ s, Set (Set (Z s × Z s))}
    (hU : ∀ s, IsUniformity (U s)) (hind : ∀ s, InducedBy (U s) inferInstance) :
    InducedBy (productUniformity U) (inferInstance : TopologicalSpace (∀ s, Z s)) := by
  unfold InducedBy
  intro G
  constructor
  · intro hG x hxG
    obtain ⟨I, u, hu, hIG⟩ := isOpen_pi_iff.1 hG x hxG
    have key : ∀ a, ∃ V ∈ U a, a ∈ I → ballOf (x a) V ⊆ u a := by
      intro a
      by_cases ha : a ∈ I
      · obtain ⟨V, hV, hsub⟩ := (hind a (u a)).1 (hu a ha).1 (x a) (hu a ha).2
        exact ⟨V, hV, fun _ => hsub⟩
      · obtain ⟨V, hV⟩ := (hU a).nonempty
        exact ⟨V, hV, fun h => absurd h ha⟩
    choose V hVU hVsub using key
    have hdiag : ∀ s, IsDiagEntourage (V s) := fun s => (hU s).diag (V s) (hVU s)
    have hB : {p : (∀ s, Z s) × (∀ s, Z s) | ∀ s ∈ I, (p.1 s, p.2 s) ∈ V s} ∈
        productUniformity U := by
      refine ⟨⟨?_, ?_⟩, _, mem_productBase.2 ⟨I, V, hVU, rfl⟩, subset_rfl⟩
      · intro p hp s _
        have hp' : p.1 = p.2 := hp
        rw [hp']
        exact (hdiag s).1 rfl
      · ext p
        exact forall_congr' fun s => imp_congr_right fun _ => isDiag_mem_swap_iff (hdiag s) _ _
    refine ⟨_, hB, fun y hy => ?_⟩
    have hy' : ∀ s ∈ I, (x s, y s) ∈ V s := hy
    exact hIG (show y ∈ (I : Set ι).pi u from fun s hs => hVsub s hs (hy' s hs))
  · intro h
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨B, hB, hBG⟩ := h x hx
    obtain ⟨-, W', hW', hW'B⟩ := hB
    obtain ⟨F, W, hW, rfl⟩ := mem_productBase.1 hW'
    choose O hOopen hxO hOW using fun s => exists_open_sub_ball (hU s) (hind s) (x s) (hW s)
    refine ⟨Set.pi (F : Set ι) O, fun y hy => ?_, isOpen_set_pi F.finite_toSet (fun s _ => hOopen s),
      fun s _ => hxO s⟩
    have hy' : ∀ s ∈ F, y s ∈ O s := hy
    have hxy : (x, y) ∈ B := hW'B (fun s hs => hOW s (hy' s hs))
    exact hBG hxy

end Engelking
