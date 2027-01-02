/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LocalOwn
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxColor
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The uniform definition computes the colours

For a poset whose conditions are codes, the colours can be described by the supports of the codes.
The uniform definition of the colouring function expresses this description. For a poset on which
the automorphisms of the memory act, it therefore defines the colouring function. For a cut at an
index k, it defines a colouring function in the smaller extension, and the two functions agree on
all reals of the smaller extension.

The values use all labels of an index, also those outside the cut. Only the conditions are
restricted.

This file was written by Claude (Anthropic's AI model) working under the direction of Deklan
Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms SplitOrder.Embed
open FormulaMeta Supported

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V} {P Q : ForcingPoset V}
  {X E E' A A' B C C₀ W β k l p x y : ZFSet.{u}} {G : Set ZFSet.{u}}

/-! ### Colours from the supports of codes -/

/-- The codes in B with indices in E and labels in A. -/
def codesOn (D : Memory V) (B E A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ codeIdx D (aleph1In V) p ⊆ E ∧ codeLab D (aleph1In V) p ⊆ A) B

theorem mem_codesOn : p ∈ codesOn D B E A ↔
    p ∈ B ∧ codeIdx D (aleph1In V) p ⊆ E ∧ codeLab D (aleph1In V) p ⊆ A := ZFSet.mem_sep

theorem codesOn_sub : codesOn D B E A ⊆ B := ZFSet.sep_subset

/-- The sets of colour l, for a poset of codes. -/
def Hue (D : Memory V) (Q : ForcingPoset V) (X : ZFSet.{u}) (G : Set ZFSet.{u}) (l : ZFSet.{u}) :
    Set ZFSet.{u} :=
  Rd Q X G (codesOn D Q.P (own D l) (D.active l)) \
    Rd Q X G (codesOn D Q.P (D.memIndices l) (D.active l))

/-- The function C gives each member of E the labels of its colours, for a poset of codes. -/
def IsHued (D : Memory V) (Q : ForcingPoset V) (X : ZFSet.{u}) (G : Set ZFSet.{u})
    (E C : ZFSet.{u}) : Prop :=
  ∀ x ∈ E, ∀ a, a ∈ apply C x ↔ ∃ l ∈ D.I, x ∈ Hue D Q X G l ∧ a ∈ D.active l

/-- The supports used for the poset are those of the codes. -/
def Supported.Canonical (S : Supported D P) : Prop :=
  ∀ p ∈ P.P, S.idx p = codeIdx D (aleph1In V) p ∧ S.lab p = codeLab D (aleph1In V) p

namespace Formula

private theorem mem_row (hl : l ∈ D.I) (b : Bool) (hp : p ∈ W) :
    ZFSet.pair l p ∈ K D W b ↔
      codeIdx D (aleph1In V) p ⊆ (if b then own D l else D.memIndices l) ∧
        codeLab D (aleph1In V) p ⊆ D.active l := by
  rw [K, pair_mem_pairSep, and_iff_right hl, and_iff_right hp]
  refine and_congr ⟨fun h i hi ↦ ?_, fun h i _ hi ↦ ?_⟩
    ⟨fun h a ha ↦ D.mem_active.2 ⟨(mem_codeLab.1 ha).1, h a (mem_codeLab.1 ha).1 ha⟩,
      fun h a _ ha ↦ (D.mem_active.1 (h ha)).2⟩
  · have hiI := (mem_codeIdx.1 hi).1
    have h' := h i hiI hi
    cases b
    · exact D.mem_memIndices.2 ⟨hiI, h'.resolve_right fun h ↦ Bool.false_ne_true h.1⟩
    · exact ZFSet.mem_insert_iff.2 (h'.symm.imp And.right fun h ↦ D.mem_memIndices.2 ⟨hiI, h⟩)
  · have h' := h hi
    cases b
    · exact .inl (D.mem_memIndices.1 h').2
    · exact (ZFSet.mem_insert_iff.1 h').symm.imp (fun h ↦ (D.mem_memIndices.1 h).2)
        fun h ↦ ⟨rfl, h⟩

/-- The reads in the uniform definition are reads from the codes with supports at an index. -/
theorem read_row (hW : W ∈ V) (hQ : Q.P ⊆ W) (hG : G ⊆ Q.P) (hx : x ⊆ Formula.X) (hl : l ∈ D.I)
    (b : Bool) :
    Read (cntSubsetsIn V (ZFSet.prod W Formula.X)) W Formula.X (K D W b) (genericSet Q G) l x ↔
      x ∈ Rd Q Formula.X G (codesOn D Q.P (if b then own D l else D.memIndices l) (D.active l)) :=
  read_iff hW hQ hG hx fun p ↦ by
    rw [mem_codesOn]
    exact and_congr_right fun hp ↦ (mem_row hl b (hQ hp)).symm

/-- **The uniform definition describes the colours given by the supports of the codes.** -/
theorem theta_iff {N : Set ZFSet.{u}} [TransitiveModel N] (hW : W ∈ V) (hQ : Q.P ⊆ W)
    (hG : G ⊆ Q.P) :
    θ N (envCons C (envCons (genericSet Q G) (envCons β (ξ D W)))) ↔
      (∀ x ∈ cantorRealsIn N, apply C x ⊆ D.L) ∧ IsHued D Q Formula.X G (cantorRealsIn N) C := by
  change Spec (cantorRealsIn N) D.I D.L D.A (cntSubsetsIn V (ZFSet.prod W Formula.X)) W Formula.X
    (K D W true) (K D W false) (genericSet Q G) C ↔ _
  have hrow {x} (hx : x ∈ cantorRealsIn N) (a : ZFSet.{u}) (ha : a ∈ D.L) :
      (∃ k ∈ D.I, ZFSet.pair k a ∈ D.A ∧
        Read (cntSubsetsIn V (ZFSet.prod W Formula.X)) W Formula.X (K D W true)
          (genericSet Q G) k x ∧
        ¬ Read (cntSubsetsIn V (ZFSet.prod W Formula.X)) W Formula.X (K D W false)
          (genericSet Q G) k x) ↔
      ∃ l ∈ D.I, x ∈ Hue D Q Formula.X G l ∧ a ∈ D.active l := by
    have hxX : x ⊆ Formula.X := (mem_cantorRealsIn.1 hx).2.1
    refine exists_congr fun l ↦ and_congr_right fun hl ↦ ?_
    rw [read_row hW hQ hG hxX hl, read_row hW hQ hG hxX hl, D.mem_active, and_iff_right ha,
      and_comm]
    exact Iff.rfl
  constructor
  · refine fun h ↦ ⟨fun x hx ↦ (h x hx).1, fun x hx a ↦ ⟨fun ha ↦ ?_, fun ha ↦ ?_⟩⟩
    · have haL := (h x hx).1 ha
      exact (hrow hx a haL).1 (((h x hx).2 a haL).1 ha)
    · obtain ⟨l, -, -, hal⟩ := id ha
      have haL := (D.mem_active.1 hal).1
      exact ((h x hx).2 a haL).2 ((hrow hx a haL).2 ha)
  · exact fun ⟨hL, h⟩ x hx ↦ ⟨hL x hx, fun a ha ↦ (h x hx a).trans (hrow hx a ha).symm⟩

end Formula

namespace Supported

variable {S : Supported D P}

/-! ### The full poset -/

theorem Canonical.on_eq (hS : S.Canonical) : S.on E A = codesOn D P.P E A := by
  ext p
  rw [S.mem_on, mem_codesOn]
  exact and_congr_right fun hp ↦ by rw [(hS p hp).1, (hS p hp).2]

theorem Canonical.hue_eq (hS : S.Canonical) (X : ZFSet.{u}) (G : Set ZFSet.{u}) (l : ZFSet.{u}) :
    Hue D P X G l = S.color X G l := by
  rw [Hue, ← hS.on_eq, ← hS.on_eq]
  rfl

/-- **The uniform definition gives the colouring function of the iteration.** -/
theorem Canonical.isColoring (hS : S.Canonical) {N : Set ZFSet.{u}} [TransitiveModel N]
    (hW : W ∈ V) (hP : P.P ⊆ W) (hG : G ⊆ P.P)
    (h : Formula.θ N (envCons C (envCons (genericSet P G) (envCons β (Formula.ξ D W))))) :
    S.IsColoring Formula.X G (cantorRealsIn N) C := fun x hx a ↦ by
  have h := ((Formula.theta_iff hW hP hG).1 h).2 x hx a
  simpa only [hS.hue_eq] using h

/-! ### The cut at an index -/

/-- The conditions of the cut with supports in given sets. -/
theorem Canonical.codesOn_cut (hS : S.Canonical) (hQ : Q.P = S.on E A) :
    codesOn D Q.P E' A' = S.on (E ∩ E') (A ∩ A') := by
  ext p
  rw [mem_codesOn, hQ, S.mem_on, S.mem_on, and_assoc]
  refine and_congr_right fun hp ↦ ?_
  rw [(hS p hp).1, (hS p hp).2]
  constructor
  · rintro ⟨⟨h₁, h₂⟩, h₃, h₄⟩
    exact ⟨fun _ h ↦ ZFSet.mem_inter.2 ⟨h₁ h, h₃ h⟩, fun _ h ↦ ZFSet.mem_inter.2 ⟨h₂ h, h₄ h⟩⟩
  · rintro ⟨h₁, h₂⟩
    exact ⟨⟨fun _ h ↦ (ZFSet.mem_inter.1 (h₁ h)).1, fun _ h ↦ (ZFSet.mem_inter.1 (h₂ h)).1⟩,
      fun _ h ↦ (ZFSet.mem_inter.1 (h₁ h)).2, fun _ h ↦ (ZFSet.mem_inter.1 (h₂ h)).2⟩

/-- The colours computed in a cut are the colours of the full poset. -/
theorem Localized.mem_hue_iff (h : S.Localized X G E A) (hS : S.Canonical) (hQ : Q.P = S.on E A)
    (hG : G ⊆ P.P) (hl : l ∈ D.I) (hy : y ∈ Rd P X G (S.on E A)) :
    y ∈ Hue D Q X (part Q G) l ↔ y ∈ S.color X G l := by
  rw [h.mem_color_iff_part hQ hG hl hy, Hue, hS.codesOn_cut hQ, hS.codesOn_cut hQ]
  exact Iff.rfl

/-- **The uniform definition in the extension by the cut at k gives the colours of the full
iteration.** -/
theorem Canonical.isColoring_cut (hS : S.Canonical) (hV : V.Countable) (hc : HasCCC V P)
    (hG : IsGeneric P G) (hk : k ∈ D.I) (hF : Full Q P)
    (hQ : Q.P = S.on (own D k) (D.active k)) {N₀ : Set ZFSet.{u}} [TransitiveModel N₀]
    (hN₀ : N₀ = genericExtension V Q.P (part Q G)) (hW : W ∈ V) (hP : P.P ⊆ W)
    (h : Formula.θ N₀
      (envCons C₀ (envCons (genericSet Q (part Q G)) (envCons β (Formula.ξ D W))))) :
    S.IsColoring Formula.X G (cantorRealsIn N₀) C₀ := fun x hx a ↦ by
  have hX := Formula.X_mem (V := V)
  have hXc : IsCountableIn V Formula.X.{u} := isCountableIn_prod omega_mem (zfNat_mem 2)
    isCountableIn_omega (isCountableIn_zfNat 2)
  obtain ⟨hxN, hx2, -⟩ := mem_cantorRealsIn.1 hx
  have hxR := mem_rd_of_full hF hc hX hXc hG (hN₀ ▸ hxN) hx2
  rw [hQ] at hxR
  have hp : part Q G ⊆ Q.P := fun _ h ↦ h.2
  refine (((Formula.theta_iff hW (hF.sub.trans hP) hp).1 h).2 x hx a).trans ?_
  refine exists_congr fun l ↦ and_congr_right fun hl ↦ and_congr_left fun _ ↦ ?_
  exact (localized_own hV hc hX hG hk).mem_hue_iff hS hQ hG.subset hl hxR

/-- **The two colouring functions agree on the reals of the cut.** -/
theorem Canonical.apply_cut (hS : S.Canonical) (hV : V.Countable) (hc : HasCCC V P)
    (hG : IsGeneric P G) (hk : k ∈ D.I) (hF : Full Q P)
    (hQ : Q.P = S.on (own D k) (D.active k)) {N N₀ : Set ZFSet.{u}} [TransitiveModel N]
    [TransitiveModel N₀] (hN₀ : N₀ = genericExtension V Q.P (part Q G)) (hN : N₀ ⊆ N)
    (hW : W ∈ V) (hP : P.P ⊆ W)
    (h₀ : Formula.θ N₀
      (envCons C₀ (envCons (genericSet Q (part Q G)) (envCons β (Formula.ξ D W)))))
    (h : Formula.θ N (envCons C (envCons (genericSet P G) (envCons β (Formula.ξ D W)))))
    (hx : x ∈ cantorRealsIn N₀) : apply C₀ x = apply C x :=
  (hS.isColoring_cut hV hc hG hk hF hQ hN₀ hW hP h₀).apply_eq (hS.isColoring hW hP hG.subset h) hx
    (mem_cantorRealsIn.2 ⟨hN (mem_cantorRealsIn.1 hx).1, (mem_cantorRealsIn.1 hx).2⟩)

/-- A real of the cut which is not read in the memory of k has the colour k. -/
theorem IsColoring.apply_cut (hC : S.IsColoring X G E C) (hV : V.Countable) (hc : HasCCC V P)
    (hX : X ∈ V) (hXc : IsCountableIn V X) (hG : IsGeneric P G) (hk : k ∈ D.I) (hF : Full Q P)
    (hQ : Q.P = S.on (own D k) (D.active k)) (hx : x ∈ E) (hxX : x ⊆ X)
    (hxN : x ∈ genericExtension V Q.P (part Q G)) (hn : x ∉ S.past X G k) :
    apply C x = D.active k :=
  hC.eq_active (D.movable hV) hc hX hG hx hk
    ⟨show x ∈ Rd P X G (S.on (own D k) (D.active k)) from
      hQ ▸ mem_rd_of_full hF hc hX hXc hG hxN hxX, hn⟩

end Supported

assert_standard_axioms Formula.theta_iff
assert_standard_axioms Supported.Canonical.apply_cut
assert_standard_axioms Supported.IsColoring.apply_cut

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
