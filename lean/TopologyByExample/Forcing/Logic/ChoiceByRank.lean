/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.DistinguishingSets
public import TopologyByExample.Forcing.Logic.FiniteSubsets

/-!
# Unique choices from finite nonempty sets by rank induction

At a successor stage the distinguishing elements belong to the
preceding stage. For the second recursive call the set becomes a
proper subset. At a union stage, finitely many elements fit into a
single earlier stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

namespace MultipleChoice

variable {M : MembershipModel.{u}}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]
variable {T w E A B D R S f x y z : M.Domain}

/-- Every finite nonempty subset of A has a unique choice in R. -/
def Good (M : MembershipModel.{u}) (w R A : M.Domain) : Prop :=
  ∀ E, Sample M w A E → Chooses M R E

derive_membership Good

theorem advance (hw : M.Naturals w) (ht : A ⊆ T) (hf : Samples M w (parts T) f)
    (hr : Evaluates T f R) (ih : Good M w R A) : Good M w R (layer T A) := by
  rintro E ⟨⟨he, hfin⟩, hne⟩
  revert hne
  refine hfin.strong_induction hw
    (P := fun D => (∃ x, x ∈ D) → Chooses M R D) ?_
  intro D hd _ smaller hn
  have sub := subset_trans hd he
  have into : D ⊆ T := fun _ hx => (mem_layer.mp (sub _ hx)).1
  by_cases k : ∃ z, z ∈ cuts D
  · have cutA : cuts D ⊆ A := cuts_sub fun _ hx => (mem_layer.mp (sub _ hx)).2
    have cutT := mem_parts.mpr ⟨subset_trans cutA ht, k⟩
    obtain ⟨B, hb, ⟨⟨hs, hB⟩, hB'⟩⟩ := hf.get cutT
    obtain ⟨z, hz, hzr, uz⟩ := ih B ⟨⟨subset_trans hs cutA, hB⟩, hB'⟩
    obtain ⟨⟨x, hx, hzx⟩, y, hy, hzy⟩ := mem_cuts.mp (hs z hz)
    have sd : side D z ⊆ D := fun _ h => (mem_side.mp h).1
    have le : ∃ y ∈ D, y ∉ side D z := ⟨y, hy, fun h => hzy (mem_side.mp h).2⟩
    obtain ⟨v, hv, hvR, uv⟩ :=
      smaller _ sd le ⟨x, mem_side.mpr ⟨hx, hzx⟩⟩
    have hvd := sd _ hv
    refine ⟨v, hvd, (hr D into v hvd).mpr
      (.inr ⟨B, hb, z, hz, hzr, (mem_side.mp hv).2, hvR⟩), ?_⟩
    intro u hu he
    rcases (hr D into u hu).mp he with h | ⟨C, hc, z', hz', hzR, hzu, huR⟩
    · exact (h v hvd).symm
    obtain rfl := hf.unique hb hc
    obtain rfl := uz _ hz' hzR
    exact uv _ (mem_side.mpr ⟨hu, hzu⟩) huR
  · obtain ⟨x, hx⟩ := hn
    have same : ∀ y ∈ D, y = x := fun _ hy => eq_of_no_cuts k hy hx
    exact ⟨x, hx, (hr D into x hx).mpr (.inl same), fun y hy _ => same y hy⟩

theorem good (hw : M.Naturals w) (ht : M.TransitiveSet T) (hT : M.WellFoundedOn T)
    (hf : Samples M w (parts T) f) (hr : Evaluates T f R) : Good M w R T := by
  refine hT.rank_induction ht (P := Good M w R) (fun _ h => advance hw h hf hr) ?_
  rintro C hc _ ih E ⟨⟨hs, hfin⟩, he⟩
  obtain ⟨A, ha, k⟩ := hfin.in_chain hw hc hs he
  exact ih _ ha E ⟨⟨k, hfin⟩, he⟩

end MultipleChoice

end Topology

end TopologyByExample.Forcing.MembershipModel
