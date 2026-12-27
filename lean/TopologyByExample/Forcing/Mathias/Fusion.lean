/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.Positive
import TopologyByExample.Forcing.Boolean.Equality

/-!
# Fusion for Mathias forcing

The infinite sets of natural numbers in a transitive model form a selective coideal, and Mathias
forcing is Mathias forcing relative to this coideal. So all results about selective coideals hold
for Mathias forcing.

In particular, suppose that for every finite increasing sequence `u` we have an open dense family
of infinite sets. Then any infinite set `A` has an infinite subset `B` such that, for every `u`
built from `B`, the part of `B` above `u` belongs to the family for `u`. The infinite sets may also
come from a given family, for example from a countable elementary submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Mathias

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s A S : ZFSet.{u}}

/-! ### The coideal of all infinite sets -/

/-- The infinite sets of the model form a selective coideal. -/
theorem coideal_parts : Coideal N (parts N ZFSet.omega) := by
  have hi := (cond_top (N := N)).inf
  have hT : AlmostDirected N {ZFSet.omega} := {
    mem := singleton_mem omega_mem
    top := ZFSet.mem_singleton.mpr rfl
    inf := fun S hS ↦ ZFSet.mem_singleton.mp hS ▸ hi
    dir := fun S hS S' hS' ↦ ⟨S, hS, .of_subset fun _ h ↦ h, .of_subset fun _ h ↦
      ZFSet.mem_singleton.mp hS' ▸ ZFSet.mem_singleton.mp hS ▸ h⟩ }
  have he : positive N {ZFSet.omega} = parts N ZFSet.omega := ZFSet.ext fun A ↦ by
    rw [mem_positive, mem_nat_parts]
    refine and_congr_right fun _ ↦ ⟨fun ⟨hA, h⟩ ↦ ⟨hA, fun n hn ↦ ?_⟩, fun h ↦ ⟨h.1, ?_⟩⟩
    · obtain ⟨k, hk, hnk⟩ := (h _ (ZFSet.mem_singleton.mpr rfl)).2 n hn
      exact ⟨k, (ZFSet.mem_inter.mp hk).1, hnk⟩
    · intro S hS
      obtain rfl := ZFSet.mem_singleton.mp hS
      exact ⟨fun _ h ↦ (ZFSet.mem_inter.mp h).2, fun n hn ↦
        let ⟨k, hk, hnk⟩ := h.2 n hn; ⟨k, ZFSet.mem_inter.mpr ⟨hk, h.1 hk⟩, hnk⟩⟩
  exact he ▸ coideal_positive hT (.inl (hasCountableBase_of_min hT.mem hT.top fun S hS ↦
    .of_subset fun _ h ↦ ZFSet.mem_singleton.mp hS ▸ h))

/-- The infinite part of every condition belongs to the coideal of all infinite sets. -/
theorem Cond.toHCond (h : Cond N s A) : HCond N (parts N ZFSet.omega) s A :=
  ⟨h, mem_nat_parts.mpr ⟨h.mem, h.inf⟩⟩

/-- Mathias forcing is Mathias forcing relative to the coideal of all infinite sets. -/
theorem coidealPoset_parts : coidealPoset (coideal_parts (N := N)) = mathiasPoset N := by
  have hP p : p ∈ (coidealPoset (coideal_parts (N := N))).P ↔ p ∈ (mathiasPoset N).P :=
    (mem_coidealP coideal_parts).trans <| .trans ⟨fun ⟨s, A, h, he⟩ ↦ ⟨s, A, h.toCond, he⟩,
      fun ⟨s, A, h, he⟩ ↦ ⟨s, A, h.toHCond, he⟩⟩ mem_mathiasP.symm
  exact ForcingPoset.ext_le (ZFSet.ext hP) rfl fun q p ↦ (coidealPoset_le _).trans
    ⟨fun h ↦ h.2.2, fun h ↦ ⟨(hP q).mpr h.mem_left, (hP p).mpr h.mem_right, h⟩⟩

/-! ### Fusion -/

/-- The family of properties `R u` is closed under shrinking the infinite part of a condition with
stem `u`. -/
def Hereditary (N : Set ZFSet.{u}) (s A : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ t X Y, Node s A t → Cond N t X → Cond N t Y → X ⊆ A → Y ⊆ X → R t X → R t Y

/-- For each sequence `t` the property `R t` can be achieved by shrinking the infinite part of a
condition with stem `t`. -/
def Attainable (N : Set ZFSet.{u}) (s A : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ t X, Node s A t → Cond N t X → X ⊆ A → ∃ Y, Cond N t Y ∧ Y ⊆ X ∧ R t Y

variable {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A hereditary property is hereditary for the coideal of all infinite sets. -/
theorem Hereditary.toHHereditary (h : Hereditary N s A R) :
    HHereditary N (parts N ZFSet.omega) s A R :=
  fun t X Y ht hX hY ↦ h t X Y ht hX.toCond hY.toCond

/-- Fusion of open dense requirements on all sequences built from a condition. -/
theorem fusion (h : Cond N s A) (hR : Definable2 N R) (hs : Hereditary N s A R)
    (hd : Attainable N s A R) : ∃ B, Cond N s B ∧ B ⊆ A ∧ ∀ t, Node s B t → R t (tail t B) :=
  let ⟨B, hB, h⟩ := hFusion coideal_parts h.toHCond hR hs.toHHereditary fun t X ht hX hXA ↦
    let ⟨Y, hY, h⟩ := hd t X ht hX.toCond hXA; ⟨Y, hY.toHCond, h⟩
  ⟨B, hB.toCond, h⟩

/-- **Fusion in a family.** Requirements which can be met by members of a family `S` of infinite
sets, below any member of `S`, are met at all sequences built from one condition. This condition
need not have its infinite part in `S`. -/
theorem fusion_in (h : Cond N s A) (hS : S ∈ N) (hSA : S ⊆ parts N A) (hAS : A ∈ S)
    (hSb : ∀ X ∈ S, ∀ m ∈ ZFSet.omega.{u}, ∃ Y ∈ S, Y ⊆ X ∧ ∀ k ∈ Y, m ∈ k)
    (hR : Definable2 N R) (hs : Hereditary N s A R)
    (hd : ∀ t, ∀ X ∈ S, Node s A t → Cond N t X → ∃ Y ∈ S, Y ⊆ X ∧ R t Y) :
    ∃ B, Cond N s B ∧ B ⊆ A ∧ ∀ t, Node s B t → R t (tail t B) :=
  let ⟨B, hB, h⟩ := hFusion_in coideal_parts h.toHCond hR hs.toHHereditary hS (fun _ hX ↦
    let ⟨h1, _, h2⟩ := (mem_parts h.mem).mp (hSA hX); mem_nat_parts.mpr ⟨h1, h2⟩) hAS hSb
      fun t X hX ht hc _ ↦ hd t X hX ht hc.toCond
  ⟨B, hB.toCond, h⟩

end TopologyByExample.Forcing.Mathias
