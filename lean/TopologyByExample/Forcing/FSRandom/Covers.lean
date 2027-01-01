/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FSRandom.Syntax

/-!
# Forcing a finite family to cover a cylinder

At each sufficiently long level, an injection witnesses that a finite union of
effective trees covers at least three quarters of a prefix cylinder. The predicate
can be expressed using the full iteration order and the local enumeration.

This argument was written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) applied the general stage order and
membership lemmas under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open ZFSet

universe u

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Ground-model container for finite partial injections `(3 × 2^{<ω}) ⇀ (4 × 2^{<ω})`. -/
noncomputable def fsRndCylInjSet (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  finSubsetsIn M (ZFSet.prod
    (ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u})
    (ZFSet.prod (zfNat.{u} 4) rndBinSeqs.{u}))

theorem fsRndCylInjSet_mem : fsRndCylInjSet M ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h3M : zfNat.{u} 3 ∈ M := hTrans hW (zfNat_mem_omega 3)
  have h4M : zfNat.{u} 4 ∈ M := hTrans hW (zfNat_mem_omega 4)
  exact finSubsetsIn_mem (TransitiveModel.prod_mem
    (TransitiveModel.prod_mem h3M rndBinSeqs_mem)
    (TransitiveModel.prod_mem h4M rndBinSeqs_mem))

/-- Purely bounded predicate: `f` is an injection from `3 × { x ∈ rndLevel L | s ⊆ x }` into
`4 × { y ∈ rndLevel L | s ⊆ y }`. -/
def fsRndIsCylInj (s L f : ZFSet.{u}) : Prop :=
  let D := ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u}
  let C := ZFSet.prod (zfNat.{u} 4) rndBinSeqs.{u}
  (∀ pr ∈ f, ∃ a ∈ D, ∃ b ∈ C, pr = ZFSet.pair a b ∧
    (∃ i ∈ zfNat.{u} 3, ∃ x ∈ rndBinSeqs.{u}, a = ZFSet.pair i x ∧ dom x = L ∧ s ⊆ x) ∧
    (∃ j ∈ zfNat.{u} 4, ∃ y ∈ rndBinSeqs.{u}, b = ZFSet.pair j y ∧ dom y = L ∧ s ⊆ y)) ∧
  (∀ i ∈ zfNat.{u} 3, ∀ x ∈ rndBinSeqs.{u}, dom x = L → s ⊆ x →
    ∃ b ∈ C, ZFSet.pair (ZFSet.pair i x) b ∈ f) ∧
  (∀ a ∈ D, ∀ b₁ ∈ C, ∀ b₂ ∈ C, ZFSet.pair a b₁ ∈ f → ZFSet.pair a b₂ ∈ f → b₁ = b₂) ∧
  (∀ a₁ ∈ D, ∀ a₂ ∈ D, ∀ b ∈ C, ZFSet.pair a₁ b ∈ f → ZFSet.pair a₂ b ∈ f → a₁ = a₂)

/-- `u ∈ P_β` forces every target string `y` in the range of `f` to lie in `⋃_{ξ ∈ S} effTree ξ`. -/
def fsRndCylInjInUnion (M : Set ZFSet.{u}) [TransitiveModel M]
    (β le₂ eBook S u f : ZFSet.{u}) : Prop :=
  ∀ pr ∈ f, ∃ a ∈ ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u},
    ∃ j ∈ zfNat.{u} 4, ∃ y ∈ rndBinSeqs.{u},
      pr = ZFSet.pair a (ZFSet.pair j y) ∧
      ∃ ξ ∈ S, fsRndEffMem M β le₂ (apply eBook β) u ξ y

/-- Ground-model syntactic condition: `w ∈ P_β` forces
`(3 / 4) / 2^n ≤ rndMeas (rndPrefixTree s ∩ ⋃_{ξ ∈ S} fsRndEffTree (eBook β) G_β ξ)`.
Here `le₂ = fsIterLe M book ω₂^M` (which agrees with `fsIterLe M book β` on `fsDomain M β`). -/
def fsRndUnionCovers (M : Set ZFSet.{u}) [TransitiveModel M]
    (β le₂ eBook w s S : ZFSet.{u}) : Prop :=
  let Pβ := fsDomain M β
  ∀ L ∈ ZFSet.omega.{u}, dom s ⊆ L →
    ∀ q ∈ Pβ, ZFSet.pair q w ∈ le₂ →
      ∃ u ∈ Pβ, ZFSet.pair u q ∈ le₂ ∧ ∃ f ∈ fsRndCylInjSet M,
        fsRndIsCylInj s L f ∧ fsRndCylInjInUnion M β le₂ eBook S u f

/-- Helper: `fsRndEffMem` uses only `le₂` restricted to `fsDomain M β`, so `fsRndEffMem M β le₂`
agrees with `fsRndEffMem M β (fsIterLe M book β)`. -/
theorem fsRndEffMem_le2_iff {book β e p ξ s : ZFSet.{u}}
    (hβSub : β ⊆ aleph2In M) (hβM : β ∈ M) (hpβ : p ∈ fsDomain M β) :
    fsRndEffMem M β (fsIterLe M book (aleph2In M)) e p ξ s ↔
    fsRndEffMem M β (fsIterLe M book β) e p ξ s := by
  have hLeIff : ∀ a ∈ fsDomain M β, ∀ b ∈ fsDomain M β,
      ZFSet.pair a b ∈ fsIterLe M book (aleph2In M) ↔
      ZFSet.pair a b ∈ fsIterLe M book β := fun a ha b hb =>
    (mem_fsIterLe_iff_aleph2 hβSub hβM ha hb).symm
  have hTM : ∀ τ q t, q ∈ fsDomain M β →
      (FSInA (fsDomain M β) (fsIterLe M book (aleph2In M)) τ q t ↔
       FSInA (fsDomain M β) (fsIterLe M book β) τ q t) := fun τ q t hq => by
    unfold FSInA
    refine forall₂_congr fun a ha ↦ imp_congr (hLeIff a ha q hq)
      (exists_congr fun r ↦ and_congr_right fun hr ↦ and_congr (hLeIff r hr a ha) ?_)
    exact exists_congr fun z ↦ and_congr_right fun _ ↦ and_congr_right fun hz ↦ hLeIff r hr z hz
  have hGood : ∀ τ q, q ∈ fsDomain M β →
      (fsRndTreeGood M β (fsIterLe M book (aleph2In M)) τ q ↔
       fsRndTreeGood M β (fsIterLe M book β) τ q) := fun τ q hq => by
    unfold fsRndTreeGood
    refine and_congr (hTM τ q ∅ hq) (and_congr ?_ ?_)
    · refine forall₂_congr fun a ha ↦ imp_congr (hLeIff a ha q hq) ?_
      unfold fsRndPrunes
      refine forall₂_congr fun t _ ↦ imp_congr (hTM τ a t ha) (and_congr ?_ ?_)
      · exact forall₂_congr fun m _ ↦ forall_congr' fun _ ↦
          exists_congr fun v ↦ and_congr_right fun hv ↦ and_congr (hLeIff v hv a ha)
            (hTM τ v (restrict t m) hv)
      · exact exists_congr fun v ↦ and_congr_right fun hv ↦ and_congr (hLeIff v hv a ha)
          (exists_congr fun b ↦ and_congr_right fun _ ↦
            hTM τ v (insert (ZFSet.pair (dom t) b) t) hv)
    · refine forall₂_congr fun a ha ↦ imp_congr (hLeIff a ha q hq)
        (exists_congr fun r ↦ and_congr_right fun hr ↦ and_congr (hLeIff r hr a ha)
          (exists_congr fun k ↦ and_congr_right fun _ ↦ forall₂_congr fun n _ ↦ ?_))
      refine forall₂_congr fun w hw ↦ imp_congr (hLeIff w hw r hr)
        (exists_congr fun u ↦ and_congr_right fun hu ↦ and_congr (hLeIff u hu w hw)
          (exists_congr fun f ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_))
      unfold fsRndInjInTree
      exact forall₂_congr fun pr _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun t ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦ hTM τ u t hu
  unfold fsRndEffMem
  refine forall₂_congr fun q hq ↦ imp_congr (hLeIff q hq p hpβ)
    (exists_congr fun r ↦ and_congr_right fun hr ↦ and_congr (hLeIff r hr q hq)
      (or_congr Iff.rfl (or_congr ?_ (and_congr (hGood _ r hr) (hTM _ r s hr)))))
  exact forall₂_congr fun u hu ↦ imp_congr (hLeIff u hu r hr) (not_congr (hGood _ u hu))

/-- The injection witnessing the cylinder estimate is tested by a bounded formula. -/
theorem definable_fsRndIsCylInj : Definable3 M fsRndIsCylInj := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  unfold fsRndIsCylInj
  dsimp only
  zfdef

/-- Only the local enumeration needs to belong to the ground model. -/
theorem definable_fsRndCylInjInUnion {β l e : ZFSet.{u}} (hβ : β ∈ M)
    (hl : l ∈ M) (he : apply e β ∈ M) :
    Definable3 M (fsRndCylInjInUnion M β l e) := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hmem : Definable3 M (fsRndEffMem M β l (apply e β)) :=
    definable_fsRndEffMem (.const hβ) (.const hl) (.const he) (.var 0) (.var 1) (.var 2)
  unfold fsRndCylInjInUnion
  zfdef [hmem]

/-- At a fixed stage, covering is definable in the condition, cylinder and family. -/
theorem definable_fsRndUnionCovers {β l e : ZFSet.{u}} (hβ : β ∈ M)
    (hl : l ∈ M) (he : apply e β ∈ M) :
    Definable3 M (fsRndUnionCovers M β l e) := by
  have hP := fsDomain_mem hβ
  have hF : fsRndCylInjSet M ∈ M := fsRndCylInjSet_mem
  have hu := definable_fsRndCylInjInUnion hβ hl he
  unfold fsRndUnionCovers
  dsimp only
  zfdef [hu, definable_fsRndIsCylInj (M := M)]

end TopologyByExample.Forcing
