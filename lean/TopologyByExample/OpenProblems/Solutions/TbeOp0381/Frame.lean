/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.OpenProblems.Definitions

/-!
# Balogh's inductive refinement frame

Balogh's technique builds a topology on a set of the form `C × ℕ` in a transfinite induction.
The starting subbase consists of the complements of points and the "levels" `W n = C × {0,…,n-1}`.
Along a well-ordered list of *requests* (binary covers of the whole set, and families indexed by
`C` covering some `W n`) a request is *served* at the first stage at which all its members are
open in the topology generated so far: a partition of the whole set (respectively of `W n`)
refining the request is then added to the subbase. Which member of the partition a point
`(β, k)` joins is decided by a *preference* depending on the stage and on `β`; any preference
works for the results of this file.

If every request is listed arbitrarily late and every family of `|C|` finite sets of stages is
bounded, every pair of disjoint closed sets is eventually separated and every open cover is
eventually refined by countably many disjoint open families: the space is `T₁`, normal and
screenable. The hard part of Balogh's arguments, that a well-chosen preference keeps the space
from being countably metacompact, is not addressed here.

## Main definitions

* `TopologyByExample.ScreenableDowker.Frame`: the listing of requests and the preferences.
* `TopologyByExample.ScreenableDowker.Frame.Active`: the stages at which a request is served.
* `TopologyByExample.ScreenableDowker.Frame.Space`: the resulting space.

## Main results

* `TopologyByExample.ScreenableDowker.Frame.t1Space`, `.normalSpace`, `.isScreenable`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set TopologicalSpace Topology

namespace TopologyByExample.ScreenableDowker

/-- A request: a binary cover of `C × ℕ`, or a family indexed by `C` whose union should be the
level `W n`. -/
inductive Request (C : Type) where
  /-- A pair of sets meant to cover `C × ℕ`. -/
  | pair (S₀ S₁ : Set (C × ℕ))
  /-- A family indexed by `C`, meant to have union `W n`. -/
  | seq (n : ℕ) (S : C → Set (C × ℕ))

variable {C I : Type}

/-- The `n`th level: the points of height below `n`. -/
def W (n : ℕ) : Set (C × ℕ) := {x | x.2 < n}

namespace Request

/-- A request is valid if it really is a cover of what it should cover. -/
def Valid : Request C → Prop
  | pair S₀ S₁ => S₀ ∪ S₁ = univ
  | seq n S => ⋃ ρ, S ρ = W n

/-- The members of a request. -/
def members : Request C → Set (Set (C × ℕ))
  | pair S₀ S₁ => {S₀, S₁}
  | seq _ S => range S

end Request

/-- The data of a Balogh frame: the list of requests along the stages `I`, and the preferences
used to place the point `(β, k)` when a request is served at a stage. -/
structure Frame (C I : Type) where
  /-- The request considered at each stage. -/
  req : I → Request C
  /-- For a binary cover: whether column `β` prefers the second member. -/
  pref₁ : I → C → Bool
  /-- For a family: the member column `β` prefers, if any. -/
  pref₂ : I → C → Option C

namespace Frame

variable (F : Frame C I)

/-- The second piece of the partition serving a binary cover `(S₀, S₁)` at stage `ξ`: the points
of `S₁` whose column prefers `S₁`, together with the points outside `S₀`. -/
def pairPiece (ξ : I) (S₀ S₁ : Set (C × ℕ)) : Set (C × ℕ) :=
  {x | (F.pref₁ ξ x.1 = true ∧ x ∈ S₁) ∨ x ∉ S₀}

theorem compl_pairPiece_subset (ξ : I) (S₀ S₁ : Set (C × ℕ)) : (F.pairPiece ξ S₀ S₁)ᶜ ⊆ S₀ := by
  intro x hx
  by_contra h
  exact hx (Or.inr h)

theorem pairPiece_subset {S₀ S₁ : Set (C × ℕ)} (h : S₀ ∪ S₁ = univ) (ξ : I) :
    F.pairPiece ξ S₀ S₁ ⊆ S₁ := by
  rintro x (hx | hx)
  · exact hx.2
  · have : x ∈ S₀ ∪ S₁ := h ▸ mem_univ x
    exact this.resolve_left hx

variable [LinearOrder C] [WellFoundedLT C]

open Classical in
/-- The member of a family `S` (served at stage `ξ` for the level `W n`) whose piece contains `x`:
the preferred member of the column of `x` if it contains `x`, and otherwise the least member
containing `x`. Undefined (`none`) outside `W n`. -/
def seqIndex (ξ : I) (n : ℕ) (S : C → Set (C × ℕ)) (x : C × ℕ) : Option C :=
  if h : x.2 < n ∧ ∃ σ, x ∈ S σ then
    if h' : ∃ ρ, F.pref₂ ξ x.1 = some ρ ∧ x ∈ S ρ then some h'.choose
    else some (wellFounded_lt.min {σ | x ∈ S σ} h.2)
  else none

theorem mem_of_seqIndex_eq {ξ : I} {n : ℕ} {S : C → Set (C × ℕ)} {x : C × ℕ} {ρ : C}
    (h : F.seqIndex ξ n S x = some ρ) : x ∈ S ρ ∧ x.2 < n := by
  unfold seqIndex at h
  split_ifs at h with h₁ h₂
  · cases h
    exact ⟨h₂.choose_spec.2, h₁.1⟩
  · cases h
    exact ⟨wellFounded_lt.min_mem {σ | x ∈ S σ} h₁.2, h₁.1⟩

theorem exists_seqIndex_eq {ξ : I} {n : ℕ} {S : C → Set (C × ℕ)} {x : C × ℕ} (hx : x.2 < n)
    {σ : C} (hσ : x ∈ S σ) : ∃ ρ, F.seqIndex ξ n S x = some ρ := by
  unfold seqIndex
  split_ifs with h₁ h₂
  · exact ⟨_, rfl⟩
  · exact ⟨_, rfl⟩
  · exact absurd ⟨hx, σ, hσ⟩ h₁

/-- The piece with index `ρ` of the partition of `W n` serving the family `S` at stage `ξ`. -/
def seqPiece (ξ : I) (n : ℕ) (S : C → Set (C × ℕ)) (ρ : C) : Set (C × ℕ) :=
  {x | F.seqIndex ξ n S x = some ρ}

theorem seqPiece_subset (ξ : I) (n : ℕ) (S : C → Set (C × ℕ)) (ρ : C) :
    F.seqPiece ξ n S ρ ⊆ S ρ ∩ W n := fun _ hx ↦ F.mem_of_seqIndex_eq hx

theorem disjoint_seqPiece (ξ : I) (n : ℕ) (S : C → Set (C × ℕ)) {ρ ρ' : C} (h : ρ ≠ ρ') :
    Disjoint (F.seqPiece ξ n S ρ) (F.seqPiece ξ n S ρ') := by
  rw [Set.disjoint_left]
  intro x hx hx'
  exact h (Option.some_injective _ (hx.symm.trans hx'))

/-- The sets added to the subbase if the request at stage `ξ` is served. -/
def parts (ξ : I) : Set (Set (C × ℕ)) :=
  match F.req ξ with
  | .pair S₀ S₁ => {F.pairPiece ξ S₀ S₁, (F.pairPiece ξ S₀ S₁)ᶜ}
  | .seq n S => range (F.seqPiece ξ n S)

/-- The initial subbase: complements of points and the levels. -/
def base₀ : Set (Set (C × ℕ)) := range (fun x : C × ℕ ↦ {x}ᶜ) ∪ range W

/-- The subbase obtained from the initial one and the parts at the stages in `s` that satisfy
`A`. -/
def subbase (A : I → Prop) (s : Set I) : Set (Set (C × ℕ)) :=
  base₀ ∪ ⋃ η ∈ s, ⋃ (_ : A η), F.parts η

variable [LinearOrder I] [WellFoundedLT I]

/-- One step of the recursion defining the served stages. -/
def activeStep (ξ : I) (IH : ∀ η, η < ξ → Prop) : Prop :=
  (F.req ξ).Valid ∧
    (∀ U ∈ (F.req ξ).members,
      IsOpen[generateFrom (base₀ ∪ ⋃ η, ⋃ (h : η < ξ), ⋃ (_ : IH η h), F.parts η)] U) ∧
    ∀ η (h : η < ξ), IH η h → F.req η ≠ F.req ξ

/-- The stages at which the request is served: it is valid, its members are open in the topology
generated by the earlier served stages, and it has not been served before. -/
def Active : I → Prop := wellFounded_lt.fix F.activeStep

/-- The topology generated before stage `ξ`. -/
@[instance_reducible] def below (ξ : I) : TopologicalSpace (C × ℕ) :=
  generateFrom (F.subbase F.Active (Iio ξ))

theorem active_iff (ξ : I) :
    F.Active ξ ↔ (F.req ξ).Valid ∧ (∀ U ∈ (F.req ξ).members, IsOpen[F.below ξ] U) ∧
      ∀ η < ξ, F.Active η → F.req η ≠ F.req ξ := by
  have hset : (base₀ ∪ ⋃ η, ⋃ (_ : η < ξ), ⋃ (_ : F.Active η), F.parts η) =
      F.subbase F.Active (Iio ξ) := by
    ext s
    simp [subbase]
  have hb : F.below ξ =
      generateFrom (base₀ ∪ ⋃ η, ⋃ (_ : η < ξ), ⋃ (_ : F.Active η), F.parts η) := by
    rw [below, hset]
  rw [hb]
  exact Iff.of_eq (WellFounded.fix_eq wellFounded_lt F.activeStep ξ)

/-- The topology of the frame. -/
@[instance_reducible] def topology : TopologicalSpace (C × ℕ) :=
  generateFrom (F.subbase F.Active univ)

/-- The space of the frame. -/
def Space (_F : Frame C I) : Type := C × ℕ

instance : TopologicalSpace F.Space := F.topology

theorem isOpen_iff (U : Set F.Space) : IsOpen U ↔ IsOpen[F.topology] (U : Set (C × ℕ)) := Iff.rfl

theorem isOpen_of_mem_subbase {U : Set (C × ℕ)} (h : U ∈ F.subbase F.Active univ) :
    IsOpen[F.topology] U :=
  isOpen_generateFrom_of_mem h

theorem isOpen_of_mem_base₀ {U : Set (C × ℕ)} (h : U ∈ (base₀ : Set (Set (C × ℕ)))) :
    IsOpen[F.topology] U :=
  F.isOpen_of_mem_subbase (Or.inl h)

theorem isOpen_W (n : ℕ) : IsOpen[F.topology] (W n : Set (C × ℕ)) :=
  F.isOpen_of_mem_base₀ (Or.inr ⟨n, rfl⟩)

theorem isOpen_of_mem_parts {ξ : I} (hξ : F.Active ξ) {U : Set (C × ℕ)} (h : U ∈ F.parts ξ) :
    IsOpen[F.topology] U := by
  refine F.isOpen_of_mem_subbase (Or.inr ?_)
  simp only [mem_iUnion]
  exact ⟨ξ, mem_univ ξ, hξ, h⟩

theorem below_le_of_subset {s t : Set I} (h : s ⊆ t) :
    generateFrom (F.subbase F.Active t) ≤ generateFrom (F.subbase F.Active s) := by
  refine generateFrom_anti ?_
  rintro U (hU | hU)
  · exact Or.inl hU
  · simp only [mem_iUnion] at hU ⊢
    obtain ⟨η, hη, hA, hU⟩ := hU
    exact Or.inr (by simp only [mem_iUnion]; exact ⟨η, h hη, hA, hU⟩)

theorem isOpen_below_mono {ξ η : I} (h : ξ ≤ η) {U : Set (C × ℕ)} (hU : IsOpen[F.below ξ] U) :
    IsOpen[F.below η] U :=
  hU.mono (F.below_le_of_subset (Iio_subset_Iio h))

theorem subbase_mono {s t : Set I} (h : s ⊆ t) :
    F.subbase F.Active s ⊆ F.subbase F.Active t := by
  rintro U (hU | hU)
  · exact Or.inl hU
  · simp only [mem_iUnion] at hU
    obtain ⟨η, hη, hA, hU⟩ := hU
    exact Or.inr (by simp only [mem_iUnion]; exact ⟨η, h hη, hA, hU⟩)

/-- Every member of the full subbase belongs to the subbase of some finite set of stages. -/
theorem exists_finset_of_mem_subbase {U : Set (C × ℕ)} (h : U ∈ F.subbase F.Active univ) :
    ∃ s : Finset I, U ∈ F.subbase F.Active (s : Set I) := by
  classical
  rcases h with h | h
  · exact ⟨∅, Or.inl h⟩
  · simp only [mem_iUnion] at h
    obtain ⟨η, -, hA, h⟩ := h
    exact ⟨{η}, Or.inr (by simp only [mem_iUnion]; exact ⟨η, by simp, hA, h⟩)⟩

/-- Every point of an open set lies in a smaller open set that is already open in the topology
generated by finitely many served stages. -/
theorem exists_finset_of_isOpen {U : Set (C × ℕ)} (hU : IsOpen[F.topology] U) {x : C × ℕ}
    (hx : x ∈ U) : ∃ (s : Finset I) (V : Set (C × ℕ)), x ∈ V ∧ V ⊆ U ∧
      IsOpen[generateFrom (F.subbase F.Active (s : Set I))] V := by
  classical
  let _ : TopologicalSpace (C × ℕ) := F.topology
  have hB := @isTopologicalBasis_of_subbasis _ F.topology _ rfl
  obtain ⟨_, ⟨f, ⟨hfin, hfs⟩, rfl⟩, hxf, hfU⟩ := hB.exists_subset_of_mem_open hx hU
  have hstage : ∀ t, ∃ s : Finset I, t ∈ f → t ∈ F.subbase F.Active (s : Set I) := by
    intro t
    by_cases ht : t ∈ f
    · obtain ⟨s, hs⟩ := F.exists_finset_of_mem_subbase (hfs ht)
      exact ⟨s, fun _ ↦ hs⟩
    · exact ⟨∅, fun h ↦ absurd h ht⟩
  choose g hg using hstage
  refine ⟨hfin.toFinset.biUnion g, ⋂₀ f, hxf, hfU, ?_⟩
  refine @Finite.isOpen_sInter _ (generateFrom (F.subbase F.Active
    ((hfin.toFinset.biUnion g : Finset I) : Set I))) _ hfin fun t ht ↦
      isOpen_generateFrom_of_mem ?_
  refine F.subbase_mono ?_ (hg t ht)
  intro η hη
  simp only [Finset.coe_biUnion, Finite.coe_toFinset, mem_iUnion]
  exact ⟨t, ht, hη⟩

/-- **Stage bound.** If every family of `|C × C × ℕ|` finite sets of stages is bounded, a family
of open sets indexed by `C` is already open before some stage. -/
theorem exists_stage_family
    (hbound : ∀ g : C × (C × ℕ) → Finset I, ∃ ξ, ∀ y, ∀ η ∈ g y, η < ξ)
    (U : C → Set (C × ℕ)) (hU : ∀ ρ, IsOpen[F.topology] (U ρ)) :
    ∃ ξ, ∀ ρ, IsOpen[F.below ξ] (U ρ) := by
  classical
  have hloc : ∀ y : C × (C × ℕ), ∃ (s : Finset I) (V : Set (C × ℕ)),
      y.2 ∈ U y.1 → y.2 ∈ V ∧ V ⊆ U y.1 ∧
        IsOpen[generateFrom (F.subbase F.Active (s : Set I))] V := by
    intro y
    by_cases hy : y.2 ∈ U y.1
    · obtain ⟨s, V, h⟩ := F.exists_finset_of_isOpen (hU y.1) hy
      exact ⟨s, V, fun _ ↦ h⟩
    · exact ⟨∅, ∅, fun h ↦ absurd h hy⟩
  choose s V hV using hloc
  obtain ⟨ξ, hξ⟩ := hbound s
  refine ⟨ξ, fun ρ ↦ ?_⟩
  have hUe : U ρ = ⋃ x ∈ U ρ, V (ρ, x) := by
    apply Subset.antisymm
    · intro x hx
      exact mem_biUnion hx (hV (ρ, x) hx).1
    · exact iUnion₂_subset fun x hx ↦ (hV (ρ, x) hx).2.1
  rw [hUe]
  let _ : TopologicalSpace (C × ℕ) := F.below ξ
  refine isOpen_biUnion fun x hx ↦ ?_
  refine (hV (ρ, x) hx).2.2.mono (F.below_le_of_subset ?_)
  intro η hη
  exact hξ (ρ, x) η hη

/-- **Stage bound** for a single open set. -/
theorem exists_stage
    (hbound : ∀ g : C × (C × ℕ) → Finset I, ∃ ξ, ∀ y, ∀ η ∈ g y, η < ξ)
    {U : Set (C × ℕ)} (hU : IsOpen[F.topology] U) : ∃ ξ, IsOpen[F.below ξ] U := by
  classical
  have hloc : ∀ x : C × ℕ, ∃ (s : Finset I) (V : Set (C × ℕ)),
      x ∈ U → x ∈ V ∧ V ⊆ U ∧ IsOpen[generateFrom (F.subbase F.Active (s : Set I))] V := by
    intro x
    by_cases hx : x ∈ U
    · obtain ⟨s, V, h⟩ := F.exists_finset_of_isOpen hU hx
      exact ⟨s, V, fun _ ↦ h⟩
    · exact ⟨∅, ∅, fun h ↦ absurd h hx⟩
  choose s V hV using hloc
  obtain ⟨ξ, hξ⟩ := hbound fun y ↦ s y.2
  refine ⟨ξ, ?_⟩
  have hUe : U = ⋃ x ∈ U, V x := by
    apply Subset.antisymm
    · intro x hx
      exact mem_biUnion hx (hV x hx).1
    · exact iUnion₂_subset fun x hx ↦ (hV x hx).2.1
  rw [hUe]
  let _ : TopologicalSpace (C × ℕ) := F.below ξ
  refine isOpen_biUnion fun x hx ↦ ?_
  refine (hV x hx).2.2.mono (F.below_le_of_subset ?_)
  intro η hη
  exact hξ (x.1, x) η hη

/-- A valid request whose members are open before some stage, and which is listed arbitrarily
late, is served at some stage. -/
theorem exists_active (hrec : ∀ (r : Request C) (ξ : I), ∃ η, ξ ≤ η ∧ F.req η = r)
    {r : Request C} (hv : r.Valid) {ξ₀ : I} (hξ₀ : ∀ U ∈ r.members, IsOpen[F.below ξ₀] U) :
    ∃ η, F.Active η ∧ F.req η = r := by
  obtain ⟨η, hη, hr⟩ := hrec r ξ₀
  by_cases hA : F.Active η
  · exact ⟨η, hA, hr⟩
  · rw [F.active_iff, hr] at hA
    push Not at hA
    obtain ⟨η', -, hA', hreq⟩ :=
      hA hv fun U hU ↦ F.isOpen_below_mono hη (hξ₀ U hU)
    exact ⟨η', hA', hreq⟩

/-- The hypotheses under which the space of a frame is normal and screenable: families of
`|C × C × ℕ|` finite sets of stages are bounded, every request is listed arbitrarily late, and
every level is an image of `C`. -/
structure Good : Prop where
  /-- Families of finite sets of stages indexed by `C × C × ℕ` are bounded. -/
  bound : ∀ g : C × (C × ℕ) → Finset I, ∃ ξ, ∀ y, ∀ η ∈ g y, η < ξ
  /-- Every request is listed arbitrarily late. -/
  recurrent : ∀ (r : Request C) (ξ : I), ∃ η, ξ ≤ η ∧ F.req η = r
  /-- Every level is covered by an image of `C`. -/
  cover : ∀ n, ∃ e : C → C × ℕ, (W n : Set (C × ℕ)) ⊆ range e

/-- Points are closed: complements of points belong to the initial subbase. -/
instance t1Space : T1Space F.Space :=
  ⟨fun x ↦ by
    rw [← isOpen_compl_iff]
    exact F.isOpen_of_mem_base₀ (Or.inl ⟨x, rfl⟩)⟩

/-- **Normality.** Disjoint closed sets are separated by the two pieces of the partition serving
the binary cover by their complements. -/
theorem normalSpace (hF : F.Good) : NormalSpace F.Space := by
  refine ⟨fun s t hs ht hst ↦ ?_⟩
  have hv : (Request.pair (tᶜ : Set (C × ℕ)) sᶜ).Valid := by
    change tᶜ ∪ sᶜ = univ
    rw [← compl_inter, inter_comm, hst.inter_eq, compl_empty]
  obtain ⟨ξ₁, h₁⟩ := F.exists_stage hF.bound ht.isOpen_compl
  obtain ⟨ξ₂, h₂⟩ := F.exists_stage hF.bound hs.isOpen_compl
  obtain ⟨η, hA, hreq⟩ := F.exists_active hF.recurrent hv (ξ₀ := max ξ₁ ξ₂) (by
    rintro U (rfl | rfl)
    · exact F.isOpen_below_mono (le_max_left _ _) h₁
    · exact F.isOpen_below_mono (le_max_right _ _) h₂)
  have hparts : F.parts η = {F.pairPiece η tᶜ sᶜ, (F.pairPiece η tᶜ sᶜ)ᶜ} := by
    simp only [parts, hreq]
  have hP := F.pairPiece_subset hv η
  have hPc := F.compl_pairPiece_subset η tᶜ sᶜ
  refine ⟨(F.pairPiece η tᶜ sᶜ)ᶜ, F.pairPiece η tᶜ sᶜ,
    F.isOpen_of_mem_parts hA (hparts ▸ Or.inr rfl),
    F.isOpen_of_mem_parts hA (hparts ▸ Or.inl rfl), ?_, ?_, disjoint_compl_left⟩
  · intro x hx hxP
    exact hP hxP hx
  · intro x hx
    by_contra hxP
    exact hPc hxP hx

/-- **Screenability.** An open cover, restricted to each level, is refined by the partition
serving a family of its members indexed by `C`. -/
theorem isScreenable (hF : F.Good) : OpenProblems.IsScreenable F.Space := by
  intro 𝒰 h𝒰o h𝒰c
  classical
  have hpt : ∀ x : C × ℕ, ∃ u ∈ 𝒰, x ∈ u := fun x ↦ by
    have : x ∈ ⋃₀ 𝒰 := h𝒰c ▸ mem_univ x
    exact mem_sUnion.1 this
  choose u hu𝒰 hxu using hpt
  have hlev : ∀ n : ℕ, ∃ 𝒱 : Set (Set F.Space), (∀ V ∈ 𝒱, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧
      𝒱.PairwiseDisjoint id ∧ (W n : Set (C × ℕ)) ⊆ ⋃₀ 𝒱 := by
    intro n
    obtain ⟨e, he⟩ := hF.cover n
    let S : C → Set (C × ℕ) := fun ρ ↦ u (e ρ) ∩ W n
    have hv : (Request.seq n S).Valid := by
      change ⋃ ρ, S ρ = W n
      refine Subset.antisymm (iUnion_subset fun ρ ↦ inter_subset_right) ?_
      intro x hx
      obtain ⟨ρ, rfl⟩ := he hx
      exact mem_iUnion.2 ⟨ρ, hxu _, hx⟩
    obtain ⟨ξ₀, h₀⟩ := F.exists_stage_family hF.bound S
      (fun ρ ↦ (h𝒰o _ (hu𝒰 _)).inter (F.isOpen_W n))
    obtain ⟨η, hA, hreq⟩ := F.exists_active hF.recurrent hv (ξ₀ := ξ₀) (by
      rintro U ⟨ρ, rfl⟩
      exact h₀ ρ)
    have hparts : F.parts η = range (F.seqPiece η n S) := by
      simp only [parts, hreq]
    refine ⟨range (F.seqPiece η n S), ?_, ?_, ?_⟩
    · rintro _ ⟨ρ, rfl⟩
      exact ⟨F.isOpen_of_mem_parts hA (hparts ▸ ⟨ρ, rfl⟩), u (e ρ), hu𝒰 _,
        fun x hx ↦ (F.seqPiece_subset η n S ρ hx).1.1⟩
    · rintro _ ⟨ρ, rfl⟩ _ ⟨ρ', rfl⟩ hne
      exact F.disjoint_seqPiece η n S fun h ↦ hne (h ▸ rfl)
    · intro x hx
      obtain ⟨ρ, rfl⟩ := he hx
      obtain ⟨σ, hσ⟩ := F.exists_seqIndex_eq (ξ := η) (S := S) hx (σ := ρ) ⟨hxu _, hx⟩
      exact ⟨_, ⟨σ, rfl⟩, hσ⟩
  choose 𝒱 h𝒱 using hlev
  refine ⟨𝒱, fun n ↦ ⟨(h𝒱 n).1, (h𝒱 n).2.1⟩, ?_⟩
  refine eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨x.2 + 1, (h𝒱 _).2.2 ?_⟩
  exact Nat.lt_succ_self x.2

end Frame

end TopologyByExample.ScreenableDowker
