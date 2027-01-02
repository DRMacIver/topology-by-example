/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.DecodeName
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Every product condition has a ground code

Cylinders and demands have finite lists, even when the individual
promises contain infinitely many reals.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode

open Forcing Forcing.TransitiveModel Atoms

open SplitCopy Forcing.OpenSplit

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
  {A x y X L T : ZFSet.{u}}

theorem of_finite (hA : A ∈ V) (hs : x ⊆ Syntax.W V A)
    (hf : Set.Finite {z | z ∈ x}) : x ∈ Syntax.W V A := by
  have hx := trans (finSubsetsIn_mem (Syntax.W_mem hA))
    (mem_finSubsetsIn_of_finite (Syntax.W_mem hA) hf hs)
  exact Syntax.of_countable hA hx (isCountableIn_of_finite hx hf) hs

theorem exists_match (hA : A ∈ V) (hf : Set.Finite {z | z ∈ y})
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (h : ∀ z ∈ y, ∃ t ∈ Syntax.W V A, R t z) :
    ∃ x ∈ Syntax.W V A, Match R x y := by
  choose f hm hr using h
  have : Finite y := hf.to_subtype
  let a (z : y) := f z.val z.property
  obtain ⟨x, hx, he⟩ := exists_mem_finSubsetsIn (Syntax.W_mem hA)
    (Set.finite_range a) fun _ ⟨z, hz⟩ ↦ hz ▸ hm z.val z.property
  obtain ⟨hs, hc⟩ := (mem_finSubsetsIn_iff (Syntax.W_mem hA)).1 hx
  refine ⟨x, of_finite hA hs hc, fun t ht ↦ ?_, fun z hz ↦ ?_⟩
  · obtain ⟨z, rfl⟩ := (he _).1 ht
    exact ⟨_, z.property, hr _ z.property⟩
  exact ⟨_, (he _).2 ⟨⟨z, hz⟩, rfl⟩, hr _ hz⟩

theorem seq_sub (hx : x ∈ rndBinSeqs) : x ⊆ ZFSet.prod ZFSet.omega (zfNat 2) := by
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.1 hx
  intro z hz
  obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.1 (hf.1 hz)
  exact ZFSet.pair_mem_prod.2 ⟨isOrdinal_omega.isTransitive _ hm hi, hb⟩

theorem seq_codes (hA : A ∈ V) (hx : x ∈ rndBinSeqs) : x ∈ Syntax.W V A := by
  have hm := trans (M := V) rndBinSeqs_mem hx
  have hc : IsCountableIn V (ZFSet.prod ZFSet.omega (zfNat 2)) :=
    isCountableIn_prod omega_mem zfNat_two_mem isCountableIn_omega
      (isCountableIn_of_mem_aleph1In (omega_subset_aleph1In (zfNat_mem_omega _)))
  exact Syntax.of_countable hA hm (isCountableIn_of_subset hm (prod_mem omega_mem zfNat_two_mem)
    (seq_sub hx) hc) fun _ h ↦ point_mem_codes hA (seq_sub hx h)

theorem stem_codes (hA : A ∈ V) (hx : x ∈ sepA N) : x ∈ Syntax.W V A := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (M := N) (prod_mem omega_mem rndBinSeqs_mem)).1 hx
  refine of_finite hA (fun z hz ↦ ?_) hf
  obtain ⟨n, hn, s, hs, rfl⟩ := ZFSet.mem_prod.1 (hs hz)
  exact pair_mem_codes hA (Syntax.ordinal_mem hA (omega_subset_aleph1In hn)) (seq_codes hA hs)

/-- Every admissible promise is a countable set of reals. -/
def Small (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : Prop :=
  ∀ K ∈ X, K ⊆ cantorRealsIn V ∧ IsCountableIn V K

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  (hA : A ∈ M.carrier) (hp : P.P ⊆ Syntax.W M.carrier A)
  (hc : HasCCC M.carrier P) (hG : IsGeneric P G)

include hA hp hc

theorem exists_slot (hx : X ∈ (M.extend P hG).carrier)
    (hs : Small (M.extend P hG).carrier X) (hy : y ∈ Factor.conditions (M.extend P hG).carrier X) :
    ∃ u ∈ Syntax.W M.carrier A, Slot (M.extend P hG).carrier (genericSet P G) u y := by
  obtain ⟨a, ha, F, hF, rfl, _⟩ := ZFSet.mem_pairSep.1 hy
  have hy := prod_mem (M := (M.extend P hG).carrier) omega_mem hx
  obtain ⟨hf, hfin⟩ := (mem_finSubsetsIn_iff hy).1 hF
  have hm : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨E, he, hr⟩ := exists_match hA hfin
    (R := Leaf (M.extend P hG).carrier (genericSet P G)) (by
      intro z hz
      obtain ⟨i, hi, K, hk, rfl⟩ := ZFSet.mem_prod.1 (hf hz)
      have hk' := trans hx hk
      obtain ⟨t, ht, h⟩ := exists_name hA hp hc hG hk' (hs K hk).1 (hs K hk).2
      exact ⟨_, pair_mem_codes hA (Syntax.ordinal_mem hA (omega_subset_aleph1In hi)) ht,
        i, hi, t, hm (trans (Syntax.W_mem hA) ht), K, hk', rfl, rfl, h⟩)
  have ha' := stem_codes hA ha
  exact ⟨_, pair_mem_codes hA ha' he, a, trans sepA_mem ha, E, hm (trans (Syntax.W_mem hA) he),
    F, trans (finSubsetsIn_mem hy) hF, rfl, rfl, hr⟩


/-- Each condition of the actual product comes from one ground code. -/
theorem exists_valid (hl : ∀ i ∈ L, label (aleph1In M.carrier) i ∈ A)
    (hT : T ∈ (M.extend P hG).carrier)
    (hs : ∀ i ∈ L, Small (M.extend P hG).carrier (apply T i))
    (hy : Factor.Legal (M.extend P hG).carrier L T y) :
    ∃ w ∈ Syntax.W M.carrier A, Valid (M.extend P hG).carrier (aleph1In M.carrier) L
      (genericSet P G) T w y := by
  have hm : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨w, hw, hr⟩ := exists_match hA hy.1.finite
    (R := Item (M.extend P hG).carrier (aleph1In M.carrier) L (genericSet P G)) (by
      intro z hz
      obtain ⟨i, p, rfl⟩ := hy.2.1.1 _ hz
      obtain ⟨hi, hpi⟩ := hy.2.2 i (mem_dom.2 ⟨p, hz⟩)
      have hp' : p ∈ Factor.conditions (M.extend P hG).carrier (apply T i) :=
        apply_eq_of_mem hy.2.1 hz ▸ hpi
      obtain ⟨u, hu, hv⟩ := exists_slot hA hp hc hG (Factor.entry_mem hT i) (hs i hi) hp'
      exact ⟨_, pair_mem_codes hA (Syntax.atom_mem hA (hl i hi)) hu, i, hi, u,
        hm (trans (Syntax.W_mem hA) hu), p, trans (Factor.conditions_mem
          (Factor.entry_mem hT i)) hp', rfl, rfl, hv⟩)
  exact ⟨w, hw, hr, hy⟩

assert_standard_axioms exists_valid

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode
