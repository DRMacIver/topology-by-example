/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionOrderGroups
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.SpecializationContractions
import all TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
import TopologyByExample.Spaces.TinyBundle020

/-!
# Paths and homotopy type of an attachment at a generic point

The projection onto the right summand is a homotopy equivalence. An injective
path between distinct projected endpoints lifts by specialising its endpoints.
Over the attachment point, a continuum of generic points supplies all the
intermediate points of an injective path.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.OrderAttach

open WedgeAt

variable {A S : Type} [TopologicalSpace A] [TopologicalSpace S] {a : A} {s : S}
local notation "W" => WedgeAt A S a s

private theorem endpoint {f : I → A} (hf : Continuous f) {i : I} {x : A} (h : f i ⤳ x) :
    Continuous (fun t ↦ if t = i then x else f t) := by
  rw [continuous_def]
  intro U hU
  by_cases hx : x ∈ U
  · convert hU.preimage hf using 1
    ext t
    by_cases ht : t = i
    · simp [ht, hx, h.mem_open hU hx]
    simp [ht]
  · convert (hU.preimage hf).sdiff (isClosed_singleton (x := i)) using 1
    ext t
    by_cases ht : t = i <;> simp [ht, hx]

private theorem adjust_path {x y : A} (hxy : x ≠ y) {f : I → A} (hf : Continuous f)
    (hi : Injective f) (hx : f 0 ⤳ x) (hy : f 1 ⤳ y)
    (h₀ : ∀ t, f t = x → t = 0) (h₁ : ∀ t, f t = y → t = 1) :
    ∃ p : Path x y, Injective p := by
  let p : Path x y :=
    ⟨⟨fun t ↦ if t = 0 then x else if t = 1 then y else f t,
      endpoint (endpoint hf hy) (by simpa using hx)⟩, by simp, by simp⟩
  refine ⟨p, fun u v h ↦ ?_⟩
  change (if u = 0 then x else if u = 1 then y else f u) =
    (if v = 0 then x else if v = 1 then y else f v) at h
  split_ifs at h <;> grind

variable (ha : ∀ x, a ⤳ x)

/-- Collapse the left summand. -/
def equivalence (ha : ∀ x, a ⤳ x) : ContinuousMap.HomotopyEquiv W S where
  toFun := ⟨retractRight, continuous_retractRight⟩
  invFun := ⟨inr, WedgeAt.continuous_inr⟩
  left_inv := SpecializationContractions.homotopic_of_specializes (specialises ha)
  right_inv := SpecializationContractions.homotopic_of_specializes fun y ↦
    Specializes.of_eq (retractRight_inr y)

include ha

/-- The preimage of a contractible neighbourhood is contractible. -/
theorem weakLocal (h : LocalHomotopy.WeakLocalContractible S) :
    LocalHomotopy.WeakLocalContractible W := by
  intro z
  obtain ⟨U, hU, hu⟩ := h (retractRight z)
  let V := (retractRight : W → S) ⁻¹' U
  let e : ContinuousMap.HomotopyEquiv V U := {
    toFun := ⟨fun z ↦ ⟨retractRight z.val, z.property⟩,
      (continuous_retractRight.comp continuous_subtypeVal).subtype_mk _⟩
    invFun := ⟨fun u ↦ ⟨inr u.val, by simp [V]⟩,
      (WedgeAt.continuous_inr.comp continuous_subtypeVal).subtype_mk
        (fun u ↦ by simp [V])⟩
    left_inv := SpecializationContractions.homotopic_of_specializes fun z ↦
      IsInducing.subtypeVal.specializes_iff.mp (specialises ha z.val)
    right_inv := SpecializationContractions.homotopic_of_specializes fun u ↦
      Specializes.of_eq (Subtype.ext (retractRight_inr u.val)) }
  exact ⟨V, continuous_retractRight.continuousAt.preimage_mem_nhds hU, e.contractibleSpace⟩

/-- H-space multiplication on the attachment would give multiplication on the
compact homogeneous CW complex at the right. -/
theorem hspace [CWComplexSpace S] [CompactSpace S] [HomogeneousSpace S]
    (h : AdmitsHSpaceStructure W) : AdmitsHSpaceStructure S := by
  refine CWComplexes.hSpace_of_fiber_paths ⟨retractRight, continuous_retractRight⟩
    ⟨inr, WedgeAt.continuous_inr⟩ retractRight_inr ?_ h
  intro z
  obtain ⟨p, hp⟩ := (specialises ha z).joinedIn
    (show inr (retractRight z) ∈ {u : W | retractRight u = retractRight z} from
      retractRight_inr _) (show z ∈ {u : W | retractRight u = retractRight z} from rfl)
  exact ⟨p.toContinuousMap, p.source, p.target, hp⟩

private theorem lift_paths {V : Set W} (hv : IsOpen V)
    (hr : ∃ e : ℝ ↪ A, ∀ r x, e r ⤳ x)
    (hp : InjectivelyPathConnectedSpace (inr ⁻¹' V : Set S)) :
    InjectivelyPathConnectedSpace V := by
  let U := (inr ⁻¹' V : Set S)
  let q : V → U := fun z ↦ ⟨retractRight z.val, (specialises ha z.val).mem_open hv z.property⟩
  let j : U → V := fun y ↦ ⟨inr y.val, y.property⟩
  have hj : Continuous j := (WedgeAt.continuous_inr.comp continuous_subtypeVal).subtype_mk _
  have hq (u : U) : q (j u) = u := Subtype.ext (retractRight_inr u.val)
  have hspec (z : V) : j (q z) ⤳ z :=
    IsInducing.subtypeVal.specializes_iff.mp (specialises ha z.val)
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases he : q x = q y
  · have hs : retractRight x.val = s := by
      by_contra h
      have he' : retractRight x.val = retractRight y.val := congrArg Subtype.val he
      have hy : retractRight y.val ≠ s := he' ▸ h
      exact hxy (Subtype.ext ((away h).symm.trans ((congrArg inr he').trans (away hy))))
    obtain ⟨u, hu⟩ := (fibre x.val).mp hs
    obtain ⟨e, ge⟩ := hr
    let g : ℝ ↪ V := {
      toFun r := ⟨inl (e r), ((ge r u).map WedgeAt.continuous_inl).mem_open hv
        (hu.symm ▸ x.property)⟩
      inj' := fun _ _ h ↦ e.injective (inl_injective (congrArg Subtype.val h)) }
    have ge' (r : ℝ) : g r ⤳ j (q x) := by
      apply IsInducing.subtypeVal.specializes_iff.mp
      change inl (e r) ⤳ (inr (retractRight x.val) : W)
      rw [hs, inr_base, ← inl_base]
      exact (ge r a).map WedgeAt.continuous_inl
    obtain ⟨f, hx, hy⟩ := exists_interval_embedding_avoiding (Embedding.refl ℝ)
      (invFun g x) (invFun g y)
    have hc : Continuous (g ∘ f) := by
      rw [continuous_def]
      intro D hD
      by_cases h : ((g ∘ f) ⁻¹' D).Nonempty
      · obtain ⟨t, ht⟩ := h
        rw [show (g ∘ f) ⁻¹' D = univ from eq_univ_of_forall fun v ↦ ?_]
        · exact isOpen_univ
        exact (IsInducing.subtypeVal.specializes_iff.mp
          ((ge (f v) (e (f t))).map WedgeAt.continuous_inl) :
          g (f v) ⤳ g (f t)).mem_open hD ht
      rw [not_nonempty_iff_eq_empty.mp h]
      exact isOpen_empty
    apply adjust_path hxy hc (g.injective.comp f.injective) ((ge' _).trans (hspec x))
    · exact (ge' _).trans (he.symm ▸ hspec y)
    · exact fun t h ↦ (hx t (((leftInverse_invFun g.injective) _).symm.trans
        (congrArg (invFun g) h))).elim
    · exact fun t h ↦ (hy t (((leftInverse_invFun g.injective) _).symm.trans
        (congrArg (invFun g) h))).elim
  obtain ⟨p, hpi⟩ := hp.exists_injective_path _ _ he
  refine adjust_path hxy (hj.comp p.continuous)
    ((show LeftInverse q j from hq).injective.comp hpi) ?_ ?_ ?_ ?_
  · simpa only [comp_apply, p.source] using hspec x
  · simpa only [comp_apply, p.target] using hspec y
  · intro t h
    exact hpi ((hq (p t)).symm.trans ((congrArg q h).trans p.source.symm))
  · intro t h
    exact hpi ((hq (p t)).symm.trans ((congrArg q h).trans p.target.symm))

/-- A continuum of generic points allows arbitrary neighbourhoods to be
refined to injectively path connected open sets. -/
theorem locallyInjective [LocallyInjectivelyPathConnectedSpace S]
    (hr : ∃ e : ℝ ↪ A, ∀ r x, e r ⤳ x) : LocallyInjectivelyPathConnectedSpace W := by
  refine ⟨fun z V hv hz ↦ ?_⟩
  obtain ⟨U, hu, hzu, hUV, hp⟩ := LocallyInjectivelyPathConnectedSpace.exists_open
    (retractRight z) _ (hv.preimage WedgeAt.continuous_inr) ((specialises ha z).mem_open hv hz)
  let D := V ∩ retractRight ⁻¹' U
  have hd : IsOpen D := hv.inter (hu.preimage continuous_retractRight)
  refine ⟨D, hd, ⟨hz, hzu⟩, inter_subset_left, lift_paths ha hd hr ?_⟩
  have he : inr ⁻¹' D = U := by
    ext y
    simp only [D, preimage_inter, mem_inter_iff, mem_preimage, retractRight_inr]
    exact and_iff_right_of_imp fun h ↦ hUV h
  rw [he]
  exact hp

end TopologyByExample.IndependentProjection.OrderAttach
