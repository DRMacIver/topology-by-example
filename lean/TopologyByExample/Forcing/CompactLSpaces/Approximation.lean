/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiFull.Late
public import TopologyByExample.Forcing.OstaszewskiModels.Runs
public import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.OstaszewskiFull.Usable
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Approximation systems on countable ordinals

An approximation system in a model of set theory consists of a set `O` of objects, a countable set
`J` of labels, and two relations between objects and pairs `(β, t)` of a countable ordinal and a
label. An object may approximate `(β, t)`, or it may pass through `(β, t)`. Only countably many
objects approximate a given pair. An ordinal `β` is good for a set `E` of objects if for each `t`
such that a member of `E` passes through `(β, t)` some member of `E` approximates `(β, t)`.
The system is tight if each set of objects has a good countable ordinal.

* `IsApprox.reflect`: approximating members can be found in countable elementary submodels.
* `isTight_extend`: a criterion for tightness in a generic extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Approximation

open TransitiveModel PPointLimit TreePoset Runs SubOstaszewski

/-- An approximation system in `V`. The objects are the members of `O` and the labels those of `J`.
The triples `(o, β, t)` in `L` say that `o` approximates `(β, t)`, and those in `R` that `o` passes
through `(β, t)`. The set `C` of pairs `(γ, o)` lists countably many objects for each `γ`. -/
structure IsApprox (V : Set ZFSet.{u}) [TransitiveModel V] (J O C L R : ZFSet.{u}) : Prop where
  label_mem : J ∈ V
  label_countable : IsCountableIn V J
  obj_mem : O ∈ V
  list_mem : C ∈ V
  left_mem : L ∈ V
  right_mem : R ∈ V
  list_countable : ∀ γ ∈ aleph1In V, IsCountableIn V (ZFSet.sep (fun o ↦ ZFSet.pair γ o ∈ C) O)
  low : ∀ o ∈ O, ∀ β ∈ aleph1In V, ∀ t ∈ J, Tr L o β t → ∃ γ ∈ β, ZFSet.pair γ o ∈ C
  restrict : ∀ β ∈ aleph1In V, ∀ β' ∈ β, ∀ t ∈ J, ∃ t' ∈ J,
    (∀ o ∈ O, Tr R o β t → Tr R o β' t') ∧ ∀ o ∈ O, Tr L o β' t' → Tr L o β t

/-- If a member of `E` passes through `(β, t)`, then some member of `E` approximates it. -/
@[expose] def IsGood (J L R E β : ZFSet.{u}) : Prop :=
  ∀ t ∈ J, (∃ o ∈ E, Tr R o β t) → ∃ o ∈ E, Tr L o β t

/-- Each set of objects has a good countable ordinal. -/
@[expose] def IsTight (V : Set ZFSet.{u}) [TransitiveModel V] (J O L R : ZFSet.{u}) : Prop :=
  ∀ E ∈ V, E ⊆ O → ∃ β ∈ aleph1In V, IsGood J L R E β

/-- Triples in a set of the model form a definable relation. -/
theorem definable_tr {V : Set ZFSet.{u}} [TransitiveModel V] {T : ZFSet.{u}} (hT : T ∈ V) :
    Definable3 V (Tr T) :=
  ((delta0_tr 3 0 1 2).toDefinable3 (M := V) [T] (by simp [hT])).of_iff fun _ _ ↦ Iff.rfl

theorem delta0_isGood (J L R E β : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ IsGood (ρ J) (ρ L) (ρ R) (ρ E) (ρ β) :=
  .ball J ((PureDelta0.bex (E + 1) (delta0_tr (R + 2) 0 (β + 2) 1)).imp
    (.bex (E + 1) (delta0_tr (L + 2) 0 (β + 2) 1)))

section Model

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J O C L R E K θ β β' t : ZFSet.{u}}

/-- Larger ordinals are good as well. -/
theorem IsApprox.isGood_mono (h : IsApprox V J O C L R) (hE : E ⊆ O) (hβ : β ∈ aleph1In V)
    (hβ' : β' ∈ β) (hg : IsGood J L R E β') : IsGood J L R E β := by
  rintro t ht ⟨o, ho, hR⟩
  obtain ⟨t', ht', h1, h2⟩ := h.restrict β hβ β' hβ' t ht
  obtain ⟨o', ho', hL⟩ := hg t' ht' ⟨o, ho, h1 o (hE ho) hR⟩
  exact ⟨o', ho', h2 o' (hE ho') hL⟩

/-- A model of larger height with the same `ω₁` keeps an approximation system. -/
theorem IsApprox.mono {W : Set ZFSet.{u}} [TransitiveModel W] (h : IsApprox V J O C L R)
    (hs : V ⊆ W) (h1 : aleph1In W = aleph1In V) : IsApprox W J O C L R where
  label_mem := hs h.label_mem
  label_countable := h.label_countable.imp fun _ h ↦ ⟨hs h.1, h.2⟩
  obj_mem := hs h.obj_mem
  list_mem := hs h.list_mem
  left_mem := hs h.left_mem
  right_mem := hs h.right_mem
  list_countable γ hγ := (h.list_countable γ (h1 ▸ hγ)).imp fun _ h ↦ ⟨hs h.1, h.2⟩
  low o ho β hβ := h.low o ho β (h1 ▸ hβ)
  restrict β hβ := h.restrict β (h1 ▸ hβ)

/-- A tight system has good ordinals in countable elementary submodels. -/
theorem exists_good_mem (hK : Model V θ K) (hJ : J ∈ K) (hL : L ∈ K) (hR : R ∈ K) (hE : E ∈ K)
    (h : ∃ β ∈ aleph1In V, IsGood J L R E β) :
    ∃ β ∈ Model.height V K, IsGood J L R E β := by
  obtain ⟨β, hβK, hβ, hg⟩ := hK.witness (hK.aleph1 hJ) (P := IsGood J L R E)
    (delta0_isGood 1 2 3 4 0) [J, L, R, E] (by simp [hJ, hL, hR, hE]) (fun _ _ ↦ Iff.rfl) h
  exact ⟨β, mem_height hβK hβ, hg⟩

/-- The objects approximating a pair at the height of a submodel, or below it, are in the
submodel. -/
theorem IsApprox.mem_model (h : IsApprox V J O C L R) (hK : Model V θ K) (hO : O ∈ K) (hC : C ∈ K)
    {o : ZFSet.{u}} (ho : o ∈ O) (hβ : β ∈ aleph1In V) (hβK : β ⊆ Model.height V K) (ht : t ∈ J)
    (hL : Tr L o β t) : o ∈ K := by
  obtain ⟨γ, hγ, hγo⟩ := h.low o ho β hβ t ht hL
  obtain ⟨hγK, hγ1⟩ := ZFSet.mem_inter.mp (hβK hγ)
  exact hK.countable_subset (hK.section_mem hO hC hγK) (h.list_countable γ hγ1)
    (ZFSet.mem_sep.mpr ⟨ho, hγo⟩)

/-- **Reflection.** Let `E` belong to a countable elementary submodel of height `δ`. If a member
of `E` passes through `(δ, t)`, then a member of `E` in the submodel approximates `(δ, t)`. -/
theorem IsApprox.reflect (h : IsApprox V J O C L R) (hK : Model V θ K) (hJ : J ∈ K) (hO : O ∈ K)
    (hC : C ∈ K) (hL : L ∈ K) (hR : R ∈ K) (hE : E ∈ K) (hEO : E ⊆ O)
    (hg : ∃ β ∈ aleph1In V, IsGood J L R E β) (ht : t ∈ J)
    (hp : ∃ o ∈ E, Tr R o (Model.height V K) t) :
    ∃ o ∈ E, o ∈ K ∧ Tr L o (Model.height V K) t := by
  obtain ⟨β, hβ, hg⟩ := exists_good_mem hK hJ hL hR hE hg
  obtain ⟨o, ho, h'⟩ := h.isGood_mono hEO hK.height_mem hβ hg t ht hp
  exact ⟨o, ho, h.mem_model hK hO hC (hEO ho) hK.height_mem (fun _ h ↦ h) ht h', h'⟩

end Model

/-! ### A criterion for generic extensions -/

variable {M : CTM.{u}} {J O C L R : ZFSet.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- The condition `s` puts an object which approximates `(β, t)` into the set given by the table
`D`, or no condition below `s` puts an object which passes through `(β, t)` into it. -/
@[expose] def Decides {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (O L R D β t s : ZFSet.{u}) : Prop :=
  (∃ o ∈ O, Tr L o β t ∧ ZFSet.pair s o ∈ D) ∨
    ∀ r, Q.Le r s → ∀ o ∈ O, Tr R o β t → ZFSet.pair r o ∉ D

/-- Conditions below `q` decide all labels at `β`. -/
@[expose] def Settles {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (J O L R D β q : ZFSet.{u}) : Prop :=
  ∀ t ∈ J, ∀ r, Q.Le r q → ∃ s, Q.Le s r ∧ Decides Q O L R D β t s

/-- A decision is kept by stronger conditions. -/
theorem Decides.mono {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {D β t s s' : ZFSet.{u}} (hD : IsFamily Q O D) (h : Decides Q O L R D β t s)
    (hs : Q.Le s' s) : Decides Q O L R D β t s' :=
  h.imp (fun ⟨o, ho, h1, h2⟩ ↦ ⟨o, ho, h1, hD.down h2 hs⟩) fun h r hr ↦ h r (hr.trans hs)

/-- **Criterion.** If below each condition there is one which settles a countable ordinal, for each
named set of objects, then the system is tight in the extension. -/
theorem isTight_extend (h : IsApprox M.carrier J O C L R) (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (hs : ∀ D, IsFamily P O D → ∀ p ∈ P.P, ∃ q, P.Le q p ∧ ∃ β ∈ aleph1In M.carrier,
      Settles P J O L R D β q) : IsTight (M.extend P hG).carrier J O L R := by
  intro E hE hEO
  obtain ⟨D, hD, hDE⟩ := exists_isFamily h.obj_mem hG hE hEO
  have hDm := hD.mem
  have hP := P.P_mem
  have hle := definable_le P
  have hL := definable_tr h.left_mem
  have hR := definable_tr h.right_mem
  have hJ := h.label_mem
  have hO := h.obj_mem
  have hW := aleph1In_mem (M := M.carrier)
  obtain ⟨q, hq, ⟨β, hβ, hs⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ ∃ β ∈ aleph1In M.carrier, ∀ t ∈ J, ∀ r ∈ P.P, P.Le r q →
      ∃ s ∈ P.P, P.Le s r ∧ ((∃ o ∈ O, Tr L o β t ∧ ZFSet.pair s o ∈ D) ∨
        ∀ r ∈ P.P, P.Le r s → ∀ o ∈ O, Tr R o β t → ZFSet.pair r o ∉ D))
    (by zfdef [hle, hL, hR]) fun r hr _ ↦ by
      obtain ⟨q, hq, β, hβ, h⟩ := hs D hD r hr
      refine ⟨q, hq.mem_left, hq, β, hβ, fun t ht r _ hr ↦ ?_⟩
      obtain ⟨s, hs, h⟩ := h t ht r hr
      exact ⟨s, hs.mem_left, hs, h.imp_right fun h r _ ↦ h r⟩
  refine ⟨β, h1 ▸ hβ, fun t ht ⟨o, ho, ho'⟩ ↦ ?_⟩
  have hβM := trans hW hβ
  have htM := trans hJ ht
  obtain ⟨p, hp, hpo⟩ := (hDE o).mp ho
  obtain ⟨s, hsG, h', -⟩ := hG.meets_definable_denseBelow hq
    (Q := fun s ↦ (∃ o ∈ O, Tr L o β t ∧ ZFSet.pair s o ∈ D) ∨
        ∀ r ∈ P.P, P.Le r s → ∀ o ∈ O, Tr R o β t → ZFSet.pair r o ∉ D)
    (by zfdef [hle, hL, hR]) fun r hr hrq ↦ hs t ht r hr hrq
  rcases h' with ⟨o', ho', h1, h2⟩ | h'
  · exact ⟨o', (hDE o').mpr ⟨s, hsG, h2⟩, h1⟩
  · obtain ⟨r, hr, hrs, hrp⟩ := hG.directed hsG hp
    exact (h' r (hG.subset hr) hrs o (hEO ho) ho' (hD.down hpo hrp)).elim

end TopologyByExample.Forcing.Approximation
