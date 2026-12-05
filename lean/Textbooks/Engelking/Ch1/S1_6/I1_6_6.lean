import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_4.I1_4_1
open Set Topology
namespace Engelking

universe u v w

/-- Index set of the net of neighbourhoods of a point `x`: a neighbourhood `U` is wrapped so
that it can live in `Type (max u v)`. Neighbourhoods are ordered by reverse inclusion. -/
structure NbhdIdx6 (X : Type u) [TopologicalSpace X] (x : X) : Type (max u v) where
  up ::
  nb : {U : Set X // IsNbhd x U}

/-- `a ≤ b` iff the neighbourhood of `b` is contained in that of `a`. -/
instance nbhdIdx6Preorder {X : Type u} [TopologicalSpace X] (x : X) :
    Preorder (NbhdIdx6.{u, v} X x) where
  le a b := b.nb.1 ⊆ a.nb.1
  le_refl _ := subset_rfl
  le_trans _ _ _ h₁ h₂ := h₂.trans h₁

/-- Any two neighbourhoods have their intersection as a common refinement. -/
instance nbhdIdx6Directed {X : Type u} [TopologicalSpace X] (x : X) :
    IsDirected (NbhdIdx6.{u, v} X x) (· ≤ ·) :=
  ⟨fun a b =>
    ⟨NbhdIdx6.up ⟨a.nb.1 ∩ b.nb.1, a.nb.2.1.inter b.nb.2.1, a.nb.2.2, b.nb.2.2⟩,
      inter_subset_left, inter_subset_right⟩⟩

instance nbhdIdx6Nonempty {X : Type u} [TopologicalSpace X] (x : X) :
    Nonempty (NbhdIdx6.{u, v} X x) :=
  ⟨NbhdIdx6.up ⟨univ, isOpen_univ, mem_univ x⟩⟩

/-- Engelking 1.6.6. A map `f` between topological spaces is continuous if and only if, for
every net `S` in the domain, the image under `f` of the limit set of `S` is contained in the
limit set of the image net `f ∘ S`. -/
theorem continuous_iff_image_lim_subset_lim_map {X : Type u} {Y : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) :
    Continuous f ↔ ∀ S : Net.{u, max u v} X, f '' S.lim ⊆ Net.lim.{w, max u v} (Net.map.{u, max u v, w} f S) := by
  constructor
  · -- Continuity transports neighbourhoods of a limit point to neighbourhoods of its image.
    intro hf S
    rintro _ ⟨x, hx, rfl⟩ U hU
    have hpre : IsNbhd x (f ⁻¹' U) := ⟨hf.isOpen_preimage U hU.1, hU.2⟩
    obtain ⟨σ₀, h⟩ := hx (f ⁻¹' U) hpre
    exact ⟨σ₀, fun σ hσ => h σ hσ⟩
  · intro h
    refine continuous_def.2 fun V hV => ?_
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    by_contra hc
    -- If no open set around `x` inside `f ⁻¹' V` exists, every neighbourhood of `x` contains
    -- a point whose image lies outside `V`. Choosing one such point for each neighbourhood
    -- gives a net converging to `x` whose image cannot converge to `f x`.
    have hbad : ∀ I : NbhdIdx6.{u, v} X x, ∃ a ∈ I.nb.1, f a ∉ V := by
      intro I
      by_contra hI
      simp only [not_exists, not_and, not_not] at hI
      exact hc ⟨I.nb.1, fun a ha => hI a ha, I.nb.2.1, I.nb.2.2⟩
    choose a ha hfa using hbad
    let S : Net.{u, max u v} X := { Idx := NbhdIdx6.{u, v} X x, pt := a }
    have hS : x ∈ S.lim := by
      intro U hU
      refine ⟨NbhdIdx6.up ⟨U, hU⟩, fun σ hσ => ?_⟩
      have hsub : σ.nb.1 ⊆ U := hσ
      exact hsub (ha σ)
    have hfx : f x ∈ Net.lim (Net.map f S) := h S (Set.mem_image_of_mem f hS)
    have hfV : IsNbhd (f x) V := ⟨hV, hx⟩
    obtain ⟨σ₀, hσ₀⟩ := hfx V hfV
    exact hfa σ₀ (hσ₀ σ₀ le_rfl)

end Engelking
