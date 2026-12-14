/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.HereditarySeparability
public import TopologyByExample.Theorems.HereditaryCovering

/-!
# The countable ordinals in the Cantor set, refined by initial segments

Since `ℵ₁ ≤ 𝔠`, the set `ω₁` of countable ordinals injects into the Cantor set `ℕ → Bool`. Give
`ω₁` the coarsest topology that makes this injection continuous and makes every initial segment
`{β | β ≤ α}` open: the infimum of the topology induced from the Cantor set and the lower set
topology of the well order. A neighbourhood base of `α` consists of the sets `V ∩ {β | β ≤ α}`
with `V` a Cantor neighbourhood of `α`.

The resulting space is submetrizable and totally separated, because it refines a subspace of the
Cantor set. It is hereditarily separable: given a set `S`, choose a countable `E ⊆ S` that is dense
in `S` for the Cantor topology and a countable ordinal `γ` above `E`; then the countable set
`S ∩ {β | β ≤ γ}` is dense in `S`, since a basic neighbourhood `V ∩ {β | β ≤ s}` of a point
`s > γ` of `S` contains a point of `E ∩ V`. It is not Lindelöf, since the countable initial
segments form an open cover of an uncountable set, and so it is not metacompact, a separable
metacompact space being Lindelöf.

## Main definitions

* `TopologyByExample.OmegaOneInitialCantor`: the space, a type synonym of
  `TopologyByExample.OmegaOne`.
* `TopologyByExample.OmegaOneInitialCantor.code`: the chosen injection into `ℕ → Bool`.

## Main statements

The first two are stated for an arbitrary order, with the topology to be refined as a parameter.

* `TopologyByExample.hereditarilySeparableSpace_inf_lowerSet`: refining a hereditarily separable
  topology on a linear order by the lower set topology keeps it hereditarily separable, provided
  initial segments are countable and countable sets are bounded above.
* `TopologyByExample.not_lindelofSpace_of_le_lowerSet`: a topology on an uncountable preorder in
  which the initial segments `Set.Iic a` are open and countable is not Lindelöf.
* Instances `SubmetrizableSpace`, `TotallySeparatedSpace` and `HereditarilySeparableSpace` for
  `OmegaOneInitialCantor`, and `TopologyByExample.OmegaOneInitialCantor.not_lindelofSpace`,
  `TopologyByExample.OmegaOneInitialCantor.not_metacompactSpace`.

## Tags

countable ordinals, Cantor set, lower set topology, hereditarily separable, submetrizable

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample

universe u

/-! ### Refining a topology by initial segments -/

section LowerSet

variable {α : Type u}

/-- In the lower set topology the neighbourhood filter of `a` is the principal filter of the
initial segment `Set.Iic a`. -/
theorem nhds_lowerSet [Preorder α] (a : α) : @nhds α (Topology.lowerSet α) a = 𝓟 (Iic a) :=
  letI : TopologicalSpace α := Topology.lowerSet α
  haveI : Topology.IsLowerSet α := ⟨rfl⟩
  Topology.IsLowerSet.nhds_eq_principal_Iic a

/-- Neighbourhoods of `a` in the refinement of a topology `t` by the lower set topology: the sets
that contain `V ∩ Set.Iic a` for some `t`-neighbourhood `V` of `a`. -/
theorem mem_nhds_inf_lowerSet_iff [Preorder α] {t : TopologicalSpace α} {a : α} {N : Set α} :
    N ∈ @nhds α (t ⊓ Topology.lowerSet α) a ↔ {x | x ≤ a → x ∈ N} ∈ @nhds α t a := by
  rw [nhds_inf, nhds_lowerSet]
  exact mem_inf_principal

/-- Refining a hereditarily separable topology on a linear order by the lower set topology keeps
it hereditarily separable, if every initial segment `Set.Iic a` is countable and every countable
set is bounded above. -/
theorem hereditarilySeparableSpace_inf_lowerSet [LinearOrder α] [t : TopologicalSpace α]
    [HereditarilySeparableSpace α] (hbdd : ∀ s : Set α, s.Countable → BddAbove s)
    (hIic : ∀ a : α, (Iic a).Countable) :
    @HereditarilySeparableSpace α (t ⊓ Topology.lowerSet α) := by
  refine @HereditarilySeparableSpace.mk α (t ⊓ Topology.lowerSet α) fun S ↦ ?_
  obtain ⟨E, hES, hEc, hSE⟩ := HereditarilySeparableSpace.exists_countable_subset_closure S
  obtain ⟨γ, hγ⟩ := hbdd E hEc
  refine @separableSpace_coe_of_subset_closure α (t ⊓ Topology.lowerSet α) S (S ∩ Iic γ)
    ((hIic γ).mono inter_subset_right) inter_subset_left fun s hs ↦ ?_
  refine (@mem_closure_iff_nhds α (t ⊓ Topology.lowerSet α) _ _).2 fun N hN ↦ ?_
  rw [mem_nhds_inf_lowerSet_iff] at hN
  rcases le_or_gt s γ with hsγ | hγs
  · exact ⟨s, mem_of_mem_nhds hN le_rfl, hs, hsγ⟩
  · obtain ⟨e, he, heE⟩ := mem_closure_iff_nhds.1 (hSE hs) _ hN
    exact ⟨e, he ((hγ heE).trans hγs.le), hES heE, hγ heE⟩

/-- A topology on an uncountable preorder in which every initial segment `Set.Iic a` is open and
countable is not Lindelöf: the initial segments form an open cover with no countable subcover. -/
theorem not_lindelofSpace_of_le_lowerSet [Preorder α] [Uncountable α] [t : TopologicalSpace α]
    (hle : t ≤ Topology.lowerSet α) (hIic : ∀ a : α, (Iic a).Countable) : ¬LindelofSpace α := by
  intro h
  have hopen : ∀ a : α, IsOpen (Iic a) := fun a ↦ hle _ (IsLowerSet.Iic a)
  obtain ⟨r, hrc, hr⟩ := isLindelof_univ.elim_countable_subcover (fun a : α ↦ Iic a) hopen
    fun a _ ↦ mem_iUnion.2 ⟨a, le_rfl⟩
  exact not_countable (countable_univ_iff.1 ((hrc.biUnion fun a _ ↦ hIic a).mono hr))

end LowerSet

/-! ### The space -/

/-- The countable ordinals, with the topology generated by a copy of the subspace topology of the
Cantor set and the initial segments. A type synonym of `OmegaOne`, which carries the order
topology. -/
def OmegaOneInitialCantor : Type := OmegaOne

namespace OmegaOneInitialCantor

noncomputable instance : LinearOrder OmegaOneInitialCantor := inferInstanceAs (LinearOrder OmegaOne)

instance : Uncountable OmegaOneInitialCantor := inferInstanceAs (Uncountable OmegaOne)

/-- Initial segments are countable. -/
theorem countable_Iic (a : OmegaOneInitialCantor) : (Iic a).Countable := OmegaOne.countable_Iic a

/-- Countable sets are bounded above. -/
theorem bddAbove_of_countable {s : Set OmegaOneInitialCantor} (hs : s.Countable) : BddAbove s :=
  OmegaOne.bddAbove_of_countable hs

/-- The countable ordinals inject into the Cantor set, since `ℵ₁ ≤ 𝔠`. -/
theorem exists_injective_code : ∃ c : OmegaOneInitialCantor → ℕ → Bool, Injective c := by
  have hle : #OmegaOne ≤ #(ℕ → Bool) := by
    have h1 : #OmegaOne = ℵ₁ := by
      change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
      rw [mk_toType, Ordinal.card_omega]
    have h2 : #(ℕ → Bool) = 𝔠 := by simp [two_power_aleph0]
    rw [h1, h2]
    exact aleph_one_le_continuum
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  exact ⟨e, e.injective⟩

/-- A fixed injection of the countable ordinals into the Cantor set. -/
noncomputable def code : OmegaOneInitialCantor → ℕ → Bool := exists_injective_code.choose

/-- The chosen map into the Cantor set is injective. -/
theorem code_injective : Injective code := exists_injective_code.choose_spec

/-- The topology of the Cantor set pulled back along `code`. It is not the topology of
`OmegaOneInitialCantor`, which refines it. -/
noncomputable abbrev cantorTopology : TopologicalSpace OmegaOneInitialCantor :=
  TopologicalSpace.induced code inferInstance

noncomputable instance : TopologicalSpace OmegaOneInitialCantor :=
  cantorTopology ⊓ Topology.lowerSet OmegaOneInitialCantor

/-- The pulled-back Cantor topology is metrizable. -/
theorem metrizableSpace_cantorTopology : @MetrizableSpace OmegaOneInitialCantor cantorTopology :=
  letI : TopologicalSpace OmegaOneInitialCantor := cantorTopology
  (IsEmbedding.mk ⟨rfl⟩ code_injective : IsEmbedding code).metrizableSpace

/-- The pulled-back Cantor topology is hereditarily separable, being second countable. -/
theorem hereditarilySeparableSpace_cantorTopology :
    @HereditarilySeparableSpace OmegaOneInitialCantor cantorTopology :=
  @CompactHausdorff.secondCountable_hereditarilySeparable _ cantorTopology
    (secondCountableTopology_induced _ _ code)

/-- The injection into the Cantor set is continuous. -/
theorem continuous_code : Continuous code := continuous_iff_le_induced.2 inf_le_left

/-- Every initial segment is open. -/
theorem isOpen_Iic (a : OmegaOneInitialCantor) : IsOpen (Iic a) := by
  have h : (inferInstance : TopologicalSpace OmegaOneInitialCantor) ≤ Topology.lowerSet _ :=
    inf_le_right
  exact h _ (IsLowerSet.Iic a)

/-- Neighbourhoods of `a`: the sets containing `V ∩ Set.Iic a` for some neighbourhood `V` of `a`
in the Cantor topology. -/
theorem mem_nhds_iff {a : OmegaOneInitialCantor} {N : Set OmegaOneInitialCantor} :
    N ∈ 𝓝 a ↔ {x | x ≤ a → x ∈ N} ∈ comap code (𝓝 (code a)) := by
  have h := mem_nhds_inf_lowerSet_iff (t := cantorTopology) (a := a) (N := N)
  rwa [nhds_induced] at h

instance : SubmetrizableSpace OmegaOneInitialCantor :=
  ⟨⟨cantorTopology, inf_le_left, metrizableSpace_cantorTopology⟩⟩

instance : TotallySeparatedSpace OmegaOneInitialCantor := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  obtain ⟨n, hn⟩ := Function.ne_iff.1 (code_injective.ne hxy)
  exact ⟨{z | code z n = code x n},
    (isClopen_discrete {code x n}).preimage ((continuous_apply n).comp continuous_code), rfl,
    fun h ↦ hn h.symm⟩

instance : HereditarilySeparableSpace OmegaOneInitialCantor :=
  @hereditarilySeparableSpace_inf_lowerSet _ _ cantorTopology
    hereditarilySeparableSpace_cantorTopology (fun _ ↦ bddAbove_of_countable) countable_Iic

/-- The space is not Lindelöf: the initial segments form an open cover of an uncountable set by
countable sets. -/
theorem not_lindelofSpace : ¬LindelofSpace OmegaOneInitialCantor :=
  not_lindelofSpace_of_le_lowerSet inf_le_right countable_Iic

/-- The space is not metacompact, since a separable metacompact space is Lindelöf. -/
theorem not_metacompactSpace : ¬MetacompactSpace OmegaOneInitialCantor := fun _ ↦
  have : SeparableSpace OmegaOneInitialCantor := CompactHausdorff.hereditarilySeparable_separable
  not_lindelofSpace lindelofSpace_of_separableSpace_of_metacompactSpace

end OmegaOneInitialCantor

end TopologyByExample
