/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.BookName
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.GoodBook
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.DefinedNames
import TopologyByExample.Forcing.Capture.Frame.Formula.Operations
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Names for the generic objects of the preparation

A generic filter for the preparation `symPrep` gives a system of assignments on `κ` and an
enumeration of `κ` many tokens. We give names for the objects which the iterations are built from:

* the system of assignments (`exists_bAll_name`), and its even part, moved to `κ`
  (`exists_bEven_name`);
* a good book for the even part (`exists_goodBook_name`);
* the enumeration of the tokens (`exists_tok_name`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CaptureFormula FormulaMeta CapturePatterns CaptureHorizontal
open CaptureIteration CaptureIteration.Plan CaptureJoint

variable {M : CTM.{u}} {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)

/-- The filter on the poset of tokens given by a filter on the preparation. -/
abbrev tokFilter (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  (prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G

/-- The generic system of assignments in terms of the generic filter for the preparation. -/
theorem mem_anchors_symPrep {G : Set ZFSet.{u}} (hG : IsGeneric (symPrep M.carrier κ hκ) G)
    {V : Set ZFSet.{u}} [TransitiveModel V] {hκV : κ ∈ V}
    (hGp : IsGeneric (prep hκV false)
      ((prodInl (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G)) {s : ZFSet.{u}} :
    s ∈ anchors hGp ↔ ∃ a q, ZFSet.pair a q ∈ G ∧ s ∈ a := by
  obtain ⟨-, hGt, hsp⟩ := split_symPrep_generic hG
  rw [mem_anchors]
  exact ⟨fun ⟨a, ha, hs⟩ ↦ ⟨a, _, (hsp a _).mpr ⟨ha, hGt.one_mem⟩, hs⟩,
    fun ⟨a, q, h, hs⟩ ↦ ⟨a, ((hsp a q).mp h).1, hs⟩⟩

/-- The generic system of assignments has a name. -/
theorem exists_bAll_name : ∃ τ : (symPrep M.carrier κ hκ).Name,
    ∀ G (hG : IsGeneric (symPrep M.carrier κ hκ) G) s,
      s ∈ τ.eval hG ↔ ∃ a q, ZFSet.pair a q ∈ G ∧ s ∈ a := by
  obtain ⟨τ, hτ⟩ := (symPrep M.carrier κ hκ).exists_nameOfTerm (fun _ ↦ ForcingPoset.genericName _)
    (fun _ _ ρ ↦ ZFSet.sUnion (dom (ρ 0))) (.unions (.domain (.var 0)))
  refine ⟨τ, fun G hG s ↦ ?_⟩
  rw [hτ G hG, ForcingPoset.Name.eval_genericName, ZFSet.mem_sUnion]
  simp only [mem_dom, mem_genericSet hG.subset]
  exact ⟨fun ⟨a, ⟨q, h⟩, hs⟩ ↦ ⟨a, q, h, hs⟩, fun ⟨a, q, h, hs⟩ ↦ ⟨a, ⟨q, h⟩, hs⟩⟩

include hκ in
/-- The even part of a family of assignments, moved to `κ`, has a name. -/
theorem exists_bEven_name {P : ForcingPoset M.carrier} (ho : κ.IsOrdinal) (B : P.Name) :
    ∃ τ : P.Name, ∀ G (hG : IsGeneric P G), τ.eval hG =
      Bij.relabelSet (Bij.inv (evenBijGraph κ)) (restrictFamily (B.eval hG) (evenSet κ)) := by
  obtain ⟨σ, hσ⟩ := exists_restrictFamily_name B (evenSet_mem hκ)
  have hi := (evenBij hκ ho).symm.mem
  obtain ⟨τ, hτ⟩ := exists_relabelSet_name (P.checkName hi) σ fun G hG ↦ by
    rw [ForcingPoset.Name.eval_checkName]
    exact ⟨_, _, (evenBij (V := (M.extend P hG).carrier)
      (subset_genericExtension P hG.one_mem hκ) ho).symm⟩
  exact ⟨τ, fun G hG ↦ by rw [hτ, hσ, ForcingPoset.Name.eval_checkName]⟩

/-- If `B` names the even part of the generic system of assignments, moved to `ω₂`, then there is
a name for a good book for `B`. -/
theorem exists_goodBook_name (hP : PowerBase M) (B : (fullPrep M).Name)
    (hB : ∀ G (hG : IsGeneric (fullPrep M) G)
      {hκt : aleph2In M.carrier ∈ (M.extend (tokPoset M.carrier (aleph2In M.carrier) aleph2In_mem)
        (split_symPrep_generic hG).2.1).carrier}
      (hGp : IsGeneric (prep hκt false) ((prodInl (prep aleph2In_mem false)
        (tokPoset M.carrier (aleph2In M.carrier) aleph2In_mem)).preimage G)),
      B.eval hG = Bij.relabelSet (Bij.inv (evenBijGraph (aleph2In M.carrier)))
        (restrictFamily (anchors hGp) (evenSet (aleph2In M.carrier)))) :
    ∃ f : (fullPrep M).Name, ∀ G (hG : IsGeneric (fullPrep M) G),
      GoodBookIn (M.extend _ hG).carrier (f.eval hG) (B.eval hG) (aleph2In M.carrier) := by
  obtain ⟨f, hf⟩ := (fullPrep M).witness
    (fun | 0 => B | _ => (fullPrep M).checkName aleph2In_mem)
    (fun V _ x ρ ↦ GoodBookIn V x (ρ 0) (ρ 1)) uniform_goodBookIn fun G hG ↦ by
    obtain ⟨hGt, hGp, d, hdκ, hdB, -, -, -, hprof⟩ := exists_good_book_for_generic hP hG
    refine ⟨d.f, d.I.book, ?_⟩
    have hBe : B.eval hG = d.C.B := by rw [d.C_B, hdκ, hdB]; exact hB G hG hGp
    have key : ∀ (C : Plan (M.extend _ hG).carrier false) {i : ZFSet.{u}} (_ : C.κ = i)
        (I : C.Iter d.f i), HasCCC (M.extend _ hG).carrier I.poset →
        (∀ H, ∀ hH : IsGeneric I.poset H, HorProfile ((M.extend _ hG).extend I.poset hH).carrier) →
        GoodBookIn (M.extend _ hG).carrier d.f C.B i := by
      rintro ⟨_, _, _, _⟩ _ rfl I hc hp
      exact exists_goodBookIn_of_horProfile I hc hp
    have h := key d.C d.C_len _ (hor_left_ccc (d.hor_ccc (ZFSet.mem_insert d.κ d.κ))) hprof
    rw [hdκ, ← hBe] at h
    simpa only [ForcingPoset.Name.eval_checkName] using h
  exact ⟨f, fun G hG ↦ by simpa only [ForcingPoset.Name.eval_checkName] using hf G hG⟩

/-- The extension by the poset of tokens is contained in the extension by the preparation. -/
theorem tok_extension_subset {G : Set ZFSet.{u}} (hG : IsGeneric (symPrep M.carrier κ hκ) G) :
    (M.extend _ (split_symPrep_generic hG).2.1).carrier ⊆ (M.extend _ hG).carrier := by
  obtain ⟨hGp, hGt, hsp⟩ := split_symPrep_generic hG
  have h : genericSet (tokPoset M.carrier κ hκ) (tokFilter hκ G) =
      ran (genericSet (symPrep M.carrier κ hκ) G) := by
    ext q
    simp only [mem_ran, mem_genericSet hGt.subset, mem_genericSet hG.subset]
    exact ⟨fun hq ↦ ⟨_, (hsp _ q).mpr ⟨hGp.one_mem, hq⟩⟩, fun ⟨a, h⟩ ↦ ((hsp a q).mp h).2⟩
  exact genericExtension_subset_of_mem _ hGt.subset (subset_genericExtension _ hG.one_mem)
    (h ▸ ran_mem (genericSet_mem_genericExtension _ hG.toIsFilter))

/-- The enumeration of the tokens has a name. -/
theorem exists_tok_name : ∃ τ : (symPrep M.carrier κ hκ).Name,
    ∀ G (hG : IsGeneric (symPrep M.carrier κ hκ) G),
      τ.eval hG = tokGraph M.carrier κ (tokFilter hκ G) := by
  let R := symPrep M.carrier κ hκ
  have h1 : zfNat 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  refine exists_name_of_members (P := R) (fun
      | 0 => R.genericName | 1 => R.checkName hκ | 2 => R.checkName aleph1In_mem
      | _ => R.checkName h1)
    (A := fun V _ z ρ ↦ ∃ ξ ∈ ρ 1, ∃ t ∈ V, z = ZFSet.pair ξ t ∧ ∀ γ ∈ V, γ ∈ t ↔
      γ ∈ ρ 2 ∧ ∃ a ∈ V, ∃ q ∈ V, ZFSet.pair a q ∈ ρ 0 ∧ ZFSet.pair (ZFSet.pair ξ γ) (ρ 3) ∈ q)
    (by uform) (fun G _ ↦ tokGraph M.carrier κ (tokFilter hκ G))
    (fun G hG ↦ tok_extension_subset hκ hG (tokGraph_bij (split_symPrep_generic hG).2.1).mem)
    fun G hG z _ ↦ ?_
  simp only [ForcingPoset.Name.eval_checkName, ForcingPoset.Name.eval_genericName]
  obtain ⟨hGp, hGt, hsp⟩ := split_symPrep_generic hG
  have hv {ξ} (hξ : ξ ∈ κ) := tok_extension_subset hκ hG (tokVal_mem hGt hξ)
  have hq {ξ γ} : (∃ a ∈ (M.extend R hG).carrier, ∃ q ∈ (M.extend R hG).carrier,
      ZFSet.pair a q ∈ genericSet R G ∧ ZFSet.pair (ZFSet.pair ξ γ) (zfNat 1) ∈ q) ↔
      ∃ q ∈ tokFilter hκ G, ZFSet.pair (ZFSet.pair ξ γ) (zfNat 1) ∈ q := by
    simp only [mem_genericSet hG.subset]
    refine ⟨fun ⟨a, _, q, _, h, hb⟩ ↦ ⟨q, ((hsp a q).mp h).2, hb⟩, fun ⟨q, h, hb⟩ ↦ ?_⟩
    have h := (hsp _ q).mpr ⟨hGp.one_mem, h⟩
    have hm := TransitiveModel.trans (M := (M.extend R hG).carrier)
      (subset_genericExtension R hG.one_mem R.P_mem) (hG.subset h)
    exact ⟨_, by simpa [fst_pair] using fst_mem hm, q,
      by simpa [snd_pair] using snd_mem hm, h, hb⟩
  rw [tokGraph, ZFSet.mem_pairSep]
  refine exists_congr fun ξ ↦ and_congr_right fun hξ ↦ ⟨fun ⟨t, _, he, ht⟩ ↦ ?_,
    fun ⟨t, ht, he, h⟩ ↦ ?_⟩
  · subst ht
    exact ⟨_, hv hξ, he, fun γ _ ↦ by rw [mem_tokVal, hq]⟩
  · have ht' : t = tokVal M.carrier (tokFilter hκ G) ξ :=
      (internal_ext ht (hv hξ)).mpr fun γ hγ ↦ by rw [h γ hγ, mem_tokVal, hq]
    exact ⟨t, mem_tokSetOf.mpr ⟨ξ, hξ, ht'⟩, he, ht'⟩

end TopologyByExample.Forcing.CaptureSymmetry
