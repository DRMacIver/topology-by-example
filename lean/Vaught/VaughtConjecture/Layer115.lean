/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer090
public import VaughtConjecture.Layer107
public import VaughtConjecture.Layer111
public import VaughtConjecture.Layer112
public import VaughtConjecture.Layer113

/-!
# `VaughtConjecture.Layer115`

DAG-level consolidated bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.PrivateRowFactorization
section _Consolidated_001

/-! # Private-row factorization with frozen source receipts

This adapter concerns an actual original owner's lower domain. It constructs
the lawful replacement section and its bounded outgoing witness from the old
source and actual prescribed lawfulness. It does not install a receiving
catalogue or assume that arbitrary physical sections are source states.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.PrivateRowFactorization
open Transform Value ExtOrd SharpWitnessComposition OwnerLocalEndpoint
noncomputable section

theorem coded_proper {m j : ℕ} {x : ExtOrd} (hx : x ∈ ExtOrd.codedAlphabet m j) :
    x ≠ ⊤ := by
  rcases ExtOrd.mem_codedAlphabet_iff.mp hx with rfl | ⟨b, i, _, _, rfl⟩
  · exact bot_ne_top
  · exact ofOrd_ne_top _

theorem code_spec {m j : ℕ} {x : ExtOrd}
    (hc : x ∈ ExtOrd.codedAlphabet m j) (hs : Short j x) :
    x = ⊥ ∨ ∃ b i : ℕ, b ≤ m ∧ i ≤ j ∧ x = ofOrd (Ordinal.omega0 * b + i) := by
  rcases ExtOrd.mem_codedAlphabet_iff.mp hc with hb | ⟨b, i, hb, _, he⟩
  · exact Or.inl hb
  · refine Or.inr ⟨b, i, hb, ?_, he⟩
    rcases hs with hz | ht | ⟨u, hu, hj⟩
    · exact (ofOrd_ne_bot _ (he.symm.trans hz)).elim
    · exact (ofOrd_ne_top _ (he.symm.trans ht)).elim
    have heq := ofOrd_inj.mp (he.symm.trans hu)
    simpa only [← heq, finitePart_mul_add] using hj

theorem code_bound {m j : ℕ} {x : ExtOrd}
    (hc : x ∈ ExtOrd.codedAlphabet m j) (hs : Short j x) :
    x ≤ ofOrd (Ordinal.omega0 * m + j) := by
  rcases code_spec hc hs with rfl | ⟨b, i, hb, hi, rfl⟩
  · exact bot_le
  · apply ofOrd_le_ofOrd.mpr
    apply add_le_add
    · gcongr
    · exact Nat.cast_le.mpr hi

theorem endpoint_grid {m j : ℕ} {x : ExtOrd}
    (hc : x ∈ ExtOrd.codedAlphabet (2 * m) j) (hs : Short j x) :
    endpoint j x ∈ PairedSlotComparison.sourceGrid j m := by
  rcases code_spec hc hs with rfl | ⟨b, i, hb, hi, rfl⟩
  · exact PairedSlotComparison.sourceGrid_bot j m
  · have he : endpoint j (ofOrd (Ordinal.omega0 * b + i)) =
        ofOrd (Ordinal.omega0 * b + j) := by
      by_cases hij : i < j
      · rw [endpoint, extVisibilityReplace_of_finitePart_lt (by
          rw [finitePart_mul_add]; exact hij), limitPart_mul_add]
      · have hi' : i = j := by omega
        subst i
        apply endpoint_of_selfVis
        apply selfVis_ofOrd_iff.mpr
        rw [finitePart_mul_add]
    rw [he]
    exact PairedSlotComparison.sourceGrid_endpoint (hb.trans (Nat.le_succ _))

theorem short_replace {j k i : ℕ} {x : ExtOrd} (hx : Short j x)
    (hk : k ≤ j) (hi : i ≤ k) : Short j (extVisibilityReplace x k i) := by
  rcases hx with rfl | rfl | ⟨u, rfl, hu⟩
  · exact Or.inl (extVisibilityReplace_bot _ _)
  · exact Or.inr (Or.inl (extVisibilityReplace_top _ _))
  · by_cases hut : finitePart u < k
    · rw [extVisibilityReplace_of_finitePart_lt hut]
      exact Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_limitPart_add_nat]; exact hi.trans hk⟩)
    · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hut)]
      exact Or.inr (Or.inr ⟨u, rfl, hu⟩)

theorem encoded_proper {X : Type*} [Fintype X] {s p : X → ExtOrd}
    {j b : ℕ} {h δ : ExtOrd} (hs : ∀ d, s d ≠ ⊤)
    (hroom : h < ofOrd (Ordinal.omega0 * b)) (d : X) :
    AlignedCutEncoding.encode s p j b h δ d ≠ ⊤ := by
  by_cases hd : p d ≤ δ
  · rw [AlignedCutEncoding.encode_of_le s p j b h δ d hd]
    intro ht
    exact hs d (top_le_iff.mp (ht ▸ min_le_left (s d) h))
  · rw [AlignedCutEncoding.encode_of_gt s p hroom d (not_le.mp hd)]
    exact coded_proper (PaddedSourceDecoder.encode_mem _ j b _)

/-- Retuning and tail decoding retain the external cap on every short source,
not only represented fields. The final owner clip allows literal-top targets. -/
theorem outgoing_cap {j b : ℕ} {σ ρ : ExtOrd → ExtOrd} {h δ γ M : ExtOrd}
    (S : Finset Ordinal.{0}) (hσ : Monotone σ)
    (hρ : Witness (gTop j) ρ) (hδ : SelfVis j δ) (hM : SelfVis j M)
    (hroom : h < ofOrd (Ordinal.omega0 * b)) (hread : ρ h = δ)
    (hγδ : γ ≤ δ) (hδM : δ ≤ M) (hreach : γ ≤ σ h)
    (hcap : ∀ x, Short j x → min (ρ x) γ = min (σ x) γ)
    {x : ExtOrd} (hx : Short j x) :
    min (min (PaddedSourceDecoder.extend S j b ρ δ x) M) γ = min (σ x) γ := by
  by_cases hlow : x < ofOrd (Ordinal.omega0 * b)
  · rw [PaddedSourceDecoder.extend_before S hlow, min_assoc, min_eq_right (hγδ.trans hδM),
      min_assoc, min_eq_right hγδ]
    exact hcap x hx
  · have hhx : h ≤ x := hroom.le.trans (not_lt.mp hlow)
    have hν := FreeDiagonal.clip_witness (PaddedSourceDecoder.extend_witness (b := b) S hρ hδ) hM
    have hat : min (PaddedSourceDecoder.extend S j b ρ δ h) M = δ := by
      rw [PaddedSourceDecoder.extend_before S hroom, hread, min_self, min_eq_left hδM]
    have hνx : γ ≤ min (PaddedSourceDecoder.extend S j b ρ δ x) M :=
      hγδ.trans (hat.ge.trans (hν.mono hhx))
    rw [min_eq_right hνx, min_eq_right (hreach.trans (hσ hhx))]

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable {sem : Semantics D}

/-- Output receipts, all constructed by `at_first_cut` below. The source is
proper but need not be normalized: it is the input to the scalar fibre and
supported inverse, not a new row added to the frozen catalogue. -/
structure Factorization (c : Cell D) (s p : D.below (D.cell c) → ExtOrd)
    (σ : ExtOrd → ExtOrd) (γ δ : ExtOrd) where
  source : D.below (D.cell c) → ExtOrd
  outgoing : ExtOrd → ExtOrd
  lawful : RespectsSemanticsBelow sem (D.cell c) source
  proper : ∀ d, source d ≠ ⊤
  witness : Witness (gTop (D.grade c)) outgoing
  bounded : ∀ x, outgoing x ≤ p ⟨c, GradedLe.refl _⟩
  readback : ∀ d, outgoing (source d) = min (p d) (p ⟨c, GradedLe.refl _⟩)
  prefix_eq : ∀ d, min (source d) δ = min (s d) δ
  reaches : γ ≤ outgoing δ
  caps : ∀ x, Short (D.grade c) x → min (outgoing x) γ = min (σ x) γ

/-- Arbitrary lawful original rows, with no chain/private-shape restriction.
The fixed first grid cut is not identified with the owner-local endpoint.
The latter may be larger; its stronger preserved prefix implies the required
original prefix. Alignment, repaired lawfulness and the outgoing map are outputs. -/
theorem at_first_cut (c : Cell D)
    {s p : D.below (D.cell c) → ExtOrd} (m : ℕ)
    (hs : RespectsSemanticsBelow sem (D.cell c) s)
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    (hcoded : ∀ e, s e ∈ ExtOrd.codedAlphabet (2 * m) (D.grade c))
    (hshort : ∀ e, Short (D.grade c) (s e))
    {σ : ExtOrd → ExtOrd} {γ δ : ExtOrd}
    (hσ : Witness (gTop (D.grade c)) σ) (hγ : SelfVis (D.grade c) γ)
    (hpos : ⊥ < γ) (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    (hface : ∀ e, min (σ (s e)) γ = min (p e) γ)
    (hδ : δ ∈ PairedSlotComparison.sourceGrid (D.grade c) m) (hreach : γ ≤ σ δ)
    (hfirst : ∀ z ∈ PairedSlotComparison.sourceGrid (D.grade c) m, z < δ → σ z < γ) :
    Nonempty (Factorization (sem := sem) c s p σ γ δ) := by
  classical
  let := Fintype.ofFinite (D.below (D.cell c))
  let self : D.below (D.cell c) := ⟨c, GradedLe.refl _⟩
  let M := p self
  let τ := fun x => min (σ x) γ
  have hτ : Witness (gTop (D.grade c)) τ := FreeDiagonal.clip_witness hσ hγ
  have hτbound : ∀ x, τ x ≤ γ := fun _ => min_le_right _ _
  have htface : ∀ e, τ (s e) = min (p e) γ := hface
  have hproper : ∀ e, s e ≠ ⊤ := fun e => coded_proper (hcoded e)
  have hbudget := code_bound (hcoded self) (hshort self)
  obtain ⟨η, ρ, β, f, H, _, _, _, hroom, hρ, hγβ, hβM, hβvis, hρη,
      hf, hfprefix, hfdef, hfread, _, hρcap⟩ :=
    OwnerLocalAlignment.exists_coded_face c hs hp hproper hshort m hbudget
      hτ hγ hpos hτbound htface hpc
  have sat : Saturation (D.grade c) s p self τ γ :=
    Saturation.of_witness hτ hτbound hpos hpc htface hproper (hs.orderly self).symm
  have hηreach : γ ≤ σ η := (H.reach sat).ge.trans (min_le_left _ _)
  have hηgrid : η ∈ PairedSlotComparison.sourceGrid (D.grade c) m := by
    obtain ⟨e, _, he⟩ := H.exists_witness
    rw [← he]
    exact endpoint_grid (hcoded e) (hshort e)
  have hδη : δ ≤ η := by
    by_contra hn
    exact (not_lt_of_ge hηreach) (hfirst η hηgrid (not_le.mp hn))
  let S := RelativePrefixEncoding.inventory (fun e => min (p e) M) β
  let ν := fun x => min (PaddedSourceDecoder.extend S (D.grade c) (2 * m + 1) ρ β x) M
  have hMvis : SelfVis (D.grade c) M := (hp.orderly self).symm
  have hν : Witness (gTop (D.grade c)) ν :=
    FreeDiagonal.clip_witness (PaddedSourceDecoder.extend_witness S hρ hβvis) hMvis
  have hcaps : ∀ x, Short (D.grade c) x → min (ν x) γ = min (σ x) γ := by
    intro x hx
    apply outgoing_cap S hσ.mono hρ hβvis hMvis hroom hρη hγβ hβM hηreach
      (fun z hz => ?_) hx
    simpa only [τ, min_assoc, min_self] using hρcap z hz
  refine ⟨{
    source := f
    outgoing := ν
    lawful := hf
    proper := ?_
    witness := hν
    bounded := fun _ => min_le_right _ _
    readback := ?_
    prefix_eq := ?_
    reaches := ?_
    caps := hcaps }⟩
  · intro e
    rw [hfdef]
    exact encoded_proper hproper hroom e
  · intro e
    change min (PaddedSourceDecoder.extend S (D.grade c) (2 * m + 1) ρ β (f e)) M = _
    rw [hfread e, min_assoc, min_self]
  · intro e
    have he := congrArg (fun x => min x δ) (hfprefix e)
    simpa only [min_assoc, min_eq_right hδη] using he
  · have hδshort : Short (D.grade c) δ := by
      rcases Finset.mem_insert.mp hδ with rfl | he
      · exact Or.inl rfl
      · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp he
        exact Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_mul_add]⟩)
    have he := hcaps δ hδshort
    rw [min_eq_right hreach] at he
    exact he.ge.trans (min_le_left _ _)

namespace Factorization
variable {c : Cell D} {s p : D.below (D.cell c) → ExtOrd}
variable {σ : ExtOrd → ExtOrd} {γ δ : ExtOrd}
variable (F : Factorization (sem := sem) c s p σ γ δ)

/-- Every low grid reading is literal once first-cut minimality supplies its
strict output inequality. No claim is made that every smaller invisible source
has such an inequality. -/
theorem low_read {x : ExtOrd} (hx : Short (D.grade c) x) (hl : σ x < γ) :
    F.outgoing x = σ x :=
  AmbientGradeCharts.eq_of_cap_below (F.caps x hx) hl

theorem high_read {x : ExtOrd} (hx : δ ≤ x) : γ ≤ F.outgoing x :=
  F.reaches.trans (F.witness.mono hx)

/-- Frozen finite-part receipts cover unused orbit points as well as original
observations. Only capped output is fixed on a saturated invisible plateau. -/
theorem orbit_caps {x : ExtOrd} (hx : Short (D.grade c) x) {k i : ℕ}
    (hk : k ≤ D.grade c) (hi : i ≤ k) :
    min (F.outgoing (extVisibilityReplace x k i)) γ =
      min (σ (extVisibilityReplace x k i)) γ :=
  F.caps _ (short_replace hx hk hi)

end Factorization

/-- The reaching cut is constructed in the fixed complete-field grid.
The input supplies the old source, actual chart, and lawful prescription;
no replacement source, alignment, retuning or coded completion is assumed. -/
theorem exists_factorization (c : Cell D) {s p : D.below (D.cell c) → ExtOrd} (m : ℕ)
    (hs : RespectsSemanticsBelow sem (D.cell c) s)
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    (hcoded : ∀ e, s e ∈ ExtOrd.codedAlphabet (2 * m) (D.grade c))
    (hshort : ∀ e, Short (D.grade c) (s e))
    {σ : ExtOrd → ExtOrd} {γ : ExtOrd}
    (hσ : Witness (gTop (D.grade c)) σ) (hγ : SelfVis (D.grade c) γ)
    (hpos : ⊥ < γ) (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    (hface : ∀ e, min (σ (s e)) γ = min (p e) γ) :
    ∃ δ ∈ PairedSlotComparison.sourceGrid (D.grade c) m, ⊥ < δ ∧ γ ≤ σ δ ∧
      (∀ z ∈ PairedSlotComparison.sourceGrid (D.grade c) m, z < δ → σ z < γ) ∧
      Nonempty (Factorization (sem := sem) c s p σ γ δ) := by
  classical
  let self : D.below (D.cell c) := ⟨c, GradedLe.refl _⟩
  let G := PairedSlotComparison.sourceGrid (D.grade c) m
  let R := G.filter (fun z => γ ≤ σ z)
  have howner : s self ∈ G := by
    have he := endpoint_grid (hcoded self) (hshort self)
    rwa [endpoint_of_selfVis (hs.orderly self).symm] at he
  have hownerread : γ ≤ σ (s self) := by
    have he := hface self
    rw [min_eq_right hpc.le] at he
    exact he.ge.trans (min_le_left _ _)
  have hn : R.Nonempty := ⟨s self, Finset.mem_filter.mpr ⟨howner, hownerread⟩⟩
  let δ := R.min' hn
  have hd := Finset.mem_filter.mp (Finset.min'_mem R hn)
  have hfirst : ∀ z ∈ G, z < δ → σ z < γ := by
    intro z hz hzd
    by_contra hl
    have hm : z ∈ R := Finset.mem_filter.mpr ⟨hz, not_lt.mp hl⟩
    exact (not_le_of_gt hzd) (Finset.min'_le R z hm)
  have hδpos : ⊥ < δ := by
    apply bot_lt_iff_ne_bot.mpr
    intro hbot
    have hreach := hd.2
    change γ ≤ σ δ at hreach
    rw [hbot, hσ.bot] at hreach
    exact not_le_of_gt hpos hreach
  exact ⟨δ, hd.1, hδpos, hd.2, hfirst,
    at_first_cut c m hs hp hcoded hshort hσ hγ hpos hpc hface hd.1 hd.2 hfirst⟩

/-- The source alphabet is counted on the complete field inventory, not the
owner's lower domain. Actual occurrence maps may repeat fields. Canonicality
supplies the code and shortness hypotheses; old source lawfulness is still the
original scheme's actual semantic condition. -/
theorem of_canonical_fields {X : Type*} [Fintype X] (c : Cell D)
    (occ : D.below (D.cell c) → X) {a : X → ExtOrd}
    (ha : a ∈ CanonicalPairedProfiles.inventory X (D.grade c))
    {p : D.below (D.cell c) → ExtOrd}
    (hs : RespectsSemanticsBelow sem (D.cell c) (a ∘ occ))
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {σ : ExtOrd → ExtOrd} {γ : ExtOrd}
    (hσ : Witness (gTop (D.grade c)) σ) (hγ : SelfVis (D.grade c) γ)
    (hpos : ⊥ < γ) (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    (hface : ∀ e, min (σ (a (occ e))) γ = min (p e) γ) :
    ∃ δ ∈ PairedSlotComparison.sourceGrid (D.grade c) (Fintype.card X),
      ⊥ < δ ∧ γ ≤ σ δ ∧
      (∀ z ∈ PairedSlotComparison.sourceGrid (D.grade c) (Fintype.card X),
        z < δ → σ z < γ) ∧
      Nonempty (Factorization (sem := sem) c (a ∘ occ) p σ γ δ) :=
  exists_factorization c (Fintype.card X) hs hp
    (fun e => CanonicalPairedProfiles.inventory_coded X (D.grade c) ha (occ e))
    (fun e => CanonicalPairedProfiles.inventory_short X (D.grade c) ha (occ e))
    hσ hγ hpos hpc hface

end
end VaughtConjecture.Knight.PrivateRowFactorization

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.FinalGateDecoding
section _Consolidated_002

/-! # Decoding the physical final-grade layer

Original-field support and common-grid agreement propagate to every physical
coordinate, including all marked nodes. A supported inverse therefore gives a
lawful decoded replacement with the whole source-cut vector retained. Neither
short original rows nor global bottom reflection is required for this step.

For a selected display without positive-prefix comparison, the separate decoder
theorem consumes lawful decoded predecessor sections and repairs composition
only at the newly installed short rows. The predecessor and catalogue producers
remain outside this module; no bountifulness of the output is assumed or proved.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.FinalGateLayer.Input
open Transform Value ExtOrd SourcePrefixRows SharpWitnessComposition
noncomputable section

variable {ι X Q : Type*} [DecidableEq ι] [Fintype Q]
variable {A : Finset ι} {D : CellScheme A} {N : ℕ} (I : Input D N X Q)

theorem master_eq_source (q : SourcePrefixLayer.Controller I.carrier N) (d : Cell I.carrier) :
    WeightedSourcePrefixLayer.master I.data I.weight q d = I.source (I.member q).1 d := by
  unfold source WeightedSourcePrefixLayer.master ScopedSourcePrefixLayer.Data.profile
  simp only [data, member_controller]

variable (hsupport : ∀ a d, D.grade d ≤ N →
  OrbitPrefixSupport.Supported N (I.grid : Set ExtOrd) (I.fields a) (I.lower a d))

include hsupport in
/-- All marked columns are included, regardless of whether they are selected. -/
theorem decode_source_prefix (a b : Q) {h : ExtOrd} (hh : h ∈ I.grid) (hpos : h ≠ ⊥)
    (hag : Agree (I.fields b) (I.fields a) h)
    {ν : ExtOrd → ExtOrd} (hν : Witness (gTop N) ν) (hreach : h ≤ ν h)
    (hgrid : ∀ z ∈ I.grid, z < h → ν z = z)
    (hfields : ∀ x, I.fields a x < h → ν (I.fields a x) = I.fields a x) :
    RespectsSemanticsBelow I.rows (A, N) (fun d => ν (I.source b d.1)) ∧
      ∀ d : I.carrier.below (A, N),
        min (ν (I.source b d.1)) h = min (I.source a d.1) h :=
  OrbitPrefixSupport.decode_respects_of_positive_cut hν
    (I.source_lawful a) (I.source_lawful b) (fun d => d.2.2)
    (I.grid_visible h hh) hpos hreach hgrid hfields
    (fun d => I.source_supported hsupport a d.1 d.2.2) (I.source_prefix b a hh hag)

variable (hfields : ∀ a x, Short N (I.fields a x))
variable (hgrid : ∀ z ∈ I.grid, Short N z)

include hsupport hfields hgrid in
theorem source_short (a : Q) (d : Cell I.carrier) (hd : I.carrier.grade d ≤ N) :
    Short N (I.source a d) := by
  rcases I.source_supported hsupport a d hd with hz | hg | ⟨x, i, hi, he⟩
  · exact Or.inl hz
  · exact hgrid _ hg
  · rw [he]
    exact PrivateRowFactorization.short_replace (hfields a x) le_rfl hi

include hsupport hfields hgrid in
/-- Shortness is asserted only for the new owners, at their own grade. -/
theorem added_row_short (q : SourcePrefixLayer.Controller I.carrier N)
    (d : I.carrier.below (I.carrier.cell q.1)) : Short N (I.rows.E q.1 d) := by
  rw [WeightedSourcePrefixLayer.row_new, I.master_eq_source]
  have hs := I.source_short hsupport hfields hgrid (I.member q).1 d.1
    (by simpa only [CellScheme.grade, q.2] using d.2.2)
  rcases le_total (I.source (I.member q).1 d.1) (I.weight q) with h | h
  · rwa [min_eq_left h]
  · rw [min_eq_right h]
    rcases I.weight_kind q with hw | ⟨x, hw⟩
    · rw [hw]; exact hgrid _ I.ceiling_mem
    · rw [hw]; exact hfields (I.member q).1 x

include hsupport hfields hgrid in
/-- Long predecessor rows use their independently established decoded lawfulness;
only the new own-grade-short rows use repaired witness composition. -/
theorem decoded_respects (a : Q) {ν : ExtOrd → ExtOrd} (hν : Witness (gTop N) ν)
    (hlower : RespectsSemanticsBelow I.sem (A, N) (fun d => ν (I.lower a d.1))) :
    RespectsSemanticsBelow I.rows (A, N) (fun d => ν (I.source a d.1)) := by
  have hr := I.source_lawful a
  refine ⟨?_, ?_, ?_⟩
  · intro d
    have hh := hν.clause5 (I.source a d.1) (I.carrier.grade d.1)
      (by rw [gTop_of_le (show I.carrier.grade d.1 ≤ N from d.2.2)]; exact le_top)
      (I.carrier.grade d.1) le_rfl
    rwa [← hr.orderly d] at hh
  · intro c
    by_cases hc : I.carrier.cell c.1 = (A, N)
    · apply map_capped_locality
        (X := I.carrier.below (I.carrier.cell c.1))
        (c := (⟨c.1, GradedLe.refl _⟩ : I.carrier.below (I.carrier.cell c.1)))
        (grade := fun d => I.carrier.grade d.1) (E := I.rows.E c.1)
        (p := fun d => I.source a (CellScheme.below.incl c d).1)
        (fun d => d.2.2) c.2.2 _ (hr.orderly c).symm (hr.locality c) hν
      intro d
      change Short (I.carrier.cell c.1).2 (I.rows.E c.1 d)
      rw [hc]
      exact I.added_row_short hsupport hfields hgrid ⟨c.1, hc⟩ d
    · obtain ⟨x, hx⟩ := SourceLayerCarrier.old_occurrence D (Node (Q := Q)) N
        I.positive I.height c.1 hc
      have hxc : GradedLe (D.cell x) (A, N) := by
        simpa only [hx, I.old_index] using c.2
      have ho : RespectsSemanticsBelow I.rows (I.carrier.cell (I.old x))
          (fun d => ν (I.source a d.1)) := by
        apply (WeightedSourcePrefixLayer.old_respects_iff I.data I.weight I.weight_visible
          (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ I.separated x)).mpr
        apply (SeparatedSourceLayerCarrier.base_respects_iff D (Node (Q := Q)) N
          I.positive I.height I.separated I.sem x _).mpr
        simpa only [Function.comp_def, SeparatedSourceLayerCarrier.ownerEquiv_val,
          I.source_old, CellScheme.below.mono] using hlower.mono hxc
      rcases c with ⟨c, hcl⟩
      dsimp only at hx
      subst c
      exact ho.locality ⟨I.old x, GradedLe.refl _⟩
  · intro c t hs hg
    obtain ⟨w, hw, hle⟩ := hr.availability c t hs hg
    exact ⟨w, hw, hν.mono hle⟩

end
end VaughtConjecture.Knight.FinalGateLayer.Input

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.OrdinaryFinalCatalogue
section _Consolidated_003

/-! # The ordinary catalogue on the actual final gate layer

Use the finite ordinary catalogue, including its gate-off members, as the
controller inventory of `FinalGateLayer`. Gate visibility, field bounds and
shortness follow from catalogue membership. Predecessor sources and their
whole-coordinate prefix agreement remain inputs to the installer; no scope
recursion or bountifulness is asserted here.

The actual donor/private vector has a catalogue representative with one faithful
decoder, including literal tops and an active gate. This is a field-level
selected-display producer, not yet lawfulness of its physical rendering.

The scalar catalogue is V-C's (`04276e9`, updated to `7a1deef` with the
unprimed APIs preserved). The physical layer uses KVC's weighted installer
and the reviewer's final-gate construction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryFinalCatalogue
open Transform Value ExtOrd CappedDonor CappedDonor.Ref SourcePrefixRows
open PairedSlotComparison SharpWitnessComposition
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)

abbrev Member := ↥R.Catalogue

instance : Fintype (Member R) := R.catalogue_finite.fintype

theorem member_short (a : Member R) (f : Field P C) : Short N (a.val f) :=
  CanonicalPairedProfiles.inventory_short _ _ a.property.1 f

theorem member_bound (a : Member R) (f : Field P C) :
    a.val f ≤ CanonicalFieldLayer.ceiling N (Field P C) := by
  apply (CanonicalPairedProfiles.inventory_bound _ _ a.property.1 f).trans
  exact ofOrd_le_ofOrd.mpr (add_le_add (by gcongr; omega) le_rfl)

theorem member_gate_visible (a : Member R) : SelfVis N (a.val .gate) := by
  obtain ⟨st, -, -, hg, he⟩ := a.property.2
  rw [← he]
  rw [st.sourceProfile_of_present (f := .gate) R.one_le_N]
  exact hg

include R in
theorem req_grade_le (d : Cell P.scheme) : P.scheme.grade d ≤ N :=
  (Ref.gradeP_le d).trans (R.arity_lt).le

include R in
theorem field_grade_le (f : Field P C) : f.grade ≤ N := by
  cases f with
  | req d => exact req_grade_le R d
  | priv d => exact gradeC_le d
  | gate => exact R.one_le_N

/-- No future fields remain when the acquired context has arity `N`. -/
theorem profile_present (st : R.State N) (f : Field P C) :
    st.sourceProfile f = st.numeric f (field_grade_le R f) :=
  st.sourceProfile_of_present (field_grade_le R f)

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-- Install the catalogue with the common canonical grid. Only predecessor
semantics and source-section data are supplied; all new rows are constructed. -/
def install (sem : Semantics D) (hA : N ≤ A.card)
    (hsep : ∀ d : Cell D, ¬ GradedLe (A, N) (D.cell d))
    (lower : Member R → Cell D → ExtOrd)
    (hlaw : ∀ a, RespectsSemanticsBelow sem (A, N) (fun d => lower a d.1))
    (hbound : ∀ a d, D.grade d ≤ N →
      lower a d ≤ CanonicalFieldLayer.ceiling N (Field P C))
    (hprefix : ∀ a b h, h ∈ sourceGrid N (Fintype.card (Field P C)) →
      Agree a.val b.val h → ∀ d, D.grade d ≤ N →
        min (lower a d) h = min (lower b d) h) :
    FinalGateLayer.Input D N (Field P C) (Member R) where
  sem := sem
  positive := R.one_le_N
  height := hA
  separated := hsep
  fields a := a.val
  gate := .gate
  grid := sourceGrid N (Fintype.card (Field P C))
  bot_mem := sourceGrid_bot _ _
  ceiling := CanonicalFieldLayer.ceiling N (Field P C)
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hh := CanonicalFieldLayer.grid_bound N (Field P C) hh
  grid_visible _ hh := sourceGrid_visible hh
  lower := lower
  lower_lawful := hlaw
  lower_bound := hbound
  lower_prefix := hprefix
  gate_visible := member_gate_visible R
  gate_bound a := member_bound R a .gate

/-- One catalogue member and one decoder recover the actual complete field
vector. The gate is literally top after decoding, not merely positive. -/
theorem exists_actual_member_reflecting :
    ∃ (a : Member R) (δ : ExtOrd → ExtOrd), Witness (gTop N) δ ∧
      (∀ d : Cell P.scheme, δ (a.val (.req d)) = R.p d) ∧
      (∀ d : Cell C.scheme, δ (a.val (.priv d)) = R.vact d) ∧
      δ (a.val .gate) = ⊤ ∧
      ∀ f, δ (a.val f) = ⊥ ↔ a.val f = ⊥ := by
  let st := resync (R.actualState N)
  have hadm : R.Admitted st.sourceProfile :=
    ⟨st, (R.actual_admissible N).resync, resync_synchronized (R.actual_admissible N),
      TopSupport.selfVis_top_ext N, rfl⟩
  obtain ⟨b, -, -, hprefix, -, hb, hcan, δ, hδ, hr⟩ := hadm.exists_terminal 0
  refine ⟨⟨PairedSlotEncoding.normalize N b, hcan, hb⟩, δ, hδ, ?_, ?_, ?_, ?_⟩
  · intro d
    exact (hr (.req d)).trans (profile_present R st (.req d))
  · intro d
    exact (hr (.priv d)).trans (profile_present R st (.priv d))
  · exact (hr .gate).trans (profile_present R st .gate)
  · intro f
    rw [hr, PairedSlotEncoding.normalize_bot_iff]
    exact (bottom_pattern_of_cap_agreement (ofOrd_ne_bot 0) hprefix f).symm

/-- The field-level exact display, without its finite reflection receipt. -/
theorem exists_actual_member :
    ∃ (a : Member R) (δ : ExtOrd → ExtOrd), Witness (gTop N) δ ∧
      (∀ d : Cell P.scheme, δ (a.val (.req d)) = R.p d) ∧
      (∀ d : Cell C.scheme, δ (a.val (.priv d)) = R.vact d) ∧
      δ (a.val .gate) = ⊤ := by
  obtain ⟨a, δ, hw, hP, hC, hg, -⟩ := exists_actual_member_reflecting R
  exact ⟨a, δ, hw, hP, hC, hg⟩

end
end VaughtConjecture.Knight.OrdinaryFinalCatalogue

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.PrivateCatalogueRepair
section _Consolidated_004

/-! # Owner factorization followed by LOW/HIGH catalogue repair

The old source is a catalogue state, not the arbitrary physical ambient. Its
actual chart and a lawful private prescription construct the repaired source,
the same-grade fibre, canonical insertion, and outgoing bounded decoder.
No new source rows are added to the catalogue.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.PrivateCatalogueRepair
open Transform Value ExtOrd CappedDonor CappedDonor.Ref CanonicalPairedInverse
open SharpWitnessComposition ReceivingSupportedRepair
noncomputable section

variable {I : Type*} [Fintype I] {nP N J K j : ℕ}
  {P : SemScheme (nP + 1)} {C : SemScheme J} {R : Ref I nP N J P C}
  {L : R.LowRef K}

/-- A full-scope actual owner has exactly the effective private lower domain.
The arity bound follows from the old scheme, not an extra geometry premise. -/
theorem owner_index (c : Cell C.scheme) (hc : C.scheme.scope c = Finset.univ) :
    C.scheme.cell c = effC J (C.scheme.grade c) := by
  apply Prod.ext
  · exact hc
  · exact (min_eq_left (gradeC_le c)).symm

/-- Numerical readback at every actual present private occurrence. -/
theorem profile_private (S : R.TState j) (d : C.scheme.below (effC J j)) :
    S.profile (.field (.priv d.1)) = S.st.v d := by
  change S.st.sourceProfile (.priv d.1) = _
  rw [State.sourceProfile_of_present _ ((present_priv_iff j d.1).mp d.2)]
  rfl

/-- Push an equal source prefix through the outgoing map, retaining the
external cap. In particular the source cut need not equal the output cap. -/
theorem cap_of_prefix {ν : ExtOrd → ExtOrd} (hν : Monotone ν)
    {δ γ x y : ExtOrd} (hr : γ ≤ ν δ) (he : min y δ = min x δ) :
    min (ν y) γ = min (ν x) γ := by
  have h (z) : min (ν (min z δ)) γ = min (ν z) γ := by
    rw [hν.map_min, min_assoc, min_eq_right hr]
  exact (h y).symm.trans ((congrArg (fun z => min (ν z) γ) he).trans (h x))

/-- Constructed source-level output. Physical rendering and literal lower
restoration are separate: this decoder reads the prescription capped at `M`. -/
structure Result (S : R.TState j) (p : C.scheme.below (effC J j) → ExtOrd)
    (σ : ExtOrd → ExtOrd) (γ M : ExtOrd) where
  original_canonical : S.profile ∈ CanonicalPairedProfiles.inventory (TField P C) j
  cap_pos : ⊥ < γ
  cap_lt_owner : γ < M
  owner_visible : SelfVis j M
  block : ℕ
  cut_mem : grid j block ∈ PairedSlotComparison.sourceGrid j (Fintype.card (TField P C))
  first_reach : γ ≤ σ (grid j block)
  first_minimal : ∀ z ∈ PairedSlotComparison.sourceGrid j (Fintype.card (TField P C)),
    z < grid j block → σ z < γ
  repaired : R.TState j
  admitted : L.TAdmissible repaired
  synchronized : Synchronized repaired.st
  field_caps : ∀ f, min (repaired.profile f) (grid j block) =
    min (S.profile f) (grid j block)
  insertion : Repair L S.profile repaired block
  outer : ExtOrd → ExtOrd
  outer_witness : Witness (gTop j) outer
  outer_bound : ∀ x, outer x ≤ M
  private_readback : ∀ d, outer (repaired.st.v d) = min (p d) M
  outer_reaches : γ ≤ outer (grid j block)
  outer_caps : ∀ x, Short j x → min (outer x) γ = min (σ x) γ

namespace Result
variable {S : R.TState j} {p : C.scheme.below (effC J j) → ExtOrd}
  {σ : ExtOrd → ExtOrd} {γ M : ExtOrd}
  (r : Result (L := L) S p σ γ M)

def decoder : ExtOrd → ExtOrd := r.outer ∘ r.insertion.decoder

theorem decoder_bounded : BoundedMap j r.decoder :=
  bounded_comp r.insertion.witness r.outer_witness le_rfl

theorem decoder_bound (x : ExtOrd) : r.decoder x ≤ M := r.outer_bound _

theorem catalogue : r.insertion.encoded.profile ∈ Catalogue (j := j) L :=
  r.insertion.catalogue

theorem readback (d : C.scheme.below (effC J j)) :
    r.decoder (r.insertion.encoded.st.v d) = min (p d) M := by
  rw [← profile_private r.insertion.encoded d]
  change r.outer (r.insertion.decoder _) = _
  rw [r.insertion.readback, profile_private]
  exact r.private_readback d

theorem readback_of_le (d : C.scheme.below (effC J j)) (hd : p d ≤ M) :
    r.decoder (r.insertion.encoded.st.v d) = p d := by
  rw [r.readback, min_eq_left hd]

/-- Whole-vector scalar consequence for the physical renderer. Both hypotheses
concern actual source coordinates; neither is an assumed cap equation for the
outgoing decoder. Unsupported invisible values are deliberately excluded. -/
theorem auxiliary_caps {Y : Type*} {u v : Y → ExtOrd}
    (hs : ∀ y, OrbitPrefixSupport.Supported j
      (PairedSlotComparison.sourceGrid j (Fintype.card (TField P C)) : Set ExtOrd)
      S.profile (u y))
    (hshort : ∀ y, Short j (u y))
    (he : ∀ y, min (v y) (grid j r.block) = min (u y) (grid j r.block)) :
    ∀ y, min (r.decoder (v y)) γ = min (σ (u y)) γ := by
  intro y
  exact (cap_of_prefix r.outer_witness.mono r.outer_reaches
    (r.insertion.auxiliary_caps hs he y)).trans (r.outer_caps _ (hshort y))

/-- Every complete-field cap survives insertion and outgoing decoding. This
includes future fields, gate and cutoff, not merely the private prescription. -/
theorem complete_field_caps (f : TField P C) :
    min (r.decoder (r.insertion.encoded.profile f)) γ = min (σ (S.profile f)) γ := by
  change min (r.outer (r.insertion.decoder _)) γ = _
  rw [r.insertion.readback]
  exact (cap_of_prefix r.outer_witness.mono r.outer_reaches (r.field_caps f)).trans
    (r.outer_caps _ (CanonicalPairedProfiles.inventory_short _ _ r.original_canonical f))

/-- All designated grid points, including unused ones, retain their original
external-cap readings through the composite decoder. -/
theorem grid_caps {x : ExtOrd}
    (hx : x ∈ PairedSlotComparison.sourceGrid j (Fintype.card (TField P C))) :
    min (r.decoder x) γ = min (σ x) γ := by
  have hs : Short j x := by
    rcases Finset.mem_insert.mp hx with rfl | hx
    · exact Or.inl rfl
    · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hx
      exact Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_mul_add]⟩)
  exact r.auxiliary_caps (u := fun _ : Unit => x) (v := fun _ => x)
    (fun _ => Or.inr (Or.inl hx)) (fun _ => hs) (fun _ => rfl) ()

/-- Hosted finite-part orbit points need not themselves be used as fields.
Only capped readings, not uncapped invisible plateau readings, are retained. -/
theorem orbit_caps (f : TField P C) {i : ℕ} (hi : i ≤ j) :
    min (r.decoder (extVisibilityReplace (S.profile f) j i)) γ =
      min (σ (extVisibilityReplace (S.profile f) j i)) γ := by
  have hs := PrivateRowFactorization.short_replace
    (CanonicalPairedProfiles.inventory_short _ _ r.original_canonical f) le_rfl hi
  exact r.auxiliary_caps
    (u := fun _ : Unit => extVisibilityReplace (S.profile f) j i) (v := fun _ => _)
    (fun _ => Or.inr (Or.inr ⟨f, i, hi, rfl⟩)) (fun _ => hs) (fun _ => rfl) ()

/-- The composite need not be globally faithful. A faithful witness with the
same readings on all short sources is nevertheless constructed. -/
theorem exists_short_witness : ∃ τ, Witness (gTop j) τ ∧
    ∀ x, Short j x → τ x = r.decoder x := by
  exact comp_read (σ := r.insertion.decoder) (ν := r.outer)
    r.insertion.witness r.outer_witness le_rfl

end Result

/-- Owner-local factorization, the private LOW/HIGH fibre, normalization and
protected inversion, starting from the actual old source and lawful input.
The owner need only be full-scope; it need not be the distinguished receiving
owner. Literal top and long original semantic rows are permitted. -/
theorem exists_repair (c : Cell C.scheme) (hc : C.scheme.scope c = Finset.univ)
    {S : R.TState (C.scheme.grade c)} (hS : L.TAdmissible S)
    (hs : Synchronized S.st)
    (ha : S.profile ∈ CanonicalPairedProfiles.inventory (TField P C) (C.scheme.grade c))
    {p : C.scheme.below (effC J (C.scheme.grade c)) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC J (C.scheme.grade c)) p)
    {σ : ExtOrd → ExtOrd} {γ : ExtOrd}
    (hσ : Witness (gTop (C.scheme.grade c)) σ) (hγ : SelfVis (C.scheme.grade c) γ)
    (hpos : ⊥ < γ) (hpc : γ < p (privCell c le_rfl))
    (hag : ∀ d, min (σ (S.st.v d)) γ = min (p d) γ) :
    Nonempty (Result (L := L) S p σ γ (p (privCell c le_rfl))) := by
  classical
  have hi := owner_index c hc
  let toEff := CellScheme.below.mono (D := C.scheme) (show GradedLe (C.scheme.cell c)
    (effC J (C.scheme.grade c)) from hi ▸ GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := C.scheme) (show GradedLe (effC J (C.scheme.grade c))
    (C.scheme.cell c) from hi ▸ GradedLe.refl _)
  let s := S.st.v ∘ toEff
  let p' := p ∘ toEff
  have hs' : RespectsSemanticsBelow C.rows (C.scheme.cell c) s :=
    hS.adm.v_respects.mono _
  have hp' : RespectsSemanticsBelow C.rows (C.scheme.cell c) p' := hp.mono _
  have hsread (e : C.scheme.below (C.scheme.cell c)) :
      s e = S.profile (.field (.priv e.1)) := (profile_private S (toEff e)).symm
  obtain ⟨δ, hδ, hδpos, hreach, hfirst, ⟨F⟩⟩ :=
    PrivateRowFactorization.exists_factorization c (Fintype.card (TField P C)) hs' hp'
      (fun e => by rw [hsread]; exact CanonicalPairedProfiles.inventory_coded _ _ ha _)
      (fun e => by rw [hsread]; exact CanonicalPairedProfiles.inventory_short _ _ ha _)
      hσ hγ hpos hpc (fun e => hag (toEff e))
  rcases Finset.mem_insert.mp hδ with hδbot | hδgrid
  · exact (not_lt_of_ge (le_of_eq hδbot) hδpos).elim
  obtain ⟨B, hBmem, hB⟩ := Finset.mem_image.mp hδgrid
  change grid (C.scheme.grade c) B = δ at hB
  subst δ
  let v := F.source ∘ fromEff
  have hv : RespectsSemanticsBelow C.rows (effC J (C.scheme.grade c)) v := F.lawful.mono _
  have hvprefix (d) : min (v d) (grid (C.scheme.grade c) B) =
      min (S.st.v d) (grid (C.scheme.grade c) B) := F.prefix_eq (fromEff d)
  obtain ⟨T, hT, hsT, hvT, hTcap, ⟨ins⟩⟩ :=
    ReceivingCatalogueFibres.exists_private_repair (C.scheme.grade_pos c) hS hs ha hv hvprefix
  refine ⟨{
    original_canonical := ha
    cap_pos := hpos
    cap_lt_owner := hpc
    owner_visible := (hp.orderly (privCell c le_rfl)).symm
    block := B
    cut_mem := Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨B, hBmem, rfl⟩)
    first_reach := hreach
    first_minimal := hfirst
    repaired := T
    admitted := hT
    synchronized := hsT
    field_caps := hTcap
    insertion := ins
    outer := F.outgoing
    outer_witness := F.witness
    outer_bound := F.bounded
    private_readback := ?_
    outer_reaches := F.reaches
    outer_caps := F.caps }⟩
  intro d
  rw [hvT]
  exact F.readback (fromEff d)

end
end VaughtConjecture.Knight.PrivateCatalogueRepair

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.RequestCatalogueRepair
section _Consolidated_005

/-! # Owner factorization followed by LOW/HIGH catalogue repair

The old source is a catalogue state, not the arbitrary physical ambient. Its
actual chart and a lawful request prescription construct the repaired source,
the same-grade fibre, canonical insertion, and outgoing bounded decoder.
This consumes the proved request fibre; LOW/HIGH is not assumed invariant
under exchanging the two faces. No new source rows are added to the catalogue.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RequestCatalogueRepair
open Transform Value ExtOrd CappedDonor CappedDonor.Ref CanonicalPairedInverse
open SharpWitnessComposition ReceivingSupportedRepair
noncomputable section

variable {I : Type*} [Fintype I] {nP N J K j : ℕ}
  {P : SemScheme (nP + 1)} {C : SemScheme J} {R : Ref I nP N J P C}
  {L : R.LowRef K}

/-- A full-scope actual owner has exactly the effective request lower domain.
The arity bound follows from the old scheme, not an extra geometry premise. -/
theorem owner_index (c : Cell P.scheme) (hc : P.scheme.scope c = Finset.univ) :
    P.scheme.cell c = effP nP (P.scheme.grade c) := by
  apply Prod.ext
  · exact hc
  · exact (min_eq_left (gradeP_le c)).symm

/-- Numerical readback at every actual present request occurrence. -/
theorem profile_request (S : R.TState j) (d : P.scheme.below (effP nP j)) :
    S.profile (.field (.req d.1)) = S.st.u d := by
  change S.st.sourceProfile (.req d.1) = _
  rw [State.sourceProfile_of_present _ ((present_req_iff j d.1).mp d.2)]
  rfl

/-- Constructed source-level output. Physical rendering and literal lower
restoration are separate: this decoder reads the prescription capped at `M`. -/
structure Result (S : R.TState j) (p : P.scheme.below (effP nP j) → ExtOrd)
    (σ : ExtOrd → ExtOrd) (γ M : ExtOrd) where
  original_canonical : S.profile ∈ CanonicalPairedProfiles.inventory (TField P C) j
  cap_pos : ⊥ < γ
  cap_lt_owner : γ < M
  owner_visible : SelfVis j M
  block : ℕ
  cut_mem : grid j block ∈ PairedSlotComparison.sourceGrid j (Fintype.card (TField P C))
  first_reach : γ ≤ σ (grid j block)
  first_minimal : ∀ z ∈ PairedSlotComparison.sourceGrid j (Fintype.card (TField P C)),
    z < grid j block → σ z < γ
  repaired : R.TState j
  admitted : L.TAdmissible repaired
  synchronized : Synchronized repaired.st
  field_caps : ∀ f, min (repaired.profile f) (grid j block) =
    min (S.profile f) (grid j block)
  insertion : Repair L S.profile repaired block
  outer : ExtOrd → ExtOrd
  outer_witness : Witness (gTop j) outer
  outer_bound : ∀ x, outer x ≤ M
  request_readback : ∀ d, outer (repaired.st.u d) = min (p d) M
  outer_reaches : γ ≤ outer (grid j block)
  outer_caps : ∀ x, Short j x → min (outer x) γ = min (σ x) γ

namespace Result
variable {S : R.TState j} {p : P.scheme.below (effP nP j) → ExtOrd}
  {σ : ExtOrd → ExtOrd} {γ M : ExtOrd}
  (r : Result (L := L) S p σ γ M)

def decoder : ExtOrd → ExtOrd := r.outer ∘ r.insertion.decoder

theorem decoder_bounded : BoundedMap j r.decoder :=
  bounded_comp r.insertion.witness r.outer_witness le_rfl

theorem decoder_bound (x : ExtOrd) : r.decoder x ≤ M := r.outer_bound _

theorem catalogue : r.insertion.encoded.profile ∈ Catalogue (j := j) L :=
  r.insertion.catalogue

theorem readback (d : P.scheme.below (effP nP j)) :
    r.decoder (r.insertion.encoded.st.u d) = min (p d) M := by
  rw [← profile_request r.insertion.encoded d]
  change r.outer (r.insertion.decoder _) = _
  rw [r.insertion.readback, profile_request]
  exact r.request_readback d

theorem readback_of_le (d : P.scheme.below (effP nP j)) (hd : p d ≤ M) :
    r.decoder (r.insertion.encoded.st.u d) = p d := by
  rw [r.readback, min_eq_left hd]

/-- Whole-vector scalar consequence for the physical renderer. Both hypotheses
concern actual source coordinates; neither is an assumed cap equation for the
outgoing decoder. Unsupported invisible values are deliberately excluded. -/
theorem auxiliary_caps {Y : Type*} {u v : Y → ExtOrd}
    (hs : ∀ y, OrbitPrefixSupport.Supported j
      (PairedSlotComparison.sourceGrid j (Fintype.card (TField P C)) : Set ExtOrd)
      S.profile (u y))
    (hshort : ∀ y, Short j (u y))
    (he : ∀ y, min (v y) (grid j r.block) = min (u y) (grid j r.block)) :
    ∀ y, min (r.decoder (v y)) γ = min (σ (u y)) γ := by
  intro y
  exact (PrivateCatalogueRepair.cap_of_prefix r.outer_witness.mono r.outer_reaches
    (r.insertion.auxiliary_caps hs he y)).trans (r.outer_caps _ (hshort y))

/-- Every complete-field cap survives insertion and outgoing decoding. This
includes future fields, gate and cutoff, not merely the request prescription. -/
theorem complete_field_caps (f : TField P C) :
    min (r.decoder (r.insertion.encoded.profile f)) γ = min (σ (S.profile f)) γ := by
  change min (r.outer (r.insertion.decoder _)) γ = _
  rw [r.insertion.readback]
  exact (PrivateCatalogueRepair.cap_of_prefix r.outer_witness.mono r.outer_reaches
    (r.field_caps f)).trans
    (r.outer_caps _ (CanonicalPairedProfiles.inventory_short _ _ r.original_canonical f))

/-- All designated grid points, including unused ones, retain their original
external-cap readings through the composite decoder. -/
theorem grid_caps {x : ExtOrd}
    (hx : x ∈ PairedSlotComparison.sourceGrid j (Fintype.card (TField P C))) :
    min (r.decoder x) γ = min (σ x) γ := by
  have hs : Short j x := by
    rcases Finset.mem_insert.mp hx with rfl | hx
    · exact Or.inl rfl
    · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hx
      exact Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_mul_add]⟩)
  exact r.auxiliary_caps (u := fun _ : Unit => x) (v := fun _ => x)
    (fun _ => Or.inr (Or.inl hx)) (fun _ => hs) (fun _ => rfl) ()

/-- Hosted finite-part orbit points need not themselves be used as fields.
Only capped readings, not uncapped invisible plateau readings, are retained. -/
theorem orbit_caps (f : TField P C) {i : ℕ} (hi : i ≤ j) :
    min (r.decoder (extVisibilityReplace (S.profile f) j i)) γ =
      min (σ (extVisibilityReplace (S.profile f) j i)) γ := by
  have hs := PrivateRowFactorization.short_replace
    (CanonicalPairedProfiles.inventory_short _ _ r.original_canonical f) le_rfl hi
  exact r.auxiliary_caps
    (u := fun _ : Unit => extVisibilityReplace (S.profile f) j i) (v := fun _ => _)
    (fun _ => Or.inr (Or.inr ⟨f, i, hi, rfl⟩)) (fun _ => hs) (fun _ => rfl) ()

/-- The composite need not be globally faithful. A faithful witness with the
same readings on all short sources is nevertheless constructed. -/
theorem exists_short_witness : ∃ τ, Witness (gTop j) τ ∧
    ∀ x, Short j x → τ x = r.decoder x := by
  exact comp_read (σ := r.insertion.decoder) (ν := r.outer)
    r.insertion.witness r.outer_witness le_rfl

end Result

/-- Owner-local factorization, the request LOW/HIGH fibre, normalization and
protected inversion, starting from the actual old source and lawful input.
The owner need only be full-scope; it need not be the distinguished receiving
owner. Literal top and long original semantic rows are permitted. -/
theorem exists_repair (c : Cell P.scheme) (hc : P.scheme.scope c = Finset.univ)
    {S : R.TState (P.scheme.grade c)} (hS : L.TAdmissible S)
    (hs : Synchronized S.st)
    (ha : S.profile ∈ CanonicalPairedProfiles.inventory (TField P C) (P.scheme.grade c))
    {p : P.scheme.below (effP nP (P.scheme.grade c)) → ExtOrd}
    (hp : RespectsSemanticsBelow P.rows (effP nP (P.scheme.grade c)) p)
    {σ : ExtOrd → ExtOrd} {γ : ExtOrd}
    (hσ : Witness (gTop (P.scheme.grade c)) σ) (hγ : SelfVis (P.scheme.grade c) γ)
    (hpos : ⊥ < γ) (hpc : γ < p (CappedDonor.Ref.reqCell c le_rfl))
    (hag : ∀ d, min (σ (S.st.u d)) γ = min (p d) γ) :
    Nonempty (Result (L := L) S p σ γ (p (CappedDonor.Ref.reqCell c le_rfl))) := by
  classical
  have hi := owner_index c hc
  let toEff := CellScheme.below.mono (D := P.scheme) (show GradedLe (P.scheme.cell c)
    (effP nP (P.scheme.grade c)) from hi ▸ GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := P.scheme) (show GradedLe (effP nP (P.scheme.grade c))
    (P.scheme.cell c) from hi ▸ GradedLe.refl _)
  let s := S.st.u ∘ toEff
  let p' := p ∘ toEff
  have hs' : RespectsSemanticsBelow P.rows (P.scheme.cell c) s :=
    hS.adm.u_respects.mono _
  have hp' : RespectsSemanticsBelow P.rows (P.scheme.cell c) p' := hp.mono _
  have hsread (e : P.scheme.below (P.scheme.cell c)) :
      s e = S.profile (.field (.req e.1)) := (profile_request S (toEff e)).symm
  obtain ⟨δ, hδ, hδpos, hreach, hfirst, ⟨F⟩⟩ :=
    PrivateRowFactorization.exists_factorization c (Fintype.card (TField P C)) hs' hp'
      (fun e => by rw [hsread]; exact CanonicalPairedProfiles.inventory_coded _ _ ha _)
      (fun e => by rw [hsread]; exact CanonicalPairedProfiles.inventory_short _ _ ha _)
      hσ hγ hpos hpc (fun e => hag (toEff e))
  rcases Finset.mem_insert.mp hδ with hδbot | hδgrid
  · exact (not_lt_of_ge (le_of_eq hδbot) hδpos).elim
  obtain ⟨B, hBmem, hB⟩ := Finset.mem_image.mp hδgrid
  change grid (P.scheme.grade c) B = δ at hB
  subst δ
  let v := F.source ∘ fromEff
  have hv : RespectsSemanticsBelow P.rows (effP nP (P.scheme.grade c)) v := F.lawful.mono _
  have hvprefix (d) : min (v d) (grid (P.scheme.grade c) B) =
      min (S.st.u d) (grid (P.scheme.grade c) B) := F.prefix_eq (fromEff d)
  obtain ⟨T, hT, hsT, hvT, hTcap, ⟨ins⟩⟩ :=
    ReceivingCatalogueFibres.exists_request_repair (P.scheme.grade_pos c) hS hs ha hv hvprefix
  refine ⟨{
    original_canonical := ha
    cap_pos := hpos
    cap_lt_owner := hpc
    owner_visible := (hp.orderly (CappedDonor.Ref.reqCell c le_rfl)).symm
    block := B
    cut_mem := Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨B, hBmem, rfl⟩)
    first_reach := hreach
    first_minimal := hfirst
    repaired := T
    admitted := hT
    synchronized := hsT
    field_caps := hTcap
    insertion := ins
    outer := F.outgoing
    outer_witness := F.witness
    outer_bound := F.bounded
    request_readback := ?_
    outer_reaches := F.reaches
    outer_caps := F.caps }⟩
  intro d
  rw [hvT]
  exact F.readback (fromEff d)

end
end VaughtConjecture.Knight.RequestCatalogueRepair

end

end _Consolidated_005
