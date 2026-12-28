/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lift
public import TopologyByExample.Forcing.HechlerSouslin.Admissible
public import TopologyByExample.Forcing.OpenColouringRow.ColourPair
import TopologyByExample.Forcing.CoherentTree.Iteration
import TopologyByExample.Forcing.HechlerSouslin.Stages

/-!
# Iterations which keep two colouring posets ccc

A relation on `ω₁` is allowed if it is a preorder with greatest element `∅` which is linked to the
sets of conditions of the two colouring posets of a colour pair, so that it has ccc products with
both. If all iterands of a finite support iteration of length `ω₂` are allowed then the colour
pair is a colour pair in all extensions (`isColourPair_stage`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.KeptPair

open TransitiveModel CoherentTree HechlerSouslin

/-! ### Allowed relations -/

/-- The set of conditions of the colouring poset of `D`. -/
noncomputable abbrev conds (N : Set ZFSet.{u}) [TransitiveModel N] (D : ZFSet.{u}) : ZFSet.{u} :=
  colourConditions N (aleph1In N) D

/-- The set of conditions is the same in a larger model with the same `ω₁`. -/
theorem conds_eq {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] {D : ZFSet.{u}}
    (hMN : M ⊆ N) (h1 : aleph1In N = aleph1In M) : conds N D = conds M D := by
  unfold conds
  rw [h1, colourConditions_eq hMN aleph1In_mem]

/-- Two conditions of a colouring poset are compatible if they are contained in one condition. -/
theorem colPoset_compat {N : Set ZFSet.{u}} [TransitiveModel N] {D : ZFSet.{u}} {hD : D ∈ N}
    {s s' : ZFSet.{u}} (hs : s ∈ conds N D) (hs' : s' ∈ conds N D) :
    (colPoset N D hD).Compat s s' ↔ ∃ t ∈ conds N D, s ⊆ t ∧ s' ⊆ t :=
  ⟨fun ⟨t, _, h, h'⟩ ↦ ⟨t, (colourPoset_le_iff.mp h).1, (colourPoset_le_iff.mp h).2.2,
    (colourPoset_le_iff.mp h').2.2⟩, fun ⟨t, ht, h, h'⟩ ↦ ⟨t, ht,
      colourPoset_le_iff.mpr ⟨ht, hs, h⟩, colourPoset_le_iff.mpr ⟨ht, hs', h'⟩⟩⟩

/-- A preorder on `O` with greatest element `∅` which is linked to `S₀` and `S₁`. -/
structure Allowed (N : Set ZFSet.{u}) (S₀ S₁ X O : ZFSet.{u}) : Prop where
  sub : X ⊆ ZFSet.prod O O
  refl : ∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ X
  top : ∀ ξ ∈ O, ZFSet.pair ξ ∅ ∈ X
  trans : ∀ ξ ∈ O, ∀ η ∈ O, ∀ ζ ∈ O, ZFSet.pair ξ η ∈ X → ZFSet.pair η ζ ∈ X → ZFSet.pair ξ ζ ∈ X
  linked₀ : Linked N S₀ O X
  linked₁ : Linked N S₁ O X

/-- Allowed relations are allowed in smaller models. -/
theorem Allowed.anti {N N' : Set ZFSet.{u}} {S₀ S₁ X O : ZFSet.{u}} (h : Allowed N' S₀ S₁ X O)
    (hs : N ⊆ N') : Allowed N S₀ S₁ X O :=
  ⟨h.sub, h.refl, h.top, h.trans, fun W hW ↦ h.linked₀ W (hs hW), fun W hW ↦ h.linked₁ W (hs hW)⟩

section

variable {N : Set ZFSet.{u}} [TransitiveModel N] {D : Bool → ZFSet.{u}}

/-- The full relation is allowed for a colour pair. -/
theorem IsColourPair.allowed_full (h : IsColourPair N D) :
    Allowed N (conds N (D true)) (conds N (D false)) (ZFSet.prod (aleph1In N) (aleph1In N))
      (aleph1In N) := by
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hl (i : Bool) := linked_full (h.ccc i) fun s hs s' hs' ↦ (colPoset_compat hs hs').mp
  exact ⟨fun _ h ↦ h, fun ξ hξ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, hξ⟩,
    fun ξ hξ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, h0⟩, fun ξ hξ _ _ ζ hζ _ _ ↦
      ZFSet.pair_mem_prod.mpr ⟨hξ, hζ⟩, hl true, hl false⟩

/-- The order on `ω₁` induced by a map onto a poset with ccc products with both colouring posets is
allowed. -/
theorem IsColourPair.allowed_of_prod (h : IsColourPair N D) {Q : ForcingPoset N}
    (hQ : ∀ i, HasCCC N (prodPoset Q (colPoset N (D i) (h.mem i)))) {π l : ZFSet.{u}}
    (hπ : π ∈ N) (hπf : ZFSet.IsFunc (aleph1In N) Q.P π) (hπ0 : apply π ∅ = Q.one)
    (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hls : l ⊆ ZFSet.prod (aleph1In N) (aleph1In N))
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    Allowed N (conds N (D true)) (conds N (D false)) l (aleph1In N) := by
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hk (i : Bool) := linked_of_prod (hQ i) rfl (fun s hs s' hs' ↦ (colPoset_compat hs hs').mp)
    hπ hπf hπs hl
  exact ⟨hls, fun ξ hξ ↦ (hl ξ hξ ξ hξ).mpr (Q.le_refl _ (apply_mem_codomain hπf hξ)),
    fun ξ hξ ↦ (hl ξ hξ ∅ h0).mpr (hπ0.symm ▸ Q.le_one _ (apply_mem_codomain hπf hξ)),
    fun ξ hξ η hη ζ hζ h₁ h₂ ↦ (hl ξ hξ ζ hζ).mpr
      (Q.le_trans ((hl ξ hξ η hη).mp h₁) ((hl η hη ζ hζ).mp h₂)), hk true, hk false⟩

/-- A poset with an allowed order has a ccc product with each colouring poset. -/
theorem Allowed.prod_hasCCC {Q T : ForcingPoset N} {D : Bool → ZFSet.{u}}
    (h : Allowed N (conds N (D true)) (conds N (D false)) Q.le (aleph1In N))
    (hQ : Q.P = aleph1In N) (i : Bool) (hTP : T.P = conds N (D i))
    (hTc : ∀ s ∈ T.P, ∀ s' ∈ T.P, (∃ t ∈ T.P, s ⊆ t ∧ s' ⊆ t) → T.Compat s s') :
    HasCCC N (prodPoset Q T) := by
  refine Linked.prod_hasCCC hQ hTP (hTP ▸ hTc) ?_
  cases i
  exacts [h.linked₁, h.linked₀]

end

/-! ### The iteration -/

/-- Suppose that for each stage which has ccc products with all the posets `T i` the next iterand
has ccc products with them in the extension. Then all stages have ccc products with them. -/
theorem prod_hasCCC_of_step {M : CTM.{u}} (B : Book M) {T : Bool → ForcingPoset M.carrier}
    (hT : ∀ i, HasCCC M.carrier (T i))
    (h : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier),
      (∀ i, HasCCC M.carrier (prodPoset (B.poset (B.index_lt hβ)) (T i))) →
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hβ)) K)
        (Q : ForcingPoset (M.extend _ hK).carrier), Q.P = aleph1In M.carrier → Q.le = B.rel hβ K →
          ∀ i, HasCCC (M.extend _ hK).carrier
            (prodPoset Q ((T i).lift (subset_genericExtension _ hK.one_mem))))
    (α : ZFSet.{u}) (hα : B.Index α) (i : Bool) :
    HasCCC M.carrier (prodPoset (B.poset hα) (T i)) :=
  CoherentTree.prod_hasCCC_of_step (fsFrame M.carrier) B.mem B.func hT h α hα i

variable {M : CTM.{u}} {B : Book M} {D : Bool → ZFSet.{u}}

/-- A ccc extension in which the colouring posets remain ccc has the same colour pair. -/
theorem IsColourPair.extend (hD : IsColourPair M.carrier D) {P : ForcingPoset M.carrier}
    (hP : HasCCC M.carrier P)
    (h : ∀ i, HasCCC M.carrier (prodPoset P (colPoset M.carrier (D i) (hD.mem i))))
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) : IsColourPair (M.extend P hG).carrier D := by
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hP hG
  have hc (i : Bool) : conds (M.extend P hG).carrier (D i) = conds M.carrier (D i) := by
    unfold conds
    rw [h1, colourConditions_eq hs aleph1In_mem]
  refine ⟨fun i ↦ hs (hD.mem i), hD.irrefl, by rw [h1]; exact hD.joined, by rw [h1]; exact hD.rows,
    fun i A hA hanti ↦ ?_⟩
  have hAs : A ⊆ conds M.carrier (D i) := hc i ▸ hanti.1
  refine thinIn_of_prod_hasCCC hP (prod_hasCCC_comm (h i)) hG A hA hAs fun p hp q hq hne hcomp ↦
    hanti.2 p hp q hq hne ?_
  have h2 := (colPoset_compat (hAs hp) (hAs hq)).mp hcomp
  exact (colPoset_compat (hanti.1 hp) (hanti.1 hq)).mpr (hc i ▸ h2)

/-- **Allowed iterands keep the colour pair.** -/
theorem isColourPair_stage (hD : IsColourPair M.carrier D)
    (h : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hβ)) K), IsColourPair (M.extend _ hK).carrier D →
        Allowed (M.extend _ hK).carrier (conds M.carrier (D true)) (conds M.carrier (D false))
          (B.rel hβ K) (aleph1In M.carrier))
    {α : ZFSet.{u}} (hα : B.Index α) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset hα) G) :
    IsColourPair (M.extend _ hG).carrier D := by
  have hccc {β : ZFSet.{u}} (hβ : B.Index β) : HasCCC M.carrier (B.poset hβ) :=
    fsIter_hasCCC M B.mem B.func _ hβ
  let T (i : Bool) := colPoset M.carrier (D i) (hD.mem i)
  refine hD.extend (hccc hα) (prod_hasCCC_of_step B (T := T) hD.ccc
    (fun β hβ hp K hK Q hQ hQl i ↦ ?_) α hα) hG
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (hccc (B.index_lt hβ)) hK
  have hc (i : Bool) : conds (M.extend _ hK).carrier (D i) = conds M.carrier (D i) := by
    unfold conds
    rw [h1, colourConditions_eq hs aleph1In_mem]
  have hA := h β hβ K hK (hD.extend (hccc (B.index_lt hβ)) hp hK)
  refine Allowed.prod_hasCCC (D := D) ?_ (hQ.trans h1.symm) i (hc i).symm fun s hs s' hs' ht ↦
    (colPoset_compat (hD := hD.mem i) hs hs').mpr ht
  rwa [hQl, h1, hc, hc]

end TopologyByExample.Forcing.KeptPair
