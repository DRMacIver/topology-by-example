/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer116
public import VaughtConjecture.Layer123
public import VaughtConjecture.Layer124
public import VaughtConjecture.Layer125

/-!
# `VaughtConjecture.Layer128`

DAG-level consolidated bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.ReceivingRankLift
section _Consolidated_001

/-! # Literal lower readback by a cap-preserving rank table

The low rank segment retains the actual ambient chart. The high segment is
the finite maximum of the prescribed values already encountered. Distinct
prescriptions and literal top are retained without synchronizing physical
sections with raw receiving fields.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingRankLift
open Transform Value ExtOrd SharpWitnessComposition FullRowLifting
open LadderScalarRendering
noncomputable section

/-- Every occupied rank has an actual field representative. -/
theorem exists_field_rank {X : Type*} [Fintype X] (a : X → ExtOrd) {i : ℕ}
    (hi : 0 < i) (hic : i ≤ (values a).card) : ∃ f, fieldRank a f = i := by
  classical
  let S := values a
  have he : S.image (rank S) = Finset.Icc 1 S.card := by
    apply Finset.eq_of_subset_of_card_le
    · intro n hn
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hn
      exact Finset.mem_Icc.mpr ⟨rank_pos hx, rank_le_card _ _⟩
    · have hinj : Set.InjOn (rank S) S := by
        intro x hx y hy hxy
        rcases lt_trichotomy x y with h | h | h
        · exact ((rank_strict hy h).ne hxy).elim
        · exact h
        · exact ((rank_strict hx h).ne hxy.symm).elim
      rw [Finset.card_image_of_injOn hinj, Nat.card_Icc]
      omega
  have hm : i ∈ S.image (rank S) := by rw [he]; exact Finset.mem_Icc.mpr ⟨hi, hic⟩
  obtain ⟨x, hx, hxi⟩ := Finset.mem_image.mp hm
  obtain ⟨_, f, hf⟩ := mem_values.mp hx
  exact ⟨f, by change rank S (a f) = i; rw [hf]; exact hxi⟩

open Classical in
def table {X : Type*} [Fintype X] (r : X → ℕ) (p : X → ExtOrd)
    (f : ℕ → ExtOrd) (k : ℕ) (γ : ExtOrd) (i : ℕ) : ExtOrd :=
  if i < k then f i else max γ ((Finset.univ.filter (fun d => r d ≤ i)).sup p)

/-- Ordered private requirements have a literal extension of the frozen rank
prefix. Every high rank stays above the original cap. -/
theorem exists_table {X : Type*} [Finite X] (a b : X → ℕ) (p : X → ExtOrd)
    (f : ℕ → ExtOrd) {k : ℕ} {γ : ExtOrd}
    (hk : 0 < k) (hf : Monotone f) (h0 : f 0 = ⊥)
    (hfv : ∀ i, SelfVis 1 (f i)) (hpv : ∀ d, SelfVis 1 (p d)) (hγ : SelfVis 1 γ)
    (hlow : ∀ i, i < k → f i < γ) (hreach : γ ≤ f k)
    (hprefix : ∀ d, min (a d) k = min (b d) k)
    (hag : ∀ d, min (f (a d)) γ = min (p d) γ)
    (horder : ∀ d e, b d ≤ b e → p d ≤ p e) :
    ∃ g, Monotone g ∧ g 0 = ⊥ ∧ (∀ i, SelfVis 1 (g i)) ∧
      (∀ i, i < k → g i = f i) ∧ γ ≤ g k ∧ ∀ d, g (b d) = p d := by
  classical
  let : Fintype X := Fintype.ofFinite X
  let g := table b p f k γ
  have glow (i) (hi : i < k) : g i = f i := ite_eq_left hi
  have ghigh (i) (hi : k ≤ i) :
      g i = max γ ((Finset.univ.filter (fun d => b d ≤ i)).sup p) := ite_eq_right (not_lt.mpr hi)
  have gh (i) (hi : k ≤ i) : γ ≤ g i := by rw [ghigh i hi]; exact le_max_left _ _
  refine ⟨g, ?_, (glow 0 hk).trans h0, ?_, glow, gh k le_rfl, ?_⟩
  · intro i j hij
    by_cases hj : j < k
    · rw [glow i (hij.trans_lt hj), glow j hj]; exact hf hij
    · by_cases hi : i < k
      · rw [glow i hi]; exact (hlow i hi).le.trans (gh j (not_lt.mp hj))
      · rw [ghigh i (not_lt.mp hi), ghigh j (not_lt.mp hj)]
        apply max_le_max_left
        apply Finset.sup_le
        intro d hd
        exact Finset.le_sup (f := p) (Finset.mem_filter.mpr
          ⟨Finset.mem_univ _, (Finset.mem_filter.mp hd).2.trans hij⟩)
  · intro i
    by_cases hi : i < k
    · rw [glow i hi]; exact hfv i
    · rw [ghigh i (not_lt.mp hi)]
      apply selfVis_max hγ
      exact Finset.sup_induction (selfVis_bot 1) (fun _ ha _ hb => selfVis_max ha hb)
        (fun d _ => hpv d)
  · intro d
    by_cases hd : b d < k
    · have he : a d = b d := by have := hprefix d; omega
      rw [glow _ hd]
      exact PairedSlotEncoding.eq_of_cap_eq_lt (he ▸ hag d) (hlow _ hd)
    · have ha : k ≤ a d := by have := hprefix d; omega
      have hpd : γ ≤ p d := by
        apply min_eq_right_iff.mp
        exact (hag d).symm.trans (min_eq_right (hreach.trans (hf ha)))
      rw [ghigh _ (not_lt.mp hd)]
      apply le_antisymm
      · exact max_le hpd (Finset.sup_le (fun e he => horder e d (Finset.mem_filter.mp he).2))
      · exact (Finset.le_sup (s := Finset.univ.filter (fun e => b e ≤ b d)) (f := p)
          (Finset.mem_filter.mpr ⟨Finset.mem_univ d, le_rfl⟩)).trans
          (le_max_right _ _)

/-- A bounded grade-one map reads every actual rung, including the long tip.
Lawfulness of its physical image is subsequently obtained by positive-cap
transport, not by claiming arbitrary faithful composition. -/
theorem exists_rank_decoder (H : ℕ) (g : ℕ → ExtOrd) (hg : Monotone g)
    (h0 : g 0 = ⊥) (hv : ∀ i, SelfVis 1 (g i)) :
    ∃ τ, BoundedMap 1 τ ∧ ∀ i, i ≤ H → τ (SupportLadderRows.source H i) = g i := by
  let s : Fin (H + 1) → ExtOrd := fun i => SupportLadderRows.source H i
  let v : Fin (H + 1) → ExtOrd := fun i => g i
  have ho : ∀ i j, s i ≤ s j → v i ≤ v j := by
    intro i j h
    have hh := (SupportLadderRows.source_le_iff H i j).mp h
    rw [min_eq_left (by omega : i.val ≤ H), min_eq_left (by omega : j.val ≤ H)] at hh
    exact hg hh
  have hz : ∀ i, s i = ⊥ → v i = ⊥ := by
    intro i h
    have hh := (SupportLadderRows.source_bot_iff H i).mp h
    rw [min_eq_left (by omega : i.val ≤ H)] at hh
    exact (congrArg g hh).trans h0
  refine ⟨orderInterpolate s v,
    orderInterpolate_bounded (fun i => SupportLadderRows.source_visible _ _) (fun i => hv i), ?_⟩
  intro i hi
  exact orderInterpolate_read ho hz ⟨i, by omega⟩

end
end VaughtConjecture.Knight.ReceivingRankLift

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthGradeOneSource
section _Consolidated_002

/-! # Actual chart to admitted growth source

The first-reaching separator and lawful source prescription are constructed.
The proof adapts the rank encoding of `LowOnlyGradeOneSource`, but consumes
the growth private fibre and the distinct pre-activation donor fibre.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.Growth
open Transform Value ExtOrd CappedDonor CanonicalPairedInverse
open LadderScalarRendering SharpWitnessComposition
noncomputable section
variable {n J r : ℕ} {P : SemScheme (n + 1)} {C : SemScheme J}
  {F : SemScheme r} {fP : Fin r ↪ Fin (n + 1)}
  {hvP : Finset.univ.image fP ∈ P.scheme.plan} {hP : P.restrictFace fP hvP = F}
  {fC : Fin r ↪ Fin J} {hvC : Finset.univ.image fC ∈ C.scheme.plan}
  {hC : C.restrictFace fC hvC = F}
  (X : RelativeData C.scheme C.rows P.scheme P.rows)
  (R : RootAttachment F fP hvP hP fC hvC hC X)

theorem anchor_visible_one (a : Catalogue X 1) (d : Field C.scheme P.scheme) :
    SelfVis 1 (a.val d) := by
  obtain ⟨S, hS, he⟩ := a.property.2
  rw [← he]
  exact hS.visible d

/-- A positive visible canonical grade-one field is an actual grid endpoint. -/
theorem anchor_grid_one (a : Catalogue X 1) (d : Field C.scheme P.scheme)
    (hd : a.val d ≠ ⊥) : ∃ B, grid 1 B = a.val d := by
  rcases (ExtOrd.mem_codedAlphabet_iff.mp
    (CanonicalPairedProfiles.inventory_coded _ _ a.property.1 d)) with hz | ⟨b, i, _, _, he⟩
  · exact (hd hz).elim
  have hvis := anchor_visible_one X a d
  have hs := CanonicalPairedProfiles.inventory_short _ _ a.property.1 d
  change SelfVis 1 (a.val d) at hvis
  rw [he, selfVis_ofOrd_iff] at hvis
  rw [he] at hs
  simp only [Short, ofOrd_ne_bot, ofOrd_ne_top, false_or, ofOrd_inj] at hs
  obtain ⟨_, rfl, hs⟩ := hs
  have hf : finitePart (Ordinal.omega0 * b + i) = i := by
    simpa only [limitPart_omega0_mul] using
      finitePart_limitPart_add_nat (Ordinal.omega0 * b) i
  rw [hf] at hvis hs
  have hi : i = 1 := le_antisymm hs hvis
  subst i
  exact ⟨b, he.symm⟩

local instance : Fintype (C.scheme.below (Finset.univ, 1)) := Fintype.ofFinite _

include R in
/-- The chart, prescription and original cap determine a lawful encoded private
source and an actual member of the unchanged birth-grade catalogue. -/
theorem exists_private_rank_repair (a : Catalogue X 1) {σ : ExtOrd → ExtOrd}
    (hσ : Witness (gTop 1) σ)
    {p : C.scheme.below (Finset.univ, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (Finset.univ, 1) p)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (σ (SupportLadderRows.source (RelativeLadderLayer.rungs
        (X := Field C.scheme P.scheme)) (fieldRank a.val (.inl d.1)))) γ = min (p d) γ)
    (c : C.scheme.below (Finset.univ, 1)) (hactive : γ < p c) :
    ∃ b : Catalogue X 1, ∃ ν : ExtOrd → ExtOrd, ∃ B : ℕ,
      BoundedMap 1 ν ∧
      (∀ f, a.val f < grid 1 B ↔
        σ (SupportLadderRows.source (RelativeLadderLayer.rungs (X := Field C.scheme P.scheme))
          (fieldRank a.val f)) < γ) ∧
      (∀ d, ν (b.val (.inl d.1)) = p d) ∧
      ∀ f, min (a.val f) (grid 1 B) = min (b.val f) (grid 1 B) := by
  classical
  let H := RelativeLadderLayer.rungs (X := Field C.scheme P.scheme)
  let v : Field C.scheme P.scheme → ExtOrd :=
    fun f => σ (SupportLadderRows.source H (fieldRank a.val f))
  let high := Finset.univ.filter (fun f => γ ≤ v f)
  have hact : γ ≤ v (.inl c.1) :=
    min_eq_right_iff.mp ((hag c).trans (min_eq_right hactive.le))
  obtain ⟨f, hf, hmin⟩ := Finset.exists_min_image high a.val
    ⟨.inl c.1, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hact⟩⟩
  have hfg : γ ≤ v f := (Finset.mem_filter.mp hf).2
  have hbot (x) (hx : a.val x = ⊥) : v x = ⊥ := by
    simp only [v, fieldRank, hx, rank_bot (bot_not_values _), SupportLadderRows.source_zero,
      hσ.bot]
  have hfb : a.val f ≠ ⊥ := fun hz => hpos.not_ge (hfg.trans_eq (hbot f hz))
  obtain ⟨B, hB⟩ := anchor_grid_one X a f hfb
  have hcut (d) : a.val d < grid 1 B ↔ v d < γ := by
    rw [hB]
    constructor
    · intro hd
      by_contra hn
      exact hd.not_ge (hmin d (Finset.mem_filter.mpr ⟨Finset.mem_univ _, not_lt.mp hn⟩))
    · intro hd
      by_contra hn
      exact hd.not_ge (hfg.trans (hσ.mono (SupportLadderRows.source_mono H
        (rank_mono (values a.val) (not_lt.mp hn)))))
  let s : C.scheme.below (Finset.univ, 1) → ExtOrd := fun d => a.val (.inl d.1)
  have halign (d) (hd : γ < p d) : grid 1 B ≤ s d := by
    apply not_lt.mp
    intro hl
    have hh := (hcut (.inl d.1)).mp hl
    have he := hag d
    rw [min_eq_left hh.le, min_eq_right hd.le] at he
    exact hh.ne he
  have hroom : grid 1 B < ofOrd (Ordinal.omega0 * (↑(B + 1) : Ordinal)) :=
    ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (Nat.lt_succ_self B)) 1)
  obtain ⟨S, hS, heS⟩ := a.property.2
  have hs : RespectsSemanticsBelow C.rows (Finset.univ, 1) s := by
    have he : s = (fun d : C.scheme.below (Finset.univ, 1) => S.privateValues d.1) :=
      funext (fun d => (congrFun heS (.inl d.1)).symm)
    exact he ▸ hS.private_lawful
  let p' := AlignedCutEncoding.encode s p 1 (B + 1) (grid 1 B) γ
  have hp' : RespectsSemanticsBelow C.rows (Finset.univ, 1) p' :=
    AlignedCutEncoding.encode_respects hs hp (fun d => d.2.2)
      (grid_visible 1 B) (ofOrd_ne_bot _) hγ hroom halign
  have hp'cap (d) : min (p' d) (grid 1 B) = min (S.privateValues d.1) (grid 1 B) := by
    rw [show S.privateValues d.1 = s d from congrFun heS (.inl d.1)]
    exact AlignedCutEncoding.encode_cap s p hroom halign d
  have hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field C.scheme P.scheme) 1 :=
    heS.symm ▸ a.property.1
  obtain ⟨U, _, hU, _, _, _, ⟨r⟩⟩ := R.private_protected_all (by decide) hS hcanon hp' hp'cap
  obtain ⟨τ, hτ, hτcut, hτread⟩ := ReceivingCutDecoder.exists_chart
    (anchor_visible_one X a)
    (fun f => CappedDonor.Ref.selfVis_map hσ le_rfl (SupportLadderRows.source_visible _ _))
    (grid_visible 1 B) (ofOrd_ne_bot _) hγ
    (fun f g h => hσ.mono (SupportLadderRows.source_mono H (rank_mono (values a.val) h)))
    hbot hcut
  let μ := PaddedSourceDecoder.extend (RelativePrefixEncoding.inventory p γ) 1 (B + 1) τ γ
  have hμ : BoundedMap 1 μ := ReceivingCutDecoder.extend_bounded _ hτ hγ
  have hμread (d) : μ (p' d) = p d := by
    apply AlignedCutEncoding.decode_encode s p hτ.mono hroom hτcut.ge
    intro e
    have hh := hτread (.inl e.1)
    change τ (s e) = min (v (.inl e.1)) γ at hh
    rw [hh, min_assoc, min_self]
    exact hag e
  let ν := μ ∘ r.decoder
  have hν : BoundedMap 1 ν := by
    refine ⟨by dsimp only [ν, Function.comp_apply]; rw [r.witness.bot, hμ.bot],
      hμ.mono.comp r.witness.mono, ?_⟩
    intro x k i hk hi
    dsimp only [ν, Function.comp_apply]
    rw [r.witness.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi,
      hμ.comm _ k i hk hi]
  refine ⟨⟨r.encoded.profile, r.canonical, r.encoded, r.admitted, rfl⟩, ν, B, hν, hcut, ?_, ?_⟩
  · intro d
    change μ (r.decoder (r.encoded.profile (.inl d.1))) = p d
    rw [r.readback]
    exact (congrArg μ (hU d)).trans (hμread d)
  · intro f
    exact (congrArg (fun z => min (z f) (grid 1 B)) heS).symm.trans (r.prefix_eq f).symm

local instance : Fintype (P.scheme.below (Finset.univ, 1)) := Fintype.ofFinite _

include R in
/-- The chart, prescription and original cap determine a lawful encoded donor
source and an actual member of the unchanged birth-grade catalogue. -/
theorem exists_donor_rank_repair (hN : 1 < X.req.N) (a : Catalogue X 1) {σ : ExtOrd → ExtOrd}
    (hσ : Witness (gTop 1) σ)
    {p : P.scheme.below (Finset.univ, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow P.rows (Finset.univ, 1) p)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (σ (SupportLadderRows.source (RelativeLadderLayer.rungs
        (X := Field C.scheme P.scheme)) (fieldRank a.val (.inr d.1)))) γ = min (p d) γ)
    (c : P.scheme.below (Finset.univ, 1)) (hactive : γ < p c) :
    ∃ b : Catalogue X 1, ∃ ν : ExtOrd → ExtOrd, ∃ B : ℕ,
      BoundedMap 1 ν ∧
      (∀ f, a.val f < grid 1 B ↔
        σ (SupportLadderRows.source (RelativeLadderLayer.rungs (X := Field C.scheme P.scheme))
          (fieldRank a.val f)) < γ) ∧
      (∀ d, ν (b.val (.inr d.1)) = p d) ∧
      ∀ f, min (a.val f) (grid 1 B) = min (b.val f) (grid 1 B) := by
  classical
  let H := RelativeLadderLayer.rungs (X := Field C.scheme P.scheme)
  let v : Field C.scheme P.scheme → ExtOrd :=
    fun f => σ (SupportLadderRows.source H (fieldRank a.val f))
  let high := Finset.univ.filter (fun f => γ ≤ v f)
  have hact : γ ≤ v (.inr c.1) :=
    min_eq_right_iff.mp ((hag c).trans (min_eq_right hactive.le))
  obtain ⟨f, hf, hmin⟩ := Finset.exists_min_image high a.val
    ⟨.inr c.1, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hact⟩⟩
  have hfg : γ ≤ v f := (Finset.mem_filter.mp hf).2
  have hbot (x) (hx : a.val x = ⊥) : v x = ⊥ := by
    simp only [v, fieldRank, hx, rank_bot (bot_not_values _), SupportLadderRows.source_zero,
      hσ.bot]
  have hfb : a.val f ≠ ⊥ := fun hz => hpos.not_ge (hfg.trans_eq (hbot f hz))
  obtain ⟨B, hB⟩ := anchor_grid_one X a f hfb
  have hcut (d) : a.val d < grid 1 B ↔ v d < γ := by
    rw [hB]
    constructor
    · intro hd
      by_contra hn
      exact hd.not_ge (hmin d (Finset.mem_filter.mpr ⟨Finset.mem_univ _, not_lt.mp hn⟩))
    · intro hd
      by_contra hn
      exact hd.not_ge (hfg.trans (hσ.mono (SupportLadderRows.source_mono H
        (rank_mono (values a.val) (not_lt.mp hn)))))
  let s : P.scheme.below (Finset.univ, 1) → ExtOrd := fun d => a.val (.inr d.1)
  have halign (d) (hd : γ < p d) : grid 1 B ≤ s d := by
    apply not_lt.mp
    intro hl
    have hh := (hcut (.inr d.1)).mp hl
    have he := hag d
    rw [min_eq_left hh.le, min_eq_right hd.le] at he
    exact hh.ne he
  have hroom : grid 1 B < ofOrd (Ordinal.omega0 * (↑(B + 1) : Ordinal)) :=
    ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (Nat.lt_succ_self B)) 1)
  obtain ⟨S, hS, heS⟩ := a.property.2
  have hs : RespectsSemanticsBelow P.rows (Finset.univ, 1) s := by
    have he : s = (fun d : P.scheme.below (Finset.univ, 1) => S.donorValues d.1) :=
      funext (fun d => (congrFun heS (.inr d.1)).symm)
    exact he ▸ hS.donor_lawful
  let p' := AlignedCutEncoding.encode s p 1 (B + 1) (grid 1 B) γ
  have hp' : RespectsSemanticsBelow P.rows (Finset.univ, 1) p' :=
    AlignedCutEncoding.encode_respects hs hp (fun d => d.2.2)
      (grid_visible 1 B) (ofOrd_ne_bot _) hγ hroom halign
  have hp'cap (d) : min (p' d) (grid 1 B) = min (S.donorValues d.1) (grid 1 B) := by
    rw [show S.donorValues d.1 = s d from congrFun heS (.inr d.1)]
    exact AlignedCutEncoding.encode_cap s p hroom halign d
  have hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field C.scheme P.scheme) 1 :=
    heS.symm ▸ a.property.1
  obtain ⟨U, _, hU, _, _, _, ⟨r⟩⟩ := R.donor_protected_before (by decide) hN hS hcanon hp' hp'cap
  obtain ⟨τ, hτ, hτcut, hτread⟩ := ReceivingCutDecoder.exists_chart
    (anchor_visible_one X a)
    (fun f => CappedDonor.Ref.selfVis_map hσ le_rfl (SupportLadderRows.source_visible _ _))
    (grid_visible 1 B) (ofOrd_ne_bot _) hγ
    (fun f g h => hσ.mono (SupportLadderRows.source_mono H (rank_mono (values a.val) h)))
    hbot hcut
  let μ := PaddedSourceDecoder.extend (RelativePrefixEncoding.inventory p γ) 1 (B + 1) τ γ
  have hμ : BoundedMap 1 μ := ReceivingCutDecoder.extend_bounded _ hτ hγ
  have hμread (d) : μ (p' d) = p d := by
    apply AlignedCutEncoding.decode_encode s p hτ.mono hroom hτcut.ge
    intro e
    have hh := hτread (.inr e.1)
    change τ (s e) = min (v (.inr e.1)) γ at hh
    rw [hh, min_assoc, min_self]
    exact hag e
  let ν := μ ∘ r.decoder
  have hν : BoundedMap 1 ν := by
    refine ⟨by dsimp only [ν, Function.comp_apply]; rw [r.witness.bot, hμ.bot],
      hμ.mono.comp r.witness.mono, ?_⟩
    intro x k i hk hi
    dsimp only [ν, Function.comp_apply]
    rw [r.witness.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi,
      hμ.comm _ k i hk hi]
  refine ⟨⟨r.encoded.profile, r.canonical, r.encoded, r.admitted, rfl⟩, ν, B, hν, hcut, ?_, ?_⟩
  · intro d
    change μ (r.decoder (r.encoded.profile (.inr d.1))) = p d
    rw [r.readback]
    exact (congrArg μ (hU d)).trans (hμread d)
  · intro f
    exact (congrArg (fun z => min (z f) (grid 1 B)) heS).symm.trans (r.prefix_eq f).symm

end
end VaughtConjecture.Knight.Growth

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GrowthGradeOneLift
section _Consolidated_003

/-! # All-cap original-face lifting on the growth padded base

The rank-table endgame of `LowOnlyGradeOneLift` is reused on the growth
catalogue. Both public endpoints construct their source repair from the
arbitrary physical query; the donor endpoint uses the pre-activation fibre.
Caps are proved at every occurrence before positive-cap transport is applied.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthOrderedBase
open Transform Value ExtOrd AmalgamationPlan Growth CanonicalPairedInverse
open LadderScalarRendering SharpWitnessComposition RelativeLadderLayer
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A)

local notation "L" => scheme I X hA
local notation "E" => semantics I X hA hB hC
local notation "H" => rungs (X := Field I.right.scheme I.left.scheme)

def source (a : Catalogue X 1) (d : Cell L) : ExtOrd :=
  image I.boundary hA (field I) (fields I X) a (SupportLadderRows.source H) d

theorem source_eq (a : Catalogue X 1) (d : Cell L) :
    source I X hA a d = ladderRow I.boundary hA (field I) (fields I X)
      (SupportLadderRows.leaf (Nat.succ_pos _) a) d := rfl

include T in
theorem source_lawful (a : Catalogue X 1) :
    RespectsSemanticsBelow E (A, 1) (fun d => source I X hA a d.1) := by
  simp only [source_eq]
  exact ladder_respects I.boundary I.rows hA (field I) (fields I X) (proper I hB hC)
    (anchor_lawful I X T) _

section Face
variable {s : ℕ} (O : SemScheme s)
  (incl : O.scheme.below (Finset.univ, 1) → I.boundary.below (A, 1))
  (pick : Cell O.scheme → Field I.right.scheme I.left.scheme)
  (hfield : ∀ a : Catalogue X 1, ∀ d, a.val (field I (incl d).1) = a.val (pick d.1))

local instance : Fintype (O.scheme.below (Finset.univ, 1)) := Fintype.ofFinite _

include hfield in
theorem source_face (a : Catalogue X 1) (d : O.scheme.below (Finset.univ, 1)) :
    source I X hA a (oldAt I X hA (incl d)).1 =
      SupportLadderRows.source H (fieldRank a.val (pick d.1)) := by
  simp only [source, oldAt, image, rankIndex_old, ranks, fieldRank, fields, hfield a d]

include T hfield in
private theorem face_active_lift
    (repair : ∀ (a : Catalogue X 1) {σ : ExtOrd → ExtOrd}, Witness (gTop 1) σ →
      ∀ {p : O.scheme.below (Finset.univ, 1) → ExtOrd},
      RespectsSemanticsBelow O.rows (Finset.univ, 1) p →
      ∀ {γ : ExtOrd}, SelfVis 1 γ → ⊥ < γ →
      (∀ d, min (σ (SupportLadderRows.source H (fieldRank a.val (pick d.1)))) γ = min (p d) γ) →
      ∀ c, γ < p c →
      ∃ b : Catalogue X 1, ∃ ν : ExtOrd → ExtOrd, ∃ B : ℕ,
        BoundedMap 1 ν ∧
        (∀ f, a.val f < grid 1 B ↔ σ (SupportLadderRows.source H (fieldRank a.val f)) < γ) ∧
        (∀ d, ν (b.val (pick d.1)) = p d) ∧
        ∀ f, min (a.val f) (grid 1 B) = min (b.val f) (grid 1 B))
    {p : O.scheme.below (Finset.univ, 1) → ExtOrd} {q : (L).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow O.rows (Finset.univ, 1) p)
    (hq : RespectsSemanticsBelow E (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (q (oldAt I X hA (incl d))) γ = min (p d) γ)
    (c : O.scheme.below (Finset.univ, 1)) (hactive : γ < p c) :
    ∃ w : (L).below (A, 1) → ExtOrd, RespectsSemanticsBelow E (A, 1) w ∧
      (∀ d, w (oldAt I X hA (incl d)) = p d) ∧ ∀ d, min (w d) γ = min (q d) γ := by
  classical
  let Z := (zero : State I.right.scheme I.left.scheme).normalize 1
  have hz := normalize_admitted X (by decide : 1 ≤ 1) (zero_admitted X 1)
  have hzc : Z.profile ∈ CanonicalPairedProfiles.inventory
      (Field I.right.scheme I.left.scheme) 1 :=
    normalize_inventory 1 (fun d => by cases d <;> exact bot_ne_top)
  let seed : Catalogue X 1 := ⟨Z.profile, hzc, Z, hz, rfl⟩
  obtain ⟨a, σ, hσ, _, hread⟩ :=
    exists_capped_leaf_chart I.boundary I.rows hA (field I) (fields I X) (proper I hB hC) seed hq hγ
  have hread' (d) : σ (source I X hA a d.1) = min (q d) γ := by
    rw [source_eq]; exact hread d
  have hpr (d) : min (σ (SupportLadderRows.source H (fieldRank a.val (pick d.1)))) γ =
      min (p d) γ := by
    rw [← source_face I X hA O incl pick hfield a d,
      hread', min_assoc, min_self]
    exact hag d
  obtain ⟨b, ν, B, hν, hcut, hνread, hpref⟩ :=
    repair a hσ hp hγ hpos hpr c hactive
  let δ := grid 1 B
  let k := next (values a.val) δ
  let f : ℕ → ExtOrd := fun i => σ (SupportLadderRows.source H i)
  have hf : Monotone f := hσ.mono.comp (SupportLadderRows.source_mono H)
  have hf0 : f 0 = ⊥ := by simp only [f, SupportLadderRows.source_zero, hσ.bot]
  have hfv (i) : SelfVis 1 (f i) :=
    CappedDonor.Ref.selfVis_map hσ le_rfl (SupportLadderRows.source_visible _ _)
  have hfieldc : δ ≤ a.val (pick c.1) := by
    apply not_lt.mp
    intro hh
    have hl := (hcut (pick c.1)).mp hh
    have he := hpr c
    rw [min_eq_left hl.le, min_eq_right hactive.le] at he
    exact hl.ne he
  have hcmem : a.val (pick c.1) ∈ values a.val :=
    mem_values.mpr ⟨ne_of_gt ((bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)).trans_le hfieldc), _, rfl⟩
  have hkc : k ≤ (values a.val).card := by
    apply le_trans _ (rank_le_card _ (a.val (pick c.1)))
    apply not_lt.mp
    intro h
    exact ((rank_lt_next hcmem).mp h).not_ge hfieldc
  have hkpos : 0 < k := Nat.succ_pos _
  have hkbound : k ≤ H := hkc.trans ((values_card_le a.val).trans (Nat.le_succ _))
  have hab : FiniteProfileControllers.Agree (fieldRank a.val) (fieldRank b.val) k :=
    fieldRank_agreement (bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)) hpref
  have hlow (i) (hi : i < k) : f i < γ := by
    by_cases hz : i = 0
    · rw [hz, hf0]; exact hpos
    obtain ⟨d, hd⟩ := ReceivingRankLift.exists_field_rank a.val
      (Nat.pos_of_ne_zero hz) (hi.le.trans hkc)
    have hdb : a.val d ≠ ⊥ := by
      intro he
      have hr : fieldRank a.val d = 0 := by simp only [fieldRank, he, rank_bot (bot_not_values _)]
      exact hz (hd.symm.trans hr)
    have hr : fieldRank a.val d < next (values a.val) δ := hd ▸ hi
    have hl := (rank_lt_next (mem_values.mpr ⟨hdb, d, rfl⟩)).mp hr
    simpa only [hd] using (hcut d).mp hl
  have hreach : γ ≤ f k := by
    obtain ⟨d, hd⟩ := ReceivingRankLift.exists_field_rank a.val hkpos hkc
    apply not_lt.mp
    intro hl
    have hlt : a.val d < δ := (hcut d).mpr (by simpa only [hd] using hl)
    have hdb : a.val d ≠ ⊥ := by
      intro he
      have hr : fieldRank a.val d = 0 := by simp only [fieldRank, he, rank_bot (bot_not_values _)]
      have := hd.symm.trans hr
      omega
    have hr := (rank_lt_next (mem_values.mpr ⟨hdb, d, rfl⟩)).mpr hlt
    change fieldRank a.val d < k at hr
    rw [show fieldRank a.val d = k from hd] at hr
    exact (lt_irrefl k) hr
  have hpvis (d : O.scheme.below (Finset.univ, 1)) : SelfVis 1 (p d) := by
    have hg : O.scheme.grade d.1 = 1 :=
      le_antisymm d.2.2 (O.scheme.grade_pos d.1)
    exact hg ▸ (hp.orderly d).symm
  have horder (d e : O.scheme.below (Finset.univ, 1))
      (h : fieldRank b.val (pick d.1) ≤ fieldRank b.val (pick e.1)) : p d ≤ p e := by
    rw [← hνread d, ← hνread e]
    apply hν.mono
    by_contra hn
    have hh := not_le.mp hn
    have hm : b.val (pick d.1) ∈ values b.val :=
      mem_values.mpr ⟨ne_of_gt (bot_le.trans_lt hh), _, rfl⟩
    exact (rank_strict hm hh).not_ge h
  obtain ⟨g, hg, hg0, hgv, hglow, hgreach, hgread⟩ := ReceivingRankLift.exists_table
    (fun d : O.scheme.below (Finset.univ, 1) => fieldRank a.val (pick d.1))
    (fun d : O.scheme.below (Finset.univ, 1) => fieldRank b.val (pick d.1)) p f
    hkpos hf hf0 hfv hpvis hγ hlow hreach (fun d => hab (pick d.1)) hpr horder
  obtain ⟨τ, hτ, hτread⟩ := ReceivingRankLift.exists_rank_decoder H g hg hg0 hgv
  have hcaps (d : (L).below (A, 1)) :
      min (τ (source I X hA b d.1)) γ = min (q d) γ := by
    change min (τ (SupportLadderRows.source H
      (rankIndex I.boundary hA (field I) (fields I X) b d.1))) γ = _
    rw [hτread _ (rankIndex_bound I.boundary hA (field I) (fields I X) b d.1), ← hread' d]
    change min (g _) γ = f _
    have hc := FiniteProfileControllers.le_cut hkbound hab
    have hh := rankIndex_agreement I.boundary hA (field I) (fields I X) a b d.1
    change min (rankIndex I.boundary hA (field I) (fields I X) a d.1)
      (FiniteProfileControllers.cut H (fieldRank a.val) (fieldRank b.val)) =
      min (rankIndex I.boundary hA (field I) (fields I X) b d.1)
      (FiniteProfileControllers.cut H (fieldRank a.val) (fieldRank b.val)) at hh
    by_cases hia : rankIndex I.boundary hA (field I) (fields I X) a d.1 < k
    · have he : rankIndex I.boundary hA (field I) (fields I X) b d.1 =
          rankIndex I.boundary hA (field I) (fields I X) a d.1 := by omega
      rw [he, hglow _ hia, min_eq_left (hlow _ hia).le]
    · have hib : k ≤ rankIndex I.boundary hA (field I) (fields I X) b d.1 := by omega
      rw [min_eq_right (hgreach.trans (hg hib))]
      have hle : γ ≤ f (rankIndex I.boundary hA (field I) (fields I X) a d.1) :=
        hreach.trans (hf (not_lt.mp hia))
      have hbound : f (rankIndex I.boundary hA (field I) (fields I X) a d.1) ≤ γ := by
        change σ (source I X hA a d.1) ≤ γ
        rw [hread']; exact min_le_right _ _
      exact le_antisymm hle hbound
  refine ⟨fun d => τ (source I X hA b d.1),
    map_respects_of_positive_cap_agreement
      (source_lawful I X T hA hB hC b) hq
      (fun d => d.2.2) hτ (ne_of_gt hpos) hcaps, ?_, hcaps⟩
  intro d
  exact (congrArg τ (source_face I X hA O incl pick hfield b d)).trans
    ((hτread _ (Nat.le_succ_of_le (fieldRank_le _ _))).trans (hgread d))

end Face

include T in
theorem private_lift
    {p : I.right.scheme.below (Finset.univ, 1) → ExtOrd}
    {q : (L).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, 1) p)
    (hq : RespectsSemanticsBelow E (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ)
    (hag : ∀ d, min (q (privateAt I X hA d)) γ = min (p d) γ) :
    ∃ w, RespectsSemanticsBelow E (A, 1) w ∧
      (∀ d, w (privateAt I X hA d) = p d) ∧
      ∀ d, min (w d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨w, hw, hr⟩ := private_bottom_supply I X T hA hB hC hp
    exact ⟨w, hw, hr, fun _ => by simp only [hz, min_bot_right]⟩
  by_cases hi : ∀ d, p d ≤ γ
  · exact ⟨fun d => min (q d) γ, hq.cap hγ,
      fun d => (hag d).trans (min_eq_left (hi d)),
      fun _ => by rw [min_assoc, min_self]⟩
  obtain ⟨c, hc⟩ := not_forall.mp hi
  apply face_active_lift I X T hA hB hC I.right (privateIncl I) Sum.inl
    (fun a d => ?_) (exists_private_rank_repair X T) hp hq hγ
    (bot_lt_iff_ne_bot.mpr hz) hag c (not_le.mp hc)
  obtain ⟨S, hs, he⟩ := a.property.2
  rw [← he]
  exact field_private I X T hs d.1

include T in
theorem donor_lift (hN : 1 < X.req.N)
    {p : I.left.scheme.below (Finset.univ, 1) → ExtOrd}
    {q : (L).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 1) p)
    (hq : RespectsSemanticsBelow E (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ)
    (hag : ∀ d, min (q (donorAt I X hA d)) γ = min (p d) γ) :
    ∃ w, RespectsSemanticsBelow E (A, 1) w ∧
      (∀ d, w (donorAt I X hA d) = p d) ∧
      ∀ d, min (w d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨w, hw, hr⟩ := donor_bottom_supply I X T hA hB hC hN hp
    exact ⟨w, hw, hr, fun _ => by simp only [hz, min_bot_right]⟩
  by_cases hi : ∀ d, p d ≤ γ
  · exact ⟨fun d => min (q d) γ, hq.cap hγ,
      fun d => (hag d).trans (min_eq_left (hi d)),
      fun _ => by rw [min_assoc, min_self]⟩
  obtain ⟨c, hc⟩ := not_forall.mp hi
  apply face_active_lift I X T hA hB hC I.left (donorIncl I) Sum.inr
    (fun a d => ?_) (exists_donor_rank_repair X T hN) hp hq hγ
    (bot_lt_iff_ne_bot.mpr hz) hag c (not_le.mp hc)
  obtain ⟨S, _, he⟩ := a.property.2
  rw [← he]
  exact field_donor I S d.1

include T in
/-- The intended strict donor-arity geometry discharges pre-activation. -/
theorem donor_lift_of_arity (hsmall : n + 1 < X.req.N)
    {p : I.left.scheme.below (Finset.univ, 1) → ExtOrd}
    {q : (L).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 1) p)
    (hq : RespectsSemanticsBelow E (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ)
    (hag : ∀ d, min (q (donorAt I X hA d)) γ = min (p d) γ) :
    ∃ w, RespectsSemanticsBelow E (A, 1) w ∧
      (∀ d, w (donorAt I X hA d) = p d) ∧
      ∀ d, min (w d) γ = min (q d) γ :=
  donor_lift I X T hA hB hC ((Nat.succ_le_succ (Nat.zero_le n)).trans_lt hsmall)
    hp hq hγ hag

end
end VaughtConjecture.Knight.GrowthOrderedBase

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.LowOnlyGradeOneSource
section _Consolidated_004

/-! # From an actual grade-one chart to an admitted LOW replacement

The separator and lawful encoding are constructed, not alignment hypotheses.
The complete LOW fibre supplies the replacement, and bounded decoding orders
the literal prescription. The physical lift consuming this producer is separate.
The rank-table and bounded interpolation proofs are reused from the checked
fixed receiving construction, without importing its LOW/HIGH family.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnly.Family
open Transform Value ExtOrd CappedDonor CanonicalPairedInverse
open LadderScalarRendering SharpWitnessComposition
noncomputable section
variable {n K : ℕ} {P C : SemScheme n} (F : Family P C K)

theorem Admissible.profile_visible_one {S : State P C} (hS : F.Admissible 1 S)
    (d : Field P C) : SelfVis 1 (S.profile d) := by
  rcases d with d | d | d
  · by_cases hd : 1 < P.scheme.grade d
    · exact hS.futureP d hd
    · have hg : P.scheme.grade d = 1 := le_antisymm (not_lt.mp hd) (P.scheme.grade_pos d)
      exact hg ▸ (hS.lawfulP.orderly
        ⟨d, Finset.subset_univ _, by
          have := F.gap.K_pos; have := F.gap.K_le
          change P.scheme.grade d ≤ min 1 n
          omega⟩).symm
  · by_cases hd : 1 < C.scheme.grade d
    · exact hS.futureC d hd
    · have hg : C.scheme.grade d = 1 := le_antisymm (not_lt.mp hd) (C.scheme.grade_pos d)
      exact hg ▸ (hS.lawfulC.orderly
        ⟨d, Finset.subset_univ _, by
          have := F.gap.K_pos; have := F.gap.K_le
          change C.scheme.grade d ≤ min 1 n
          omega⟩).symm
  · simpa only [State.profile, min_eq_left (Nat.succ_le_of_lt F.gap.K_pos)] using hS.cutoff

theorem anchor_visible_one (a : F.Anchor 1) (d : Field P C) :
    SelfVis 1 (F.fields 1 a d) := by
  obtain ⟨S, hS, he⟩ := a.property.2
  change SelfVis 1 (a.val d)
  rw [← he]
  exact hS.profile_visible_one F d

/-- A positive visible canonical grade-one field is an actual grid endpoint. -/
theorem anchor_grid_one (a : F.Anchor 1) (d : Field P C)
    (hd : F.fields 1 a d ≠ ⊥) : ∃ B, grid 1 B = F.fields 1 a d := by
  rcases (ExtOrd.mem_codedAlphabet_iff.mp
    (CanonicalPairedProfiles.inventory_coded _ _ a.property.1 d)) with hz | ⟨b, i, _, _, he⟩
  · exact (hd hz).elim
  have hvis := F.anchor_visible_one a d
  have hs := CanonicalPairedProfiles.inventory_short _ _ a.property.1 d
  change SelfVis 1 (a.val d) at hvis
  rw [he, selfVis_ofOrd_iff] at hvis
  rw [he] at hs
  simp only [Short, ofOrd_ne_bot, ofOrd_ne_top, false_or, ofOrd_inj] at hs
  obtain ⟨_, rfl, hs⟩ := hs
  have hf : finitePart (Ordinal.omega0 * b + i) = i := by
    simpa only [limitPart_omega0_mul] using
      finitePart_limitPart_add_nat (Ordinal.omega0 * b) i
  rw [hf] at hvis hs
  have hi : i = 1 := le_antisymm hs hvis
  subst i
  exact ⟨b, he.symm⟩

local instance : Fintype (C.scheme.below (effC n 1)) := Fintype.ofFinite _

/-- The chart, prescription and original cap determine a lawful encoded private
source and an actual member of the unchanged birth-grade catalogue. -/
theorem exists_private_rank_repair (a : F.Anchor 1) {σ : ExtOrd → ExtOrd}
    (hσ : Witness (gTop 1) σ)
    {p : C.scheme.below (effC n 1) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC n 1) p)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (σ (SupportLadderRows.source (RelativeLadderLayer.rungs
        (X := Field P C)) (fieldRank a.val (.inr (.inl d.1))))) γ = min (p d) γ)
    (c : C.scheme.below (effC n 1)) (hactive : γ < p c) :
    ∃ b : F.Anchor 1, ∃ ν : ExtOrd → ExtOrd, ∃ B : ℕ,
      BoundedMap 1 ν ∧
      (∀ f, a.val f < grid 1 B ↔
        σ (SupportLadderRows.source (RelativeLadderLayer.rungs (X := Field P C))
          (fieldRank a.val f)) < γ) ∧
      (∀ d, ν (b.val (.inr (.inl d.1))) = p d) ∧
      ∀ f, min (a.val f) (grid 1 B) = min (b.val f) (grid 1 B) := by
  classical
  let H := RelativeLadderLayer.rungs (X := Field P C)
  let v : Field P C → ExtOrd := fun f => σ (SupportLadderRows.source H (fieldRank a.val f))
  let high := Finset.univ.filter (fun f => γ ≤ v f)
  have hact : γ ≤ v (.inr (.inl c.1)) :=
    min_eq_right_iff.mp ((hag c).trans (min_eq_right hactive.le))
  obtain ⟨f, hf, hmin⟩ := Finset.exists_min_image high a.val
    ⟨.inr (.inl c.1), Finset.mem_filter.mpr ⟨Finset.mem_univ _, hact⟩⟩
  have hfg : γ ≤ v f := (Finset.mem_filter.mp hf).2
  have hbot (x) (hx : a.val x = ⊥) : v x = ⊥ := by
    simp only [v, fieldRank, hx, rank_bot (bot_not_values _), SupportLadderRows.source_zero,
      hσ.bot]
  have hfb : a.val f ≠ ⊥ := fun hz => hpos.not_ge (hfg.trans_eq (hbot f hz))
  obtain ⟨B, hB⟩ := F.anchor_grid_one a f hfb
  have hcut (d) : a.val d < grid 1 B ↔ v d < γ := by
    rw [hB]
    constructor
    · intro hd
      by_contra hn
      exact hd.not_ge (hmin d (Finset.mem_filter.mpr ⟨Finset.mem_univ _, not_lt.mp hn⟩))
    · intro hd
      by_contra hn
      exact hd.not_ge (hfg.trans (hσ.mono (SupportLadderRows.source_mono H
        (rank_mono (values a.val) (not_lt.mp hn)))))
  let s : C.scheme.below (effC n 1) → ExtOrd := fun d => a.val (.inr (.inl d.1))
  have halign (d) (hd : γ < p d) : grid 1 B ≤ s d := by
    apply not_lt.mp
    intro hl
    have hh := (hcut (.inr (.inl d.1))).mp hl
    have he := hag d
    rw [min_eq_left hh.le, min_eq_right hd.le] at he
    exact hh.ne he
  have hroom : grid 1 B < ofOrd (Ordinal.omega0 * (↑(B + 1) : Ordinal)) :=
    ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (Nat.lt_succ_self B)) 1)
  obtain ⟨S, hS, heS⟩ := a.property.2
  have hs : RespectsSemanticsBelow C.rows (effC n 1) s := by
    have he : s = S.lowerC 1 := funext (fun d => (congrFun heS (.inr (.inl d.1))).symm)
    exact he ▸ hS.lawfulC
  let p' := AlignedCutEncoding.encode s p 1 (B + 1) (grid 1 B) γ
  have hp' : RespectsSemanticsBelow C.rows (effC n 1) p' :=
    AlignedCutEncoding.encode_respects hs hp (fun d => d.2.2.trans (min_le_left _ _))
      (grid_visible 1 B) (ofOrd_ne_bot _) hγ hroom halign
  have hp'cap (d) : min (p' d) (grid 1 B) = min (S.lowerC 1 d) (grid 1 B) := by
    rw [show S.lowerC 1 d = s d from congrFun heS (.inr (.inl d.1))]
    exact AlignedCutEncoding.encode_cap s p hroom halign d
  have hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field P C) 1 :=
    heS.symm ▸ a.property.1
  obtain ⟨T, _, hT, _, _, ⟨r⟩⟩ := F.private_protected_repair (by decide) hS hcanon hp' hp'cap
  obtain ⟨τ, hτ, hτcut, hτread⟩ := ReceivingCutDecoder.exists_chart
    (F.anchor_visible_one a)
    (fun f => CappedDonor.Ref.selfVis_map hσ le_rfl (SupportLadderRows.source_visible _ _))
    (grid_visible 1 B) (ofOrd_ne_bot _) hγ
    (fun f g h => hσ.mono (SupportLadderRows.source_mono H (rank_mono (values a.val) h)))
    hbot hcut
  let μ := PaddedSourceDecoder.extend (RelativePrefixEncoding.inventory p γ) 1 (B + 1) τ γ
  have hμ : BoundedMap 1 μ := ReceivingCutDecoder.extend_bounded _ hτ hγ
  have hμread (d) : μ (p' d) = p d := by
    apply AlignedCutEncoding.decode_encode s p hτ.mono hroom hτcut.ge
    intro e
    have hh := hτread (.inr (.inl e.1))
    change τ (s e) = min (v (.inr (.inl e.1))) γ at hh
    rw [hh, min_assoc, min_self]
    exact hag e
  let ν := μ ∘ r.decoder
  have hν : BoundedMap 1 ν := by
    refine ⟨by dsimp only [ν, Function.comp_apply]; rw [r.witness.bot, hμ.bot],
      hμ.mono.comp r.witness.mono, ?_⟩
    intro x k i hk hi
    dsimp only [ν, Function.comp_apply]
    rw [r.witness.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi,
      hμ.comm _ k i hk hi]
  refine ⟨r.anchor, ν, B, hν, hcut, ?_, ?_⟩
  · intro d
    change μ (r.decoder (r.encoded.profile (.inr (.inl d.1)))) = p d
    rw [r.readback]
    exact (congrArg μ (congrFun hT d)).trans (hμread d)
  · intro f
    exact (congrArg (fun z => min (z f) (grid 1 B)) heS).symm.trans (r.prefix_eq f).symm

end
end VaughtConjecture.Knight.LowOnly.Family

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.LowOnlyDonorGradeOneSource
section _Consolidated_005

/-! # Donor-side source repair from an actual grade-one chart

The first-reaching represented cut and rank decoding follow
`LowOnlyGradeOneSource.exists_private_rank_repair`. The lawfulness input is the
actual donor restriction, and the asymmetric step consumes
`donor_protected_repair`. The LOW family and its two face roles are never swapped.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnly.Family
open Transform Value ExtOrd CappedDonor CanonicalPairedInverse
open LadderScalarRendering SharpWitnessComposition
noncomputable section
variable {n K : ℕ} {P C : SemScheme n} (F : Family P C K)

local instance donorSourceFintype : Fintype (P.scheme.below (effC n 1)) := Fintype.ofFinite _

/-- The chart, prescription and original cap determine a lawful encoded donor
source and an actual member of the unchanged birth-grade catalogue. -/
theorem exists_donor_rank_repair (a : F.Anchor 1) {σ : ExtOrd → ExtOrd}
    (hσ : Witness (gTop 1) σ)
    {p : P.scheme.below (effC n 1) → ExtOrd}
    (hp : RespectsSemanticsBelow P.rows (effC n 1) p)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (σ (SupportLadderRows.source (RelativeLadderLayer.rungs
        (X := Field P C)) (fieldRank a.val (.inl d.1)))) γ = min (p d) γ)
    (c : P.scheme.below (effC n 1)) (hactive : γ < p c) :
    ∃ b : F.Anchor 1, ∃ ν : ExtOrd → ExtOrd, ∃ B : ℕ,
      BoundedMap 1 ν ∧
      (∀ f, a.val f < grid 1 B ↔
        σ (SupportLadderRows.source (RelativeLadderLayer.rungs (X := Field P C))
          (fieldRank a.val f)) < γ) ∧
      (∀ d, ν (b.val (.inl d.1)) = p d) ∧
      ∀ f, min (a.val f) (grid 1 B) = min (b.val f) (grid 1 B) := by
  classical
  let H := RelativeLadderLayer.rungs (X := Field P C)
  let v : Field P C → ExtOrd := fun f => σ (SupportLadderRows.source H (fieldRank a.val f))
  let high := Finset.univ.filter (fun f => γ ≤ v f)
  have hact : γ ≤ v (.inl c.1) :=
    min_eq_right_iff.mp ((hag c).trans (min_eq_right hactive.le))
  obtain ⟨f, hf, hmin⟩ := Finset.exists_min_image high a.val
    ⟨.inl c.1, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hact⟩⟩
  have hfg : γ ≤ v f := (Finset.mem_filter.mp hf).2
  have hbot (x) (hx : a.val x = ⊥) : v x = ⊥ := by
    simp only [v, fieldRank, hx, rank_bot (bot_not_values _), SupportLadderRows.source_zero,
      hσ.bot]
  have hfb : a.val f ≠ ⊥ := fun hz => hpos.not_ge (hfg.trans_eq (hbot f hz))
  obtain ⟨B, hB⟩ := F.anchor_grid_one a f hfb
  have hcut (d) : a.val d < grid 1 B ↔ v d < γ := by
    rw [hB]
    constructor
    · intro hd
      by_contra hn
      exact hd.not_ge (hmin d (Finset.mem_filter.mpr ⟨Finset.mem_univ _, not_lt.mp hn⟩))
    · intro hd
      by_contra hn
      exact hd.not_ge (hfg.trans (hσ.mono (SupportLadderRows.source_mono H
        (rank_mono (values a.val) (not_lt.mp hn)))))
  let s : P.scheme.below (effC n 1) → ExtOrd := fun d => a.val (.inl d.1)
  have halign (d) (hd : γ < p d) : grid 1 B ≤ s d := by
    apply not_lt.mp
    intro hl
    have hh := (hcut (.inl d.1)).mp hl
    have he := hag d
    rw [min_eq_left hh.le, min_eq_right hd.le] at he
    exact hh.ne he
  have hroom : grid 1 B < ofOrd (Ordinal.omega0 * (↑(B + 1) : Ordinal)) :=
    ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (Nat.lt_succ_self B)) 1)
  obtain ⟨S, hS, heS⟩ := a.property.2
  have hs : RespectsSemanticsBelow P.rows (effC n 1) s := by
    have he : s = S.lowerP 1 := funext (fun d => (congrFun heS (.inl d.1)).symm)
    exact he ▸ hS.lawfulP
  let p' := AlignedCutEncoding.encode s p 1 (B + 1) (grid 1 B) γ
  have hp' : RespectsSemanticsBelow P.rows (effC n 1) p' :=
    AlignedCutEncoding.encode_respects hs hp (fun d => d.2.2.trans (min_le_left _ _))
      (grid_visible 1 B) (ofOrd_ne_bot _) hγ hroom halign
  have hp'cap (d) : min (p' d) (grid 1 B) = min (S.lowerP 1 d) (grid 1 B) := by
    rw [show S.lowerP 1 d = s d from congrFun heS (.inl d.1)]
    exact AlignedCutEncoding.encode_cap s p hroom halign d
  have hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field P C) 1 :=
    heS.symm ▸ a.property.1
  obtain ⟨T, _, hT, _, _, ⟨r⟩⟩ := F.donor_protected_repair (by decide) hS hcanon hp' hp'cap
  obtain ⟨τ, hτ, hτcut, hτread⟩ := ReceivingCutDecoder.exists_chart
    (F.anchor_visible_one a)
    (fun f => CappedDonor.Ref.selfVis_map hσ le_rfl (SupportLadderRows.source_visible _ _))
    (grid_visible 1 B) (ofOrd_ne_bot _) hγ
    (fun f g h => hσ.mono (SupportLadderRows.source_mono H (rank_mono (values a.val) h)))
    hbot hcut
  let μ := PaddedSourceDecoder.extend (RelativePrefixEncoding.inventory p γ) 1 (B + 1) τ γ
  have hμ : BoundedMap 1 μ := ReceivingCutDecoder.extend_bounded _ hτ hγ
  have hμread (d) : μ (p' d) = p d := by
    apply AlignedCutEncoding.decode_encode s p hτ.mono hroom hτcut.ge
    intro e
    have hh := hτread (.inl e.1)
    change τ (s e) = min (v (.inl e.1)) γ at hh
    rw [hh, min_assoc, min_self]
    exact hag e
  let ν := μ ∘ r.decoder
  have hν : BoundedMap 1 ν := by
    refine ⟨by dsimp only [ν, Function.comp_apply]; rw [r.witness.bot, hμ.bot],
      hμ.mono.comp r.witness.mono, ?_⟩
    intro x k i hk hi
    dsimp only [ν, Function.comp_apply]
    rw [r.witness.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi,
      hμ.comm _ k i hk hi]
  refine ⟨r.anchor, ν, B, hν, hcut, ?_, ?_⟩
  · intro d
    change μ (r.decoder (r.encoded.profile (.inl d.1))) = p d
    rw [r.readback]
    exact (congrArg μ (congrFun hT d)).trans (hμread d)
  · intro f
    exact (congrArg (fun z => min (z f) (grid 1 B)) heS).symm.trans (r.prefix_eq f).symm

end
end VaughtConjecture.Knight.LowOnly.Family

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.LowOnlyGradeOneLift
section _Consolidated_006

/-! # Positive-cap private lifting on the padded LOW grade-one layer

The old-boundary interpretation and occurrence map are explicit inputs. No
physical source lawfulness, source cut, replacement anchor, alignment, output
lawfulness or predecessor lift is supplied. Actual installed ladder lawfulness
is derived from the original-boundary interpretation. This module makes no
claim about higher layers or bottom-cap supply.

The rank-table endgame follows `ReceivingGradeOneActiveLift`, specialized here
to the LOW birth-grade catalogue and the actual `RelativeLadderLayer` rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnly.Family
open Transform Value ExtOrd CappedDonor CanonicalPairedInverse
open LadderScalarRendering SharpWitnessComposition RelativeLadderLayer
noncomputable section
variable {n K : ℕ} {P C : SemScheme n} (F : Family P C K)
variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (sem : Semantics D) (hA : 0 < A.card)
  (field : Cell D → Field P C) (hproper : ∀ d, D.scope d ≠ A)
  (hboundary : ∀ S : State P C, F.Admissible 1 S →
    RespectsSemanticsBelow sem (A, 1) (fun d => S.profile (field d.1)))
  (incl : C.scheme.below (effC n 1) → D.below (A, 1))
  (hfield : ∀ (S : State P C), F.Admissible 1 S → ∀ d,
    S.profile (field (incl d).1) = S.v d.1)

local notation "L" => carrier D hA (X := Field P C) (Q := F.Anchor 1)
local notation "E" => rows D sem hA field (F.fields 1) hproper
local notation "H" => rungs (X := Field P C)
local instance : Fintype (C.scheme.below (effC n 1)) := Fintype.ofFinite _

def privateAt (d : C.scheme.below (effC n 1)) : (L).below (A, 1) :=
  ⟨old D hA (incl d).1, by rw [old_index]; exact (incl d).2⟩

include hfield in
theorem anchor_private (a : F.Anchor 1) (d : C.scheme.below (effC n 1)) :
    F.fields 1 a (field (incl d).1) = a.val (.inr (.inl d.1)) := by
  obtain ⟨S, hs, he⟩ := a.property.2
  change a.val (field (incl d).1) = a.val (.inr (.inl d.1))
  rw [← he]
  exact hfield S hs d

def leafSource (a : F.Anchor 1) (d : Cell L) : ExtOrd :=
  image D hA field (F.fields 1) a (SupportLadderRows.source H) d

theorem leafSource_eq (a : F.Anchor 1) (d : Cell L) :
    leafSource F D hA field a d = ladderRow D hA field (F.fields 1)
      (SupportLadderRows.leaf (Nat.succ_pos _) a) d := by
  simp only [leafSource, ladderRow]
  rfl

include hfield in
theorem leafSource_private (a : F.Anchor 1) (d : C.scheme.below (effC n 1)) :
    leafSource F D hA field a (privateAt F D hA incl d).1 =
      SupportLadderRows.source H (fieldRank a.val (.inr (.inl d.1))) := by
  simp only [leafSource, privateAt, image, rankIndex_old, ranks, fieldRank,
    anchor_private F D field incl hfield a d]
  rfl

include hboundary in
theorem leafSource_lawful (a : F.Anchor 1) :
    RespectsSemanticsBelow E (A, 1) (fun d => leafSource F D hA field a d.1) := by
  simp only [leafSource_eq]
  apply ladder_respects D sem hA field (F.fields 1) hproper _ _
  intro b
  obtain ⟨S, hs, he⟩ := b.property.2
  have hv : (fun d : D.below (A, 1) => F.fields 1 b (field d.1)) =
      (fun d => S.profile (field d.1)) := funext (fun d => (congrFun he _).symm)
  exact hv ▸ hboundary S hs

include hboundary hfield in
/-- Arbitrary-input active lifting. All replacement/source data are constructed;
the hypotheses describe only the original boundary and the actual input query. -/
theorem private_active_lift
    {p : C.scheme.below (effC n 1) → ExtOrd} {q : (L).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC n 1) p)
    (hq : RespectsSemanticsBelow E (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (q (privateAt F D hA incl d)) γ = min (p d) γ)
    (c : C.scheme.below (effC n 1)) (hactive : γ < p c) :
    ∃ w : (L).below (A, 1) → ExtOrd, RespectsSemanticsBelow E (A, 1) w ∧
      (∀ d, w (privateAt F D hA incl d) = p d) ∧ ∀ d, min (w d) γ = min (q d) γ := by
  classical
  let Z := (zero : State P C).normalize 1
  have hz := F.normalize_admissible (by decide : 1 ≤ 1) (F.zero_admissible 1)
  have hzc : Z.profile ∈ CanonicalPairedProfiles.inventory (Field P C) 1 :=
    normalize_inventory 1 (fun d => by cases d with
      | inl d => exact bot_ne_top
      | inr d => cases d <;> exact bot_ne_top)
  let seed : F.Anchor 1 := ⟨Z.profile, hzc, Z, hz, rfl⟩
  obtain ⟨a, σ, hσ, _, hread⟩ :=
    exists_capped_leaf_chart D sem hA field (F.fields 1) hproper seed hq hγ
  have hread' (d) : σ (leafSource F D hA field a d.1) = min (q d) γ := by
    rw [leafSource_eq]; exact hread d
  have hpr (d) : min (σ (SupportLadderRows.source H (fieldRank a.val (.inr (.inl d.1))))) γ =
      min (p d) γ := by
    rw [← leafSource_private F D hA field incl hfield a d,
      hread', min_assoc, min_self]
    exact hag d
  obtain ⟨b, ν, B, hν, hcut, hνread, hpref⟩ :=
    F.exists_private_rank_repair a hσ hp hγ hpos hpr c hactive
  let δ := grid 1 B
  let k := next (values a.val) δ
  let f : ℕ → ExtOrd := fun i => σ (SupportLadderRows.source H i)
  have hf : Monotone f := hσ.mono.comp (SupportLadderRows.source_mono H)
  have hf0 : f 0 = ⊥ := by simp only [f, SupportLadderRows.source_zero, hσ.bot]
  have hfv (i) : SelfVis 1 (f i) :=
    CappedDonor.Ref.selfVis_map hσ le_rfl (SupportLadderRows.source_visible _ _)
  have hfieldc : δ ≤ a.val (.inr (.inl c.1)) := by
    apply not_lt.mp
    intro hh
    have hl := (hcut (.inr (.inl c.1))).mp hh
    have he := hpr c
    rw [min_eq_left hl.le, min_eq_right hactive.le] at he
    exact hl.ne he
  have hcmem : a.val (.inr (.inl c.1)) ∈ values a.val :=
    mem_values.mpr ⟨ne_of_gt ((bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)).trans_le hfieldc), _, rfl⟩
  have hkc : k ≤ (values a.val).card := by
    apply le_trans _ (rank_le_card _ (a.val (.inr (.inl c.1))))
    apply not_lt.mp
    intro h
    exact ((rank_lt_next hcmem).mp h).not_ge hfieldc
  have hkpos : 0 < k := Nat.succ_pos _
  have hkbound : k ≤ H := hkc.trans ((values_card_le a.val).trans (Nat.le_succ _))
  have hab : FiniteProfileControllers.Agree (fieldRank a.val) (fieldRank b.val) k :=
    fieldRank_agreement (bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)) hpref
  have hlow (i) (hi : i < k) : f i < γ := by
    by_cases hz : i = 0
    · rw [hz, hf0]; exact hpos
    obtain ⟨d, hd⟩ := ReceivingRankLift.exists_field_rank a.val
      (Nat.pos_of_ne_zero hz) (hi.le.trans hkc)
    have hdb : a.val d ≠ ⊥ := by
      intro he
      have hr : fieldRank a.val d = 0 := by simp only [fieldRank, he, rank_bot (bot_not_values _)]
      exact hz (hd.symm.trans hr)
    have hr : fieldRank a.val d < next (values a.val) δ := hd ▸ hi
    have hl := (rank_lt_next (mem_values.mpr ⟨hdb, d, rfl⟩)).mp hr
    simpa only [hd] using (hcut d).mp hl
  have hreach : γ ≤ f k := by
    obtain ⟨d, hd⟩ := ReceivingRankLift.exists_field_rank a.val hkpos hkc
    apply not_lt.mp
    intro hl
    have hlt : a.val d < δ := (hcut d).mpr (by simpa only [hd] using hl)
    have hdb : a.val d ≠ ⊥ := by
      intro he
      have hr : fieldRank a.val d = 0 := by simp only [fieldRank, he, rank_bot (bot_not_values _)]
      have := hd.symm.trans hr
      omega
    have hr := (rank_lt_next (mem_values.mpr ⟨hdb, d, rfl⟩)).mpr hlt
    change fieldRank a.val d < k at hr
    rw [show fieldRank a.val d = k from hd] at hr
    exact (lt_irrefl k) hr
  have hpvis (d : C.scheme.below (effC n 1)) : SelfVis 1 (p d) := by
    have hg : C.scheme.grade d.1 = 1 :=
      le_antisymm (d.2.2.trans (min_le_left _ _)) (C.scheme.grade_pos d.1)
    exact hg ▸ (hp.orderly d).symm
  have horder (d e : C.scheme.below (effC n 1))
      (h : fieldRank b.val (.inr (.inl d.1)) ≤ fieldRank b.val (.inr (.inl e.1))) : p d ≤ p e := by
    rw [← hνread d, ← hνread e]
    apply hν.mono
    by_contra hn
    have hh := not_le.mp hn
    have hm : b.val (.inr (.inl d.1)) ∈ values b.val :=
      mem_values.mpr ⟨ne_of_gt (bot_le.trans_lt hh), _, rfl⟩
    exact (rank_strict hm hh).not_ge h
  obtain ⟨g, hg, hg0, hgv, hglow, hgreach, hgread⟩ := ReceivingRankLift.exists_table
    (fun d : C.scheme.below (effC n 1) => fieldRank a.val (.inr (.inl d.1)))
    (fun d : C.scheme.below (effC n 1) => fieldRank b.val (.inr (.inl d.1))) p f
    hkpos hf hf0 hfv hpvis hγ hlow hreach (fun d => hab (.inr (.inl d.1))) hpr horder
  obtain ⟨τ, hτ, hτread⟩ := ReceivingRankLift.exists_rank_decoder H g hg hg0 hgv
  have hcaps (d : (L).below (A, 1)) :
      min (τ (leafSource F D hA field b d.1)) γ = min (q d) γ := by
    change min (τ (SupportLadderRows.source H (rankIndex D hA field (F.fields 1) b d.1))) γ = _
    rw [hτread _ (rankIndex_bound D hA field (F.fields 1) b d.1), ← hread' d]
    change min (g _) γ = f _
    have hc := FiniteProfileControllers.le_cut hkbound hab
    have hh := rankIndex_agreement D hA field (F.fields 1) a b d.1
    change min (rankIndex D hA field (F.fields 1) a d.1)
      (FiniteProfileControllers.cut H (fieldRank a.val) (fieldRank b.val)) =
      min (rankIndex D hA field (F.fields 1) b d.1)
      (FiniteProfileControllers.cut H (fieldRank a.val) (fieldRank b.val)) at hh
    by_cases hia : rankIndex D hA field (F.fields 1) a d.1 < k
    · have he : rankIndex D hA field (F.fields 1) b d.1 =
          rankIndex D hA field (F.fields 1) a d.1 := by omega
      rw [he, hglow _ hia, min_eq_left (hlow _ hia).le]
    · have hib : k ≤ rankIndex D hA field (F.fields 1) b d.1 := by omega
      rw [min_eq_right (hgreach.trans (hg hib))]
      have hle : γ ≤ f (rankIndex D hA field (F.fields 1) a d.1) :=
        hreach.trans (hf (not_lt.mp hia))
      have hbound : f (rankIndex D hA field (F.fields 1) a d.1) ≤ γ := by
        change σ (leafSource F D hA field a d.1) ≤ γ
        rw [hread']; exact min_le_right _ _
      exact le_antisymm hle hbound
  refine ⟨fun d => τ (leafSource F D hA field b d.1),
    map_respects_of_positive_cap_agreement
      (leafSource_lawful F D sem hA field hproper hboundary b) hq
      (fun d => d.2.2) hτ (ne_of_gt hpos) hcaps, ?_, hcaps⟩
  intro d
  exact (congrArg τ (leafSource_private F D hA field incl hfield b d)).trans
    ((hτread _ (Nat.le_succ_of_le (fieldRank_le _ _))).trans (hgread d))

include hboundary hfield in
/-- Every positive visible cap, including top; the inactive case is just the
lawful capped ambient, with the literal prescription pinned by its cap. -/
theorem private_positive_lift
    {p : C.scheme.below (effC n 1) → ExtOrd} {q : (L).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC n 1) p)
    (hq : RespectsSemanticsBelow E (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (q (privateAt F D hA incl d)) γ = min (p d) γ) :
    ∃ w : (L).below (A, 1) → ExtOrd, RespectsSemanticsBelow E (A, 1) w ∧
      (∀ d, w (privateAt F D hA incl d) = p d) ∧ ∀ d, min (w d) γ = min (q d) γ := by
  classical
  by_cases hsmall : ∀ d, p d ≤ γ
  · exact ⟨fun d => min (q d) γ, hq.cap hγ,
      fun d => (hag d).trans (min_eq_left (hsmall d)),
      fun _ => by rw [min_assoc, min_self]⟩
  · obtain ⟨c, hc⟩ := not_forall.mp hsmall
    exact private_active_lift F D sem hA field hproper hboundary incl hfield
      hp hq hγ hpos hag c (not_le.mp hc)

end
end VaughtConjecture.Knight.LowOnly.Family

end

end _Consolidated_006
