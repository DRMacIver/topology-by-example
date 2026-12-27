/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Pool
public import TopologyByExample.Forcing.Capture.Mixed.Twins.Twin
public import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# Correspondence of paths through the common height

Levels below the height consist of countably many nodes, each coded
by a hereditarily countable function. Thus the two models see exactly
the same possible lower projections, even if the nodes on the height
itself differ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open ProperIteration

variable {K₁ K₂ N N' Q Q₁ Q₂ : ZFSet.{u}}

/-- Paths of designated trees in the model through all levels below its height. -/
def branches (V : Set ZFSet.{u}) [TransitiveModel V] (A K : ZFSet.{u}) :=
  ZFSet.sep (IsBranch V (Model.height V K)) (ZFSet.prod (A ∩ K) (binPairs V))

/-- The branch pool is internal. -/
theorem branches_mem (ha : A ∈ V) (hk : Model V θ K) : branches V A K ∈ V := by
  have hδ := trans (aleph1In_mem (M := V)) hk.height_mem
  exact sep_mem_of_definable (((pureDelta0_isBranch 1 2 0).toDefinable1 (M := V)
    [trees V, Model.height V K] (by simp [trees_mem, hδ])).of_iff fun _ _ ↦ Iff.rfl)
      (prod_mem (inter_mem ha hk.elem.1) binPairs_mem)

/-- The members of the branch pool, explicitly. -/
theorem mem_branches : c ∈ branches V A K ↔
    ∃ T ∈ A, T ∈ K ∧ ∃ x ∈ binPairs V, c = ZFSet.pair T x ∧
      IsBranch V (Model.height V K) c := by
  rw [branches, ZFSet.mem_sep, ZFSet.mem_prod]
  exact ⟨fun ⟨⟨_, h, _, hx, e⟩, hh⟩ ↦ ⟨_, (ZFSet.mem_inter.mp h).1,
    (ZFSet.mem_inter.mp h).2, _, hx, e, hh⟩,
    fun ⟨T, ht, hk, x, hx, e, hh⟩ ↦ ⟨⟨_, ZFSet.mem_inter.mpr ⟨ht, hk⟩, _, hx, e⟩, hh⟩⟩

/-- All nodes on the common level are present in the branch pool. -/
theorem canopy_sub (hk : Model V θ K) :
    canopy V A K (Model.height V K) ⊆ branches V A K := by
  intro d hd
  obtain ⟨hn, hl, T, ht, htk, x, hx, rfl⟩ := ZFSet.mem_sep.mp hd
  have hx' := (pair_mem_sep.mp hn).2.1
  exact mem_branches.mpr ⟨_, ht, htk, _, hx', rfl, isBranch_of_node hk.height_mem hn hl⟩

/-- A finite set from the branch pool is an admissible protection. -/
theorem paths_of_branches (ha : A ∈ V) (hk : Model V θ K)
    (hb : B ∈ b3FinSubsetsIn V (branches V A K)) : Paths V A K (Model.height V K) B := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (branches_mem ha hk)).mp hb
  refine ⟨hf, fun _ h ↦ (ZFSet.mem_sep.mp (hs h)).2, ?_, ?_⟩
  · intro _ _ h
    exact (ZFSet.mem_inter.mp (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp (hs h)).1).1).1
  intro _ _ h
  exact (ZFSet.mem_inter.mp (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp (hs h)).1).1).2

namespace Twin

variable (J₀ : Twin P A θ K₁ K₂ h)
include J₀

/-- Transport a path along the isomorphism. -/
theorem branch (hd : d ∈ branches V A K₁) : ∃ c ∈ branches V A K₂, Lift h d c := by
  obtain ⟨T, ht, htk, x, hx, rfl, _, _, he, ht', hf, hdx, hb⟩ := mem_branches.mp hd
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have hta := (J₀.target htk).mpr ht
  refine ⟨_, mem_branches.mpr ⟨_, hta, J₀.image htk, _, hx, rfl, _, _, rfl,
    J₀.trees hta, hf, hdx.trans J₀.height_eq, ?_⟩,
    (lift_iff J₀.toIsoPair).mpr ⟨_, _, rfl, htk, rfl⟩⟩
  intro γ hγ
  have hγ' := J₀.height_eq.symm ▸ hγ
  obtain ⟨y, hy, hyd, hyx⟩ := hb _ hγ'
  have hyk := level_subset J₀.model₁ ht' htk hy (hyd.symm ▸ (ZFSet.mem_inter.mp hγ').1)
  have hy' := (J₀.mem_iff hyk htk).mp hy
  rw [J₀.fix hyk (node_hered ht' hy)] at hy'
  exact ⟨_, hy', hyd, hyx⟩

/-- Every path on the second side comes from one on the first. -/
theorem branch_back (hc : c ∈ branches V A K₂) : ∃ d ∈ branches V A K₁, Lift h d c := by
  obtain ⟨i, I, hi⟩ := J₀.inverse
  obtain ⟨d, hd, hl⟩ := I.branch hc
  obtain ⟨T, x, rfl, htk, rfl⟩ := (lift_iff I.toIsoPair).mp hl
  obtain ⟨S, hs, rfl⟩ := J₀.preimage htk
  rw [hi S hs] at hd
  exact ⟨_, hd, (lift_iff J₀.toIsoPair).mpr ⟨_, _, rfl, hs, rfl⟩⟩

end Twin

end TopologyByExample.Forcing.CaptureMarks
