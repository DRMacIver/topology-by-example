/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Basis
public import TopologyByExample.Forcing.Internal.Closure

/-!
# The extension of a topology on the old points

If `M ⊆ N`, let the opens from `M` generate a topology in `N`. The carrier
stays fixed. Every old neighbourhood is still open, and it suffices to test
adherence on old neighbourhoods. Going through an intermediate model gives
the same topology as passing directly to the outer model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M N W : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N]
  [TransitiveZF W]

/-- Interpret a fixed basis over a larger collection of sets. -/
def Basis.extend (B : Basis M) (h : M ⊆ N) : Basis N :=
  ⟨B.carrier, B.basic, h B.carrier_mem, h B.basic_mem, B.cover, B.refine⟩

namespace Space

variable (S : Space M) (h : M ⊆ N) {U x D : ZFSet.{u}}

/-- Regard the topology as a basis. -/
def basis : Basis M where
  carrier := S.carrier
  basic := S.opens
  carrier_mem := S.carrier_mem
  basic_mem := S.opens_mem
  cover _ hx := ⟨_, S.topology.univ_open, hx⟩
  refine _ _ _ hb hxb _ hc hxc :=
    ⟨_, S.topology.inter hb hc, ZFSet.mem_inter.mpr ⟨hxb, hxc⟩, fun _ _ hy ↦ hy⟩

/-- Keep the carrier and generate the topology from its old opens. -/
def extend : Space N := (S.basis.extend h).space

@[simp] theorem extend_carrier : (S.extend h).carrier = S.carrier := rfl

/-- An open set in the extension is locally an old open set. -/
theorem extend_open_iff : U ∈ (S.extend h).opens ↔ U ∈ N ∧ U ⊆ S.carrier ∧
    ∀ x ∈ U, ∃ V ∈ S.opens, x ∈ V ∧ V ⊆ U := by
  refine (S.basis.extend h).isOpen_iff.trans (and_congr_right fun _ ↦
    and_congr_right fun _ ↦ ⟨?_, ?_⟩)
  · intro hs x hx
    obtain ⟨V, hv, hxv, hs⟩ := hs _ hx
    exact ⟨V, hv, hxv, fun _ hy ↦ hs _ (S.topology.subset hv hy) hy⟩
  · intro hs x hx
    obtain ⟨V, hv, hxv, hs⟩ := hs _ hx
    exact ⟨V, hv, hxv, fun _ _ hy ↦ hs hy⟩

/-- Ground-model opens remain open. -/
theorem opens_subset : S.opens ⊆ (S.extend h).opens :=
  fun _ hu ↦ (S.basis.extend h).basic_open hu (S.topology.subset hu)

/-- Every new neighbourhood contains an old one. -/
theorem old_neighbourhood (hu : U ∈ (S.extend h).opens) (hx : x ∈ U) :
    ∃ V ∈ S.opens, x ∈ V ∧ V ⊆ U :=
  ((S.extend_open_iff h).mp hu).2.2 _ hx

/-- On sets belonging to the ground model, openness is absolute. -/
theorem old_open_iff (hu : U ∈ M) : U ∈ (S.extend h).opens ↔ U ∈ S.opens :=
  ⟨fun he ↦ S.open_of_nhds hu ((S.extend_open_iff h).mp he).2.2, fun ho ↦ S.opens_subset h ho⟩

/-- The carrier and topology determine a space. -/
theorem eq_of_sets {S T : Space M} (hX : S.carrier = T.carrier) (ht : S.opens = T.opens) :
    S = T := by
  cases S
  cases T
  congr

/-- Regenerating over the same model changes nothing. -/
@[simp] theorem extend_refl : S.extend (Set.Subset.refl M) = S := by
  refine eq_of_sets rfl (ZFSet.ext fun U ↦ ⟨fun h ↦ ?_, fun h ↦ S.opens_subset _ h⟩)
  exact (S.old_open_iff _ (trans (S.extend _).opens_mem h)).mp h

/-- Extension of the topology commutes with a tower of inclusions. -/
theorem extend_trans (k : N ⊆ W) : (S.extend h).extend k = S.extend (h.trans k) := by
  refine eq_of_sets rfl (ZFSet.ext fun U ↦ ?_)
  rw [(S.extend h).extend_open_iff, S.extend_open_iff]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · intro hu x hx
    obtain ⟨V, hv, hxv, hs⟩ := hu x hx
    obtain ⟨B, hb, hxb, hsub⟩ := S.old_neighbourhood h hv hxv
    exact ⟨B, hb, hxb, fun _ hy ↦ hs (hsub hy)⟩
  · intro hu x hx
    obtain ⟨V, hv, hxv, hs⟩ := hu x hx
    exact ⟨V, S.opens_subset h hv, hxv, hs⟩

/-- The set of points adhering to any subset is computed by testing ground opens. -/
theorem adherent_extend_iff (hs : D ⊆ S.carrier) (hx : x ∈ S.carrier) :
    Adherent (S.extend h).opens D x ↔ Adherent S.opens D x :=
  (S.basis.extend h).adherent_iff hs hx

/-- An internal subset of the original space as a subset of the extension. -/
def Part.extend {S : Space M} (A : S.Part) (h : M ⊆ N) : (S.extend h).Part :=
  ⟨A.val, h A.mem, A.subset⟩

/-- Closure commutes with extension on the fixed carrier. -/
theorem Part.closure_extend {S : Space M} (A : S.Part) (h : M ⊆ N) :
    (A.extend h).closure = A.closure.extend h := by
  ext x
  exact (A.extend h).mem_closure_val.trans ((and_congr Iff.rfl
    (S.adherent_extend_iff h A.subset x.property)).trans A.mem_closure_val.symm)

end Space

end TopologyByExample.Forcing.Internal
