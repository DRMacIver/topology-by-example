/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.Spaces.ArclessDecomposableProperties
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import TopologyByExample.Theorems.TinyBundle045
import TopologyByExample.Theorems.TinyBundle058

/-!
# Fixed points on the sine-insertion continuum

Each fibre of a coordinate projection is terminal. A continuum which meets a fibre
and extends outside it contains the whole fibre. For a continuous self-map, seek a
subcontinuum nested with its image. If both lie in a coordinate fibre, the next
height coordinate agrees somewhere with its value under the map. Terminality and
boundary bumping then produce another such subcontinuum in the smaller fibre.
Compactness gives a point where all coordinates agree.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SineInsertionFixedPoints

section Terminal

variable {X : Type} [TopologicalSpace X] [T2Space X]

private def Terminal (A : Set X) : Prop :=
  ∀ D : Set X, IsCompact D → IsPreconnected D → ∀ x ∈ D, x ∈ A → D ⊆ A ∨ A ⊆ D

private def Nested (f : X → X) (A : Set X) : Prop :=
  ∃ D : Set X, IsCompact D ∧ IsConnected D ∧ D ⊆ A ∧ f '' D ⊆ A ∧
    (f '' D ⊆ D ∨ D ⊆ f '' D)

private theorem crossing {E : Type} [TopologicalSpace E] [CompactSpace E] [ConnectedSpace E]
    [T2Space E] {g : E → X} (hg : Continuous g) {A : Set X} (ha : IsClosed A)
    (ht : Terminal A) {x : E} (hx : g x ∈ A) (hout : ∃ z, g z ∉ A) :
    ∃ B : Set E, IsCompact B ∧ IsConnected B ∧ g '' B = A := by
  let B := connectedComponentIn (g ⁻¹' A) x
  have hb : IsCompact B := (isClosed_connectedComponentIn_of_isClosed (ha.preimage hg) x).isCompact
  have hsub : B ⊆ g ⁻¹' A := connectedComponentIn_subset _ _
  refine ⟨B, hb, isConnected_connectedComponentIn_iff.mpr hx,
    Subset.antisymm (image_subset_iff.mpr hsub) ?_⟩
  intro y hy
  by_contra hmiss
  obtain ⟨z, hz⟩ := hout
  let V := (g ⁻¹' {y}ᶜ) ∩ {z}ᶜ
  have hv : IsOpen V :=
    (isClosed_singleton.isOpen_compl.preimage hg).inter isClosed_singleton.isOpen_compl
  have hbv : B ⊆ V := by
    intro b h
    exact ⟨fun he ↦ hmiss ⟨b, h, he⟩, fun he ↦ hz (he ▸ hsub h)⟩
  obtain ⟨U, hu, hbu, huv, _⟩ := exists_open_between_and_isCompact_closure hb hv hbv
  have hu' : U ≠ univ := fun he ↦
    (huv (subset_closure (he.symm ▸ mem_univ z))).2 rfl
  have hxu : x ∈ closure U := subset_closure (hbu (mem_connectedComponentIn hx))
  obtain ⟨b, hbc, _, hnb⟩ := DoubleMidset.boundary_bumping hu hu' hxu
  let C := connectedComponentIn (closure U) x
  have hc : IsCompact C := (isClosed_connectedComponentIn_of_isClosed isClosed_closure x).isCompact
  have hp : IsPreconnected C := isPreconnected_connectedComponentIn
  have hxc : x ∈ C := mem_connectedComponentIn hxu
  rcases ht _ (hc.image hg) (hp.image g hg.continuousOn) _ (mem_image_of_mem _ hxc) hx with h | h
  · exact hnb (hbu (hp.subset_connectedComponentIn hxc (image_subset_iff.mp h) hbc))
  · obtain ⟨w, hw, he⟩ := h hy
    exact (huv (connectedComponentIn_subset _ _ hw)).1 he

private theorem refine_nested {f : X → X} (hf : Continuous f) {A : Set X} (hn : Nested f A)
    (g : X → ℝ) (hg : Continuous g) :
    ∃ x ∈ A, f x ∈ A ∧ g x = g (f x) ∧
      ∀ C : Set X, IsCompact C → IsPreconnected C → Terminal C → x ∈ C → f x ∈ C → Nested f C := by
  obtain ⟨D, hd, hconn, hda, hfa, hnest⟩ := hn
  have he : ∃ x ∈ D, g x = g (f x) := by
    rcases hnest with h | h
    · obtain ⟨a, ha, hmin⟩ := hd.exists_isMinOn hconn.nonempty hg.continuousOn
      obtain ⟨b, hb, hmax⟩ := hd.exists_isMaxOn hconn.nonempty hg.continuousOn
      exact hconn.isPreconnected.intermediate_value₂ ha hb hg.continuousOn
        (hg.comp hf).continuousOn (hmin (h (mem_image_of_mem _ ha)))
        (hmax (h (mem_image_of_mem _ hb)))
    · obtain ⟨a, ha, hmin⟩ := hd.exists_isMinOn hconn.nonempty (hg.comp hf).continuousOn
      obtain ⟨b, hb, hmax⟩ := hd.exists_isMaxOn hconn.nonempty (hg.comp hf).continuousOn
      obtain ⟨a', ha', hea⟩ := h ha
      obtain ⟨b', hb', heb⟩ := h hb
      exact hconn.isPreconnected.intermediate_value₂ hb ha hg.continuousOn
        (hg.comp hf).continuousOn
        (by simpa only [mem_ofPred_eq, Function.comp_apply, heb] using hmax hb')
        (by simpa only [mem_ofPred_eq, Function.comp_apply, hea] using hmin ha')
  obtain ⟨x, hx, hfx⟩ := he
  refine ⟨x, hda hx, hfa (mem_image_of_mem _ hx), hfx, ?_⟩
  intro C hc hp ht hxc hfc
  have aux (E : Set X) (hek : IsCompact E) (hep : IsPreconnected E) (hxe : x ∈ E)
      (hec : E ⊆ C) (heq : E = D ∨ E = C) : Nested f C := by
    by_cases hsub : f '' E ⊆ C
    · refine ⟨E, hek, ⟨⟨x, hxe⟩, hep⟩, hec, hsub, ?_⟩
      rcases heq with rfl | rfl
      · exact hnest
      · exact Or.inl hsub
    have : CompactSpace E := isCompact_iff_compactSpace.mp hek
    have : ConnectedSpace E := isConnected_iff_connectedSpace.mp ⟨⟨x, hxe⟩, hep⟩
    obtain ⟨_, ⟨z, hz, rfl⟩, hz'⟩ := not_subset.mp hsub
    obtain ⟨B, hb, hbp, heB⟩ := crossing (E := E) (g := fun t ↦ f t.val)
      (hf.comp continuous_subtypeVal)
      hc.isClosed ht (x := ⟨x, hxe⟩) hfc ⟨⟨z, hz⟩, hz'⟩
    have hB : Subtype.val '' B ⊆ C := fun _ ⟨w, _, hw⟩ ↦ hw ▸ hec w.property
    have hBe : f '' (Subtype.val '' B) = C := by rw [image_image]; exact heB
    exact ⟨Subtype.val '' B, hb.image continuous_subtypeVal,
      hbp.image _ continuous_subtypeVal.continuousOn, hB, hBe.subset,
      Or.inr (hB.trans hBe.symm.subset)⟩
  rcases ht D hd hconn.isPreconnected x hx hxc with h | _
  · exact aux D hd hconn.isPreconnected hx h (Or.inl rfl)
  · exact aux C hc hp hxc subset_rfl (Or.inr rfl)

end Terminal

open SineInsertionConstruction SineInsertion SequentialInverseLimit

private noncomputable abbrev coord (n : ℕ) : C(Space, (stage n).carrier) :=
  projection (X := fun i ↦ (stage i).carrier) bonding n

private theorem lower {n m : ℕ} (hle : n ≤ m) {x y : Space} (h : coord m x = coord m y) :
    coord n x = coord n y :=
  projection_eq_of_le (X := fun i ↦ (stage i).carrier) bonding hle h

private theorem bond_terminal (n : ℕ) (p : (stage n).carrier) :
    Terminal (bonding n ⁻¹' {p}) := by
  intro D hd hc x hx hx'
  by_cases h : D ⊆ bonding n ⁻¹' {p}
  · exact Or.inl h
  right
  obtain ⟨b, hb, hb'⟩ := not_subset.mp h
  by_cases hp : p ∈ (stage n).selected
  · exact simultaneousFiber_subset_of_crossing (stage n).selected hd hc
      (d := ⟨p, hp⟩) hx hb hx' hb'
  · have hs : (bonding n ⁻¹' {p}).Subsingleton := by
      change (simultaneousProjection (stage n).selected ⁻¹' {p}).Subsingleton
      rw [simultaneousFiber_eq_singleton _ hp]
      exact subsingleton_singleton
    exact fun z hz ↦ hs hx' hz ▸ hx

private theorem fibre_terminal (n : ℕ) (p : (stage n).carrier) :
    Terminal (coord n ⁻¹' {p}) := by
  intro D hd hc x hx hx'
  by_cases h : D ⊆ coord n ⁻¹' {p}
  · exact Or.inl h
  right
  obtain ⟨b, hb, hb'⟩ := not_subset.mp h
  intro z hz
  have hxz : coord n x = coord n z := (show coord n x = p from hx').trans
    (show coord n z = p from hz).symm
  have hup (m : ℕ) (hle : n ≤ m) : coord m z ∈ coord m '' D := by
    induction m, hle using Nat.le_induction with
    | base => exact ⟨x, hx, hxz⟩
    | succ m hle ih =>
      obtain ⟨w, hw, he⟩ := ih
      have hw' : bonding m (coord (m + 1) w) = coord m z := (w.property m).trans he
      rcases bond_terminal m (coord m z) _ (hd.image (coord (m + 1)).continuous)
          (hc.image _ (coord (m + 1)).continuous.continuousOn) _
          (mem_image_of_mem _ hw) hw' with hsub | hsub
      · have he' : bonding m (coord (m + 1) b) = coord m z := hsub (mem_image_of_mem _ hb)
        have hbz : coord m b = coord m z := (b.property m).symm.trans he'
        exact (hb' ((lower hle hbz).trans hz)).elim
      · exact hsub (z.property m)
  apply (mem_compact_iff_projections (X := fun i ↦ (stage i).carrier) bonding hd z).mpr
  intro m
  rcases le_total n m with hle | hle
  · exact hup m hle
  · exact ⟨x, hx, lower hle hxz⟩

private theorem fibre_connected (n : ℕ) (p : (stage n).carrier) :
    IsPreconnected (coord n ⁻¹' {p}) :=
  hasConnectedFibers_projection (X := fun i ↦ (stage i).carrier) bonding surjective_bonding
    (fun i ↦ hasConnectedFibers_simultaneousProjection (stage i).selected) n p

private theorem fibre_height (n : ℕ) (p : (stage n).carrier) :
    ∃ g : C(Space, ℝ), ∀ x ∈ coord n ⁻¹' {p}, ∀ y ∈ coord n ⁻¹' {p},
      g x = g y → coord (n + 1) x = coord (n + 1) y := by
  have he {x : Space} (h : x ∈ coord n ⁻¹' {p}) :
      bonding n (coord (n + 1) x) = p := (x.property n).trans h
  by_cases hp : p ∈ (stage n).selected
  · let d : (stage n).selected := ⟨p, hp⟩
    let g : C((stage (n + 1)).carrier, ℝ) :=
      ⟨fun z ↦ (z.val.2 d).val, continuous_subtypeVal.comp ((continuous_apply d).comp
        (continuous_snd.comp continuous_subtypeVal))⟩
    exact ⟨g.comp (coord (n + 1)), fun _ hx _ hy ↦
      eq_of_selected_projection (stage n).selected (d := d) (he hx) (he hy)⟩
  · have hs : (simultaneousProjection (stage n).selected ⁻¹' {p}).Subsingleton := by
      rw [simultaneousFiber_eq_singleton _ hp]
      exact subsingleton_singleton
    exact ⟨0, fun _ hx _ hy _ ↦ hs (he hx) (he hy)⟩

private theorem nested_fibre {f : Space → Space} (hf : Continuous f) (n : ℕ) :
    ∃ p, Nested f (coord n ⁻¹' {p}) := by
  induction n with
  | zero =>
    have hu : Nested f univ :=
      ⟨univ, isCompact_univ, isConnected_univ, subset_rfl, subset_univ _, Or.inl (subset_univ _)⟩
    let g : C(Space, ℝ) :=
      (⟨Subtype.val, continuous_subtypeVal⟩ : C(unitInterval, ℝ)).comp (coord 0)
    obtain ⟨x, _, _, he, h⟩ := refine_nested hf hu g g.continuous
    exact ⟨coord 0 x, h _ (isClosed_singleton.preimage (coord 0).continuous).isCompact
      (fibre_connected _ _) (fibre_terminal _ _) rfl (Subtype.ext he.symm)⟩
  | succ n ih =>
    obtain ⟨p, hp⟩ := ih
    obtain ⟨g, hg⟩ := fibre_height n p
    obtain ⟨x, hx, hfx, he, h⟩ := refine_nested hf hp g g.continuous
    exact ⟨coord (n + 1) x, h _ (isClosed_singleton.preimage (coord (n + 1)).continuous).isCompact
      (fibre_connected _ _) (fibre_terminal _ _) rfl (hg _ hfx _ hx he.symm)⟩

/-- The arcless hereditarily decomposable sine-insertion limit has the fixed-point property. -/
public theorem op5524 :
    FrontierMined.PartialMatchArclessHereditarilyDecomposableContinuumHasFixedPointProperty := by
  refine ⟨fun f hf ↦ ?_⟩
  let K (n : ℕ) := {x : Space | coord n (f x) = coord n x}
  have hcl (n : ℕ) : IsClosed (K n) :=
    isClosed_eq ((coord n).continuous.comp hf) (coord n).continuous
  have hne (n : ℕ) : (K n).Nonempty := by
    obtain ⟨p, D, _, hD, hsub, hfD, _⟩ := nested_fibre hf n
    obtain ⟨x, hx⟩ := hD.nonempty
    have he : coord n (f x) = p := hfD (mem_image_of_mem _ hx)
    exact ⟨x, he.trans (show coord n x = p from hsub hx).symm⟩
  have hmono (n : ℕ) : K (n + 1) ⊆ K n := fun _ hx ↦ lower (Nat.le_succ n) hx
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    K hmono hne (hcl 0).isCompact hcl
  exact ⟨x, Subtype.ext (funext fun n ↦ mem_iInter.mp hx n)⟩

/-- The same continuum has countable dispersion and no nonconstant paths. -/
public theorem op11604 : FrontierMined.PolishObstructionRowMUA11604 := by
  have := SineInsertionConstruction.secondCountableTopology
  refine ⟨Space, inferInstance,
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace,
    inferInstance, inferInstance, ?_, SpaceProperties.ArclessDispersion.hasCountableDispersionSet,
    op5524⟩
  intro hp
  exact not_subsingleton Space ⟨fun a b ↦ hp.out univ isCompact_univ isPreconnected_univ
    (mem_univ a) (mem_univ b)⟩

end TopologyByExample.OpenProblems.Resolved.SineInsertionFixedPoints
