/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Diagonal
public import TopologyByExample.Forcing.Logic.Splitting

/-!
# A diagonal lemma for a countable family of predicates

At each stage retain all points of colour one if cofinally many
remain, and otherwise all points of colour zero. This deterministic
rule keeps the transition internal and supplies a common diagonal
without any form of countable choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

variable (M : MembershipModel.{u})

/-- Read a binary relation on ω as a series of questions. -/
def Often (w g i S : M.Domain) : Prop :=
  ∀ k ∈ w, ∃ n ∈ S, k ∈ n ∧ M.Edge g i n

derive_membership Often

/-- Keep the first cofinal colour class. -/
def Thin (w g i S T : M.Domain) : Prop :=
  ∀ n, n ∈ T ↔ n ∈ S ∧ (M.Edge g i n ↔ Often M w g i S)

derive_membership Thin

variable {M} {w g i S T U : M.Domain}

theorem Thin.unique [M.Has .extensionality] (h : Thin M w g i S T)
    (k : Thin M w g i S U) : T = U := ext fun n => (h n).trans (k n).symm

theorem Thin.subset (h : Thin M w g i S T) : T ⊆ S := fun n hn => ((h n).mp hn).1

theorem Thin.constant (h : Thin M w g i S T) :
    (∀ n ∈ T, M.Edge g i n) ∨ ∀ n ∈ T, ¬ M.Edge g i n := by
  by_cases hp : Often M w g i S
  · exact .inl fun n hn => ((h n).mp hn).2.mpr hp
  · exact .inr fun n hn he => hp (((h n).mp hn).2.mp he)

variable [M.Has .extensionality] [M.Has .separation] [M.Has .powerset]

theorem Thin.total (hw : M.Naturals w) (hs : S ∈ cofinalSets M w) (g i : M.Domain) :
    ∃ T ∈ cofinalSets M w, Thin M w g i S T := by
  let T := M.cut S fun n => M.Edge g i n ↔ Often M w g i S
  have h : Thin M w g i S T := fun _ => mem_cut
  obtain ⟨sw, cs⟩ := mem_cofinalSets.mp hs
  refine ⟨T, mem_cofinalSets.mpr ⟨subset_trans h.subset sw, ?_⟩, h⟩
  intro k hk
  by_cases hp : Often M w g i S
  · obtain ⟨n, hn, hkn, he⟩ := hp k hk
    exact ⟨n, (h n).mpr ⟨hn, iff_of_true he hp⟩, hkn⟩
  · obtain ⟨j, hj, hno⟩ := not_cofinally_iff.mp hp
    obtain ⟨l, hl, hkl, hjl⟩ := hw.upper hk hj
    obtain ⟨n, hn, hln⟩ := cs l hl
    have ht := hw.transitive (sw _ hn) hln
    exact ⟨n, (h n).mpr ⟨hn, iff_of_false (hno n hn (ht _ hjl)) hp⟩, ht _ hkl⟩

variable [M.Has .pairing] [M.Has .union]

theorem exists_constant_diagonal (hw : M.Naturals w) (g : M.Domain) :
    ∃ A, A ⊆ w ∧ Cofinal M w A ∧ ∀ i ∈ w,
      (OnTail M w A fun n => M.Edge g i n) ∨ OnTail M w A fun n => ¬ M.Edge g i n := by
  have h0 : w ∈ cofinalSets M w := mem_cofinalSets.mpr ⟨subset_refl _, cofinal_self hw⟩
  obtain ⟨f, hf, _, hs⟩ := hw.recursion h0 (Thin M w g)
    (fun i _ _ h => Thin.total hw h g i) (fun _ _ _ _ _ _ _ _ h k => h.unique k)
  have hd : Decreases M w f := fun i hi j hj S T e d => (hs i hi j hj S T e d).subset
  refine ⟨diagonal w f, diagonal_subset, diagonal_cofinal hw hf, fun i hi => ?_⟩
  obtain ⟨j, hj, hij⟩ := hw.step i hi
  obtain ⟨S, _, es⟩ := hf.total hi
  obtain ⟨T, _, et⟩ := hf.total hj
  have he := hd.diagonal hw hf et
  exact (hs i hi j hij S T es et).constant.imp
    (fun h => he.weaken fun n _ => h n) (fun h => he.weaken fun n _ => h n)

theorem constant_diagonal (hw : M.Naturals w) (P : M.Domain → M.Domain → Prop)
    (hp : M.RelDef P := by set_definable) :
    ∃ A, A ⊆ w ∧ Cofinal M w A ∧ ∀ i ∈ w,
      OnTail M w A (P i) ∨ OnTail M w A fun n => ¬ P i n := by
  obtain ⟨g, hg⟩ := hp.code w w
  obtain ⟨A, ha, hc, hs⟩ := exists_constant_diagonal hw g
  refine ⟨A, ha, hc, fun i hi => ?_⟩
  exact (hs i hi).imp
    (fun h => h.weaken fun _ _ he => (hg.at_pair.mp he).2.2)
    (fun h => h.weaken fun _ hn he hp => he (hg.at_pair.mpr ⟨hi, ha _ hn, hp⟩))

end Topology

end TopologyByExample.Forcing.MembershipModel
