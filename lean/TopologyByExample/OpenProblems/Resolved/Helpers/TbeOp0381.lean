/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Finset.Sum
public import Mathlib.Data.Nat.Nth
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.Consolidated.TbeOp0381
import TopologyByExample.Theorems.SparseTwin070

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0381`

Consolidated from 15 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0381/Frame.lean
section _Consolidated_001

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

end
end
end _Consolidated_001

-- Source: TbeOp0381/RudinStepBasic.lean
section _Consolidated_002

/-!
# Rudin's space over a Dowker-like base: topology, separation and screenability

Let `X` be a topological space with an increasing sequence `W` of open sets. In the spirit of a
technique of M. E. Rudin (whose paper was not consulted: this construction is a reconstruction,
see `TopologyByExample.OpenProblems.Solutions.TbeOp0381`), we build from `X` and an index type
`I` a space `RudinSpace I X W` consisting of the disjoint copies `{i} × X` of `X` (the points
`pt i x`) together with isolated points `iso y h g t`, where `y : X`, `h` assigns a bit to every
*coordinate* `c : I × X → Bool`, `g : ℕ → I` and `t : ℕ`.

A basic neighbourhood `box W i U Φ N k` of a point `pt i x` is determined by an open set `U ∋ x`,
a finite set `Φ` of coordinates, a finite set `N` of indices with `U ⊆ W n` for `n ∈ N`, and a
natural number `k`: it contains the points `pt i y` with `y ∈ U` and the isolated points
`iso y h g t` with `y ∈ U`, `h c = c (i, y)` for `c ∈ Φ`, `g n = i` for `n ∈ N` and `k ≤ t`.

## Main results

* `TopologyByExample.ScreenableDowker.RudinSpace.isTopologicalBasis`: the boxes and the singletons
  of isolated points form a basis.
* `TopologyByExample.ScreenableDowker.RudinSpace.t1Space`: the space is `T₁` when `X` is.
* `TopologyByExample.ScreenableDowker.RudinSpace.normalSpace`: the space is normal when `X` is.
* `TopologyByExample.ScreenableDowker.RudinSpace.isScreenable`: the space is screenable when `X` is
  and the sets `W n` cover `X`.
* `TopologyByExample.ScreenableDowker.RudinSpace.isDiscreteFamily_copy`: the copies of `X` are
  closed and form a discrete family.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ScreenableDowker

/-- The points of Rudin's space: the copies `pt i x` of the points of `X`, and the isolated
points `iso y h g t`. The sequence `W` only enters through the topology. -/
@[nolint unusedArguments]
inductive RudinSpace (I X : Type) (W : ℕ → Set X) : Type
  /-- The copy of `x : X` in the `i`-th copy of `X`. -/
  | pt : I → X → RudinSpace I X W
  /-- An isolated point lying over `y : X`, with bits `h`, indices `g` and level `t`. -/
  | iso : X → ((I × X → Bool) → Bool) → (ℕ → I) → ℕ → RudinSpace I X W

namespace RudinSpace

variable {I X : Type} (W : ℕ → Set X)

/-- The basic set determined by `i`, `U`, `Φ`, `N` and `k`. -/
def box (i : I) (U : Set X) (Φ : Finset (I × X → Bool)) (N : Finset ℕ) (k : ℕ) :
    Set (RudinSpace I X W) :=
  {z | match z with
    | .pt j y => j = i ∧ y ∈ U
    | .iso y h g t => y ∈ U ∧ (∀ c ∈ Φ, h c = c (i, y)) ∧ (∀ n ∈ N, g n = i) ∧ k ≤ t}

variable {W}

/-- Membership of a point of a copy of `X` in a box. -/
@[simp]
theorem mem_box_pt {i j : I} {U : Set X} {Φ : Finset (I × X → Bool)} {N : Finset ℕ} {k : ℕ}
    {y : X} : (pt j y : RudinSpace I X W) ∈ box W i U Φ N k ↔ j = i ∧ y ∈ U := Iff.rfl

/-- Membership of an isolated point in a box. -/
@[simp]
theorem mem_box_iso {i : I} {U : Set X} {Φ : Finset (I × X → Bool)} {N : Finset ℕ} {k : ℕ}
    {y : X} {h : (I × X → Bool) → Bool} {g : ℕ → I} {t : ℕ} :
    (iso y h g t : RudinSpace I X W) ∈ box W i U Φ N k ↔
      y ∈ U ∧ (∀ c ∈ Φ, h c = c (i, y)) ∧ (∀ n ∈ N, g n = i) ∧ k ≤ t := Iff.rfl

/-- Boxes are monotone in `U` and antitone in `Φ`, `N` and `k`. -/
theorem box_mono {i : I} {U U' : Set X} {Φ Φ' : Finset (I × X → Bool)} {N N' : Finset ℕ}
    {k k' : ℕ} (hU : U ⊆ U') (hΦ : Φ' ⊆ Φ) (hN : N' ⊆ N) (hk : k' ≤ k) :
    box W i U Φ N k ⊆ box W i U' Φ' N' k' := by
  rintro (⟨j, y⟩ | ⟨y, h, g, t⟩)
  · simp only [mem_box_pt]
    exact fun ⟨h1, h2⟩ ↦ ⟨h1, hU h2⟩
  · simp only [mem_box_iso]
    exact fun ⟨h1, h2, h3, h4⟩ ↦
      ⟨hU h1, fun c hc ↦ h2 c (hΦ hc), fun n hn ↦ h3 n (hN hn), hk.trans h4⟩

variable [TopologicalSpace X]

variable (W) in
/-- The admissibility condition on the data of a basic set: `U` is open and contained in `W n`
for every `n ∈ N`. -/
def Adm (U : Set X) (N : Finset ℕ) : Prop := IsOpen U ∧ ∀ n ∈ N, U ⊆ W n

variable (W) in
/-- The family generating the topology: admissible boxes and singletons of isolated points. -/
def basis : Set (Set (RudinSpace I X W)) :=
  {S | (∃ (i : I) (U : Set X) (Φ : Finset (I × X → Bool)) (N : Finset ℕ) (k : ℕ),
      Adm W U N ∧ S = box W i U Φ N k) ∨ ∃ y h g t, S = ({iso y h g t} : Set _)}

/-- The topology of Rudin's space, generated by the admissible boxes and the singletons of
isolated points. -/
instance : TopologicalSpace (RudinSpace I X W) := generateFrom (basis W)

/-- Admissible boxes belong to the generating family. -/
theorem box_mem_basis {i : I} {U : Set X} {Φ : Finset (I × X → Bool)} {N : Finset ℕ} {k : ℕ}
    (h : Adm W U N) : box W i U Φ N k ∈ basis W :=
  Or.inl ⟨i, U, Φ, N, k, h, rfl⟩

/-- Admissible boxes are open. -/
theorem isOpen_box {i : I} {U : Set X} {Φ : Finset (I × X → Bool)} {N : Finset ℕ} {k : ℕ}
    (h : Adm W U N) : IsOpen (box W i U Φ N k) :=
  GenerateOpen.basic _ (box_mem_basis h)

/-- Isolated points are isolated. -/
theorem isOpen_singleton_iso (y : X) (h : (I × X → Bool) → Bool) (g : ℕ → I) (t : ℕ) :
    IsOpen ({iso y h g t} : Set (RudinSpace I X W)) :=
  GenerateOpen.basic _ (Or.inr ⟨y, h, g, t, rfl⟩)

/-- A set of isolated points is open. -/
theorem isOpen_of_forall_iso {S : Set (RudinSpace I X W)}
    (hS : ∀ z ∈ S, ∃ y h g t, z = iso y h g t) : IsOpen S := by
  rw [isOpen_iff_forall_mem_open]
  intro z hz
  obtain ⟨y, h, g, t, rfl⟩ := hS z hz
  exact ⟨_, singleton_subset_iff.2 hz, isOpen_singleton_iso y h g t, rfl⟩

/-- The whole space with no indices is admissible. -/
theorem adm_univ : Adm W (univ : Set X) ∅ := ⟨isOpen_univ, by simp⟩

/-- The admissible boxes and the singletons of isolated points form a basis. -/
theorem isTopologicalBasis : IsTopologicalBasis (basis W : Set (Set (RudinSpace I X W))) where
  exists_subset_inter := by
    classical
    rintro t₁ h₁ t₂ h₂ z ⟨hz₁, hz₂⟩
    rcases z with ⟨i, x⟩ | ⟨y, h, g, t⟩
    · rcases h₁ with ⟨i₁, U₁, Φ₁, N₁, k₁, ha₁, rfl⟩ | ⟨_, _, _, _, rfl⟩
      · rcases h₂ with ⟨i₂, U₂, Φ₂, N₂, k₂, ha₂, rfl⟩ | ⟨_, _, _, _, rfl⟩
        · simp only [mem_box_pt] at hz₁ hz₂
          obtain ⟨rfl, hx₁⟩ := hz₁
          obtain ⟨rfl, hx₂⟩ := hz₂
          refine ⟨box W i (U₁ ∩ U₂) (Φ₁ ∪ Φ₂) (N₁ ∪ N₂) (max k₁ k₂),
            box_mem_basis ⟨ha₁.1.inter ha₂.1, ?_⟩, by simp [hx₁, hx₂], subset_inter ?_ ?_⟩
          · intro n hn
            rcases Finset.mem_union.1 hn with hn | hn
            · exact inter_subset_left.trans (ha₁.2 n hn)
            · exact inter_subset_right.trans (ha₂.2 n hn)
          · exact box_mono inter_subset_left Finset.subset_union_left
              Finset.subset_union_left (le_max_left _ _)
          · exact box_mono inter_subset_right Finset.subset_union_right
              Finset.subset_union_right (le_max_right _ _)
        · simp only [mem_singleton_iff, reduceCtorEq] at hz₂
      · simp only [mem_singleton_iff, reduceCtorEq] at hz₁
    · exact ⟨{iso y h g t}, Or.inr ⟨y, h, g, t, rfl⟩, rfl,
        singleton_subset_iff.2 ⟨hz₁, hz₂⟩⟩
  sUnion_eq := by
    refine eq_univ_of_forall fun z ↦ ?_
    rcases z with ⟨i, x⟩ | ⟨y, h, g, t⟩
    · exact ⟨box W i univ ∅ ∅ 0, box_mem_basis adm_univ, by simp⟩
    · exact ⟨{iso y h g t}, Or.inr ⟨y, h, g, t, rfl⟩, rfl⟩
  eq_generateFrom := rfl

/-- The neighbourhoods of `pt i x` are the sets containing an admissible box around `x`. -/
theorem mem_nhds_pt {i : I} {x : X} {O : Set (RudinSpace I X W)} :
    O ∈ 𝓝 (pt i x) ↔
      ∃ (U : Set X) (Φ : Finset (I × X → Bool)) (N : Finset ℕ) (k : ℕ),
        Adm W U N ∧ x ∈ U ∧ box W i U Φ N k ⊆ O := by
  rw [isTopologicalBasis.mem_nhds_iff]
  constructor
  · rintro ⟨t, ⟨i', U, Φ, N, k, ha, rfl⟩ | ⟨_, _, _, _, rfl⟩, hx, hsub⟩
    · simp only [mem_box_pt] at hx
      obtain ⟨rfl, hx⟩ := hx
      exact ⟨U, Φ, N, k, ha, hx, hsub⟩
    · simp only [mem_singleton_iff, reduceCtorEq] at hx
  · rintro ⟨U, Φ, N, k, ha, hx, hsub⟩
    exact ⟨_, box_mem_basis ha, by simpa using hx, hsub⟩

/-- An open set containing `pt i x` contains an admissible box around `x`. -/
theorem exists_box_of_isOpen {i : I} {x : X} {O : Set (RudinSpace I X W)} (hO : IsOpen O)
    (hx : pt i x ∈ O) :
    ∃ (U : Set X) (Φ : Finset (I × X → Bool)) (N : Finset ℕ) (k : ℕ),
      Adm W U N ∧ x ∈ U ∧ box W i U Φ N k ⊆ O :=
  mem_nhds_pt.1 (hO.mem_nhds hx)

/-- The inclusion of the `i`-th copy of `X` is continuous. -/
theorem continuous_pt (i : I) : Continuous (fun x : X ↦ (pt i x : RudinSpace I X W)) := by
  refine continuous_generateFrom_iff.2 ?_
  rintro S (⟨j, U, Φ, N, k, ha, rfl⟩ | ⟨y, h, g, t, rfl⟩)
  · by_cases hji : i = j
    · subst hji
      convert ha.1 using 1
      ext x
      simp only [mem_preimage, mem_box_pt, true_and]
    · convert isOpen_empty using 1
      ext x
      simp only [mem_preimage, mem_box_pt, hji, false_and, mem_empty_iff_false]
  · convert isOpen_empty using 1
    ext x
    simp only [mem_preimage, mem_singleton_iff, reduceCtorEq, mem_empty_iff_false]

/-- Rudin's space is `T₁` when `X` is. -/
instance t1Space [T1Space X] : T1Space (RudinSpace I X W) := by
  rw [t1Space_iff_exists_open]
  rintro (⟨i, a⟩ | ⟨y, h, g, t⟩) w hne
  · rcases w with ⟨j, b⟩ | ⟨y, h, g, t⟩
    · by_cases hij : i = j
      · subst hij
        have hab : a ≠ b := fun hab ↦ hne (hab ▸ rfl)
        refine ⟨box W i {b}ᶜ ∅ ∅ 0, isOpen_box ⟨isOpen_compl_singleton, by simp⟩, ?_, ?_⟩
        · simpa only [mem_box_pt, mem_compl_iff, mem_singleton_iff, true_and, ne_eq] using hab
        · simp only [mem_box_pt, mem_compl_iff, mem_singleton_iff, not_true_eq_false, and_false,
            not_false_eq_true]
      · exact ⟨box W i univ ∅ ∅ 0, isOpen_box adm_univ, by simp, by simp [Ne.symm hij]⟩
    · exact ⟨box W i univ ∅ ∅ (t + 1), isOpen_box adm_univ, by simp, by simp⟩
  · exact ⟨{iso y h g t}, isOpen_singleton_iso y h g t, rfl, fun h' ↦ hne h'.symm⟩

variable (W) in
/-- The `i`-th copy of `X` in Rudin's space. -/
def copy (i : I) : Set (RudinSpace I X W) := range (pt i)

/-- Each copy of `X` is closed. -/
theorem isClosed_copy (i : I) : IsClosed (copy W i) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  rintro (⟨j, x⟩ | ⟨y, h, g, t⟩) hz
  · have hji : j ≠ i := by
      rintro rfl
      exact hz ⟨x, rfl⟩
    refine ⟨box W j univ ∅ ∅ 0, ?_, isOpen_box adm_univ, by simp⟩
    rintro (⟨j', x'⟩ | ⟨y', h', g', t'⟩) hw ⟨x'', hx''⟩
    · simp only [mem_box_pt] at hw
      cases hx''
      exact hji hw.1.symm
    · cases hx''
  · refine ⟨{iso y h g t}, singleton_subset_iff.2 hz, isOpen_singleton_iso y h g t, rfl⟩

/-- The copies of `X` form a discrete family. -/
theorem isDiscreteFamily_copy : OpenProblems.IsDiscreteFamily (copy W : I → Set _) := by
  rintro (⟨i, x⟩ | ⟨y, h, g, t⟩)
  · refine ⟨box W i univ ∅ ∅ 0, isOpen_box adm_univ, by simp, ?_⟩
    have key : ∀ j, (box W i univ ∅ ∅ 0 ∩ copy W j).Nonempty → j = i := by
      rintro j ⟨_, hw, x', rfl⟩
      simpa only [mem_box_pt, mem_univ, and_true] using hw
    exact fun j j' hj hj' ↦ (key j hj).trans (key j' hj').symm
  · refine ⟨{iso y h g t}, isOpen_singleton_iso y h g t, rfl, ?_⟩
    rintro j j' ⟨_, rfl, x', hx'⟩
    cases hx'

/-! ## Normality -/

/-- One half of the separation of two disjoint closed sets `A` and `B`: given open sets `T i`
containing the trace of `A` on the `i`-th copy and a coordinate `c` equal to `b` on each
`{i} × T i`, there is an open set around `A` whose points are either isolated points of `A`, or
points outside `B` lying in some `{i} × T i` or isolated with `c`-bit `b`. -/
theorem exists_open_side {A B : Set (RudinSpace I X W)} (hAB : Disjoint A B) (hB : IsClosed B)
    (T : I → Set X) (hT : ∀ i, IsOpen (T i)) (hAT : ∀ i x, pt i x ∈ A → x ∈ T i)
    (c : I × X → Bool) (b : Bool) (hc : ∀ i, ∀ x ∈ T i, c (i, x) = b) :
    ∃ O : Set (RudinSpace I X W), IsOpen O ∧ A ⊆ O ∧ ∀ w ∈ O,
      (w ∈ A ∧ ∃ y h g t, w = iso y h g t) ∨
      (w ∉ B ∧ ((∃ i x, w = pt i x ∧ x ∈ T i) ∨ ∃ y h g t, w = iso y h g t ∧ h c = b)) := by
  classical
  have hex : ∀ i x, ∃ (U : Set X) (Φ : Finset (I × X → Bool)) (N : Finset ℕ) (k : ℕ),
      pt i x ∈ A → Adm W U N ∧ x ∈ U ∧ box W i U Φ N k ⊆ Bᶜ := by
    intro i x
    by_cases hx : pt i x ∈ A
    · obtain ⟨U, Φ, N, k, h⟩ :=
        exists_box_of_isOpen hB.isOpen_compl (hAB.notMem_of_mem_left hx)
      exact ⟨U, Φ, N, k, fun _ ↦ h⟩
    · exact ⟨∅, ∅, ∅, 0, fun h ↦ absurd h hx⟩
  choose U Φ N k hU using hex
  refine ⟨(⋃ i, ⋃ x, ⋃ (_ : pt i x ∈ A),
      box W i (U i x ∩ T i) (insert c (Φ i x)) (N i x) (k i x)) ∪
      {w | w ∈ A ∧ ∃ y h g t, w = iso y h g t}, ?_, ?_, ?_⟩
  · refine IsOpen.union (isOpen_iUnion fun i ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun hx ↦
      isOpen_box ⟨(hU i x hx).1.1.inter (hT i), fun n hn ↦
        inter_subset_left.trans ((hU i x hx).1.2 n hn)⟩) (isOpen_of_forall_iso ?_)
    exact fun w hw ↦ hw.2
  · rintro (⟨i, x⟩ | ⟨y, h, g, t⟩) hw
    · refine Or.inl (mem_iUnion.2 ⟨i, mem_iUnion.2 ⟨x, mem_iUnion.2 ⟨hw, ?_⟩⟩⟩)
      simp only [mem_box_pt, mem_inter_iff, (hU i x hw).2.1, hAT i x hw, and_self]
    · exact Or.inr ⟨hw, y, h, g, t, rfl⟩
  · rintro w (hw | hw)
    · simp only [mem_iUnion] at hw
      obtain ⟨i, x, hx, hw⟩ := hw
      have hwB : w ∉ B := (hU i x hx).2.2
        (box_mono inter_subset_left (Finset.subset_insert _ _) subset_rfl le_rfl hw)
      refine Or.inr ⟨hwB, ?_⟩
      rcases w with ⟨j, y⟩ | ⟨y, h, g, t⟩
      · simp only [mem_box_pt] at hw
        obtain ⟨rfl, -, hy⟩ := hw
        exact Or.inl ⟨j, y, rfl, hy⟩
      · simp only [mem_box_iso] at hw
        refine Or.inr ⟨y, h, g, t, rfl, ?_⟩
        rw [hw.2.1 c (Finset.mem_insert_self _ _)]
        exact hc i y hw.1.2
    · exact Or.inl hw

/-- Rudin's space is normal when `X` is. -/
instance normalSpace [NormalSpace X] : NormalSpace (RudinSpace I X W) := by
  classical
  refine ⟨fun A B hA hB hAB ↦ ?_⟩
  have hsep : ∀ i, SeparatedNhds {x : X | pt i x ∈ A} {x : X | pt i x ∈ B} := fun i ↦
    normal_separation (hA.preimage (continuous_pt i)) (hB.preimage (continuous_pt i))
      (hAB.preimage _)
  choose U V hU hV hAU hBV hUV using hsep
  let c : I × X → Bool := fun q ↦ decide (q.2 ∈ U q.1)
  obtain ⟨OA, hOA, hAOA, hwA⟩ := exists_open_side (W := W) hAB hB U hU
    (fun i x hx ↦ hAU i hx) c true (fun i x hx ↦ by simp only [hx, decide_true, c])
  obtain ⟨OB, hOB, hBOB, hwB⟩ := exists_open_side (W := W) hAB.symm hA V hV
    (fun i x hx ↦ hBV i hx) c false
    (fun i x hx ↦ by simp only [(hUV i).notMem_of_mem_right hx, decide_false, c])
  refine ⟨OA, OB, hOA, hOB, hAOA, hBOB, Set.disjoint_left.2 fun w h₁ h₂ ↦ ?_⟩
  rcases hwA w h₁ with ⟨hA', -⟩ | ⟨hnB, hA'⟩ <;> rcases hwB w h₂ with ⟨hB', -⟩ | ⟨hnA, hB'⟩
  · exact hAB.notMem_of_mem_left hA' hB'
  · exact hnA hA'
  · exact hnB hB'
  · rcases hA' with ⟨i, x, rfl, hx⟩ | ⟨y, h, g, t, rfl, hh⟩ <;>
      rcases hB' with ⟨i', x', he, hx'⟩ | ⟨y', h', g', t', he, hh'⟩
    · cases he
      exact (hUV i).notMem_of_mem_left hx hx'
    · cases he
    · cases he
    · cases he
      rw [hh] at hh'
      exact Bool.noConfusion hh'

/-! ## Screenability -/

/-- Rudin's space is screenable when `X` is and the sets `W n` are open and cover `X`. -/
theorem isScreenable [Nonempty X] (hscr : OpenProblems.IsScreenable X)
    (hWo : ∀ n, IsOpen (W n)) (hWu : ⋃ n, W n = univ) :
    OpenProblems.IsScreenable (RudinSpace I X W) := by
  classical
  intro 𝒰 h𝒰o h𝒰c
  have hex : ∀ i x, ∃ (U : Set X) (Φ : Finset (I × X → Bool)) (N : Finset ℕ) (k : ℕ),
      Adm W U N ∧ x ∈ U ∧ ∃ O ∈ 𝒰, box W i U Φ N k ⊆ O := by
    intro i x
    have hx : pt i x ∈ ⋃₀ 𝒰 := h𝒰c ▸ mem_univ _
    obtain ⟨O, hO, hxO⟩ := mem_sUnion.1 hx
    obtain ⟨U, Φ, N, k, ha, hxU, hs⟩ := exists_box_of_isOpen (h𝒰o O hO) hxO
    exact ⟨U, Φ, N, k, ha, hxU, O, hO, hs⟩
  choose U Φ N k hU hxU hUO using hex
  have hV : ∀ i, ∃ 𝒱 : ℕ → Set (Set X),
      (∀ m, (∀ V ∈ 𝒱 m, IsOpen V ∧ ∃ U' ∈ range (U i), V ⊆ U') ∧ (𝒱 m).PairwiseDisjoint id) ∧
        ⋃ m, ⋃₀ 𝒱 m = univ := fun i ↦
    hscr (range (U i)) (by rintro _ ⟨x, rfl⟩; exact (hU i x).1)
      (eq_univ_of_forall fun x ↦ mem_sUnion.2 ⟨U i x, ⟨x, rfl⟩, hxU i x⟩)
  choose 𝒱 h𝒱 h𝒱c using hV
  have hxf : ∀ i m V, ∃ x, V ∈ 𝒱 i m → V ⊆ U i x := by
    intro i m V
    by_cases hV : V ∈ 𝒱 i m
    · obtain ⟨-, _, ⟨x, rfl⟩, hsub⟩ := (h𝒱 i m).1 V hV
      exact ⟨x, fun _ ↦ hsub⟩
    · exact ⟨Classical.arbitrary X, fun h ↦ absurd h hV⟩
  choose xf hxf using hxf
  let S : I → ℕ → ℕ → Set X → Set (RudinSpace I X W) := fun i m n V ↦
    box W i (V ∩ W n) (Φ i (xf i m V)) (insert n (N i (xf i m V))) (k i (xf i m V))
  let 𝒲 : ℕ → ℕ → Set (Set (RudinSpace I X W)) := fun m n ↦
    {T | ∃ i, ∃ V ∈ 𝒱 i m, T = S i m n V}
  let 𝒮 : Set (Set (RudinSpace I X W)) := {T | ∃ y h g t, T = ({iso y h g t} : Set _)}
  have h𝒮 : (∀ T ∈ 𝒮, IsOpen T ∧ ∃ O ∈ 𝒰, T ⊆ O) ∧ 𝒮.PairwiseDisjoint id := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨y, h, g, t, rfl⟩
      have hx : iso y h g t ∈ ⋃₀ 𝒰 := h𝒰c ▸ mem_univ _
      obtain ⟨O, hO, hxO⟩ := mem_sUnion.1 hx
      exact ⟨isOpen_singleton_iso y h g t, O, hO, singleton_subset_iff.2 hxO⟩
    · rintro _ ⟨y, h, g, t, rfl⟩ _ ⟨y', h', g', t', rfl⟩ hne
      exact disjoint_singleton.2 fun he ↦ hne (he ▸ rfl)
  have h𝒲 : ∀ m n, (∀ T ∈ 𝒲 m n, IsOpen T ∧ ∃ O ∈ 𝒰, T ⊆ O) ∧
      (𝒲 m n).PairwiseDisjoint id := by
    intro m n
    have key : ∀ i i' V V', V ∈ 𝒱 i m → V' ∈ 𝒱 i' m → i = i' → ∀ y ∈ V, y ∈ V' →
        S i m n V = S i' m n V' := by
      rintro i i' V V' hV hV' rfl y hy hy'
      have hVV : V = V' := by
        by_contra hne
        exact disjoint_left.1 ((h𝒱 i m).2 hV hV' hne) hy hy'
      rw [hVV]
    refine ⟨?_, ?_⟩
    · rintro _ ⟨i, V, hV, rfl⟩
      have hsub := hxf i m V hV
      obtain ⟨O, hO, hs⟩ := hUO i (xf i m V)
      refine ⟨isOpen_box ⟨((h𝒱 i m).1 V hV).1.inter (hWo n), fun n' hn' ↦ ?_⟩, O, hO,
        (box_mono (inter_subset_left.trans hsub) subset_rfl (Finset.subset_insert _ _)
          le_rfl).trans hs⟩
      rcases Finset.mem_insert.1 hn' with rfl | hn'
      · exact inter_subset_right
      · exact inter_subset_left.trans (hsub.trans ((hU i _).2 n' hn'))
    · rintro _ ⟨i, V, hV, rfl⟩ _ ⟨i', V', hV', rfl⟩ hne
      refine disjoint_left.2 fun w hw hw' ↦ hne ?_
      rcases w with ⟨j, y⟩ | ⟨y, h, g, t⟩
      · simp only [S] at hw hw'
        exact key i i' V V' hV hV' (hw.1.symm.trans hw'.1) y hw.2.1 hw'.2.1
      · simp only [S] at hw hw'
        exact key i i' V V' hV hV'
          ((hw.2.2.1 n (Finset.mem_insert_self _ _)).symm.trans
            (hw'.2.2.1 n (Finset.mem_insert_self _ _))) y hw.1.1 hw'.1.1
  refine ⟨fun l ↦ if l = 0 then 𝒮 else 𝒲 (Nat.unpair (l - 1)).1 (Nat.unpair (l - 1)).2,
    fun l ↦ ?_, ?_⟩
  · by_cases hl : l = 0
    · simpa only [hl, ite_true] using h𝒮
    · simpa only [hl, ite_false] using h𝒲 _ _
  · refine eq_univ_of_forall fun z ↦ ?_
    rcases z with ⟨i, x⟩ | ⟨y, h, g, t⟩
    · have hx : x ∈ ⋃ m, ⋃₀ 𝒱 i m := h𝒱c i ▸ mem_univ x
      obtain ⟨m, V, hV, hxV⟩ := by simpa only [mem_iUnion, mem_sUnion] using hx
      have hx' : x ∈ ⋃ n, W n := hWu ▸ mem_univ x
      obtain ⟨n, hxn⟩ := mem_iUnion.1 hx'
      refine mem_iUnion.2 ⟨Nat.pair m n + 1, mem_sUnion.2 ⟨S i m n V, ?_, ?_⟩⟩
      · simp only [Nat.add_one_ne_zero, ite_false, Nat.add_sub_cancel, Nat.unpair_pair]
        exact ⟨i, V, hV, rfl⟩
      · simp only [mem_box_pt, mem_inter_iff, hxV, hxn, and_self, S]
    · refine mem_iUnion.2 ⟨0, mem_sUnion.2 ⟨{iso y h g t}, ?_, rfl⟩⟩
      simp only [ite_true]
      exact ⟨y, h, g, t, rfl⟩

end RudinSpace

end TopologyByExample.ScreenableDowker

end
end _Consolidated_002

-- Source: TbeOp0381/Pieces.lean
section _Consolidated_003

/-!
# Pieces, targets and basic neighbourhoods in a Balogh frame

At a stage `ξ` the request is served by a partition; `piece ξ x` is the member of that
partition containing `x` (the whole space if `x` lies outside the level of a family request), and
`target ξ x` is the member of the request that this piece refines. The sets
`nbhd t K x = ⋂_{ξ ∈ t} piece ξ x ∩ (W (x.2 + 1) \ K)` are the basic neighbourhoods of `x`; such a
neighbourhood is *complete* if for every `ξ ∈ t` the neighbourhood built from the stages of `t`
below `ξ` is already contained in `target ξ x`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample.ScreenableDowker

namespace Frame

variable {C I : Type} [LinearOrder C] [WellFoundedLT C] (F : Frame C I)

open Classical in
/-- The piece of the partition at stage `ξ` containing `x` (the whole space if `x` lies outside
the level of a family request). -/
def piece (ξ : I) (x : C × ℕ) : Set (C × ℕ) :=
  match F.req ξ with
  | .pair S₀ S₁ => if x ∈ F.pairPiece ξ S₀ S₁ then F.pairPiece ξ S₀ S₁ else (F.pairPiece ξ S₀ S₁)ᶜ
  | .seq n S =>
    match F.seqIndex ξ n S x with
    | some ρ => F.seqPiece ξ n S ρ
    | none => univ

open Classical in
/-- The member of the request at stage `ξ` that the piece containing `x` refines (the whole space
if `x` lies outside the level of a family request). -/
def target (ξ : I) (x : C × ℕ) : Set (C × ℕ) :=
  match F.req ξ with
  | .pair S₀ S₁ => if x ∈ F.pairPiece ξ S₀ S₁ then S₁ else S₀
  | .seq n S =>
    match F.seqIndex ξ n S x with
    | some ρ => S ρ
    | none => univ

/-- The side of `x` at a binary stage: `true` if `x` lies in the second piece. -/
def side (ξ : I) (x : C × ℕ) : Prop :=
  match F.req ξ with
  | .pair S₀ S₁ => x ∈ F.pairPiece ξ S₀ S₁
  | .seq _ _ => False

theorem mem_piece (ξ : I) (x : C × ℕ) : x ∈ F.piece ξ x := by
  unfold piece
  split
  · rename_i S₀ S₁ _
    by_cases h : x ∈ F.pairPiece ξ S₀ S₁
    · simp only [h, ite_true]
    · simp only [h, ite_false]
      exact h
  · split
    · rename_i h
      exact h
    · exact mem_univ x

theorem piece_subset_target (ξ : I) (hv : (F.req ξ).Valid) (x : C × ℕ) :
    F.piece ξ x ⊆ F.target ξ x := by
  unfold piece target
  split
  · rename_i S₀ S₁ hreq
    rw [hreq] at hv
    by_cases h : x ∈ F.pairPiece ξ S₀ S₁
    · simp only [h, ite_true]
      exact F.pairPiece_subset hv ξ
    · simp only [h, ite_false]
      exact F.compl_pairPiece_subset ξ S₀ S₁
  · split
    · exact fun y hy ↦ (F.seqPiece_subset _ _ _ _ hy).1
    · exact Subset.rfl

/-- The basic neighbourhood of `x` given by a finite set `t` of stages and a finite set `K` of
excluded points. -/
def nbhd (t : Finset I) (K : Finset (C × ℕ)) (x : C × ℕ) : Set (C × ℕ) :=
  (⋂ ξ ∈ t, F.piece ξ x) ∩ (W (x.2 + 1) \ (K : Set (C × ℕ)))

theorem mem_nbhd {t : Finset I} {K : Finset (C × ℕ)} {x : C × ℕ} (hx : x ∉ K) :
    x ∈ F.nbhd t K x := by
  refine ⟨mem_iInter₂.2 fun ξ _ ↦ F.mem_piece ξ x, ?_, hx⟩
  exact Nat.lt_succ_self x.2

theorem nbhd_anti {t t' : Finset I} {K K' : Finset (C × ℕ)} (ht : t ⊆ t') (hK : K ⊆ K')
    (x : C × ℕ) : F.nbhd t' K' x ⊆ F.nbhd t K x := by
  rintro y ⟨hy, hW, hK'⟩
  refine ⟨mem_iInter₂.2 fun ξ hξ ↦ mem_iInter₂.1 hy ξ (ht hξ), hW, fun h ↦ hK' (hK h)⟩

variable [LinearOrder I]

/-- A basic neighbourhood is *complete* if, for each of its stages `ξ`, the neighbourhood given by
the earlier stages is contained in the target at `ξ`. -/
def IsComplete (t : Finset I) (K : Finset (C × ℕ)) (x : C × ℕ) : Prop :=
  ∀ ξ ∈ t, F.nbhd (t.filter (· < ξ)) K x ⊆ F.target ξ x

end Frame

end TopologyByExample.ScreenableDowker

end
end
end _Consolidated_003

-- Source: TbeOp0381/RudinStep.lean
section _Consolidated_004

/-!
# A screenable normal space that is not collectionwise normal

Let `X` be a normal `T₁` screenable space with an increasing open cover `(W n)` such that every
sequence of open sets `G n ⊇ X \ W n` has a common point (as for the sets `X \ W n` of a Dowker
space). Rudin's space `RudinSpace I X W` built over `X` is then normal, `T₁` and screenable; we
show here that it is not collectionwise normal when the index type `I` is large enough, namely
when every map `I → X` has an uncountable fibre, which holds for `I = Set (X × ℕ)`.

Suppose the copies `{i} × X` had pairwise disjoint open neighbourhoods `O i`. The hypothesis on
`W` gives, for each `i`, a point `x i` that lies in neighbourhoods of points outside any given
`W n`; uncountably many `i` share the same point `x`. Since a basic neighbourhood of a point
outside `W M` only constrains indices beyond `M`, two such `i ≠ j` give basic sets inside `O i`
and `O j` whose index constraints are disjoint and whose coordinate constraints are compatible
(by a counting argument on finite sets), and these two sets share an isolated point.

## Main results

* `TopologyByExample.ScreenableDowker.exists_ne_agree`: among uncountably many finite sets `F i` of
  coordinates with assignments `p i`, two distinct `i ≠ j` have `p i = p j` on `F i ∩ F j`.
* `TopologyByExample.ScreenableDowker.RudinSpace.not_isCollectionwiseNormal`.
* `TopologyByExample.ScreenableDowker.exists_screenable_normal_not_cwn_of_dowker`: the existence of
  a normal `T₁` screenable space that is not collectionwise normal, from a space `X` as above.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.ScreenableDowker

/-! ## Counting -/

/-- An uncountable set mapped into a countable type has an uncountable fibre. -/
theorem exists_not_countable_inter_fiber {ι β : Type*} [Countable β] {s : Set ι}
    (hs : ¬ s.Countable) (f : ι → β) : ∃ b, ¬ (s ∩ f ⁻¹' {b}).Countable := by
  by_contra h
  simp only [not_exists, not_not] at h
  refine hs ((countable_iUnion h).mono ?_)
  intro i hi
  exact mem_iUnion.2 ⟨f i, hi, rfl⟩

/-- Every map from `Set (X × ℕ)` to `X` has an uncountable fibre. -/
theorem exists_not_countable_fiber {X : Type*} (f : Set (X × ℕ) → X) :
    ∃ x, ¬ {i | f i = x}.Countable := by
  by_contra h
  simp only [not_exists, not_not] at h
  choose e he using fun x ↦ Set.countable_iff_exists_injective.1 (h x)
  refine Function.cantor_injective (fun i ↦ (f i, e (f i) ⟨i, rfl⟩)) ?_
  intro i i' hii
  have key : ∀ x y (hx : f i = x) (hy : f i' = y), x = y →
      e x ⟨i, hx⟩ = e y ⟨i', hy⟩ → i = i' := by
    rintro x y hx hy rfl hxy
    exact congrArg Subtype.val (he x hxy)
  exact key _ _ rfl rfl (Prod.ext_iff.1 hii).1 (Prod.ext_iff.1 hii).2

/-- If every point lies in only countably many of the sets `F i` (`i ∈ J`) and `J` is
uncountable, two distinct members of the family are disjoint. -/
theorem exists_ne_disjoint {ι κ : Type*} (F : ι → Finset κ) {J : Set ι} (hJ : ¬ J.Countable)
    (h : ∀ c, {i | i ∈ J ∧ c ∈ F i}.Countable) :
    ∃ i ∈ J, ∃ j ∈ J, i ≠ j ∧ ∀ c ∈ F i, c ∉ F j := by
  have hne : J.Nonempty := by
    by_contra hne
    rw [not_nonempty_iff_eq_empty] at hne
    exact hJ (hne ▸ countable_empty)
  obtain ⟨i₀, hi₀⟩ := hne
  have hT : (⋃ c ∈ (F i₀ : Set κ), {i | i ∈ J ∧ c ∈ F i}).Countable :=
    (F i₀).countable_toSet.biUnion fun c _ ↦ h c
  have hns : ¬ (J ⊆ (⋃ c ∈ (F i₀ : Set κ), {i | i ∈ J ∧ c ∈ F i}) ∪ {i₀}) := fun hsub ↦
    hJ ((hT.union (countable_singleton i₀)).mono hsub)
  obtain ⟨j, hj, hjn⟩ := not_subset.1 hns
  refine ⟨i₀, hi₀, j, hj, fun h ↦ hjn (Or.inr h.symm), fun c hc hcj ↦ hjn (Or.inl ?_)⟩
  exact mem_biUnion (Finset.mem_coe.2 hc) ⟨hj, hcj⟩

/-- The compatibility lemma for families of sets of bounded size. -/
theorem exists_ne_agree_of_card_le {ι κ : Type*} (p : ι → κ → Bool) (n : ℕ) :
    ∀ (F : ι → Finset κ) (J : Set ι), ¬ J.Countable → (∀ i ∈ J, (F i).card ≤ n) →
      ∃ i ∈ J, ∃ j ∈ J, i ≠ j ∧ ∀ c ∈ F i, c ∈ F j → p i c = p j c := by
  classical
  induction n with
  | zero =>
    intro F J hJ hF
    obtain ⟨i, hi, j, hj, hij, hd⟩ := exists_ne_disjoint F hJ fun c ↦ by
      refine countable_empty.mono ?_
      rintro i ⟨hi, hc⟩
      have h0 := hF i hi
      rw [Nat.le_zero, Finset.card_eq_zero] at h0
      simp only [h0, Finset.notMem_empty] at hc
    exact ⟨i, hi, j, hj, hij, fun c hc hcj ↦ absurd hcj (hd c hc)⟩
  | succ n ih =>
    intro F J hJ hF
    by_cases h : ∃ c, ¬ {i | i ∈ J ∧ c ∈ F i}.Countable
    · obtain ⟨c, hc⟩ := h
      obtain ⟨b, hb⟩ := exists_not_countable_inter_fiber hc (fun i ↦ p i c)
      obtain ⟨i, hi, j, hj, hij, hag⟩ := ih (fun i ↦ (F i).erase c) _ hb fun i hi ↦ by
        have h1 := hF i hi.1.1
        rw [Finset.card_erase_of_mem hi.1.2]
        omega
      refine ⟨i, hi.1.1, j, hj.1.1, hij, fun c' hc' hc'j ↦ ?_⟩
      by_cases hcc : c' = c
      · subst hcc
        exact (hi.2 : p i c' = b).trans (hj.2 : p j c' = b).symm
      · exact hag c' (Finset.mem_erase.2 ⟨hcc, hc'⟩) (Finset.mem_erase.2 ⟨hcc, hc'j⟩)
    · simp only [not_exists, not_not] at h
      obtain ⟨i, hi, j, hj, hij, hd⟩ := exists_ne_disjoint F hJ h
      exact ⟨i, hi, j, hj, hij, fun c hc hcj ↦ absurd hcj (hd c hc)⟩

/-- **Compatibility lemma.** Given finite sets `F i` and assignments `p i` for `i` in an
uncountable set `J`, there are distinct `i, j ∈ J` such that `p i` and `p j` agree on
`F i ∩ F j`. -/
theorem exists_ne_agree {ι κ : Type*} (F : ι → Finset κ) (p : ι → κ → Bool) {J : Set ι}
    (hJ : ¬ J.Countable) :
    ∃ i ∈ J, ∃ j ∈ J, i ≠ j ∧ ∀ c ∈ F i, c ∈ F j → p i c = p j c := by
  obtain ⟨n, hn⟩ := exists_not_countable_inter_fiber hJ (fun i ↦ (F i).card)
  obtain ⟨i, hi, j, hj, hij, h⟩ :=
    exists_ne_agree_of_card_le p n F _ hn fun i hi ↦ le_of_eq (hi.2 : (F i).card = n)
  exact ⟨i, hi.1, j, hj.1, hij, h⟩

namespace RudinSpace

variable {I X : Type} [TopologicalSpace X] {W : ℕ → Set X}

/-- Rudin's space is not collectionwise normal when `W` is increasing, every sequence of open
sets `G n ⊇ X \ W n` has a common point, and every map `I → X` has an uncountable fibre. -/
theorem not_isCollectionwiseNormal (hWm : Monotone W)
    (hD : ∀ G : ℕ → Set X, (∀ n, IsOpen (G n)) → (∀ n, (W n)ᶜ ⊆ G n) → (⋂ n, G n).Nonempty)
    (hI : ∀ f : I → X, ∃ x, ¬ {i | f i = x}.Countable) :
    ¬ OpenProblems.IsCollectionwiseNormal (RudinSpace I X W) := by
  classical
  intro hcwn
  obtain ⟨O, hO, hdisj⟩ := hcwn I (copy W) isClosed_copy isDiscreteFamily_copy
  have hex : ∀ i z, ∃ (U : Set X) (Φ : Finset (I × X → Bool)) (N : Finset ℕ) (k : ℕ),
      Adm W U N ∧ z ∈ U ∧ box W i U Φ N k ⊆ O i := fun i z ↦
    exists_box_of_isOpen (hO i).1 ((hO i).2 ⟨z, rfl⟩)
  choose U Φ N k hU hzU hUO using hex
  have hG : ∀ i, (⋂ n, ⋃ z ∈ (W n)ᶜ, U i z).Nonempty := fun i ↦
    hD _ (fun n ↦ isOpen_biUnion fun z _ ↦ (hU i z).1)
      (fun n z hz ↦ mem_biUnion hz (hzU i z))
  choose xs hxs using hG
  obtain ⟨x, hx⟩ := hI xs
  have hz : ∀ i n, ∃ z, z ∉ W n ∧ xs i ∈ U i z := fun i n ↦ by
    have h := mem_iInter.1 (hxs i) n
    simpa only [mem_iUnion, mem_compl_iff, exists_prop] using h
  choose zf hzf using hz
  obtain ⟨M, hM⟩ := exists_not_countable_inter_fiber hx (fun i ↦ (N i x).sup id + 1)
  obtain ⟨i, hi, j, hj, hij, hag⟩ :=
    exists_ne_agree (fun i ↦ Φ i x ∪ Φ i (zf i M)) (fun i c ↦ c (i, x)) hM
  have hxj : xs j = x := hj.1
  have hMi : (N i x).sup id + 1 = M := hi.2
  have hdisjN : ∀ n ∈ N j (zf j M), n ∉ N i x := by
    intro n hn hn'
    have h1 : zf j M ∈ W n := (hU j (zf j M)).2 n hn (hzU j (zf j M))
    have h2 : n ≤ (N i x).sup id := Finset.le_sup (f := id) hn'
    exact (hzf j M).1 (hWm (by omega) h1)
  let w : RudinSpace I X W := iso x (fun c ↦ if c ∈ Φ i x then c (i, x) else c (j, x))
    (fun n ↦ if n ∈ N i x then i else j) (max (k i x) (k j (zf j M)))
  have hwi : w ∈ O i := hUO i x (by
    simp only [w, mem_box_iso]
    exact ⟨hzU i x, fun c hc ↦ by simp [hc], fun n hn ↦ by simp [hn], le_max_left _ _⟩)
  have hwj : w ∈ O j := hUO j (zf j M) (by
    simp only [w, mem_box_iso]
    refine ⟨hxj ▸ (hzf j M).2, fun c hc ↦ ?_, fun n hn ↦ by simp only [hdisjN n hn, ↓reduceIte],
      le_max_right _ _⟩
    by_cases hci : c ∈ Φ i x
    · simp only [hci, ite_true]
      exact hag c (Finset.mem_union_left _ hci) (Finset.mem_union_right _ hc)
    · simp only [hci, ↓reduceIte])
  exact disjoint_left.1 (hdisj hij) hwi hwj

end RudinSpace

/-- From a normal `T₁` screenable space `X` with an increasing open cover `(W n)` such that
every sequence of open sets `G n ⊇ X \ W n` has a common point, Rudin's construction gives a
normal `T₁` screenable space that is not collectionwise normal. -/
theorem exists_screenable_normal_not_cwn_of_dowker {X : Type} [TopologicalSpace X]
    [NormalSpace X] [T1Space X] (hscr : OpenProblems.IsScreenable X) (W : ℕ → Set X)
    (hWo : ∀ n, IsOpen (W n)) (hWm : Monotone W) (hWu : ⋃ n, W n = univ)
    (hD : ∀ G : ℕ → Set X, (∀ n, IsOpen (G n)) → (∀ n, (W n)ᶜ ⊆ G n) → (⋂ n, G n).Nonempty) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), NormalSpace Z ∧ T1Space Z ∧
      OpenProblems.IsScreenable Z ∧ ¬ OpenProblems.IsCollectionwiseNormal Z := by
  have : Nonempty X := by
    obtain ⟨x, -⟩ := hD (fun _ ↦ univ) (fun _ ↦ isOpen_univ) (fun _ ↦ subset_univ _)
    exact ⟨x⟩
  exact ⟨RudinSpace (Set (X × ℕ)) X W, inferInstance, inferInstance, inferInstance,
    RudinSpace.isScreenable hscr hWo hWu,
    RudinSpace.not_isCollectionwiseNormal hWm hD exists_not_countable_fiber⟩

end TopologyByExample.ScreenableDowker

end
end _Consolidated_004

-- Source: TbeOp0381/Complete.lean
section _Consolidated_005

/-!
# Complete basic neighbourhoods in a Balogh frame

The parts at a stage form a partition, and `piece ξ x` is the part containing `x`; pieces at
served stages, and hence the basic neighbourhoods `nbhd t K x` built from served stages, are open.
Conversely every open set containing `x` contains such a basic neighbourhood, with all its stages
below `η` if the set is open in the topology generated before `η`.

The main result is that every basic neighbourhood built from served stages shrinks to a
*complete* one: a basic neighbourhood such that for each of its stages `ξ` the neighbourhood
given by the stages below `ξ` is already contained in the target at `ξ`. The proof is a
well-founded induction on the greatest stage at which completeness fails.

## Main results

* `TopologyByExample.ScreenableDowker.Frame.exists_nbhd_subset`: basic neighbourhoods form
  a neighbourhood base.
* `TopologyByExample.ScreenableDowker.Frame.exists_complete`: every basic neighbourhood
  built from served stages extends to a complete one.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set TopologicalSpace Topology

namespace TopologyByExample.ScreenableDowker

namespace Frame

variable {C I : Type} [LinearOrder C] [WellFoundedLT C] (F : Frame C I)

/-- The part at stage `ξ` containing `x` is `piece ξ x`. -/
theorem piece_eq_of_mem_parts {ξ : I} {P : Set (C × ℕ)} (hP : P ∈ F.parts ξ) {x : C × ℕ}
    (hx : x ∈ P) : P = F.piece ξ x := by
  rcases hr : F.req ξ with ⟨S₀, S₁⟩ | ⟨n, S⟩
  · simp only [parts, hr, mem_insert_iff, mem_singleton_iff] at hP
    simp only [piece, hr]
    rcases hP with rfl | rfl
    · simp only [hx, ite_true]
    · have hx' : x ∉ F.pairPiece ξ S₀ S₁ := hx
      simp only [hx', ite_false]
  · simp only [parts, hr] at hP
    obtain ⟨ρ, rfl⟩ := hP
    simp only [piece, hr]
    have h : F.seqIndex ξ n S x = some ρ := hx
    rw [h]

/-- A piece is a part at its stage, or the whole space. -/
theorem piece_mem_parts_or (ξ : I) (x : C × ℕ) :
    F.piece ξ x ∈ F.parts ξ ∨ F.piece ξ x = univ := by
  rcases hr : F.req ξ with ⟨S₀, S₁⟩ | ⟨n, S⟩
  · left
    simp only [piece, parts, hr]
    split_ifs <;> simp
  · simp only [piece, parts, hr]
    split
    · exact Or.inl ⟨_, rfl⟩
    · exact Or.inr rfl

variable [LinearOrder I]

open Classical in
/-- The stages of `t` at which the basic neighbourhood `nbhd t K x` fails to be complete. -/
def bad (t : Finset I) (K : Finset (C × ℕ)) (x : C × ℕ) : Finset I :=
  t.filter fun ξ ↦ ¬ F.nbhd (t.filter (· < ξ)) K x ⊆ F.target ξ x

open Classical in
theorem mem_bad {t : Finset I} {K : Finset (C × ℕ)} {x : C × ℕ} {ξ : I} :
    ξ ∈ F.bad t K x ↔ ξ ∈ t ∧ ¬ F.nbhd (t.filter (· < ξ)) K x ⊆ F.target ξ x := by
  unfold bad
  exact Finset.mem_filter

open Classical in
theorem isComplete_iff {t : Finset I} {K : Finset (C × ℕ)} {x : C × ℕ} :
    F.IsComplete t K x ↔ F.bad t K x = ∅ := by
  unfold IsComplete bad
  rw [Finset.filter_eq_empty_iff]
  simp only [not_not]

variable [WellFoundedLT I]

/-- A piece at a served stage of `s` is open in the topology generated by the stages of `s`. -/
theorem isOpen_piece_gen {s : Set I} {ξ : I} (hA : F.Active ξ) (hs : ξ ∈ s) (x : C × ℕ) :
    IsOpen[generateFrom (F.subbase F.Active s)] (F.piece ξ x) := by
  rcases F.piece_mem_parts_or ξ x with h | h
  · refine isOpen_generateFrom_of_mem (Or.inr ?_)
    simp only [mem_iUnion]
    exact ⟨ξ, hs, hA, h⟩
  · rw [h]
    exact @isOpen_univ _ (generateFrom _)

/-- A piece at a served stage `ξ < η` is open before `η`. -/
theorem isOpen_piece_below {ξ η : I} (hA : F.Active ξ) (h : ξ < η) (x : C × ℕ) :
    IsOpen[F.below η] (F.piece ξ x) :=
  F.isOpen_piece_gen hA h x

/-- A piece at a served stage is open. -/
theorem isOpen_piece {ξ : I} (hA : F.Active ξ) (x : C × ℕ) :
    IsOpen[F.topology] (F.piece ξ x) :=
  F.isOpen_piece_gen hA (mem_univ ξ) x

/-- A basic neighbourhood built from served stages of `s` is open in the topology generated by
the stages of `s`. -/
theorem isOpen_nbhd_gen {s : Set I} {t : Finset I} (ht : ∀ ξ ∈ t, F.Active ξ ∧ ξ ∈ s)
    (K : Finset (C × ℕ)) (x : C × ℕ) :
    IsOpen[generateFrom (F.subbase F.Active s)] (F.nbhd t K x) := by
  let _ : TopologicalSpace (C × ℕ) := generateFrom (F.subbase F.Active s)
  have hW : W (x.2 + 1) \ (K : Set (C × ℕ)) =
      W (x.2 + 1) ∩ ⋂ k ∈ K, ({k} : Set (C × ℕ))ᶜ := by
    ext y
    simp only [mem_sdiff, mem_inter_iff, mem_iInter, mem_compl_iff, mem_singleton_iff,
      Finset.mem_coe]
    exact and_congr_right fun _ ↦ ⟨fun h k hk hyk ↦ h (hyk ▸ hk), fun h hy ↦ h y hy rfl⟩
  refine IsOpen.inter (isOpen_biInter_finset fun ξ hξ ↦
    F.isOpen_piece_gen (ht ξ hξ).1 (ht ξ hξ).2 x) ?_
  rw [hW]
  exact IsOpen.inter (isOpen_generateFrom_of_mem (Or.inl (Or.inr ⟨_, rfl⟩)))
    (isOpen_biInter_finset fun k _ ↦ isOpen_generateFrom_of_mem (Or.inl (Or.inl ⟨k, rfl⟩)))

/-- A basic neighbourhood built from served stages below `η` is open before `η`. -/
theorem isOpen_nbhd_below {η : I} {t : Finset I} (ht : ∀ ξ ∈ t, F.Active ξ ∧ ξ < η)
    (K : Finset (C × ℕ)) (x : C × ℕ) : IsOpen[F.below η] (F.nbhd t K x) :=
  F.isOpen_nbhd_gen ht K x

/-- A basic neighbourhood built from served stages is open. -/
theorem isOpen_nbhd {t : Finset I} (ht : ∀ ξ ∈ t, F.Active ξ) (K : Finset (C × ℕ))
    (x : C × ℕ) : IsOpen[F.topology] (F.nbhd t K x) :=
  F.isOpen_nbhd_gen (fun ξ hξ ↦ ⟨ht ξ hξ, mem_univ ξ⟩) K x

/-- A member of the subbase of the stages of `s` containing `x` contains a basic neighbourhood
of `x` built from served stages of `s`. -/
theorem exists_nbhd_subset_of_mem_subbase {s : Set I} {u : Set (C × ℕ)}
    (hu : u ∈ F.subbase F.Active s) {x : C × ℕ} (hx : x ∈ u) :
    ∃ (t : Finset I) (K : Finset (C × ℕ)), (∀ ξ ∈ t, F.Active ξ ∧ ξ ∈ s) ∧ x ∉ K ∧
      F.nbhd t K x ⊆ u := by
  classical
  rcases hu with (⟨y, rfl⟩ | ⟨n, rfl⟩) | hu
  · refine ⟨∅, {y}, by simp only [Finset.notMem_empty, IsEmpty.forall_iff, implies_true], ?_, ?_⟩
    · simpa only [Finset.mem_singleton, mem_compl_iff, mem_singleton_iff] using hx
    · rintro z ⟨-, -, hz⟩
      simpa only [mem_compl_iff, mem_singleton_iff, Finset.coe_singleton] using hz
  · refine ⟨∅, ∅, by simp, by simp, ?_⟩
    rintro z ⟨-, hz, -⟩
    exact lt_of_le_of_lt (Nat.le_of_lt_succ hz) hx
  · simp only [mem_iUnion] at hu
    obtain ⟨η, hη, hA, hu⟩ := hu
    refine ⟨{η}, ∅, fun ξ hξ ↦ by rw [Finset.mem_singleton.1 hξ]; exact ⟨hA, hη⟩, by simp, ?_⟩
    rintro z ⟨hz, -⟩
    rw [F.piece_eq_of_mem_parts hu hx]
    exact mem_iInter₂.1 hz η (Finset.mem_singleton_self η)

/-- An open set of the topology generated by the stages of `s` contains a basic neighbourhood of
each of its points built from served stages of `s`. -/
theorem exists_nbhd_subset_gen {s : Set I} {U : Set (C × ℕ)}
    (hU : IsOpen[generateFrom (F.subbase F.Active s)] U) {x : C × ℕ} (hx : x ∈ U) :
    ∃ (t : Finset I) (K : Finset (C × ℕ)), (∀ ξ ∈ t, F.Active ξ ∧ ξ ∈ s) ∧ x ∉ K ∧
      F.nbhd t K x ⊆ U := by
  classical
  let _ : TopologicalSpace (C × ℕ) := generateFrom (F.subbase F.Active s)
  have hB := @isTopologicalBasis_of_subbasis _ (generateFrom (F.subbase F.Active s)) _ rfl
  obtain ⟨_, ⟨f, ⟨hfin, hfs⟩, rfl⟩, hxf, hfU⟩ := hB.exists_subset_of_mem_open hx hU
  have hloc : ∀ u, ∃ (t : Finset I) (K : Finset (C × ℕ)), (∀ ξ ∈ t, F.Active ξ ∧ ξ ∈ s) ∧
      x ∉ K ∧ (u ∈ f → F.nbhd t K x ⊆ u) := by
    intro u
    by_cases hu : u ∈ f
    · obtain ⟨t, K, h₁, h₂, h₃⟩ := F.exists_nbhd_subset_of_mem_subbase (hfs hu) (hxf u hu)
      exact ⟨t, K, h₁, h₂, fun _ ↦ h₃⟩
    · exact ⟨∅, ∅, by simp, by simp, fun h ↦ absurd h hu⟩
  choose tf Kf htf hKf hsub using hloc
  refine ⟨hfin.toFinset.biUnion tf, hfin.toFinset.biUnion Kf, ?_, ?_, ?_⟩
  · intro ξ hξ
    obtain ⟨u, -, hξ⟩ := Finset.mem_biUnion.1 hξ
    exact htf u ξ hξ
  · intro h
    obtain ⟨u, -, h⟩ := Finset.mem_biUnion.1 h
    exact hKf u h
  · refine Subset.trans ?_ hfU
    intro z hz u hu
    have hu' : u ∈ hfin.toFinset := hfin.mem_toFinset.2 hu
    exact hsub u hu (F.nbhd_anti (Finset.subset_biUnion_of_mem tf hu')
      (Finset.subset_biUnion_of_mem Kf hu') x hz)

/-- A set open before `η` contains a basic neighbourhood of each of its points built from served
stages below `η`. -/
theorem exists_nbhd_subset_below {η : I} {U : Set (C × ℕ)} (hU : IsOpen[F.below η] U)
    {x : C × ℕ} (hx : x ∈ U) :
    ∃ (t : Finset I) (K : Finset (C × ℕ)), (∀ ξ ∈ t, F.Active ξ ∧ ξ < η) ∧ x ∉ K ∧
      F.nbhd t K x ⊆ U :=
  F.exists_nbhd_subset_gen hU hx

/-- An open set contains a basic neighbourhood of each of its points built from served
stages. -/
theorem exists_nbhd_subset {U : Set (C × ℕ)} (hU : IsOpen[F.topology] U) {x : C × ℕ}
    (hx : x ∈ U) :
    ∃ (t : Finset I) (K : Finset (C × ℕ)), (∀ ξ ∈ t, F.Active ξ) ∧ x ∉ K ∧
      F.nbhd t K x ⊆ U := by
  obtain ⟨t, K, ht, hK, hsub⟩ := F.exists_nbhd_subset_gen hU hx
  exact ⟨t, K, fun ξ hξ ↦ (ht ξ hξ).1, hK, hsub⟩

/-- At a served stage `η`, the target of `x` is open before `η` and contains `x`. -/
theorem isOpen_target_below {η : I} (hA : F.Active η) (x : C × ℕ) :
    IsOpen[F.below η] (F.target η x) ∧ x ∈ F.target η x := by
  obtain ⟨hv, hopen, -⟩ := (F.active_iff η).1 hA
  refine ⟨?_, F.piece_subset_target η hv x (F.mem_piece η x)⟩
  rcases hr : F.req η with ⟨S₀, S₁⟩ | ⟨n, S⟩
  · rw [hr] at hopen
    simp only [target, hr]
    split_ifs
    · exact hopen S₁ (by simp only [Request.members, mem_insert_iff, mem_singleton_iff, or_true])
    · exact hopen S₀ (by simp only [Request.members, mem_insert_iff, mem_singleton_iff, true_or])
  · rw [hr] at hopen
    simp only [target, hr]
    split
    · exact hopen _ (by simp only [Request.members, mem_range, exists_apply_eq_apply])
    · exact @isOpen_univ _ (F.below η)

/-- One step of the completion: enlarging `t` and `K` so that the greatest bad stage is no
longer bad, and no new bad stage is created at or above it. -/
theorem exists_bad_lt {t : Finset I} {K : Finset (C × ℕ)} {x : C × ℕ}
    (ht : ∀ ξ ∈ t, F.Active ξ) (hK : x ∉ K) (hne : (F.bad t K x).Nonempty) :
    ∃ (t'' : Finset I) (K'' : Finset (C × ℕ)), t ⊆ t'' ∧ K ⊆ K'' ∧ (∀ ξ ∈ t'', F.Active ξ) ∧
      x ∉ K'' ∧ ∀ ξ ∈ F.bad t'' K'' x, ξ < (F.bad t K x).max' hne := by
  classical
  have hmem := Finset.max'_mem _ hne
  have hle : ∀ ξ ∈ F.bad t K x, ξ ≤ (F.bad t K x).max' hne := fun ξ hξ ↦ Finset.le_max' _ ξ hξ
  generalize (F.bad t K x).max' hne = η₀ at hmem hle ⊢
  have hη₀t : η₀ ∈ t := (F.mem_bad.1 hmem).1
  obtain ⟨hopen, hxT⟩ := F.isOpen_target_below (ht η₀ hη₀t) x
  obtain ⟨tb, Kb, htb, hKb, hsub⟩ := F.exists_nbhd_subset_below hopen hxT
  refine ⟨t ∪ tb, K ∪ Kb, Finset.subset_union_left, Finset.subset_union_left, ?_, ?_, ?_⟩
  · intro ξ hξ
    rcases Finset.mem_union.1 hξ with h | h
    · exact ht ξ h
    · exact (htb ξ h).1
  · intro h
    rcases Finset.mem_union.1 h with h | h
    · exact hK h
    · exact hKb h
  · intro ξ hξ
    obtain ⟨hξt, hξn⟩ := F.mem_bad.1 hξ
    rcases lt_trichotomy ξ η₀ with h | rfl | h
    · exact h
    · exfalso
      apply hξn
      refine Subset.trans (F.nbhd_anti ?_ Finset.subset_union_right x) hsub
      intro ζ hζ
      exact Finset.mem_filter.2 ⟨Finset.mem_union_right _ hζ, (htb ζ hζ).2⟩
    · exfalso
      have hξt' : ξ ∈ t := by
        rcases Finset.mem_union.1 hξt with h' | h'
        · exact h'
        · exact absurd (htb ξ h').2 (lt_asymm h)
      have hgood : F.nbhd (t.filter (· < ξ)) K x ⊆ F.target ξ x := by
        by_contra hc
        exact absurd (hle ξ (F.mem_bad.2 ⟨hξt', hc⟩)) (not_le.2 h)
      apply hξn
      refine Subset.trans (F.nbhd_anti ?_ Finset.subset_union_left x) hgood
      exact Finset.filter_subset_filter _ Finset.subset_union_left

/-- **Completion.** Every basic neighbourhood built from served stages can be shrunk, by adding
served stages and excluded points, to a complete basic neighbourhood. -/
theorem exists_complete {t : Finset I} {K : Finset (C × ℕ)} {x : C × ℕ}
    (ht : ∀ ξ ∈ t, F.Active ξ) (hK : x ∉ K) :
    ∃ (t' : Finset I) (K' : Finset (C × ℕ)), t ⊆ t' ∧ K ⊆ K' ∧ (∀ ξ ∈ t', F.Active ξ) ∧
      x ∉ K' ∧ F.IsComplete t' K' x := by
  have key : ∀ η : I, ∀ (t : Finset I) (K : Finset (C × ℕ)), (∀ ξ ∈ t, F.Active ξ) → x ∉ K →
      (∀ ξ ∈ F.bad t K x, ξ ≤ η) → ∃ (t' : Finset I) (K' : Finset (C × ℕ)), t ⊆ t' ∧
        K ⊆ K' ∧ (∀ ξ ∈ t', F.Active ξ) ∧ x ∉ K' ∧ F.IsComplete t' K' x := by
    intro η
    induction η using WellFoundedLT.induction with
    | ind η IH =>
      intro t K ht hK hle
      by_cases hne : (F.bad t K x).Nonempty
      · obtain ⟨t'', K'', htt, hKK, ht'', hK'', hlt⟩ := F.exists_bad_lt ht hK hne
        by_cases hne'' : (F.bad t'' K'' x).Nonempty
        · have h₁ : (F.bad t'' K'' x).max' hne'' < η :=
            lt_of_lt_of_le (hlt _ (Finset.max'_mem _ _)) (hle _ (Finset.max'_mem _ _))
          obtain ⟨t', K', h₁', h₂', h₃', h₄', h₅'⟩ :=
            IH _ h₁ t'' K'' ht'' hK'' fun ξ hξ ↦ Finset.le_max' _ ξ hξ
          exact ⟨t', K', htt.trans h₁', hKK.trans h₂', h₃', h₄', h₅'⟩
        · exact ⟨t'', K'', htt, hKK, ht'', hK'',
            F.isComplete_iff.2 (Finset.not_nonempty_iff_eq_empty.1 hne'')⟩
      · exact ⟨t, K, Finset.Subset.refl _, Finset.Subset.refl _, ht, hK,
          F.isComplete_iff.2 (Finset.not_nonempty_iff_eq_empty.1 hne)⟩
  by_cases hne : (F.bad t K x).Nonempty
  · exact key ((F.bad t K x).max' hne) t K ht hK fun ξ hξ ↦ Finset.le_max' _ ξ hξ
  · exact ⟨t, K, Finset.Subset.refl _, Finset.Subset.refl _, ht, hK,
      F.isComplete_iff.2 (Finset.not_nonempty_iff_eq_empty.1 hne)⟩

end Frame

end TopologyByExample.ScreenableDowker

end
end
end _Consolidated_005

-- Source: TbeOp0381/Control.lean
section _Consolidated_006

/-!
# Control pairs

In Balogh's construction the preference of the column `β` at a stage is read off from a
*control pair* `(A_β, d_β)` attached to `β`: a set `A_β` of columns (countable in the
application) and a table `d_β` assigning preferences to *traces* of requests on `A_β`. The trace
of a binary cover keeps the parts of its two members inside the columns of `A`; the trace of a
family keeps its level, and the parts inside the columns of `A` of the members with index in `A`.

The key observation (`mem_piece_of_pref_eq`): if a point `y` lies in the target of `x` at a stage
and the preference of the column of `y` at that stage is the index of `x`, then `y` lies in the
piece of `x` (for family stages, provided `y` lies in the level).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample.ScreenableDowker

variable {C I : Type}

/-- A control pair: a set of columns and a table of preferences on traces. -/
structure Ctrl (C : Type) where
  /-- The set of columns on which traces are taken. -/
  A : Set C
  /-- The preference attached to a trace: a side for binary covers, a member for families. -/
  d : Request C → Option (Bool ⊕ C)

open Classical in
/-- The trace of a request on the columns of `A`. -/
def trace (A : Set C) : Request C → Request C
  | .pair S₀ S₁ => .pair (S₀ ∩ {x | x.1 ∈ A}) (S₁ ∩ {x | x.1 ∈ A})
  | .seq n S => .seq n fun ρ ↦ if ρ ∈ A then S ρ ∩ {x | x.1 ∈ A} else ∅

variable [LinearOrder C]

/-- The frame whose preferences are read off from the control pairs `ctrl β`. -/
def baloghFrame (req : I → Request C) (ctrl : C → Ctrl C) : Frame C I where
  req := req
  pref₁ ξ β := decide ((ctrl β).d (trace (ctrl β).A (req ξ)) = some (Sum.inl true))
  pref₂ ξ β :=
    match (ctrl β).d (trace (ctrl β).A (req ξ)) with
    | some (Sum.inr ρ) => some ρ
    | _ => none

namespace Frame

variable [WellFoundedLT C] (F : Frame C I)

open Classical in
/-- The index of `x` at stage `ξ`: its side at a binary stage, the index of its piece at a family
stage (`none` outside the level). -/
def index (ξ : I) (x : C × ℕ) : Option (Bool ⊕ C) :=
  match F.req ξ with
  | .pair S₀ S₁ => some (Sum.inl (decide (x ∈ F.pairPiece ξ S₀ S₁)))
  | .seq n S => (F.seqIndex ξ n S x).map Sum.inr

/-- The height of the request at stage `ξ`: the level of a family, and `0` for binary covers. -/
def height (ξ : I) : ℕ :=
  match F.req ξ with
  | .pair _ _ => 0
  | .seq n _ => n

end Frame

section balogh

variable [WellFoundedLT C] (req : I → Request C) (ctrl : C → Ctrl C)

/-- The preference of column `β` at stage `ξ` in the Balogh frame. -/
def pref (ξ : I) (β : C) : Option (Bool ⊕ C) := (ctrl β).d (trace (ctrl β).A (req ξ))

/-- **Observation.** If `y` lies in the target of `x` at a stage, `y` lies in the level if the
request is a family, and the preference of the column of `y` is the index of `x`, then `y` lies
in the piece of `x`. -/
theorem mem_piece_of_pref_eq {ξ : I} {x y : C × ℕ}
    (hy : y ∈ (baloghFrame req ctrl).target ξ x)
    (hlev : ∀ n S, req ξ = .seq n S → y.2 < n)
    (hp : pref req ctrl ξ y.1 = (baloghFrame req ctrl).index ξ x) :
    y ∈ (baloghFrame req ctrl).piece ξ x := by
  classical
  set F := baloghFrame req ctrl
  have hreq : F.req = req := rfl
  unfold Frame.target at hy
  unfold Frame.index at hp
  unfold Frame.piece
  split
  · rename_i S₀ S₁ heq
    rw [heq] at hy hp
    simp only at hy hp
    by_cases hx : x ∈ F.pairPiece ξ S₀ S₁
    · simp only [hx, ite_true] at hy ⊢
      simp only [hx, decide_true] at hp
      left
      refine ⟨?_, hy⟩
      change decide (pref req ctrl ξ y.1 = some (Sum.inl true)) = true
      simp only [hp, decide_true]
    · simp only [hx, ite_false] at hy ⊢
      simp only [hx, decide_false] at hp
      rintro (⟨h1, -⟩ | h2)
      · change decide (pref req ctrl ξ y.1 = some (Sum.inl true)) = true at h1
        simp only [hp, Option.some.injEq, Sum.inl.injEq, Bool.false_eq_true, decide_false] at h1
      · exact h2 hy
  · rename_i n S heq
    rw [heq] at hy hp
    simp only at hy hp
    have hn := hlev n S (hreq ▸ heq)
    split
    · rename_i ρ hρ
      rw [hρ] at hy hp
      simp only [Option.map_some] at hp
      have hpref : F.pref₂ ξ y.1 = some ρ := by
        change (match (ctrl y.1).d (trace (ctrl y.1).A (req ξ)) with
          | some (Sum.inr ρ) => some ρ
          | _ => none) = some ρ
        change pref req ctrl ξ y.1 = _ at hp
        unfold pref at hp
        rw [hp]
      change F.seqIndex ξ n S y = some ρ
      unfold Frame.seqIndex
      split_ifs with h₁ h₂
      · have := hpref.symm.trans h₂.choose_spec.1
        exact congrArg some (Option.some_injective _ this).symm
      · exact absurd ⟨ρ, hpref, hy⟩ h₂
      · exact absurd ⟨hn, ρ, hy⟩ h₁
    · exact mem_univ y

end balogh

end TopologyByExample.ScreenableDowker

end
end
end _Consolidated_006

-- Source: TbeOp0381/Setting.lean
section _Consolidated_007

/-!
# The hypotheses of Balogh's construction

`Setting req ctrl` collects what the proof that Balogh's space is not countably metacompact uses
about the listing `req` of requests along the stages and the listing `ctrl` of control pairs along
the columns: the frame is good (so the space is normal and screenable), countable sets of columns
are bounded, every control pair has a countable set of columns, and every control pair with a
countable set of columns and a countable table supported on traces occurs arbitrarily late.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.ScreenableDowker

variable {C I : Type} [LinearOrder C] [WellFoundedLT C] [LinearOrder I] [WellFoundedLT I]

/-- The hypotheses on the listings of requests and control pairs used in Balogh's argument. -/
structure Setting (req : I → Request C) (ctrl : C → Ctrl C) : Prop where
  /-- The frame is good: the space is normal and screenable. -/
  good : (baloghFrame req ctrl).Good
  /-- Countable sets of columns are strictly bounded. -/
  bounded : ∀ s : Set C, s.Countable → ∃ β, ∀ γ ∈ s, γ < β
  /-- Every control pair has a countable set of columns. -/
  countable_A : ∀ β, (ctrl β).A.Countable
  /-- Every control pair with a countable set of columns and a countable table supported on
  traces occurs arbitrarily late. -/
  recurrent : ∀ c : Ctrl C, c.A.Countable → {r | c.d r ≠ none}.Countable →
    (∀ r, c.d r ≠ none → trace c.A r = r) → ∀ β₀, ∃ β, β₀ < β ∧ ctrl β = c

end TopologyByExample.ScreenableDowker

end
end _Consolidated_007

-- Source: TbeOp0381/Instance.lean
section _Consolidated_008

/-!
# An instance of the hypotheses of Balogh's construction

We take the columns to be the initial ordinal of the continuum `𝔠` and the stages to be the
initial ordinal of `2 ^ 𝔠`, and build listings `req` of requests and `ctrl` of control pairs
satisfying `Setting req ctrl`.

* There are at most `2 ^ 𝔠` requests, so they can be listed along the stages with each request
  occurring arbitrarily late; König's theorem gives `𝔠 < cof (2 ^ 𝔠)`, which bounds every family
  of `𝔠` finite sets of stages.
* A request equal to its trace on a countable set of columns is coded by a sequence of columns
  and data indexed by natural numbers, so there are at most `𝔠` of them; hence there are at most
  `𝔠` control pairs with a countable set of columns and a countable table supported on traces,
  and they can be listed along the columns with each occurring arbitrarily late. König's theorem
  gives `ℵ₀ < cof 𝔠`, so countable sets of columns are bounded.

## Main results

* `TopologyByExample.ScreenableDowker.mk_col`: there are `𝔠` columns.
* `TopologyByExample.ScreenableDowker.exists_setting`: the hypotheses can be met.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Cardinal Set
open TopologyByExample.KappaDowker (exists_toType_above_of_lt_cof mk_Iio_ord_toType_lt)

namespace TopologyByExample.ScreenableDowker

/-- The columns: the initial ordinal of the continuum. -/
abbrev Col : Type := (Cardinal.continuum.{0}).ord.ToType

/-- The stages: the initial ordinal of `2 ^ 𝔠`. -/
abbrev Stage : Type := ((2 : Cardinal.{0}) ^ Cardinal.continuum.{0}).ord.ToType

/-- There are continuum many columns. -/
theorem mk_col : #Col = 𝔠 := Cardinal.mk_ord_toType _

/-- There are `2 ^ 𝔠` stages. -/
theorem mk_stage : #Stage = 2 ^ 𝔠 := Cardinal.mk_ord_toType _

/-- König: the continuum has uncountable cofinality. -/
theorem aleph0_lt_cof_col : ℵ₀ < (Cardinal.ord 𝔠).cof := by
  have h := Cardinal.lt_cof_ord_power (le_refl ℵ₀) one_lt_two
  rwa [two_power_aleph0] at h

/-- König: the cofinality of `2 ^ 𝔠` exceeds `𝔠`. -/
theorem continuum_lt_cof_stage : 𝔠 < ((2 : Cardinal.{0}) ^ 𝔠).ord.cof :=
  Cardinal.lt_cof_ord_power aleph0_le_continuum one_lt_two

/-- `2 ^ 𝔠` is infinite. -/
theorem aleph0_le_two_power_continuum : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
  aleph0_le_continuum.trans (cantor _).le

/-- The cofinality of `2 ^ 𝔠` is uncountable. -/
theorem aleph0_lt_cof_stage : ℵ₀ < ((2 : Cardinal.{0}) ^ 𝔠).ord.cof :=
  aleph0_le_continuum.trans_lt continuum_lt_cof_stage

/-- A recurrent enumeration along the initial ordinal of `κ`. -/
theorem exists_recurrent_ord_toType {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hcof : ℵ₀ < κ.ord.cof)
    (R : Type) [Nonempty R] (hR : #R ≤ κ) :
    ∃ r : κ.ord.ToType → R, ∀ a : κ.ord.ToType, ∀ b : R, ∃ c, a < c ∧ r c = b := by
  classical
  have hcard : #(κ.ord.ToType × R) = #κ.ord.ToType := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_ord_toType]
    exact Cardinal.mul_eq_left hκ hR (Cardinal.mk_ne_zero R)
  let e : κ.ord.ToType × R ≃ κ.ord.ToType := Classical.choice (Cardinal.eq.1 hcard)
  refine ⟨fun c ↦ (e.symm c).2, ?_⟩
  intro a b
  by_contra! h
  obtain ⟨d, hd⟩ := exists_toType_above_of_lt_cof (ι := Unit)
    ((Cardinal.mk_le_aleph0 (α := Unit)).trans_lt hcof) fun _ ↦ a
  have hlt (i : κ.ord.ToType) : e (i, b) < d := by
    by_contra hle
    exact h (e (i, b)) ((hd ()).trans_le (not_lt.1 hle)) (by simp only [Equiv.symm_apply_apply])
  let g : κ.ord.ToType → Iio d := fun i ↦ ⟨e (i, b), hlt i⟩
  have hg : Function.Injective g := by
    intro i j hij
    exact (Prod.mk.inj (e.injective (congrArg Subtype.val hij))).1
  have hc := Cardinal.mk_le_of_injective hg
  rw [Cardinal.mk_ord_toType] at hc
  exact (mk_Iio_ord_toType_lt κ d).not_ge hc

/-- There are at most `2 ^ 𝔠` requests on the columns. -/
theorem mk_request_le : #(Request Col) ≤ 2 ^ 𝔠 := by
  let f : (Set (Col × ℕ) × Set (Col × ℕ)) ⊕ (ℕ × (Col → Set (Col × ℕ))) → Request Col
    | .inl p => .pair p.1 p.2
    | .inr p => .seq p.1 p.2
  have hf : Function.Surjective f := by
    rintro (⟨S₀, S₁⟩ | ⟨n, S⟩)
    · exact ⟨.inl (S₀, S₁), rfl⟩
    · exact ⟨.inr (n, S), rfl⟩
  refine (Cardinal.mk_le_of_surjective hf).trans ?_
  have hset : #(Set (Col × ℕ)) = 2 ^ 𝔠 := by
    rw [mk_set, mk_prod, lift_id, lift_id, mk_col, mk_nat, continuum_mul_aleph0]
  have hfun : #(Col → Set (Col × ℕ)) = 2 ^ 𝔠 := by
    rw [← power_def, hset, mk_col, ← power_mul, mul_eq_self aleph0_le_continuum]
  have h2 := aleph0_le_two_power_continuum
  rw [mk_sum, mk_prod, mk_prod, lift_id, lift_id, lift_id, lift_id, lift_id, hset, hfun, mk_nat,
    mul_eq_self h2, mul_eq_right h2 h2 aleph0_ne_zero, add_eq_self h2]

/-- There is a column. -/
instance : Nonempty Col := Cardinal.mk_ne_zero_iff.1 (by rw [mk_col]; exact continuum_ne_zero)

/-- The control pairs used in the construction: a countable set of columns and a countable ctrlTable
supported on traces. -/
def GoodCtrl (c : Ctrl Col) : Prop :=
  c.A.Countable ∧ {r | c.d r ≠ none}.Countable ∧ ∀ r, c.d r ≠ none → trace c.A r = r

/-- The requests that are their own trace on some countable set of columns. -/
def TraceFixed : Set (Request Col) := {r | ∃ A : Set Col, A.Countable ∧ trace A r = r}

/-- Codes for the requests in `TraceFixed`: a listing of columns and data indexed by natural
numbers. -/
abbrev TraceCode : Type := (ℕ → Col) × ((Set (ℕ × ℕ) × Set (ℕ × ℕ)) ⊕ (ℕ × (ℕ → Set (ℕ × ℕ))))

/-- The request coded by a code. -/
def decodeTrace : TraceCode → Request Col
  | (e, .inl P) => .pair (Prod.map e id '' P.1) (Prod.map e id '' P.2)
  | (e, .inr Q) => .seq Q.1 fun ρ ↦ ⋃ i, if e i = ρ then Prod.map e id '' Q.2 i else ∅

/-- Every request fixed by the trace on a countable set has a code. -/
theorem traceFixed_subset_range : TraceFixed ⊆ range decodeTrace := by
  rintro r ⟨A, hA, h⟩
  obtain ⟨e, he⟩ := Set.countable_iff_exists_subset_range.1 hA
  have hsub {S : Set (Col × ℕ)} (hS : ∀ x ∈ S, x.1 ∈ A) : S ⊆ range (Prod.map e id) := by
    intro x hx
    obtain ⟨i, hi⟩ := he (hS x hx)
    exact ⟨(i, x.2), by simp only [Prod.map_apply, hi, id_eq, Prod.mk.eta]⟩
  cases r with
  | pair S₀ S₁ =>
    simp only [trace, Request.pair.injEq] at h
    refine ⟨(e, .inl (Prod.map e id ⁻¹' S₀, Prod.map e id ⁻¹' S₁)), ?_⟩
    simp only [decodeTrace, Request.pair.injEq]
    constructor
    · refine image_preimage_eq_of_subset (hsub fun x hx ↦ ?_)
      rw [← h.1] at hx
      exact hx.2
    · refine image_preimage_eq_of_subset (hsub fun x hx ↦ ?_)
      rw [← h.2] at hx
      exact hx.2
  | seq n S =>
    simp only [trace, Request.seq.injEq, true_and] at h
    refine ⟨(e, .inr (n, fun i ↦ Prod.map e id ⁻¹' S (e i))), ?_⟩
    simp only [decodeTrace, Request.seq.injEq, true_and]
    have hSA (ρ : Col) : ∀ y ∈ S ρ, y.1 ∈ A ∧ ρ ∈ A := by
      intro y hy
      rw [← congrFun h ρ] at hy
      split_ifs at hy with hρ
      · exact ⟨hy.2, hρ⟩
      · exact absurd hy (notMem_empty y)
    funext ρ
    ext x
    simp only [mem_iUnion]
    constructor
    · rintro ⟨i, hi⟩
      split_ifs at hi with hρ
      · subst hρ
        exact image_preimage_subset _ _ hi
      · exact absurd hi (notMem_empty x)
    · intro hx
      obtain ⟨i, rfl⟩ := he (hSA ρ x hx).2
      refine ⟨i, ?_⟩
      simp only [↓reduceIte]
      rwa [image_preimage_eq_of_subset (hsub fun y hy ↦ (hSA _ y hy).1)]

/-- There are at most continuum many codes. -/
theorem mk_traceCode_le : #TraceCode ≤ 𝔠 := by
  have hfun : #(ℕ → Col) = 𝔠 := by rw [← power_def, mk_col, mk_nat, continuum_power_aleph0]
  have hset : #(Set (ℕ × ℕ)) = 𝔠 := by
    rw [mk_set, mk_prod, lift_id, mk_nat, aleph0_mul_aleph0, two_power_aleph0]
  have hfs : #(ℕ → Set (ℕ × ℕ)) = 𝔠 := by
    rw [← power_def, hset, mk_nat, continuum_power_aleph0]
  rw [mk_prod, mk_sum, mk_prod, mk_prod]
  simp only [lift_id, hfun, hset, hfs, mk_nat, continuum_mul_self, aleph0_mul_continuum,
    continuum_add_self, le_refl]

/-- There are at most continuum many requests fixed by a countable trace. -/
theorem mk_traceFixed_le : #TraceFixed ≤ 𝔠 :=
  (mk_le_mk_of_subset traceFixed_subset_range).trans (mk_range_le.trans mk_traceCode_le)

/-- There are at most continuum many pairs of a fixed request and a preference. -/
theorem mk_traceFixed_prod_le : #(TraceFixed × (Bool ⊕ Col)) ≤ 𝔠 := by
  simp only [mk_prod, mk_sum, lift_id, mk_bool, mk_col]
  calc #TraceFixed * (2 + 𝔠) ≤ 𝔠 * (𝔠 + 𝔠) := by
        gcongr
        · exact mk_traceFixed_le
        · exact (nat_lt_continuum 2).le
    _ = 𝔠 := by rw [continuum_add_self, continuum_mul_self]

/-- The ctrlTable of a control pair, as a set of pairs (fixed request, preference). -/
def ctrlTable (c : Ctrl Col) : Set (TraceFixed × (Bool ⊕ Col)) := {p | c.d p.1.val = some p.2}

/-- The table of a good control pair is countable. -/
theorem mk_ctrlTable_le {c : Ctrl Col} (hc : GoodCtrl c) : #(ctrlTable c) ≤ ℵ₀ := by
  refine le_trans ?_ (le_aleph0_iff_set_countable.2 hc.2.1)
  refine Cardinal.mk_le_of_injective (f := fun p : ctrlTable c ↦
    (⟨p.val.1.val, by simp [show c.d p.val.1.val = some p.val.2 from p.property]⟩ :
      {r | c.d r ≠ none})) ?_
  rintro ⟨⟨r, v⟩, hp⟩ ⟨⟨r', v'⟩, hp'⟩ h
  simp only [Subtype.mk.injEq] at h
  have h' : r = r' := Subtype.ext h
  subst h'
  have : v = v' := Option.some_injective _ ((hp : c.d r.val = some v).symm.trans hp')
  subst this
  rfl

/-- The table of a good control pair determines its preferences. -/
theorem mem_ctrlTable_iff {c : Ctrl Col} (hc : GoodCtrl c) (r : Request Col) (v : Bool ⊕ Col) :
    c.d r = some v ↔
      ∃ hr : r ∈ TraceFixed, ((⟨r, hr⟩, v) : TraceFixed × (Bool ⊕ Col)) ∈ ctrlTable c := by
  constructor
  · intro h
    exact ⟨⟨c.A, hc.1, hc.2.2 r (by simp only [h, ne_eq, reduceCtorEq, not_false_eq_true])⟩, h⟩
  · rintro ⟨_, h⟩
    exact h

/-- There are at most continuum many good control pairs. -/
theorem mk_goodCtrl_le : #{c : Ctrl Col // GoodCtrl c} ≤ 𝔠 := by
  let f : {c : Ctrl Col // GoodCtrl c} →
      {A : Set Col // #A ≤ ℵ₀} × {s : Set (TraceFixed × (Bool ⊕ Col)) // #s ≤ ℵ₀} :=
    fun c ↦ (⟨c.val.A, le_aleph0_iff_set_countable.2 c.property.1⟩,
      ⟨ctrlTable c.val, mk_ctrlTable_le c.property⟩)
  have hf : Function.Injective f := by
    rintro ⟨⟨A, d⟩, hc⟩ ⟨⟨A', d'⟩, hc'⟩ h
    simp only [f, Prod.mk.injEq, Subtype.mk.injEq] at h
    obtain ⟨rfl, ht⟩ := h
    have hd : d = d' := by
      funext r
      refine Option.ext fun v ↦ ?_
      rw [mem_ctrlTable_iff (c := ⟨A, d⟩) hc, mem_ctrlTable_iff (c := ⟨A, d'⟩) hc', ht]
    subst hd
    rfl
  refine (Cardinal.mk_le_of_injective hf).trans ?_
  rw [mk_prod, lift_id, lift_id]
  calc #{A : Set Col // #A ≤ ℵ₀} * #{s : Set (TraceFixed × (Bool ⊕ Col)) // #s ≤ ℵ₀}
      ≤ 𝔠 ^ ℵ₀ * 𝔠 ^ ℵ₀ := by
        gcongr
        · refine (mk_bounded_set_le _ _).trans (power_le_power_right ?_)
          rw [mk_col]
          exact max_le le_rfl aleph0_le_continuum
        · refine (mk_bounded_set_le _ _).trans (power_le_power_right ?_)
          exact max_le mk_traceFixed_prod_le aleph0_le_continuum
    _ = 𝔠 := by rw [continuum_power_aleph0, continuum_mul_self]

/-- **Existence of the setting.** There are listings of requests along the stages and of control
pairs along the columns satisfying the hypotheses of Balogh's argument. -/
theorem exists_setting :
    ∃ (req : Stage → Request Col) (ctrl : Col → Ctrl Col), Setting req ctrl := by
  classical
  have : Nonempty (Request Col) := ⟨.pair ∅ ∅⟩
  obtain ⟨req, hreq⟩ := exists_recurrent_ord_toType aleph0_le_two_power_continuum
    aleph0_lt_cof_stage (Request Col) mk_request_le
  have : Nonempty {c : Ctrl Col // GoodCtrl c} :=
    ⟨⟨⟨∅, fun _ ↦ none⟩, countable_empty, by simp, by simp⟩⟩
  obtain ⟨ctrl₀, hctrl⟩ := exists_recurrent_ord_toType aleph0_le_continuum aleph0_lt_cof_col
    {c : Ctrl Col // GoodCtrl c} mk_goodCtrl_le
  have hcol2 : #(Col × (Col × ℕ)) = 𝔠 := by
    simp only [mk_prod, lift_id, mk_col, mk_nat, continuum_mul_aleph0, continuum_mul_self]
  refine ⟨req, fun β ↦ (ctrl₀ β).val, ⟨⟨fun g ↦ ?_, fun r ξ ↦ ?_, fun n ↦ ?_⟩, fun s hs ↦ ?_,
    fun β ↦ (ctrl₀ β).property.1, fun c hA hd ht β₀ ↦ ?_⟩⟩
  · have hU : #(⋃ y, (g y : Set Stage)) < ((2 : Cardinal.{0}) ^ 𝔠).ord.cof := by
      refine (mk_iUnion_le _).trans_lt (lt_of_le_of_lt ?_ continuum_lt_cof_stage)
      rw [hcol2]
      calc 𝔠 * ⨆ y, #(g y : Set Stage) ≤ 𝔠 * ℵ₀ := by
            gcongr
            exact ciSup_le' fun y ↦
              le_aleph0_iff_set_countable.2 (Finset.finite_toSet _).countable
        _ = 𝔠 := continuum_mul_aleph0
    obtain ⟨ξ, hξ⟩ := exists_toType_above_of_lt_cof hU Subtype.val
    exact ⟨ξ, fun y η hη ↦ hξ ⟨η, mem_iUnion.2 ⟨y, hη⟩⟩⟩
  · obtain ⟨η, h₁, h₂⟩ := hreq ξ r
    exact ⟨η, h₁.le, h₂⟩
  · have h : #Col = #(Col × ℕ) := by
      simp only [mk_prod, lift_id, mk_col, mk_nat, continuum_mul_aleph0]
    let e : Col ≃ Col × ℕ := (Cardinal.eq.1 h).some
    exact ⟨e, fun x _ ↦ ⟨e.symm x, e.apply_symm_apply x⟩⟩
  · obtain ⟨β, hβ⟩ := exists_toType_above_of_lt_cof (ι := s)
      ((le_aleph0_iff_set_countable.2 hs).trans_lt aleph0_lt_cof_col) Subtype.val
    exact ⟨β, fun γ hγ ↦ hβ ⟨γ, hγ⟩⟩
  · obtain ⟨β, h₁, h₂⟩ := hctrl β₀ ⟨c, hA, hd, ht⟩
    exact ⟨β, h₁, congrArg Subtype.val h₂⟩

end TopologyByExample.ScreenableDowker

end
end
end _Consolidated_008

-- Source: TbeOp0381/Spec.lean
section _Consolidated_009

/-!
# The data of Balogh's reflection argument

Fix open sets `G k ⊇ (W k)ᶜ` in the space of a Balogh frame. The proof that their intersection is
nonempty goes through two layers of data, recorded here as structures.

* `ChoiceData`: the stages `ξs k` serving the binary covers `(W k, G k)`, the stages `θ β` serving
  the covers `({(β, 0)}ᶜ, univ)`, and for every point `x` a complete basic neighbourhood
  `nbhd (t x) (K x) x` containing all the `ξs j` with `j ≤ x.2` and `θ x.1`, monotone in the
  level, absorbing every binary stage used at the columns of the control pair of `x.1` when
  these columns lie below `x.1`, from a level depending only on that set of columns, and using
  family stages only above the level of `x`.
* `Models`: countable sets of stages `MI ⊆ NI` and a countable set `A` of columns (playing the
  roles of countable elementary submodels `M ∈ N` and of `N ∩ 𝔠`) closed under the choice
  data, on which traces separate served stages, and along which every sequence of columns above
  `A` can be reflected into `A`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.ScreenableDowker

variable {C I : Type} [LinearOrder C] [WellFoundedLT C] [LinearOrder I] [WellFoundedLT I]

/-- The stage `ξ` carries a binary cover. -/
def Frame.IsPair (F : Frame C I) (ξ : I) : Prop := ∃ S₀ S₁, F.req ξ = .pair S₀ S₁

/-- The choice of the stages `ξs`, `θ` and of complete neighbourhoods `nbhd (t x) (K x) x`. -/
structure ChoiceData (req : I → Request C) (ctrl : C → Ctrl C) (G : ℕ → Set (C × ℕ)) where
  /-- The stage serving the binary cover `(W k, G k)`. -/
  ξs : ℕ → I
  active_ξs : ∀ k, (baloghFrame req ctrl).Active (ξs k)
  req_ξs : ∀ k, req (ξs k) = .pair (W k) (G k)
  /-- The stage serving the binary cover `({(β, 0)}ᶜ, univ)`. -/
  θ : C → I
  active_θ : ∀ β, (baloghFrame req ctrl).Active (θ β)
  req_θ : ∀ β, req (θ β) = .pair {(β, 0)}ᶜ univ
  /-- The stages of the chosen neighbourhood of `x`. -/
  t : C × ℕ → Finset I
  /-- The excluded points of the chosen neighbourhood of `x`. -/
  K : C × ℕ → Finset (C × ℕ)
  active_t : ∀ x, ∀ ξ ∈ t x, (baloghFrame req ctrl).Active ξ
  not_mem_K : ∀ x, x ∉ K x
  ξs_mem : ∀ x, ∀ j ≤ x.2, ξs j ∈ t x
  uniform_mem : ∀ (A : Set C) (ξ : I), (∃ γ ∈ A, ∃ k', ξ ∈ t (γ, k')) →
    (baloghFrame req ctrl).IsPair ξ → ∃ k₀, ∀ β, (ctrl β).A = A → (∀ γ ∈ A, γ < β) →
      ∀ k, k₀ ≤ k → ξ ∈ t (β, k)
  mono : ∀ β j k, j ≤ k → ∀ ξ ∈ t (β, j), (baloghFrame req ctrl).IsPair ξ → ξ ∈ t (β, k)
  complete : ∀ x, (baloghFrame req ctrl).IsComplete (t x) (K x) x
  θ_mem : ∀ x, θ x.1 ∈ t x
  height_lt : ∀ x, ∀ ξ ∈ t x, ∀ n S, req ξ = .seq n S → x.2 < n

variable {req : I → Request C} {ctrl : C → Ctrl C} {G : ℕ → Set (C × ℕ)}

/-- Countable closure sets replacing countable elementary submodels `M ∈ N`, with the reflection
property (Balogh's Lemma 4.2) and the separation of served stages by traces (Proposition 4.3). -/
structure Models (D : ChoiceData req ctrl G) where
  /-- The stages of the small model `M`. -/
  MI : Set I
  /-- The stages of the large model `N`. -/
  NI : Set I
  /-- The columns of the large model `N`. -/
  A : Set C
  countable_A : A.Countable
  countable_MI : MI.Countable
  nonempty_A : A.Nonempty
  ξs_mem : ∀ k, D.ξs k ∈ MI
  MI_sub : MI ⊆ NI
  t_sub : ∀ α ∈ A, ∀ k, (D.t (α, k) : Set I) ⊆ NI
  K_col : ∀ α ∈ A, ∀ k, ∀ y ∈ D.K (α, k), y.1 ∈ A
  trace_inj : ∀ ξ ∈ NI, ∀ η ∈ NI, (baloghFrame req ctrl).Active ξ →
    (baloghFrame req ctrl).Active η → trace A (req ξ) = trace A (req η) → ξ = η
  reflect : ∀ β : ℕ → C, (∀ n, ∀ γ ∈ A, γ < β n) → ∃ (α : ℕ → C) (k : ℕ → ℕ),
    (∀ n, α n ∈ A) ∧ StrictMono k ∧
    (∀ n ξ, ξ ∈ MI → (baloghFrame req ctrl).IsPair ξ →
      (ξ ∈ D.t (β n, k n) ↔ ξ ∈ D.t (α n, k n))) ∧
    (∀ n ξ, ξ ∈ MI → (baloghFrame req ctrl).IsPair ξ → ξ ∈ D.t (β n, k n) →
      ((baloghFrame req ctrl).side ξ (α n, k n) ↔ (baloghFrame req ctrl).side ξ (β n, k n))) ∧
    (∀ m n, m ≠ n → ∀ ξ, (baloghFrame req ctrl).IsPair ξ → ξ ∈ D.t (α m, k m) →
      ξ ∈ D.t (α n, k n) → ξ ∈ MI) ∧
    (∀ m n, m < n → ∀ ξ ∈ D.t (α m, k m), (baloghFrame req ctrl).height ξ < k n)

end TopologyByExample.ScreenableDowker

end
end _Consolidated_009

-- Source: TbeOp0381/Choice.lean
section _Consolidated_010

/-!
# Constructing the choice data of Balogh's argument

Given open sets `G k ⊇ (W k)ᶜ` in the space of a Balogh frame, we construct the data recorded in
`ChoiceData`. The stages `ξs k` and `θ β` are served stages of the binary covers `(W k, G k)` and
`({(β, 0)}ᶜ, univ)`. The neighbourhoods `nbhd (t x) (K x) x` are built by well-founded recursion
on the column and, inside a column, by recursion on the level: at level `k` of column `β` one
completes a basic neighbourhood containing the binary stages of the previous level, the stages
`ξs j` with `j ≤ k`, the stage `θ β`, and the first `k` binary stages used at the columns of the
control pair of `β` (when these columns lie below `β`), and then discards the family stages of
height at most `k`, whose pieces at `(β, k)` are the whole space.

## Main results

* `TopologyByExample.ScreenableDowker.exists_choiceData`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Topology

namespace TopologyByExample.ScreenableDowker

variable {C I : Type} [LinearOrder C] [WellFoundedLT C] [LinearOrder I] [WellFoundedLT I]

namespace Frame

variable (F : Frame C I)

omit [LinearOrder I] [WellFoundedLT I] in
/-- At a family stage of height at most the level of `x`, the piece of `x` is the whole
space. -/
theorem piece_eq_univ_of_height_le {ξ : I} {n : ℕ} {S : C → Set (C × ℕ)}
    (h : F.req ξ = .seq n S) {x : C × ℕ} (hx : n ≤ x.2) : F.piece ξ x = univ := by
  have hn : F.seqIndex ξ n S x = none := by
    simp only [seqIndex, not_lt.2 hx, false_and, ↓reduceDIte]
  unfold piece
  rw [h]
  simp only [hn]

omit [WellFoundedLT I] in
/-- Removing from a complete basic neighbourhood stages whose pieces are the whole space keeps it
complete. -/
theorem isComplete_of_subset {t t' : Finset I} (hsub : t ⊆ t') {K : Finset (C × ℕ)}
    {x : C × ℕ} (huniv : ∀ η ∈ t', η ∉ t → F.piece η x = univ) (h : F.IsComplete t' K x) :
    F.IsComplete t K x := by
  intro ξ hξ
  refine Subset.trans ?_ (h ξ (hsub hξ))
  rintro y ⟨hy, hW⟩
  refine ⟨mem_iInter₂.2 fun η hη ↦ ?_, hW⟩
  rw [Finset.mem_filter] at hη
  by_cases hηt : η ∈ t
  · exact mem_iInter₂.1 hy η (Finset.mem_filter.2 ⟨hηt, hη.2⟩)
  · rw [huniv η hη.1 hηt]
    exact mem_univ y

/-- A valid binary cover by open sets is served at some stage of a good frame. -/
theorem exists_active_pair (hF : F.Good) {S₀ S₁ : Set (C × ℕ)} (hv : S₀ ∪ S₁ = univ)
    (h₀ : IsOpen[F.topology] S₀) (h₁ : IsOpen[F.topology] S₁) :
    ∃ η, F.Active η ∧ F.req η = .pair S₀ S₁ := by
  obtain ⟨ξ₁, h₁'⟩ := F.exists_stage hF.bound h₀
  obtain ⟨ξ₂, h₂'⟩ := F.exists_stage hF.bound h₁
  exact F.exists_active hF.recurrent (r := .pair S₀ S₁) hv (ξ₀ := max ξ₁ ξ₂) (by
    rintro U (rfl | rfl)
    · exact F.isOpen_below_mono (le_max_left _ _) h₁'
    · exact F.isOpen_below_mono (le_max_right _ _) h₂')

end Frame

section enum

omit [LinearOrder I] [WellFoundedLT I]

open Classical in
/-- An enumeration of a set of stages, exhaustive when the set is countable. -/
def enumStages (s : Set I) : ℕ → Option I :=
  if h : s.Countable ∧ s.Nonempty then fun j ↦ some ((h.1.exists_eq_range h.2).choose j)
  else fun _ ↦ none

theorem mem_of_enumStages {s : Set I} {j : ℕ} {ξ : I} (h : enumStages s j = some ξ) : ξ ∈ s := by
  unfold enumStages at h
  split_ifs at h with hs
  · cases h
    have key : ∀ f : ℕ → I, s = range f → f j ∈ s := fun f hf ↦ hf ▸ mem_range_self j
    exact key _ (hs.1.exists_eq_range hs.2).choose_spec

theorem exists_enumStages {s : Set I} (hs : s.Countable) {ξ : I} (hξ : ξ ∈ s) :
    ∃ j, enumStages s j = some ξ := by
  have h : s.Countable ∧ s.Nonempty := ⟨hs, ξ, hξ⟩
  have hr := (h.1.exists_eq_range h.2).choose_spec
  rw [hr] at hξ
  obtain ⟨j, hj⟩ := hξ
  refine ⟨j, ?_⟩
  unfold enumStages
  split_ifs
  exact congrArg some hj

end enum

section construction

variable (req : I → Request C) (ctrl : C → Ctrl C)

/-- A family stage of height at most `k`. -/
def LowFam (k : ℕ) (ξ : I) : Prop := ∃ n S, req ξ = .seq n S ∧ n ≤ k

open Classical in
/-- A completion of the basic neighbourhood of `x` given by the served stages of `t₀`. -/
def completion (t₀ : Finset I) (x : C × ℕ) : Finset I × Finset (C × ℕ) :=
  let h := (baloghFrame req ctrl).exists_complete (t := t₀.filter (baloghFrame req ctrl).Active)
    (K := ∅) (x := x) (fun _ hξ ↦ (Finset.mem_filter.1 hξ).2) (Finset.notMem_empty x)
  (h.choose, h.choose_spec.choose)

theorem completion_spec (t₀ : Finset I) (x : C × ℕ) :
    (∀ ξ ∈ t₀, (baloghFrame req ctrl).Active ξ → ξ ∈ (completion req ctrl t₀ x).1) ∧
      (∀ ξ ∈ (completion req ctrl t₀ x).1, (baloghFrame req ctrl).Active ξ) ∧
      x ∉ (completion req ctrl t₀ x).2 ∧
      (baloghFrame req ctrl).IsComplete (completion req ctrl t₀ x).1
        (completion req ctrl t₀ x).2 x := by
  classical
  unfold completion
  obtain ⟨h₁, -, h₃, h₄, h₅⟩ := ((baloghFrame req ctrl).exists_complete
    (t := t₀.filter (baloghFrame req ctrl).Active) (K := ∅) (x := x)
    (fun _ hξ ↦ (Finset.mem_filter.1 hξ).2) (Finset.notMem_empty x)).choose_spec.choose_spec
  refine ⟨fun ξ hξ ha ↦ h₁ ?_, h₃, h₄, h₅⟩
  rw [Finset.mem_filter]
  exact ⟨hξ, ha⟩

variable (ξs : ℕ → I) (θ : C → I)

open Classical in
/-- The stages put into the neighbourhood of `(β, k)` before completion. -/
def seedStages (β : C) (T : Set I) (k : ℕ) (prev : Finset I) : Finset I :=
  prev.filter (baloghFrame req ctrl).IsPair ∪ (Finset.range (k + 1)).image ξs ∪ {θ β} ∪
    (Finset.range k).biUnion fun j ↦ (enumStages T j).toFinset

open Classical in
/-- One level of the construction in column `β`. -/
def levStep (β : C) (T : Set I) (k : ℕ) (prev : Finset I) : Finset I × Finset (C × ℕ) :=
  ((completion req ctrl (seedStages req ctrl ξs θ β T k prev) (β, k)).1.filter
    fun ξ ↦ ¬ LowFam req k ξ, (completion req ctrl (seedStages req ctrl ξs θ β T k prev) (β, k)).2)

/-- The levels of the construction in column `β`. -/
def lev (β : C) (T : Set I) : ℕ → Finset I × Finset (C × ℕ)
  | 0 => levStep req ctrl ξs θ β T 0 ∅
  | k + 1 => levStep req ctrl ξs θ β T (k + 1) (lev β T k).1

open Classical in
/-- The binary stages used at the columns of the control pair of `β`, given the construction at
the columns below `β` (empty unless all these columns lie below `β`). -/
def colStages (β : C) (H : ∀ γ, γ < β → ℕ → Finset I × Finset (C × ℕ)) : Set I :=
  if h : ∀ γ ∈ (ctrl β).A, γ < β then
    {ξ | ∃ γ, ∃ hγ : γ ∈ (ctrl β).A, ∃ k, ξ ∈ (H γ (h γ hγ) k).1 ∧
      (baloghFrame req ctrl).IsPair ξ ∧ (baloghFrame req ctrl).Active ξ}
  else ∅

/-- The construction, column by column. -/
def col : C → ℕ → Finset I × Finset (C × ℕ) :=
  wellFounded_lt.fix fun β IH ↦ lev req ctrl ξs θ β (colStages req ctrl β IH)

/-- The binary stages used at the columns of `A` in the construction. -/
def usedStages (A : Set C) : Set I :=
  {ξ | ∃ γ, ∃ _ : γ ∈ A, ∃ k, ξ ∈ (col req ctrl ξs θ γ k).1 ∧
    (baloghFrame req ctrl).IsPair ξ ∧ (baloghFrame req ctrl).Active ξ}

open Classical in
theorem col_eq (β : C) : col req ctrl ξs θ β = lev req ctrl ξs θ β
    (if ∀ γ ∈ (ctrl β).A, γ < β then usedStages req ctrl ξs θ (ctrl β).A else ∅) := by
  rw [col, WellFounded.fix_eq]
  unfold colStages
  split_ifs <;> rfl

variable {req ctrl ξs θ}

omit [WellFoundedLT C] [LinearOrder I] [WellFoundedLT I] in
theorem not_lowFam_of_isPair {k : ℕ} {ξ : I} (h : (baloghFrame req ctrl).IsPair ξ) :
    ¬ LowFam req k ξ := by
  obtain ⟨S₀, S₁, h⟩ := h
  rintro ⟨n, S, h', -⟩
  change req ξ = _ at h
  rw [h] at h'
  cases h'

section levStep

variable {β : C} {T : Set I} {k : ℕ} {prev : Finset I}

theorem levStep_active {ξ : I} (h : ξ ∈ (levStep req ctrl ξs θ β T k prev).1) :
    (baloghFrame req ctrl).Active ξ := by
  classical
  exact (completion_spec req ctrl _ _).2.1 ξ (Finset.mem_filter.1 h).1

theorem levStep_notMem : ((β, k) : C × ℕ) ∉ (levStep req ctrl ξs θ β T k prev).2 :=
  (completion_spec req ctrl _ _).2.2.1

theorem levStep_complete : (baloghFrame req ctrl).IsComplete (levStep req ctrl ξs θ β T k prev).1
    (levStep req ctrl ξs θ β T k prev).2 (β, k) := by
  classical
  refine (baloghFrame req ctrl).isComplete_of_subset (Finset.filter_subset _ _) ?_
    (completion_spec req ctrl _ _).2.2.2
  intro η hη hηn
  have hlow : LowFam req k η := by
    by_contra hc
    exact hηn (Finset.mem_filter.2 ⟨hη, hc⟩)
  obtain ⟨n, S, hS, hn⟩ := hlow
  exact (baloghFrame req ctrl).piece_eq_univ_of_height_le hS hn

theorem levStep_mem {ξ : I} (h : ξ ∈ seedStages req ctrl ξs θ β T k prev)
    (ha : (baloghFrame req ctrl).Active ξ) (hp : (baloghFrame req ctrl).IsPair ξ) :
    ξ ∈ (levStep req ctrl ξs θ β T k prev).1 := by
  classical
  exact Finset.mem_filter.2 ⟨(completion_spec req ctrl _ _).1 ξ h ha, not_lowFam_of_isPair hp⟩

theorem levStep_height {ξ : I} (h : ξ ∈ (levStep req ctrl ξs θ β T k prev).1) (n : ℕ)
    (S : C → Set (C × ℕ)) (hS : req ξ = .seq n S) : k < n := by
  classical
  have h' := (Finset.mem_filter.1 h).2
  by_contra hc
  exact h' ⟨n, S, hS, not_lt.1 hc⟩

omit [WellFoundedLT C] [WellFoundedLT I] in
theorem mem_seed_prev {ξ : I} (h : ξ ∈ prev) (hp : (baloghFrame req ctrl).IsPair ξ) :
    ξ ∈ seedStages req ctrl ξs θ β T k prev := by
  classical
  simp only [seedStages, Finset.mem_union]
  exact Or.inl (Or.inl (Or.inl (Finset.mem_filter.2 ⟨h, hp⟩)))

omit [WellFoundedLT C] [WellFoundedLT I] in
theorem mem_seed_ξs {j : ℕ} (hj : j ≤ k) : ξs j ∈ seedStages req ctrl ξs θ β T k prev := by
  classical
  simp only [seedStages, Finset.mem_union]
  exact Or.inl (Or.inl (Or.inr (Finset.mem_image.2 ⟨j, Finset.mem_range.2 (by omega), rfl⟩)))

omit [WellFoundedLT C] [WellFoundedLT I] in
theorem mem_seed_θ : θ β ∈ seedStages req ctrl ξs θ β T k prev := by
  classical
  simp only [seedStages, Finset.mem_union]
  exact Or.inl (Or.inr (Finset.mem_singleton_self _))

omit [WellFoundedLT C] [WellFoundedLT I] in
theorem mem_seed_enum {j : ℕ} (hj : j < k) {ξ : I} (h : enumStages T j = some ξ) :
    ξ ∈ seedStages req ctrl ξs θ β T k prev := by
  classical
  simp only [seedStages, Finset.mem_union]
  refine Or.inr (Finset.mem_biUnion.2 ⟨j, Finset.mem_range.2 hj, ?_⟩)
  rw [h]
  exact Option.mem_toFinset.2 rfl

end levStep

section lev

variable {β : C} {T : Set I}

theorem lev_eq (k : ℕ) :
    ∃ prev, lev req ctrl ξs θ β T k = levStep req ctrl ξs θ β T k prev := by
  cases k with
  | zero => exact ⟨∅, rfl⟩
  | succ k => exact ⟨_, rfl⟩

theorem lev_active {k : ℕ} {ξ : I} (h : ξ ∈ (lev req ctrl ξs θ β T k).1) :
    (baloghFrame req ctrl).Active ξ := by
  obtain ⟨prev, hp⟩ := lev_eq (req := req) (ctrl := ctrl) (ξs := ξs) (θ := θ) (β := β) (T := T) k
  rw [hp] at h
  exact levStep_active h

theorem lev_mono_succ (k : ℕ) {ξ : I} (h : ξ ∈ (lev req ctrl ξs θ β T k).1)
    (hp : (baloghFrame req ctrl).IsPair ξ) : ξ ∈ (lev req ctrl ξs θ β T (k + 1)).1 := by
  change ξ ∈ (levStep req ctrl ξs θ β T (k + 1) (lev req ctrl ξs θ β T k).1).1
  exact levStep_mem (mem_seed_prev h hp) (lev_active h) hp

theorem lev_mono {j k : ℕ} (hjk : j ≤ k) {ξ : I} (h : ξ ∈ (lev req ctrl ξs θ β T j).1)
    (hp : (baloghFrame req ctrl).IsPair ξ) : ξ ∈ (lev req ctrl ξs θ β T k).1 := by
  induction k, hjk using Nat.le_induction with
  | base => exact h
  | succ k _ ih => exact lev_mono_succ k ih hp

end lev

end construction

/-- **Choice data.** Given open sets `G k ⊇ (W k)ᶜ` in the space of a Balogh frame satisfying the
hypotheses `Setting`, the stages `ξs`, `θ` and complete neighbourhoods required by
`ChoiceData` exist. -/
theorem exists_choiceData {req : I → Request C} {ctrl : C → Ctrl C} (hS : Setting req ctrl)
    (G : ℕ → Set (C × ℕ)) (hGo : ∀ k, IsOpen[(baloghFrame req ctrl).topology] (G k))
    (hG : ∀ k, (W k)ᶜ ⊆ G k) : Nonempty (ChoiceData req ctrl G) := by
  classical
  have hξ : ∀ k, ∃ η, (baloghFrame req ctrl).Active η ∧ req η = .pair (W k) (G k) := by
    intro k
    refine (baloghFrame req ctrl).exists_active_pair hS.good ?_
      ((baloghFrame req ctrl).isOpen_W k) (hGo k)
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ (W k : Set (C × ℕ))
    · exact Or.inl hx
    · exact Or.inr (hG k hx)
  choose ξs hξa hξr using hξ
  have hθ : ∀ β : C, ∃ η, (baloghFrame req ctrl).Active η ∧
      req η = .pair ({(β, 0)}ᶜ : Set (C × ℕ)) univ := by
    intro β
    exact (baloghFrame req ctrl).exists_active_pair hS.good (union_univ _)
      ((baloghFrame req ctrl).isOpen_of_mem_base₀ (Or.inl ⟨_, rfl⟩))
      (@isOpen_univ _ (baloghFrame req ctrl).topology)
  choose θ hθa hθr using hθ
  -- the columns' seed sets
  set T : C → Set I := fun β ↦
    if ∀ γ ∈ (ctrl β).A, γ < β then usedStages req ctrl ξs θ (ctrl β).A else ∅ with hT
  have hcol : ∀ β, col req ctrl ξs θ β = lev req ctrl ξs θ β (T β) := fun β ↦ col_eq _ _ _ _ β
  -- the properties of a level
  have hlev : ∀ β k, ∃ prev, col req ctrl ξs θ β k = levStep req ctrl ξs θ β (T β) k prev := by
    intro β k
    rw [hcol]
    exact lev_eq k
  refine ⟨{
    ξs := ξs
    active_ξs := hξa
    req_ξs := hξr
    θ := θ
    active_θ := hθa
    req_θ := hθr
    t := fun x ↦ (col req ctrl ξs θ x.1 x.2).1
    K := fun x ↦ (col req ctrl ξs θ x.1 x.2).2
    active_t := ?_
    not_mem_K := ?_
    ξs_mem := ?_
    uniform_mem := ?_
    mono := ?_
    complete := ?_
    θ_mem := ?_
    height_lt := ?_ }⟩
  · rintro ⟨β, k⟩ ξ hξ
    obtain ⟨prev, hp⟩ := hlev β k
    simp only [hp] at hξ
    exact levStep_active hξ
  · rintro ⟨β, k⟩
    obtain ⟨prev, hp⟩ := hlev β k
    simp only [hp]
    exact levStep_notMem
  · rintro ⟨β, k⟩ j hj
    obtain ⟨prev, hp⟩ := hlev β k
    simp only [hp]
    exact levStep_mem (mem_seed_ξs hj) (hξa j) ⟨_, _, hξr j⟩
  · intro A ξ hξA hp
    by_cases hA : ∃ β₀, (ctrl β₀).A = A
    · obtain ⟨β₀, hβ₀⟩ := hA
      have hAc : A.Countable := hβ₀ ▸ hS.countable_A β₀
      have hUc : (usedStages req ctrl ξs θ A).Countable := by
        refine Countable.mono ?_ (hAc.biUnion fun γ _ ↦
          countable_iUnion fun k ↦ (col req ctrl ξs θ γ k).1.countable_toSet)
        rintro ζ ⟨γ, hγ, k, hζ, -⟩
        exact mem_biUnion hγ (mem_iUnion.2 ⟨k, hζ⟩)
      obtain ⟨γ, hγ, k', hk'⟩ := hξA
      have hact : (baloghFrame req ctrl).Active ξ := by
        obtain ⟨prev, hpr⟩ := hlev γ k'
        simp only [hpr] at hk'
        exact levStep_active hk'
      obtain ⟨j, hj⟩ := exists_enumStages hUc ⟨γ, hγ, k', hk', hp, hact⟩
      refine ⟨j + 1, fun β hβA hlt k hk ↦ ?_⟩
      have hTβ : T β = usedStages req ctrl ξs θ A := by
        simp only [hT, hβA]
        exact ite_eq_left_iff.2 fun h ↦ absurd hlt h
      obtain ⟨prev, hpr⟩ := hlev β k
      simp only [hpr]
      exact levStep_mem (mem_seed_enum (by omega) (hTβ ▸ hj)) hact hp
    · exact ⟨0, fun β hβ ↦ absurd ⟨β, hβ⟩ hA⟩
  · intro β j k hjk ξ hξ hp
    simp only [hcol] at hξ ⊢
    exact lev_mono hjk hξ hp
  · rintro ⟨β, k⟩
    obtain ⟨prev, hp⟩ := hlev β k
    simp only [hp]
    exact levStep_complete
  · rintro ⟨β, k⟩
    obtain ⟨prev, hp⟩ := hlev β k
    simp only [hp]
    exact levStep_mem mem_seed_θ (hθa β) ⟨_, _, hθr β⟩
  · rintro ⟨β, k⟩ ξ hξ n S hS'
    obtain ⟨prev, hp⟩ := hlev β k
    simp only [hp] at hξ
    exact levStep_height hξ n S hS'

end TopologyByExample.ScreenableDowker

end
end
end _Consolidated_010

-- Source: TbeOp0381/HomogBasic.lean
section _Consolidated_011

/-!
# Homogeneous columns: definitions and general lemmas

Fix choice data `D` and models `Mo` for Balogh's reflection argument. The set `Mo.R` consists of
the binary stages of the small model used by some neighbourhood at a column of `Mo.A`. A column
`γ` is *homogeneous* at a binary stage `ξ` if all the points of the column lie on the same side
of `ξ`, and two columns *agree* at `ξ` if their points of equal height lie on the same side.
`Mo.Θ γ` is the least stage of `Mo.R` at which `γ` is not homogeneous (`⊤` if there is none).
A column is *good* if it lies above `Mo.A` and its control pair has set of columns `Mo.A`.

We also record the reflection property of `Models` as a predicate `Models.IsRefl`, stable under
passing to subsequences, a pigeonhole lemma for subsequences, and an abstract form of the
transfinite construction (`exists_eq_top_of_extend`): a strict order on a nonempty type along
which a function into `R ∪ {⊤}`, `R` countable, strictly increases, and in which every element
off `⊤` has a successor and every increasing sequence an upper bound, reaches `⊤`. (This
replaces the recursion along countable ordinals by Zorn's lemma.)

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample.ScreenableDowker

section general

variable {C I : Type}

/-- Taking traces is idempotent. -/
theorem trace_trace (A : Set C) (r : Request C) : trace A (trace A r) = trace A r := by
  classical
  cases r with
  | pair S₀ S₁ => simp only [trace, inf_le_right, inf_of_le_left]
  | seq n S =>
    simp only [trace]
    congr 1
    funext ρ
    split_ifs <;> simp

/-- The side of a point at a stage serving `(S₀, S₁)`. -/
theorem Frame.side_iff_of_req (F : Frame C I) {ξ : I} {S₀ S₁ : Set (C × ℕ)}
    (h : F.req ξ = .pair S₀ S₁) (x : C × ℕ) : F.side ξ x ↔ x ∈ F.pairPiece ξ S₀ S₁ := by
  simp only [Frame.side, h]

/-- The column `γ` is homogeneous at the stage `ξ`: all its points lie on the same side. -/
def Frame.Hom (F : Frame C I) (ξ : I) (γ : C) : Prop :=
  ∀ k k', F.side ξ (γ, k) ↔ F.side ξ (γ, k')

/-- The columns `γ` and `γ'` agree at the stage `ξ`: points of equal height lie on the same
side. -/
def Frame.Agree (F : Frame C I) (ξ : I) (γ γ' : C) : Prop :=
  ∀ k, F.side ξ (γ, k) ↔ F.side ξ (γ', k)

/-- Agreement at a stage is transitive. -/
theorem Frame.Agree.trans {F : Frame C I} {ξ : I} {a b c : C} (h₁ : F.Agree ξ a b)
    (h₂ : F.Agree ξ b c) : F.Agree ξ a c := fun k ↦ (h₁ k).trans (h₂ k)

variable [LinearOrder C] [WellFoundedLT C]

/-- At a binary stage, `y` lies in the piece of `x` iff `x` and `y` lie on the same side. -/
theorem Frame.mem_piece_iff_side (F : Frame C I) {ξ : I} (h : F.IsPair ξ) (x y : C × ℕ) :
    y ∈ F.piece ξ x ↔ (F.side ξ y ↔ F.side ξ x) := by
  obtain ⟨S₀, S₁, hr⟩ := h
  simp only [Frame.piece, Frame.side, hr]
  by_cases hx : x ∈ F.pairPiece ξ S₀ S₁
  · simp only [hx, ↓reduceIte, iff_true]
  · simp only [hx, ite_false, iff_false]
    rfl

/-- At a binary stage, points on the same side have the same index. -/
theorem Frame.index_eq_of_side_iff (F : Frame C I) {ξ : I} (h : F.IsPair ξ) {x y : C × ℕ}
    (hxy : F.side ξ x ↔ F.side ξ y) : F.index ξ x = F.index ξ y := by
  obtain ⟨S₀, S₁, hr⟩ := h
  simp only [Frame.side, hr] at hxy
  simp only [Frame.index, hr]
  rw [show (x ∈ F.pairPiece ξ S₀ S₁) = (y ∈ F.pairPiece ξ S₀ S₁) from propext hxy]

end general

/-- **Pigeonhole for subsequences.** For every property of natural numbers there is a strictly
increasing sequence above `k₀` along which the property is constant. -/
theorem exists_strictMono_iff (P : ℕ → Prop) (k₀ : ℕ) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ (∀ n, k₀ ≤ φ n) ∧ ∀ m n, (P (φ m) ↔ P (φ n)) := by
  classical
  have key : ∀ Q : ℕ → Prop, {n | k₀ ≤ n ∧ Q n}.Infinite →
      ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ n, k₀ ≤ φ n ∧ Q (φ n) := by
    intro Q hQ
    exact ⟨Nat.nth (fun n ↦ k₀ ≤ n ∧ Q n), Nat.nth_strictMono hQ,
      fun n ↦ Nat.nth_mem_of_infinite hQ n⟩
  by_cases h : {n | k₀ ≤ n ∧ P n}.Infinite
  · obtain ⟨φ, hφ, h⟩ := key P h
    exact ⟨φ, hφ, fun n ↦ (h n).1, fun m n ↦ iff_of_true (h m).2 (h n).2⟩
  · have h' : {n | k₀ ≤ n ∧ ¬ P n}.Infinite := by
      have hI : (Ici k₀).Infinite := Set.Ici_infinite k₀
      have hsub : Ici k₀ ⊆ {n | k₀ ≤ n ∧ P n} ∪ {n | k₀ ≤ n ∧ ¬ P n} := by
        intro n hn
        by_cases hp : P n
        · exact Or.inl ⟨hn, hp⟩
        · exact Or.inr ⟨hn, hp⟩
      have := hI.mono hsub
      rw [Set.infinite_union] at this
      exact this.resolve_left h
    obtain ⟨φ, hφ, h⟩ := key (fun n ↦ ¬ P n) h'
    exact ⟨φ, hφ, fun n ↦ (h n).1, fun m n ↦ iff_of_false (h m).2 (h n).2⟩

/-- **Abstract form of the transfinite construction.** Let `r` be a transitive relation on a
nonempty type along which `θ` strictly increases, `θ` taking values in `R ∪ {⊤}` for a countable
set `R`. If every element with `θ ≠ ⊤` has an `r`-successor and every `r`-increasing sequence
has an `r`-upper bound, some element has `θ = ⊤`. -/
theorem exists_eq_top_of_extend {X I : Type*} [Nonempty X] [LinearOrder I] (r : X → X → Prop)
    (htrans : ∀ {a b c}, r a b → r b c → r a c) (θ : X → WithTop I)
    (hθ : ∀ {a b}, r a b → θ a < θ b) (R : Set I) (hR : R.Countable)
    (hθR : ∀ a, θ a ≠ ⊤ → ∃ ξ ∈ R, θ a = ξ) (hsucc : ∀ a, θ a ≠ ⊤ → ∃ b, r a b)
    (hlim : ∀ s : ℕ → X, (∀ n, r (s n) (s (n + 1))) → ∃ b, ∀ n, r (s n) b) :
    ∃ a, θ a = ⊤ := by
  classical
  by_contra hno
  push Not at hno
  have hirr : ∀ a, ¬ r a a := fun a h ↦ lt_irrefl _ (hθ h)
  let le : X → X → Prop := fun a b ↦ r a b ∨ a = b
  have hle_trans : ∀ {a b c}, le a b → le b c → le a c := by
    rintro a b c (hab | rfl) (hbc | rfl)
    · exact Or.inl (htrans hab hbc)
    · exact Or.inl hab
    · exact Or.inl hbc
    · exact Or.inr rfl
  have hchain : ∀ c, IsChain le c → ∃ ub, ∀ a ∈ c, le a ub := by
    intro c hc
    rcases c.eq_empty_or_nonempty with hce | hne
    · exact ⟨Classical.arbitrary X, fun a ha ↦ by simp only [hce, mem_empty_iff_false] at ha⟩
    -- two distinct elements of the chain are related
    have hrel : ∀ a ∈ c, ∀ b ∈ c, a ≠ b → r a b ∨ r b a := by
      intro a ha b hb hab
      rcases hc ha hb hab with h | h
      · exact Or.inl (h.resolve_right hab)
      · exact Or.inr (h.resolve_right (Ne.symm hab))
    have hcount : c.Countable := by
      choose g hgR hg using hθR
      refine MapsTo.countable_of_injOn (f := fun a ↦ θ a) (t := ((↑) : I → WithTop I) '' R)
        (fun a _ ↦ ⟨g a (hno a), hgR a (hno a), (hg a (hno a)).symm⟩) ?_ (hR.image _)
      intro a ha b hb hab
      by_contra hne
      rcases hrel a ha b hb hne with h | h
      · exact (hθ h).ne hab
      · exact (hθ h).ne hab.symm
    by_cases hmax : ∃ m ∈ c, ∀ a ∈ c, le a m
    · obtain ⟨m, -, hm⟩ := hmax
      exact ⟨m, hm⟩
    push Not at hmax
    have hup : ∀ m ∈ c, ∃ a ∈ c, r m a := by
      intro m hm
      obtain ⟨a, ha, hnot⟩ := hmax m hm
      have hne : a ≠ m := fun h ↦ hnot (Or.inr h)
      rcases hrel a ha m hm hne with h | h
      · exact absurd (Or.inl h) hnot
      · exact ⟨a, ha, h⟩
    have step : ∀ a ∈ c, ∀ b ∈ c, ∃ u ∈ c, r a u ∧ r b u := by
      intro a ha b hb
      by_cases hab : a = b
      · subst hab
        obtain ⟨u, hu, h⟩ := hup a ha
        exact ⟨u, hu, h, h⟩
      · rcases hrel a ha b hb hab with h | h
        · obtain ⟨u, hu, h'⟩ := hup b hb
          exact ⟨u, hu, htrans h h', h'⟩
        · obtain ⟨u, hu, h'⟩ := hup a ha
          exact ⟨u, hu, h', htrans h h'⟩
    obtain ⟨e, he⟩ := hcount.exists_eq_range hne
    have hec : ∀ n, e n ∈ c := fun n ↦ he ▸ mem_range_self n
    choose u hu hu₁ hu₂ using step
    let x : ℕ → c := fun n ↦ Nat.rec ⟨e 0, hec 0⟩
      (fun n (y : c) ↦ ⟨u y.val y.prop (e (n + 1)) (hec (n + 1)),
        hu y.val y.prop (e (n + 1)) (hec (n + 1))⟩) n
    have hx0 : (x 0).val = e 0 := rfl
    have hxs : ∀ n, r (x n).val (x (n + 1)).val := fun n ↦ hu₁ _ _ _ _
    have hes : ∀ n, r (e (n + 1)) (x (n + 1)).val := fun n ↦ hu₂ _ _ _ _
    obtain ⟨b, hb⟩ := hlim (fun n ↦ (x n).val) hxs
    refine ⟨b, fun a ha ↦ ?_⟩
    rw [he] at ha
    obtain ⟨n, rfl⟩ := ha
    cases n with
    | zero => exact Or.inl (hx0 ▸ hb 0)
    | succ n => exact Or.inl (htrans (hes n) (hb (n + 1)))
  obtain ⟨m, hm⟩ := exists_maximal_of_chains_bounded hchain hle_trans
  obtain ⟨b, hb⟩ := hsucc m (hno m)
  rcases hm b (Or.inl hb) with h | h
  · exact hirr m (htrans hb h)
  · rw [h] at hb
    exact hirr m hb

variable {C I : Type} [LinearOrder C] [WellFoundedLT C] [LinearOrder I] [WellFoundedLT I]
variable {req : I → Request C} {ctrl : C → Ctrl C} {G : ℕ → Set (C × ℕ)}

namespace Models

variable {D : ChoiceData req ctrl G} (Mo : Models D)

/-- The binary stages of the small model used by a chosen neighbourhood at a column of `A`. -/
def R : Set I :=
  {ξ | ξ ∈ Mo.MI ∧ (baloghFrame req ctrl).IsPair ξ ∧ ∃ γ ∈ Mo.A, ∃ k', ξ ∈ D.t (γ, k')}

/-- The set `R` is countable. -/
theorem countable_R : Mo.R.Countable := Mo.countable_MI.mono fun _ h ↦ h.1

/-- A good column lies above `A` and its control pair has set of columns `A`. -/
def Good (γ : C) : Prop := (ctrl γ).A = Mo.A ∧ ∀ α ∈ Mo.A, α < γ

open Classical in
/-- The least stage of `R` at which `γ` is not homogeneous, or `⊤` if there is none. -/
def Θ (γ : C) : WithTop I :=
  if h : {ξ | ξ ∈ Mo.R ∧ ¬ (baloghFrame req ctrl).Hom ξ γ}.Nonempty then
    ((wellFounded_lt.min {ξ | ξ ∈ Mo.R ∧ ¬ (baloghFrame req ctrl).Hom ξ γ} h : I) : WithTop I)
  else ⊤

/-- A column is homogeneous at the stages of `R` below `Θ γ`. -/
theorem hom_of_lt_Θ {γ : C} {ξ : I} (hξ : ξ ∈ Mo.R) (hlt : (ξ : WithTop I) < Mo.Θ γ) :
    (baloghFrame req ctrl).Hom ξ γ := by
  classical
  by_contra hn
  have h : {ξ | ξ ∈ Mo.R ∧ ¬ (baloghFrame req ctrl).Hom ξ γ}.Nonempty := ⟨ξ, hξ, hn⟩
  unfold Θ at hlt
  simp only [h, dite_true] at hlt
  exact wellFounded_lt.not_lt_min {ξ | ξ ∈ Mo.R ∧ ¬ (baloghFrame req ctrl).Hom ξ γ}
    (x := ξ) ⟨hξ, hn⟩ (WithTop.coe_lt_coe.1 hlt)

/-- If `Θ γ ≠ ⊤`, it is a stage of `R` at which `γ` is not homogeneous. -/
theorem Θ_mem {γ : C} (h : Mo.Θ γ ≠ ⊤) :
    ∃ ξ : I, Mo.Θ γ = ξ ∧ ξ ∈ Mo.R ∧ ¬ (baloghFrame req ctrl).Hom ξ γ := by
  classical
  unfold Θ at h ⊢
  split_ifs at h ⊢ with h'
  · exact ⟨_, rfl, wellFounded_lt.min_mem _ h'⟩
  · exact absurd rfl h

/-- If `Θ γ = ⊤`, the column `γ` is homogeneous at every stage of `R`. -/
theorem hom_of_Θ_eq_top {γ : C} (h : Mo.Θ γ = ⊤) {ξ : I} (hξ : ξ ∈ Mo.R) :
    (baloghFrame req ctrl).Hom ξ γ :=
  Mo.hom_of_lt_Θ hξ (h ▸ WithTop.coe_lt_top ξ)

/-- If `γ` is homogeneous at all stages of `R` below `b`, then `b ≤ Θ γ`. -/
theorem le_Θ {γ : C} {b : WithTop I}
    (h : ∀ ξ ∈ Mo.R, (ξ : WithTop I) < b → (baloghFrame req ctrl).Hom ξ γ) : b ≤ Mo.Θ γ := by
  by_contra hlt
  push Not at hlt
  obtain ⟨ξ, hξ, hR, hn⟩ := Mo.Θ_mem (ne_top_of_lt hlt)
  exact hn (h ξ hR (hξ ▸ hlt))

/-- If `γ` is homogeneous at all stages of `R` up to `θ`, then `θ < Θ γ`. -/
theorem lt_Θ {γ : C} {θ : I}
    (h : ∀ ξ ∈ Mo.R, ξ ≤ θ → (baloghFrame req ctrl).Hom ξ γ) : (θ : WithTop I) < Mo.Θ γ := by
  by_contra hle
  push Not at hle
  obtain ⟨ξ, hξ, hR, hn⟩ := Mo.Θ_mem (ne_top_of_le_ne_top WithTop.coe_ne_top hle)
  exact hn (h ξ hR (WithTop.coe_le_coe.1 (hξ ▸ hle)))

/-- The reflection property of `Models` (Balogh's Lemma 4.2) for given sequences. -/
structure IsRefl (β α : ℕ → C) (k : ℕ → ℕ) : Prop where
  /-- The reflected columns lie in `A`. -/
  mem : ∀ n, α n ∈ Mo.A
  /-- The heights increase strictly. -/
  mono : StrictMono k
  /-- The binary stages of the small model used at `(β n, k n)` and `(α n, k n)` agree. -/
  t_iff : ∀ n ξ, ξ ∈ Mo.MI → (baloghFrame req ctrl).IsPair ξ →
    (ξ ∈ D.t (β n, k n) ↔ ξ ∈ D.t (α n, k n))
  /-- At these stages the two points lie on the same side. -/
  side_iff : ∀ n ξ, ξ ∈ Mo.MI → (baloghFrame req ctrl).IsPair ξ → ξ ∈ D.t (β n, k n) →
    ((baloghFrame req ctrl).side ξ (α n, k n) ↔ (baloghFrame req ctrl).side ξ (β n, k n))
  /-- Binary stages used at two different terms lie in the small model. -/
  shared : ∀ m n, m ≠ n → ∀ ξ, (baloghFrame req ctrl).IsPair ξ → ξ ∈ D.t (α m, k m) →
    ξ ∈ D.t (α n, k n) → ξ ∈ Mo.MI
  /-- Family stages used at a term have height below the later heights. -/
  height : ∀ m n, m < n → ∀ ξ ∈ D.t (α m, k m), (baloghFrame req ctrl).height ξ < k n

/-- Every sequence of columns above `A` has a reflection into `A`. -/
theorem exists_isRefl (β : ℕ → C) (hβ : ∀ n, ∀ γ ∈ Mo.A, γ < β n) :
    ∃ α k, Mo.IsRefl β α k := by
  obtain ⟨α, k, h₁, h₂, h₃, h₄, h₅, h₆⟩ := Mo.reflect β hβ
  exact ⟨α, k, h₁, h₂, h₃, h₄, h₅, h₆⟩

variable {Mo}

/-- Reflections pass to subsequences. -/
theorem IsRefl.comp {β α : ℕ → C} {k : ℕ → ℕ} (h : Mo.IsRefl β α k) {φ : ℕ → ℕ}
    (hφ : StrictMono φ) : Mo.IsRefl (β ∘ φ) (α ∘ φ) (k ∘ φ) where
  mem n := h.mem (φ n)
  mono := h.mono.comp hφ
  t_iff n := h.t_iff (φ n)
  side_iff n := h.side_iff (φ n)
  shared m n hmn := h.shared (φ m) (φ n) (hφ.injective.ne hmn)
  height m n hmn := h.height (φ m) (φ n) (hφ hmn)

end Models

end TopologyByExample.ScreenableDowker

end
end
end _Consolidated_011

-- Source: TbeOp0381/Models.lean
section _Consolidated_012

/-!
# Construction of the closure sets of Balogh's reflection argument

Given choice data `D`, we build the countable sets of stages `MI ⊆ NI` and of columns `A` of
`Models D`. They play the roles of countable elementary submodels `M ∈ N` in Balogh's argument;
here they are obtained as countable closures (`exists_countable_closed`) of subsets of `I ⊕ C`
under explicitly chosen operations.

The reflection property (Balogh's Lemma 4.2) rests on a Δ-system argument. For a finite set `s`
of stages, `s₁ ⊆ s` and a level `k`, consider the columns `α` whose chosen neighbourhood at level
`k` contains `s` and lies on the side prescribed by `s₁` at the stages of `s`, and fix a maximal
family of such columns whose *petals* (the binary stages of the neighbourhood outside `s`) are
pairwise disjoint. The small model contains this family whenever it is countable; the large model
contains, for each finite set of its stages, a column of the family whose petal avoids the small
model and that finite set, whenever there is one. A column above `A` shows that the relevant
family is uncountable, which yields the reflected columns one at a time.

## Main results

* `TopologyByExample.ScreenableDowker.exists_models`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Function

namespace TopologyByExample.ScreenableDowker

variable {C I : Type}

/-- In an uncountable family of pairwise disjoint sets, some member misses a given countable
set. -/
private theorem exists_disjoint_of_not_countable {ι κ : Type*} {K : Set ι} {f : ι → Set κ}
    (hu : ¬ K.Countable) (hp : K.PairwiseDisjoint f) {X : Set κ} (hX : X.Countable) :
    ∃ a ∈ K, Disjoint (f a) X := by
  classical
  by_contra! h
  have witness (a : K) : ∃ c : X, c.val ∈ f a.val := by
    obtain ⟨c, hc, hcX⟩ := not_disjoint_iff_nonempty_inter.mp (h a a.property)
    exact ⟨⟨c, hcX⟩, hc⟩
  choose w hw using witness
  have inj : Injective w := by
    intro a b hab
    by_contra hne
    exact disjoint_left.mp (hp a.property b.property (Subtype.coe_injective.ne hne))
      (hw a) (hab.symm ▸ hw b)
  let _ : Countable X := hX.to_subtype
  exact hu (countable_coe_iff.mp (inj.countable : Countable K))

/-! ### Separating requests by traces -/

section trace

variable [LinearOrder C]

omit [LinearOrder C] in
/-- A point of a symmetric difference lying in a column of `A` separates the parts of the two
sets in the columns of `A`. -/
private theorem inter_cols_ne {S S' : Set (C × ℕ)} {y : C × ℕ} (hy : ¬ (y ∈ S ↔ y ∈ S')) {A : Set C}
    (hA : y.1 ∈ A) : S ∩ {x | x.1 ∈ A} ≠ S' ∩ {x | x.1 ∈ A} := by
  intro h
  apply hy
  have := Set.ext_iff.1 h y
  simpa only [mem_inter_iff, mem_ofPred_eq, hA, and_true] using this

omit [LinearOrder C] in
/-- Two different sets differ at some point. -/
private theorem exists_not_iff_of_ne {S S' : Set (C × ℕ)} (h : S ≠ S') :
    ∃ y, ¬ (y ∈ S ↔ y ∈ S') := by
  by_contra! h'
  exact h (Set.ext h')

/-- Two different requests have different traces on every set containing some finite set of
columns. -/
theorem exists_trace_ne (r r' : Request C) :
    ∃ w : Finset C, r ≠ r' → ∀ A : Set C, (w : Set C) ⊆ A → trace A r ≠ trace A r' := by
  classical
  cases r with
  | pair S₀ S₁ =>
    cases r' with
    | pair S₀' S₁' =>
      by_cases h₀ : S₀ = S₀'
      · by_cases h₁ : S₁ = S₁'
        · exact ⟨∅, fun h ↦ absurd (by rw [h₀, h₁]) h⟩
        · obtain ⟨y, hy⟩ := exists_not_iff_of_ne h₁
          refine ⟨{y.1}, fun _ A hA heq ↦ ?_⟩
          simp only [trace, Request.pair.injEq] at heq
          exact inter_cols_ne hy (hA (by simp only [Finset.coe_singleton, mem_singleton_iff])) heq.2
      · obtain ⟨y, hy⟩ := exists_not_iff_of_ne h₀
        refine ⟨{y.1}, fun _ A hA heq ↦ ?_⟩
        simp only [trace, Request.pair.injEq] at heq
        exact inter_cols_ne hy (hA (by simp only [Finset.coe_singleton, mem_singleton_iff])) heq.1
    | seq n S => exact ⟨∅, fun _ A _ heq ↦ by simp only [trace, reduceCtorEq] at heq⟩
  | seq n S =>
    cases r' with
    | pair S₀ S₁ => exact ⟨∅, fun _ A _ heq ↦ by simp only [trace, reduceCtorEq] at heq⟩
    | seq n' S' =>
      by_cases hn : n = n'
      · subst hn
        by_cases hS : S = S'
        · exact ⟨∅, fun h ↦ absurd (by rw [hS]) h⟩
        · obtain ⟨ρ, hρ⟩ := Function.ne_iff.1 hS
          obtain ⟨y, hy⟩ := exists_not_iff_of_ne hρ
          refine ⟨{ρ, y.1}, fun _ A hA heq ↦ ?_⟩
          simp only [trace, Request.seq.injEq, true_and] at heq
          have hρA : ρ ∈ A := hA (by simp)
          have := congrFun heq ρ
          simp only [hρA, ite_true] at this
          exact inter_cols_ne hy (hA (by simp)) this
      · exact ⟨∅, fun _ A _ heq ↦ by simp only [trace, Request.seq.injEq, hn, false_and] at heq⟩

/-- A finite set of columns on which the traces of two different requests differ. -/
def traceWit (r r' : Request C) : Finset C := (exists_trace_ne r r').choose

/-- The traces of two different requests differ on every set containing their witness. -/
theorem trace_ne_of_traceWit {r r' : Request C} (h : r ≠ r') {A : Set C}
    (hA : (traceWit r r' : Set C) ⊆ A) : trace A r ≠ trace A r' :=
  (exists_trace_ne r r').choose_spec h A hA

end trace

/-! ### A recursion along the levels -/

section recursion

variable [DecidableEq I]

/-- The state of the recursion building the reflected columns: the stages used so far and the
last level. -/
def recState (next : ℕ → Finset I → ℕ → C) (t : C × ℕ → Finset I) (h : I → ℕ) :
    ℕ → Finset I × ℕ
  | 0 => (∅, 0)
  | n + 1 =>
    ((recState next t h n).1 ∪ t (next n (recState next t h n).1 (recState next t h n).2,
        (recState next t h n).2 + 1 + (recState next t h n).1.sup h),
      (recState next t h n).2 + 1 + (recState next t h n).1.sup h)

/-- The level chosen at step `n`. -/
def recK (next : ℕ → Finset I → ℕ → C) (t : C × ℕ → Finset I) (h : I → ℕ) (n : ℕ) : ℕ :=
  (recState next t h n).2 + 1 + (recState next t h n).1.sup h

/-- The column chosen at step `n`. -/
def recα (next : ℕ → Finset I → ℕ → C) (t : C × ℕ → Finset I) (h : I → ℕ) (n : ℕ) : C :=
  next n (recState next t h n).1 (recState next t h n).2

variable (next : ℕ → Finset I → ℕ → C) (t : C × ℕ → Finset I) (h : I → ℕ)

/-- The recursion step. -/
theorem recState_succ (n : ℕ) : recState next t h (n + 1) =
    ((recState next t h n).1 ∪ t (recα next t h n, recK next t h n), recK next t h n) := rfl

/-- The levels chosen along the recursion increase strictly. -/
theorem recK_strictMono : StrictMono (recK next t h) := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  change _ < (recState next t h (n + 1)).2 + 1 + _
  rw [recState_succ]
  dsimp only
  omega

/-- The sets of stages used along the recursion increase. -/
theorem recState_mono : Monotone fun n ↦ (recState next t h n).1 :=
  monotone_nat_of_le_succ fun n ↦ by
    rw [recState_succ]
    exact Finset.subset_union_left

/-- The stages chosen at step `m` are among those used before every later step. -/
theorem t_subset_recState {m n : ℕ} (hmn : m < n) :
    t (recα next t h m, recK next t h m) ⊆ (recState next t h n).1 := by
  refine subset_trans ?_ (recState_mono next t h (Nat.succ_le_of_lt hmn))
  change _ ⊆ (recState next t h (m + 1)).1
  rw [recState_succ]
  exact Finset.subset_union_right

/-- Every stage used before step `n` has value below the level chosen at step `n`. -/
theorem lt_recK {n : ℕ} {ξ : I} (hξ : ξ ∈ (recState next t h n).1) : h ξ < recK next t h n :=
  lt_of_le_of_lt (Finset.le_sup hξ) (by unfold recK; omega)

end recursion

variable [LinearOrder C] [WellFoundedLT C] [LinearOrder I] [WellFoundedLT I]
variable {req : I → Request C} {ctrl : C → Ctrl C} {G : ℕ → Set (C × ℕ)}

namespace ChoiceData

variable (D : ChoiceData req ctrl G)

/-! ### Petals and maximal Δ-families -/

/-- The petal of the column `α` at level `k` over the finite set `s`: the binary stages of the
chosen neighbourhood of `(α, k)` outside `s`. -/
def petal (s : Finset I) (k : ℕ) (α : C) : Set I :=
  {ξ | ξ ∈ D.t (α, k) ∧ (baloghFrame req ctrl).IsPair ξ ∧ ξ ∉ s}

/-- The columns whose chosen neighbourhood at level `k` contains `s`, on the side prescribed by
`s₁` at the stages of `s`. -/
def Phi (s s₁ : Finset I) (k : ℕ) : Set C :=
  {α | ∀ ξ ∈ s, ξ ∈ D.t (α, k) ∧ ((baloghFrame req ctrl).side ξ (α, k) ↔ ξ ∈ s₁)}

/-- Zorn: maximal families of columns of `Phi s s₁ k` with pairwise disjoint petals exist. -/
theorem exists_maximal_fam (s s₁ : Finset I) (k : ℕ) :
    ∃ K : Set C, Maximal (fun S ↦ S ⊆ D.Phi s s₁ k ∧ S.PairwiseDisjoint (D.petal s k)) K := by
  apply zorn_subset {S | S ⊆ D.Phi s s₁ k ∧ S.PairwiseDisjoint (D.petal s k)}
  intro chain hc hchain
  refine ⟨⋃₀ chain, ⟨?_, ?_⟩, fun S hS ↦ subset_sUnion_of_mem hS⟩
  · rintro a ⟨S, hS, ha⟩
    exact (hc hS).1 ha
  · rintro a ⟨S, hS, ha⟩ b ⟨T, hT, hb⟩ hne
    rcases hchain.total hS hT with h | h
    · exact (hc hT).2 (h ha) hb hne
    · exact (hc hS).2 ha (h hb) hne

/-- A maximal family of columns of `Phi s s₁ k` with pairwise disjoint petals. -/
def fam (s s₁ : Finset I) (k : ℕ) : Set C := (D.exists_maximal_fam s s₁ k).choose

/-- `fam s s₁ k` is maximal. -/
theorem fam_spec (s s₁ : Finset I) (k : ℕ) :
    Maximal (fun S ↦ S ⊆ D.Phi s s₁ k ∧ S.PairwiseDisjoint (D.petal s k)) (D.fam s s₁ k) :=
  (D.exists_maximal_fam s s₁ k).choose_spec

/-! ### The closure operations -/

/-- Operation (b): the stages and the columns of the excluded points of the chosen
neighbourhoods at level `k` of the columns of `u`. -/
def opB (k : ℕ) (u : Finset (I ⊕ C)) : Set (I ⊕ C) :=
  ⋃ α ∈ (u.toRight : Set C),
    (Sum.inl '' (D.t (α, k) : Set I) ∪ Sum.inr '' (Prod.fst '' (D.K (α, k) : Set (C × ℕ))))

/-- Operation (c): the countable maximal families over finite sets of stages of `u`. -/
def opC (k : ℕ) (u : Finset (I ⊕ C)) : Set (I ⊕ C) :=
  ⋃ s ∈ (u.toLeft.powerset : Set (Finset I)), ⋃ s₁ ∈ (s.powerset : Set (Finset I)),
    ⋃ (_ : (D.fam s s₁ k).Countable), Sum.inr '' D.fam s s₁ k

/-- A column of `Phi s s₁ k` whose petal misses `MI ∪ Fs`, if there is one. -/
def pick (MI : Set I) (s s₁ : Finset I) (k : ℕ) (Fs : Finset I) : Set C :=
  {α | ∃ h : ∃ α ∈ D.Phi s s₁ k, Disjoint (D.petal s k α) (MI ∪ Fs), α = h.choose}

/-- Operation (e): fresh columns of the maximal families, with petals avoiding `MI` and a
finite set of stages of `u`. -/
def opE (MI : Set I) (k : ℕ) (u : Finset (I ⊕ C)) : Set (I ⊕ C) :=
  ⋃ s ∈ (u.toLeft.powerset : Set (Finset I)), ⋃ s₁ ∈ (s.powerset : Set (Finset I)),
    ⋃ Fs ∈ (u.toLeft.powerset : Set (Finset I)), Sum.inr '' D.pick MI s s₁ k Fs

/-- Operation (b) has countable values. -/
theorem countable_opB (k : ℕ) (u : Finset (I ⊕ C)) : (D.opB k u).Countable :=
  u.toRight.countable_toSet.biUnion fun α _ ↦
    ((D.t (α, k)).finite_toSet.image _).countable.union
      (((D.K (α, k)).finite_toSet.image _).image _).countable

/-- Operation (c) has countable values. -/
theorem countable_opC (k : ℕ) (u : Finset (I ⊕ C)) : (D.opC k u).Countable := by
  refine u.toLeft.powerset.countable_toSet.biUnion fun s _ ↦
    s.powerset.countable_toSet.biUnion fun s₁ _ ↦ ?_
  by_cases h : (D.fam s s₁ k).Countable
  · simpa only [h, iUnion_true] using h.image Sum.inr
  · simp only [h, iUnion_of_empty, countable_empty]

/-- Operation (e) has countable values. -/
theorem countable_opE (MI : Set I) (k : ℕ) (u : Finset (I ⊕ C)) :
    (D.opE MI k u).Countable := by
  refine u.toLeft.powerset.countable_toSet.biUnion fun s _ ↦
    s.powerset.countable_toSet.biUnion fun s₁ _ ↦
      u.toLeft.powerset.countable_toSet.biUnion fun Fs _ ↦ ?_
  refine (Subsingleton.countable ?_).image _
  rintro a ⟨h, rfl⟩ b ⟨h', rfl⟩
  rfl

end ChoiceData

/-- Operation (d): columns on which the traces of the requests at two stages of `u` differ. -/
def opD (req : I → Request C) (u : Finset (I ⊕ C)) : Set (I ⊕ C) :=
  ⋃ ξ ∈ (u.toLeft : Set I), ⋃ η ∈ (u.toLeft : Set I),
    Sum.inr '' (traceWit (req ξ) (req η) : Set C)

omit [WellFoundedLT C] [LinearOrder I] [WellFoundedLT I] in
/-- Operation (d) has countable values. -/
theorem countable_opD (req : I → Request C) (u : Finset (I ⊕ C)) : (opD req u).Countable :=
  u.toLeft.countable_toSet.biUnion fun _ _ ↦ u.toLeft.countable_toSet.biUnion fun _ _ ↦
    (Finset.countable_toSet _).image _

omit [WellFoundedLT C] [WellFoundedLT I] in
/-- The stages of a finite set lie in `X` if each of them does. -/
private theorem image_inl_subset {X : Set (I ⊕ C)} {s : Finset I} (hs : ∀ ξ ∈ s, Sum.inl ξ ∈ X) :
    ((s.image Sum.inl : Finset (I ⊕ C)) : Set (I ⊕ C)) ⊆ X := by
  intro x hx
  simp only [Finset.coe_image, mem_image, Finset.mem_coe] at hx
  obtain ⟨ξ, hξ, rfl⟩ := hx
  exact hs ξ hξ

omit [WellFoundedLT C] [WellFoundedLT I] in
/-- A finite set of stages is recovered from its image in `I ⊕ C`. -/
private theorem subset_toLeft_image (s : Finset I) :
    s ⊆ (s.image (Sum.inl : I → I ⊕ C)).toLeft := by
  intro ξ hξ
  simp only [Finset.mem_toLeft, Finset.mem_image, Sum.inl.injEq, exists_eq_right, hξ]

omit [WellFoundedLT C] [WellFoundedLT I] in
/-- Closure under operation (d). -/
theorem opD_closed {X : Set (I ⊕ C)}
    (hD : ∀ u : Finset (I ⊕ C), (u : Set _) ⊆ X → opD req u ⊆ X)
    {ξ η : I} (hξ : Sum.inl ξ ∈ X) (hη : Sum.inl η ∈ X) :
    ∀ c ∈ traceWit (req ξ) (req η), Sum.inr c ∈ X := by
  classical
  intro c hc
  refine hD (({ξ, η} : Finset I).image Sum.inl)
    (image_inl_subset (by simp [hξ, hη])) ?_
  simp only [opD, mem_iUnion]
  exact ⟨ξ, by simp, η, by simp, c, hc, rfl⟩

namespace ChoiceData

variable (D : ChoiceData req ctrl G)

/-- Closure under operation (b). -/
theorem opB_closed {X : Set (I ⊕ C)}
    (hB : ∀ k (u : Finset (I ⊕ C)), (u : Set _) ⊆ X → D.opB k u ⊆ X)
    {α : C} (hα : Sum.inr α ∈ X) (k : ℕ) :
    (∀ ξ ∈ D.t (α, k), Sum.inl ξ ∈ X) ∧ ∀ y ∈ D.K (α, k), Sum.inr y.1 ∈ X := by
  have hu : (({Sum.inr α} : Finset (I ⊕ C)) : Set (I ⊕ C)) ⊆ X := by simpa only [
      Finset.coe_singleton, singleton_subset_iff] using hα
  refine ⟨fun ξ hξ ↦ hB k _ hu ?_, fun y hy ↦ hB k _ hu ?_⟩
  · simp only [opB, mem_iUnion]
    exact ⟨α, by simp, Or.inl ⟨ξ, hξ, rfl⟩⟩
  · simp only [opB, mem_iUnion]
    exact ⟨α, by simp, Or.inr ⟨y.1, ⟨y, hy, rfl⟩, rfl⟩⟩

/-- Closure under operation (c). -/
theorem opC_closed {X : Set (I ⊕ C)}
    (hC : ∀ k (u : Finset (I ⊕ C)), (u : Set _) ⊆ X → D.opC k u ⊆ X)
    {s s₁ : Finset I} (hs : ∀ ξ ∈ s, Sum.inl ξ ∈ X) (hs₁ : s₁ ⊆ s) (k : ℕ)
    (hcount : (D.fam s s₁ k).Countable) : ∀ α ∈ D.fam s s₁ k, Sum.inr α ∈ X := by
  classical
  intro α hα
  refine hC k (s.image Sum.inl) (image_inl_subset hs) ?_
  simp only [opC, mem_iUnion]
  exact ⟨s, Finset.mem_powerset.2 (subset_toLeft_image s), s₁, Finset.mem_powerset.2 hs₁,
    hcount, α, hα, rfl⟩

/-- Closure under operation (e). -/
theorem opE_closed {X : Set (I ⊕ C)} {MI : Set I}
    (hE : ∀ k (u : Finset (I ⊕ C)), (u : Set _) ⊆ X → D.opE MI k u ⊆ X)
    {s s₁ Fs : Finset I} (hs : ∀ ξ ∈ s, Sum.inl ξ ∈ X) (hs₁ : s₁ ⊆ s)
    (hFs : ∀ ξ ∈ Fs, Sum.inl ξ ∈ X) (k : ℕ)
    (h : ∃ α ∈ D.Phi s s₁ k, Disjoint (D.petal s k α) (MI ∪ Fs)) :
    ∃ α, Sum.inr α ∈ X ∧ α ∈ D.Phi s s₁ k ∧ Disjoint (D.petal s k α) (MI ∪ Fs) := by
  classical
  refine ⟨h.choose, ?_, h.choose_spec⟩
  have hsF : ∀ ξ ∈ s ∪ Fs, Sum.inl ξ ∈ X := by
    intro ξ hξ
    rcases Finset.mem_union.1 hξ with h' | h'
    · exact hs ξ h'
    · exact hFs ξ h'
  refine hE k ((s ∪ Fs).image Sum.inl) (image_inl_subset hsF) ?_
  simp only [opE, mem_iUnion]
  have hsub := subset_toLeft_image (C := C) (s ∪ Fs)
  exact ⟨s, Finset.mem_powerset.2 (Finset.subset_union_left.trans hsub), s₁,
    Finset.mem_powerset.2 hs₁, Fs, Finset.mem_powerset.2 (Finset.subset_union_right.trans hsub),
    h.choose, ⟨h, rfl⟩, rfl⟩

/-! ### Reflection -/

/-- **One step of the reflection** (Balogh's Lemma 4.2). If the small model contains the countable
maximal families over its finite sets of stages and the large model contains fresh columns of
these families, then for every column `β` outside the small model, every level `k` and every
finite set `H` of stages of the large model, some column `α` of the large model has, at level
`k`, the same binary stages of the small model as `β`, on the same sides, and every binary stage
of its neighbourhood lying in `H` belongs to the small model. -/
theorem exists_reflect_step {MI NI : Set I} {MC NC : Set C} (hMI : MI.Countable)
    (hb : ∀ α ∈ MC, ∀ k, ∀ ξ ∈ D.t (α, k), ξ ∈ MI)
    (hc : ∀ s s₁ : Finset I, (∀ ξ ∈ s, ξ ∈ MI) → s₁ ⊆ s → ∀ k,
      (D.fam s s₁ k).Countable → D.fam s s₁ k ⊆ MC)
    (he : ∀ s s₁ Fs : Finset I, (∀ ξ ∈ s, ξ ∈ MI) → s₁ ⊆ s → (∀ ξ ∈ Fs, ξ ∈ NI) → ∀ k,
      (∃ α ∈ D.Phi s s₁ k, Disjoint (D.petal s k α) (MI ∪ Fs)) →
      ∃ α ∈ NC, α ∈ D.Phi s s₁ k ∧ Disjoint (D.petal s k α) (MI ∪ Fs))
    {β : C} (hβ : β ∉ MC) (k : ℕ) {H : Finset I} (hH : ∀ ξ ∈ H, ξ ∈ NI) :
    ∃ α ∈ NC,
      (∀ ξ ∈ MI, (baloghFrame req ctrl).IsPair ξ → (ξ ∈ D.t (β, k) ↔ ξ ∈ D.t (α, k))) ∧
      (∀ ξ ∈ MI, (baloghFrame req ctrl).IsPair ξ → ξ ∈ D.t (β, k) →
        ((baloghFrame req ctrl).side ξ (α, k) ↔ (baloghFrame req ctrl).side ξ (β, k))) ∧
      (∀ ξ ∈ D.t (α, k), (baloghFrame req ctrl).IsPair ξ → ξ ∈ H → ξ ∈ MI) := by
  classical
  set F := baloghFrame req ctrl
  set s := (D.t (β, k)).filter (fun ξ ↦ F.IsPair ξ ∧ ξ ∈ MI) with hs_def
  set s₁ := s.filter (fun ξ ↦ F.side ξ (β, k)) with hs₁_def
  have hsMI : ∀ ξ ∈ s, ξ ∈ MI := fun ξ hξ ↦ (Finset.mem_filter.1 hξ).2.2
  have hs₁ : s₁ ⊆ s := Finset.filter_subset _ _
  have hβΦ : β ∈ D.Phi s s₁ k := fun ξ hξ ↦
    ⟨(Finset.mem_filter.1 hξ).1, by simp only [Finset.mem_filter, hξ, true_and, s₁, F]⟩
  have hβpetal : Disjoint (D.petal s k β) MI := by
    rw [disjoint_left]
    rintro ξ ⟨ht, hp, hns⟩ hm
    exact hns (Finset.mem_filter.2 ⟨ht, hp, hm⟩)
  have hmax := D.fam_spec s s₁ k
  have hunc : ¬ (D.fam s s₁ k).Countable := by
    intro hcount
    have hsub := hc s s₁ hsMI hs₁ k hcount
    have hβnot : β ∉ D.fam s s₁ k := fun h ↦ hβ (hsub h)
    apply hβnot
    have hins : insert β (D.fam s s₁ k) ⊆ D.Phi s s₁ k ∧
        (insert β (D.fam s s₁ k)).PairwiseDisjoint (D.petal s k) := by
      refine ⟨insert_subset hβΦ hmax.prop.1, hmax.prop.2.insert fun α hα _ ↦ ?_⟩
      refine hβpetal.mono_right ?_
      rintro ξ ⟨ht, -, -⟩
      exact hb α (hsub hα) k ξ ht
    exact hmax.2 hins (subset_insert _ _) (mem_insert _ _)
  obtain ⟨α', hα'fam, hα'disj⟩ :=
    exists_disjoint_of_not_countable hunc hmax.prop.2 (hMI.union H.countable_toSet)
  obtain ⟨α, hαN, hαΦ, hαdisj⟩ :=
    he s s₁ H hsMI hs₁ hH k ⟨α', hmax.prop.1 hα'fam, hα'disj⟩
  refine ⟨α, hαN, ?_, ?_, ?_⟩
  · intro ξ hξM hp
    constructor
    · intro ht
      exact (hαΦ ξ (Finset.mem_filter.2 ⟨ht, hp, hξM⟩)).1
    · intro ht
      by_contra hn
      have hns : ξ ∉ s := fun h ↦ hn (Finset.mem_filter.1 h).1
      exact disjoint_left.1 hαdisj ⟨ht, hp, hns⟩ (Or.inl hξM)
  · intro ξ hξM hp ht
    have hξs : ξ ∈ s := Finset.mem_filter.2 ⟨ht, hp, hξM⟩
    rw [(hαΦ ξ hξs).2]
    simp only [Finset.mem_filter, hξs, true_and, s₁, F]
  · intro ξ ht hp hH'
    by_contra hn
    have hns : ξ ∉ s := fun h ↦ hn (hsMI ξ h)
    exact disjoint_left.1 hαdisj ⟨ht, hp, hns⟩ (Or.inr hH')

/-- **Reflection of a sequence.** Iterating `exists_reflect_step` along increasing levels. -/
theorem reflect_of_step {MI NI : Set I} {NC : Set C} (c₀ : C)
    (htN : ∀ α ∈ NC, ∀ k, ∀ ξ ∈ D.t (α, k), ξ ∈ NI) (β : ℕ → C)
    (hstep : ∀ n k (H : Finset I), (∀ ξ ∈ H, ξ ∈ NI) → ∃ α ∈ NC,
      (∀ ξ ∈ MI, (baloghFrame req ctrl).IsPair ξ → (ξ ∈ D.t (β n, k) ↔ ξ ∈ D.t (α, k))) ∧
      (∀ ξ ∈ MI, (baloghFrame req ctrl).IsPair ξ → ξ ∈ D.t (β n, k) →
        ((baloghFrame req ctrl).side ξ (α, k) ↔ (baloghFrame req ctrl).side ξ (β n, k))) ∧
      (∀ ξ ∈ D.t (α, k), (baloghFrame req ctrl).IsPair ξ → ξ ∈ H → ξ ∈ MI)) :
    ∃ (α : ℕ → C) (k : ℕ → ℕ),
    (∀ n, α n ∈ NC) ∧ StrictMono k ∧
    (∀ n ξ, ξ ∈ MI → (baloghFrame req ctrl).IsPair ξ →
      (ξ ∈ D.t (β n, k n) ↔ ξ ∈ D.t (α n, k n))) ∧
    (∀ n ξ, ξ ∈ MI → (baloghFrame req ctrl).IsPair ξ → ξ ∈ D.t (β n, k n) →
      ((baloghFrame req ctrl).side ξ (α n, k n) ↔ (baloghFrame req ctrl).side ξ (β n, k n))) ∧
    (∀ m n, m ≠ n → ∀ ξ, (baloghFrame req ctrl).IsPair ξ → ξ ∈ D.t (α m, k m) →
      ξ ∈ D.t (α n, k n) → ξ ∈ MI) ∧
    (∀ m n, m < n → ∀ ξ ∈ D.t (α m, k m), (baloghFrame req ctrl).height ξ < k n) := by
  set F := baloghFrame req ctrl
  have hnext : ∀ n (H : Finset I) (m : ℕ), ∃ α : C, (∀ ξ ∈ H, ξ ∈ NI) → α ∈ NC ∧
      (∀ ξ ∈ MI, F.IsPair ξ →
        (ξ ∈ D.t (β n, m + 1 + H.sup F.height) ↔ ξ ∈ D.t (α, m + 1 + H.sup F.height))) ∧
      (∀ ξ ∈ MI, F.IsPair ξ → ξ ∈ D.t (β n, m + 1 + H.sup F.height) →
        (F.side ξ (α, m + 1 + H.sup F.height) ↔ F.side ξ (β n, m + 1 + H.sup F.height))) ∧
      (∀ ξ ∈ D.t (α, m + 1 + H.sup F.height), F.IsPair ξ → ξ ∈ H → ξ ∈ MI) := by
    intro n H m
    by_cases hH : ∀ ξ ∈ H, ξ ∈ NI
    · obtain ⟨α, hα⟩ := hstep n (m + 1 + H.sup F.height) H hH
      exact ⟨α, fun _ ↦ hα⟩
    · exact ⟨c₀, fun h ↦ absurd h hH⟩
  choose next hnext using hnext
  have hNI : ∀ n, ∀ ξ ∈ (recState next D.t F.height n).1, ξ ∈ NI := by
    intro n
    induction n with
    | zero => simp only [recState, Finset.notMem_empty, IsEmpty.forall_iff, implies_true]
    | succ n ih =>
      rw [recState_succ]
      intro ξ hξ
      rcases Finset.mem_union.1 hξ with h | h
      · exact ih ξ h
      · exact htN _ (hnext n _ _ ih).1 _ ξ h
  have hspec := fun n ↦ hnext n (recState next D.t F.height n).1
    (recState next D.t F.height n).2 (hNI n)
  refine ⟨recα next D.t F.height, recK next D.t F.height, fun n ↦ (hspec n).1,
    recK_strictMono next D.t F.height, fun n ↦ (hspec n).2.1, fun n ↦ (hspec n).2.2.1, ?_, ?_⟩
  · intro m n hmn ξ hp hm hn
    rcases lt_or_gt_of_ne hmn with h | h
    · exact (hspec n).2.2.2 ξ hn hp (t_subset_recState next D.t F.height h hm)
    · exact (hspec m).2.2.2 ξ hm hp (t_subset_recState next D.t F.height h hn)
  · intro m n hmn ξ hξ
    exact lt_recK next D.t F.height (t_subset_recState next D.t F.height hmn hξ)

end ChoiceData

/-- **Existence of the closure sets** (Balogh's Lemma 4.2 and Proposition 4.3, with countable
elementary submodels replaced by countable closures). -/
theorem exists_models {req : I → Request C} {ctrl : C → Ctrl C} {G : ℕ → Set (C × ℕ)}
    (hS : Setting req ctrl) (D : ChoiceData req ctrl G) : Nonempty (Models D) := by
  classical
  obtain ⟨c₀, -⟩ := hS.bounded ∅ countable_empty
  obtain ⟨M, hSM, hMc, hMcl⟩ := exists_countable_closed (fun n u ↦ D.opB n u ∪ D.opC n u)
    (fun n u ↦ (D.countable_opB n u).union (D.countable_opC n u))
    (S := range (Sum.inl ∘ D.ξs) ∪ {Sum.inr c₀})
    ((countable_range _).union (countable_singleton _))
  set MI : Set I := Sum.inl ⁻¹' M with hMI_def
  set MC : Set C := Sum.inr ⁻¹' M with hMC_def
  obtain ⟨N, hMN, hNc, hNcl⟩ := exists_countable_closed
    (fun n u ↦ D.opB n u ∪ opD req u ∪ D.opE MI n u)
    (fun n u ↦ ((D.countable_opB n u).union (countable_opD req u)).union
      (D.countable_opE MI n u)) hMc
  have hBM : ∀ k (u : Finset (I ⊕ C)), (u : Set _) ⊆ M → D.opB k u ⊆ M :=
    fun k u hu ↦ subset_union_left.trans (hMcl k u hu)
  have hCM : ∀ k (u : Finset (I ⊕ C)), (u : Set _) ⊆ M → D.opC k u ⊆ M :=
    fun k u hu ↦ subset_union_right.trans (hMcl k u hu)
  have hBN : ∀ k (u : Finset (I ⊕ C)), (u : Set _) ⊆ N → D.opB k u ⊆ N :=
    fun k u hu ↦ (subset_union_left.trans subset_union_left).trans (hNcl k u hu)
  have hDN : ∀ u : Finset (I ⊕ C), (u : Set _) ⊆ N → opD req u ⊆ N :=
    fun u hu ↦ (subset_union_right.trans subset_union_left).trans (hNcl 0 u hu)
  have hEN : ∀ k (u : Finset (I ⊕ C)), (u : Set _) ⊆ N → D.opE MI k u ⊆ N :=
    fun k u hu ↦ subset_union_right.trans (hNcl k u hu)
  have hMI : MI.Countable := hMc.preimage Sum.inl_injective
  refine ⟨{
    MI := MI
    NI := Sum.inl ⁻¹' N
    A := Sum.inr ⁻¹' N
    countable_A := hNc.preimage Sum.inr_injective
    countable_MI := hMI
    nonempty_A := ⟨c₀, hMN (hSM (Or.inr rfl))⟩
    ξs_mem := fun k ↦ hSM (Or.inl ⟨k, rfl⟩)
    MI_sub := fun ξ hξ ↦ hMN hξ
    t_sub := fun α hα k ξ hξ ↦ (D.opB_closed hBN hα k).1 ξ hξ
    K_col := fun α hα k y hy ↦ (D.opB_closed hBN hα k).2 y hy
    trace_inj := ?_
    reflect := ?_ }⟩
  · intro ξ hξ η hη hξA hηA htr
    by_contra hne
    have hreq : req ξ ≠ req η := by
      rcases lt_or_gt_of_ne hne with h | h
      · exact (((baloghFrame req ctrl).active_iff η).1 hηA).2.2 ξ h hξA
      · exact fun e ↦ (((baloghFrame req ctrl).active_iff ξ).1 hξA).2.2 η h hηA e.symm
    exact trace_ne_of_traceWit hreq (fun c hc ↦ opD_closed hDN hξ hη c hc) htr
  · intro β hβ
    refine D.reflect_of_step c₀ (fun α hα k ξ hξ ↦ (D.opB_closed hBN hα k).1 ξ hξ) β
      fun n k H hH ↦ D.exists_reflect_step (MC := MC) (NI := Sum.inl ⁻¹' N)
        (NC := Sum.inr ⁻¹' N) hMI
        (fun α hα k ξ hξ ↦ (D.opB_closed hBM hα k).1 ξ hξ)
        (fun s s₁ hs hs₁ k hcount α hα ↦ D.opC_closed hCM hs hs₁ k hcount α hα)
        (fun s s₁ Fs hs hs₁ hFs k h ↦ ?_) (fun hβM ↦ lt_irrefl _ (hβ n _ (hMN hβM))) k hH
    obtain ⟨α, hα, h⟩ := D.opE_closed hEN (fun ξ hξ ↦ hMN (hs ξ hξ)) hs₁ hFs k h
    exact ⟨α, hα, h⟩

end TopologyByExample.ScreenableDowker

end
end
end _Consolidated_012

-- Source: TbeOp0381/HomogExtend.lean
section _Consolidated_013

/-!
# The extension step of Balogh's Lemma 5.1

Let `x n = (α n, k n)` be a reflection into `A` of a sequence `β n` of columns above `A`, and let
`B n` be a downward closed set of stages (the stages "below the bound" for the `n`th term).
Suppose that at the stages of `R` lying in `B m` and `B n` the points `(β m, k m)` and
`(β n, k n)` lie on the same side. Then a stage lying in `B m` and `B n` and used by the
neighbourhoods of `x m` and `x n` gives the same index to both points (Claim 1 of the
exposition): family stages cannot be shared because of the heights, and shared binary stages lie
in the small model, where sides are transferred along the reflection. Hence the table assigning to
the trace of such a stage the index of the corresponding points is well defined (traces separate
stages), and a good column `γ` with control pair `(A, table)` exists. The key Claim 2: for every
`n`, the first `k n` points of the column `γ` lie in the pieces of `x n` at all stages of its
neighbourhood lying in `B n`. This is an induction along these stages, using the completeness of
the chosen neighbourhoods and the observation `mem_piece_of_pref_eq`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample.ScreenableDowker

variable {C I : Type} [LinearOrder C] [WellFoundedLT C] [LinearOrder I] [WellFoundedLT I]
variable {req : I → Request C} {ctrl : C → Ctrl C} {G : ℕ → Set (C × ℕ)}

namespace Models

variable {D : ChoiceData req ctrl G}

open Classical in
/-- The table of the control pair built from a reflection `x n = (α n, k n)` and bounds `B n`:
the trace of a stage of the neighbourhood of `x n` lying in `B n` gets the index of `x n` at
that stage. -/
def table (Mo : Models D) (α : ℕ → C) (k : ℕ → ℕ) (B : ℕ → Set I) :
    Request C → Option (Bool ⊕ C) := fun r ↦
  if h : ∃ p : ℕ × I, p.2 ∈ D.t (α p.1, k p.1) ∧ p.2 ∈ B p.1 ∧ trace Mo.A (req p.2) = r then
    (baloghFrame req ctrl).index h.choose.2 (α h.choose.1, k h.choose.1)
  else none

variable {Mo : Models D}

/-- The consistency hypothesis of the extension step: at the stages of `R` below both bounds,
the points `(β m, k m)` and `(β n, k n)` lie on the same side. -/
def Consistent (Mo : Models D) (β : ℕ → C) (k : ℕ → ℕ) (B : ℕ → Set I) : Prop :=
  ∀ m n ξ, ξ ∈ Mo.R → ξ ∈ B m → ξ ∈ B n →
    ((baloghFrame req ctrl).side ξ (β m, k m) ↔ (baloghFrame req ctrl).side ξ (β n, k n))

/-- **Claim 1.** A stage below both bounds used by the neighbourhoods of `x m` and `x n` gives
the same index to both points. -/
theorem IsRefl.index_eq {β α : ℕ → C} {k : ℕ → ℕ} (hr : Mo.IsRefl β α k) {B : ℕ → Set I}
    (hcons : Mo.Consistent β k B) {m n : ℕ} {ξ : I} (hm : ξ ∈ D.t (α m, k m)) (hBm : ξ ∈ B m)
    (hn : ξ ∈ D.t (α n, k n)) (hBn : ξ ∈ B n) :
    (baloghFrame req ctrl).index ξ (α m, k m) = (baloghFrame req ctrl).index ξ (α n, k n) := by
  rcases eq_or_ne m n with rfl | hmn
  · rfl
  rcases hrq : (baloghFrame req ctrl).req ξ with ⟨S₀, S₁⟩ | ⟨n', S⟩
  · have hp : (baloghFrame req ctrl).IsPair ξ := ⟨S₀, S₁, hrq⟩
    have hMI := hr.shared m n hmn ξ hp hm hn
    have hRξ : ξ ∈ Mo.R := ⟨hMI, hp, α m, hr.mem m, k m, hm⟩
    have hβm := (hr.t_iff m ξ hMI hp).2 hm
    have hβn := (hr.t_iff n ξ hMI hp).2 hn
    refine (baloghFrame req ctrl).index_eq_of_side_iff hp ?_
    exact (hr.side_iff m ξ hMI hp hβm).trans
      ((hcons m n ξ hRξ hBm hBn).trans (hr.side_iff n ξ hMI hp hβn).symm)
  · exfalso
    have key : ∀ a b, a < b → ξ ∈ D.t (α a, k a) → ξ ∈ D.t (α b, k b) → False := by
      intro a b hab ha hb
      have h₁ := hr.height a b hab ξ ha
      have h₂ := D.height_lt (α b, k b) ξ hb n' S hrq
      simp only [Frame.height, hrq] at h₁
      exact absurd h₂ (not_lt.2 h₁.le)
    rcases lt_or_gt_of_ne hmn with h | h
    · exact key m n h hm hn
    · exact key n m h hn hm

/-- The table reads off the index of `x n` at the stages of its neighbourhood below `B n`. -/
theorem IsRefl.table_eq {β α : ℕ → C} {k : ℕ → ℕ} (hr : Mo.IsRefl β α k) {B : ℕ → Set I}
    (hcons : Mo.Consistent β k B) {n : ℕ} {ξ : I} (hn : ξ ∈ D.t (α n, k n)) (hB : ξ ∈ B n) :
    Mo.table α k B (trace Mo.A (req ξ)) = (baloghFrame req ctrl).index ξ (α n, k n) := by
  have h : ∃ p : ℕ × I, p.2 ∈ D.t (α p.1, k p.1) ∧ p.2 ∈ B p.1 ∧
      trace Mo.A (req p.2) = trace Mo.A (req ξ) := ⟨(n, ξ), hn, hB, rfl⟩
  unfold table
  simp only [h, dite_true]
  obtain ⟨h₁, h₂, h₃⟩ := h.choose_spec
  have heq : h.choose.2 = ξ :=
    Mo.trace_inj _ (Mo.t_sub _ (hr.mem _) _ h₁) _ (Mo.t_sub _ (hr.mem n) _ hn)
      (D.active_t _ _ h₁) (D.active_t _ _ hn) h₃
  rw [heq] at h₁ h₂ ⊢
  exact hr.index_eq hcons h₁ h₂ hn hB

/-- The table has countable support. -/
theorem countable_table_support (α : ℕ → C) (k : ℕ → ℕ) (B : ℕ → Set I) :
    {r | Mo.table α k B r ≠ none}.Countable := by
  refine (Set.countable_iUnion fun n ↦ ((D.t (α n, k n)).finite_toSet.image
    (fun ξ ↦ trace Mo.A (req ξ))).countable).mono ?_
  intro r hr
  simp only [mem_ofPred_eq, table] at hr
  split_ifs at hr with h
  · obtain ⟨p, h₁, -, h₃⟩ := h
    exact mem_iUnion.2 ⟨p.1, p.2, h₁, h₃⟩
  · exact absurd rfl hr

/-- The table is supported on traces. -/
theorem trace_eq_of_table_ne_none {α : ℕ → C} {k : ℕ → ℕ} {B : ℕ → Set I} (r : Request C)
    (hr : Mo.table α k B r ≠ none) : trace Mo.A r = r := by
  simp only [table] at hr
  split_ifs at hr with h
  · obtain ⟨p, -, -, h₃⟩ := h
    rw [← h₃, trace_trace]
  · exact absurd rfl hr

/-- **The extension step (Claims 1 and 2).** Given a reflection `x n = (α n, k n)` of `β n`,
downward closed bounds `B n` and the consistency hypothesis, there is a good column `γ` whose
first `k n` points lie in the pieces of `x n` at all the stages of its neighbourhood in `B n`. -/
theorem exists_extend (hS : Setting req ctrl) {β α : ℕ → C} {k : ℕ → ℕ}
    (hr : Mo.IsRefl β α k) {B : ℕ → Set I} (hB : ∀ n, ∀ ξ ∈ B n, ∀ η < ξ, η ∈ B n)
    (hcons : Mo.Consistent β k B) :
    ∃ γ, Mo.Good γ ∧ ∀ n ξ, ξ ∈ D.t (α n, k n) → ξ ∈ B n → ∀ j < k n,
      (γ, j) ∈ (baloghFrame req ctrl).piece ξ (α n, k n) := by
  obtain ⟨β₀, hβ₀⟩ := hS.bounded Mo.A Mo.countable_A
  obtain ⟨γ, hγ, hctrl⟩ := hS.recurrent ⟨Mo.A, Mo.table α k B⟩ Mo.countable_A
    (countable_table_support α k B) trace_eq_of_table_ne_none β₀
  have hgood : Mo.Good γ := ⟨by rw [hctrl], fun a ha ↦ (hβ₀ a ha).trans hγ⟩
  refine ⟨γ, hgood, fun n ξ hξt hξB j hj ↦ ?_⟩
  induction ξ using WellFoundedLT.induction with
  | ind ξ IH =>
    have hnb : (γ, j) ∈ (baloghFrame req ctrl).nbhd ((D.t (α n, k n)).filter (· < ξ))
        (D.K (α n, k n)) (α n, k n) := by
      refine ⟨mem_iInter₂.2 fun η hη ↦ ?_, ?_, fun hK ↦ ?_⟩
      · obtain ⟨hηt, hηlt⟩ := Finset.mem_filter.1 hη
        exact IH η hηlt hηt (hB n ξ hξB η hηlt)
      · change j < k n + 1
        omega
      · exact lt_irrefl γ (hgood.2 γ (Mo.K_col (α n) (hr.mem n) (k n) (γ, j) hK))
    have htarget := D.complete (α n, k n) ξ hξt hnb
    refine mem_piece_of_pref_eq req ctrl htarget (fun n' S h ↦ ?_) ?_
    · have := D.height_lt (α n, k n) ξ hξt n' S h
      change j < n'
      change k n < n' at this
      omega
    · simp only [pref, hctrl]
      exact hr.table_eq hcons hξt hξB

/-- **Covering the new column.** If the first `k n` points of `γ` lie in the pieces of `x n` at
the stages of its neighbourhood in `B n`, then at a stage of `R` eventually in the bounds, the
first `k n` points of `γ` lie on the side of `(β n, k n)`, for all large `n`. -/
theorem side_iff_of_piece {β α : ℕ → C} {k : ℕ → ℕ} (hr : Mo.IsRefl β α k)
    (hβ : ∀ n, Mo.Good (β n)) {B : ℕ → Set I} {γ : C}
    (hpiece : ∀ n ξ, ξ ∈ D.t (α n, k n) → ξ ∈ B n → ∀ j < k n,
      (γ, j) ∈ (baloghFrame req ctrl).piece ξ (α n, k n))
    {ξ : I} (hξ : ξ ∈ Mo.R) {N : ℕ} (hN : ∀ n, N ≤ n → ξ ∈ B n) :
    ∃ n₀, ∀ n, n₀ ≤ n → ∀ j < k n,
      ((baloghFrame req ctrl).side ξ (γ, j) ↔ (baloghFrame req ctrl).side ξ (β n, k n)) := by
  obtain ⟨hMI, hp, hex⟩ := hξ
  obtain ⟨k₁, hk₁⟩ := D.uniform_mem Mo.A ξ hex hp
  refine ⟨max N k₁, fun n hn j hj ↦ ?_⟩
  have hkn : n ≤ k n := hr.mono.id_le n
  have hβt : ξ ∈ D.t (β n, k n) :=
    hk₁ (β n) (hβ n).1 (hβ n).2 (k n) (by omega)
  have hαt : ξ ∈ D.t (α n, k n) := (hr.t_iff n ξ hMI hp).1 hβt
  have h := hpiece n ξ hαt (hN n (by omega)) j hj
  rw [(baloghFrame req ctrl).mem_piece_iff_side hp] at h
  exact h.trans (hr.side_iff n ξ hMI hp hβt)

end Models

end TopologyByExample.ScreenableDowker

end
end
end _Consolidated_013

-- Source: TbeOp0381/Homog.lean
section _Consolidated_014

/-!
# Balogh's Lemma 5.1: a homogeneous column, and the intersection of the `G k`

Given choice data `D` and models `Mo` for open sets `G k ⊇ (W k)ᶜ` in Balogh's space, we find a
good column (above `A`, with control pair on `A`) that is homogeneous at every stage of `R`.
Since the stages `ξs k` serving the covers `(W k, G k)` belong to `R`, and the point `(γ, k)` of
such a column lies outside `W k`, the whole column lies in the second piece at `ξs k`, which
refines `G k`. Hence `⋂ k, G k` is nonempty: this is the step showing that Balogh's space is not
countably metacompact.

The homogeneous column is obtained from the extension step (`Models.exists_extend`) applied in two
ways: to a constant sequence, after passing to a subsequence along which the side at the first
non-homogeneous stage is constant (successor step), and to an increasing sequence (limit step).
The resulting order on good columns, along which the first non-homogeneous stage strictly
increases, has a maximal element by Zorn's lemma, since its chains are countable.

## Main results

* `TopologyByExample.ScreenableDowker.Models.exists_good_Θ_eq_top`: Lemma 5.1.
* `TopologyByExample.ScreenableDowker.nonempty_iInter_of_models`: the open sets `G k` have
  nonempty intersection.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample.ScreenableDowker

variable {C I : Type} [LinearOrder C] [WellFoundedLT C] [LinearOrder I] [WellFoundedLT I]

namespace Models

variable {req : I → Request C} {ctrl : C → Ctrl C} {G : ℕ → Set (C × ℕ)}
variable {D : ChoiceData req ctrl G} {Mo : Models D}

/-- The relation of the construction: `Θ` strictly increases, and the columns agree at the stages
of `R` below `Θ γ` (coherence). -/
def Step (Mo : Models D) (γ γ' : C) : Prop :=
  Mo.Θ γ < Mo.Θ γ' ∧
    ∀ ξ ∈ Mo.R, (ξ : WithTop I) < Mo.Θ γ → (baloghFrame req ctrl).Agree ξ γ γ'

/-- The relation `Step` is transitive. -/
theorem Step.trans {a b c : C} (h₁ : Mo.Step a b) (h₂ : Mo.Step b c) : Mo.Step a c :=
  ⟨h₁.1.trans h₂.1, fun ξ hξ hlt ↦ (h₁.2 ξ hξ hlt).trans (h₂.2 ξ hξ (hlt.trans h₁.1))⟩

/-- Good columns exist. -/
theorem exists_good (hS : Setting req ctrl) : ∃ γ, Mo.Good γ := by
  obtain ⟨β₀, hβ₀⟩ := hS.bounded Mo.A Mo.countable_A
  obtain ⟨γ, hγ, hctrl⟩ :=
    hS.recurrent ⟨Mo.A, fun _ ↦ none⟩ Mo.countable_A (by simp) (by simp) β₀
  exact ⟨γ, by rw [hctrl], fun a ha ↦ (hβ₀ a ha).trans hγ⟩

/-- **Successor step** (Claims 1–5 of the exposition). A good column that is not homogeneous at
some stage of `R` has a `Step`-successor. -/
theorem exists_step_of_ne_top (hS : Setting req ctrl) {γ : C} (hγ : Mo.Good γ)
    (hΘ : Mo.Θ γ ≠ ⊤) : ∃ γ', Mo.Good γ' ∧ Mo.Step γ γ' := by
  obtain ⟨θ, hθ, -, -⟩ := Mo.Θ_mem hΘ
  obtain ⟨α, k, hr⟩ := Mo.exists_isRefl (fun _ ↦ γ) (fun _ ↦ hγ.2)
  obtain ⟨φ, hφ, -, hφP⟩ :=
    exists_strictMono_iff (fun n ↦ (baloghFrame req ctrl).side θ (γ, k n)) 0
  have hr' := hr.comp hφ
  let B : ℕ → Set I := fun _ ↦ Iic θ
  have hB : ∀ n, ∀ ξ ∈ B n, ∀ η < ξ, η ∈ B n := fun _ _ hξ _ hη ↦
    (hη.le.trans hξ : _ ≤ θ)
  have hlow : ∀ ξ ∈ Mo.R, ξ < θ → (baloghFrame req ctrl).Hom ξ γ := fun ξ hξR hlt ↦
    Mo.hom_of_lt_Θ hξR (hθ ▸ WithTop.coe_lt_coe.2 hlt)
  have hcons : Mo.Consistent ((fun _ ↦ γ) ∘ φ) (k ∘ φ) B := by
    intro m n ξ hξR hξm _
    rcases (hξm : ξ ≤ θ).lt_or_eq with hlt | rfl
    · exact hlow ξ hξR hlt _ _
    · exact hφP m n
  obtain ⟨γ', hγ', hpiece⟩ := Mo.exists_extend hS hr' hB hcons
  have key : ∀ ξ ∈ Mo.R, ξ ≤ θ → ∀ j, ∃ n, ((baloghFrame req ctrl).side ξ (γ', j) ↔
      (baloghFrame req ctrl).side ξ (γ, k (φ n))) := by
    intro ξ hξR hξθ j
    obtain ⟨n₀, hn₀⟩ :=
      side_iff_of_piece hr' (fun _ ↦ hγ) hpiece hξR (N := 0) (fun _ _ ↦ hξθ)
    have hkn : n₀ + j + 1 ≤ k (φ (n₀ + j + 1)) := hr'.mono.id_le (n₀ + j + 1)
    exact ⟨n₀ + j + 1, hn₀ (n₀ + j + 1) (by omega) j (by change j < k (φ _); omega)⟩
  have hhom : ∀ ξ ∈ Mo.R, ξ ≤ θ → (baloghFrame req ctrl).Hom ξ γ' := by
    intro ξ hξR hξθ j j'
    obtain ⟨n, hn⟩ := key ξ hξR hξθ j
    obtain ⟨n', hn'⟩ := key ξ hξR hξθ j'
    rw [hn, hn']
    rcases hξθ.lt_or_eq with hlt | rfl
    · exact hlow ξ hξR hlt _ _
    · exact hφP n n'
  refine ⟨γ', hγ', ?_, ?_⟩
  · rw [hθ]
    exact Mo.lt_Θ hhom
  · intro ξ hξR hlt j
    have hlt' : ξ < θ := WithTop.coe_lt_coe.1 (hθ ▸ hlt)
    obtain ⟨n, hn⟩ := key ξ hξR hlt'.le j
    rw [hn]
    exact hlow ξ hξR hlt' _ _

/-- **Limit step** (Claims 1′–5′ of the exposition). A `Step`-increasing sequence of good columns
has a good `Step`-upper bound. -/
theorem exists_ub_of_step (hS : Setting req ctrl) (s : ℕ → C) (hs : ∀ n, Mo.Good (s n))
    (hstep : ∀ n, Mo.Step (s n) (s (n + 1))) : ∃ γ', Mo.Good γ' ∧ ∀ n, Mo.Step (s n) γ' := by
  have hlt : ∀ m n, m < n → Mo.Step (s m) (s n) := by
    intro m n hmn
    induction n with
    | zero => omega
    | succ n ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.1 hmn with h | rfl
      · exact (ih h).trans (hstep n)
      · exact hstep m
  have hmono : ∀ m n, m ≤ n → Mo.Θ (s m) ≤ Mo.Θ (s n) := fun m n h ↦
    h.lt_or_eq.elim (fun h ↦ (hlt m n h).1.le) (fun h ↦ h ▸ le_rfl)
  obtain ⟨α, k, hr⟩ := Mo.exists_isRefl s (fun n ↦ (hs n).2)
  let B : ℕ → Set I := fun n ↦ {ξ | (ξ : WithTop I) < Mo.Θ (s n)}
  have hB : ∀ n, ∀ ξ ∈ B n, ∀ η < ξ, η ∈ B n := fun _ _ hξ _ hη ↦
    (WithTop.coe_lt_coe.2 hη).trans hξ
  have hagree : ∀ m n, m ≤ n → ∀ ξ ∈ Mo.R, (ξ : WithTop I) < Mo.Θ (s m) → ∀ j j',
      ((baloghFrame req ctrl).side ξ (s n, j) ↔ (baloghFrame req ctrl).side ξ (s m, j')) := by
    intro m n hmn ξ hξR hξ j j'
    rcases hmn.lt_or_eq with h | rfl
    · exact ((hlt m n h).2 ξ hξR hξ j).symm.trans (Mo.hom_of_lt_Θ hξR hξ j j')
    · exact Mo.hom_of_lt_Θ hξR hξ j j'
  have hcons : Mo.Consistent s k B := by
    intro m n ξ hξR hξm hξn
    rcases le_total m n with h | h
    · exact (hagree m n h ξ hξR hξm _ _).symm
    · exact hagree n m h ξ hξR hξn _ _
  obtain ⟨γ', hγ', hpiece⟩ := Mo.exists_extend hS hr hB hcons
  have key : ∀ m, ∀ ξ ∈ Mo.R, (ξ : WithTop I) < Mo.Θ (s m) → ∀ j,
      ((baloghFrame req ctrl).side ξ (γ', j) ↔ (baloghFrame req ctrl).side ξ (s m, j)) := by
    intro m ξ hξR hξ j
    obtain ⟨n₀, hn₀⟩ := side_iff_of_piece hr hs hpiece hξR (N := m)
      (fun n hn ↦ lt_of_lt_of_le hξ (hmono m n hn))
    have hkn : n₀ + m + j + 1 ≤ k (n₀ + m + j + 1) := hr.mono.id_le _
    exact (hn₀ (n₀ + m + j + 1) (by omega) j (by omega)).trans
      (hagree m (n₀ + m + j + 1) (by omega) ξ hξR hξ _ _)
  refine ⟨γ', hγ', fun m ↦ ⟨?_, fun ξ hξR hξ j ↦ (key m ξ hξR hξ j).symm⟩⟩
  refine (hlt m (m + 1) (by omega)).1.trans_le (Mo.le_Θ fun ξ hξR hξ j j' ↦ ?_)
  rw [key (m + 1) ξ hξR hξ j, key (m + 1) ξ hξR hξ j']
  exact Mo.hom_of_lt_Θ hξR hξ j j'

/-- **Balogh's Lemma 5.1.** Some good column is homogeneous at every stage of `R`. -/
theorem exists_good_Θ_eq_top (hS : Setting req ctrl) : ∃ γ, Mo.Good γ ∧ Mo.Θ γ = ⊤ := by
  obtain ⟨γ₀, hγ₀⟩ := exists_good (Mo := Mo) hS
  have : Nonempty {γ // Mo.Good γ} := ⟨⟨γ₀, hγ₀⟩⟩
  obtain ⟨⟨γ, hγ⟩, h⟩ := exists_eq_top_of_extend (X := {γ // Mo.Good γ})
    (fun a b ↦ Mo.Step a.val b.val) (fun h₁ h₂ ↦ h₁.trans h₂) (fun a ↦ Mo.Θ a.val)
    (fun h ↦ h.1) Mo.R Mo.countable_R
    (fun a ha ↦ by
      obtain ⟨ξ, h₁, h₂, -⟩ := Mo.Θ_mem ha
      exact ⟨ξ, h₂, h₁⟩)
    (fun a ha ↦ by
      obtain ⟨γ', h₁, h₂⟩ := exists_step_of_ne_top hS a.prop ha
      exact ⟨⟨γ', h₁⟩, h₂⟩)
    (fun s hs ↦ by
      obtain ⟨γ', h₁, h₂⟩ := exists_ub_of_step hS (fun n ↦ (s n).val) (fun n ↦ (s n).prop) hs
      exact ⟨⟨γ', h₁⟩, h₂⟩)
  exact ⟨γ, hγ, h⟩

end Models

/-- **The open sets `G k` have nonempty intersection.** Given choice data and models for them,
the whole column of an `R`-homogeneous good column lies in every `G k`. -/
theorem nonempty_iInter_of_models {req : I → Request C} {ctrl : C → Ctrl C}
    {G : ℕ → Set (C × ℕ)} (hS : Setting req ctrl) (D : ChoiceData req ctrl G) (Mo : Models D) :
    (⋂ k, G k).Nonempty := by
  obtain ⟨γ, -, hΘ⟩ := Mo.exists_good_Θ_eq_top hS
  refine ⟨(γ, 0), mem_iInter.2 fun k ↦ ?_⟩
  obtain ⟨α, hα⟩ := Mo.nonempty_A
  have hp : (baloghFrame req ctrl).IsPair (D.ξs k) := ⟨_, _, D.req_ξs k⟩
  have hR : D.ξs k ∈ Mo.R := ⟨Mo.ξs_mem k, hp, α, hα, k, D.ξs_mem (α, k) k le_rfl⟩
  have hhom := Mo.hom_of_Θ_eq_top hΘ hR
  have hv : W k ∪ G k = univ := by
    have h := ((baloghFrame req ctrl).active_iff _).1 (D.active_ξs k) |>.1
    rw [show (baloghFrame req ctrl).req (D.ξs k) = _ from D.req_ξs k] at h
    exact h
  have hside := (baloghFrame req ctrl).side_iff_of_req (ξ := D.ξs k) (D.req_ξs k)
  have h₁ : (baloghFrame req ctrl).side (D.ξs k) (γ, k) :=
    (hside _).2 (Or.inr fun h ↦ lt_irrefl k h)
  exact (baloghFrame req ctrl).pairPiece_subset hv _ ((hside _).1 ((hhom k 0).1 h₁))

end TopologyByExample.ScreenableDowker

end
end
end _Consolidated_014

-- Source: TbeOp0381/Balogh.lean
section _Consolidated_015

/-!
# Balogh's screenable Dowker space

Balogh's space is the space of the frame on `𝔠 × ℕ` whose requests are listed along `2 ^ 𝔠`
stages and whose preferences are read off from control pairs listed along `𝔠`. It is `T₁`,
normal and screenable, and the levels `W n` form an increasing open cover such that open sets
`G n ⊇ (W n)ᶜ` always have a common point (the property used to show that the space is not
countably metacompact). The construction and the proof follow P. Nyikos's exposition of
Balogh's example (see `TopologyByExample.OpenProblems.Solutions.TbeOp0381` for sources).

## Main results

* `TopologyByExample.ScreenableDowker.exists_screenable_dowker`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.ScreenableDowker

/-- **Balogh.** There is a normal, `T₁`, screenable space with an increasing open cover `W n` such
that open sets containing the complements `(W n)ᶜ` always have a common point. -/
theorem exists_screenable_dowker :
    ∃ (X : Type) (_ : TopologicalSpace X) (W : ℕ → Set X), NormalSpace X ∧ T1Space X ∧
      OpenProblems.IsScreenable X ∧ (∀ n, IsOpen (W n)) ∧ Monotone W ∧ ⋃ n, W n = univ ∧
      ∀ G : ℕ → Set X, (∀ n, IsOpen (G n)) → (∀ n, (W n)ᶜ ⊆ G n) → (⋂ n, G n).Nonempty := by
  obtain ⟨req, ctrl, hS⟩ := exists_setting
  set F := baloghFrame req ctrl
  refine ⟨F.Space, inferInstance, fun n ↦ (W n : Set (Col × ℕ)), F.normalSpace hS.good,
    inferInstance, F.isScreenable hS.good, fun n ↦ F.isOpen_W n, ?_, ?_, ?_⟩
  · intro m n hmn x hx
    exact lt_of_lt_of_le hx hmn
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨x.2 + 1, Nat.lt_succ_self x.2⟩
  · intro G hGo hG
    obtain ⟨D⟩ := exists_choiceData hS G hGo hG
    obtain ⟨Mo⟩ := exists_models hS D
    exact nonempty_iInter_of_models hS D Mo

end TopologyByExample.ScreenableDowker

end
end _Consolidated_015
