/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SineGate
public import TopologyByExample.Theorems.ArclessCuts
public import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Resolving a point-finite family of cuts simultaneously

Pull the sine construction over zero back along each of the continuous
functions. Off the cuts the projection is a homeomorphism. A path cannot
enter or leave a cut, so its projection is constant. The fibres of the
projection have no nonconstant paths either.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.ArclessPol

/-- A continuous map on a compact space embeds any part on which each
point is the unique preimage of its value in the entire space. -/
theorem embedding_at_unique {A B : Type*} [TopologicalSpace A] [CompactSpace A]
    [TopologicalSpace B] [T2Space B] {f : A → B} (hf : Continuous f) {S : Set A}
    (hu : ∀ x ∈ S, ∀ y, f x = f y → x = y) :
    IsEmbedding (fun x : S ↦ f x.val) := by
  refine ⟨⟨?_⟩, fun x y he ↦ Subtype.ext (hu _ x.property _ he)⟩
  ext U
  rw [isOpen_induced_iff]
  constructor
  · intro ho
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
    refine ⟨(f '' Vᶜ)ᶜ, (hv.isClosed_compl.isCompact.image hf).isClosed.isOpen_compl, ?_⟩
    ext x
    change f x.val ∉ f '' Vᶜ ↔ x.val ∈ V
    constructor
    · exact fun h ↦ by_contra fun hn ↦ h ⟨_, hn, rfl⟩
    · rintro h ⟨y, hy, he⟩
      exact hy ((hu _ x.property y he.symm) ▸ h)
  · rintro ⟨V, hv, rfl⟩
    exact hv.preimage (hf.comp continuous_subtypeVal)

namespace Cuts

variable {X : Type*} [TopologicalSpace X] {M : Set X} (s : Cuts M)

/-- The space projecting to X with a sine fibre over each cut. -/
abbrev Lift := {z : X × (s.Index → SineGate.Space) | ∀ i, SineGate.base (z.2 i) = s.d i z.1}

/-- Forget the additional coordinates. -/
def proj : C(s.Lift, X) := ⟨fun z ↦ z.val.1, continuous_fst.comp continuous_subtypeVal⟩

/-- A single sine coordinate of the lift. -/
def coord (i : s.Index) : C(s.Lift, SineGate.Space) :=
  ⟨fun z ↦ z.val.2 i, (continuous_apply i).comp (continuous_snd.comp continuous_subtypeVal)⟩

/-- The equations defining the lift are closed. -/
theorem compact [CompactSpace X] : CompactSpace s.Lift := by
  apply isCompact_iff_compactSpace.mp
  apply IsClosed.isCompact
  simp only [ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_eq
    (SineGate.base.continuous.comp ((continuous_apply i).comp continuous_snd))
    ((s.d i).continuous.comp continuous_fst)

/-- All the coordinates can be lifted independently. -/
theorem onto : Function.Surjective s.proj := by
  intro x
  choose z hz using fun i ↦ SineGate.onto (s.d i x)
  exact ⟨⟨(x, z), hz⟩, rfl⟩

/-- A coordinate is forced off its own zero set. -/
theorem eq_coord {x y : s.Lift} (h : s.proj x = s.proj y)
    {i : s.Index} (hi : s.d i (s.proj x) ≠ 0) : s.coord i x = s.coord i y := by
  have hx : SineGate.base (s.coord i x) = s.d i (s.proj x) := x.property i
  have hy : SineGate.base (s.coord i y) = s.d i (s.proj y) := y.property i
  exact SineGate.unique (hx.trans_ne hi) (hx.trans ((congrArg (s.d i) h).trans hy.symm))

/-- Every path projects to a singleton and is constant in that fibre. -/
theorem tpd : TotallyPathDisconnectedSpace s.Lift := by
  constructor
  rintro x y ⟨γ⟩
  have : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by norm_num⟩)
  let u : unitInterval → X := s.proj ∘ γ
  have he : (range u).Subsingleton := by
    refine s.detect _ (isPreconnected_range (s.proj.continuous.comp γ.continuous)) ?_
    rintro i _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ ha
    have hm : Joined (s.coord i (γ a)) (s.coord i (γ b)) :=
      ((PathConnectedSpace.joined a b).map γ.continuous).map (s.coord i).continuous
    have hz : SineGate.base (s.coord i (γ a)) = 0 := ((γ a).property i).trans ha
    have hw : SineGate.base (s.coord i (γ b)) = s.d i (u b) := (γ b).property i
    rw [← hw, ← SineGate.stays hm hz, hz]
  have hp : s.proj x = s.proj y := he ⟨0, by simp [u]⟩ ⟨1, by simp [u]⟩
  refine Subtype.ext (Prod.ext hp (funext fun i ↦ ?_))
  by_cases hi : s.d i (s.proj x) = 0
  · exact SineGate.stays ((show Joined x y from ⟨γ⟩).map (s.coord i).continuous)
      ((x.property i).trans hi)
  · exact s.eq_coord hp hi

variable [CompactSpace X] [MetrizableSpace X]

/-- Over the original totally disconnected part all the additional coordinates
are unique, and the projection restricts to a homeomorphism. -/
def over : (s.proj ⁻¹' M) ≃ₜ M := by
  have := s.compact
  have he : IsEmbedding (fun x : s.proj ⁻¹' M ↦ s.proj x.val) := by
    apply embedding_at_unique s.proj.continuous
    intro x hx y hy
    exact Subtype.ext (Prod.ext hy (funext fun i ↦ s.eq_coord hy ((s.off _).mp hx i)))
  have hr : range (fun x : s.proj ⁻¹' M ↦ s.proj x.val) = M := by
    refine Subset.antisymm (by rintro _ ⟨x, rfl⟩; exact x.property) ?_
    intro x hx
    obtain ⟨z, rfl⟩ := s.onto x
    exact ⟨⟨z, hx⟩, rfl⟩
  exact he.toHomeomorph.trans (Homeomorph.setCongr hr)

/-- All but finitely many added coordinates have singleton fibres. On any
part with the same finite list of exceptions, keep only those coordinates. -/
theorem keep {S : Set s.Lift} (J : Finset s.Index)
    (hj : ∀ z ∈ S, ∀ i, s.d i (s.proj z) = 0 → i ∈ J) :
    IsEmbedding (fun z : S ↦ (s.proj z.val, fun i : J ↦ s.coord i.val z.val)) := by
  have := s.compact
  let f (z : s.Lift) := (s.proj z, fun i : J ↦ s.coord i.val z)
  have hf : Continuous f :=
    s.proj.continuous.prodMk (continuous_pi fun i ↦ (s.coord i.val).continuous)
  refine embedding_at_unique hf ?_
  intro x hx y hy
  have he := congrArg Prod.fst hy
  refine Subtype.ext (Prod.ext he (funext fun i ↦ ?_))
  by_cases hi : s.d i (s.proj x) = 0
  · exact congrFun (congrArg Prod.snd hy) ⟨i, hj x hx i hi⟩
  exact s.eq_coord he hi

end Cuts

end TopologyByExample.ArclessPol
