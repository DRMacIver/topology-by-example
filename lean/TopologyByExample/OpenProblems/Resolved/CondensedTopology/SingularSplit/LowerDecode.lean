/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LowerGuard
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.RoundFormula
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Book
import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.DecodeUnique
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Decoding moved conditions under the flips

The table used by a colored stage is eventually fixed in value. The value of
a moved code therefore agrees eventually with the corresponding translate of
a name for the original value.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Lower

open Forcing Forcing.TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

open Filter TraceFamily Rounds

variable {V : Set ZFSet.{u}} [TransitiveModel V] {G : Set ZFSet.{u}}
  {C C' a T L d w W R : ZFSet.{u}} {A : Symmetries P}

theorem row_eq (hC : C ∈ V) (hC' : C' ∈ V) (ha : a ∈ V)
    (he : ∀ x ∈ cantorRealsIn V, apply C' x = apply C x) : row V C' a = row V C a := by
  ext K
  unfold row
  rw [family_iff cantorRealsIn_mem hC' ha, family_iff cantorRealsIn_mem hC ha]
  have h1 : apply C' '' {x | x ∈ K ∧ x ∈ cantorRealsIn V} =
      apply C '' {x | x ∈ K ∧ x ∈ cantorRealsIn V} := Set.EqOn.image_eq fun x hx ↦ he x hx.2
  have h2 : {x | x ∈ K ∧ x ∈ cantorRealsIn V ∧ a ∉ apply C' x} =
      {x | x ∈ K ∧ x ∈ cantorRealsIn V ∧ a ∉ apply C x} := by
    ext x
    exact and_congr Iff.rfl (and_congr_right fun hx ↦ by rw [he x hx])
  unfold Colors
  rw [h1, h2]

theorem stays_table (hG : IsGeneric P G) (hc : SameColor A hG C) (hl : L ∈ M.carrier)
    (ht : T ∈ (M.extend P hG).carrier) (hT : Table (M.extend P hG).carrier L C T) :
    Stays A G T := by
  let V := (M.extend P hG).carrier
  obtain ⟨ν, rfl, he⟩ := hc
  obtain ⟨t, htm, htn, rfl⟩ := ht
  let ρ : ℕ → P.Name
    | 0 => P.checkName hl
    | 1 => ν
    | _ => ⟨t, htm, htn⟩
  have h : Table V (val G (ρ 0).code) (val G (ρ 1).code) (val G (ρ 2).code) := by
    change Table V (val G (check P.one L)) _ _
    rwa [val_check hG.one_mem]
  refine ⟨⟨t, htm, htn⟩, rfl, ?_⟩
  filter_upwards [A.eventual_uniform uniform_table hG ρ h, he] with n hn he'
  change Table V (val G ((A.move n).autName (check P.one L))) (A.orbit G ν.code n)
    (A.orbit G t n) at hn
  rw [(A.move n).autName_check, val_check hG.one_mem] at hn
  refine isFunc_ext hn.func hT.func (fun a ha ↦ ?_)
  rw [hn.value ha, hT.value ha]
  exact row_eq (ν.mem_extend hG) ⟨_, (A.move n).autName_mem ν.mem,
    (A.move n).isName_autName ν.isName, rfl⟩
      (subset_genericExtension P hG.one_mem (trans hl ha)) he'

/-- The ground code is interpreted at every preimage generic. -/
def MovesValue (A : Symmetries P) (G : Set ZFSet.{u}) (V : Set ZFSet.{u}) [TransitiveModel V]
    (d L T w : ZFSet.{u}) (y : ℕ → ZFSet.{u}) : Prop :=
  ∀ n, ∀ p ∈ V, Decode.Value V d L
    (genericSet P ((A.move n).toCompleteEmbedding.preimage G)) T w p →
      Decode.Value V d L (genericSet P G) T (y n) p

theorem value_orbit (hG : IsGeneric P G) (ht : Stays A G T)
    (hd : d ∈ M.carrier) (hl : L ∈ M.carrier) (hw : w ∈ M.carrier) {y : ℕ → ZFSet.{u}}
    (hm : MovesValue A G (M.extend P hG).carrier d L T w y)
    (σ : P.Name)
    (h : Decode.Value (M.extend P hG).carrier d L (genericSet P G) T w (val G σ.code)) :
    ∀ᶠ n in atTop, Decode.Value (M.extend P hG).carrier d L (genericSet P G) T
      (y n) (A.orbit G σ.code n) := by
  obtain ⟨t, hv, he⟩ := ht
  let V := (M.extend P hG).carrier
  let ρ : ℕ → P.Name
    | 0 => P.checkName hd
    | 1 => P.checkName hl
    | 2 => P.genericName
    | 3 => t
    | 4 => P.checkName hw
    | _ => σ
  have h' : Decode.Value V (val G (ρ 0).code) (val G (ρ 1).code) (val G (ρ 2).code)
      (val G (ρ 3).code) (val G (ρ 4).code) (val G (ρ 5).code) := by
    change Decode.Value V (val G (check P.one d)) (val G (check P.one L))
      (P.genericName.eval hG) (val G t.code) (val G (check P.one w)) _
    rwa [val_check hG.one_mem, val_check hG.one_mem, ForcingPoset.Name.eval_genericName, hv,
      val_check hG.one_mem]
  filter_upwards [A.eventual_uniform Decode.uniform_value hG ρ h', he] with n hn he'
  change Decode.Value V (val G ((A.move n).autName (check P.one d)))
    (val G ((A.move n).autName (check P.one L))) (A.orbit G P.genericName.code n)
    (A.orbit G t.code n) (val G ((A.move n).autName (check P.one w)))
    (A.orbit G σ.code n) at hn
  have hgen : A.orbit G P.genericName.code n =
      genericSet P ((A.move n).toCompleteEmbedding.preimage G) :=
    (A.orbit_eq G P.genericName.isName n).trans
      (ForcingPoset.Name.eval_genericName ((A.move n).toCompleteEmbedding.preimage_isGeneric hG))
  rw [(A.move n).autName_check, (A.move n).autName_check, (A.move n).autName_check,
    val_check hG.one_mem, val_check hG.one_mem, val_check hG.one_mem, hgen, he'] at hn
  exact hm n _ ⟨_, (A.move n).autName_mem σ.mem, (A.move n).isName_autName σ.isName, rfl⟩ hn


/-- The order on codes has a lower bound for each code and its late images. -/
theorem absorb_stage (hG : IsGeneric P G) (hC : C ∈ (M.extend P hG).carrier)
    (hc : SameColor A hG C)
    (hground : ∀ x ∈ cantorRealsIn (M.extend P hG).carrier, apply C x ∈ M.carrier)
    (hd : d ∈ M.carrier) (ho : ZFSet.IsOrdinal d) (hl : L ∈ M.carrier)
    (hold : ∀ a ∈ L, ∀ x ∈ cantorRealsIn (M.extend P hG).carrier,
      a ∉ apply C x → Stays A G x)
    (ht : T ∈ (M.extend P hG).carrier) (hT : Table (M.extend P hG).carrier L C T)
    (B : Book.Presentation (M.extend P hG).carrier W R)
    (hb : B.Q = (Factor.array (V := (M.extend P hG).carrier)
      (subset_genericExtension P hG.one_mem hl) ht hT.func).product)
    (hv : ∀ x ∈ W, Decode.Value (M.extend P hG).carrier d L (genericSet P G) T x (apply B.π x))
    (hw : W ∈ M.carrier) (hx : w ∈ W) {y : ℕ → ZFSet.{u}} (hy : ∀ n, y n ∈ W)
    (hm : MovesValue A G (M.extend P hG).carrier d L T w y) :
    ∃ z ∈ W, ZFSet.pair z w ∈ R ∧ ∀ᶠ n in atTop, ZFSet.pair z (y n) ∈ R := by
  have hA : Absorbs A G B.Q := by
    rw [hb]
    refine Factor.array_absorbs A hG hl ht hT.func (fun a ha ↦ ?_)
    rw [hT.value ha]
    exact closed_tails hG hC hc hground (trans hl ha) (hold a ha)
  obtain ⟨σ, hσ, hn, he⟩ := trans B.Q.P_mem (apply_mem_codomain B.func hx)
  have hσ' : Decode.Value (M.extend P hG).carrier d L (genericSet P G) T w (val G σ) := by
    rw [he]
    exact hv w hx
  have he' : ∀ᶠ n in atTop, A.orbit G σ n = apply B.π (y n) := by
    filter_upwards [value_orbit hG (stays_table hG hc hl ht hT) hd hl (trans hw hx) hm
      ⟨σ, hσ, hn⟩ hσ'] with n h
    exact Decode.Value.unique (V := (M.extend P hG).carrier) ho ⟨_, (A.move n).autName_mem hσ,
      (A.move n).isName_autName hn, rfl⟩
      (trans B.Q.P_mem (apply_mem_codomain B.func (hy n))) h (hv _ (hy n))
  have hlate : ∀ᶠ n in atTop, A.orbit G σ n ∈ B.Q.P := by
    filter_upwards [he'] with n h
    rw [h]
    exact apply_mem_codomain B.func (hy n)
  obtain ⟨q, hq, hqt⟩ := hA σ hσ hn (he.symm ▸ apply_mem_codomain B.func hx) hlate
  obtain ⟨z, hz, hzq⟩ := B.onto q hq.mem_left
  refine ⟨z, hz, (B.order _ hz _ hx).mpr ?_, ?_⟩
  · rwa [hzq, ← he]
  · filter_upwards [he', hqt] with n hn' hqn
    rwa [B.order _ hz _ (hy n), hzq, ← hn']

assert_standard_axioms absorb_stage

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Lower
