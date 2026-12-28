/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTests.Gaps
public import TopologyByExample.Forcing.CountableTests.Transfer

/-!
# A countable family of sets of rows

Take all nonempty targets of patterns supported on a reference row.
Every generic condition has a transported pattern in this countable
list, and each of its targets admits the required inverse copying.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PropertyDCohen

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D F J R S a j p X : ZFSet.{u}}

/-- Project a condition on row j to one supported on the reference row. -/
theorem pattern (h : Twins M D F J R S) (ha : a ∈ J) (hj : j ∈ J)
    (hp : p ∈ (CohenSymmetry.Add M).P) :
    ∃ t ∈ (CohenSymmetry.Add M).P, (∀ x m b, Bit t x m b → x ∈ support (row F D a)) ∧
      RootBits R t p ∧ Copies (Link S j a) p t := by
  have ht := h.transport j hj a ha
  obtain ⟨t, ht', he⟩ := ht.image aleph2In_mem hp
  refine ⟨t, ht', ?_, ?_, fun x y hxy m b hx ↦ (he y m b).mpr ⟨x, hxy, hx⟩⟩
  · intro x m b hx
    obtain ⟨y, hy, _⟩ := (he _ _ _).mp hx
    exact (h.supported j hj a ha y x hy).2
  intro x hx m b hb
  obtain ⟨y, hy, hy'⟩ := (he _ _ _).mp hb
  exact ht.left hy (h.fixed j hj a ha _ hx) ▸ hy'

/-- The countable family consists of the nonempty target sets of all
conditions on the reference row. -/
theorem family (N : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (Add N.carrier) G)
    (hx : Records (aleph2In N.carrier) X G)
    (hf : F ∈ funsIn N.carrier (ZFSet.prod (aleph2In N.carrier) ZFSet.omega)
      (antichainsIn N.carrier (Add N.carrier)))
    (h : Twins N.carrier ZFSet.omega F J R S) (ha : a ∈ J) :
    ∃ L ∈ (N.extend (Add N.carrier) hG).carrier,
      IsCountableIn (N.extend (Add N.carrier) hG).carrier L ∧
      (∀ B ∈ L, B ⊆ aleph2In N.carrier ∧ GapsAt ZFSet.omega X B) ∧
      ∀ j ∈ J, ∀ p ∈ G, ∃ B ∈ L, ∀ i ∈ B,
        i ∈ J ∧ ∃ s ∈ G, Copies (fun y x ↦ Via S a i j x y) p s := by
  let E := (N.extend (Add N.carrier) hG).carrier
  have hk : aleph2In N.carrier ∈ N.carrier := aleph2In_mem
  have hsub : N.carrier ⊆ E := subset_genericExtension (Add N.carrier) hG.one_mem
  have hs := (row_countable hk omega_mem isCountableIn_omega hf (h.large.sub ha)).2
  obtain ⟨hm, _, hcnt⟩ := (mem_cntSubsetsIn hk).mp hs
  obtain ⟨C, hc, hcc, he⟩ := conditions hm hcnt
  have hcc' : IsCountableIn E C := by
    obtain ⟨f, hfm, hfi⟩ := hcc
    exact ⟨f, hsub hfm, hfi⟩
  have hh : genericSet (Add N.carrier) G ∈ E :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  obtain ⟨L, hl, hlc, hb⟩ := target_family (hsub hk) (hsub h.numbers)
    (hsub h.large.mem) hh (hsub (trans h.large.mem ha)) (hsub hc) hcc'
  refine ⟨L, hl, hlc, ?_, ?_⟩
  · intro B hB
    obtain ⟨⟨p, hp, rfl⟩, hne⟩ := (hb B).mp hB
    exact ⟨fun _ hi ↦ h.large.sub (ZFSet.mem_sep.mp hi).1,
      gaps_of_target h hG hx ha ((he _).mp hp).1 hne⟩
  intro j hj p hp
  obtain ⟨t, ht, hs', hr, hc'⟩ := pattern h ha hj (hG.subset hp)
  have hg := gaps_of_root h hG hx ha ht hp hr
  refine ⟨_, (hb _).mpr ⟨⟨t, (he t).mpr ⟨ht, hs'⟩, rfl⟩, hg.nonempty⟩, fun i hi ↦ ?_⟩
  obtain ⟨hi', s, hsg, hcp⟩ := (mem_targets h hG ha ht).mp hi
  exact ⟨hi', s, hsg, copies_back hc' hcp⟩

end TopologyByExample.Forcing.PropertyDCohen
