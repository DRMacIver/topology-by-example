/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Extension.ProductComm
public import TopologyByExample.Forcing.MixedIteration.CccOrder
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Commuting a finite support iteration with a fixed forcing

If the iterands stay ccc after forcing with `T`, we may force with `T` first and
use the very same names for the iteration. At every stage the conditions and
their order are unchanged. The two interpretations of the stage name agree
and we may prove properties of either model in the other order of forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]

theorem fsDomain_eq_of_subset (hs : V ⊆ W) (h1 : aleph1In W = aleph1In V)
    {α : ZFSet.{u}} (hα : α ∈ V) : fsDomain W α = fsDomain V α := by
  unfold fsDomain
  rw [h1, finPartialFunsIn_eq_of_subset hs hα aleph1In_mem]

/-- Old names remain names. -/
theorem fsNicePreorders_mono (hs : V ⊆ W) (h1 : aleph1In W = aleph1In V)
    (h2 : aleph2In W = aleph2In V) : fsNicePreorders V ⊆ fsNicePreorders W := by
  have hd := fsDomain_mem (M := V) aleph2In_mem
  have ho := prod_mem (M := V) aleph1In_mem aleph1In_mem
  intro f hf
  unfold fsNicePreorders at hf ⊢
  rw [h1, h2, fsDomain_eq_of_subset hs h1 aleph2In_mem]
  obtain ⟨hm, hg⟩ := (mem_funsIn ho (cntSubsetsIn_mem hd)).mp hf
  refine (mem_funsIn (hs ho) (cntSubsetsIn_mem (hs hd))).mpr ⟨hs hm, isFunc_mono hg ?_⟩
  intro A hA
  obtain ⟨ha, had, hac⟩ := (mem_cntSubsetsIn hd).mp hA
  exact (mem_cntSubsetsIn (hs hd)).mpr ⟨hs ha, had, hac.in_larger_model hs⟩

namespace Book

variable {M : CTM.{u}} {T : ForcingPoset M.carrier} {b K : Set ZFSet.{u}} {B : Book M}
  {hb : IsGeneric T b} {C : Book (M.extend T hb)}

/-- A version of product commutation for orders known to agree on the nose. -/
theorem _root_.TopologyByExample.Forcing.Product.commute_eq (hb : IsGeneric T b)
    {P : ForcingPoset M.carrier} {P' : ForcingPoset (M.extend _ hb).carrier}
    (he : P' = P.after hb) (hK : IsGeneric P' K) :
    ∃ hK₀ : IsGeneric P K, ∃ hb' : IsGeneric (T.after hK₀) b,
      (M.extend _ hb).extend _ hK = (M.extend _ hK₀).extend _ hb' := by
  subst P'
  obtain ⟨hK₀, hb', h⟩ := Product.commute hb hK
  exact ⟨hK₀, hb', CTM.eq_of_carrier_eq h⟩

/-- Commuting the two generics recovers both the extension and the iterand. -/
private theorem stage_eq (hb : IsGeneric T b) {C : Book (M.extend T hb)}
    (h1 : aleph1In (M.extend T hb).carrier = aleph1In M.carrier) (hf : C.f = B.f)
    {α} {hα : α ∈ aleph2In M.carrier} {hα' : α ∈ aleph2In (M.extend T hb).carrier}
    (he : C.poset (C.index_lt hα') = (B.poset (B.index_lt hα)).after hb)
    (hK : IsGeneric (C.poset (C.index_lt hα')) K) :
    ∃ hK₀ : IsGeneric (B.poset (B.index_lt hα)) K, ∃ hb' : IsGeneric (T.after hK₀) b,
      (M.extend _ hb).extend _ hK = (M.extend _ hK₀).extend _ hb' ∧ C.rel hα' K = B.rel hα K := by
  obtain ⟨hK₀, hb', he'⟩ := Product.commute_eq hb he hK
  refine ⟨hK₀, hb', he', ?_⟩
  rw [C.rel_standard, B.rel_standard]
  unfold fsEvalRel
  rw [he, hf, h1]
  rfl

/-- The same iteration over a forcing extension, with the same stage orders. -/
structure IsLift (B : Book M) (hb : IsGeneric T b) (C : Book (M.extend T hb)) : Prop where
  one : aleph1In (M.extend T hb).carrier = aleph1In M.carrier
  two : aleph2In (M.extend T hb).carrier = aleph2In M.carrier
  names : C.f = B.f
  poset : ∀ α, ∀ hα : B.Index α, ∀ hα' : C.Index α, C.poset hα' = (B.poset hα).after hb

/-- A lifted stage gives the original stage followed by the fixed forcing. -/
theorem IsLift.stage (h : B.IsLift hb C) {α} (hα : α ∈ aleph2In (M.extend T hb).carrier)
    (hK : IsGeneric (C.poset (C.index_lt hα)) K) :
    ∃ hK₀ : IsGeneric (B.poset (B.index_lt (h.two ▸ hα))) K, ∃ hb' : IsGeneric (T.after hK₀) b,
      (M.extend _ hb).extend _ hK = (M.extend _ hK₀).extend _ hb' ∧
      C.rel hα K = B.rel (h.two ▸ hα) K :=
  stage_eq hb h.one h.names (h.poset α _ _) hK

/-- The final model is also the result of forcing with `T` last. -/
theorem IsLift.top (h : B.IsLift hb C) (hK : IsGeneric (C.poset C.index_top) K) :
    ∃ hK₀ : IsGeneric (B.poset B.index_top) K, ∃ hb' : IsGeneric (T.after hK₀) b,
      (M.extend _ hb).extend _ hK = (M.extend _ hK₀).extend _ hb' := by
  have he {α β} (ha : α = β) (hα : C.Index α) (hβ : B.Index β) :
      C.poset hα = (B.poset hβ).after hb := by
    subst β
    exact h.poset _ _ _
  exact Product.commute_eq hb (he h.two _ _) hK

/-- Agreement of all the earlier acceptance tests suffices to identify the order on
one initial segment of the iteration. -/
theorem poset_eq_of_good (hb : IsGeneric T b) {C : Book (M.extend T hb)}
    (h1 : aleph1In (M.extend T hb).carrier = aleph1In M.carrier) (hf : C.f = B.f)
    {α} (hα : B.Index α) (hα' : C.Index α)
    (hg : ∀ β ∈ α, B.Good β) (hc : ∀ β ∈ α, C.Good β) :
    C.poset hα' = (B.poset hα).after hb := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  have hs : M.carrier ⊆ (M.extend _ hb).carrier := subset_genericExtension _ hb.one_mem
  have hd := fsDomain_eq_of_subset hs h1 (B.index_mem hα)
  refine ForcingPoset.ext hd ?_ rfl
  have pair (p q) : ZFSet.pair p q ∈ fsIterLe (M.extend T hb).carrier C.f α ↔
      ZFSet.pair p q ∈ fsIterLe M.carrier B.f α := by
    rw [mem_fsIterLe_iff (C.index_subset hα') (C.index_mem hα'),
      mem_fsIterLe_iff (B.index_subset hα) (B.index_mem hα), hd]
    refine and_congr_right fun _ ↦ and_congr_right fun hq ↦ and_congr_right fun _ ↦ ?_
    refine forall_congr' fun β ↦ forall_congr' fun hβ ↦ ?_
    have hβα := ((mem_fsDomain_iff_dom_subset (B.index_mem hα) (B.index_mem hα)
      (fun _ h ↦ h)).mp hq).2 hβ
    have hm := B.index_subset hα hβα
    have hn := C.index_subset hα' hβα
    have he := ih β hβα (B.index_lt hm) (C.index_lt hn)
      (fun _ h ↦ hg _ ((B.index_ordinal hα).isTransitive _ hβα h))
      (fun _ h ↦ hc _ ((B.index_ordinal hα).isTransitive _ hβα h))
    have hgood := hc β hβα
    have heq : fsIterLe (M.extend T hb).carrier C.f β = fsIterLe M.carrier B.f β :=
      congrArg ForcingPoset.le he
    have ho := hg β hβα
    rw [good_standard] at hgood ho
    rw [iff_true_intro hgood, iff_true_intro ho, true_implies, true_implies, heq, hf,
      fsDomain_eq_of_subset hs h1 (trans aleph2In_mem hm)]
  ext z
  constructor <;> intro hz
  · obtain ⟨p, -, q, -, rfl⟩ := ZFSet.mem_prod.mp ((C.poset hα').le_subset hz)
    exact (pair p q).mp hz
  · obtain ⟨p, -, q, -, rfl⟩ := ZFSet.mem_prod.mp ((B.poset hα).le_subset hz)
    exact (pair p q).mpr hz

/-- If all stages remain ccc after the extra forcing, the original names
define the same iteration in the extension. -/
theorem exists_lift (hg : ∀ α ∈ aleph2In M.carrier, B.Good α)
    (hT : HasCCC M.carrier T)
    (h : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, ∀ b, ∀ hb : IsGeneric (T.after hK) b,
        IsCccOrder ((M.extend _ hK).extend _ hb).carrier (aleph1In M.carrier) (B.rel hα K))
    (hb : IsGeneric T b) : ∃ C : Book (M.extend T hb), B.IsLift hb C := by
  let N := M.extend T hb
  have hs : M.carrier ⊆ N.carrier := subset_genericExtension _ hb.one_mem
  have h1 := ccc_aleph1In_eq M T hT hb
  have h2 := ccc_aleph2In_eq M T hT hb
  let C : Book N := ⟨B.f, hs B.mem, by
    rw [show aleph2In N.carrier = _ from h2]
    exact isFunc_mono B.func (fsNicePreorders_mono hs h1 h2)⟩
  have active (α) (hα : α ∈ aleph2In M.carrier) : C.Good α := by
    induction α using ZFSet.inductionOn with
    | _ α ih =>
    have hα' : α ∈ aleph2In N.carrier := h2.symm ▸ hα
    have he := poset_eq_of_good hb h1 rfl (B.index_lt hα) (C.index_lt hα')
      (fun _ h ↦ hg _ (isOrdinal_aleph2In.isTransitive _ hα h))
      (fun _ h ↦ ih _ h (isOrdinal_aleph2In.isTransitive _ hα h))
    refine (C.good_iff hα').mpr fun K hK ↦ ?_
    obtain ⟨hK₀, hb', he', hr⟩ := stage_eq hb h1 rfl he hK
    rw [he', hr, h1]
    exact h α hα _ hK₀ _ hb'
  exact ⟨C, h1, h2, rfl, fun _ ha ha' ↦ poset_eq_of_good hb h1 rfl ha ha'
    (fun _ h ↦ hg _ (B.index_subset ha h)) (fun _ h ↦ active _ (B.index_subset ha h))⟩

assert_standard_axioms exists_lift

end Book

end TopologyByExample.Forcing
