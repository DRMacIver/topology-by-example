/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Sentence
public import TopologyByExample.Forcing.Boolean.Quotient.Generic
public import TopologyByExample.Forcing.Boolean.Trace
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Transferring the lower bound from auxiliary forcings

A small family of open codes in a final generic extension can be
represented by the sections of a single ground relation. Suppose the
section names and an extra real name come from a common suborder with
a temporary forcing. If all late translates can be absorbed in that
forcing, the extra real witnesses quietness in the final model. This
only uses the complete embeddings of the common suborder.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel

open Forcing Forcing.TransitiveModel

/-- A change of a single bit of a binary sequence in a transitive model
is again in the model, even when the change is made externally. -/
theorem Changes.mem {V : Set ZFSet.{u}} [TransitiveModel V] {n x y : ZFSet.{u}}
    (hc : Changes n x y) (hn : n ∈ ZFSet.omega) (hx : x ∈ cantorRealsIn V)
    (hy : ZFSet.IsFunc ZFSet.omega (zfNat 2) y) : y ∈ cantorRealsIn V := by
  obtain ⟨hxm, hxf⟩ := mem_cantorRealsIn.1 hx
  have hnV := trans (M := V) omega_mem hn
  have htwo : zfNat 2 ∈ V := trans omega_mem (zfNat_mem_omega _)
  have hb := trans htwo (apply_mem_codomain hy hn)
  let R (i b : ZFSet.{u}) := (i = n ∧ b = apply y n) ∨ (i ≠ n ∧ ZFSet.pair i b ∈ x)
  have hr : Definable2 V R := by unfold R; zfdef
  have he : y = ZFSet.pairSep R ZFSet.omega (zfNat 2) := by
    ext p
    constructor
    · intro hp
      obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.1 (hy.1 hp)
      have hbi := (pair_mem_iff_eq_apply hy hi).1 hp
      refine pair_mem_pairSep.2 ⟨hi, hb, ?_⟩
      by_cases hin : i = n
      · exact Or.inl ⟨hin, hin ▸ hbi⟩
      exact Or.inr ⟨hin, (pair_mem_iff_eq_apply hxf hi).2 (hbi.trans ((hc i hi).2 hin))⟩
    intro hp
    obtain ⟨i, hi, b, _, rfl, h⟩ := ZFSet.mem_pairSep.1 hp
    apply (pair_mem_iff_eq_apply hy hi).2
    rcases h with ⟨rfl, rfl⟩ | ⟨hin, h⟩
    · rfl
    exact ((pair_mem_iff_eq_apply hxf hi).1 h).trans ((hc i hi).2 hin).symm
  exact mem_cantorRealsIn.2 ⟨he.symm ▸ pairSep_mem hr omega_mem htwo, hy⟩

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {κ η R : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The i-th open code obtained by evaluating the ground relation R. -/
def sectionCode (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (η R i : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ZFSet.pair i s ∈ P.readRelation G (ZFSet.prod η rndBinSeqs) R) rndBinSeqs

/-- A single ground relation suffices also for a small family whose
enumeration is first chosen in the generic extension. -/
theorem exists_sections (hG : IsGeneric P G) (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)
    {A : ZFSet.{u}} (hA : A ∈ (M.extend P hG).carrier)
    (hsub : A ⊆ powersetIn (M.extend P hG).carrier rndBinSeqs)
    (hsmall : ¬ HasInjectionIn (M.extend P hG).carrier κ A) :
    ∃ η ∈ κ, ∃ R ∈ M.carrier, ∀ K ∈ A, ∃ i ∈ η, sectionCode P G η R i = K := by
  let V := (M.extend P hG).carrier
  have hMV : M.carrier ⊆ V := subset_genericExtension P hG.one_mem
  obtain ⟨η, hη, f, hf, hf₁, hf₂⟩ :=
    exists_mem_hasInjectionIn_of_not_hasInjectionIn (hMV hκ) ho hA hsmall
  let Rel (i s : ZFSet.{u}) := ∃ K ∈ A, ZFSet.pair K i ∈ f ∧ s ∈ K
  have hd : Definable2 V Rel := by unfold Rel; zfdef
  have hm := trans hκ hη
  have hD := pairSep_mem hd (hMV hm) rndBinSeqs_mem
  obtain ⟨R, hR, he⟩ := ForcingPoset.exists_readRelation hG
    (prod_mem hm rndBinSeqs_mem) hD
  refine ⟨η, hη, R, hR, fun K hK ↦ ?_⟩
  obtain ⟨i, hi, _⟩ := hf₁.2 _ hK
  have him := (ZFSet.pair_mem_prod.1 (hf₁.1 hi)).2
  refine ⟨i, him, ?_⟩
  ext s
  rw [sectionCode, ZFSet.mem_sep, he, ZFSet.mem_inter, ZFSet.pair_mem_prod, pair_mem_pairSep]
  constructor
  · rintro ⟨_, _, _, _, L, hL, hLi, hsL⟩
    exact hf₂ L hL K hK i him hLi hi ▸ hsL
  intro hs
  have hsr := ((mem_powersetIn rndBinSeqs_mem).1 (hsub hK)).2 hs
  exact ⟨hsr, ⟨him, hsr⟩, him, hsr, K, hK, hi, hs⟩

/-- The names for each section and the extra real pass through the common
suborder D. Only the temporary poset T has to act on those names. -/
structure Bridge (P : ForcingPoset M.carrier) (η R : ZFSet.{u}) where
  /-- Common suborder. -/
  D : ForcingPoset M.carrier
  /-- Auxiliary symmetric forcing. -/
  T : ForcingPoset M.carrier
  /-- Common names read in the final extension. -/
  final : CompleteEmbedding D P
  /-- Common names read in the auxiliary extension. -/
  temp : CompleteEmbedding D T
  /-- Ground-coded action on T. -/
  action : Symmetries T
  /-- Extra real name. -/
  x : ZFSet.{u}
  /-- The name is in the ground model. -/
  mem : x ∈ M.carrier
  /-- The name uses only the common suborder. -/
  name : IsName D.P x
  /-- The extra real and its images are binary sequences differing at exactly one bit. -/
  bit : ∀ H, IsGeneric T H →
    ZFSet.IsFunc ZFSet.omega (zfNat 2) (val H (temp.mapName x)) ∧
    ∀ n, ZFSet.IsFunc ZFSet.omega (zfNat 2) (val H ((action.move n).autName (temp.mapName x))) ∧
      Changes (zfNat n) (val H (temp.mapName x))
        (val H ((action.move n).autName (temp.mapName x)))
  /-- The section names are fixed by the temporary action. -/
  sections : ∀ i ∈ η, ∃ σ ∈ M.carrier, IsName D.P σ ∧
    (∀ G, IsGeneric P G → val (final.preimage G) σ = sectionCode P G η R i) ∧
    ∀ H, IsGeneric T H → ∀ n, val H ((action.move n).autName (temp.mapName σ)) =
      val H (temp.mapName σ)

/-- The temporary generic can be chosen over the prescribed common
generic. The extra real and all its changes then lie in the final model. -/
theorem Bridge.quiet (B : Bridge P η R) (hG : IsGeneric P G) {A : ZFSet.{u}}
    (hA : ∀ K ∈ A, ∃ i ∈ η, sectionCode P G η R i = K) :
    ∃ x ∈ cantorRealsIn (M.extend P hG).carrier, QuietAt (M.extend P hG).carrier A x := by
  obtain ⟨H, hH, he⟩ := B.temp.exists_generic_over (B.final.preimage_isGeneric hG)
  have hval {σ} (hn : IsName B.D.P σ) :
      val H (B.temp.mapName σ) = val (B.final.preimage G) σ := by
    rw [B.temp.val_mapName hn, he]
  have hx : val H (B.temp.mapName B.x) ∈ cantorRealsIn (M.extend P hG).carrier := by
    refine mem_cantorRealsIn.2 ⟨?_, (B.bit H hH).1⟩
    rw [hval B.name]
    exact B.final.genericExtension_subset G ⟨_, B.mem, B.name, rfl⟩
  refine ⟨_, hx, B.action.quiet hH (B.temp.mapName_mem B.mem) (B.temp.isName_mapName B.name)
    (fun n ↦ ?_) (fun n ↦ ((B.bit H hH).2 n).2) ?_⟩
  · exact ((B.bit H hH).2 n).2.mem (zfNat_mem_omega n) hx ((B.bit H hH).2 n).1
  intro K hK
  obtain ⟨i, hi, rfl⟩ := hA K hK
  obtain ⟨σ, hσ, hn, hs, hf⟩ := B.sections i hi
  exact ⟨_, B.temp.mapName_mem hσ, B.temp.isName_mapName hn,
    (hval hn).trans (hs G hG), hf H hH⟩

/-- Bookkeeping requirement on ground objects. -/
def Scheduled (P : ForcingPoset M.carrier) (κ : ZFSet.{u}) : Prop :=
  ∀ η ∈ κ, ∀ R ∈ M.carrier, Nonempty (Bridge P η R)

/-- The full lower bound from the schedule. -/
theorem Scheduled.quiet (h : Scheduled P κ) (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) (hG : IsGeneric P G) : QuietIn (M.extend P hG).carrier κ := by
  intro A hA hsub hsmall
  obtain ⟨η, hη, R, hR, hc⟩ := exists_sections hG hκ ho hA hsub hsmall
  obtain ⟨B⟩ := h η hη R hR
  exact B.quiet hG hc

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel
