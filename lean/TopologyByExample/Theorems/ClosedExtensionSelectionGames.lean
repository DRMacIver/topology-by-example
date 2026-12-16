/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Theorems.UniformCone
public import Mathlib.Topology.UnitInterval

/-!
# Selection games and operators

* Continuous surjections carry a winning strategy of a pointwise selection game from the domain
  to the codomain.
* The closed extension `X⁺` wins a pointwise game exactly when `X` does (every memory and size).
* If `X` wins the Menger game and `Y` is compact, then `X × Y` wins it (tube lemma).
* The uniform-height cone of a Menger space is Menger (a continuous image of `X × [0, 1]`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace TopologyByExample.CoverGames

namespace TopologyByExample.SatX3

section Games

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {r : Size} {m : Memory}

/-- The current move is always visible. -/
theorem sees_self (m : Memory) (n : ℕ) : m.sees n n := by
  cases m <;> simp [Memory.sees]

/-- A cover of the pointwise game covers every point. -/
theorem covers_point_iff {U : Set (Set X)} : Covers .point U ↔ ∀ x, ∃ u ∈ U, x ∈ u :=
  ⟨fun h x ↦ by
    obtain ⟨u, hu, hs⟩ := h {x} ⟨x, rfl⟩
    exact ⟨u, hu, hs rfl⟩,
   fun h s ⟨x, hx⟩ ↦ by
    obtain ⟨u, hu, hxu⟩ := h x
    exact ⟨u, hu, hx ▸ singleton_subset_iff.mpr hxu⟩⟩

/-- A legal move of the pointwise game. -/
theorem legal_point_iff {U : Set (Set X)} :
    Legal .point U ↔ U.Nonempty ∧ (∀ u ∈ U, IsOpen u) ∧ ∀ x, ∃ u ∈ U, x ∈ u :=
  ⟨fun h ↦ ⟨h.1, h.2.1, covers_point_iff.mp h.2.2.2⟩,
   fun h ↦ ⟨h.1, h.2.1, fun hk ↦ absurd rfl hk, covers_point_iff.mpr h.2.2⟩⟩

/-- Images preserve the size constraint. -/
theorem allows_image {α β : Type*} (g : α → β) {s : Set α} (hs : r.allows s) :
    r.allows (g '' s) := by
  cases r with
  | one =>
    obtain ⟨a, rfl⟩ := hs
    exact ⟨g a, image_singleton⟩
  | fin => exact Set.Finite.image _ hs

/-- Pulling a response back along an injection preserves the size constraint. -/
theorem allows_pullback {α β : Type*} (g : α → β) (hg : Function.Injective g) {S : Set α}
    {T : Set β} (hT : r.allows T) (hTS : T ⊆ g '' S) : r.allows {a ∈ S | g a ∈ T} := by
  cases r with
  | one =>
    obtain ⟨b, rfl⟩ := hT
    obtain ⟨a0, ha0, hga0⟩ := hTS (mem_singleton b)
    refine ⟨a0, ?_⟩
    ext a
    constructor
    · rintro ⟨-, ha⟩
      exact hg (ha.trans hga0.symm)
    · rintro rfl
      exact ⟨ha0, hga0⟩
  | fin =>
    exact (hT.preimage hg.injOn).subset fun a ha ↦ ha.2

/-- A countable space wins every pointwise game. -/
theorem wins_of_countable [Countable X] : Wins .point r m X := by
  have h1 : Wins .point .one .current X := markov_of_countable
  have h2 : Wins .point .one m X :=
    h1.more fun n i hi ↦ (show i = n from hi) ▸ sees_self m n
  cases r with
  | one => exact h2
  | fin => exact h2.finite

/-- A continuous surjection carries a winning strategy of a pointwise game to the codomain. -/
theorem wins_of_surjective {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f)
    (h : Wins .point r m X) : Wins .point r m Y := by
  classical
  obtain ⟨F, hg, hw⟩ := h.out
  have hinj : Function.Injective (fun u : Set Y ↦ f ⁻¹' u) := Set.preimage_injective.mpr hs
  let pull : (ℕ → Set (Set Y)) → ℕ → Set (Set X) := fun U n ↦ (fun u ↦ f ⁻¹' u) '' U n
  refine ⟨fun U n ↦ {u ∈ U n | f ⁻¹' u ∈ F (pull U) n}, ?_, ?_⟩
  · intro U V n he
    have h1 := hg (pull U) (pull V) n fun i hi ↦ by simp only [pull]; rw [he i hi]
    have h2 := he n (sees_self m n)
    simp only [h1, h2]
  · intro U hU
    have hL : ∀ n, Legal .point (pull U n) := fun n ↦ by
      obtain ⟨hne, hop, hcov⟩ := legal_point_iff.mp (hU n)
      refine legal_point_iff.mpr ⟨hne.image _, ?_, fun x ↦ ?_⟩
      · rintro _ ⟨u, hu, rfl⟩
        exact (hop u hu).preimage hf
      · obtain ⟨u, hu, hxu⟩ := hcov (f x)
        exact ⟨_, ⟨u, hu, rfl⟩, hxu⟩
    obtain ⟨hsel, hcov⟩ := hw (pull U) hL
    refine ⟨fun n ↦ ⟨fun u hu ↦ hu.1, allows_pullback _ hinj (hsel n).2 (hsel n).1⟩, ?_⟩
    refine covers_point_iff.mpr fun y ↦ ?_
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨w, hw', hxw⟩ := covers_point_iff.mp hcov x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hw'
    obtain ⟨u, hu, rfl⟩ := (hsel n).1 hn
    exact ⟨u, mem_iUnion.mpr ⟨n, hu, hn⟩, hxw⟩

end Games

section ClosedExtension

open TopologyByExample.ClosedExtension

local notation "σ" => TopologyByExample.ClosedExtension.some

variable {X : Type*} [TopologicalSpace X] {r : Size} {m : Memory}

/-- The lift used to move a response from `X` to its closed extension: a member of the cover with
the given trace, if there is one. -/
noncomputable def lift (U : Set (Set (ClosedExtension X))) (w : Set X) :
    Set (ClosedExtension X) :=
  Classical.epsilon fun u ↦ u ∈ U ∧ σ ⁻¹' u = w

omit [TopologicalSpace X] in
theorem lift_spec {U : Set (Set (ClosedExtension X))} {w : Set X}
    (h : ∃ u ∈ U, σ ⁻¹' u = w) : lift U w ∈ U ∧ σ ⁻¹' lift U w = w :=
  Classical.epsilon_spec (p := fun u ↦ u ∈ U ∧ σ ⁻¹' u = w) (by
    obtain ⟨u, hu, e⟩ := h
    exact ⟨u, hu, e⟩)

/-- If `X` wins a pointwise game, so does its closed extension. -/
theorem wins_closedExtension (h : Wins .point r m X) : Wins .point r m (ClosedExtension X) := by
  classical
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x0⟩⟩
  · have : Countable X := inferInstance
    have : Countable (ClosedExtension X) := inferInstanceAs (Countable (Option X))
    exact wins_of_countable
  obtain ⟨F, hg, hw⟩ := h.out
  let pull : (ℕ → Set (Set (ClosedExtension X))) → ℕ → Set (Set X) :=
    fun U n ↦ (fun u ↦ σ ⁻¹' u) '' U n
  refine ⟨fun U n ↦ lift (U n) '' F (pull U) n, ?_, ?_⟩
  · intro U V n he
    have h1 := hg (pull U) (pull V) n fun i hi ↦ by simp only [pull]; rw [he i hi]
    have h2 := he n (sees_self m n)
    simp only [h1, h2]
  · intro U hU
    have hL : ∀ n, Legal .point (pull U n) := fun n ↦ by
      obtain ⟨hne, hop, hcov⟩ := legal_point_iff.mp (hU n)
      refine legal_point_iff.mpr ⟨hne.image _, ?_, fun x ↦ ?_⟩
      · rintro _ ⟨u, hu, rfl⟩
        exact (hop u hu).preimage continuous_some
      · obtain ⟨u, hu, hxu⟩ := hcov (σ x)
        exact ⟨_, ⟨u, hu, rfl⟩, hxu⟩
    obtain ⟨hsel, hcov⟩ := hw (pull U) hL
    have hlift : ∀ n, ∀ w ∈ F (pull U) n, lift (U n) w ∈ U n ∧ σ ⁻¹' lift (U n) w = w :=
      fun n w hwn ↦ lift_spec (by obtain ⟨u, hu, e⟩ := (hsel n).1 hwn; exact ⟨u, hu, e⟩)
    refine ⟨fun n ↦ ⟨?_, allows_image _ (hsel n).2⟩, ?_⟩
    · rintro _ ⟨w, hwn, rfl⟩
      exact (hlift n w hwn).1
    refine covers_point_iff.mpr fun z ↦ ?_
    have key : ∀ x : X, ∃ u ∈ ⋃ n, lift (U n) '' F (pull U) n, σ x ∈ u := fun x ↦ by
      obtain ⟨w, hw', hxw⟩ := covers_point_iff.mp hcov x
      obtain ⟨n, hn⟩ := mem_iUnion.mp hw'
      refine ⟨lift (U n) w, mem_iUnion.mpr ⟨n, w, hn, rfl⟩, ?_⟩
      have hmem : x ∈ σ ⁻¹' lift (U n) w := by rw [(hlift n w hn).2]; exact hxw
      exact hmem
    cases z with
    | coe x => exact key x
    | point =>
      obtain ⟨u, hu, hxu⟩ := key x0
      obtain ⟨n, w, hwn, rfl⟩ := mem_iUnion.mp hu
      refine ⟨_, hu, point_mem_of_isOpen ?_ ⟨_, hxu⟩⟩
      exact (legal_point_iff.mp (hU n)).2.1 _ (hlift n w hwn).1

/-- The new point is added to a set of `X`. -/
def push (u : Set X) : Set (ClosedExtension X) := insert point (σ '' u)

omit [TopologicalSpace X] in
theorem push_injective : Function.Injective (push : Set X → Set (ClosedExtension X)) := by
  intro u v h
  have := congrArg (fun s ↦ σ ⁻¹' s) h
  simpa [push] using this

omit [TopologicalSpace X] in
theorem mem_push {x : X} {u : Set X} : (σ x : ClosedExtension X) ∈ push u ↔ x ∈ u := by
  simp [push]

/-- If the closed extension of `X` wins a pointwise game, so does `X`. -/
theorem wins_of_closedExtension (h : Wins .point r m (ClosedExtension X)) :
    Wins .point r m X := by
  classical
  obtain ⟨F, hg, hw⟩ := h.out
  let pushU : (ℕ → Set (Set X)) → ℕ → Set (Set (ClosedExtension X)) :=
    fun U n ↦ push '' U n
  refine ⟨fun U n ↦ {u ∈ U n | push u ∈ F (pushU U) n}, ?_, ?_⟩
  · intro U V n he
    have h1 := hg (pushU U) (pushU V) n fun i hi ↦ by simp only [pushU]; rw [he i hi]
    have h2 := he n (sees_self m n)
    simp only [h1, h2]
  · intro U hU
    have hL : ∀ n, Legal .point (pushU U n) := fun n ↦ by
      obtain ⟨hne, hop, hcov⟩ := legal_point_iff.mp (hU n)
      refine legal_point_iff.mpr ⟨hne.image _, ?_, fun z ↦ ?_⟩
      · rintro _ ⟨u, hu, rfl⟩
        exact isOpen_insert_point_image (hop u hu)
      · cases z with
        | point =>
          obtain ⟨u, hu⟩ := hne
          exact ⟨_, ⟨u, hu, rfl⟩, mem_insert _ _⟩
        | coe x =>
          obtain ⟨u, hu, hxu⟩ := hcov x
          exact ⟨_, ⟨u, hu, rfl⟩, mem_push.mpr hxu⟩
    obtain ⟨hsel, hcov⟩ := hw (pushU U) hL
    refine ⟨fun n ↦ ⟨fun u hu ↦ hu.1, allows_pullback _ push_injective (hsel n).2 (hsel n).1⟩, ?_⟩
    refine covers_point_iff.mpr fun x ↦ ?_
    obtain ⟨w, hw', hxw⟩ := covers_point_iff.mp hcov (σ x)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hw'
    obtain ⟨u, hu, rfl⟩ := (hsel n).1 hn
    exact ⟨u, mem_iUnion.mpr ⟨n, hu, hn⟩, mem_push.mp hxw⟩

/-- A closed extension wins a pointwise game exactly when the space does. -/
theorem wins_closedExtension_iff :
    Wins .point r m (ClosedExtension X) ↔ Wins .point r m X :=
  ⟨wins_of_closedExtension, wins_closedExtension⟩

/-- A closed extension is σ-relatively compact exactly when the space is. -/
theorem sigmaRelative_closedExtension_iff :
    SigmaRelative (ClosedExtension X) ↔ SigmaRelative X :=
  ⟨fun _ ↦ sigmaRelative_of_markov (wins_closedExtension_iff.mp markov_of_sigmaRelative),
   fun _ ↦ sigmaRelative_of_markov (wins_closedExtension_iff.mpr markov_of_sigmaRelative)⟩

end ClosedExtension

section Product

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The product of a Menger space and a compact space is Menger. -/
theorem wins_prod_compact [CompactSpace Y] (h : Wins .point .fin .sequence X) :
    Wins .point .fin .sequence (X × Y) := by
  classical
  obtain ⟨F, -, hw⟩ := h.out
  -- the tubes: open sets of `X` whose cylinder over `Y` lies in finitely many members
  let T : Set (Set (X × Y)) → Set (Set X) := fun U ↦
    {W | IsOpen W ∧ ∃ A ⊆ U, A.Finite ∧ W ×ˢ (univ : Set Y) ⊆ ⋃₀ A}
  have hT : ∀ U : Set (Set (X × Y)), Legal .point U → Legal .point (T U) := by
    intro U hU
    obtain ⟨-, hop, hcov⟩ := legal_point_iff.mp hU
    refine legal_point_iff.mpr ⟨⟨∅, isOpen_empty, ∅, empty_subset _, finite_empty, by simp⟩, ?_, ?_⟩
    · exact fun W hW ↦ hW.1
    · intro x
      have hc : IsCompact (({x} : Set X) ×ˢ (univ : Set Y)) :=
        isCompact_singleton.prod isCompact_univ
      have hsub : ({x} : Set X) ×ˢ (univ : Set Y) ⊆ ⋃ u ∈ U, id u := by
        rintro ⟨a, b⟩ ⟨ha, -⟩
        obtain ⟨u, hu, hmem⟩ := hcov (a, b)
        exact mem_iUnion₂.mpr ⟨u, hu, hmem⟩
      obtain ⟨A, hAU, hAfin, hAsub⟩ := hc.elim_finite_subcover_image (c := id) hop hsub
      have hAsub' : ({x} : Set X) ×ˢ (univ : Set Y) ⊆ ⋃₀ A := by
        simpa only [id_eq, sUnion_eq_biUnion] using hAsub
      have hAopen : IsOpen (⋃₀ A) := isOpen_sUnion fun u hu ↦ hop u (hAU hu)
      obtain ⟨W, V, hW, -, hxW, hV, hWV⟩ := generalized_tube_lemma isCompact_singleton
        isCompact_univ hAopen hAsub'
      refine ⟨W, ⟨hW, A, hAU, hAfin, (prod_mono_right hV).trans hWV⟩, hxW rfl⟩
  let pick : Set (Set (X × Y)) → Set X → Set (Set (X × Y)) := fun U W ↦
    Classical.epsilon fun A ↦ A ⊆ U ∧ A.Finite ∧ W ×ˢ (univ : Set Y) ⊆ ⋃₀ A
  have hpick : ∀ U W, W ∈ T U → pick U W ⊆ U ∧ (pick U W).Finite ∧
      W ×ˢ (univ : Set Y) ⊆ ⋃₀ pick U W := by
    intro U W hW
    obtain ⟨A, hAU, hAfin, hA⟩ := hW.2
    exact Classical.epsilon_spec (p := fun A ↦ A ⊆ U ∧ A.Finite ∧ W ×ˢ (univ : Set Y) ⊆ ⋃₀ A)
      ⟨A, hAU, hAfin, hA⟩
  refine ⟨fun U n ↦ ⋃ W ∈ F (fun i ↦ T (U i)) n, pick (U n) W, ?_, ?_⟩
  · intro U V n he
    have : U = V := funext fun i ↦ he i trivial
    subst this
    rfl
  · intro U hU
    obtain ⟨hsel, hcov⟩ := hw (fun i ↦ T (U i)) fun i ↦ hT _ (hU i)
    refine ⟨fun n ↦ ⟨?_, ?_⟩, ?_⟩
    · exact iUnion₂_subset fun W hW ↦ (hpick _ W ((hsel n).1 hW)).1
    · exact (hsel n).2.biUnion fun W hW ↦ (hpick _ W ((hsel n).1 hW)).2.1
    · refine covers_point_iff.mpr fun p ↦ ?_
      obtain ⟨W, hw', hpW⟩ := covers_point_iff.mp hcov p.1
      obtain ⟨n, hn⟩ := mem_iUnion.mp hw'
      have hp := (hpick _ W ((hsel n).1 hn)).2.2 ⟨hpW, mem_univ p.2⟩
      obtain ⟨u, hu, hpu⟩ := mem_sUnion.mp hp
      exact ⟨u, mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨W, hn, hu⟩⟩, hpu⟩

end Product

section Cone

variable {X : Type*} [TopologicalSpace X]

open TopologyByExample.UniformCone

/-- The collapse of `X × [0, 1]` onto the cone: height zero goes to the apex. -/
noncomputable def coneMap (p : X × unitInterval) : UniformCone X :=
  open scoped Classical in
  if h : 0 < (p.2 : ℝ) then of (p.1, ⟨(p.2 : ℝ), h, p.2.property.2⟩) else apex

omit [TopologicalSpace X] in
theorem height_coneMap (p : X × unitInterval) : height (coneMap p) = (p.2 : ℝ) := by
  unfold coneMap
  split_ifs with h
  · simp
  · have : (p.2 : ℝ) = 0 := le_antisymm (not_lt.mp h) p.2.property.1
    simp [this]

theorem continuous_coneMap : Continuous (coneMap : X × unitInterval → UniformCone X) := by
  rw [continuous_iff_continuousAt]
  intro q
  by_cases hq : 0 < (q.2 : ℝ)
  · let V : Set (X × unitInterval) := {p | 0 < (p.2 : ℝ)}
    have hV : IsOpen V := isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_snd)
    have hco : ContinuousOn coneMap V := by
      rw [continuousOn_iff_continuous_domRestrict]
      let ρ : V → X × ConeHeight := fun p ↦
        (p.val.1, ⟨(p.val.2 : ℝ), p.property, p.val.2.property.2⟩)
      have hρ : Continuous ρ :=
        (continuous_fst.comp continuous_subtypeVal).prodMk
          (Continuous.subtype_mk (continuous_subtypeVal.comp
            (continuous_snd.comp continuous_subtypeVal)) _)
      have : V.domRestrict coneMap = of ∘ ρ := by
        funext p
        have hp : 0 < ((p.val.2 : unitInterval) : ℝ) := p.property
        simp [Set.domRestrict, coneMap, hp, ρ]
      rw [this]
      exact continuous_of.comp hρ
    exact hco.continuousAt (hV.mem_nhds hq)
  · have hq0 : (q.2 : ℝ) = 0 := le_antisymm (not_lt.mp hq) q.2.property.1
    have hqa : coneMap q = apex := by simp [coneMap, hq]
    rw [ContinuousAt, hqa, Filter.tendsto_def]
    intro s hs
    obtain ⟨ε, hε, hsub⟩ := exists_strip_subset hs
    have hopen : IsOpen {p : X × unitInterval | (p.2 : ℝ) < ε} :=
      isOpen_lt (continuous_subtypeVal.comp continuous_snd) continuous_const
    refine Filter.mem_of_superset (hopen.mem_nhds (by simpa [hq0] using hε)) fun p hp ↦ ?_
    exact hsub (by simpa [height_coneMap] using hp)

omit [TopologicalSpace X] in
theorem surjective_coneMap [Nonempty X] :
    Function.Surjective (coneMap : X × unitInterval → UniformCone X) := by
  intro z
  cases z with
  | none =>
    obtain ⟨x⟩ := ‹Nonempty X›
    exact ⟨(x, 0), by simp [coneMap, apex]; rfl⟩
  | some p =>
    refine ⟨(p.1, ⟨(p.2 : ℝ), p.2.property.1.le, p.2.property.2⟩), ?_⟩
    have h : 0 < ((⟨(p.2 : ℝ), p.2.property.1.le, p.2.property.2⟩ : unitInterval) : ℝ) :=
      p.2.property.1
    simp only [coneMap, h, ↓reduceDIte]
    rfl

/-- The uniform-height cone over a Menger space is Menger. -/
theorem wins_uniformCone (h : Wins .point .fin .sequence X) :
    Wins .point .fin .sequence (UniformCone X) := by
  rcases isEmpty_or_nonempty X with hX | hX
  · have : IsEmpty (X × ConeHeight) := ⟨fun p ↦ hX.false p.1⟩
    have : Countable (UniformCone X) :=
      inferInstanceAs (Countable (Option (X × ConeHeight)))
    exact wins_of_countable
  · exact wins_of_surjective continuous_coneMap surjective_coneMap (wins_prod_compact h)

end Cone

end TopologyByExample.SatX3
