/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesFrontier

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
  simp only [unitNat, decide_true, zeroNat, Bool.true_eq_false] at h'

theorem tendsto_unitNat : Tendsto unitNat atTop (𝓝 zeroNat) := by
  rw [tendsto_pi_nhds]
  intro k
  refine tendsto_atTop_of_eventually_const (i₀ := k + 1) fun n hn ↦ ?_
  have hne : k ≠ n := by omega
  simp only [unitNat, hne, decide_false, zeroNat]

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
    simp only [image_insert_eq, mem_insert_iff, mem_image, mem_range, exists_exists_eq_and, limPt,
        seqSet, f]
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
      simp only [punctSet, limPt, ha, and_self, ↓reduceIte]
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
          simp only [h, hi]
        | inr n =>
          have hi : eIdx (Sum.inr n) = i := by rw [← h, Equiv.apply_symm_apply]
          simp only [h, hi]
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
        have h0 := congrFun h 0; simp only [zeroNat, Bool.true_eq_false] at h0
      simp only [punctSet, hne, and_false, ↓reduceIte, q]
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
        simp only [punctSet, limPt, a.property, and_self, ↓reduceIte]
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
        ext y; simp only [mem_sUnion, mem_ofPred_eq, mem_iUnion, exists_prop]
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
      ext ⟨n, y⟩; simp only [mem_preimage, mem_iUnion, mem_prod, mem_singleton_iff, mem_ofPred_eq,
          exists_eq_left']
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
          ext ⟨n, y⟩; simp only [mem_preimage, mem_iUnion, mem_prod, mem_singleton_iff,
              mem_ofPred_eq, exists_eq_left']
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
        ext ⟨n, y⟩; simp only [mem_preimage, mem_iUnion, mem_prod, mem_singleton_iff,
            mem_ofPred_eq, exists_eq_left']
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
      ext j; simp only [decide_eq_true_eq, ofPred_eq_eq_singleton, mem_singleton_iff]
    rw [hEq]; exact finite_singleton i⟩
  openSet i := {f : SigmaZero κ | f.val i = true}
  isOpen_openSet i :=
    isOpen_induced_iff.mpr ⟨{f : CantorCube κ | f i = true},
      IsOpen.preimage (continuous_apply i : Continuous fun f : CantorCube κ ↦ f i)
        (isOpen_discrete ({true} : Set Bool)), rfl⟩
  mem_openSet_iff i j := by
    change @decide (j = i) (Classical.propDecidable _) = true ↔ i = j
    classical
    simp only [eq_comm, true_eq_decide_iff]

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
            · simp only [Sum.elim_inl, hy, ↓reduceDIte]
            · simp only [Sum.elim_inr, hy, ↓reduceDIte]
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
          simp only [cantorTwoPowInd, hβα, decide_false]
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
    simp only [eq_comm, true_eq_decide_iff]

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
              simp only [Sum.elim_inl, hy', ↓reduceDIte]
            · simp only [Sum.elim_inr, hy, ↓reduceDIte]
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
        ext d; simp only [preimage_sUnion, mem_iUnion, mem_preimage, exists_prop]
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
      ext d; simp only [preimage_range, mem_univ]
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
          ext f; simp only [mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_preimage,
              mem_singleton_iff]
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
