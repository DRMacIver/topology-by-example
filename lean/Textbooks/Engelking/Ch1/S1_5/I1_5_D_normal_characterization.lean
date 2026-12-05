import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.normal-characterization. For a `T₁`-space, normality is equivalent to the
following: whenever a closed set `F` lies in an open set `V`, there is an open `U` with `F ⊆ U`
and `closure U ⊆ V`. -/
theorem isNormalSpace_iff_exists_open_closure_subset {X : Type u} [TopologicalSpace X] [T1Space X] :
    IsNormalSpace X ↔
      ∀ F V : Set X, IsClosed F → IsOpen V → F ⊆ V →
        ∃ U : Set X, IsOpen U ∧ F ⊆ U ∧ closure U ⊆ V := by
  unfold IsNormalSpace
  constructor
  · -- Normality gives `U ⊇ F` and `W ⊇ Vᶜ` with `U ∩ W = ∅`; then `closure U ⊆ Wᶜ ⊆ V`.
    rintro ⟨-, h⟩ F V hF hV hFV
    have hd : Disjoint F Vᶜ := Set.disjoint_left.2 fun x hxF hxV => hxV (hFV hxF)
    obtain ⟨U, W, hU, hW, hFU, hVW, hUW⟩ :=
      h F Vᶜ hF hV.isClosed_compl (disjoint_iff_inter_eq_empty.1 hd)
    refine ⟨U, hU, hFU, ?_⟩
    have hUW' : U ⊆ Wᶜ := fun x hxU hxW =>
      (Set.disjoint_left.1 (disjoint_iff_inter_eq_empty.2 hUW)) hxU hxW
    exact (closure_minimal hUW' hW.isClosed_compl).trans
      (fun x hx => by_contra fun hxV => hx (hVW hxV))
  · -- Given the closure property, the two disjoint closed sets `A`, `B` are separated by
    -- `U ⊇ A` and `(closure U)ᶜ ⊇ B`.
    intro h
    refine ⟨‹T1Space X›, fun A B hA hB hd => ?_⟩
    have hd' : Disjoint A B := disjoint_iff_inter_eq_empty.2 hd
    obtain ⟨U, hU, hAU, hcl⟩ :=
      h A Bᶜ hA hB.isOpen_compl fun x hxA => Set.disjoint_left.1 hd' hxA
    refine ⟨U, (closure U)ᶜ, hU, isClosed_closure.isOpen_compl, hAU,
      fun x hxB hxc => hcl hxc hxB, ?_⟩
    exact disjoint_iff_inter_eq_empty.1 (Set.disjoint_left.2 fun x hxU hxc => hxc (subset_closure hxU))

end Engelking
