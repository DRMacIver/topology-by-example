/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.CompleteLatticeIntervals
public import Mathlib.Topology.Order.Compact
public import TopologyByExample.Cardinals.ConsolidatedPart03
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.ConsolidatedPart04`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Cardinals.SpacesGchCore
section _Consolidated_001

/-!
# GCH-Core Parameterized Hausdorff Families for the Classic Six

This module extends `TopologyByExample.Cardinals.SpacesFrontier` with four general Hausdorff
operators and parameterized families that lift verified GCH-core coverage from `174 / 306` to
`267 / 306` (`262` in pure ZFC, `+2` under CH, `+3` under GCH):

1. **`PunctureSeq κ μ`** (pure ZFC, `ℵ₀ ≤ κ ≤ μ ≤ 2 ^ κ`):
   punctures `SigmaZero κ × CantorCube μ × (ℕ → Bool)` at `2 ^ μ` points outside a `κ`-dense set
   by deleting a disjoint convergent sequence at each point, realizing exact vector
   `(ℵ₀, κ, 2 ^ μ, ℵ₀, μ, 2 ^ μ)` (`+51` ZFC profiles across `μ = κ` and `μ = 2 ^ κ`).
2. **`IndepTailApex Y E O`** (pure ZFC):
   given an infinite Hausdorff space `Y` with a discrete subspace `E` of size `#Y` separated by
   open sets `O`, forms `(ℕ × Y) ∪ {∞}` with an independent tail filter at `∞`, preserving
   `c`, `d`, `L`, and `card` while raising `χ = w = 2 ^ card Y`.
   Applied to `SigmaZero κ`, `FortCard κ`, `SepCompactSub0`, `DenseSigmaTwoPow κ`, and
   `KatetovDenseSig κ` (giving a 10-line ZFC proof of Juhász–Kunen's `w = 2 ^ (2 ^ (2 ^ d))`),
   this adds `+24` ZFC profiles.
3. **`KatetovDenseSub κ μ`** (pure ZFC, `ℵ₀ ≤ κ ≤ μ ≤ 2 ^ κ`):
   Katětov-on-dense refinement on `D ∪ S ⊆ SigmaZero κ × CantorCube κ` (`|D| ≤ κ`, `|S| = μ`),
   realizing `(ℵ₀, κ, μ, μ, κ, μ)`.
4. **`FinalSegCantor κ`** and **`FinalSegBaire κ`** (pure ZFC):
   non-regular Hausdorff final-segment refinements on cofinal `κ⁺`-sized subsets of
   `CantorCube κ` and `BaireSpace κ`, realizing `(ℵ₀, κ⁺, κ⁺, κ, κ, κ⁺)` and
   `(κ, κ⁺, κ⁺, κ, ℵ₀, κ⁺)` (at `κ = bethOmega`, where `κ⁺ ≤ κ ^ ℵ₀`), adding `+13` ZFC
   profiles and `+1` CH profile (`FinalSegCantor ℵ₀` under `𝔠 = ℵ₁`).
5. **`SplitLexCube κ`** (CH at `κ = ℵ₁`, GCH for `κ ≥ ℵ₂`):
   the compact Hausdorff lexicographic double arrow `2 ^ κ × Bool`, whose square has a discrete
   anti-diagonal of size `2 ^ κ` and density `≤ 2 ^ (< κ)`, so under `2 ^ (< κ) = κ`,
   `IndepTailApex (SplitLexCube κ × SplitLexCube κ)` realizes
   `(κ, κ, 2 ^ (2 ^ κ), ℵ₀, 2 ^ (2 ^ κ), 2 ^ κ)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Cardinal Filter
open scoped Cardinal Topology

namespace TopologyByExample.Cardinals

/-! ### Shared cardinal helper -/

/-- If `S ⊆ X` has `#S < #X` and `ℵ₀ ≤ #X`, then `#(Sᶜ : Set X) = #X`. -/
private theorem mk_compl_eq_of_lt {X : Type} {S : Set X}
    (hinf : (ℵ₀ : Cardinal.{0}) ≤ #X) (hlt : #S < #X) :
    #(Sᶜ : Set X) = #X := by
  have hadd : #S + #(Sᶜ : Set X) = #X := by
    rw [← Cardinal.mk_union_of_disjoint disjoint_compl_right, union_compl_self, Cardinal.mk_univ]
  by_contra hne
  have hle : #(Sᶜ : Set X) ≤ #X := Cardinal.mk_subtype_le _
  have hclt : #(Sᶜ : Set X) < #X := lt_of_le_of_ne hle hne
  have hmax : max #S #(Sᶜ : Set X) < #X := max_lt hlt hclt
  by_cases hfin : max #S #(Sᶜ : Set X) < (ℵ₀ : Cardinal.{0})
  · have : #S + #(Sᶜ : Set X) < (ℵ₀ : Cardinal.{0}) :=
      Cardinal.add_lt_aleph0 (lt_of_le_of_lt (le_max_left _ _) hfin)
        (lt_of_le_of_lt (le_max_right _ _) hfin)
    exact not_lt.mpr hinf (hadd ▸ this)
  · have hge := not_lt.mp hfin
    have hsum : #S + #(Sᶜ : Set X) ≤ max #S #(Sᶜ : Set X) := by
      calc
        #S + #(Sᶜ : Set X) ≤ max #S #(Sᶜ : Set X) + max #S #(Sᶜ : Set X) :=
          add_le_add (le_max_left _ _) (le_max_right _ _)
        _ = max #S #(Sᶜ : Set X) := by rw [Cardinal.add_eq_max hge, max_self]
    exact not_lt.mpr (hadd ▸ hsum) hmax

/-! ### Part 1: Convergent-Sequence Puncture Operator (`PunctureSeq κ μ`) -/

namespace PunctureSeq

/-- Ambient `σ`-compact space `SigmaZero κ × CantorCube μ × (ℕ → Bool)`. -/
abbrev Base (κ μ : Cardinal.{0}) : Type :=
  (SigmaZero κ × CantorCube μ) × (ℕ → Bool)

/-- The constant-false function in `ℕ → Bool`. -/
def zeroNat : ℕ → Bool := fun _ ↦ false

/-- The `n`-th unit indicator in `ℕ → Bool`. -/
def unitNat (n : ℕ) : ℕ → Bool := fun k ↦ decide (k = n)

/-- The constant-false element of `SigmaZero κ`. -/
def zeroSig (κ : Cardinal.{0}) : SigmaZero κ :=
  ⟨fun _ ↦ false, by simp⟩

theorem unitNat_ne_zeroNat (n : ℕ) : unitNat n ≠ zeroNat := fun h ↦ by
  have h' := congrFun h n
  simp [unitNat, zeroNat] at h'

theorem tendsto_unitNat : Tendsto unitNat atTop (𝓝 zeroNat) := by
  rw [tendsto_pi_nhds]
  intro k
  refine tendsto_atTop_of_eventually_const (i₀ := k + 1) fun n hn ↦ ?_
  have hne : k ≠ n := by omega
  simp [unitNat, zeroNat, hne]

/-- The sequence `n ↦ ((zeroSig κ, a), unitNat n)` converging to `((zeroSig κ, a), zeroNat)`. -/
def seqSet (κ μ : Cardinal.{0}) (a : CantorCube μ) : Set (Base κ μ) :=
  range fun n : ℕ ↦ ((zeroSig κ, a), unitNat n)

/-- The limit point `((zeroSig κ, a), zeroNat)` of `seqSet κ μ a`. -/
def limPt (κ μ : Cardinal.{0}) (a : CantorCube μ) : Base κ μ :=
  ((zeroSig κ, a), zeroNat)

theorem limPt_not_mem_seqSet (κ μ : Cardinal.{0}) (a : CantorCube μ) :
    limPt κ μ a ∉ seqSet κ μ a := by
  rintro ⟨n, hn⟩
  exact unitNat_ne_zeroNat n (congrArg Prod.snd hn)

theorem isClosed_insert_seqSet (κ μ : Cardinal.{0}) (a : CantorCube μ) :
    IsClosed (insert (limPt κ μ a) (seqSet κ μ a)) := by
  have hcomp_nat : IsCompact (insert zeroNat (range unitNat)) :=
    tendsto_unitNat.isCompact_insert_range
  let f : (ℕ → Bool) → Base κ μ := fun t ↦ ((zeroSig κ, a), t)
  have hf : Continuous f := continuous_const.prodMk continuous_id
  have himg : f '' insert zeroNat (range unitNat) = insert (limPt κ μ a) (seqSet κ μ a) := by
    ext p
    simp [f, limPt, seqSet, image_insert_eq]
  exact (himg ▸ hcomp_nat.image hf).isClosed

/-- Chosen dense subset of `Base κ μ` of cardinality at most `κ` (when `ℵ₀ ≤ κ ≤ μ ≤ 2 ^ κ`). -/
noncomputable def denseBase (κ μ : Cardinal.{0}) : Set (Base κ μ) :=
  let D1 : Set (CantorCube μ) := (exists_dense_mk_le_density (CantorCube μ)).choose
  let D2 : Set (ℕ → Bool) := (exists_dense_mk_le_density (ℕ → Bool)).choose
  ((Set.univ : Set (SigmaZero κ)) ×ˢ D1) ×ˢ D2

theorem denseBase_dense (κ μ : Cardinal.{0}) : Dense (denseBase κ μ) := by
  have h1 : Dense (exists_dense_mk_le_density (CantorCube μ)).choose :=
    (exists_dense_mk_le_density (CantorCube μ)).choose_spec.1
  have h2 : Dense (exists_dense_mk_le_density (ℕ → Bool)).choose :=
    (exists_dense_mk_le_density (ℕ → Bool)).choose_spec.1
  exact (dense_univ.prod h1).prod h2

theorem denseBase_mk_le {κ μ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hμ : μ ≤ (2 : Cardinal.{0}) ^ κ) :
    #(denseBase κ μ) ≤ κ := by
  have h1 : #((exists_dense_mk_le_density (CantorCube μ)).choose) ≤ κ :=
    (exists_dense_mk_le_density (CantorCube μ)).choose_spec.2.trans
      (CantorCube.density_le_of_le_two_pow hκ hμ)
  have h2 : #((exists_dense_mk_le_density (ℕ → Bool)).choose) ≤ (ℵ₀ : Cardinal.{0}) := by
    have hsep : density (ℕ → Bool) = (ℵ₀ : Cardinal.{0}) :=
      density_eq_aleph0_iff.mpr inferInstance
    exact (exists_dense_mk_le_density (ℕ → Bool)).choose_spec.2.trans hsep.le
  have hsig : #(SigmaZero κ) = κ := by
    have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
    rw [← card_eq_mk, SigmaZero.card_eq hκ]
  unfold denseBase
  dsimp only
  rw [Cardinal.mk_setProd, Cardinal.mk_setProd, Cardinal.mk_univ, hsig]
  calc
    κ * #(exists_dense_mk_le_density (CantorCube μ)).choose *
        #(exists_dense_mk_le_density (ℕ → Bool)).choose
        ≤ κ * κ * (ℵ₀ : Cardinal.{0}) :=
      mul_le_mul' (mul_le_mul' le_rfl h1) h2
    _ = κ * (ℵ₀ : Cardinal.{0}) := by rw [Cardinal.mul_eq_self hκ]
    _ = κ := (Cardinal.mul_eq_max hκ le_rfl).trans (max_eq_left hκ)

/-- Indices `a ∈ CantorCube μ` whose `{0} × {a} × (ℕ → Bool)` slice is disjoint from `denseBase`. -/
noncomputable def goodIdx (κ μ : Cardinal.{0}) : Set (CantorCube μ) :=
  {a | ∀ t : ℕ → Bool, ((zeroSig κ, a), t) ∉ denseBase κ μ}

theorem goodIdx_mk_eq {κ μ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hκμ : κ ≤ μ) (hμ : μ ≤ (2 : Cardinal.{0}) ^ κ) :
    #(goodIdx κ μ) = (2 : Cardinal.{0}) ^ μ := by
  have hμ0 : (ℵ₀ : Cardinal.{0}) ≤ μ := hκ.trans hκμ
  have hCant : #(CantorCube μ) = (2 : Cardinal.{0}) ^ μ := by
    have : Infinite (CantorCube μ) := CantorCube.infinite hμ0
    rw [← card_eq_mk, CantorCube.card_eq hμ0]
  have hbad : #((goodIdx κ μ)ᶜ : Set (CantorCube μ)) < #(CantorCube μ) := by
    have hsub : ((goodIdx κ μ)ᶜ : Set (CantorCube μ)) ⊆
        (fun p : Base κ μ ↦ p.1.2) '' denseBase κ μ := by
      intro a ha
      simp only [goodIdx, mem_compl_iff, mem_ofPred_eq, not_forall, not_not] at ha
      rcases ha with ⟨t, ht⟩
      exact ⟨((zeroSig κ, a), t), ht, rfl⟩
    calc
      #((goodIdx κ μ)ᶜ : Set (CantorCube μ))
          ≤ #((fun p : Base κ μ ↦ p.1.2) '' denseBase κ μ) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ #(denseBase κ μ) := Cardinal.mk_image_le
      _ ≤ κ := denseBase_mk_le hκ hμ
      _ ≤ μ := hκμ
      _ < (2 : Cardinal.{0}) ^ μ := Cardinal.cantor μ
      _ = #(CantorCube μ) := hCant.symm
  have heq : #(goodIdx κ μ) = #(((goodIdx κ μ)ᶜ)ᶜ : Set (CantorCube μ)) := by rw [compl_compl]
  rw [heq, mk_compl_eq_of_lt (hCant ▸ hμ0.trans (Cardinal.cantor μ).le) hbad, hCant]

/-- The deleted countable set at `p ∈ Base κ μ`: `seqSet κ μ a` at `limPt κ μ a` (`a ∈ goodIdx`),
and `∅` everywhere else. -/
noncomputable def punctSet (κ μ : Cardinal.{0}) (p : Base κ μ) : Set (Base κ μ) :=
  open scoped Classical in
  if p.1.1 = zeroSig κ ∧ p.1.2 ∈ goodIdx κ μ ∧ p.2 = zeroNat then seqSet κ μ p.1.2 else ∅

theorem punctSet_countable (κ μ : Cardinal.{0}) (p : Base κ μ) : (punctSet κ μ p).Countable := by
  classical
  unfold punctSet
  split_ifs
  · exact Set.countable_range _
  · exact Set.countable_empty

theorem punctSet_disjoint_denseBase (κ μ : Cardinal.{0}) (p : Base κ μ) :
    Disjoint (punctSet κ μ p) (denseBase κ μ) := by
  classical
  unfold punctSet
  split_ifs with h
  · rw [Set.disjoint_left]
    rintro _ ⟨n, rfl⟩ hD
    exact h.2.1 (unitNat n) hD
  · exact Set.empty_disjoint _

theorem punctSet_eq_empty_of_mem_denseBase {κ μ : Cardinal.{0}} {p : Base κ μ}
    (hp : p ∈ denseBase κ μ) : punctSet κ μ p = ∅ := by
  classical
  unfold punctSet
  split_ifs with h
  · exfalso
    have hp' : ((zeroSig κ, p.1.2), p.2) ∈ denseBase κ μ := by
      rcases p with ⟨⟨s, a⟩, t⟩; dsimp only at h ⊢; rw [← h.1]; exact hp
    exact h.2.1 p.2 hp'
  · rfl

end PunctureSeq

/-- The convergent-sequence punctured space `PunctureSeq κ μ` on
`SigmaZero κ × CantorCube μ × (ℕ → Bool)`. In pure ZFC, for `ℵ₀ ≤ κ ≤ μ ≤ 2 ^ κ`, it is an
infinite Hausdorff space with exact Classic Six vector `(ℵ₀, κ, 2 ^ μ, ℵ₀, μ, 2 ^ μ)`. -/
structure PunctureSeq (κ μ : Cardinal.{0}) : Type where
  /-- The underlying point in `SigmaZero κ × CantorCube μ × (ℕ → Bool)`. -/
  toBase : PunctureSeq.Base κ μ

namespace PunctureSeq

theorem toBase_injective {κ μ : Cardinal.{0}} : Injective (toBase (κ := κ) (μ := μ)) := by
  rintro ⟨x⟩ ⟨y⟩ h; cases h; rfl

noncomputable instance instTopologicalSpace (κ μ : Cardinal.{0}) :
    TopologicalSpace (PunctureSeq κ μ) where
  IsOpen U := ∀ p ∈ U, ∃ V : Set (Base κ μ), IsOpen V ∧ p.toBase ∈ V ∧
    ∀ q : PunctureSeq κ μ, q.toBase ∈ V \ punctSet κ μ p.toBase → q ∈ U
  isOpen_univ := fun _ _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ ↦ trivial⟩
  isOpen_inter U₁ U₂ h₁ h₂ p hp := by
    obtain ⟨V₁, hV₁, hp₁, hsub₁⟩ := h₁ p hp.1
    obtain ⟨V₂, hV₂, hp₂, hsub₂⟩ := h₂ p hp.2
    exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hp₁, hp₂⟩, fun q hq ↦
      ⟨hsub₁ q ⟨hq.1.1, hq.2⟩, hsub₂ q ⟨hq.1.2, hq.2⟩⟩⟩
  isOpen_sUnion S hS p hp := by
    rcases mem_sUnion.mp hp with ⟨U, hUS, hpU⟩
    obtain ⟨V, hV, hpV, hsub⟩ := hS U hUS p hpU
    exact ⟨V, hV, hpV, fun q hq ↦ mem_sUnion.mpr ⟨U, hUS, hsub q hq⟩⟩

theorem isOpen_iff {κ μ : Cardinal.{0}} {U : Set (PunctureSeq κ μ)} :
    IsOpen U ↔ ∀ p ∈ U, ∃ V : Set (Base κ μ), IsOpen V ∧ p.toBase ∈ V ∧
      ∀ q : PunctureSeq κ μ, q.toBase ∈ V \ punctSet κ μ p.toBase → q ∈ U := Iff.rfl

theorem continuous_toBase (κ μ : Cardinal.{0}) : Continuous (toBase (κ := κ) (μ := μ)) := by
  rw [continuous_def]
  intro V hV
  rw [isOpen_iff]
  intro p hp
  exact ⟨V, hV, hp, fun q hq ↦ hq.1⟩

instance instT2Space (κ μ : Cardinal.{0}) : T2Space (PunctureSeq κ μ) :=
  T2Space.of_injective_continuous toBase_injective (continuous_toBase κ μ)

theorem isOpen_compl_seqSet {κ μ : Cardinal.{0}} {a : CantorCube μ} (ha : a ∈ goodIdx κ μ) :
    IsOpen (PunctureSeq.mk '' seqSet κ μ a)ᶜ := by
  rw [isOpen_iff]
  rintro ⟨x⟩ hx
  by_cases hlim : x = limPt κ μ a
  · refine ⟨Set.univ, isOpen_univ, trivial, fun ⟨y⟩ hy ↦ ?_⟩
    subst hlim
    have hpunct : punctSet κ μ (limPt κ μ a) = seqSet κ μ a := by
      classical
      simp [punctSet, limPt, ha]
    rw [hpunct] at hy
    rintro ⟨z, hz, hEq⟩
    exact hy.2 (congrArg toBase hEq ▸ hz)
  · have hnotmem : x ∉ insert (limPt κ μ a) (seqSet κ μ a) := by
      rintro (rfl | hxseq)
      · exact hlim rfl
      · exact hx ⟨x, hxseq, rfl⟩
    refine ⟨(insert (limPt κ μ a) (seqSet κ μ a))ᶜ, (isClosed_insert_seqSet κ μ a).isOpen_compl,
      hnotmem, fun ⟨y⟩ hy ↦ ?_⟩
    rintro ⟨z, hz, hEq⟩
    have hyz : y = z := (congrArg toBase hEq).symm
    exact hy.1 (Or.inr (hyz ▸ hz))

theorem isOpen_diff_punctSet {κ μ : Cardinal.{0}} (p : Base κ μ) {V : Set (Base κ μ)}
    (hV : IsOpen V) : IsOpen (PunctureSeq.mk '' (V \ punctSet κ μ p)) := by
  classical
  unfold punctSet
  split_ifs with h
  · have hEq : PunctureSeq.mk '' (V \ seqSet κ μ p.1.2) =
        (toBase ⁻¹' V) ∩ (PunctureSeq.mk '' seqSet κ μ p.1.2)ᶜ := by
      ext ⟨y⟩
      simp only [mem_image, Set.mem_sdiff, mem_inter_iff, mem_preimage, mem_compl_iff]
      constructor
      · rintro ⟨z, ⟨hzV, hzS⟩, hEq⟩
        have hzy : z = y := congrArg toBase hEq
        subst hzy
        refine ⟨hzV, fun ⟨w, hwS, hEq2⟩ ↦ hzS ?_⟩
        have hwz : w = z := congrArg toBase hEq2
        exact hwz ▸ hwS
      · rintro ⟨hyV, hyS⟩
        exact ⟨y, ⟨hyV, fun hmem ↦ hyS ⟨y, hmem, rfl⟩⟩, rfl⟩
    rw [hEq]
    exact (hV.preimage (continuous_toBase κ μ)).inter (isOpen_compl_seqSet h.2.1)
  · have hEq : PunctureSeq.mk '' (V \ ∅) = toBase ⁻¹' V := by
      ext ⟨y⟩
      simp only [sdiff_empty, mem_image, mem_preimage]
      refine ⟨fun ⟨z, hz, hEq⟩ ↦ ?_, fun hy ↦ ⟨y, hy, rfl⟩⟩
      have hzy : z = y := congrArg toBase hEq
      exact hzy ▸ hz
    rw [hEq]
    exact hV.preimage (continuous_toBase κ μ)

theorem infinite {κ μ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    Infinite (PunctureSeq κ μ) := by
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
  have : Nonempty (CantorCube μ) := ⟨fun _ ↦ false⟩
  exact Infinite.of_injective (fun s : SigmaZero κ ↦ ⟨((s, fun _ ↦ false), zeroNat)⟩)
    fun _ _ h ↦ congrArg (fun p : PunctureSeq κ μ ↦ p.toBase.1.1) h

theorem card_eq {κ μ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hκμ : κ ≤ μ) :
    card (PunctureSeq κ μ) = (2 : Cardinal.{0}) ^ μ := by
  have hμ0 : (ℵ₀ : Cardinal.{0}) ≤ μ := hκ.trans hκμ
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
  have : Infinite (CantorCube μ) := CantorCube.infinite hμ0
  have : Infinite (ℕ → Bool) := inferInstance
  have e : PunctureSeq κ μ ≃ Base κ μ := ⟨toBase, PunctureSeq.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [card_congr e, card_prod, card_prod, SigmaZero.card_eq hκ, CantorCube.card_eq hμ0]
  have hnat : card (ℕ → Bool) = (𝔠 : Cardinal.{0}) := by
    rw [card_eq_mk, Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat,
      Cardinal.lift_ofNat, Cardinal.lift_uzero, Cardinal.two_power_aleph0]
  rw [hnat]
  have hc_le : (𝔠 : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ μ := by
    rw [← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left (by norm_num) hμ0
  have hκ_le : κ ≤ (2 : Cardinal.{0}) ^ μ := hκμ.trans (Cardinal.cantor μ).le
  rw [max_eq_right hκ_le, max_eq_left hc_le]

theorem dense_mk_denseBase (κ μ : Cardinal.{0}) :
    Dense (PunctureSeq.mk '' denseBase κ μ) := by
  rw [dense_iff_inter_open]
  intro U hU ⟨p, hpU⟩
  obtain ⟨V, hV, hpV, hsub⟩ := isOpen_iff.mp hU p hpU
  obtain ⟨d, hdV, hdD⟩ := dense_iff_inter_open.mp (denseBase_dense κ μ) V hV ⟨p.toBase, hpV⟩
  have hd_not : d ∉ punctSet κ μ p.toBase :=
    Set.disjoint_right.mp (punctSet_disjoint_denseBase κ μ p.toBase) hdD
  exact ⟨⟨d⟩, hsub ⟨d⟩ ⟨hdV, hd_not⟩, ⟨d, hdD, rfl⟩⟩

/-- The dense subspace `denseBase κ μ` has the exact same subspace topology in `PunctureSeq κ μ`
as in `Base κ μ`. -/
noncomputable def denseHomeomorph (κ μ : Cardinal.{0}) :
    denseBase κ μ ≃ₜ (PunctureSeq.mk '' denseBase κ μ) where
  toFun d := ⟨⟨d.val⟩, ⟨d.val, d.property, rfl⟩⟩
  invFun q := ⟨q.val.toBase, by
    rcases q.property with ⟨y, hy, hEq⟩; exact congrArg toBase hEq ▸ hy⟩
  left_inv _ := rfl
  right_inv _ := by rcases ‹_› with ⟨⟨_⟩, _⟩; rfl
  continuous_toFun := by
    rw [continuous_induced_rng, continuous_def]
    intro U hU
    rw [isOpen_induced_iff]
    refine ⟨⋃ d : {d : denseBase κ μ | (⟨d.val⟩ : PunctureSeq κ μ) ∈ U},
      (isOpen_iff.mp hU ⟨d.val.val⟩ d.property).choose, isOpen_iUnion fun d ↦
        (isOpen_iff.mp hU ⟨d.val.val⟩ d.property).choose_spec.1, ?_⟩
    ext ⟨x, hxD⟩
    simp only [mem_preimage, mem_iUnion]
    constructor
    · rintro ⟨⟨⟨y, hyD⟩, hyU⟩, hxV⟩
      have hspec := (isOpen_iff.mp hU ⟨y⟩ hyU).choose_spec
      have hnot : x ∉ punctSet κ μ y :=
        Set.disjoint_right.mp (punctSet_disjoint_denseBase κ μ y) hxD
      exact hspec.2.2 ⟨x⟩ ⟨hxV, hnot⟩
    · intro hxU
      have hspec := (isOpen_iff.mp hU ⟨x⟩ hxU).choose_spec
      exact ⟨⟨⟨x, hxD⟩, hxU⟩, hspec.2.1⟩
  continuous_invFun := by
    rw [continuous_induced_rng]
    exact (continuous_toBase κ μ).comp continuous_subtypeVal

/-- For `ℵ₀ ≤ μ`, `Base κ μ` is homeomorphic to `SigmaZero κ × CantorCube μ`. -/
noncomputable def baseHomeomorph {κ μ : Cardinal.{0}} (hμ : (ℵ₀ : Cardinal.{0}) ≤ μ) :
    Base κ μ ≃ₜ SigmaZero κ × CantorCube μ := by
  have hsum : #(μ.out ⊕ ℕ) = #μ.out := by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_out, Cardinal.mk_nat,
      Cardinal.add_eq_max hμ, max_eq_left hμ]
  let eIdx : μ.out ⊕ ℕ ≃ μ.out := (Cardinal.eq.mp hsum).some
  let hProd : CantorCube μ × (ℕ → Bool) ≃ₜ CantorCube μ :=
    { toFun := fun p i ↦ match eIdx.symm i with
        | Sum.inl m => p.1 m
        | Sum.inr n => p.2 n
      invFun := fun q ↦ (fun m ↦ q (eIdx (Sum.inl m)), fun n ↦ q (eIdx (Sum.inr n)))
      left_inv := fun ⟨_, _⟩ ↦ by
        apply Prod.ext <;> funext x <;> simp
      right_inv := fun q ↦ by
        funext i
        cases h : eIdx.symm i with
        | inl m =>
          have hi : eIdx (Sum.inl m) = i := by rw [← h, Equiv.apply_symm_apply]
          simp [h, hi]
        | inr n =>
          have hi : eIdx (Sum.inr n) = i := by rw [← h, Equiv.apply_symm_apply]
          simp [h, hi]
      continuous_toFun := by
        refine continuous_pi fun i ↦ ?_
        cases eIdx.symm i with
        | inl m => exact (continuous_apply m).comp continuous_fst
        | inr n => exact (continuous_apply n).comp continuous_snd
      continuous_invFun :=
        (continuous_pi fun m ↦ continuous_apply (eIdx (Sum.inl m))).prodMk
          (continuous_pi fun n ↦ continuous_apply (eIdx (Sum.inr n))) }
  exact (Homeomorph.prodAssoc _ _ _).trans (Homeomorph.prodCongr (Homeomorph.refl _) hProd)

theorem cellularity_eq {κ μ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hκμ : κ ≤ μ) (hμ : μ ≤ (2 : Cardinal.{0}) ^ κ) :
    cellularity (PunctureSeq κ μ) = (ℵ₀ : Cardinal.{0}) := by
  rw [← cellularity_dense_subtype (dense_mk_denseBase κ μ),
    ← cellularity_homeomorph (denseHomeomorph κ μ),
    cellularity_dense_subtype (denseBase_dense κ μ),
    cellularity_homeomorph (baseHomeomorph (hκ.trans hκμ))]
  exact congrFun (classicSixVec_sigmaZero_prod_cantor hκ hκμ hμ) 0

theorem density_eq {κ μ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hκμ : κ ≤ μ) (hμ : μ ≤ (2 : Cardinal.{0}) ^ κ) :
    density (PunctureSeq κ μ) = κ := by
  refine le_antisymm ?_ ?_
  · have hmk : #(PunctureSeq.mk '' denseBase κ μ) ≤ κ :=
      Cardinal.mk_image_le.trans (denseBase_mk_le hκ hμ)
    exact (density_le_of_dense (dense_mk_denseBase κ μ)).trans (max_le hκ hmk)
  · have hsurj : Surjective (toBase (κ := κ) (μ := μ)) := fun y ↦ ⟨⟨y⟩, rfl⟩
    have hd : density (Base κ μ) = κ := by
      rw [density_homeomorph (baseHomeomorph (hκ.trans hκμ))]
      exact congrFun (classicSixVec_sigmaZero_prod_cantor hκ hκμ hμ) 1
    exact hd.ge.trans (density_le_of_continuous_surjective (continuous_toBase κ μ) hsurj)

theorem lindelofDegree_eq {κ μ : Cardinal.{0}} :
    lindelofDegree (PunctureSeq κ μ) = (ℵ₀ : Cardinal.{0}) := by
  refine le_antisymm ?_ (aleph0_le_lindelofDegree _)
  rw [lindelofDegree_le_iff le_rfl]
  intro 𝒰 h𝒰open h𝒰cov
  have hcov_pt : ∀ x : Base κ μ, ∃ U ∈ 𝒰, ∃ V : Set (Base κ μ),
      IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V \ punctSet κ μ x, (⟨y⟩ : PunctureSeq κ μ) ∈ U := by
    intro x
    rcases mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (⟨x⟩ : PunctureSeq κ μ)) with ⟨U, hU𝒰, hxU⟩
    obtain ⟨V, hV, hxV, hsub⟩ := isOpen_iff.mp (h𝒰open U hU𝒰) ⟨x⟩ hxU
    exact ⟨U, hU𝒰, V, hV, hxV, fun y hy ↦ hsub ⟨y⟩ hy⟩
  choose U_pt hU_pt V_pt hV_open hV_mem hV_sub using hcov_pt
  -- `Base κ μ` is `σ`-compact because `SigmaZero κ` is `σ`-compact and `CantorCube μ × (ℕ → Bool)`
  -- is compact.
  obtain ⟨K, hKcomp, hKcov⟩ :=
    (inferInstance : SigmaCompactSpace (SigmaZero κ)).exists_compact_covering
  let C : ℕ → Set (Base κ μ) := fun n ↦ (K n ×ˢ (Set.univ : Set (CantorCube μ))) ×ˢ Set.univ
  have hCcomp : ∀ n, IsCompact (C n) := fun n ↦
    ((hKcomp n).prod isCompact_univ).prod isCompact_univ
  have hfin : ∀ n : ℕ, ∃ F : Finset (Base κ μ), C n ⊆ ⋃ x ∈ F, V_pt x := by
    intro n
    have hcovn : C n ⊆ ⋃ x : Base κ μ, V_pt x := fun x _ ↦ mem_iUnion.mpr ⟨x, hV_mem x⟩
    exact (hCcomp n).elim_finite_subcover V_pt hV_open hcovn
  choose F hF using hfin
  let M : Set (Base κ μ) := ⋃ n : ℕ, ⋃ x ∈ F n, punctSet κ μ x
  have hMcnt : M.Countable :=
    Set.countable_iUnion fun n ↦ (F n).countable_toSet.biUnion fun x _ ↦ punctSet_countable κ μ x
  let 𝒱₁ : Set (Set (PunctureSeq κ μ)) := ⋃ n : ℕ, (fun x ↦ U_pt x) '' (F n : Set (Base κ μ))
  let 𝒱₂ : Set (Set (PunctureSeq κ μ)) := (fun x ↦ U_pt x) '' M
  refine ⟨𝒱₁ ∪ 𝒱₂, ?_, ?_, ?_⟩
  · rintro W (hW | hW)
    · rcases mem_iUnion.mp hW with ⟨n, x, _, rfl⟩; exact hU_pt x
    · rcases hW with ⟨x, _, rfl⟩; exact hU_pt x
  · have hcnt1 : 𝒱₁.Countable :=
      Set.countable_iUnion fun n ↦ ((F n).countable_toSet).image _
    have hcnt2 : 𝒱₂.Countable := hMcnt.image _
    exact Cardinal.le_aleph0_iff_set_countable.mpr (hcnt1.union hcnt2)
  · ext ⟨y⟩
    simp only [mem_sUnion, mem_univ, iff_true]
    by_cases hyM : y ∈ M
    · exact ⟨U_pt y, Or.inr ⟨y, hyM, rfl⟩,
        hV_sub y y ⟨hV_mem y, by
          classical
          unfold punctSet
          split_ifs with h
          · have hy' : y = limPt κ μ y.1.2 := by
              rcases y with ⟨⟨s, a⟩, t⟩; dsimp only [limPt] at h ⊢; rw [h.1, h.2.2]
            rw [hy']; exact limPt_not_mem_seqSet κ μ y.1.2
          · exact notMem_empty y⟩⟩
    · have hyC : ∃ n, y ∈ C n := by
        rcases mem_iUnion.mp (hKcov.symm ▸ mem_univ y.1.1) with ⟨n, hn⟩
        exact ⟨n, ⟨⟨hn, trivial⟩, trivial⟩⟩
      rcases hyC with ⟨n, hyn⟩
      rcases mem_iUnion₂.mp (hF n hyn) with ⟨x, hxF, hyVx⟩
      have hynot : y ∉ punctSet κ μ x := fun hmem ↦
        hyM (mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨x, hxF, hmem⟩⟩)
      exact ⟨U_pt x, Or.inl (mem_iUnion.mpr ⟨n, ⟨x, hxF, rfl⟩⟩), hV_sub x y ⟨hyVx, hynot⟩⟩

theorem character_eq {κ μ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hκμ : κ ≤ μ) (hμ : μ ≤ (2 : Cardinal.{0}) ^ κ) :
    character (PunctureSeq κ μ) = μ := by
  have hμ0 : (ℵ₀ : Cardinal.{0}) ≤ μ := hκ.trans hκμ
  have hχBase : character (Base κ μ) = μ := by
    rw [character_homeomorph (baseHomeomorph hμ0)]
    exact congrFun (classicSixVec_sigmaZero_prod_cantor hκ hκμ hμ) 4
  refine le_antisymm ?_ ?_
  · rw [character_le_iff hμ0]
    rintro ⟨x⟩
    obtain ⟨ℬ, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter (X := Base κ μ) x
    have hℬle : #ℬ ≤ μ := hcard.symm ▸ (localCharacter_le_character x).trans hχBase.le
    let ℬ' : Set (Set (PunctureSeq κ μ)) :=
      (fun V ↦ PunctureSeq.mk '' (V \ punctSet κ μ x)) '' ℬ
    have hxnot : x ∉ punctSet κ μ x := by
      classical
      unfold punctSet
      split_ifs with h
      · have hx' : x = limPt κ μ x.1.2 := by
          rcases x with ⟨⟨s, a⟩, t⟩; dsimp only [limPt] at h ⊢; rw [h.1, h.2.2]
        rw [hx']; exact limPt_not_mem_seqSet κ μ x.1.2
      · exact notMem_empty x
    have hopen' : ∀ W ∈ ℬ', IsOpen W ∧ (⟨x⟩ : PunctureSeq κ μ) ∈ W := by
      rintro _ ⟨V, hV, rfl⟩
      exact ⟨isOpen_diff_punctSet x (hopen V hV).1, ⟨x, ⟨(hopen V hV).2, hxnot⟩, rfl⟩⟩
    have hbase' : ∀ W : Set (PunctureSeq κ μ), IsOpen W → (⟨x⟩ : PunctureSeq κ μ) ∈ W →
        ∃ B ∈ ℬ', B ⊆ W := by
      intro W hW hxW
      obtain ⟨U, hU, hxU, hUsub⟩ := isOpen_iff.mp hW ⟨x⟩ hxW
      obtain ⟨V, hVℬ, hVU⟩ := hbase U hU hxU
      refine ⟨PunctureSeq.mk '' (V \ punctSet κ μ x), ⟨V, hVℬ, rfl⟩, ?_⟩
      rintro _ ⟨y, ⟨hyV, hynot⟩, rfl⟩
      exact hUsub ⟨y⟩ ⟨hVU hyV, hynot⟩
    exact ⟨ℬ', hopen', hbase', Cardinal.mk_image_le.trans hℬle⟩
  · -- At `q = ((zeroSig κ, const false), const true)`, `punctSet q = ∅`, so `localCharacter`
    -- equals `localCharacter Base q ≥ localCharacter (CantorCube μ) (const false) = μ`.
    let q : Base κ μ := ((zeroSig κ, fun _ ↦ false), fun _ ↦ true)
    have hq_empty : punctSet κ μ q = ∅ := by
      classical
      have hne : (fun _ : ℕ ↦ true) ≠ zeroNat := fun h ↦ by
        have h0 := congrFun h 0; simp [zeroNat] at h0
      simp [punctSet, q, hne]
    obtain ⟨ℬ, hopen, hbase, hcard⟩ :=
      exists_nhds_basis_mk_eq_localCharacter (X := PunctureSeq κ μ) ⟨q⟩
    have hV : ∀ b : ℬ, ∃ V : Set (Base κ μ), IsOpen V ∧ q ∈ V ∧
        ∀ y ∈ V, (⟨y⟩ : PunctureSeq κ μ) ∈ b.val := by
      intro b
      obtain ⟨V, hVopen, hqV, hsub⟩ :=
        isOpen_iff.mp (hopen b.val b.property).1 ⟨q⟩ (hopen b.val b.property).2
      rw [hq_empty, sdiff_empty] at hsub
      exact ⟨V, hVopen, hqV, fun y hy ↦ hsub ⟨y⟩ hy⟩
    choose V hVopen hqV hVsub using hV
    let ℬ₂ : Set (Set (CantorCube μ)) := range fun b : ℬ ↦ (fun x : Base κ μ ↦ x.1.2) '' V b
    have hopen₂ : ∀ U ∈ ℬ₂, IsOpen U ∧ (fun _ : μ.out ↦ false) ∈ U := by
      rintro _ ⟨b, rfl⟩
      have hop : IsOpenMap (fun x : Base κ μ ↦ x.1.2) := isOpenMap_snd.comp isOpenMap_fst
      exact ⟨hop _ (hVopen b), ⟨q, hqV b, rfl⟩⟩
    have hbase₂ : ∀ U : Set (CantorCube μ), IsOpen U → (fun _ : μ.out ↦ false) ∈ U →
        ∃ W ∈ ℬ₂, W ⊆ U := by
      intro U hU h0U
      let W₀ : Set (PunctureSeq κ μ) := (fun p : PunctureSeq κ μ ↦ p.toBase.1.2) ⁻¹' U
      have hW₀open : IsOpen W₀ :=
        hU.preimage ((continuous_snd.comp continuous_fst).comp (continuous_toBase κ μ))
      obtain ⟨b, hbℬ, hbW₀⟩ := hbase W₀ hW₀open h0U
      refine ⟨(fun x : Base κ μ ↦ x.1.2) '' V ⟨b, hbℬ⟩, ⟨⟨b, hbℬ⟩, rfl⟩, ?_⟩
      rintro _ ⟨y, hyV, rfl⟩
      exact hbW₀ (hVsub ⟨b, hbℬ⟩ y hyV)
    calc
      μ = localCharacter (CantorCube μ) (fun _ ↦ false) := (CantorCube.localCharacter_eq hμ0 _).symm
      _ ≤ #ℬ₂ := localCharacter_le_of_basis hopen₂ hbase₂
      _ ≤ #ℬ := Cardinal.mk_range_le
      _ = localCharacter (PunctureSeq κ μ) ⟨q⟩ := hcard
      _ ≤ character (PunctureSeq κ μ) := localCharacter_le_character _

theorem weight_eq {κ μ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hκμ : κ ≤ μ) (hμ : μ ≤ (2 : Cardinal.{0}) ^ κ) :
    weight (PunctureSeq κ μ) = (2 : Cardinal.{0}) ^ μ := by
  have hμ0 : (ℵ₀ : Cardinal.{0}) ≤ μ := hκ.trans hκμ
  refine le_antisymm ?_ ?_
  · calc
      weight (PunctureSeq κ μ) ≤ max (card (PunctureSeq κ μ)) (character (PunctureSeq κ μ)) :=
        weight_le_max_card_character _
      _ = (2 : Cardinal.{0}) ^ μ := by
        rw [card_eq hκ hκμ, character_eq hκ hκμ hμ, max_eq_left (Cardinal.cantor μ).le]
  · obtain ⟨ℬ, hℬ, hℬcard⟩ := exists_basis_mk_le_weight (PunctureSeq κ μ)
    obtain ⟨ℬ₀, hℬ₀, hℬ₀card⟩ := exists_basis_mk_le_weight (Base κ μ)
    have hwBase : weight (Base κ μ) = μ := by
      rw [weight_homeomorph (baseHomeomorph hμ0)]
      exact congrFun (classicSixVec_sigmaZero_prod_cantor hκ hκμ hμ) 2
    have hℬ₀le : #ℬ₀ ≤ μ := hℬ₀card.trans hwBase.le
    have hpick : ∀ a : goodIdx κ μ, ∃ (B : ℬ) (V : ℬ₀),
        (⟨limPt κ μ a.val⟩ : PunctureSeq κ μ) ∈ B.val ∧
        B.val ⊆ (PunctureSeq.mk '' seqSet κ μ a.val)ᶜ ∧
        limPt κ μ a.val ∈ V.val ∧
        ∀ y ∈ V.val \ seqSet κ μ a.val, (⟨y⟩ : PunctureSeq κ μ) ∈ B.val := by
      intro a
      have hopenU := isOpen_compl_seqSet a.property
      have hmemU : (⟨limPt κ μ a.val⟩ : PunctureSeq κ μ) ∈
          (PunctureSeq.mk '' seqSet κ μ a.val)ᶜ := by
        rintro ⟨z, hz, hEq⟩
        have hzl : z = limPt κ μ a.val := congrArg toBase hEq
        exact limPt_not_mem_seqSet κ μ a.val (hzl ▸ hz)
      obtain ⟨B, hBℬ, hmemB, hBsub⟩ := hℬ.exists_subset_of_mem_open hmemU hopenU
      obtain ⟨U, hU, hmemU', hUsub⟩ := isOpen_iff.mp (hℬ.isOpen hBℬ) ⟨limPt κ μ a.val⟩ hmemB
      obtain ⟨V, hVℬ₀, hmemV, hVsub⟩ := hℬ₀.exists_subset_of_mem_open hmemU' hU
      have hpunct : punctSet κ μ (limPt κ μ a.val) = seqSet κ μ a.val := by
        classical
        simp [punctSet, limPt, a.property]
      refine ⟨⟨B, hBℬ⟩, ⟨V, hVℬ₀⟩, hmemB, hBsub, hmemV, fun y hy ↦ ?_⟩
      exact hUsub ⟨y⟩ ⟨hVsub hy.1, hpunct.symm ▸ hy.2⟩
    choose B_of V_of hB_mem hB_sub hV_mem hV_sub using hpick
    have hinj : Injective (fun a : goodIdx κ μ ↦ (B_of a, V_of a)) := by
      intro a b hEq
      have hBeq : B_of a = B_of b := congrArg Prod.fst hEq
      have hVeq : V_of a = V_of b := congrArg Prod.snd hEq
      by_contra hne
      have hne' : a.val ≠ b.val := fun h ↦ hne (Subtype.ext h)
      have hmemVb : limPt κ μ b.val ∈ (V_of a).val := hVeq ▸ hV_mem b
      have hopenV : IsOpen (V_of a).val := hℬ₀.isOpen (V_of a).property
      let f : (ℕ → Bool) → Base κ μ := fun t ↦ ((zeroSig κ, b.val), t)
      have hf : Continuous f := continuous_const.prodMk continuous_id
      have hpre : IsOpen (f ⁻¹' (V_of a).val) := hopenV.preimage hf
      have h0 : zeroNat ∈ f ⁻¹' (V_of a).val := hmemVb
      have hev := tendsto_unitNat.eventually (hpre.mem_nhds h0)
      obtain ⟨n, hn⟩ := hev.exists
      have hnot_a : ((zeroSig κ, b.val), unitNat n) ∉ seqSet κ μ a.val := by
        rintro ⟨m, hm⟩
        exact hne' (congrArg (fun p : Base κ μ ↦ p.1.2) hm)
      have hinB : (⟨((zeroSig κ, b.val), unitNat n)⟩ : PunctureSeq κ μ) ∈ (B_of b).val :=
        hBeq ▸ hV_sub a _ ⟨hn, hnot_a⟩
      exact hB_sub b hinB ⟨((zeroSig κ, b.val), unitNat n), ⟨n, rfl⟩, rfl⟩
    have hle : (2 : Cardinal.{0}) ^ μ ≤ #ℬ * μ := by
      calc
        (2 : Cardinal.{0}) ^ μ = #(goodIdx κ μ) := (goodIdx_mk_eq hκ hκμ hμ).symm
        _ ≤ #(ℬ × ℬ₀) := Cardinal.mk_le_of_injective hinj
        _ = #ℬ * #ℬ₀ := by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ #ℬ * μ := mul_le_mul' le_rfl hℬ₀le
    have hw_le : (2 : Cardinal.{0}) ^ μ ≤ weight (PunctureSeq κ μ) * μ :=
      hle.trans (mul_le_mul' hℬcard le_rfl)
    by_contra hlt
    have hwlt : weight (PunctureSeq κ μ) < (2 : Cardinal.{0}) ^ μ := not_le.mp hlt
    have hmax : max (weight (PunctureSeq κ μ)) μ < (2 : Cardinal.{0}) ^ μ :=
      max_lt hwlt (Cardinal.cantor μ)
    have hmul : weight (PunctureSeq κ μ) * μ = max (weight (PunctureSeq κ μ)) μ :=
      Cardinal.mul_eq_max (aleph0_le_weight _) hμ0
    exact not_lt.mpr hw_le (hmul ▸ hmax)

end PunctureSeq

/-- `PunctureSeq κ μ` for `ℵ₀ ≤ κ ≤ μ ≤ 2 ^ κ` has exact Classic Six vector
`![ℵ₀, κ, 2 ^ μ, ℵ₀, μ, 2 ^ μ]` in pure ZFC. -/
theorem classicSixVec_punctureSeq {κ μ : Cardinal.{0}}
    (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hκμ : κ ≤ μ) (hμ : μ ≤ (2 : Cardinal.{0}) ^ κ) :
    classicSixVec (PunctureSeq κ μ) =
      ![(ℵ₀ : Cardinal.{0}), κ, (2 : Cardinal.{0}) ^ μ, (ℵ₀ : Cardinal.{0}),
        μ, (2 : Cardinal.{0}) ^ μ] := by
  ext i; fin_cases i <;>
    simp [classicSixVec, PunctureSeq.cellularity_eq hκ hκμ hμ, PunctureSeq.density_eq hκ hκμ hμ,
      PunctureSeq.weight_eq hκ hκμ hμ, PunctureSeq.lindelofDegree_eq,
      PunctureSeq.character_eq hκ hκμ hμ, PunctureSeq.card_eq hκ hκμ]

/-! ### Part 2: Independent-Tail Apex Operator (`IndepTailApex Y w`) -/

/-- A full-cardinality discrete family inside `Y` witnessed by separating open sets. -/
structure DiscreteWitness (Y : Type) [TopologicalSpace Y] : Type 1 where
  /-- Index type of the discrete family. -/
  idx : Type
  /-- The discrete points in `Y`. -/
  pt : idx → Y
  /-- Separating open sets in `Y`. -/
  openSet : idx → Set Y
  /-- Each `openSet i` is open in `Y`. -/
  isOpen_openSet : ∀ i, IsOpen (openSet i)
  /-- Separation property `pt i ∈ openSet j ↔ i = j`. -/
  mem_openSet_iff : ∀ i j, pt i ∈ openSet j ↔ i = j
  /-- Full cardinality `#idx = #Y`. -/
  mk_idx_eq : #idx = #Y
  /-- The base space `Y` is infinite. -/
  infinite : Infinite Y

/-- The independent-tail apex operator `IndepTailApex Y w` on `Option (ℕ × Y)`:
each slice `{n} × Y` is open with the topology of `Y`, and basic neighbourhoods of `none`
intersect tails `[N, ∞)` along finite intersections of open unions built from an independent
family on `w.idx`. Preserves `T₂`, `c`, `d`, `L`, `card`, while raising `χ = w = 2 ^ card Y`. -/
structure IndepTailApex (Y : Type) [TopologicalSpace Y] (w : DiscreteWitness Y) : Type where
  /-- Underlying point in `Option (ℕ × Y)`. -/
  toOption : Option (ℕ × Y)

namespace IndepTailApex

variable {Y : Type} [TopologicalSpace Y] {w : DiscreteWitness Y}

/-- The apex point `none`. -/
def apex : IndepTailApex Y w := ⟨none⟩

/-- Embedding of `(n, y) ∈ ℕ × Y`. -/
def ofPair (p : ℕ × Y) : IndepTailApex Y w := ⟨some p⟩

theorem ofPair_injective : Injective (ofPair (w := w)) := fun _ _ h ↦
  Option.some_injective _ (congrArg toOption h)

theorem apex_ne_ofPair (p : ℕ × Y) : (apex (w := w)) ≠ ofPair p := fun h ↦ by
  have := congrArg toOption h; cases this

/-- Chosen bijection `IndepCarrier w.idx ≃ w.idx`. -/
noncomputable def indepEquiv (w : DiscreteWitness Y) :
    IndepCarrier w.idx ≃ w.idx := by
  have := w.infinite
  have hinf : Infinite w.idx := by
    rw [← Cardinal.aleph0_le_mk_iff, w.mk_idx_eq]
    exact Cardinal.aleph0_le_mk Y
  exact (Cardinal.eq.mp (mk_indepCarrier (α := w.idx))).some

/-- Open set in `Y` corresponding to `indepSet S` on `w.idx`. -/
noncomputable def openIndep (w : DiscreteWitness Y) (S : Set w.idx) : Set Y :=
  ⋃ p ∈ indepSet S, w.openSet (indepEquiv w p)

theorem isOpen_openIndep (w : DiscreteWitness Y) (S : Set w.idx) :
    IsOpen (openIndep w S) :=
  isOpen_biUnion fun p _ ↦ w.isOpen_openSet (indepEquiv w p)

theorem pt_mem_openIndep_iff (w : DiscreteWitness Y) (p : IndepCarrier w.idx)
    (S : Set w.idx) :
    w.pt (indepEquiv w p) ∈ openIndep w S ↔ p ∈ indepSet S := by
  simp only [openIndep, mem_iUnion]
  constructor
  · rintro ⟨q, hqS, hmem⟩
    have hEq : indepEquiv w p = indepEquiv w q := (w.mem_openSet_iff _ _).mp hmem
    exact (indepEquiv w).injective hEq ▸ hqS
  · intro hpS
    exact ⟨p, hpS, (w.mem_openSet_iff _ _).mpr rfl⟩

noncomputable instance instTopologicalSpace :
    TopologicalSpace (IndepTailApex Y w) where
  IsOpen U :=
    (∀ n : ℕ, IsOpen {y : Y | ofPair (n, y) ∈ U}) ∧
    (apex ∈ U → ∃ (N : ℕ) (P : Finset (Set w.idx)),
      ∀ n, N ≤ n → ∀ y ∈ ⋂ S ∈ P, openIndep w S, ofPair (n, y) ∈ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ ⟨0, ∅, fun _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨fun n ↦ (h₁.1 n).inter (h₂.1 n), fun hapex ↦ ?_⟩
    obtain ⟨N₁, P₁, hP₁⟩ := h₁.2 hapex.1
    obtain ⟨N₂, P₂, hP₂⟩ := h₂.2 hapex.2
    classical
    refine ⟨max N₁ N₂, P₁ ∪ P₂, fun n hn y hy ↦ ⟨?_, ?_⟩⟩
    · refine hP₁ n ((le_max_left _ _).trans hn) y ?_
      exact mem_iInter₂.mpr fun S hS ↦ mem_iInter₂.mp hy S (Finset.mem_union_left _ hS)
    · refine hP₂ n ((le_max_right _ _).trans hn) y ?_
      exact mem_iInter₂.mpr fun S hS ↦ mem_iInter₂.mp hy S (Finset.mem_union_right _ hS)
  isOpen_sUnion 𝒮 h𝒮 := by
    refine ⟨fun n ↦ ?_, fun hapex ↦ ?_⟩
    · have hEq : {y : Y | ofPair (n, y) ∈ ⋃₀ 𝒮} = ⋃ U ∈ 𝒮, {y : Y | ofPair (n, y) ∈ U} := by
        ext y; simp
      rw [hEq]; exact isOpen_biUnion fun U hU ↦ (h𝒮 U hU).1 n
    · rcases mem_sUnion.mp hapex with ⟨U, hU𝒮, hUapex⟩
      obtain ⟨N, P, hNP⟩ := (h𝒮 U hU𝒮).2 hUapex
      exact ⟨N, P, fun n hn y hy ↦ mem_sUnion.mpr ⟨U, hU𝒮, hNP n hn y hy⟩⟩

theorem isOpen_iff {U : Set (IndepTailApex Y w)} :
    IsOpen U ↔
      (∀ n : ℕ, IsOpen {y : Y | ofPair (n, y) ∈ U}) ∧
      (apex ∈ U → ∃ (N : ℕ) (P : Finset (Set w.idx)),
        ∀ n, N ≤ n → ∀ y ∈ ⋂ S ∈ P, openIndep w S, ofPair (n, y) ∈ U) := Iff.rfl

theorem isOpen_slice (n : ℕ) {V : Set Y} (hV : IsOpen V) :
    IsOpen ((fun y : Y ↦ ofPair (w := w) (n, y)) '' V) := by
  rw [isOpen_iff]
  refine ⟨fun m ↦ ?_, fun h ↦ by
    rcases h with ⟨y, _, hy⟩; exact absurd hy (apex_ne_ofPair _).symm⟩
  by_cases hmn : m = n
  · subst hmn
    have hEq : {y : Y | ofPair (w := w) (m, y) ∈ (fun z ↦ ofPair (m, z)) '' V} = V := by
      ext y; simp only [mem_ofPred_eq, mem_image]
      exact ⟨fun ⟨z, hzV, hEq⟩ ↦ by
          have hzy : z = y := congrArg Prod.snd (ofPair_injective hEq)
          exact hzy ▸ hzV,
        fun hyV ↦ ⟨y, hyV, rfl⟩⟩
    rw [hEq]; exact hV
  · have hEq : {y : Y | ofPair (w := w) (m, y) ∈ (fun z ↦ ofPair (n, z)) '' V} = ∅ := by
      ext y; simp only [mem_ofPred_eq, mem_image, mem_empty_iff_false, iff_false, not_exists,
        not_and]
      intro z _ hEq; exact hmn (congrArg Prod.fst (ofPair_injective hEq)).symm
    rw [hEq]; exact isOpen_empty

theorem isOpen_tail (N : ℕ) (S : Set w.idx) :
    IsOpen (insert (apex (w := w)) {q | ∃ n ≥ N, ∃ y ∈ openIndep w S, q = ofPair (n, y)}) := by
  rw [isOpen_iff]
  refine ⟨fun m ↦ ?_, fun _ ↦ ⟨N, {S}, fun n hn y hy ↦ ?_⟩⟩
  · by_cases hm : N ≤ m
    · have hEq : {y : Y | ofPair (w := w) (m, y) ∈
          insert apex {q | ∃ n ≥ N, ∃ z ∈ openIndep w S, q = ofPair (n, z)}} =
          openIndep w S := by
        ext y; simp only [mem_ofPred_eq, mem_insert_iff]
        constructor
        · rintro (h | ⟨n, _, z, hz, hEq⟩)
          · exact absurd h.symm (apex_ne_ofPair _)
          · have hzy : z = y := (congrArg Prod.snd (ofPair_injective hEq)).symm
            exact hzy ▸ hz
        · intro hy; exact Or.inr ⟨m, hm, y, hy, rfl⟩
      rw [hEq]; exact isOpen_openIndep w S
    · have hEq : {y : Y | ofPair (w := w) (m, y) ∈
          insert apex {q | ∃ n ≥ N, ∃ z ∈ openIndep w S, q = ofPair (n, z)}} = ∅ := by
        ext y; simp only [mem_ofPred_eq, mem_insert_iff, mem_empty_iff_false, iff_false, not_or]
        refine ⟨(apex_ne_ofPair _).symm, ?_⟩
        rintro ⟨n, hn, z, _, hEq⟩
        have hnm : n = m := (congrArg Prod.fst (ofPair_injective hEq)).symm
        exact hm (hnm ▸ hn)
      rw [hEq]; exact isOpen_empty
  · exact Or.inr ⟨n, hn, y, mem_iInter₂.mp hy S (Finset.mem_singleton_self S), rfl⟩

theorem isOpen_tail_univ (N : ℕ) :
    IsOpen (insert (apex (w := w)) {q | ∃ n ≥ N, ∃ y : Y, q = ofPair (n, y)}) := by
  rw [isOpen_iff]
  refine ⟨fun m ↦ ?_, fun _ ↦ ⟨N, ∅, fun n hn y _ ↦ Or.inr ⟨n, hn, y, rfl⟩⟩⟩
  by_cases hm : N ≤ m
  · have hEq : {y : Y | ofPair (w := w) (m, y) ∈
        insert apex {q | ∃ n ≥ N, ∃ z : Y, q = ofPair (n, z)}} = Set.univ := by
      ext y; simp only [mem_ofPred_eq, mem_insert_iff, mem_univ, iff_true]
      exact Or.inr ⟨m, hm, y, rfl⟩
    rw [hEq]; exact isOpen_univ
  · have hEq : {y : Y | ofPair (w := w) (m, y) ∈
        insert apex {q | ∃ n ≥ N, ∃ z : Y, q = ofPair (n, z)}} = ∅ := by
      ext y; simp only [mem_ofPred_eq, mem_insert_iff, mem_empty_iff_false, iff_false, not_or]
      refine ⟨(apex_ne_ofPair _).symm, ?_⟩
      rintro ⟨n, hn, z, hEq⟩
      have hnm : n = m := (congrArg Prod.fst (ofPair_injective hEq)).symm
      exact hm (hnm ▸ hn)
    rw [hEq]; exact isOpen_empty

instance instT2Space [T2Space Y] : T2Space (IndepTailApex Y w) where
  t2 := by
    rintro ⟨_ | ⟨n₁, y₁⟩⟩ ⟨_ | ⟨n₂, y₂⟩⟩ hne
    · exact absurd rfl hne
    · refine ⟨insert apex {q | ∃ n ≥ n₂ + 1, ∃ y : Y, q = ofPair (n, y)},
        (fun y ↦ ofPair (n₂, y)) '' Set.univ, isOpen_tail_univ (n₂ + 1),
        isOpen_slice n₂ isOpen_univ, mem_insert _ _, ⟨y₂, trivial, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro _ (rfl | ⟨n, hn, y, rfl⟩) ⟨z, _, hEq⟩
      · exact apex_ne_ofPair _ hEq.symm
      · have hnm : n₂ = n := congrArg Prod.fst (ofPair_injective hEq)
        omega
    · refine ⟨(fun y ↦ ofPair (n₁, y)) '' Set.univ,
        insert apex {q | ∃ n ≥ n₁ + 1, ∃ y : Y, q = ofPair (n, y)},
        isOpen_slice n₁ isOpen_univ, isOpen_tail_univ (n₁ + 1),
        ⟨y₁, trivial, rfl⟩, mem_insert _ _, ?_⟩
      rw [Set.disjoint_left]
      rintro _ ⟨z, _, rfl⟩ (h | ⟨n, hn, y, hEq⟩)
      · exact apex_ne_ofPair _ h.symm
      · have hnm : n₁ = n := congrArg Prod.fst (ofPair_injective hEq)
        omega
    · by_cases hnm : n₁ = n₂
      · subst hnm
        have hy : y₁ ≠ y₂ := fun h ↦ hne (by subst h; rfl)
        obtain ⟨U₁, U₂, hU₁, hU₂, hy₁, hy₂, hdisj⟩ := t2_separation hy
        refine ⟨(fun y ↦ ofPair (n₁, y)) '' U₁, (fun y ↦ ofPair (n₁, y)) '' U₂,
          isOpen_slice n₁ hU₁, isOpen_slice n₁ hU₂, ⟨y₁, hy₁, rfl⟩, ⟨y₂, hy₂, rfl⟩, ?_⟩
        rw [Set.disjoint_left]
        rintro _ ⟨z₁, hz₁, rfl⟩ ⟨z₂, hz₂, hEq⟩
        have hz : z₂ = z₁ := congrArg Prod.snd (ofPair_injective hEq)
        exact Set.disjoint_left.mp hdisj hz₁ (hz ▸ hz₂)
      · refine ⟨(fun y ↦ ofPair (n₁, y)) '' Set.univ, (fun y ↦ ofPair (n₂, y)) '' Set.univ,
          isOpen_slice n₁ isOpen_univ, isOpen_slice n₂ isOpen_univ,
          ⟨y₁, trivial, rfl⟩, ⟨y₂, trivial, rfl⟩, ?_⟩
        rw [Set.disjoint_left]
        rintro _ ⟨z₁, _, rfl⟩ ⟨z₂, _, hEq⟩
        exact hnm (congrArg Prod.fst (ofPair_injective hEq)).symm

instance infinite : Infinite (IndepTailApex Y w) := by
  have := w.infinite
  exact Infinite.of_injective (fun y : Y ↦ ofPair (w := w) (0, y)) fun _ _ h ↦
    congrArg Prod.snd (ofPair_injective h)

theorem card_eq : card (IndepTailApex Y w) = card Y := by
  have := w.infinite
  rw [card_eq_mk, card_eq_mk]
  have e : IndepTailApex Y w ≃ Option (ℕ × Y) :=
    ⟨toOption, IndepTailApex.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_prod, Cardinal.lift_id,
    Cardinal.lift_id, Cardinal.mk_nat, Cardinal.mul_eq_max le_rfl (Cardinal.aleph0_le_mk Y),
    max_eq_right (Cardinal.aleph0_le_mk Y),
    Cardinal.add_eq_max (Cardinal.aleph0_le_mk Y),
    max_eq_left (one_le_aleph0.trans (Cardinal.aleph0_le_mk Y))]

/-- Homeomorphism `ℕ × Y ≃ₜ range ofPair` (where `ℕ` is discrete). -/
noncomputable def bodyHomeomorph :
    (ℕ × Y) ≃ₜ range (ofPair (w := w)) where
  toFun p := ⟨ofPair p, ⟨p, rfl⟩⟩
  invFun q := q.property.choose
  left_inv p :=
    ofPair_injective (⟨ofPair p, ⟨p, rfl⟩⟩ : range (ofPair (w := w))).property.choose_spec
  right_inv q := Subtype.ext q.property.choose_spec
  continuous_toFun := by
    rw [continuous_induced_rng, continuous_def]
    intro U hU
    have hEq : ofPair (w := w) ⁻¹' U =
        ⋃ n : ℕ, ({n} : Set ℕ) ×ˢ {y : Y | ofPair (n, y) ∈ U} := by
      ext ⟨n, y⟩; simp
    change IsOpen (ofPair (w := w) ⁻¹' U)
    rw [hEq]
    exact isOpen_iUnion fun n ↦ (isOpen_discrete {n}).prod ((isOpen_iff.mp hU).1 n)
  continuous_invFun := by
    rw [continuous_def]
    intro V hV
    rw [isOpen_induced_iff]
    refine ⟨ofPair '' V, ?_, ?_⟩
    · rw [isOpen_iff]
      refine ⟨fun n ↦ ?_, fun h ↦ by
        rcases h with ⟨p, _, hp⟩; exact absurd hp (apex_ne_ofPair _).symm⟩
      have hEq : {y : Y | ofPair (w := w) (n, y) ∈ ofPair '' V} = (fun y ↦ (n, y)) ⁻¹' V := by
        ext y; simp only [mem_ofPred_eq, mem_image, mem_preimage]
        exact ⟨fun ⟨p, hpV, hEq⟩ ↦ ofPair_injective hEq ▸ hpV, fun hyV ↦ ⟨(n, y), hyV, rfl⟩⟩
      rw [hEq]
      exact hV.preimage (continuous_const.prodMk continuous_id)
    · ext ⟨x, hx⟩
      simp only [mem_preimage, mem_image]
      constructor
      · rintro ⟨p, hpV, hEq⟩
        have hp : hx.choose = p := ofPair_injective (hx.choose_spec.trans hEq.symm)
        exact hp.symm ▸ hpV
      · intro hchoose
        exact ⟨hx.choose, hchoose, hx.choose_spec⟩

theorem dense_range_ofPair : Dense (range (ofPair (w := w))) := by
  have := w.infinite
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hxU⟩
  rcases x with ⟨_ | p⟩
  · obtain ⟨N, P, hNP⟩ := (isOpen_iff.mp hU).2 hxU
    have hinf := indepSet_bool_comb_infinite P ∅ (Finset.disjoint_empty_right P)
    obtain ⟨p, hpP, _⟩ := hinf.nonempty
    have hmem : w.pt (indepEquiv w p) ∈ ⋂ S ∈ P, openIndep w S :=
      mem_iInter₂.mpr fun S hS ↦ (pt_mem_openIndep_iff w p S).mpr (mem_iInter₂.mp hpP S hS)
    exact ⟨ofPair (N, w.pt (indepEquiv w p)), hNP N le_rfl _ hmem,
      ⟨(N, w.pt (indepEquiv w p)), rfl⟩⟩
  · exact ⟨ofPair p, hxU, ⟨p, rfl⟩⟩

theorem cellularity_eq : cellularity (IndepTailApex Y w) = cellularity Y := by
  have := w.infinite
  rw [← cellularity_dense_subtype (dense_range_ofPair (w := w)),
    ← cellularity_homeomorph (bodyHomeomorph (w := w)),
    cellularity_prod_discrete_left ℕ Y, card_eq_aleph0_iff.mpr inferInstance,
    max_eq_right (aleph0_le_cellularity Y)]

theorem density_eq : density (IndepTailApex Y w) = density Y := by
  have := w.infinite
  refine le_antisymm ?_ ?_
  · obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_le_density Y
    have hdense_prod : Dense ((Set.univ : Set ℕ) ×ˢ D) := dense_univ.prod hD
    have hdense_sub : Dense (ofPair (w := w) '' ((Set.univ : Set ℕ) ×ˢ D)) := by
      rw [dense_iff_inter_open]
      intro U hU hUne
      obtain ⟨q, hqU, ⟨p, rfl⟩⟩ := dense_iff_inter_open.mp (dense_range_ofPair (w := w)) U hU hUne
      have hopen_pre : IsOpen (ofPair (w := w) ⁻¹' U) := by
        have hEq : ofPair (w := w) ⁻¹' U =
            ⋃ n : ℕ, ({n} : Set ℕ) ×ˢ {y : Y | ofPair (n, y) ∈ U} := by
          ext ⟨n, y⟩; simp
        rw [hEq]
        exact isOpen_iUnion fun n ↦ (isOpen_discrete {n}).prod ((isOpen_iff.mp hU).1 n)
      obtain ⟨r, hrU, hrD⟩ := dense_iff_inter_open.mp hdense_prod _ hopen_pre ⟨p, hqU⟩
      exact ⟨ofPair r, hrU, ⟨r, hrD, rfl⟩⟩
    have hmk : #(ofPair (w := w) '' ((Set.univ : Set ℕ) ×ˢ D)) ≤ density Y := by
      calc
        #(ofPair (w := w) '' ((Set.univ : Set ℕ) ×ˢ D))
            ≤ #((Set.univ : Set ℕ) ×ˢ D) := Cardinal.mk_image_le
        _ = #ℕ * #D := by rw [Cardinal.mk_setProd, Cardinal.mk_univ]
        _ ≤ (ℵ₀ : Cardinal.{0}) * density Y := by
          rw [Cardinal.mk_nat]; exact mul_le_mul' le_rfl hDcard
        _ = density Y := (Cardinal.mul_eq_max le_rfl (aleph0_le_density Y)).trans
            (max_eq_right (aleph0_le_density Y))
    exact (density_le_of_dense hdense_sub).trans (max_le (aleph0_le_density Y) hmk)
  · obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_le_density (IndepTailApex Y w)
    let T : Set Y := {y : Y | ofPair (w := w) (0, y) ∈ D}
    have hTdense : Dense T := by
      rw [dense_iff_inter_open]
      intro V hV ⟨y, hyV⟩
      obtain ⟨q, hqV, hqD⟩ :=
        dense_iff_inter_open.mp hD _ (isOpen_slice (w := w) 0 hV) ⟨ofPair (0, y), ⟨y, hyV, rfl⟩⟩
      rcases hqV with ⟨z, hzV, rfl⟩
      exact ⟨z, hzV, hqD⟩
    have hTmk : #T ≤ #D := Cardinal.mk_le_of_injective
      (f := fun z : T ↦ (⟨ofPair (w := w) (0, z.val), z.property⟩ : D))
      fun _ _ h ↦ Subtype.ext (congrArg Prod.snd (ofPair_injective (congrArg Subtype.val h)))
    exact (density_le_of_dense hTdense).trans
      (max_le (aleph0_le_density (IndepTailApex Y w)) (hTmk.trans hDcard))

theorem lindelofDegree_eq :
    lindelofDegree (IndepTailApex Y w) = lindelofDegree Y := by
  have := w.infinite
  refine le_antisymm ?_ ?_
  · rw [lindelofDegree_le_iff (aleph0_le_lindelofDegree Y)]
    intro 𝒰 h𝒰open h𝒰cov
    rcases mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (apex (w := w))) with ⟨U₀, hU₀𝒰, hU₀apex⟩
    have hLprod : lindelofDegree (ℕ × Y) = lindelofDegree Y := by
      rw [lindelofDegree_prod_discrete_left ℕ Y, card_eq_aleph0_iff.mpr inferInstance,
        max_eq_right (aleph0_le_lindelofDegree Y)]
    let 𝒰' : Set (Set (ℕ × Y)) := (fun U ↦ ofPair (w := w) ⁻¹' U) '' 𝒰
    have h𝒰'open : ∀ V ∈ 𝒰', IsOpen V := by
      rintro _ ⟨U, hU𝒰, rfl⟩
      have hEq : ofPair (w := w) ⁻¹' U =
          ⋃ n : ℕ, ({n} : Set ℕ) ×ˢ {y : Y | ofPair (n, y) ∈ U} := by
        ext ⟨n, y⟩; simp
      dsimp only
      rw [hEq]
      exact isOpen_iUnion fun n ↦ (isOpen_discrete {n}).prod ((isOpen_iff.mp (h𝒰open U hU𝒰)).1 n)
    have h𝒰'cov : ⋃₀ 𝒰' = Set.univ := by
      ext p; simp only [mem_sUnion, mem_univ, iff_true]
      rcases mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (ofPair (w := w) p)) with ⟨U, hU𝒰, hpU⟩
      exact ⟨ofPair ⁻¹' U, ⟨U, hU𝒰, rfl⟩, hpU⟩
    obtain ⟨𝒱', h𝒱'sub, h𝒱'card, h𝒱'cov⟩ :=
      exists_subcover_mk_le_lindelofDegree h𝒰'open h𝒰'cov
    choose pre hpre𝒰 hpreEq using fun v : 𝒱' ↦ h𝒱'sub v.property
    refine ⟨insert U₀ (range pre), ?_, ?_, ?_⟩
    · rintro U (rfl | ⟨v, rfl⟩)
      · exact hU₀𝒰
      · exact hpre𝒰 v
    · calc
        #(insert U₀ (range pre) : Set _) ≤ #(range pre) + 1 := Cardinal.mk_insert_le
        _ ≤ #𝒱' + 1 := add_le_add Cardinal.mk_range_le le_rfl
        _ ≤ lindelofDegree Y + 1 := add_le_add (h𝒱'card.trans hLprod.le) le_rfl
        _ = lindelofDegree Y := by
          rw [Cardinal.add_eq_max (aleph0_le_lindelofDegree Y),
            max_eq_left (one_le_aleph0.trans (aleph0_le_lindelofDegree Y))]
    · ext x; simp only [mem_sUnion, mem_univ, iff_true]
      rcases x with ⟨_ | p⟩
      · exact ⟨U₀, mem_insert _ _, hU₀apex⟩
      · rcases mem_sUnion.mp (h𝒱'cov.symm ▸ mem_univ p) with ⟨V, hV𝒱', hpV⟩
        refine ⟨pre ⟨V, hV𝒱'⟩, Or.inr ⟨⟨V, hV𝒱'⟩, rfl⟩, ?_⟩
        have hEq : ofPair (w := w) ⁻¹' pre ⟨V, hV𝒱'⟩ = V := hpreEq ⟨V, hV𝒱'⟩
        rw [← hEq] at hpV
        exact hpV
  · -- Lower bound: slice `{0} × Y` is clopen, hence `L(Y) ≤ L(IndepTailApex Y w)`.
    rw [lindelofDegree_le_iff (aleph0_le_lindelofDegree (IndepTailApex Y w))]
    intro 𝒰 h𝒰open h𝒰cov
    let tail1 : Set (IndepTailApex Y w) := insert apex {q | ∃ n ≥ 1, ∃ y : Y, q = ofPair (n, y)}
    let 𝒲 : Set (Set (IndepTailApex Y w)) :=
      insert tail1 ((fun U ↦ (fun y : Y ↦ ofPair (w := w) (0, y)) '' U) '' 𝒰)
    have h𝒲open : ∀ W ∈ 𝒲, IsOpen W := by
      rintro W (rfl | ⟨U, hU𝒰, rfl⟩)
      · exact isOpen_tail_univ 1
      · exact isOpen_slice 0 (h𝒰open U hU𝒰)
    have h𝒲cov : ⋃₀ 𝒲 = Set.univ := by
      ext x; simp only [mem_sUnion, mem_univ, iff_true]
      rcases x with ⟨_ | ⟨n, y⟩⟩
      · exact ⟨tail1, mem_insert _ _, mem_insert _ _⟩
      · cases n with
        | zero =>
          rcases mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ y) with ⟨U, hU𝒰, hyU⟩
          exact ⟨(fun z ↦ ofPair (0, z)) '' U, Or.inr ⟨U, hU𝒰, rfl⟩, ⟨y, hyU, rfl⟩⟩
        | succ m =>
          exact ⟨tail1, mem_insert _ _, Or.inr ⟨m + 1, Nat.succ_le_succ (Nat.zero_le m), y, rfl⟩⟩
    obtain ⟨𝒱, h𝒱sub, h𝒱card, h𝒱cov⟩ := exists_subcover_mk_le_lindelofDegree h𝒲open h𝒲cov
    let 𝒱' : Set (Set Y) := {U ∈ 𝒰 | (fun y : Y ↦ ofPair (w := w) (0, y)) '' U ∈ 𝒱}
    refine ⟨𝒱', fun _ h ↦ h.1, ?_, ?_⟩
    · have hinj : Injective (fun U : 𝒱' ↦
          (⟨(fun y : Y ↦ ofPair (w := w) (0, y)) '' U.val, U.property.2⟩ : 𝒱)) := by
        intro U₁ U₂ h
        have hEq : (fun y : Y ↦ ofPair (w := w) (0, y)) '' U₁.val =
            (fun y : Y ↦ ofPair (w := w) (0, y)) '' U₂.val := congrArg Subtype.val h
        apply Subtype.ext
        have hinj0 : Injective (fun y : Y ↦ ofPair (w := w) (0, y)) := fun _ _ h' ↦
          congrArg Prod.snd (ofPair_injective h')
        exact hinj0.image_injective hEq
      exact (Cardinal.mk_le_of_injective hinj).trans h𝒱card
    · ext y; simp only [mem_sUnion, mem_univ, iff_true]
      rcases mem_sUnion.mp (h𝒱cov.symm ▸ mem_univ (ofPair (w := w) (0, y))) with ⟨W, hW𝒱, hyW⟩
      rcases h𝒱sub hW𝒱 with rfl | ⟨U, hU𝒰, rfl⟩
      · rcases hyW with h | ⟨n, hn, z, hEq⟩
        · exact absurd h.symm (apex_ne_ofPair _)
        · have : (0 : ℕ) = n := congrArg Prod.fst (ofPair_injective hEq)
          omega
      · rcases hyW with ⟨z, hzU, hEq⟩
        have hzy : z = y := congrArg Prod.snd (ofPair_injective hEq)
        exact ⟨U, ⟨hU𝒰, hW𝒱⟩, hzy ▸ hzU⟩

theorem character_eq :
    character (IndepTailApex Y w) = (2 : Cardinal.{0}) ^ card Y := by
  have := w.infinite
  refine le_antisymm ?_ ?_
  · calc
      character (IndepTailApex Y w) ≤ weight (IndepTailApex Y w) := character_le_weight _
      _ ≤ (2 : Cardinal.{0}) ^ card (IndepTailApex Y w) := weight_le_two_pow_card _
      _ = (2 : Cardinal.{0}) ^ card Y := by rw [card_eq]
  · obtain ⟨ℬ, hopen, hbase, hcard⟩ :=
      exists_nhds_basis_mk_eq_localCharacter (X := IndepTailApex Y w) (apex (w := w))
    choose N P hNP using fun b : ℬ ↦
      (isOpen_iff.mp (hopen b.val b.property).1).2 (hopen b.val b.property).2
    have hcov : (Set.univ : Set (Set w.idx)) ⊆ ⋃ b : ℬ, (P b : Set (Set w.idx)) := by
      intro S _
      obtain ⟨b, hbℬ, hbsub⟩ := hbase _ (isOpen_tail (w := w) 0 S) (mem_insert _ _)
      refine mem_iUnion.mpr ⟨⟨b, hbℬ⟩, ?_⟩
      by_contra hSnot
      classical
      have hdisj : Disjoint (P ⟨b, hbℬ⟩) {S} := by
        rw [Finset.disjoint_singleton_right]; exact hSnot
      obtain ⟨p, hpP, hpN⟩ := (indepSet_bool_comb_infinite (P ⟨b, hbℬ⟩) {S} hdisj).nonempty
      have hmem : w.pt (indepEquiv w p) ∈ ⋂ T ∈ P ⟨b, hbℬ⟩, openIndep w T :=
        mem_iInter₂.mpr fun T hT ↦ (pt_mem_openIndep_iff w p T).mpr (mem_iInter₂.mp hpP T hT)
      have hpb : ofPair (N ⟨b, hbℬ⟩, w.pt (indepEquiv w p)) ∈ b :=
        hNP ⟨b, hbℬ⟩ (N ⟨b, hbℬ⟩) le_rfl _ hmem
      rcases hbsub hpb with h | ⟨n, _, y, hyS, hEq⟩
      · exact apex_ne_ofPair _ h.symm
      · have hyEq : y = w.pt (indepEquiv w p) := (congrArg Prod.snd (ofPair_injective hEq)).symm
        have hpS : p ∈ indepSet S := (pt_mem_openIndep_iff w p S).mp (hyEq ▸ hyS)
        exact mem_iInter₂.mp hpN S (Finset.mem_singleton_self S) hpS
    have hle : (2 : Cardinal.{0}) ^ card Y ≤ #ℬ * (ℵ₀ : Cardinal.{0}) := by
      calc
        (2 : Cardinal.{0}) ^ card Y = (2 : Cardinal.{0}) ^ #w.idx := by
          rw [card_eq_mk, w.mk_idx_eq]
        _ = #(Set w.idx) := (Cardinal.mk_set).symm
        _ = #(Set.univ : Set (Set w.idx)) := Cardinal.mk_univ.symm
        _ ≤ #(⋃ b : ℬ, (P b : Set (Set w.idx))) := Cardinal.mk_le_mk_of_subset hcov
        _ ≤ Cardinal.sum (fun b : ℬ ↦ #(P b : Set (Set w.idx))) := Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _ : ℬ ↦ (ℵ₀ : Cardinal.{0})) :=
          Cardinal.sum_le_sum _ _ fun b ↦ (Cardinal.lt_aleph0_of_finite _).le
        _ = #ℬ * (ℵ₀ : Cardinal.{0}) := by
          rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
    calc
      (2 : Cardinal.{0}) ^ card Y ≤ #ℬ * (ℵ₀ : Cardinal.{0}) := hle
      _ ≤ character (IndepTailApex Y w) * (ℵ₀ : Cardinal.{0}) :=
        mul_le_mul' (hcard.symm ▸ localCharacter_le_character (apex (w := w))) le_rfl
      _ = character (IndepTailApex Y w) :=
        (Cardinal.mul_eq_max (aleph0_le_character _) le_rfl).trans
          (max_eq_left (aleph0_le_character _))

theorem weight_eq :
    weight (IndepTailApex Y w) = (2 : Cardinal.{0}) ^ card Y :=
  le_antisymm ((weight_le_two_pow_card _).trans
      (Cardinal.power_le_power_left (by norm_num) (card_eq (w := w)).le))
    ((character_eq (w := w)).ge.trans (character_le_weight _))

end IndepTailApex

/-- Exact transfer law for `IndepTailApex Y w` on any infinite `T₂` space `Y`. -/
theorem classicSixVec_indepTailApex {Y : Type} [TopologicalSpace Y]
    (w : DiscreteWitness Y) :
    classicSixVec (IndepTailApex Y w) =
      ![cellularity Y, density Y, (2 : Cardinal.{0}) ^ card Y, lindelofDegree Y,
        (2 : Cardinal.{0}) ^ card Y, card Y] := by
  ext i; fin_cases i <;>
    simp [classicSixVec, IndepTailApex.cellularity_eq, IndepTailApex.density_eq,
      IndepTailApex.weight_eq, IndepTailApex.lindelofDegree_eq,
      IndepTailApex.character_eq, IndepTailApex.card_eq]

/-! ### Part 3: ZFC `DiscreteWitness` Instances, `DenseOnePoint κ`, and `KatetovDenseSub κ μ` -/

/-- Lift a `DiscreteWitness` on `Y` to `Y ⊕ Z` when `card Z ≤ card Y`. -/
noncomputable def DiscreteWitness.sumInl {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]
    [Infinite Z] (w : DiscreteWitness Y) (hle : card Z ≤ card Y) :
    DiscreteWitness (Y ⊕ Z) where
  idx := w.idx
  mk_idx_eq := by
    have := w.infinite
    have : Infinite (Y ⊕ Z) := inferInstance
    have hcard : card (Y ⊕ Z) = card Y := by
      rw [card_eq_mk, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, ← card_eq_mk,
        ← card_eq_mk, Cardinal.add_eq_max (aleph0_le_card Y), max_eq_left hle]
    rw [w.mk_idx_eq, ← card_eq_mk (X := Y), ← hcard, card_eq_mk]
  infinite := by have := w.infinite; infer_instance
  pt i := Sum.inl (w.pt i)
  openSet i := Sum.inl '' w.openSet i
  isOpen_openSet i := isOpenMap_inl _ (w.isOpen_openSet i)
  mem_openSet_iff i j := by
    constructor
    · rintro ⟨y, hy, hEq⟩
      exact (w.mem_openSet_iff i j).mp (Sum.inl.inj hEq ▸ hy)
    · rintro rfl
      exact ⟨w.pt i, (w.mem_openSet_iff i i).mpr rfl, rfl⟩

/-- `SigmaZero κ` has a discrete subspace of size `κ` consisting of single-coordinate indicators. -/
noncomputable def sigmaZeroDiscreteWitness {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    DiscreteWitness (SigmaZero κ) where
  idx := κ.out
  mk_idx_eq := by
    have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
    rw [Cardinal.mk_out, ← card_eq_mk (X := SigmaZero κ), SigmaZero.card_eq hκ]
  infinite := SigmaZero.infinite hκ
  pt i := ⟨fun j ↦ @decide (j = i) (Classical.propDecidable _), by
    classical
    have hEq : {j : κ.out | @decide (j = i) (Classical.propDecidable _) = true} = {i} := by
      ext j; simp
    rw [hEq]; exact finite_singleton i⟩
  openSet i := {f : SigmaZero κ | f.val i = true}
  isOpen_openSet i :=
    isOpen_induced_iff.mpr ⟨{f : CantorCube κ | f i = true},
      IsOpen.preimage (continuous_apply i : Continuous fun f : CantorCube κ ↦ f i)
        (isOpen_discrete ({true} : Set Bool)), rfl⟩
  mem_openSet_iff i j := by
    change @decide (j = i) (Classical.propDecidable _) = true ↔ i = j
    classical
    simp [eq_comm]

/-- `IndepTailApex (SigmaZero κ)` realizes `(ℵ₀, κ, 2 ^ κ, ℵ₀, 2 ^ κ, κ)` in pure ZFC. -/
theorem classicSixVec_indepTailApex_sigmaZero {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    classicSixVec (IndepTailApex (SigmaZero κ) (sigmaZeroDiscreteWitness hκ)) =
      ![(ℵ₀ : Cardinal.{0}), κ, (2 : Cardinal.{0}) ^ κ, (ℵ₀ : Cardinal.{0}),
        (2 : Cardinal.{0}) ^ κ, κ] := by
  rw [classicSixVec_indepTailApex]
  have hc : cellularity (SigmaZero κ) = ℵ₀ := SigmaZero.cellularity_eq κ
  have hd : density (SigmaZero κ) = κ := SigmaZero.density_eq hκ
  have hL : lindelofDegree (SigmaZero κ) = ℵ₀ := SigmaZero.lindelofDegree_eq κ
  have hX : card (SigmaZero κ) = κ := SigmaZero.card_eq hκ
  ext i; fin_cases i <;> simp [hc, hd, hL, hX]

/-- `FortCard κ` has a discrete subspace of size `κ` consisting of all isolated points `some i`. -/
noncomputable def fortCardDiscreteWitness {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    DiscreteWitness (FortCard κ) where
  idx := κ.out
  mk_idx_eq := by
    have : Infinite (FortCard κ) := FortCard.infinite hκ
    rw [Cardinal.mk_out, ← card_eq_mk (X := FortCard κ), FortCard.card_eq hκ]
  infinite := FortCard.infinite hκ
  pt i := some i
  openSet i := {some i}
  isOpen_openSet i := by
    rw [FortCard.isOpen_iff]
    intro h; cases h
  mem_openSet_iff i j :=
    ⟨fun h ↦ Option.some_injective _ (mem_singleton_iff.mp h), fun h ↦ by subst h; rfl⟩

/-- `IndepTailApex (FortCard κ)` realizes `(κ, κ, 2 ^ κ, ℵ₀, 2 ^ κ, κ)` in pure ZFC. -/
theorem classicSixVec_indepTailApex_fortCard {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    classicSixVec (IndepTailApex (FortCard κ) (fortCardDiscreteWitness hκ)) =
      ![κ, κ, (2 : Cardinal.{0}) ^ κ, (ℵ₀ : Cardinal.{0}), (2 : Cardinal.{0}) ^ κ, κ] := by
  rw [classicSixVec_indepTailApex]
  have hc : cellularity (FortCard κ) = κ := FortCard.cellularity_eq hκ
  have hd : density (FortCard κ) = κ := FortCard.density_eq hκ
  have hL : lindelofDegree (FortCard κ) = ℵ₀ := FortCard.lindelofDegree_eq κ
  have hX : card (FortCard κ) = κ := FortCard.card_eq hκ
  ext i; fin_cases i <;> simp [hc, hd, hL, hX]

/-- `KatetovDenseSig κ` has a discrete subspace of full size `2 ^ (2 ^ κ)` given by the dispersed
complement of `sigCantDenseSet κ`. -/
noncomputable def katetovDenseSigDiscreteWitness {κ : Cardinal.{0}}
    (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    DiscreteWitness (KatetovDenseSig κ) where
  idx := {y : KatetovDenseSig.Base κ // y ∉ sigCantDenseSet κ}
  mk_idx_eq := by
    have : Infinite (KatetovDenseSig κ) := KatetovDenseSig.infinite hκ
    rw [← card_eq_mk (X := KatetovDenseSig κ), KatetovDenseSig.card_eq hκ]
    have hBase : #(KatetovDenseSig.Base κ) = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) := by
      have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
      have : Infinite (CantorCube ((2 : Cardinal.{0}) ^ κ)) :=
        CantorCube.infinite (hκ.trans (Cardinal.cantor κ).le)
      rw [← card_eq_mk (X := KatetovDenseSig.Base κ)]
      exact congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 5
    have hDlt : #(sigCantDenseSet κ) < (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) :=
      (sigCantDenseSet_mk_le hκ).trans_lt
        ((Cardinal.cantor κ).trans (Cardinal.cantor ((2 : Cardinal.{0}) ^ κ)))
    have hsum : #{y : KatetovDenseSig.Base κ // y ∉ sigCantDenseSet κ} + #(sigCantDenseSet κ) =
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) := by
      rw [← hBase]
      classical
      let e : ({y : KatetovDenseSig.Base κ // y ∉ sigCantDenseSet κ} ⊕ sigCantDenseSet κ) ≃
          KatetovDenseSig.Base κ :=
        { toFun := Sum.elim Subtype.val Subtype.val
          invFun := fun y ↦ if h : y ∈ sigCantDenseSet κ then Sum.inr ⟨y, h⟩ else Sum.inl ⟨y, h⟩
          left_inv := fun s ↦ by
            rcases s with ⟨y, hy⟩ | ⟨y, hy⟩
            · simp [hy]
            · simp [hy]
          right_inv := fun y ↦ by by_cases h : y ∈ sigCantDenseSet κ <;> simp [h] }
      rw [← Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id]
    by_contra hne
    have hlt : #{y : KatetovDenseSig.Base κ // y ∉ sigCantDenseSet κ} <
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) :=
      lt_of_le_of_ne (by
        calc
          #{y : KatetovDenseSig.Base κ // y ∉ sigCantDenseSet κ}
              ≤ #(KatetovDenseSig.Base κ) := Cardinal.mk_subtype_le _
          _ = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) := hBase) hne
    have hmax : max #{y : KatetovDenseSig.Base κ // y ∉ sigCantDenseSet κ} #(sigCantDenseSet κ) <
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) := max_lt hlt hDlt
    have hle : #{y : KatetovDenseSig.Base κ // y ∉ sigCantDenseSet κ} + #(sigCantDenseSet κ) ≤
        max (ℵ₀ : Cardinal.{0})
          (max #{y : KatetovDenseSig.Base κ // y ∉ sigCantDenseSet κ} #(sigCantDenseSet κ)) := by
      by_cases h1 : (ℵ₀ : Cardinal.{0}) ≤
          max #{y : KatetovDenseSig.Base κ // y ∉ sigCantDenseSet κ} #(sigCantDenseSet κ)
      · exact (add_le_add (le_max_left _ _) (le_max_right _ _)).trans (by
          have h2 : max #{y : KatetovDenseSig.Base κ // y ∉ sigCantDenseSet κ}
              #(sigCantDenseSet κ) +
              max #{y : KatetovDenseSig.Base κ // y ∉ sigCantDenseSet κ}
              #(sigCantDenseSet κ) =
              max #{y : KatetovDenseSig.Base κ // y ∉ sigCantDenseSet κ}
              #(sigCantDenseSet κ) := by
            rw [Cardinal.add_eq_max h1, max_self]
          exact h2.le.trans (le_max_right _ _))
      · push Not at h1
        have ha : #{y : KatetovDenseSig.Base κ // y ∉ sigCantDenseSet κ} < ℵ₀ :=
          lt_of_le_of_lt (le_max_left _ _) h1
        have hb : #(sigCantDenseSet κ) < ℵ₀ := lt_of_le_of_lt (le_max_right _ _) h1
        exact (Cardinal.add_lt_aleph0 ha hb).le.trans (le_max_left _ _)
    have hlt_inf : (ℵ₀ : Cardinal.{0}) < (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) :=
      lt_of_le_of_lt hκ ((Cardinal.cantor κ).trans (Cardinal.cantor _))
    exact not_lt.mpr hsum.ge (lt_of_le_of_lt hle (max_lt hlt_inf hmax))
  infinite := KatetovDenseSig.infinite hκ
  pt y := ⟨y.val⟩
  openSet y := insert ⟨y.val⟩ (KatetovDenseSig.mk '' sigCantDenseSet κ)
  isOpen_openSet y := by
    rw [KatetovDenseSig.isOpen_iff]
    refine ⟨?_, fun z hz _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun w hw ↦ Or.inr ⟨w, hw.2, rfl⟩⟩⟩
    have hEq : (Subtype.val : sigCantDenseSet κ → KatetovDenseSig.Base κ) ⁻¹'
        (KatetovDenseSig.mk ⁻¹' insert ⟨y.val⟩ (KatetovDenseSig.mk '' sigCantDenseSet κ)) =
        Set.univ := by
      ext ⟨d, hd⟩; simp only [mem_preimage, mem_insert_iff, mem_image, mem_univ, iff_true]
      exact Or.inr ⟨d, hd, rfl⟩
    rw [hEq]; exact isOpen_univ
  mem_openSet_iff z y := by
    constructor
    · rintro (hEq | ⟨d, hd, hEq⟩)
      · exact Subtype.ext (congrArg KatetovDenseSig.toProd hEq)
      · exfalso
        have hdz : d = z.val := congrArg KatetovDenseSig.toProd hEq
        exact z.property (hdz ▸ hd)
    · rintro rfl; exact mem_insert _ _

/-- `IndepTailApex (KatetovDenseSig κ)` realizes the Juhász–Kunen triple-exponential weight vector
`(ℵ₀, κ, 2 ^ (2 ^ (2 ^ κ)), 2 ^ (2 ^ κ), 2 ^ (2 ^ (2 ^ κ)), 2 ^ (2 ^ κ))` in pure ZFC. -/
theorem classicSixVec_indepTailApex_katetovDenseSig {κ : Cardinal.{0}}
    (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    classicSixVec (IndepTailApex (KatetovDenseSig κ) (katetovDenseSigDiscreteWitness hκ)) =
      ![(ℵ₀ : Cardinal.{0}), κ,
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ)),
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ),
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ)),
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ)] := by
  rw [classicSixVec_indepTailApex]
  have hvec := classicSixVec_katetovDenseSig hκ
  have hc : cellularity (KatetovDenseSig κ) = ℵ₀ := congrFun hvec 0
  have hd : density (KatetovDenseSig κ) = κ := congrFun hvec 1
  have hL : lindelofDegree (KatetovDenseSig κ) = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) :=
    congrFun hvec 3
  have hX : card (KatetovDenseSig κ) = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) :=
    congrFun hvec 5
  ext i; fin_cases i <;> simp [hc, hd, hL, hX]

/-! #### `DenseOnePoint κ`: dense + indicator one-point compactification in `CantorCube (2 ^ κ)` -/

/-- A chosen dense subset of `CantorCube (2 ^ κ)` of cardinality `≤ κ` (via Hewitt–Marczewski–
Pondiczery). -/
noncomputable def cantorTwoPowDenseSet (κ : Cardinal.{0}) :
    Set (CantorCube ((2 : Cardinal.{0}) ^ κ)) :=
  (exists_dense_mk_le_density (CantorCube ((2 : Cardinal.{0}) ^ κ))).choose

theorem cantorTwoPowDenseSet_dense (κ : Cardinal.{0}) :
    Dense (cantorTwoPowDenseSet κ) :=
  (exists_dense_mk_le_density (CantorCube ((2 : Cardinal.{0}) ^ κ))).choose_spec.1

theorem cantorTwoPowDenseSet_mk_le {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    #(cantorTwoPowDenseSet κ) ≤ κ := by
  have h := (exists_dense_mk_le_density (CantorCube ((2 : Cardinal.{0}) ^ κ))).choose_spec.2
  exact h.trans (CantorCube.density_le_of_le_two_pow hκ le_rfl)

/-- Single-coordinate indicator function in `CantorCube (2 ^ κ)`. -/
noncomputable def cantorTwoPowInd (κ : Cardinal.{0}) (α : ((2 : Cardinal.{0}) ^ κ).out) :
    CantorCube ((2 : Cardinal.{0}) ^ κ) :=
  fun β ↦ @decide (β = α) (Classical.propDecidable _)

theorem cantorTwoPowInd_injective (κ : Cardinal.{0}) : Injective (cantorTwoPowInd κ) := by
  intro α β h
  have h1 : cantorTwoPowInd κ α α = cantorTwoPowInd κ β α := congrFun h α
  simp only [cantorTwoPowInd, decide_true] at h1
  exact @of_decide_eq_true _ (Classical.propDecidable _) h1.symm

/-- Subspace `D ∪ {e_α : α < 2 ^ κ} ∪ {0}` of `CantorCube (2 ^ κ)`. It is ccc, has density `≤ κ`,
Lindelöf degree `≤ κ`, cardinality `2 ^ κ`, and a discrete subspace of size `2 ^ κ`. -/
def DenseOnePoint (κ : Cardinal.{0}) : Type :=
  {f : CantorCube ((2 : Cardinal.{0}) ^ κ) //
    f ∈ cantorTwoPowDenseSet κ ∪ range (cantorTwoPowInd κ) ∪ {fun _ ↦ false}}

namespace DenseOnePoint

instance (κ : Cardinal.{0}) : TopologicalSpace (DenseOnePoint κ) :=
  inferInstanceAs (TopologicalSpace {f : CantorCube ((2 : Cardinal.{0}) ^ κ) //
    f ∈ cantorTwoPowDenseSet κ ∪ range (cantorTwoPowInd κ) ∪ {fun _ ↦ false}})

instance (κ : Cardinal.{0}) : T2Space (DenseOnePoint κ) :=
  inferInstanceAs (T2Space {f : CantorCube ((2 : Cardinal.{0}) ^ κ) //
    f ∈ cantorTwoPowDenseSet κ ∪ range (cantorTwoPowInd κ) ∪ {fun _ ↦ false}})

theorem dense_carrier (κ : Cardinal.{0}) :
    Dense (cantorTwoPowDenseSet κ ∪ range (cantorTwoPowInd κ) ∪ {fun _ ↦ false}) :=
  (cantorTwoPowDenseSet_dense κ).mono
    (subset_union_left.trans subset_union_left)

theorem infinite {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    Infinite (DenseOnePoint κ) := by
  have : Infinite ((2 : Cardinal.{0}) ^ κ).out := by
    rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]
    exact hκ.trans (Cardinal.cantor κ).le
  refine Infinite.of_injective
    (fun α : ((2 : Cardinal.{0}) ^ κ).out ↦
      (⟨cantorTwoPowInd κ α, Or.inl (Or.inr ⟨α, rfl⟩)⟩ : DenseOnePoint κ))
    fun _ _ h ↦ cantorTwoPowInd_injective κ (congrArg Subtype.val h)

theorem card_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    card (DenseOnePoint κ) = (2 : Cardinal.{0}) ^ κ := by
  have : Infinite (DenseOnePoint κ) := infinite hκ
  rw [card_eq_mk]
  have h2inf : (ℵ₀ : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ κ := hκ.trans (Cardinal.cantor κ).le
  have hsing : #({fun _ : ((2 : Cardinal.{0}) ^ κ).out ↦ false} :
      Set (CantorCube ((2 : Cardinal.{0}) ^ κ))) = 1 :=
    Cardinal.mk_singleton _
  refine le_antisymm ?_ ?_
  · calc
      #(DenseOnePoint κ)
          ≤ #(cantorTwoPowDenseSet κ ∪ range (cantorTwoPowInd κ) : Set _) +
              #({fun _ : ((2 : Cardinal.{0}) ^ κ).out ↦ false} :
                Set (CantorCube ((2 : Cardinal.{0}) ^ κ))) :=
        Cardinal.mk_union_le _ _
      _ ≤ (#(cantorTwoPowDenseSet κ) + #(range (cantorTwoPowInd κ))) + 1 := by
        rw [hsing]
        exact add_le_add (Cardinal.mk_union_le _ _) le_rfl
      _ ≤ (κ + (2 : Cardinal.{0}) ^ κ) + 1 := by
        refine add_le_add (add_le_add (cantorTwoPowDenseSet_mk_le hκ) ?_) le_rfl
        exact Cardinal.mk_range_le.trans (by rw [Cardinal.mk_out])
      _ = (2 : Cardinal.{0}) ^ κ := by
        rw [Cardinal.add_eq_max hκ, max_eq_right (Cardinal.cantor κ).le,
          Cardinal.add_eq_max h2inf, max_eq_left (one_le_aleph0.trans h2inf)]
  · have hinj : Injective (fun α : ((2 : Cardinal.{0}) ^ κ).out ↦
        (⟨cantorTwoPowInd κ α, Or.inl (Or.inr ⟨α, rfl⟩)⟩ : DenseOnePoint κ)) :=
      fun _ _ h ↦ cantorTwoPowInd_injective κ (congrArg Subtype.val h)
    exact (Cardinal.mk_out ((2 : Cardinal.{0}) ^ κ)).symm.le.trans
      (Cardinal.mk_le_of_injective hinj)

theorem cellularity_eq (κ : Cardinal.{0}) :
    cellularity (DenseOnePoint κ) = (ℵ₀ : Cardinal.{0}) := by
  change cellularity
    ((cantorTwoPowDenseSet κ ∪ range (cantorTwoPowInd κ) ∪ {fun _ ↦ false}) :
      Set (CantorCube ((2 : Cardinal.{0}) ^ κ))) = ℵ₀
  rw [cellularity_dense_subtype (dense_carrier κ), CantorCube.cellularity_eq]

theorem density_le {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    density (DenseOnePoint κ) ≤ κ := by
  let D : Set (DenseOnePoint κ) := {x | x.val ∈ cantorTwoPowDenseSet κ}
  have hDdense : Dense D := by
    rw [dense_iff_inter_open]
    intro U hU ⟨x, hxU⟩
    rcases isOpen_induced_iff.mp hU with ⟨V, hV, rfl⟩
    obtain ⟨d, hdV, hdD⟩ :=
      dense_iff_inter_open.mp (cantorTwoPowDenseSet_dense κ) V hV ⟨x.val, hxU⟩
    exact ⟨⟨d, Or.inl (Or.inl hdD)⟩, hdV, hdD⟩
  have hDmk : #D ≤ κ := by
    let φ : D → cantorTwoPowDenseSet κ := fun x ↦ ⟨x.val.val, x.property⟩
    have hinj : Injective φ := fun x₁ x₂ h ↦ by
      have h' : x₁.val.val = x₂.val.val :=
        congrArg (Subtype.val : cantorTwoPowDenseSet κ → _) h
      exact Subtype.ext (Subtype.ext h')
    exact (Cardinal.mk_le_of_injective hinj).trans (cantorTwoPowDenseSet_mk_le hκ)
  exact (density_le_of_dense hDdense).trans (max_le hκ hDmk)

theorem lindelofDegree_le {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    lindelofDegree (DenseOnePoint κ) ≤ κ := by
  rw [lindelofDegree_le_iff hκ]
  intro 𝒰 h𝒰open h𝒰cov
  let z0 : DenseOnePoint κ := ⟨fun _ ↦ false, Or.inr rfl⟩
  rcases mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ z0) with ⟨U₀, hU₀𝒰, hz0⟩
  rcases isOpen_induced_iff.mp (h𝒰open U₀ hU₀𝒰) with ⟨V₀, hV₀open, hV₀eq⟩
  have hz0V : (fun _ : ((2 : Cardinal.{0}) ^ κ).out ↦ false) ∈ V₀ := by
    rw [← hV₀eq] at hz0; exact hz0
  obtain ⟨F, t, ht, hFsub⟩ := isOpen_pi_iff.mp hV₀open (fun _ ↦ false) hz0V
  have hmiss_sub : (U₀ᶜ : Set (DenseOnePoint κ)) ⊆
      {x | x.val ∈ cantorTwoPowDenseSet κ} ∪
        {x | ∃ α ∈ F, x.val = cantorTwoPowInd κ α} := by
    intro x hxU₀
    rcases x.property with (hxD | ⟨α, hα⟩) | hx0
    · exact Or.inl hxD
    · right
      by_cases hαF : α ∈ F
      · exact ⟨α, hαF, hα.symm⟩
      · exfalso
        apply hxU₀
        rw [← hV₀eq]
        refine hFsub fun β hβF ↦ ?_
        have hβα : β ≠ α := fun h ↦ hαF (h ▸ hβF)
        have hval : x.val β = false := by
          rw [← hα]
          simp [cantorTwoPowInd, hβα]
        rw [hval]
        exact (ht β hβF).2
    · exfalso
      have hxEq : x = z0 := Subtype.ext hx0
      exact hxU₀ (hxEq ▸ hz0)
  have hmiss_mk : #(U₀ᶜ : Set (DenseOnePoint κ)) ≤ κ := by
    have h1 : #{x : DenseOnePoint κ | x.val ∈ cantorTwoPowDenseSet κ} ≤ κ := by
      let φ : {x : DenseOnePoint κ | x.val ∈ cantorTwoPowDenseSet κ} →
          cantorTwoPowDenseSet κ := fun x ↦ ⟨x.val.val, x.property⟩
      have hinj : Injective φ := fun x₁ x₂ h ↦ by
        have h' : x₁.val.val = x₂.val.val :=
          congrArg (Subtype.val : cantorTwoPowDenseSet κ → _) h
        exact Subtype.ext (Subtype.ext h')
      exact (Cardinal.mk_le_of_injective hinj).trans (cantorTwoPowDenseSet_mk_le hκ)
    have h2 : #{x : DenseOnePoint κ | ∃ α ∈ F, x.val = cantorTwoPowInd κ α} ≤
        (ℵ₀ : Cardinal.{0}) := by
      have hfin : ({x : DenseOnePoint κ | ∃ α ∈ F, x.val = cantorTwoPowInd κ α}).Finite := by
        refine (F.finite_toSet.image fun α ↦
          (⟨cantorTwoPowInd κ α, Or.inl (Or.inr ⟨α, rfl⟩)⟩ : DenseOnePoint κ)).subset ?_
        rintro x ⟨α, hαF, hxEq⟩
        exact ⟨α, hαF, Subtype.ext hxEq.symm⟩
      have := hfin.to_subtype
      exact (Cardinal.lt_aleph0_of_finite _).le
    calc
      #(U₀ᶜ : Set (DenseOnePoint κ))
          ≤ #({x : DenseOnePoint κ | x.val ∈ cantorTwoPowDenseSet κ} ∪
              {x : DenseOnePoint κ | ∃ α ∈ F, x.val = cantorTwoPowInd κ α} : Set _) :=
        Cardinal.mk_le_mk_of_subset hmiss_sub
      _ ≤ #{x : DenseOnePoint κ | x.val ∈ cantorTwoPowDenseSet κ} +
            #{x : DenseOnePoint κ | ∃ α ∈ F, x.val = cantorTwoPowInd κ α} :=
        Cardinal.mk_union_le _ _
      _ ≤ κ + (ℵ₀ : Cardinal.{0}) := add_le_add h1 h2
      _ = κ := (Cardinal.add_eq_max hκ).trans (max_eq_left hκ)
  have hpick : ∀ x : (U₀ᶜ : Set (DenseOnePoint κ)), ∃ U ∈ 𝒰, x.val ∈ U := fun x ↦
    mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ x.val)
  choose cov hcov𝒰 hcovmem using hpick
  refine ⟨insert U₀ (range cov), ?_, ?_, ?_⟩
  · rintro U (rfl | ⟨x, rfl⟩)
    · exact hU₀𝒰
    · exact hcov𝒰 x
  · calc
      #(insert U₀ (range cov) : Set _) ≤ #(range cov) + 1 := Cardinal.mk_insert_le
      _ ≤ #(U₀ᶜ : Set (DenseOnePoint κ)) + 1 := add_le_add Cardinal.mk_range_le le_rfl
      _ ≤ κ + 1 := add_le_add hmiss_mk le_rfl
      _ = κ := (Cardinal.add_eq_max hκ).trans (max_eq_left (one_le_aleph0.trans hκ))
  · ext x; simp only [mem_sUnion, mem_univ, iff_true]
    by_cases hxU₀ : x ∈ U₀
    · exact ⟨U₀, mem_insert _ _, hxU₀⟩
    · exact ⟨cov ⟨x, hxU₀⟩, Or.inr ⟨⟨x, hxU₀⟩, rfl⟩, hcovmem ⟨x, hxU₀⟩⟩

/-- Discrete witness on `DenseOnePoint κ` of full size `2 ^ κ` via the indicators `e_α`. -/
noncomputable def discreteWitness {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    DiscreteWitness (DenseOnePoint κ) where
  idx := ((2 : Cardinal.{0}) ^ κ).out
  mk_idx_eq := by
    have : Infinite (DenseOnePoint κ) := infinite hκ
    rw [Cardinal.mk_out, ← card_eq_mk (X := DenseOnePoint κ), card_eq hκ]
  infinite := infinite hκ
  pt α := ⟨cantorTwoPowInd κ α, Or.inl (Or.inr ⟨α, rfl⟩)⟩
  openSet α := {x : DenseOnePoint κ | x.val α = true}
  isOpen_openSet α :=
    isOpen_induced_iff.mpr ⟨{f : CantorCube ((2 : Cardinal.{0}) ^ κ) | f α = true},
      IsOpen.preimage
        (continuous_apply α : Continuous fun f : CantorCube ((2 : Cardinal.{0}) ^ κ) ↦ f α)
        (isOpen_discrete ({true} : Set Bool)), rfl⟩
  mem_openSet_iff α β := by
    change @decide (β = α) (Classical.propDecidable _) = true ↔ α = β
    classical
    simp [eq_comm]

end DenseOnePoint

/-- `IndepTailApex (DenseOnePoint ℵ₀)` realizes `(ℵ₀, ℵ₀, 2 ^ 𝔠, ℵ₀, 2 ^ 𝔠, 𝔠)` in pure ZFC. -/
theorem classicSixVec_indepTailApex_denseOnePoint_aleph0 :
    classicSixVec (IndepTailApex (DenseOnePoint (ℵ₀ : Cardinal.{0}))
        (DenseOnePoint.discreteWitness le_rfl)) =
      ![(ℵ₀ : Cardinal.{0}), (ℵ₀ : Cardinal.{0}), (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}),
        (ℵ₀ : Cardinal.{0}), (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}), (𝔠 : Cardinal.{0})] := by
  rw [classicSixVec_indepTailApex]
  have hc : cellularity (DenseOnePoint (ℵ₀ : Cardinal.{0})) = ℵ₀ := DenseOnePoint.cellularity_eq _
  have hd : density (DenseOnePoint (ℵ₀ : Cardinal.{0})) = ℵ₀ :=
    le_antisymm (DenseOnePoint.density_le le_rfl) (aleph0_le_density _)
  have hL : lindelofDegree (DenseOnePoint (ℵ₀ : Cardinal.{0})) = ℵ₀ :=
    le_antisymm (DenseOnePoint.lindelofDegree_le le_rfl) (aleph0_le_lindelofDegree _)
  have hX : card (DenseOnePoint (ℵ₀ : Cardinal.{0})) = (𝔠 : Cardinal.{0}) := by
    rw [DenseOnePoint.card_eq le_rfl, Cardinal.two_power_aleph0]
  ext i; fin_cases i <;> simp [hc, hd, hL, hX]

/-! #### `KatetovDenseSub κ μ`: `(ℵ₀, κ, μ, μ, κ, μ)` for `ℵ₀ ≤ κ ≤ μ ≤ 2 ^ κ` -/

/-- A chosen dense subset of `SigmaZero κ × CantorCube κ` of cardinality `≤ κ`. -/
noncomputable def sigCantSelfDense (κ : Cardinal.{0}) :
    Set (SigmaZero κ × CantorCube κ) :=
  (exists_dense_mk_le_density (SigmaZero κ × CantorCube κ)).choose

theorem sigCantSelfDense_dense (κ : Cardinal.{0}) :
    Dense (sigCantSelfDense κ) :=
  (exists_dense_mk_le_density (SigmaZero κ × CantorCube κ)).choose_spec.1

theorem sigCantSelfDense_mk_le {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    #(sigCantSelfDense κ) ≤ κ := by
  have h := (exists_dense_mk_le_density (SigmaZero κ × CantorCube κ)).choose_spec.2
  have hd : density (SigmaZero κ × CantorCube κ) = κ :=
    congrFun (classicSixVec_sigmaZero_prod_cantor hκ le_rfl (Cardinal.cantor κ).le) 1
  exact h.trans hd.le

/-- Existence of a subset `E ⊆ (SigmaZero κ × CantorCube κ) \ sigCantSelfDense κ` of size `μ`
whenever `ℵ₀ ≤ κ ≤ μ ≤ 2 ^ κ`. -/
theorem exists_compl_subset_mk_eq {κ μ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hμ : μ ≤ (2 : Cardinal.{0}) ^ κ) :
    ∃ E : Set (SigmaZero κ × CantorCube κ), Disjoint E (sigCantSelfDense κ) ∧ #E = μ := by
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
  have : Infinite (CantorCube κ) := CantorCube.infinite hκ
  have hBase : #(SigmaZero κ × CantorCube κ) = (2 : Cardinal.{0}) ^ κ := by
    rw [← card_eq_mk]
    exact congrFun (classicSixVec_sigmaZero_prod_cantor hκ le_rfl (Cardinal.cantor κ).le) 5
  have hDlt : #(sigCantSelfDense κ) < (2 : Cardinal.{0}) ^ κ :=
    (sigCantSelfDense_mk_le hκ).trans_lt (Cardinal.cantor κ)
  have hCmk : #((sigCantSelfDense κ)ᶜ : Set (SigmaZero κ × CantorCube κ)) =
      (2 : Cardinal.{0}) ^ κ := by
    have hsum : #((sigCantSelfDense κ)ᶜ : Set (SigmaZero κ × CantorCube κ)) +
        #(sigCantSelfDense κ) = (2 : Cardinal.{0}) ^ κ := by
      rw [← hBase]
      classical
      let e : ((sigCantSelfDense κ)ᶜ : Set (SigmaZero κ × CantorCube κ)) ⊕ sigCantSelfDense κ ≃
          (SigmaZero κ × CantorCube κ) :=
        { toFun := Sum.elim Subtype.val Subtype.val
          invFun := fun y ↦ if h : y ∈ sigCantSelfDense κ then Sum.inr ⟨y, h⟩ else Sum.inl ⟨y, h⟩
          left_inv := fun s ↦ by
            rcases s with ⟨y, hy⟩ | ⟨y, hy⟩
            · have hy' : y ∉ sigCantSelfDense κ := hy
              simp [hy']
            · simp [hy]
          right_inv := fun y ↦ by by_cases h : y ∈ sigCantSelfDense κ <;> simp [h] }
      rw [← Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id]
    by_contra hne
    have hlt : #((sigCantSelfDense κ)ᶜ : Set (SigmaZero κ × CantorCube κ)) <
        (2 : Cardinal.{0}) ^ κ :=
      lt_of_le_of_ne ((Cardinal.mk_subtype_le _).trans hBase.le) hne
    have hmax : max #((sigCantSelfDense κ)ᶜ : Set (SigmaZero κ × CantorCube κ))
        #(sigCantSelfDense κ) < (2 : Cardinal.{0}) ^ κ := max_lt hlt hDlt
    have hle : #((sigCantSelfDense κ)ᶜ : Set (SigmaZero κ × CantorCube κ)) +
        #(sigCantSelfDense κ) ≤ max (ℵ₀ : Cardinal.{0})
          (max #((sigCantSelfDense κ)ᶜ : Set (SigmaZero κ × CantorCube κ))
            #(sigCantSelfDense κ)) := by
      by_cases h1 : (ℵ₀ : Cardinal.{0}) ≤
          max #((sigCantSelfDense κ)ᶜ : Set (SigmaZero κ × CantorCube κ)) #(sigCantSelfDense κ)
      · exact (add_le_add (le_max_left _ _) (le_max_right _ _)).trans (by
          rw [Cardinal.add_eq_max h1, max_self]; exact le_max_right _ _)
      · push Not at h1
        exact (Cardinal.add_lt_aleph0 (lt_of_le_of_lt (le_max_left _ _) h1)
          (lt_of_le_of_lt (le_max_right _ _) h1)).le.trans (le_max_left _ _)
    exact not_lt.mpr hsum.ge
      (lt_of_le_of_lt hle (max_lt (lt_of_le_of_lt hκ (Cardinal.cantor κ)) hmax))
  have hμle : #μ.out ≤ #((sigCantSelfDense κ)ᶜ : Set (SigmaZero κ × CantorCube κ)) := by
    rw [Cardinal.mk_out, hCmk]; exact hμ
  obtain ⟨emb⟩ := Cardinal.lift_mk_le.{0, 0}.mp (Cardinal.lift_le.mpr hμle)
  refine ⟨range (fun i : μ.out ↦ (emb i).val), ?_, ?_⟩
  · rw [Set.disjoint_left]
    rintro _ ⟨i, rfl⟩
    exact (emb i).property
  · have hinj : Injective (fun i : μ.out ↦ (emb i).val) :=
      fun _ _ h ↦ emb.injective (Subtype.ext h)
    rw [Cardinal.mk_range_eq _ hinj, Cardinal.mk_out]

/-- The Katětov-on-dense subspace `D ∪ E ⊆ SigmaZero κ × CantorCube κ` parameterized by a chosen
subset `E` disjoint from `sigCantSelfDense κ`. -/
structure KatetovDenseSubAux (κ : Cardinal.{0}) (E : Set (SigmaZero κ × CantorCube κ)) : Type where
  /-- The underlying point in `D ∪ E`. -/
  toBase : SigmaZero κ × CantorCube κ
  /-- Membership in `D ∪ E`. -/
  mem : toBase ∈ sigCantSelfDense κ ∪ E

namespace KatetovDenseSubAux

variable {κ : Cardinal.{0}} {E : Set (SigmaZero κ × CantorCube κ)}

theorem toBase_injective : Injective (toBase (κ := κ) (E := E)) := by
  rintro ⟨a, _⟩ ⟨b, _⟩ h; cases h; rfl

/-- Embedding of `sigCantSelfDense κ` into `KatetovDenseSubAux κ E`. -/
def ofDense (d : sigCantSelfDense κ) : KatetovDenseSubAux κ E :=
  ⟨d.val, Or.inl d.property⟩

theorem ofDense_injective : Injective (ofDense (κ := κ) (E := E)) :=
  fun _ _ h ↦ Subtype.ext (congrArg toBase h)

instance : TopologicalSpace (KatetovDenseSubAux κ E) where
  IsOpen U :=
    IsOpen (ofDense (κ := κ) (E := E) ⁻¹' U) ∧
      ∀ x ∈ U, x.toBase ∉ sigCantSelfDense κ →
        ∃ V : Set (SigmaZero κ × CantorCube κ), IsOpen V ∧ x.toBase ∈ V ∧
          ∀ d : sigCantSelfDense κ, d.val ∈ V → ofDense d ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨h₁.1.inter h₂.1, fun x hx hxD ↦ ?_⟩
    obtain ⟨V₁, hV₁, hx₁, hsub₁⟩ := h₁.2 x hx.1 hxD
    obtain ⟨V₂, hV₂, hx₂, hsub₂⟩ := h₂.2 x hx.2 hxD
    exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hx₁, hx₂⟩, fun d hd ↦ ⟨hsub₁ d hd.1, hsub₂ d hd.2⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun x hx hxD ↦ ?_⟩
    · have hEq : ofDense (κ := κ) (E := E) ⁻¹' ⋃₀ S = ⋃ U ∈ S, ofDense ⁻¹' U := by
        ext d; simp
      rw [hEq]
      exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1
    · rcases mem_sUnion.mp hx with ⟨U, hUS, hxU⟩
      obtain ⟨V, hV, hxV, hsub⟩ := (hS U hUS).2 x hxU hxD
      exact ⟨V, hV, hxV, fun d hd ↦ mem_sUnion.mpr ⟨U, hUS, hsub d hd⟩⟩

theorem isOpen_iff {U : Set (KatetovDenseSubAux κ E)} :
    IsOpen U ↔
      IsOpen (ofDense (κ := κ) (E := E) ⁻¹' U) ∧
      ∀ x ∈ U, x.toBase ∉ sigCantSelfDense κ →
        ∃ V : Set (SigmaZero κ × CantorCube κ), IsOpen V ∧ x.toBase ∈ V ∧
          ∀ d : sigCantSelfDense κ, d.val ∈ V → ofDense d ∈ U := Iff.rfl

theorem continuous_toBase : Continuous (toBase (κ := κ) (E := E)) := by
  rw [continuous_def]
  intro V hV
  rw [isOpen_iff]
  exact ⟨hV.preimage continuous_subtypeVal, fun x hx _ ↦ ⟨V, hV, hx, fun _ hd ↦ hd⟩⟩

instance : T2Space (KatetovDenseSubAux κ E) where
  t2 a b hne := by
    have hne' : a.toBase ≠ b.toBase := fun h ↦ hne (toBase_injective h)
    obtain ⟨U, V, hU, hV, ha, hb, hdisj⟩ := t2_separation hne'
    exact ⟨toBase ⁻¹' U, toBase ⁻¹' V, hU.preimage continuous_toBase,
      hV.preimage continuous_toBase, ha, hb, hdisj.preimage toBase⟩

theorem isOpen_range_ofDense : IsOpen (range (ofDense (κ := κ) (E := E))) := by
  rw [isOpen_iff]
  refine ⟨?_, fun x hx hxD ↦ ?_⟩
  · have hEq : ofDense (κ := κ) (E := E) ⁻¹' range ofDense = Set.univ := by
      ext d; simp
    rw [hEq]; exact isOpen_univ
  · rcases hx with ⟨d, rfl⟩
    exact absurd d.property hxD

theorem isOpen_insert_ofDense (x : KatetovDenseSubAux κ E)
    (V : Set (SigmaZero κ × CantorCube κ)) (hV : IsOpen V) (hxV : x.toBase ∈ V) :
    IsOpen (insert x {q : KatetovDenseSubAux κ E | ∃ d : sigCantSelfDense κ,
      d.val ∈ V ∧ q = ofDense d}) := by
  rw [isOpen_iff]
  refine ⟨?_, fun y hy hyD ↦ ?_⟩
  · by_cases hxD : x.toBase ∈ sigCantSelfDense κ
    · have hEq : ofDense (κ := κ) (E := E) ⁻¹'
          insert x {q | ∃ d : sigCantSelfDense κ, d.val ∈ V ∧ q = ofDense d} =
          Subtype.val ⁻¹' V := by
        ext d
        simp only [mem_preimage, mem_insert_iff, mem_ofPred_eq]
        constructor
        · rintro (hEq | ⟨d', hd', hEq⟩)
          · have hEq' : d.val = x.toBase := congrArg toBase hEq
            exact hEq'.symm ▸ hxV
          · have hEq' : d = d' := ofDense_injective hEq
            exact hEq' ▸ hd'
        · intro hdV; exact Or.inr ⟨d, hdV, rfl⟩
      rw [hEq]; exact hV.preimage continuous_subtypeVal
    · have hEq : ofDense (κ := κ) (E := E) ⁻¹'
          insert x {q | ∃ d : sigCantSelfDense κ, d.val ∈ V ∧ q = ofDense d} =
          Subtype.val ⁻¹' V := by
        ext d
        simp only [mem_preimage, mem_insert_iff, mem_ofPred_eq]
        constructor
        · rintro (hEq | ⟨d', hd', hEq⟩)
          · exfalso; exact hxD (congrArg toBase hEq ▸ d.property)
          · have hEq' : d = d' := ofDense_injective hEq
            exact hEq' ▸ hd'
        · intro hdV; exact Or.inr ⟨d, hdV, rfl⟩
      rw [hEq]; exact hV.preimage continuous_subtypeVal
  · rcases hy with rfl | ⟨d, _, rfl⟩
    · exact ⟨V, hV, hxV, fun d hdV ↦ Or.inr ⟨d, hdV, rfl⟩⟩
    · exact absurd d.property hyD

/-- Homeomorphism `sigCantSelfDense κ ≃ₜ range ofDense`. -/
noncomputable def denseHomeomorph :
    sigCantSelfDense κ ≃ₜ range (ofDense (κ := κ) (E := E)) where
  toFun d := ⟨ofDense d, ⟨d, rfl⟩⟩
  invFun q := q.property.choose
  left_inv d := ofDense_injective
    (⟨ofDense d, ⟨d, rfl⟩⟩ : range (ofDense (κ := κ) (E := E))).property.choose_spec
  right_inv q := Subtype.ext q.property.choose_spec
  continuous_toFun := by
    rw [continuous_induced_rng, continuous_def]
    intro U hU
    exact (isOpen_iff.mp hU).1
  continuous_invFun := by
    rw [continuous_induced_rng, continuous_def]
    intro V hV
    rw [isOpen_induced_iff]
    refine ⟨ofDense '' (Subtype.val ⁻¹' V), ?_, ?_⟩
    · rw [isOpen_iff]
      refine ⟨?_, fun x hx hxD ↦ ?_⟩
      · have hEq : ofDense (κ := κ) (E := E) ⁻¹' (ofDense '' (Subtype.val ⁻¹' V)) =
            Subtype.val ⁻¹' V := by
          ext d; simp only [mem_preimage, mem_image]
          exact ⟨fun ⟨d', hd', hEq⟩ ↦ ofDense_injective hEq ▸ hd', fun hd ↦ ⟨d, hd, rfl⟩⟩
        rw [hEq]; exact hV.preimage continuous_subtypeVal
      · rcases hx with ⟨d, _, rfl⟩
        exact absurd d.property hxD
    · ext ⟨q, hq⟩
      simp only [mem_preimage, mem_image]
      constructor
      · rintro ⟨d, hdV, hEq⟩
        have hdEq : hq.choose = d := ofDense_injective (hq.choose_spec.trans hEq.symm)
        change hq.choose.val ∈ V
        rw [hdEq]; exact hdV
      · intro hchoose
        exact ⟨hq.choose, hchoose, hq.choose_spec⟩

theorem dense_range_ofDense : Dense (range (ofDense (κ := κ) (E := E))) := by
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hxU⟩
  by_cases hxD : x.toBase ∈ sigCantSelfDense κ
  · have hEq : x = ofDense ⟨x.toBase, hxD⟩ := toBase_injective rfl
    exact ⟨ofDense ⟨x.toBase, hxD⟩, hEq ▸ hxU, ⟨⟨x.toBase, hxD⟩, rfl⟩⟩
  · obtain ⟨V, hV, hxV, hsub⟩ := (isOpen_iff.mp hU).2 x hxU hxD
    obtain ⟨d, hdV, hdD⟩ := dense_iff_inter_open.mp (sigCantSelfDense_dense κ) V hV ⟨x.toBase, hxV⟩
    exact ⟨ofDense ⟨d, hdD⟩, hsub ⟨d, hdD⟩ hdV, ⟨⟨d, hdD⟩, rfl⟩⟩

theorem infinite {μ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hκμ : κ ≤ μ)
    (hEcard : #E = μ) : Infinite (KatetovDenseSubAux κ E) := by
  have : Infinite E := by
    rw [← Cardinal.aleph0_le_mk_iff, hEcard]; exact hκ.trans hκμ
  exact Infinite.of_injective
    (fun e : E ↦ (⟨e.val, Or.inr e.property⟩ : KatetovDenseSubAux κ E))
    fun _ _ h ↦ Subtype.ext (congrArg toBase h)

theorem card_eq {μ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hκμ : κ ≤ μ)
    (hEcard : #E = μ) : card (KatetovDenseSubAux κ E) = μ := by
  have : Infinite (KatetovDenseSubAux κ E) := infinite hκ hκμ hEcard
  rw [card_eq_mk]
  have e : KatetovDenseSubAux κ E ≃ (sigCantSelfDense κ ∪ E : Set _) :=
    ⟨fun x ↦ ⟨x.toBase, x.mem⟩, fun x ↦ ⟨x.val, x.property⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e]
  refine le_antisymm ?_ ?_
  · calc
      #(sigCantSelfDense κ ∪ E : Set _) ≤ #(sigCantSelfDense κ) + #E := Cardinal.mk_union_le _ _
      _ ≤ κ + μ := add_le_add (sigCantSelfDense_mk_le hκ) hEcard.le
      _ = μ := (Cardinal.add_eq_max hκ).trans (max_eq_right hκμ)
  · rw [← hEcard]
    exact Cardinal.mk_le_mk_of_subset subset_union_right

theorem cellularity_eq (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    cellularity (KatetovDenseSubAux κ E) = (ℵ₀ : Cardinal.{0}) := by
  rw [← cellularity_dense_subtype (dense_range_ofDense (κ := κ) (E := E)),
    ← cellularity_homeomorph (denseHomeomorph (κ := κ) (E := E)),
    cellularity_dense_subtype (sigCantSelfDense_dense κ)]
  exact congrFun (classicSixVec_sigmaZero_prod_cantor hκ le_rfl (Cardinal.cantor κ).le) 0

theorem density_eq (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    density (KatetovDenseSubAux κ E) = κ := by
  refine le_antisymm ?_ ?_
  · have hmk : #(range (ofDense (κ := κ) (E := E))) ≤ κ :=
      Cardinal.mk_range_le.trans (sigCantSelfDense_mk_le hκ)
    exact (density_le_of_dense dense_range_ofDense).trans (max_le hκ hmk)
  · obtain ⟨A, hA, hAcard⟩ := exists_dense_mk_le_density (KatetovDenseSubAux κ E)
    have hAdense : Dense (toBase '' A) := by
      rw [dense_iff_inter_open]
      intro V hV hVne
      obtain ⟨d, hdV, hdD⟩ := dense_iff_inter_open.mp (sigCantSelfDense_dense κ) V hV hVne
      obtain ⟨x, hxV, hxA⟩ := dense_iff_inter_open.mp hA (toBase ⁻¹' V)
        (hV.preimage continuous_toBase) ⟨ofDense ⟨d, hdD⟩, hdV⟩
      exact ⟨x.toBase, hxV, ⟨x, hxA, rfl⟩⟩
    have hdBase : density (SigmaZero κ × CantorCube κ) = κ :=
      congrFun (classicSixVec_sigmaZero_prod_cantor hκ le_rfl (Cardinal.cantor κ).le) 1
    calc
      κ = density (SigmaZero κ × CantorCube κ) := hdBase.symm
      _ ≤ max (ℵ₀ : Cardinal.{0}) #(toBase '' A) := density_le_of_dense hAdense
      _ ≤ max (ℵ₀ : Cardinal.{0}) #A := max_le_max_left _ Cardinal.mk_image_le
      _ ≤ density (KatetovDenseSubAux κ E) :=
        max_le (aleph0_le_density _) hAcard

theorem lindelofDegree_eq {μ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hκμ : κ ≤ μ)
    (hEdisj : Disjoint E (sigCantSelfDense κ)) (hEcard : #E = μ) :
    lindelofDegree (KatetovDenseSubAux κ E) = μ := by
  have : Infinite (KatetovDenseSubAux κ E) := infinite hκ hκμ hEcard
  refine le_antisymm ((lindelofDegree_le_card _).trans (card_eq hκ hκμ hEcard).le) ?_
  let cov : E → Set (KatetovDenseSubAux κ E) := fun e ↦
    insert ⟨e.val, Or.inr e.property⟩ (range (ofDense (κ := κ) (E := E)))
  let 𝒰 : Set (Set (KatetovDenseSubAux κ E)) := insert (range ofDense) (range cov)
  have h𝒰open : ∀ U ∈ 𝒰, IsOpen U := by
    rintro U (rfl | ⟨e, rfl⟩)
    · exact isOpen_range_ofDense
    · have hEq : cov e = insert ⟨e.val, Or.inr e.property⟩
          {q : KatetovDenseSubAux κ E | ∃ d : sigCantSelfDense κ,
            d.val ∈ (Set.univ : Set _) ∧ q = ofDense d} := by
        ext q
        simp only [cov, mem_insert_iff, mem_range, mem_ofPred_eq, mem_univ, true_and]
        exact or_congr_right (exists_congr fun _ ↦ eq_comm)
      rw [hEq]
      exact isOpen_insert_ofDense ⟨e.val, Or.inr e.property⟩ Set.univ isOpen_univ trivial
  have h𝒰cov : ⋃₀ 𝒰 = Set.univ := by
    ext x; simp only [mem_sUnion, mem_univ, iff_true]
    rcases x.mem with hxD | hxE
    · exact ⟨range ofDense, mem_insert _ _, ⟨⟨x.toBase, hxD⟩, toBase_injective rfl⟩⟩
    · exact ⟨cov ⟨x.toBase, hxE⟩, Or.inr ⟨⟨x.toBase, hxE⟩, rfl⟩,
        mem_insert_iff.mpr (Or.inl (toBase_injective rfl))⟩
  obtain ⟨𝒱, h𝒱sub, h𝒱card, h𝒱cov⟩ := exists_subcover_mk_le_lindelofDegree h𝒰open h𝒰cov
  have hcov_in : ∀ e : E, cov e ∈ 𝒱 := by
    intro e
    rcases mem_sUnion.mp
        (h𝒱cov.symm ▸ mem_univ (⟨e.val, Or.inr e.property⟩ : KatetovDenseSubAux κ E))
      with ⟨V, hV𝒱, heV⟩
    rcases h𝒱sub hV𝒱 with rfl | ⟨e', rfl⟩
    · rcases heV with ⟨d, hdEq⟩
      have hdVal : d.val = e.val := congrArg toBase hdEq
      exact absurd (hdVal ▸ d.property) (Set.disjoint_left.mp hEdisj e.property)
    · rcases heV with hEq | ⟨d, hdEq⟩
      · have heEq : e = e' := Subtype.ext (congrArg toBase hEq)
        exact heEq ▸ hV𝒱
      · have hdVal : d.val = e.val := congrArg toBase hdEq
        exact absurd (hdVal ▸ d.property) (Set.disjoint_left.mp hEdisj e.property)
  have hinj : Injective (fun e : E ↦ (⟨cov e, hcov_in e⟩ : 𝒱)) := by
    intro e₁ e₂ h
    have hEq : cov e₁ = cov e₂ := congrArg Subtype.val h
    have hmem : (⟨e₁.val, Or.inr e₁.property⟩ : KatetovDenseSubAux κ E) ∈ cov e₂ :=
      hEq ▸ mem_insert _ _
    rcases hmem with hpt | ⟨d, hdEq⟩
    · exact Subtype.ext (congrArg toBase hpt)
    · have hdVal : d.val = e₁.val := congrArg toBase hdEq
      exact absurd (hdVal ▸ d.property) (Set.disjoint_left.mp hEdisj e₁.property)
  rw [← hEcard]
  exact (Cardinal.mk_le_of_injective hinj).trans h𝒱card

theorem character_eq (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    character (KatetovDenseSubAux κ E) = κ := by
  have hwBase : weight (SigmaZero κ × CantorCube κ) = κ :=
    congrFun (classicSixVec_sigmaZero_prod_cantor hκ le_rfl (Cardinal.cantor κ).le) 2
  obtain ⟨ℬ, hℬbasis, hℬcard⟩ := exists_basis_mk_le_weight (SigmaZero κ × CantorCube κ)
  have hℬle : #ℬ ≤ κ := hℬcard.trans hwBase.le
  refine le_antisymm ?_ ?_
  · rw [character_le_iff hκ]
    intro x
    let ℬx : Set (Set (KatetovDenseSubAux κ E)) :=
      {W | ∃ b ∈ ℬ, x.toBase ∈ b ∧
        W = insert x {q | ∃ d : sigCantSelfDense κ, d.val ∈ b ∧ q = ofDense d}}
    refine ⟨ℬx, ?_, ?_, ?_⟩
    · rintro _ ⟨b, hbℬ, hxb, rfl⟩
      exact ⟨isOpen_insert_ofDense x b (hℬbasis.isOpen hbℬ) hxb, mem_insert _ _⟩
    · intro U hU hxU
      by_cases hxD : x.toBase ∈ sigCantSelfDense κ
      · have hxEq : x = ofDense ⟨x.toBase, hxD⟩ := toBase_injective rfl
        have hopenD : IsOpen (ofDense (κ := κ) (E := E) ⁻¹' U) := (isOpen_iff.mp hU).1
        rcases isOpen_induced_iff.mp hopenD with ⟨V, hV, hVeq⟩
        have hxV : x.toBase ∈ V := by
          have hmem : (⟨x.toBase, hxD⟩ : sigCantSelfDense κ) ∈
              ofDense (κ := κ) (E := E) ⁻¹' U := by
            change ofDense (κ := κ) (E := E) ⟨x.toBase, hxD⟩ ∈ U
            rw [← hxEq]; exact hxU
          rw [← hVeq] at hmem; exact hmem
        obtain ⟨b, hbℬ, hxb, hbV⟩ := hℬbasis.mem_nhds_iff.mp (hV.mem_nhds hxV)
        refine ⟨insert x {q | ∃ d : sigCantSelfDense κ, d.val ∈ b ∧ q = ofDense d},
          ⟨b, hbℬ, hxb, rfl⟩, ?_⟩
        rintro q (rfl | ⟨d, hdb, rfl⟩)
        · exact hxU
        · have hdV : d ∈ (Subtype.val ⁻¹' V : Set (sigCantSelfDense κ)) := hbV hdb
          rw [hVeq] at hdV; exact hdV
      · obtain ⟨V, hV, hxV, hsub⟩ := (isOpen_iff.mp hU).2 x hxU hxD
        obtain ⟨b, hbℬ, hxb, hbV⟩ := hℬbasis.mem_nhds_iff.mp (hV.mem_nhds hxV)
        refine ⟨insert x {q | ∃ d : sigCantSelfDense κ, d.val ∈ b ∧ q = ofDense d},
          ⟨b, hbℬ, hxb, rfl⟩, ?_⟩
        rintro q (rfl | ⟨d, hdb, rfl⟩)
        · exact hxU
        · exact hsub d (hbV hdb)
    · let φ : {b : ℬ // x.toBase ∈ b.val} → ℬx := fun b ↦
        ⟨insert x {q | ∃ d : sigCantSelfDense κ, d.val ∈ b.val.val ∧ q = ofDense d},
          ⟨b.val.val, b.val.property, b.property, rfl⟩⟩
      have hsurj : Surjective φ := by
        rintro ⟨W, b, hbℬ, hxb, rfl⟩
        exact ⟨⟨⟨b, hbℬ⟩, hxb⟩, rfl⟩
      exact (Cardinal.mk_le_of_surjective hsurj).trans ((Cardinal.mk_subtype_le _).trans hℬle)
  · -- Lower bound: pick any `d₀ ∈ sigCantSelfDense κ`; `localCharacter (ofDense d₀) ≥ κ`.
    have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
    have : Infinite (CantorCube κ) := CantorCube.infinite hκ
    obtain ⟨d₀, hd₀⟩ := (sigCantSelfDense_dense κ).nonempty
    let x₀ : KatetovDenseSubAux κ E := ofDense ⟨d₀, hd₀⟩
    obtain ⟨𝒩, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter x₀
    have hcyl : ∀ u : 𝒩, ∃ F : Finset κ.out,
        ∃ U₀ : Set (SigmaZero κ), IsOpen U₀ ∧ d₀.1 ∈ U₀ ∧
        ∀ d : sigCantSelfDense κ, d.val.1 ∈ U₀ → (∀ i ∈ F, d.val.2 i = d₀.2 i) →
          ofDense d ∈ u.val := by
      intro u
      have huOpen : IsOpen (ofDense (κ := κ) (E := E) ⁻¹' u.val) :=
        (isOpen_iff.mp (hopen u.val u.property).1).1
      rcases isOpen_induced_iff.mp huOpen with ⟨V, hVopen, hVeq⟩
      have hd₀V : d₀ ∈ V := by
        have hmem : (⟨d₀, hd₀⟩ : sigCantSelfDense κ) ∈ ofDense (κ := κ) (E := E) ⁻¹' u.val :=
          (hopen u.val u.property).2
        rw [← hVeq] at hmem; exact hmem
      obtain ⟨U₀, W₀, hU₀, hW₀, hd₀1, hd₀2, hprod⟩ :=
        isOpen_prod_iff.mp hVopen d₀.1 d₀.2 hd₀V
      obtain ⟨F, t, ht, hFsub⟩ := isOpen_pi_iff.mp hW₀ d₀.2 hd₀2
      refine ⟨F, U₀, hU₀, hd₀1, fun d hd1 hd2 ↦ ?_⟩
      have hdV : d.val ∈ V := hprod ⟨hd1, hFsub fun i hi ↦ (hd2 i hi) ▸ (ht i hi).2⟩
      have hdpre : d ∈ Subtype.val ⁻¹' V := hdV
      rw [hVeq] at hdpre; exact hdpre
    choose F U₀ hU₀open hd₀U₀ hFsub using hcyl
    have hcov : (Set.univ : Set κ.out) ⊆ ⋃ u : 𝒩, (F u : Set κ.out) := by
      intro i _
      let W : Set (KatetovDenseSubAux κ E) := toBase ⁻¹' {p | p.2 i = d₀.2 i}
      have hWopen : IsOpen W :=
        ((isOpen_discrete ({d₀.2 i} : Set Bool)).preimage
          ((continuous_apply i).comp continuous_snd)).preimage continuous_toBase
      obtain ⟨u, hu𝒩, huW⟩ := hbase W hWopen rfl
      refine mem_iUnion.mpr ⟨⟨u, hu𝒩⟩, ?_⟩
      by_contra hiF
      classical
      let f₁ : CantorCube κ := Function.update d₀.2 i (!d₀.2 i)
      let cyl : Set (SigmaZero κ × CantorCube κ) :=
        U₀ ⟨u, hu𝒩⟩ ×ˢ {f : CantorCube κ | (∀ j ∈ F ⟨u, hu𝒩⟩, f j = d₀.2 j) ∧ f i = !d₀.2 i}
      have hcyl_open : IsOpen cyl := by
        refine (hU₀open ⟨u, hu𝒩⟩).prod ?_
        have hEq : {f : CantorCube κ | (∀ j ∈ F ⟨u, hu𝒩⟩, f j = d₀.2 j) ∧ f i = !d₀.2 i} =
            (⋂ j ∈ F ⟨u, hu𝒩⟩, (fun f : CantorCube κ ↦ f j) ⁻¹' {d₀.2 j}) ∩
              (fun f : CantorCube κ ↦ f i) ⁻¹' {!d₀.2 i} := by
          ext f; simp
        rw [hEq]
        exact (isOpen_biInter_finset fun j _ ↦
          (isOpen_discrete _).preimage (continuous_apply j)).inter
          ((isOpen_discrete _).preimage (continuous_apply i))
      have hcyl_ne : cyl.Nonempty := ⟨(d₀.1, f₁), hd₀U₀ ⟨u, hu𝒩⟩,
        fun j hj ↦ Function.update_of_ne (fun hji : j = i ↦ hiF (hji ▸ hj)) (!d₀.2 i) d₀.2,
        Function.update_self i (!d₀.2 i) d₀.2⟩
      obtain ⟨d, hdCyl, hdD⟩ :=
        dense_iff_inter_open.mp (sigCantSelfDense_dense κ) cyl hcyl_open hcyl_ne
      have hdu : ofDense (E := E) ⟨d, hdD⟩ ∈ u := hFsub ⟨u, hu𝒩⟩ ⟨d, hdD⟩ hdCyl.1 hdCyl.2.1
      have hbad : d.2 i = d₀.2 i := huW hdu
      rw [hdCyl.2.2] at hbad
      cases h : d₀.2 i <;> rw [h] at hbad <;> cases hbad
    have hle : κ ≤ #𝒩 * (ℵ₀ : Cardinal.{0}) := by
      calc
        κ = #(Set.univ : Set κ.out) := by rw [Cardinal.mk_univ, Cardinal.mk_out]
        _ ≤ #(⋃ u : 𝒩, (F u : Set κ.out)) := Cardinal.mk_le_mk_of_subset hcov
        _ ≤ Cardinal.sum (fun u : 𝒩 ↦ #(F u : Set κ.out)) := Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _ : 𝒩 ↦ (ℵ₀ : Cardinal.{0})) :=
          Cardinal.sum_le_sum _ _ fun u ↦ (Cardinal.lt_aleph0_of_finite _).le
        _ = #𝒩 * (ℵ₀ : Cardinal.{0}) := by
          rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
    calc
      κ ≤ #𝒩 * (ℵ₀ : Cardinal.{0}) := hle
      _ ≤ character (KatetovDenseSubAux κ E) * (ℵ₀ : Cardinal.{0}) :=
        mul_le_mul' (hcard.symm ▸ localCharacter_le_character x₀) le_rfl
      _ = character (KatetovDenseSubAux κ E) :=
        (Cardinal.mul_eq_max (aleph0_le_character _) le_rfl).trans
          (max_eq_left (aleph0_le_character _))

theorem weight_eq {μ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hκμ : κ ≤ μ)
    (hEdisj : Disjoint E (sigCantSelfDense κ)) (hEcard : #E = μ) :
    weight (KatetovDenseSubAux κ E) = μ := by
  refine le_antisymm ?_ ((lindelofDegree_eq hκ hκμ hEdisj hEcard).ge.trans
    (lindelofDegree_le_weight _))
  calc
    weight (KatetovDenseSubAux κ E)
        ≤ max (card (KatetovDenseSubAux κ E)) (character (KatetovDenseSubAux κ E)) :=
      weight_le_max_card_character _
    _ = max μ κ := by rw [card_eq hκ hκμ hEcard, character_eq hκ]
    _ = μ := max_eq_left hκμ

end KatetovDenseSubAux

/-- Chosen complement subset `E ⊆ (SigmaZero κ × CantorCube κ) \ sigCantSelfDense κ` of
cardinality `μ` when `ℵ₀ ≤ κ ≤ μ ≤ 2 ^ κ`. -/
noncomputable def katetovSubSet (κ μ : Cardinal.{0}) :
    Set (SigmaZero κ × CantorCube κ) :=
  if h : (ℵ₀ : Cardinal.{0}) ≤ κ ∧ μ ≤ (2 : Cardinal.{0}) ^ κ then
    (exists_compl_subset_mk_eq h.1 h.2).choose
  else ∅

theorem katetovSubSet_spec {κ μ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hμ : μ ≤ (2 : Cardinal.{0}) ^ κ) :
    Disjoint (katetovSubSet κ μ) (sigCantSelfDense κ) ∧ #(katetovSubSet κ μ) = μ := by
  unfold katetovSubSet
  rw [dite_eq_left (⟨hκ, hμ⟩ : (ℵ₀ : Cardinal.{0}) ≤ κ ∧ μ ≤ (2 : Cardinal.{0}) ^ κ)]
  exact (exists_compl_subset_mk_eq hκ hμ).choose_spec

/-- `KatetovDenseSub κ μ` realizes `(ℵ₀, κ, μ, μ, κ, μ)` in pure ZFC for any
`ℵ₀ ≤ κ ≤ μ ≤ 2 ^ κ`. -/
abbrev KatetovDenseSub (κ μ : Cardinal.{0}) : Type :=
  KatetovDenseSubAux κ (katetovSubSet κ μ)

theorem KatetovDenseSub.infinite {κ μ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hκμ : κ ≤ μ) (hμ : μ ≤ (2 : Cardinal.{0}) ^ κ) : Infinite (KatetovDenseSub κ μ) :=
  KatetovDenseSubAux.infinite hκ hκμ (katetovSubSet_spec hκ hμ).2

/-- Exact Classic Six vector of `KatetovDenseSub κ μ` in pure ZFC. -/
theorem classicSixVec_katetovDenseSub {κ μ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hκμ : κ ≤ μ) (hμ : μ ≤ (2 : Cardinal.{0}) ^ κ) :
    classicSixVec (KatetovDenseSub κ μ) = ![(ℵ₀ : Cardinal.{0}), κ, μ, μ, κ, μ] := by
  have ⟨hdisj, hcard⟩ := katetovSubSet_spec hκ hμ
  ext i; fin_cases i
  · exact KatetovDenseSubAux.cellularity_eq hκ
  · exact KatetovDenseSubAux.density_eq hκ
  · exact KatetovDenseSubAux.weight_eq hκ hκμ hdisj hcard
  · exact KatetovDenseSubAux.lindelofDegree_eq hκ hκμ hdisj hcard
  · exact KatetovDenseSubAux.character_eq hκ
  · exact KatetovDenseSubAux.card_eq hκ hκμ hcard

/-- `IndepTailApex (DenseOnePoint κ ⊕ KatetovDenseSub κ κ)` realizes
`(ℵ₀, κ, 2 ^ (2 ^ κ), κ, 2 ^ (2 ^ κ), 2 ^ κ)` in pure ZFC for any `κ ≥ ℵ₀`. -/
noncomputable def denseOnePointSumKatetovWitness {κ : Cardinal.{0}}
    (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    DiscreteWitness (DenseOnePoint κ ⊕ KatetovDenseSub κ κ) := by
  have : Infinite (KatetovDenseSub κ κ) :=
    KatetovDenseSub.infinite hκ le_rfl (Cardinal.cantor κ).le
  refine (DenseOnePoint.discreteWitness hκ).sumInl ?_
  rw [DenseOnePoint.card_eq hκ,
    show card (KatetovDenseSub κ κ) = κ from
      congrFun (classicSixVec_katetovDenseSub hκ le_rfl (Cardinal.cantor κ).le) 5]
  exact (Cardinal.cantor κ).le

theorem classicSixVec_indepTailApex_denseOnePoint_sum_katetov {κ : Cardinal.{0}}
    (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    classicSixVec (IndepTailApex (DenseOnePoint κ ⊕ KatetovDenseSub κ κ)
        (denseOnePointSumKatetovWitness hκ)) =
      ![(ℵ₀ : Cardinal.{0}), κ, (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ), κ,
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ), (2 : Cardinal.{0}) ^ κ] := by
  rw [classicSixVec_indepTailApex]
  have hK := classicSixVec_katetovDenseSub hκ le_rfl (Cardinal.cantor κ).le
  have hKc : cellularity (KatetovDenseSub κ κ) = ℵ₀ := congrFun hK 0
  have hKd : density (KatetovDenseSub κ κ) = κ := congrFun hK 1
  have hKL : lindelofDegree (KatetovDenseSub κ κ) = κ := congrFun hK 3
  have hKX : card (KatetovDenseSub κ κ) = κ := congrFun hK 5
  have hc : cellularity (DenseOnePoint κ ⊕ KatetovDenseSub κ κ) = ℵ₀ := by
    have hsum := classicSixVec_sum (DenseOnePoint κ) (KatetovDenseSub κ κ) 0
    simp only [classicSixVec] at hsum
    rw [hsum, DenseOnePoint.cellularity_eq, hKc, max_self]
  have hd : density (DenseOnePoint κ ⊕ KatetovDenseSub κ κ) = κ := by
    have hsum := classicSixVec_sum (DenseOnePoint κ) (KatetovDenseSub κ κ) 1
    simp only [classicSixVec] at hsum
    rw [hsum, hKd, max_eq_right (DenseOnePoint.density_le hκ)]
  have hL : lindelofDegree (DenseOnePoint κ ⊕ KatetovDenseSub κ κ) = κ := by
    have hsum := classicSixVec_sum (DenseOnePoint κ) (KatetovDenseSub κ κ) 3
    simp only [classicSixVec] at hsum
    rw [hsum, hKL, max_eq_right (DenseOnePoint.lindelofDegree_le hκ)]
  have hX : card (DenseOnePoint κ ⊕ KatetovDenseSub κ κ) = (2 : Cardinal.{0}) ^ κ := by
    have hsum := classicSixVec_sum (DenseOnePoint κ) (KatetovDenseSub κ κ) 5
    simp only [classicSixVec] at hsum
    rw [hsum, DenseOnePoint.card_eq hκ, hKX, max_eq_left (Cardinal.cantor κ).le]
  ext i; fin_cases i <;> simp [hc, hd, hL, hX]

end TopologyByExample.Cardinals

end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.BranchCube
section _Consolidated_002

/-!
# A dense subspace built from initial segments of labelled branches

Use all pullbacks of finite-support functions on the levels of a binary tree.
The top level includes every finite-support function on complete branches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.BranchCube

/-- A labelled branch in the full binary tree. -/
abbrev Branch (K I : Type) := K × (I → Bool)

/-- Nodes of the tree at the given cut. -/
abbrev Node (K : Type) {I : Type} [LinearOrder I] (a : WithTop I) :=
  K × ({i : I // (i : WithTop I) < a} → Bool)

variable {K I : Type} [LinearOrder I]

/-- Restriction to a level of the tree. -/
def proj (a : WithTop I) (x : Branch K I) : Node K a :=
  (x.1, fun i ↦ x.2 i)

/-- Finite-support points of a binary cube. -/
def finSupp (J : Type) : Set (J → Bool) := {f | {i | f i = true}.Finite}

/-- The pullbacks from one level. -/
def level (K : Type) (a : WithTop I) : Set (Branch K I → Bool) :=
  (fun f ↦ f ∘ proj a) '' finSupp (Node K a)

/-- Include all levels, including the full branches. -/
def carrier (K I : Type) [LinearOrder I] : Set (Branch K I → Bool) :=
  ⋃ a : WithTop I, level K a

/-- A projection never identifies branches that were distinct at a lower level. -/
theorem proj_eq_of_le {a b : WithTop I} (hab : a ≤ b) {x y : Branch K I}
    (h : proj b x = proj b y) : proj a x = proj a y := by
  have hfst := congrArg Prod.fst h
  refine Prod.ext hfst ?_
  exact funext fun i ↦ congrFun (congrArg Prod.snd h) ⟨i.val, i.property.trans_le hab⟩

/-- At the top level all branches are separated. -/
theorem proj_top_injective : Function.Injective (proj (K := K) (⊤ : WithTop I)) := by
  intro x y h
  have hfst := congrArg Prod.fst h
  refine Prod.ext hfst ?_
  exact funext fun i ↦ congrFun (congrArg Prod.snd h) ⟨i, WithTop.coe_lt_top _⟩

/-- The top level contains the full finite-support subspace. -/
theorem finSupp_subset : finSupp (Branch K I) ⊆ carrier K I := by
  classical
  intro f hf
  let s := {x | f x = true}
  let p := proj (K := K) (⊤ : WithTop I)
  refine mem_iUnion.mpr ⟨⊤, (fun y ↦ decide (y ∈ p '' s)), ?_, ?_⟩
  · simpa only [finSupp, mem_ofPred_eq, decide_eq_true_eq, ofPred_mem_eq] using
      (show s.Finite from hf).image p
  · funext x
    simp [p, s, Function.comp, proj_top_injective.eq_iff]

end TopologyByExample.Cardinals.BranchCube

end

end _Consolidated_002

-- Source: TopologyByExample.Cardinals.BranchCubeLindelof
section _Consolidated_003

/-!
# The labelled branch space is Lindelöf

Use induction on the cut to cover the union of all levels up to that cut.
A countable cover of the last level by basic cylinders mentions only countably
many branches. For each pair separated at the cut with equal labels, mark
one coordinate where they differ. Induction handles the initial segments
through the marked coordinates. On the remaining levels the named branches
induce the same partition as at the last level, so the cylinders still cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.BranchCube

variable {K I J : Type} [LinearOrder I]

/-- Reindex the finite-support points of a cardinal cube to any given index set. -/
theorem isSigmaCompact_finSupp (J : Type) : IsSigmaCompact (finSupp J) := by
  let e : (#J).out ≃ J := Cardinal.outMkEquiv
  let F : SigmaZero (#J) → J → Bool := fun x j ↦ x.val (e.symm j)
  have hF : Continuous F := continuous_pi fun j ↦
    (continuous_apply (e.symm j)).comp continuous_subtypeVal
  have hr : range F = finSupp J := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      exact y.property.preimage e.symm.injective.injOn
    · intro hx
      have hf : {j | x j = true}.Finite := hx
      refine ⟨⟨x ∘ e, hf.preimage e.injective.injOn⟩, ?_⟩
      funext i
      simp [F]
  rw [← hr]
  exact isSigmaCompact_range hF

/-- A level is the continuous image of its finite-support cube. -/
theorem isSigmaCompact_level (K : Type) (a : WithTop I) : IsSigmaCompact (level K a) :=
  (isSigmaCompact_finSupp (Node K a)).image
    (continuous_pi fun x ↦ continuous_apply (proj a x))

/-- A countable family of basic cylinders refining a cover mentions only countably
many coordinates. Consequently it covers all points agreeing on those coordinates
with some point of the given Lindelöf set. -/
theorem cover_on_coordinates {ι : Type} {s : Set (J → Bool)} (hs : IsLindelof s)
    (U : ι → Set (J → Bool)) (hU : ∀ i, IsOpen (U i)) (hcov : s ⊆ ⋃ i, U i) :
    ∃ t : Set ι, t.Countable ∧ ∃ S : Set J, S.Countable ∧
      ∀ x ∈ s, ∀ y, EqOn y x S → y ∈ ⋃ i ∈ t, U i := by
  have hcyl (x : s) : ∃ (i : ι) (F : Finset J), ∀ y, EqOn y x.val (F : Set J) → y ∈ U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov x.property)
    obtain ⟨F, V, hV, hsub⟩ := isOpen_pi_iff.mp (hU i) x.val hi
    refine ⟨i, F, fun y hy ↦ hsub fun j hj ↦ ?_⟩
    rw [hy hj]
    exact (hV j hj).2
  choose i F hF using hcyl
  let C (x : s) := ⋂ j ∈ F x, {y : J → Bool | y j = x.val j}
  have hop (x : s) : IsOpen (C x) := isOpen_biInter_finset fun j _ ↦
    (isOpen_discrete ({x.val j} : Set Bool)).preimage
      (show Continuous (fun y : J → Bool ↦ y j) from continuous_apply j)
  have hsub : s ⊆ ⋃ x, C x := fun x hx ↦ mem_iUnion.mpr
    ⟨⟨x, hx⟩, mem_iInter₂.mpr fun _ _ ↦ rfl⟩
  obtain ⟨T, hT, hcover⟩ := hs.elim_countable_subcover C hop hsub
  refine ⟨i '' T, hT.image _, ⋃ x ∈ T, (F x : Set J),
    hT.biUnion (fun x _ ↦ (F x).finite_toSet.countable), ?_⟩
  intro x hx y hy
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp (hcover hx)
  refine mem_biUnion (mem_image_of_mem i hz) (hF z y ?_)
  intro j hj
  exact (hy (mem_biUnion hz hj)).trans (mem_iInter₂.mp hxz j hj)

/-- For countably many branches, countably many coordinates suffice to
distinguish every pair separated by the given cut. -/
private theorem separating_cuts (a : WithTop I) {S : Set (Branch K I)} (hS : S.Countable) :
    ∃ E : Set (WithTop I), E.Countable ∧ (∀ e ∈ E, e < a) ∧
      ∀ b : WithTop I, (∀ e ∈ E, e < b) →
        ∀ x ∈ S, ∀ y ∈ S, proj b x = proj b y → proj a x = proj a y := by
  have : Countable S := hS.to_subtype
  let P := {p : S × S // p.1.val.1 = p.2.val.1 ∧ proj a p.1.val ≠ proj a p.2.val}
  have hdiff (p : P) : ∃ i : {i : I // (i : WithTop I) < a},
      p.val.1.val.2 i ≠ p.val.2.val.2 i := by
    by_contra! h
    exact p.property.2 (Prod.ext p.property.1 (funext h))
  choose i hi using hdiff
  let cut (p : P) : WithTop I := (i p).val
  refine ⟨range cut, countable_range _, ?_, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact (i p).property
  · intro b hb x hx y hy hxy
    by_contra hne
    have hfst := congrArg Prod.fst hxy
    let p : P := ⟨(⟨x, hx⟩, ⟨y, hy⟩), hfst, hne⟩
    exact hi p (congrFun (congrArg Prod.snd hxy) ⟨(i p).val, hb _ (mem_range_self p)⟩)

/-- If two cuts induce the same partition on the named branches, any point
from the earlier level can be matched on those branches at the later level. -/
private theorem match_on {a b : WithTop I} (hba : b ≤ a) {S : Set (Branch K I)}
    (hpart : ∀ x ∈ S, ∀ y ∈ S, proj b x = proj b y → proj a x = proj a y)
    {y : Branch K I → Bool} (hy : y ∈ level K b) :
    ∃ x ∈ level K a, EqOn y x S := by
  classical
  obtain ⟨f, hf, rfl⟩ := hy
  let D := proj a '' {x ∈ S | f (proj b x) = true}
  let truncate : Node K a → Node K b :=
    fun p ↦ (p.1, fun i ↦ p.2 ⟨i.val, i.property.trans_le hba⟩)
  have hD : D.Finite := by
    have him : (truncate '' D).Finite := by
      refine (show {z | f z = true}.Finite from hf).subset ?_
      rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
      exact hx.2
    apply him.of_finite_image
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ h
    exact hpart x hx.1 y hy.1 h
  let g (z : Node K a) := decide (z ∈ D)
  have hg : g ∈ finSupp (Node K a) := by
    simpa only [finSupp, mem_ofPred_eq, g, decide_eq_true_eq, ofPred_mem_eq] using hD
  refine ⟨g ∘ proj a, mem_image_of_mem _ hg, ?_⟩
  intro x hx
  change f (proj b x) = decide (proj a x ∈ D)
  apply Bool.eq_iff_iff.mpr
  rw [decide_eq_true_eq]
  constructor
  · intro h
    exact ⟨x, ⟨hx, h⟩, rfl⟩
  · rintro ⟨y, hy, heq⟩
    rw [← proj_eq_of_le hba heq]
    exact hy.2

/-- Over any well-ordered set of coordinates, the union of all levels is Lindelöf. -/
theorem lindelof (K I : Type) [LinearOrder I] [WellFoundedLT I] :
    IsLindelof (carrier K I) := by
  let A (a : WithTop I) := ⋃ b ≤ a, level K b
  suffices hall : ∀ a, IsLindelof (A a) by simpa [carrier, A] using hall ⊤
  intro a
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    apply isLindelof_of_countable_subcover
    intro ι U hU hcov
    have hlast : level K a ⊆ A a := fun _ hy ↦ mem_iUnion₂.mpr ⟨a, le_rfl, hy⟩
    obtain ⟨t, ht, S, hS, htS⟩ := cover_on_coordinates
      (isSigmaCompact_level K a).isLindelof U hU (hlast.trans hcov)
    obtain ⟨E, hE, hlt, hpart⟩ := separating_cuts a hS
    have hprev : IsLindelof (⋃ e ∈ E, A e) :=
      hE.isLindelof_biUnion fun e he ↦ ih e (hlt e he)
    have hsub : (⋃ e ∈ E, A e) ⊆ A a := by
      intro y hy
      obtain ⟨e, he, hye⟩ := mem_iUnion₂.mp hy
      obtain ⟨b, hbe, hyb⟩ := mem_iUnion₂.mp hye
      exact mem_iUnion₂.mpr ⟨b, hbe.trans (hlt e he).le, hyb⟩
    obtain ⟨r, hr, hrcov⟩ := hprev.elim_countable_subcover U hU (hsub.trans hcov)
    refine ⟨t ∪ r, ht.union hr, ?_⟩
    intro y hy
    obtain ⟨b, hba, hyb⟩ := mem_iUnion₂.mp hy
    by_cases hb : ∀ e ∈ E, e < b
    · obtain ⟨x, hx, hyx⟩ := match_on hba (hpart b hb) hyb
      obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (htS x hx y hyx)
      exact mem_biUnion (Or.inl hi : i ∈ t ∪ r) hyi
    · push Not at hb
      obtain ⟨e, he, hbe⟩ := hb
      have hye : y ∈ A e := mem_iUnion₂.mpr ⟨b, hbe, hyb⟩
      obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hrcov (mem_biUnion he hye))
      exact mem_biUnion (Or.inr hi : i ∈ t ∪ r) hyi

end TopologyByExample.Cardinals.BranchCube

end

end _Consolidated_003

-- Source: TopologyByExample.Cardinals.BranchCubeSize
section _Consolidated_004

/-!
# Cardinality, spread and cellularity of the labelled branch cube

Each level is bounded in size by its node set. The points supported on individual
branches form a discrete subspace. Together these yield the exact cardinality.
The whole space is dense in the ambient cube, hence has countable cellularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.BranchCube

/-- A finite-support binary function is determined by its finite support. -/
theorem mk_finSupp_le (J : Type) [Infinite J] : #(finSupp J) ≤ #J := by
  classical
  let S : finSupp J → Finset J := fun f ↦ f.property.toFinset
  refine le_trans ?_ (mk_finset_of_infinite J).le
  apply mk_le_of_injective (f := S)
  intro f g h
  apply Subtype.ext
  funext i
  have he : i ∈ S f ↔ i ∈ S g := by rw [h]
  apply Bool.eq_iff_iff.mpr
  exact f.property.mem_toFinset.symm.trans (he.trans g.property.mem_toFinset)

/-- A level has at most as many points as nodes, for an infinite label set. -/
theorem mk_level_le (K : Type) {I : Type} [LinearOrder I] (a : WithTop I) (hk : ℵ₀ ≤ #K) :
    #(level K a) ≤ #(Node K a) := by
  have : Infinite K := aleph0_le_mk_iff.mp hk
  exact mk_image_le.trans (mk_finSupp_le (Node K a))

/-- Every node lies on a full branch. -/
theorem proj_surjective (K : Type) {I : Type} [LinearOrder I] (a : WithTop I) :
    Function.Surjective (proj (K := K) a) := by
  rintro ⟨k, f⟩
  refine ⟨(k, fun i ↦ if h : (i : WithTop I) < a then f ⟨i, h⟩ else false), ?_⟩
  exact Prod.ext rfl (funext fun i ↦ dite_eq_left i.property)

/-- The label does not increase the cardinality of the branch set. -/
theorem mk_branch (K I : Type) (hk : ℵ₀ ≤ #K) (hbig : #K < 2 ^ #I) :
    #(Branch K I) = 2 ^ #I := by
  rw [Branch, mk_prod, mk_arrow, mk_bool, lift_id, lift_id, lift_id, lift_id,
    mul_eq_max hk (hk.trans hbig.le), max_eq_right hbig.le]

/-- A point supported on a single full branch. -/
noncomputable def single {K I : Type} [LinearOrder I] (x : Branch K I) : carrier K I := by
  classical
  refine ⟨fun y ↦ decide (y = x), finSupp_subset ?_⟩
  simp [finSupp]

/-- Single-branch supports distinguish all branches. -/
theorem single_injective {K I : Type} [LinearOrder I] :
    Function.Injective (single (K := K) (I := I)) := by
  intro x y h
  simpa [single] using congrFun (congrArg Subtype.val h) x

/-- Counting the levels gives an upper bound attained by the singleton supports. -/
theorem mk_carrier (K I : Type) [LinearOrder I]
    (hk : ℵ₀ ≤ #K) (hi : #I ≤ #K) (hbig : #K < 2 ^ #I) :
    #(carrier K I) = 2 ^ #I := by
  have hb := mk_branch K I hk hbig
  have hcuts : #(WithTop I) ≤ #K := by
    change #(Option I) ≤ #K
    rw [mk_option]
    exact (add_le_add hi (one_le_aleph0.trans hk)).trans_eq (add_eq_self hk)
  have hlevel (a : WithTop I) : #(level K a) ≤ 2 ^ #I :=
    (mk_level_le K a hk).trans ((mk_le_of_surjective (proj_surjective K a)).trans_eq hb)
  refine le_antisymm ?_ (hb.ge.trans (mk_le_of_injective single_injective))
  exact (mk_iUnion_le (level K)).trans
    ((mul_le_mul' (hcuts.trans hbig.le) (ciSup_le' hlevel)).trans_eq
      (mul_eq_self (hk.trans hbig.le)))

/-- The branch cube has as many points as the set of binary branches. -/
theorem card_eq (K I : Type) [LinearOrder I]
    (hk : ℵ₀ ≤ #K) (hi : #I ≤ #K) (hbig : #K < 2 ^ #I) :
    card (carrier K I) = 2 ^ #I := by
  rw [card, mk_carrier K I hk hi hbig, max_eq_right (hk.trans hbig.le)]

/-- The points supported on individual branches are separated by coordinate cylinders,
giving a discrete family of full cardinality. -/
noncomputable def discreteWitness (K I : Type) [LinearOrder I]
    (hk : ℵ₀ ≤ #K) (hi : #I ≤ #K) (hbig : #K < 2 ^ #I) :
    DiscreteWitness (carrier K I) where
  idx := Branch K I
  pt := single
  openSet x := {f : carrier K I | f.val x = true}
  isOpen_openSet x :=
    (isOpen_discrete ({true} : Set Bool)).preimage
      ((continuous_apply x : Continuous fun f : Branch K I → Bool ↦ f x).comp
        (continuous_subtypeVal : Continuous fun f : carrier K I ↦ f.val))
  mem_openSet_iff x y := by
    change (single x).val y = true ↔ x = y
    simp only [single, decide_eq_true_eq]
    exact eq_comm
  mk_idx_eq := (mk_branch K I hk hbig).trans (mk_carrier K I hk hi hbig).symm
  infinite := aleph0_le_mk_iff.mp ((hk.trans hbig.le).trans_eq (mk_carrier K I hk hi hbig).symm)

/-- Restrict a point of a cylinder to its finitely many specified coordinates. -/
theorem dense_finSupp (J : Type) : Dense (finSupp J) := by
  classical
  rw [dense_iff_inter_open]
  intro U hU ⟨f, hf⟩
  obtain ⟨s, t, ht, hsub⟩ := isOpen_pi_iff.mp hU f hf
  refine ⟨fun i ↦ if i ∈ s then f i else false, hsub ?_, ?_⟩
  · intro i hi
    simpa only [ite_eq_left (show i ∈ s from hi)] using (ht i hi).2
  · refine s.finite_toSet.subset fun i hi ↦ ?_
    by_contra h
    simp [show i ∉ s from h] at hi

/-- The carrier contains the dense finite-support subspace. -/
theorem dense_carrier (K I : Type) [LinearOrder I] : Dense (carrier K I) :=
  (dense_finSupp _).mono finSupp_subset

/-- Every branch cube inherits countable cellularity from the full Cantor cube. -/
theorem cellularity_eq (K I : Type) [LinearOrder I] : cellularity (carrier K I) = ℵ₀ := by
  let B := Branch K I
  have e : (B → Bool) ≃ₜ CantorCube (#B) :=
    Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) (Cardinal.outMkEquiv (α := B)).symm
  rw [cellularity_dense_subtype (dense_carrier K I)]
  exact (cellularity_homeomorph e).trans (CantorCube.cellularity_eq _)

end TopologyByExample.Cardinals.BranchCube

end

end _Consolidated_004

-- Source: TopologyByExample.Cardinals.BranchCubeDensity
section _Consolidated_005

/-!
# Density of the cube of labelled branches

Every finite set of branches separates at a proper level, so the proper
levels already meet every nonempty open cylinder. Conversely, a dense set
must hit every label, and each point has finite support in the labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set
open Cardinal hiding univ

namespace TopologyByExample.Cardinals.BranchCube

variable {K I : Type} [LinearOrder I]

private theorem exists_injOn_proj [NoMaxOrder I] [Nonempty I] (F : Finset (Branch K I)) :
    ∃ i : I, InjOn (proj (K := K) (i : WithTop I)) F := by
  classical
  have sep (x y : Branch K I) :
      ∃ i : I, proj (i : WithTop I) x = proj (i : WithTop I) y → x = y := by
    by_contra! h
    obtain ⟨i⟩ := ‹Nonempty I›
    have hfst := congrArg Prod.fst (h i).1
    refine (h i).2 (Prod.ext hfst (funext fun j ↦ ?_))
    obtain ⟨k, hj⟩ := exists_gt j
    exact congrFun (congrArg Prod.snd (h k).1) ⟨j, WithTop.coe_lt_coe.mpr hj⟩
  choose f hf using fun p : F × F ↦ sep p.1 p.2
  obtain ⟨i, hi⟩ := (finite_range f).bddAbove
  refine ⟨i, fun x hx y hy h ↦ ?_⟩
  let p : F × F := (⟨x, hx⟩, ⟨y, hy⟩)
  exact hf p (proj_eq_of_le (WithTop.coe_le_coe.mpr (hi (mem_range_self p))) h)

/-- Every finite pattern in the full cube is realized at some proper level. -/
theorem dense_proper_levels (K I : Type) [LinearOrder I] [NoMaxOrder I] [Nonempty I] :
    Dense (⋃ i : I, level K (i : WithTop I)) := by
  classical
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hx⟩
  obtain ⟨F, V, hV, hsub⟩ := isOpen_pi_iff.mp hU x hx
  obtain ⟨i, hi⟩ := exists_injOn_proj F
  let p := proj (K := K) (i : WithTop I)
  let s := {y ∈ (F : Set (Branch K I)) | x y = true}
  let g := fun z ↦ decide (z ∈ p '' s)
  have hfin : s.Finite := F.finite_toSet.subset fun _ h ↦ h.1
  have hg : g ∈ finSupp (Node K (i : WithTop I)) := by
    simpa only [finSupp, g, mem_ofPred_eq, decide_eq_true_eq, ofPred_mem_eq] using hfin.image p
  refine ⟨g ∘ p, hsub fun y hy ↦ ?_, mem_iUnion.mpr ⟨i, g, hg, rfl⟩⟩
  have he : g (p y) = x y := by
    rw [Bool.eq_iff_iff, show g (p y) = decide (p y ∈ p '' s) from rfl, decide_eq_true_eq]
    refine ⟨?_, fun h ↦ ⟨y, ⟨hy, h⟩, rfl⟩⟩
    rintro ⟨z, ⟨hz, hzx⟩, heq⟩
    exact hi hz hy heq ▸ hzx
  rw [Function.comp_apply, he]
  exact (hV y hy).2

/-- The cardinality of the label set bounds the density from below. -/
theorem mk_le_density (K I : Type) [LinearOrder I] : #K ≤ density (carrier K I) := by
  classical
  obtain ⟨D, hd, hD⟩ := exists_dense_mk_le_density (carrier K I)
  let b : K → Branch K I := fun k ↦ (k, fun _ ↦ false)
  let labels : D → Set K := fun d ↦ {k | d.val.val (b k) = true}
  have hfin (d : D) : (labels d).Finite := by
    rcases d with ⟨⟨f, hf⟩, hd⟩
    obtain ⟨a, ha⟩ := mem_iUnion.mp hf
    obtain ⟨g, hg, rfl⟩ := ha
    have hinj : Function.Injective (proj a ∘ b) := fun _ _ h ↦ congrArg Prod.fst h
    exact (show {y | g y = true}.Finite from hg).preimage hinj.injOn
  have hcov : ⋃ d : D, labels d = univ := by
    refine iUnion_eq_univ_iff.mpr fun k ↦ ?_
    let U : Set (carrier K I) := {f | f.val (b k) = true}
    have hc : Continuous (fun f : carrier K I ↦ f.val (b k)) :=
      (continuous_apply (b k)).comp continuous_subtypeVal
    have ho : IsOpen U := (isOpen_discrete ({true} : Set Bool)).preimage hc
    let z : Branch K I → Bool := fun y ↦ decide (y = b k)
    have hz : z ∈ finSupp (Branch K I) := by
      simpa only [finSupp, z, mem_ofPred_eq, decide_eq_true_eq, ofPred_eq_eq_singleton]
        using finite_singleton (b k)
    have hn : U.Nonempty := ⟨⟨z, finSupp_subset hz⟩, by simp [U, z]⟩
    obtain ⟨y, hy, hyD⟩ := hd.inter_open_nonempty U ho hn
    exact ⟨⟨y, hyD⟩, hy⟩
  have hle (d : D) : #(labels d) ≤ density (carrier K I) :=
    (le_aleph0_iff_set_countable.mpr (hfin d).countable).trans (aleph0_le_density _)
  calc
    #K = #(⋃ d : D, labels d) := by rw [hcov, mk_univ]
    _ ≤ #D * ⨆ d, #(labels d) := mk_iUnion_le _
    _ ≤ density (carrier K I) * density (carrier K I) := mul_le_mul' hD (ciSup_le' hle)
    _ = _ := Cardinal.mul_eq_self (aleph0_le_density _)

/-- A uniform bound on the sizes of the proper levels gives a density bound. -/
private theorem density_le_of_levels (K I : Type) [LinearOrder I] [NoMaxOrder I] [Nonempty I]
    (hk : ℵ₀ ≤ #K) (hi : #I ≤ #K)
    (hs : ∀ i : I, #(level K (i : WithTop I)) ≤ #K) :
    density (carrier K I) ≤ #K := by
  let T := ⋃ i : I, level K (i : WithTop I)
  have hT : T ⊆ carrier K I := iUnion_subset fun i ↦ subset_iUnion (level K) (i : WithTop I)
  rw [density_le_iff hk]
  refine ⟨Subtype.val ⁻¹' T, ?_, (mk_preimage_of_injective _ _ Subtype.val_injective).trans ?_⟩
  · rw [Subtype.dense_iff, image_preimage_eq_of_subset, (dense_proper_levels K I).closure_eq]
    · exact subset_univ _
    · rwa [Subtype.range_coe]
  · calc
      #T ≤ #I * ⨆ i : I, #(level K (i : WithTop I)) := mk_iUnion_le _
      _ ≤ #K * #K := mul_le_mul' hi (ciSup_le' hs)
      _ = #K := Cardinal.mul_eq_self hk

/-- With at most as many proper levels and nodes per proper level as labels,
the density equals the cardinality of the infinite label set. -/
theorem density_eq (K I : Type) [LinearOrder I] [NoMaxOrder I] [Nonempty I]
    (hk : ℵ₀ ≤ #K) (hi : #I ≤ #K)
    (hs : ∀ i : I, #(Node K (i : WithTop I)) ≤ #K) :
    density (carrier K I) = #K :=
  le_antisymm (density_le_of_levels K I hk hi fun i ↦
    (mk_level_le K (i : WithTop I) hk).trans (hs i)) (mk_le_density K I)

end TopologyByExample.Cardinals.BranchCube

end

end _Consolidated_005

-- Source: TopologyByExample.Cardinals.LargePowerApex
section _Consolidated_006

/-!
# Prescribing character at a single point

Start with countably many copies of a separable Lindelöf space of cardinality
continuum, with a discrete subset of that size. At a new point use tails of
the sequence of copies, restricted by finite intersections from an independent
family of open sets. Choosing just μ members of the family gives character μ
for every μ from the continuum through its power set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.Cardinals

namespace PartialApex

open IndepTailApex

variable {Y : Type} [TopologicalSpace Y] {w : DiscreteWitness Y}

/-- The same underlying points as the full independent-tail construction,
with a prescribed collection of tests at the apex. -/
structure Point (w : DiscreteWitness Y) (F : Set (Set w.idx)) where
  /-- The corresponding point of the full space. -/
  val : IndepTailApex Y w

variable {F : Set (Set w.idx)}

/-- A copy of the new point. -/
def top : Point w F := ⟨apex⟩

/-- The copy of a point in a numbered slice. -/
def atLevel (n : ℕ) (y : Y) : Point w F := ⟨ofPair (n, y)⟩

/-- The allowed finite tests control the tail in all sufficiently late slices. -/
instance : TopologicalSpace (Point w F) where
  IsOpen U := IsOpen (Point.mk ⁻¹' U) ∧
    (top ∈ U → ∃ (N : ℕ) (P : Finset F),
      ∀ n ≥ N, ∀ y, (∀ s ∈ P, y ∈ openIndep w s.val) → atLevel n y ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨0, ∅, fun _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    classical
    refine ⟨hU.1.inter hV.1, fun ht ↦ ?_⟩
    obtain ⟨N, P, hp⟩ := hU.2 ht.1
    obtain ⟨M, Q, hq⟩ := hV.2 ht.2
    exact ⟨max N M, P ∪ Q, fun n hn y hy ↦
      ⟨hp n ((le_max_left _ _).trans hn) y (fun s hs ↦ hy s (Finset.mem_union_left _ hs)),
       hq n ((le_max_right _ _).trans hn) y (fun s hs ↦ hy s (Finset.mem_union_right _ hs))⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ht ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hu, ht⟩ := mem_sUnion.mp ht
      obtain ⟨N, P, hp⟩ := (hS U hu).2 ht
      exact ⟨N, P, fun n hn y hy ↦ mem_sUnion.mpr ⟨U, hu, hp n hn y hy⟩⟩

theorem open_iff {U : Set (Point w F)} :
    IsOpen U ↔ IsOpen (Point.mk ⁻¹' U) ∧
      (top ∈ U → ∃ (N : ℕ) (P : Finset F),
        ∀ n ≥ N, ∀ y, (∀ s ∈ P, y ∈ openIndep w s.val) → atLevel n y ∈ U) := Iff.rfl

theorem continuous_mk : Continuous (Point.mk (w := w) (F := F)) :=
  continuous_def.mpr fun _ hu ↦ (open_iff.mp hu).1

theorem bijective_mk : Bijective (Point.mk (w := w) (F := F)) :=
  ⟨fun _ _ h ↦ congrArg Point.val h, fun x ↦ ⟨x.val, rfl⟩⟩

theorem open_slice (n : ℕ) {V : Set Y} (hv : IsOpen V) :
    IsOpen (atLevel (w := w) (F := F) n '' V) := by
  rw [open_iff]
  refine ⟨?_, ?_⟩
  · have he : atLevel (w := w) (F := F) n '' V =
        Point.mk '' ((fun y ↦ ofPair (n, y)) '' V) := by
      rw [image_image]
      rfl
    rw [he, preimage_image_eq _ bijective_mk.injective]
    exact isOpen_slice n hv
  · rintro ⟨y, -, h⟩
    exact absurd (congrArg Point.val h.symm) (apex_ne_ofPair _)

/-- A basic neighbourhood at the new point. -/
def tail (N : ℕ) (P : Finset F) : Set (Point w F) :=
  insert top {x | ∃ n ≥ N, ∃ y, (∀ s ∈ P, y ∈ openIndep w s.val) ∧ x = atLevel n y}

theorem open_tail (N : ℕ) (P : Finset F) : IsOpen (tail (w := w) N P) := by
  classical
  rw [open_iff]
  refine ⟨IndepTailApex.isOpen_iff.mpr ⟨?_, ?_⟩, fun _ ↦
    ⟨N, P, fun n hn y hy ↦ Or.inr ⟨n, hn, y, hy, rfl⟩⟩⟩
  · intro m
    have he : {y : Y | ofPair (m, y) ∈ Point.mk ⁻¹' tail (w := w) N P} =
        if N ≤ m then ⋂ s ∈ P, openIndep w s.val else ∅ := by
      ext y
      constructor
      · rintro (h | ⟨n, hn, z, hz, h⟩)
        · exact absurd (congrArg Point.val h.symm) (apex_ne_ofPair _)
        · have hpair : (m, y) = (n, z) := ofPair_injective (congrArg Point.val h)
          obtain ⟨rfl, rfl⟩ := Prod.mk.inj hpair
          rw [ite_eq_left hn]
          exact mem_iInter₂.mpr hz
      · split
        · exact fun hy ↦ Or.inr ⟨m, by assumption, y, mem_iInter₂.mp hy, rfl⟩
        · simp
    rw [he]
    split
    · exact isOpen_biInter_finset fun s _ ↦ isOpen_openIndep w s.val
    · exact isOpen_empty
  · intro _
    refine ⟨N, P.image Subtype.val, fun n hn y hy ↦
      Or.inr ⟨n, hn, y, fun s hs ↦ ?_, rfl⟩⟩
    exact mem_iInter₂.mp hy s.val (Finset.mem_image_of_mem _ hs)

private theorem separate (n : ℕ) :
    Disjoint (tail (w := w) (F := F) (n + 1) ∅) (atLevel n '' univ) := by
  rw [Set.disjoint_left]
  rintro _ (rfl | ⟨m, hm, y, -, rfl⟩) ⟨z, -, h⟩
  · exact absurd (congrArg Point.val h.symm) (apex_ne_ofPair _)
  · have hnm : n = m := congrArg Prod.fst (ofPair_injective (congrArg Point.val h))
    omega

instance [T2Space Y] : T2Space (Point w F) where
  t2 := by
    rintro ⟨⟨_ | ⟨n, y⟩⟩⟩ ⟨⟨_ | ⟨m, z⟩⟩⟩ hne
    · exact absurd rfl hne
    · exact ⟨_, _, open_tail (m + 1) ∅, open_slice m isOpen_univ,
        mem_insert _ _, ⟨z, trivial, rfl⟩, separate m⟩
    · exact ⟨_, _, open_slice n isOpen_univ, open_tail (n + 1) ∅,
        ⟨y, trivial, rfl⟩, mem_insert _ _, (separate n).symm⟩
    · have hpair : (n, y) ≠ (m, z) := fun he ↦
        hne (congrArg (fun p ↦ Point.mk (ofPair p)) he)
      obtain ⟨U, V, hu, hv, hy, hz, hd⟩ := t2_separation
        (show (ofPair (w := w) (n, y)) ≠ ofPair (m, z) from fun he ↦ hpair (ofPair_injective he))
      rw [IndepTailApex.isOpen_iff] at hu hv
      refine ⟨_, _, open_slice n (hu.1 n), open_slice m (hv.1 m),
        ⟨y, hy, rfl⟩, ⟨z, hz, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, he⟩
      have he' : ofPair (w := w) (m, b) = ofPair (n, a) := congrArg Point.val he
      exact Set.disjoint_left.mp hd ha (he' ▸ hb)

instance : Infinite (Point w F) :=
  Infinite.of_injective _ bijective_mk.injective

/-- Basic sets in the slices and finite tests at the apex bound the character. -/
theorem character_le {μ : Cardinal.{0}} (hμ : ℵ₀ ≤ μ)
    (hy : character Y ≤ μ) (hF : #F ≤ μ) : character (Point w F) ≤ μ := by
  rw [character_le_iff hμ]
  rintro ⟨⟨_ | ⟨n, y⟩⟩⟩
  · let f : ℕ × Finset F → Set (Point w F) := fun p ↦ tail p.1 p.2
    refine ⟨range f, ?_, ?_, mk_range_le.trans ?_⟩
    · rintro _ ⟨⟨m, P⟩, rfl⟩
      exact ⟨open_tail m P, mem_insert _ _⟩
    · intro U hu ht
      obtain ⟨N, P, hp⟩ := (open_iff.mp hu).2 ht
      refine ⟨_, ⟨(N, P), rfl⟩, ?_⟩
      rintro _ (rfl | ⟨m, hm, z, hz, rfl⟩)
      · exact ht
      · exact hp m hm z hz
    · rw [mk_prod, lift_id, lift_id, mk_nat]
      have hfin := (mk_finset_le_max_aleph0 F).trans (max_le hμ hF)
      exact (mul_le_mul' hμ hfin).trans (mul_eq_self hμ).le
  · obtain ⟨B, ho, hb, hc⟩ := (character_le_iff hμ).mp hy y
    let f : Set Y → Set (Point w F) := fun U ↦ atLevel n '' U
    refine ⟨f '' B, ?_, ?_, mk_image_le.trans hc⟩
    · rintro _ ⟨V, hv, rfl⟩
      exact ⟨open_slice n (ho _ hv).1, y, (ho _ hv).2, rfl⟩
    · intro U hu hx
      obtain ⟨V, hv, hs⟩ := hb _ ((IndepTailApex.isOpen_iff.mp (open_iff.mp hu).1).1 n) hx
      refine ⟨f V, ⟨V, hv, rfl⟩, ?_⟩
      rintro _ ⟨z, hz, rfl⟩
      exact hs hz

/-- Independence forces a local base at the apex to mention every test. -/
theorem le_character : #F ≤ character (Point w F) := by
  classical
  have := w.infinite
  obtain ⟨B, ho, hb, hc⟩ := exists_nhds_basis_mk_eq_localCharacter (top (w := w) (F := F))
  choose N P hP using fun b : B ↦ (open_iff.mp (ho b.val b.property).1).2 (ho b.val b.property).2
  have hcov : (univ : Set F) ⊆ ⋃ b : B, (P b : Set F) := by
    intro s _
    obtain ⟨b, hB, hsub⟩ := hb _ (open_tail 0 {s}) (mem_insert _ _)
    let u : B := ⟨b, hB⟩
    refine mem_iUnion.mpr ⟨u, ?_⟩
    by_contra hs
    have hdis : Disjoint ((P u).image Subtype.val) {s.val} := by
      rw [Finset.disjoint_singleton_right]
      intro h
      obtain ⟨t, ht, he⟩ := Finset.mem_image.mp h
      have ht' : t = s := Subtype.ext he
      exact hs (ht' ▸ ht)
    obtain ⟨p, hp, hn⟩ := (indepSet_bool_comb_infinite _ _ hdis).nonempty
    have hm (t : F) (ht : t ∈ P u) : w.pt (indepEquiv w p) ∈ openIndep w t.val :=
      (pt_mem_openIndep_iff w p t.val).mpr (mem_iInter₂.mp hp _ (Finset.mem_image_of_mem _ ht))
    rcases hsub (hP u (N u) le_rfl _ hm) with he | ⟨n, -, y, hy, he⟩
    · exact absurd (congrArg Point.val he.symm) (apex_ne_ofPair _)
    · have he' : w.pt (indepEquiv w p) = y :=
        congrArg Prod.snd (ofPair_injective (congrArg Point.val he))
      have ht := hy s (Finset.mem_singleton_self _)
      exact mem_iInter₂.mp hn s.val (Finset.mem_singleton_self _)
        ((pt_mem_openIndep_iff w p s.val).mp (he'.symm ▸ ht))
  calc
    #F = #(univ : Set F) := mk_univ.symm
    _ ≤ #(⋃ b : B, (P b : Set F)) := mk_le_mk_of_subset hcov
    _ ≤ Cardinal.sum (fun b : B ↦ #(P b : Set F)) := mk_iUnion_le_sum_mk
    _ ≤ Cardinal.sum (fun _ : B ↦ ℵ₀) :=
      Cardinal.sum_le_sum _ _ fun b ↦ (lt_aleph0_of_finite _).le
    _ = #B * ℵ₀ := by rw [Cardinal.sum_const, lift_id, lift_id]
    _ ≤ character (Point w F) * ℵ₀ :=
      mul_le_mul' (hc.symm ▸ localCharacter_le_character top) le_rfl
    _ = character (Point w F) := by
      rw [mul_eq_max (aleph0_le_character _) le_rfl, max_eq_left (aleph0_le_character _)]

end PartialApex

/-- A separable Lindelöf space of size continuum with weight and character
equal to any prescribed cardinal between the continuum and its power set. -/
theorem exists_partialApex {μ : Cardinal.{0}} (hμ : 𝔠 ≤ μ) (hs : μ ≤ 2 ^ (𝔠 : Cardinal.{0})) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, μ, ℵ₀, μ, 𝔠] := by
  let Y := DenseOnePoint (ℵ₀ : Cardinal.{0})
  let w := DenseOnePoint.discreteWitness (κ := (ℵ₀ : Cardinal.{0})) le_rfl
  have : Infinite Y := w.infinite
  have hY : card Y = 𝔠 := (DenseOnePoint.card_eq le_rfl).trans Cardinal.two_power_aleph0
  have hmk : μ ≤ #(Set w.idx) := by
    rw [mk_set, w.mk_idx_eq, ← card_eq_mk, hY]
    exact hs
  obtain ⟨F, hF⟩ := le_mk_iff_exists_set.mp hmk
  let X := PartialApex.Point w F
  have hχ : character Y ≤ 𝔠 := by
    refine (character_le_weight _).trans ((weight_subtype_le _).trans ?_)
    rw [CantorCube.weight_eq (aleph0_le_continuum.trans Cardinal.two_power_aleph0.ge),
      Cardinal.two_power_aleph0]
  have hx : character X = μ := le_antisymm
    (PartialApex.character_le (aleph0_le_continuum.trans hμ) (hχ.trans hμ) hF.le)
    (hF.ge.trans PartialApex.le_character)
  have hsurj : Surjective (PartialApex.Point.mk (w := w) (F := F)) :=
    PartialApex.bijective_mk.surjective
  have hv := classicSixVec_indepTailApex_denseOnePoint_aleph0
  have hd : density X = ℵ₀ :=
    le_antisymm ((density_le_of_continuous_surjective PartialApex.continuous_mk hsurj).trans
      (congrFun hv 1).le) (aleph0_le_density _)
  have hc : cellularity X = ℵ₀ :=
    le_antisymm ((cellularity_le_density X).trans hd.le) (aleph0_le_cellularity _)
  have hL : lindelofDegree X = ℵ₀ :=
    le_antisymm ((lindelofDegree_le_of_continuous_surjective PartialApex.continuous_mk hsurj).trans
      (congrFun hv 3).le) (aleph0_le_lindelofDegree _)
  have hcard : card X = 𝔠 := by
    have he : #(IndepTailApex Y w) = #X :=
      Cardinal.mk_congr (Equiv.ofBijective _ PartialApex.bijective_mk)
    rw [card_eq_mk, ← he, ← card_eq_mk]
    exact congrFun hv 5
  have hw : weight X = μ := by
    refine le_antisymm ((weight_le_max_card_character X).trans ?_)
      (hx.ge.trans (character_le_weight X))
    rw [hcard, hx, max_eq_right hμ]
  refine ⟨X, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  fin_cases i <;> simp [classicSixVec, hc, hd, hw, hL, hx, hcard]

end TopologyByExample.Cardinals

end

end _Consolidated_006

-- Source: TopologyByExample.Cardinals.LargePowerPlateauAD
section _Consolidated_007

/-!
# Duplicates of subspaces of a cube

A prescribed number of vertices gives a duplicate with the same cellularity.
Its Lindelöf degree and character are bounded by the width of the cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Cardinal TopologicalSpace

namespace TopologyByExample.Cardinals

/-- A duplicate of a subspace of the cube, with one extra summand to
attain the two upper bounds for character and Lindelöf degree. -/
theorem exists_plateauAD_le {θ μ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ)
    (hμ : θ ≤ μ) (hs : μ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, μ, μ, θ, θ, μ] := by
  have : Infinite (CantorCube θ) := CantorCube.infinite hθ
  have hmk : μ ≤ #(CantorCube θ) := by
    rw [← card_eq_mk, CantorCube.card_eq hθ]
    exact hs
  obtain ⟨S, hS⟩ := Cardinal.le_mk_iff_exists_set.mp hmk
  have : Infinite S := aleph0_le_mk_iff.mp (hS.symm ▸ hθ.trans hμ)
  have : Infinite (AlexandroffDup S) := AlexandroffDup.infinite
  have hpow := (cantor θ).le
  have : Infinite (KatetovDenseSub θ θ) := KatetovDenseSub.infinite hθ le_rfl hpow
  have hcard : card S = μ := (card_eq_mk S).trans hS
  have hw := (weight_subtype_le S).trans (CantorCube.weight_eq hθ).le
  have hL := (lindelofDegree_le_weight S).trans hw
  have hχ := (character_le_weight S).trans hw
  refine ⟨AlexandroffDup S ⊕ KatetovDenseSub θ θ, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_katetovDenseSub hθ le_rfl hpow]
  fin_cases i <;> simp [classicSixVec, AlexandroffDup.cellularity_eq, AlexandroffDup.density_eq,
    AlexandroffDup.weight_eq, AlexandroffDup.lindelofDegree_eq, AlexandroffDup.character_eq,
    AlexandroffDup.card_eq, hcard, hμ, hw.trans hμ, hL, hχ, hθ.trans hμ]

/-- The duplicate profile for a subspace larger than the width of a separable cube. -/
theorem exists_plateauAD {θ μ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ) (_hc : θ ≤ 𝔠)
    (hμ : θ < μ) (hs : μ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, μ, μ, θ, θ, μ] :=
  exists_plateauAD_le hθ hμ.le hs

assert_standard_axioms exists_plateauAD

end TopologyByExample.Cardinals

end

end _Consolidated_007

-- Source: TopologyByExample.Cardinals.LargePowerPlateauPuncture
section _Consolidated_008

/-!
# Intermediate weights from partial punctures in cubes

For a prescribed weight between the width of a cube and its
cardinality, remove a convergent sequence from the basic neighbourhoods of
its limit in just the chosen fibres. Bounds on density and Lindelöfness follow
by comparison with the space punctured in all eligible fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Cardinal TopologicalSpace

namespace TopologyByExample.Cardinals

namespace PlateauPuncture

open PunctureSeq

variable {κ θ : Cardinal.{0}}

/-- The deleted sequence at a selected limit, and the empty set elsewhere. -/
def removed (S : Set (CantorCube θ)) (x : (Base κ θ)) : Set (Base κ θ) :=
  open scoped Classical in
  if x = limPt κ θ x.1.2 ∧ x.1.2 ∈ S then seqSet κ θ x.1.2 else ∅

/-- The carrier with deletions in the fibres selected by `S`. -/
structure Point (κ : Cardinal.{0}) (S : Set (CantorCube θ)) where
  /-- The underlying ambient point. -/
  val : (Base κ θ)

variable {S : Set (CantorCube θ)}

instance : TopologicalSpace (Point κ S) where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (Base κ θ), IsOpen V ∧ x.val ∈ V ∧
    Point.val ⁻¹' (V \ removed S x.val) ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter U W hU hW x hx := by
    obtain ⟨V, hv, hxv, hvs⟩ := hU x hx.1
    obtain ⟨Z, hz, hxz, hzs⟩ := hW x hx.2
    exact ⟨V ∩ Z, hv.inter hz, ⟨hxv, hxz⟩, fun _ hy ↦
      ⟨hvs ⟨hy.1.1, hy.2⟩, hzs ⟨hy.1.2, hy.2⟩⟩⟩
  isOpen_sUnion F hF x hx := by
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨V, hv, hxv, hvs⟩ := hF U hu x hxu
    exact ⟨V, hv, hxv, hvs.trans (subset_sUnion_of_mem hu)⟩

theorem open_iff {U : Set (Point κ S)} : IsOpen U ↔
    ∀ x ∈ U, ∃ V : Set (Base κ θ), IsOpen V ∧ x.val ∈ V ∧
      Point.val ⁻¹' (V \ removed S x.val) ⊆ U := Iff.rfl

theorem continuous_val : Continuous (Point.val (κ := κ) (S := S)) := by
  rw [continuous_def]
  exact fun V hv ↦ open_iff.mpr fun _ hx ↦ ⟨V, hv, hx, fun _ hy ↦ hy.1⟩

instance : T2Space (Point κ S) :=
  T2Space.of_injective_continuous (by rintro ⟨x⟩ ⟨y⟩ h; cases h; rfl) continuous_val

/-- The comparison with the fully punctured topology. -/
def forget (x : PunctureSeq κ θ) : Point κ S := ⟨x.toBase⟩

theorem continuous_forget (hS : S ⊆ goodIdx κ θ) : Continuous (forget (κ := κ) (S := S)) := by
  have hsub (x : (Base κ θ)) : removed S x ⊆ punctSet κ θ x := by
    unfold removed
    split
    · next h =>
        have hx := h.1
        have ha := hS h.2
        have h0 : x.1.1 = zeroSig κ := congrArg (fun y : (Base κ θ) ↦ y.1.1) hx
        have hz : x.2 = zeroNat := congrArg Prod.snd hx
        simp [punctSet, h0, hz, ha]
    · exact empty_subset _
  rw [continuous_def]
  intro U hu
  apply PunctureSeq.isOpen_iff.mpr
  intro x hx
  obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp hu (forget x) hx
  exact ⟨V, hv, hxv, fun y hy ↦ hvs (a := forget y) ⟨hy.1, fun h ↦ hy.2 (hsub _ h)⟩⟩

theorem removed_lim {a : (CantorCube θ)} (ha : a ∈ S) :
    removed S (limPt κ θ a) = seqSet κ θ a := by
  simp [removed, limPt, ha]

theorem not_removed (x : (Base κ θ)) : x ∉ removed S x := by
  unfold removed
  split
  · next h => exact fun hx ↦ limPt_not_mem_seqSet κ θ x.1.2 (h.1 ▸ hx)
  · exact notMem_empty _

theorem open_compl_seq {a : (CantorCube θ)} (ha : a ∈ S) :
    IsOpen ((Point.val (κ := κ) (S := S)) ⁻¹' (seqSet κ θ a)ᶜ) := by
  apply open_iff.mpr
  rintro ⟨x⟩ hx
  by_cases he : x = limPt κ θ a
  · subst x
    refine ⟨univ, isOpen_univ, trivial, ?_⟩
    exact fun _ hy ↦ (removed_lim (κ := κ) ha) ▸ hy.2
  · refine ⟨(insert (limPt κ θ a) (seqSet κ θ a))ᶜ,
      (isClosed_insert_seqSet κ θ a).isOpen_compl, fun h ↦ h.elim he hx, ?_⟩
    exact fun _ hy h ↦ hy.1 (Or.inr h)

theorem open_cut (x : (Base κ θ)) {V : Set (Base κ θ)} (hv : IsOpen V) :
    IsOpen ((Point.val (κ := κ) (S := S)) ⁻¹' (V \ removed S x)) := by
  unfold removed
  split
  · next h =>
    exact (hv.preimage continuous_val).inter (open_compl_seq h.2)
  · rw [sdiff_empty]
    exact hv.preimage continuous_val

private theorem ground_weight (hκ : ℵ₀ ≤ κ) (hθ : κ ≤ θ) (hc : θ ≤ 2 ^ κ) :
    weight (Base κ θ) = θ := by
  rw [weight_homeomorph (baseHomeomorph (hκ.trans hθ))]
  exact congrFun (classicSixVec_sigmaZero_prod_cantor hκ hθ hc) 2

/-- Deleting the designated sequence at a single point preserves the upper
bound from the ordinary local base. -/
theorem character_le (hκ : ℵ₀ ≤ κ) (hθ : κ ≤ θ) (hc : θ ≤ 2 ^ κ) (S : Set (CantorCube θ)) :
    character (Point κ S) ≤ θ := by
  rw [character_le_iff (hκ.trans hθ)]
  intro x
  have hc := (character_le_weight (Base κ θ)).trans (ground_weight hκ hθ hc).le
  obtain ⟨B, ho, hb, hcard⟩ := (character_le_iff (hκ.trans hθ)).mp hc x.val
  let f (V : Set (Base κ θ)) := Point.val (κ := κ) (S := S) ⁻¹' (V \ removed S x.val)
  refine ⟨f '' B, ?_, ?_, mk_image_le.trans hcard⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨open_cut x.val (ho V hv).1, (ho V hv).2, not_removed x.val⟩
  · intro U hu hx
    obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp hu x hx
    obtain ⟨W, hw, hwv⟩ := hb V hv hxv
    exact ⟨f W, ⟨W, hw, rfl⟩, fun _ hy ↦ hvs ⟨hwv hy.1, hy.2⟩⟩

/-- The ordinary basic sets and their differences with one selected
sequence form a basis of the required size. -/
theorem weight_le (hκ : ℵ₀ ≤ κ) (hθ : κ ≤ θ) (hc : θ ≤ 2 ^ κ) (hS : θ ≤ #S) :
    weight (Point κ S) ≤ #S := by
  have hω := hκ.trans (hθ.trans hS)
  rw [weight_le_iff hω]
  obtain ⟨B, hb, hBC⟩ := exists_basis_mk_le_weight (Base κ θ)
  have hB := hBC.trans ((ground_weight hκ hθ hc).le.trans hS)
  let f (V : Set (Base κ θ)) := Point.val (κ := κ) (S := S) ⁻¹' V
  let g (p : B × S) := f (p.1.val \ seqSet κ θ p.2.val)
  refine ⟨f '' B ∪ range g, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ (⟨V, hv, rfl⟩ | ⟨⟨V, a⟩, rfl⟩)
    · exact (hb.isOpen hv).preimage continuous_val
    · exact ((hb.isOpen V.property).preimage continuous_val).inter
        (open_compl_seq (κ := κ) a.property)
  · intro x U hx hu
    obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp hu x hx
    obtain ⟨W, hw, hxw, hwv⟩ := hb.exists_subset_of_mem_open hxv hv
    refine ⟨f (W \ removed S x.val), ?_, ⟨hxw, not_removed x.val⟩, ?_⟩
    · unfold removed
      split
      · next h => exact Or.inr ⟨(⟨W, hw⟩, ⟨x.val.1.2, h.2⟩), rfl⟩
      · rw [sdiff_empty]
        exact Or.inl ⟨W, hw, rfl⟩
    · exact fun _ hy ↦ hvs ⟨hwv hy.1, hy.2⟩
  · have hprod : #(B × S) ≤ #S := by
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' hB le_rfl).trans (mul_eq_self hω).le
    exact (mk_union_le _ _).trans ((add_le_add (mk_image_le.trans hB)
      (mk_range_le.trans hprod)).trans (add_eq_self hω).le)

/-- Two fibres cannot choose both the same punctured basic set and the
same ambient basic set. -/
theorem weight_ge (hκ : ℵ₀ ≤ κ) (hθ : κ ≤ θ) (hc : θ ≤ 2 ^ κ) (hS : θ < #S) :
    #S ≤ weight (Point κ S) := by
  obtain ⟨B, hb, hBC⟩ := exists_basis_mk_le_weight (Point κ S)
  obtain ⟨D, hd, he⟩ := exists_basis_mk_le_weight (Base κ θ)
  have choose_pair (a : S) : ∃ (U : B) (V : D),
      U.val ⊆ Point.val ⁻¹' (seqSet κ θ a.val)ᶜ ∧ limPt κ θ a.val ∈ V.val ∧
        Point.val ⁻¹' (V.val \ seqSet κ θ a.val) ⊆ U.val := by
    let x : Point κ S := ⟨limPt κ θ a.val⟩
    have hx : x ∈ Point.val ⁻¹' (seqSet κ θ a.val)ᶜ := limPt_not_mem_seqSet _ _ _
    obtain ⟨U, hu, hxu, hus⟩ := hb.exists_subset_of_mem_open hx (open_compl_seq (κ := κ) a.property)
    obtain ⟨W, hw, hxw, hws⟩ := open_iff.mp (hb.isOpen hu) x hxu
    obtain ⟨V, hv, hxv, hvw⟩ := hd.exists_subset_of_mem_open hxw hw
    refine ⟨⟨U, hu⟩, ⟨V, hv⟩, hus, hxv, ?_⟩
    change Point.val ⁻¹' (W \ removed S (limPt κ θ a.val)) ⊆ U at hws
    rw [removed_lim a.property] at hws
    exact fun _ hy ↦ hws ⟨hvw hy.1, hy.2⟩
  choose U V hU hV hsub using choose_pair
  have hinj : Injective (fun a : S ↦ (U a, V a)) := by
    intro a b h
    have hu : U a = U b := congrArg Prod.fst h
    have hv : V a = V b := congrArg Prod.snd h
    by_contra hne
    let f : (ℕ → Bool) → (Base κ θ) := fun t ↦ ((zeroSig κ, b.val), t)
    have hf : Continuous f := continuous_const.prodMk continuous_id
    have ho := (hd.isOpen (V a).property).preimage hf
    have hzero : zeroNat ∈ f ⁻¹' (V a).val := hv.symm ▸ hV b
    obtain ⟨n, hn⟩ := (tendsto_unitNat.eventually (ho.mem_nhds hzero)).exists
    let y : Point κ S := ⟨f (unitNat n)⟩
    have hy : y.val ∉ seqSet κ θ a.val := by
      rintro ⟨m, hm⟩
      exact hne (Subtype.ext (congrArg (fun p : (Base κ θ) ↦ p.1.2) hm))
    have hyb : y ∈ (U b).val := hu ▸ hsub a ⟨hn, hy⟩
    exact hU b hyb ⟨n, rfl⟩
  have hle : #S ≤ weight (Point κ S) * θ := by
    refine (mk_le_of_injective hinj).trans ?_
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_mul' hBC (he.trans (ground_weight hκ hθ hc).le)
  rw [mul_eq_max (aleph0_le_weight _) (hκ.trans hθ)] at hle
  exact (le_max_iff.mp hle).resolve_right hS.not_ge

/-- The comparison map is a bijection on the underlying sets. -/
def equiv (S : Set (CantorCube θ)) : PunctureSeq κ θ ≃ Point κ S where
  toFun := forget
  invFun x := ⟨x.val⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- The original product as a second summand fixes density and character. -/
theorem exists_vec (hκ : ℵ₀ ≤ κ) (hθ : κ ≤ θ) (hc : θ ≤ 2 ^ κ)
    (hS : S ⊆ goodIdx κ θ) (hsize : θ < #S) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, κ, #S, ℵ₀, θ, 2 ^ θ] := by
  have : Infinite (PunctureSeq κ θ) := PunctureSeq.infinite hκ
  have : Infinite (Point κ S) := Infinite.of_injective (equiv S) (equiv S).injective
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
  have : Infinite (CantorCube θ) := CantorCube.infinite (hκ.trans hθ)
  have hs : Surjective (forget (κ := κ) (S := S)) := (equiv S).surjective
  have hd : density (Point κ S) ≤ κ :=
    (density_le_of_continuous_surjective (continuous_forget hS) hs).trans
      (PunctureSeq.density_eq hκ hθ hc).le
  have hcell : cellularity (Point κ S) ≤ ℵ₀ :=
    (cellularity_le_of_continuous_surjective (continuous_forget hS) hs).trans
      (PunctureSeq.cellularity_eq hκ hθ hc).le
  have hL : lindelofDegree (Point κ S) ≤ ℵ₀ :=
    (lindelofDegree_le_of_continuous_surjective (continuous_forget hS) hs).trans
      PunctureSeq.lindelofDegree_eq.le
  have hw := le_antisymm (weight_le hκ hθ hc hsize.le) (weight_ge hκ hθ hc hsize)
  have hcard : card (Point κ S) = 2 ^ θ := by
    rw [card_eq_mk, ← mk_congr (equiv S), ← card_eq_mk]
    exact PunctureSeq.card_eq hκ hθ
  refine ⟨Point κ S ⊕ (SigmaZero κ × CantorCube θ), inferInstance,
    inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_sigmaZero_prod_cantor hκ hθ hc]
  fin_cases i <;> simp [classicSixVec, hd, hcell, hw, hL, hcard, hsize.le, character_le hκ hθ hc S]

end PlateauPuncture

/-- Partial punctures over a dense finite-support subspace give prescribed density,
character and weight while retaining countable cellularity and Lindelöf degree. -/
theorem exists_generalPuncture {κ θ μ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hθ : κ ≤ θ)
    (hc : θ ≤ 2 ^ κ) (hμ : θ < μ) (hs : μ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, κ, μ, ℵ₀, θ, 2 ^ θ] := by
  have hmk : μ ≤ #(PunctureSeq.goodIdx κ θ) := by
    rw [PunctureSeq.goodIdx_mk_eq hκ hθ hc]
    exact hs
  obtain ⟨F, hf⟩ := le_mk_iff_exists_set.mp hmk
  let S := Subtype.val '' F
  have hS : S ⊆ PunctureSeq.goodIdx κ θ := by
    rintro _ ⟨a, _, rfl⟩
    exact a.property
  have hcard : #S = μ := (mk_image_eq_of_injOn _ _ Subtype.val_injective.injOn).trans hf
  rw [← hcard] at hμ ⊢
  exact PlateauPuncture.exists_vec hκ hθ hc hS hμ

/-- Partial punctures attain every weight strictly above the width of a separable cube
up to its cardinality, with density and Lindelöf degree countable. -/
theorem exists_plateauPuncture {θ μ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ) (hc : θ ≤ 𝔠) (hμ : θ < μ)
    (hs : μ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, μ, ℵ₀, θ, 2 ^ θ] := by
  exact exists_generalPuncture le_rfl hθ (hc.trans two_power_aleph0.ge) hμ hs

assert_standard_axioms exists_generalPuncture
assert_standard_axioms exists_plateauPuncture

end TopologyByExample.Cardinals

end

end _Consolidated_008

-- Source: TopologyByExample.Cardinals.LargePowerPuncture
section _Consolidated_009

/-!
# Punctures and duplicates in the cube of weight continuum

The continuum is the largest width of a separable binary cube. At this
width, puncturing selected fibres prescribes weight, and duplicating
subspaces prescribes cellularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- A duplicate of a subspace of the cube, with one extra summand to
attain the two upper bounds for character and Lindelöf degree. -/
theorem exists_wideDuplicate {μ : Cardinal.{0}} (hμ : 𝔠 ≤ μ) (hs : μ ≤ 2 ^ (𝔠 : Cardinal.{0})) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, μ, μ, 𝔠, 𝔠, μ] :=
  exists_plateauAD_le aleph0_le_continuum hμ hs

/-- Partial punctures attain every weight strictly above the continuum
up to its power set, with density and Lindelöf degree countable. -/
theorem exists_partialPuncture {μ : Cardinal.{0}} (hμ : 𝔠 < μ)
    (hs : μ ≤ 2 ^ (𝔠 : Cardinal.{0})) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, μ, ℵ₀, 𝔠, 2 ^ (𝔠 : Cardinal.{0})] :=
  exists_plateauPuncture aleph0_le_continuum le_rfl hμ hs

assert_standard_axioms exists_wideDuplicate
assert_standard_axioms exists_partialPuncture

end TopologyByExample.Cardinals

end

end _Consolidated_009

-- Source: TopologyByExample.Cardinals.LargePowerSingularWeight
section _Consolidated_010

/-!
# Raising weight with a convergent sequence

Puncture the product with a convergent sequence in selected fibres. The
result projects continuously onto the original space. It is also a
continuous image of countably many disjoint copies of the original space.
This fixes cellularity, density and Lindelöf degree on both sides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Cardinal TopologicalSpace Filter Topology

namespace TopologyByExample.Cardinals

namespace SequencePuncture

open PunctureSeq

/-- A convergent sequence together with its limit. -/
abbrev K := ↥(insert zeroNat (range unitNat))

/-- The limit of the sequence. -/
def lim : K := ⟨zeroNat, Or.inl rfl⟩

/-- The term indexed by n. -/
def term (n : ℕ) : K := ⟨unitNat n, Or.inr (mem_range_self _)⟩

theorem tends : Tendsto term atTop (𝓝 lim) :=
  tendsto_subtype_rng.mpr tendsto_unitNat

/-- Enumerate the sequence space, starting with its limit. -/
def enum : ℕ → K
  | 0 => lim
  | n + 1 => term n

theorem onto : Surjective enum := by
  rintro ⟨x, rfl | ⟨n, rfl⟩⟩
  · exact ⟨0, rfl⟩
  · exact ⟨n + 1, rfl⟩

instance : Nonempty K := ⟨lim⟩

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- The vertical sequence above a, with its limit omitted. -/
def seqSet (a : X) : Set (X × K) := {y | y.1 = a ∧ y.2 ≠ lim}

/-- The set deleted from neighbourhoods at the selected limit points. -/
def removed (S : Set X) (x : X × K) : Set (X × K) := by
  classical
  exact if x.2 = lim ∧ x.1 ∈ S then seqSet x.1 else ∅

/-- The carrier with deletions in the fibres selected by `S`. -/
structure Point (S : Set X) where
  /-- The underlying ambient point. -/
  val : (X × K)

variable {S : Set X}

instance : TopologicalSpace (Point S) where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (X × K), IsOpen V ∧ x.val ∈ V ∧
    Point.val ⁻¹' (V \ removed S x.val) ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter U W hU hW x hx := by
    obtain ⟨V, hv, hxv, hvs⟩ := hU x hx.1
    obtain ⟨Z, hz, hxz, hzs⟩ := hW x hx.2
    exact ⟨V ∩ Z, hv.inter hz, ⟨hxv, hxz⟩, fun _ hy ↦
      ⟨hvs ⟨hy.1.1, hy.2⟩, hzs ⟨hy.1.2, hy.2⟩⟩⟩
  isOpen_sUnion F hF x hx := by
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨V, hv, hxv, hvs⟩ := hF U hu x hxu
    exact ⟨V, hv, hxv, hvs.trans (subset_sUnion_of_mem hu)⟩

omit [T2Space X] in
theorem open_iff {U : Set (Point S)} : IsOpen U ↔
    ∀ x ∈ U, ∃ V : Set (X × K), IsOpen V ∧ x.val ∈ V ∧
      Point.val ⁻¹' (V \ removed S x.val) ⊆ U := Iff.rfl

omit [T2Space X] in
theorem continuous_val : Continuous (Point.val (S := S)) := by
  rw [continuous_def]
  exact fun V hv ↦ open_iff.mpr fun _ hx ↦ ⟨V, hv, hx, fun _ hy ↦ hy.1⟩

instance : T2Space (Point S) :=
  T2Space.of_injective_continuous (by rintro ⟨x⟩ ⟨y⟩ h; cases h; rfl) continuous_val

omit [TopologicalSpace X] [T2Space X] in
theorem removed_lim {a : X} (ha : a ∈ S) :
    removed S (a, lim) = seqSet a := by simp [removed, ha]

omit [TopologicalSpace X] [T2Space X] in
theorem not_removed (x : X × K) : x ∉ removed S x := by
  unfold removed
  split
  · next h => exact fun hx ↦ hx.2 h.1
  · exact notMem_empty _

theorem open_compl_seq {a : X} (ha : a ∈ S) :
    IsOpen ((Point.val (S := S)) ⁻¹' (seqSet a)ᶜ) := by
  apply open_iff.mpr
  rintro ⟨⟨x, t⟩⟩ hx
  by_cases he : x = a
  · subst x
    have ht : t = lim := by_contra fun h ↦ hx ⟨rfl, h⟩
    subst t
    refine ⟨univ, isOpen_univ, trivial, ?_⟩
    exact fun _ hy ↦ (removed_lim ha) ▸ hy.2
  · refine ⟨Prod.fst ⁻¹' ({a}ᶜ : Set X), isClosed_singleton.isOpen_compl.preimage continuous_fst,
      he, ?_⟩
    exact fun _ hy h ↦ hy.1 h.1

theorem open_cut (x : (X × K)) {V : Set (X × K)} (hv : IsOpen V) :
    IsOpen ((Point.val (S := S)) ⁻¹' (V \ removed S x)) := by
  unfold removed
  split
  · next h =>
    exact (hv.preimage continuous_val).inter (open_compl_seq h.2)
  · rw [sdiff_empty]
    exact hv.preimage continuous_val

variable [Infinite X]

private theorem ground_weight (X : Type) [TopologicalSpace X] [Infinite X] :
    weight (X × K) = weight X := by
  rw [weight_prod, weight_eq_aleph0_iff.mpr (inferInstance : SecondCountableTopology K),
    max_eq_left (aleph0_le_weight _)]

/-- Deleting the designated sequence at a single point preserves the upper
bound from the ordinary local base. -/
theorem character_le (h : character X = ℵ₀) (S : Set X) :
    character (Point S) ≤ ℵ₀ := by
  rw [character_le_iff le_rfl]
  intro x
  have hc : character (X × K) ≤ ℵ₀ := by
    rw [character_prod, h, character_eq_aleph0_iff.mpr (inferInstance : FirstCountableTopology K),
      max_self]
  obtain ⟨B, ho, hb, hcard⟩ := (character_le_iff le_rfl).mp hc x.val
  let f (V : Set (X × K)) := Point.val (S := S) ⁻¹' (V \ removed S x.val)
  refine ⟨f '' B, ?_, ?_, mk_image_le.trans hcard⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨open_cut x.val (ho V hv).1, (ho V hv).2, not_removed x.val⟩
  · intro U hu hx
    obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp hu x hx
    obtain ⟨W, hw, hwv⟩ := hb V hv hxv
    exact ⟨f W, ⟨W, hw, rfl⟩, fun _ hy ↦ hvs ⟨hwv hy.1, hy.2⟩⟩

/-- The ordinary basic sets and their differences with one selected
sequence form a basis of the required size. -/
theorem weight_le (hS : weight X ≤ #S) : weight (Point S) ≤ #S := by
  have hω := (aleph0_le_weight X).trans hS
  rw [weight_le_iff hω]
  obtain ⟨B, hb, hBC⟩ := exists_basis_mk_le_weight (X × K)
  have hB := hBC.trans ((ground_weight X).le.trans hS)
  let f (V : Set (X × K)) := Point.val (S := S) ⁻¹' V
  let g (p : B × S) := f (p.1.val \ seqSet p.2.val)
  refine ⟨f '' B ∪ range g, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ (⟨V, hv, rfl⟩ | ⟨⟨V, a⟩, rfl⟩)
    · exact (hb.isOpen hv).preimage continuous_val
    · exact ((hb.isOpen V.property).preimage continuous_val).inter (open_compl_seq a.property)
  · intro x U hx hu
    obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp hu x hx
    obtain ⟨W, hw, hxw, hwv⟩ := hb.exists_subset_of_mem_open hxv hv
    refine ⟨f (W \ removed S x.val), ?_, ⟨hxw, not_removed x.val⟩, ?_⟩
    · unfold removed
      split
      · next h => exact Or.inr ⟨(⟨W, hw⟩, ⟨x.val.1, h.2⟩), rfl⟩
      · rw [sdiff_empty]
        exact Or.inl ⟨W, hw, rfl⟩
    · exact fun _ hy ↦ hvs ⟨hwv hy.1, hy.2⟩
  · have hprod : #(B × S) ≤ #S := by
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' hB le_rfl).trans (mul_eq_self hω).le
    exact (mk_union_le _ _).trans ((add_le_add (mk_image_le.trans hB)
      (mk_range_le.trans hprod)).trans (add_eq_self hω).le)

/-- Two fibres cannot choose both the same punctured basic set and the
same ambient basic set. -/
theorem weight_ge (hS : weight X < #S) : #S ≤ weight (Point S) := by
  obtain ⟨B, hb, hBC⟩ := exists_basis_mk_le_weight (Point S)
  obtain ⟨D, hd, he⟩ := exists_basis_mk_le_weight (X × K)
  have choose_pair (a : S) : ∃ (U : B) (V : D),
      U.val ⊆ Point.val ⁻¹' (seqSet a.val)ᶜ ∧ (a.val, lim) ∈ V.val ∧
        Point.val ⁻¹' (V.val \ seqSet a.val) ⊆ U.val := by
    let x : Point S := ⟨(a.val, lim)⟩
    have hx : x ∈ Point.val ⁻¹' (seqSet a.val)ᶜ := fun h ↦ h.2 rfl
    obtain ⟨U, hu, hxu, hus⟩ := hb.exists_subset_of_mem_open hx (open_compl_seq a.property)
    obtain ⟨W, hw, hxw, hws⟩ := open_iff.mp (hb.isOpen hu) x hxu
    obtain ⟨V, hv, hxv, hvw⟩ := hd.exists_subset_of_mem_open hxw hw
    refine ⟨⟨U, hu⟩, ⟨V, hv⟩, hus, hxv, ?_⟩
    change Point.val ⁻¹' (W \ removed S ((a.val, lim))) ⊆ U at hws
    rw [removed_lim a.property] at hws
    exact fun _ hy ↦ hws ⟨hvw hy.1, hy.2⟩
  choose U V hU hV hsub using choose_pair
  have hinj : Injective (fun a : S ↦ (U a, V a)) := by
    intro a b h
    have hu : U a = U b := congrArg Prod.fst h
    have hv : V a = V b := congrArg Prod.snd h
    by_contra hne
    let f : K → X × K := fun t ↦ (b.val, t)
    have hf : Continuous f := continuous_const.prodMk continuous_id
    have ho := (hd.isOpen (V a).property).preimage hf
    have hzero : lim ∈ f ⁻¹' (V a).val := hv.symm ▸ hV b
    obtain ⟨n, hn⟩ := (tends.eventually (ho.mem_nhds hzero)).exists
    let y : Point S := ⟨f (term n)⟩
    have hy : y.val ∉ seqSet a.val := fun h ↦ hne (Subtype.ext h.1.symm)
    have hyb : y ∈ (U b).val := hu ▸ hsub a ⟨hn, hy⟩
    exact hU b hyb ⟨rfl, fun he ↦ unitNat_ne_zeroNat n (congrArg Subtype.val he)⟩
  have hle : #S ≤ weight (Point S) * weight X := by
    refine (mk_le_of_injective hinj).trans ?_
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_mul' hBC (he.trans (ground_weight X).le)
  rw [mul_eq_max (aleph0_le_weight _) (aleph0_le_weight X)] at hle
  exact (le_max_iff.mp hle).resolve_right hS.not_ge

/-- Cover the refined product by the countably many horizontal copies of X. -/
def cover (x : ℕ × X) : Point S := ⟨x.2, enum x.1⟩

omit [TopologicalSpace X] [T2Space X] [Infinite X] in
theorem surjective_cover (S : Set X) : Surjective (cover (S := S)) := by
  rintro ⟨x, t⟩
  obtain ⟨n, rfl⟩ := onto t
  exact ⟨(n, x), rfl⟩

omit [T2Space X] [Infinite X] in
theorem continuous_cover (S : Set X) : Continuous (cover (S := S)) := by
  rw [continuous_def]
  intro U hu
  apply isOpen_iff_forall_mem_open.mpr
  rintro ⟨n, x⟩ hx
  obtain ⟨V, hv, hxv, hsub⟩ := open_iff.mp hu _ hx
  let f (y : X) := (y, enum n)
  have hf : Continuous f := continuous_id.prodMk continuous_const
  refine ⟨{n} ×ˢ (f ⁻¹' V), ?_, (isOpen_discrete _).prod (hv.preimage hf), rfl, hxv⟩
  rintro ⟨m, y⟩ ⟨hm, hy⟩
  change m = n at hm
  subst m
  refine hsub (a := cover (n, y)) ⟨hy, ?_⟩
  unfold removed
  split
  · next h => exact fun hz ↦ hz.2 h.1
  · exact notMem_empty _

instance (S : Set X) : Infinite (Point S) :=
  Infinite.of_surjective (fun x : Point S ↦ x.val.1) (fun a ↦ ⟨⟨a, lim⟩, rfl⟩)

theorem vec (S : Set X) (hw : weight X < #S) (hf : character X = ℵ₀) :
    classicSixVec (Point S) =
      ![cellularity X, density X, #S, lindelofDegree X, ℵ₀, card X] := by
  let p (u : Point S) := u.val.1
  have hp : Continuous p := continuous_fst.comp continuous_val
  have hs : Surjective p := fun a ↦ ⟨⟨a, lim⟩, rfl⟩
  have hω : card ℕ = ℵ₀ := card_eq_aleph0_iff.mpr inferInstance
  have hc : cellularity (Point S) = cellularity X := by
    refine le_antisymm ((cellularity_le_of_continuous_surjective (continuous_cover S)
      (surjective_cover S)).trans ?_) (cellularity_le_of_continuous_surjective hp hs)
    rw [cellularity_prod_discrete_left, hω, max_eq_right (aleph0_le_cellularity X)]
  have hd : density (Point S) = density X := by
    refine le_antisymm ((density_le_of_continuous_surjective (continuous_cover S)
      (surjective_cover S)).trans ?_) (density_le_of_continuous_surjective hp hs)
    rw [density_prod_discrete_left, hω, max_eq_right (aleph0_le_density X)]
  have hL : lindelofDegree (Point S) = lindelofDegree X := by
    refine le_antisymm ((lindelofDegree_le_of_continuous_surjective (continuous_cover S)
      (surjective_cover S)).trans ?_) (lindelofDegree_le_of_continuous_surjective hp hs)
    rw [lindelofDegree_prod_discrete_left, hω, max_eq_right (aleph0_le_lindelofDegree X)]
  have hk : card (Point S) = card X := by
    have : Countable K := ((Set.countable_range unitNat).insert zeroNat).to_subtype
    let e : Point S ≃ X × K := ⟨Point.val, Point.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
    rw [card_congr e, card_prod, card_eq_aleph0_iff.mpr this, max_eq_left (aleph0_le_card X)]
  have hw' := le_antisymm (weight_le hw.le) (weight_ge hw)
  have hf' := le_antisymm (character_le hf S) (aleph0_le_character _)
  funext i
  fin_cases i <;> simp [classicSixVec, hc, hd, hL, hk, hw', hf']

end SequencePuncture

/-- All intermediate weights can be attained without changing the other five values. -/
theorem SingularTests.exists_weight {X : Type} [TopologicalSpace X] [Infinite X] [T2Space X]
    {c μ L θ ν : Cardinal.{0}} (hv : classicSixVec X = ![c, μ, μ, L, ℵ₀, θ])
    (hμ : μ < ν) (hs : ν ≤ θ) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Infinite Y ∧ T2Space Y ∧
      classicSixVec Y = ![c, μ, ν, L, ℵ₀, θ] := by
  have hX : #X = θ := (card_eq_mk (X := X)).symm.trans (congrFun hv 5)
  obtain ⟨S, he⟩ := le_mk_iff_exists_set.mp (hs.trans_eq hX.symm)
  have hw : weight X < #S := (show weight X = μ from congrFun hv 2).trans_lt (hμ.trans_eq he.symm)
  refine ⟨SequencePuncture.Point S, inferInstance, inferInstance, inferInstance, ?_⟩
  rw [SequencePuncture.vec S hw (congrFun hv 4), he, show cellularity X = c from congrFun hv 0,
    show density X = μ from congrFun hv 1, show lindelofDegree X = L from congrFun hv 3,
    show card X = θ from congrFun hv 5]

assert_standard_axioms SingularTests.exists_weight

end TopologyByExample.Cardinals

end

end _Consolidated_010
