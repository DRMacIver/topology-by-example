/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer038
public import VaughtConjecture.Layer081

/-!
# `VaughtConjecture.Layer090`

DAG-level consolidated bundle of 7 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.PairedSlotIncoming
section _Consolidated_001

/-! # Incoming lawfulness for paired point/orbit normalization

The finite paired encoding is extended to a monotone scalar map commuting with
replacement through the encoding grade. Affine rays handle low offsets; steps
strictly above a visible predecessor handle the remaining isolated points. A
nonbottom baseline makes the whole map bottom-reflecting, although an individual
point step need not have a block-closed bottom fibre.

The new map is constructed independently of the outgoing decoder. No inverse
transformation or transitivity of faithful transformations is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.PairedSlotIncoming
open Transform Value ExtOrd PairedSlotEncoding SharpWitnessComposition
noncomputable section

def after (a c x : ExtOrd) : ExtOrd := if a < x then c else ⊥

theorem after_bounded {j : ℕ} {a c : ExtOrd}
    (ha : SelfVis j a) (hc : SelfVis j c) : BoundedMap j (after a c) where
  bot := by simp [after]
  mono := by
    intro x y hxy
    by_cases hx : a < x
    · simp only [after, ite_eq_left hx, ite_eq_left (hx.trans_le hxy), le_refl]
    · simp only [after, ite_eq_right hx, bot_le]
  comm := by
    intro x k i hk hi
    have he : a < extVisibilityReplace x k i ↔ a < x := by
      simpa only [not_le] using not_congr (replace_le_visible_cut_iff ha hk hi)
    by_cases hx : a < x
    · simp only [after, ite_eq_left hx, ite_eq_left (he.mpr hx)]
      exact (evr_eq_self_of_selfVis (selfVis_mono hc hk) i).symm
    · simp only [after, ite_eq_right hx, ite_eq_right (fun h => hx (he.mp h)),
        extVisibilityReplace_bot]

theorem bounded_max {j : ℕ} {f g : ExtOrd → ExtOrd}
    (hf : BoundedMap j f) (hg : BoundedMap j g) :
    BoundedMap j (fun x => max (f x) (g x)) where
  bot := by rw [hf.bot, hg.bot, max_self]
  mono := fun _ _ h => max_le_max (hf.mono h) (hg.mono h)
  comm := by
    intro x k i hk hi
    rw [hf.comm x k i hk hi, hg.comm x k i hk hi, extVisibilityReplace_max _ _ hi]

theorem bounded_sup {I : Type*} {j : ℕ} (s : Finset I) (f : I → ExtOrd → ExtOrd)
    (hf : ∀ a ∈ s, BoundedMap j (f a)) : BoundedMap j (fun x => s.sup (fun a => f a x)) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
      simpa only [Finset.sup_empty] using
        (boundedMap_of_witness (MixedGradeInterpolation.zero_witness j))
  | @insert a s ha ih =>
      simpa only [Finset.sup_insert] using
        bounded_max (hf a (Finset.mem_insert_self a s))
          (ih (fun b hb => hf b (Finset.mem_insert_of_mem hb)))

def predecessor (a : Ordinal.{0}) : Ordinal.{0} := limitPart a + (finitePart a - 1 : ℕ)

theorem predecessor_lt {a : Ordinal.{0}} (ha : 0 < finitePart a) : predecessor a < a := by
  conv_rhs => rw [← limitPart_add_finitePart a]
  exact (add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr (by omega))

theorem le_predecessor_of_lt {a b : Ordinal.{0}} (ha : 0 < finitePart a)
    (hb : b < a) : b ≤ predecessor a := by
  rcases lt_or_eq_of_le (limitPart_mono hb.le) with hl | hl
  · exact (lt_limitPart_of_limitPart_lt hl).le.trans le_self_add
  · have hf : finitePart b < finitePart a := by
      by_contra hn
      exact hb.not_ge (le_of_finitePart_le hl.symm (not_lt.mp hn))
    rw [← limitPart_add_finitePart b, predecessor, hl]
    exact add_le_add_right (Nat.cast_le.mpr (by omega)) _

def piece (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : ExtOrd → ExtOrd :=
  if finitePart a ≤ j then
    FiniteOrbitEmbedding.ray j (limitPart a) (Ordinal.omega0 * block j S a)
  else after (ofOrd (predecessor a)) (encode j S a)

theorem piece_bounded (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) :
    BoundedMap j (piece j S a) := by
  unfold piece
  split_ifs with ha
  · exact boundedMap_of_witness
      (FiniteOrbitEmbedding.ray_step j (limitPart_mul_nat _)).normalizedWitness
  · apply after_bounded
    · apply selfVis_ofOrd_iff.mpr
      rw [predecessor, finitePart_limitPart_add_nat]
      omega
    · exact encode_visible le_rfl (not_le.mp ha).le

theorem offset_eq_min {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : a ∈ S) : offset j S a = min (finitePart a) j := by
  by_cases h : finitePart a < j
  · simp only [offset, ite_eq_left (orbit_of_invisible ha h), min_eq_left h.le]
  · unfold offset
    split_ifs with ho
    · have he : finitePart a = j := le_antisymm ho.1 (not_lt.mp h)
      simp only [he, min_self]
    · exact (min_eq_right (not_lt.mp h)).symm

theorem piece_at {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hb : b ∈ S) (hk : key j S a = key j S b) :
    piece j S a (ofOrd b) = encode j S b := by
  have hblock := block_eq_of_key_eq ha hb hk
  by_cases ho : Orbit j S a
  · have hob := (orbit_iff_of_key_eq ha hb hk).mp ho
    have hl : limitPart a = limitPart b := by
      simpa only [key, ite_eq_left ho, ite_eq_left hob] using hk
    rw [piece, ite_eq_left ho.1, encode, offset, ite_eq_left hob, hblock, hl]
    simpa only [limitPart_add_finitePart] using
      (FiniteOrbitEmbedding.ray_at j (ν := Ordinal.omega0 * block j S b)
        (limitPart_idem b) hob.1)
  · have hob : ¬ Orbit j S b := fun h => ho ((orbit_iff_of_key_eq ha hb hk).mpr h)
    have hab : a = b := by simpa only [key, ite_eq_right ho, ite_eq_right hob] using hk
    subst b
    by_cases hf : finitePart a ≤ j
    · rw [piece, ite_eq_left hf, encode, offset_eq_min ha, min_eq_left hf]
      simpa only [limitPart_add_finitePart] using
        (FiniteOrbitEmbedding.ray_at j (ν := Ordinal.omega0 * block j S a)
          (limitPart_idem a) hf)
    · rw [piece, ite_eq_right hf, after, ite_eq_left
        (ofOrd_lt_ofOrd.mpr (predecessor_lt (by omega : 0 < finitePart a)))]

theorem piece_le (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) (x : ExtOrd) :
    piece j S a x ≤ ofOrd (Ordinal.omega0 * block j S a + j) := by
  unfold piece
  split_ifs
  · exact FiniteOrbitEmbedding.ray_le _ _ _ _
  · unfold after
    split_ifs
    · exact ofOrd_le_ofOrd.mpr
        (add_le_add_right (Nat.cast_le.mpr (offset_le j S a)) _)
    · exact bot_le

theorem piece_before {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (hb : b ∈ S) (hk : key j S b < key j S a) : piece j S a (ofOrd b) = ⊥ := by
  have hba : b < a := by
    by_contra hn
    exact hk.not_ge (key_mono j S (not_lt.mp hn))
  unfold piece
  split_ifs with ha
  · have hl : limitPart b < limitPart a := by
      apply lt_of_le_of_ne (limitPart_mono hba.le)
      intro he
      have hf : finitePart b < finitePart a := by
        by_contra hn
        exact hba.not_ge (le_of_finitePart_le he.symm (not_lt.mp hn))
      have hob := orbit_of_invisible hb (hf.trans_le ha)
      have hoa : Orbit j S a := ⟨ha, b, hb, hf.trans_le ha, he⟩
      simp only [key, ite_eq_left hoa, ite_eq_left hob, he, lt_self_iff_false] at hk
    rw [FiniteOrbitEmbedding.ray_ofOrd, ite_eq_left hl]
  · exact ite_eq_right (not_lt.mpr
      (ofOrd_le_ofOrd.mpr (le_predecessor_of_lt (by omega) hba)))

/-- A scalar encoder on every input, not only on the represented finite values. -/
def incoming (j : ℕ) (S : Finset Ordinal.{0}) (x : ExtOrd) : ExtOrd :=
  max (FiniteOrbitEmbedding.ray j 0 0 x) (S.sup (fun a => piece j S a x))

theorem incoming_bounded (j : ℕ) (S : Finset Ordinal.{0}) :
    BoundedMap j (incoming j S) :=
  bounded_max (boundedMap_of_witness (FiniteOrbitEmbedding.ray_step j
    (by simpa only [Nat.cast_zero] using limitPart_natCast 0)).normalizedWitness)
    (bounded_sup S _ (fun a _ => piece_bounded j S a))

theorem incoming_reflects_bottom (j : ℕ) (S : Finset Ordinal.{0}) (x : ExtOrd)
    (hx : incoming j S x = ⊥) : x = ⊥ :=
  FiniteOrbitEmbedding.baseline_reflects_bottom j x
    (le_bot_iff.mp ((le_max_left _ _).trans_eq hx))

theorem incoming_at {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}} (ha : a ∈ S) :
    incoming j S (ofOrd a) = encode j S a := by
  apply le_antisymm
  · apply max_le
    · apply (FiniteOrbitEmbedding.ray_le j 0 0 _).trans
      apply ofOrd_le_ofOrd.mpr
      rw [zero_add]
      have hblock : ((0 : ℕ) : Ordinal.{0}) < block j S a :=
        Nat.cast_lt.mpr (block_pos j S a)
      have hlow : (j : Ordinal.{0}) ≤ Ordinal.omega0 * block j S a := by
        simpa only [Nat.cast_zero, mul_zero, zero_add] using (code_add_lt_mul hblock j).le
      exact hlow.trans le_self_add
    · apply Finset.sup_le
      intro b hb
      rcases lt_trichotomy (key j S b) (key j S a) with hk | hk | hk
      · apply (piece_le j S b _).trans
        exact ofOrd_le_ofOrd.mpr ((code_add_lt_mul
          (Nat.cast_lt.mpr (block_lt_of_key_lt hb hk)) j).le.trans le_self_add)
      · exact (piece_at hb ha hk).le
      · rw [piece_before ha hk]
        exact bot_le
  · calc encode j S a = piece j S a (ofOrd a) := (piece_at ha ha rfl).symm
         _ ≤ S.sup (fun b => piece j S b (ofOrd a)) :=
           Finset.le_sup (f := fun b => piece j S b (ofOrd a)) ha
         _ ≤ incoming j S (ofOrd a) := le_max_right _ _

/-! ## Literal top and semantic transport -/

/-- Preserve literal top as well as all the finite represented values. -/
def encoder (j : ℕ) (S : Finset Ordinal.{0}) (x : ExtOrd) : ExtOrd :=
  if x = ⊤ then ⊤ else incoming j S x

theorem encoder_bounded (j : ℕ) (S : Finset Ordinal.{0}) :
    BoundedMap j (encoder j S) where
  bot := by simpa only [encoder, bot_ne_top, ite_false] using (incoming_bounded j S).bot
  mono := by
    intro x y hxy
    by_cases hy : y = ⊤
    · simp only [encoder, hy, ite_true, le_top]
    · have hx : x ≠ ⊤ := fun hx => hy (top_le_iff.mp (hx ▸ hxy))
      simpa only [encoder, ite_eq_right hx, ite_eq_right hy] using
        (incoming_bounded j S).mono hxy
  comm := by
    intro x k i hk hi
    rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
    · simp only [encoder, extVisibilityReplace_bot, bot_ne_top, ite_false,
        (incoming_bounded j S).bot]
    · simp only [encoder, extVisibilityReplace_top, ite_true]
    · simpa only [encoder, extVisibilityReplace_ofOrd, ofOrd_ne_top, ite_false] using
        (incoming_bounded j S).comm (ofOrd a) k i hk hi

theorem encoder_reflects_bottom (j : ℕ) (S : Finset Ordinal.{0}) (x : ExtOrd)
    (hx : encoder j S x = ⊥) : x = ⊥ := by
  unfold encoder at hx
  split_ifs at hx with ht
  · exact (top_ne_bot hx).elim
  · exact incoming_reflects_bottom j S x hx

/-- Bottom reflection supplies the clause-5 tail above the bounded commutation range. -/
theorem witness_of_bounded_reflecting {j : ℕ} {f : ExtOrd → ExtOrd}
    (hf : BoundedMap j f) (hbot : ∀ x, f x = ⊥ → x = ⊥) : Witness (gTop j) f where
  anti := (witness_id j).anti
  vis := (witness_id j).vis
  bot := hf.bot
  mono := hf.mono
  clause5 := by
    intro x k hact i hi
    by_cases hk : k ≤ j
    · exact hf.comm x k i hk hi
    · have hz : f x = ⊥ := by rwa [gTop_of_gt (not_le.mp hk), le_bot_iff] at hact
      rw [hbot x hz, extVisibilityReplace_bot, hf.bot, extVisibilityReplace_bot]

theorem encoder_witness (j : ℕ) (S : Finset Ordinal.{0}) :
    Witness (gTop j) (encoder j S) :=
  witness_of_bounded_reflecting (encoder_bounded j S) (encoder_reflects_bottom j S)

theorem encoder_at {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}} (ha : a ∈ S) :
    encoder j S (ofOrd a) = encode j S a := by
  simpa only [encoder, ofOrd_ne_top, ite_false] using incoming_at ha

section Profile
variable {X : Type*} [Fintype X]

theorem encoder_profile (j : ℕ) (p : X → ExtOrd) (d : X) :
    encoder j (values p) (p d) = PairedSlotEncoding.normalize j p d := by
  rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
  · simpa only [PairedSlotEncoding.normalize, hb] using (encoder_bounded j (values p)).bot
  · simp only [encoder, ht, ite_true, PairedSlotEncoding.normalize]
  · rw [normalize_ofOrd ha, ha]
    exact encoder_at (mem_values.mpr ⟨d, ha⟩)

/-- The incoming transformation is constructed; it is not the inverse of a decoder. -/
theorem transforms_normalized {j : ℕ} (p : X → ExtOrd)
    (grade : X → ℕ) (hgrade : ∀ d, grade d ≤ j) :
    TransformsTo grade p (PairedSlotEncoding.normalize j p) := by
  apply (encoder_witness j (values p)).transformsTo
  intro d
  rw [encoder_profile, gTop_of_le (hgrade d), min_top_right]

end Profile

/-- Every incoming locality and availability survives paired-slot normalization.
The semantic rows may have long sources; no source-shortness hypothesis is used. -/
theorem normalize_respects
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ} [Fintype (D.below BJ)]
    {p : D.below BJ → ExtOrd} {j : ℕ}
    (hp : RespectsSemanticsBelow sem BJ p)
    (hgrade : ∀ d : D.below BJ, D.grade d.1 ≤ j) :
    RespectsSemanticsBelow sem BJ (PairedSlotEncoding.normalize j p) := by
  have he : (fun d => encoder j (values p) (p d)) = PairedSlotEncoding.normalize j p :=
    funext (encoder_profile j p)
  rw [← he]
  exact FiniteOrbitEmbedding.map_respects hp hgrade (encoder_witness j (values p))
    (encoder_reflects_bottom j (values p))

end
end VaughtConjecture.Knight.PairedSlotIncoming

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.PairedSlotProfiles
section _Consolidated_002

/-! # Finite lawful paired-slot profiles

On a fixed finite lower domain, every lawful labelling without literal top has
a lawful sharp representative in a fixed finite family. The representative
has a constructed incoming encoder and an exact outgoing decoder. The family
does not assume a lawful completion of any face, common-cut compatibility of
decoders, or a new-controller consistency theorem.

Literal top is supported by incoming normalization, but is excluded here because
the family's finite coded alphabet contains only bottom and proper ordinals.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.PairedSlotProfiles
open Transform Value ExtOrd PairedSlotEncoding SharpWitnessComposition
noncomputable section

section Profile
variable {X : Type*} [Fintype X]

theorem normalize_short (j : ℕ) (p : X → ExtOrd) (d : X) :
    Short j (PairedSlotEncoding.normalize j p d) := by
  rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
  · exact Or.inl (by simp only [PairedSlotEncoding.normalize, hb])
  · exact Or.inr (Or.inl (by simp only [PairedSlotEncoding.normalize, ht]))
  · rw [normalize_ofOrd ha]
    exact Or.inr (Or.inr ⟨_, rfl, by
      rw [finitePart_mul_add]
      exact offset_le j (values p) a⟩)

/-- A single visible proper source ceiling bounds every finite normalized profile
on the same carrier, regardless of the ordinal size of its original labels. -/
def sourceCeiling (j : ℕ) (X : Type*) [Fintype X] : ExtOrd :=
  ofOrd (Ordinal.omega0 * (2 * Fintype.card X : ℕ) + j)

theorem sourceCeiling_visible (j : ℕ) (X : Type*) [Fintype X] :
    SelfVis j (sourceCeiling j X) := by
  apply selfVis_ofOrd_iff.mpr
  simp only [finitePart_mul_add, le_refl]

theorem normalize_le_ceiling {j : ℕ} {p : X → ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (d : X) :
    PairedSlotEncoding.normalize j p d ≤ sourceCeiling j X := by
  rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
  · simp only [PairedSlotEncoding.normalize, hb, bot_le]
  · exact (hp d ht).elim
  · have hr := rank_lt_card (j := j) (mem_values.mpr ⟨d, ha⟩)
    have hn := values_card_le p
    have hblock : block j (values p) a ≤ 2 * Fintype.card X := by
      unfold block
      split_ifs <;> omega
    rw [normalize_ofOrd ha]
    apply ofOrd_le_ofOrd.mpr
    apply add_le_add
    · gcongr
    · exact Nat.cast_le.mpr (offset_le j (values p) a)

/-- The other decoder reads every replacement of the unchanged boundary prefix
literally. This includes invisible auxiliary values hosted by that prefix. -/
theorem decode_other_orbit_prefix {j k i : ℕ} {p q : X → ExtOrd}
    {G : Finset ExtOrd} {C : ExtOrd} {h : Ordinal.{0}}
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) (hq : ∀ d, q d ≠ ⊤)
    (hh : j ≤ finitePart h)
    (hpq : ∀ d, min (p d) (ofOrd h) = min (q d) (ofOrd h))
    (hk : k ≤ j) (hi : i ≤ k) (d : X) (hd : p d < ofOrd h) :
    PairedSlotDecoder.decode j (values q) G C
        (extVisibilityReplace (PairedSlotEncoding.normalize j p d) k i) =
      extVisibilityReplace (p d) k i := by
  rw [(PairedSlotDecoder.decode_witness hG hC).clause5 _ k
    (by rw [gTop_of_le hk]; exact le_top) i hi,
    PairedSlotDecoder.decode_other_prefix hG hC hq hh hpq d hd]

/-- The two constructed decoders coincide on all replacement-orbit sources
anchored in the proper boundary prefix, even with different terminal ceilings.
This does not identify their values on unused source-grid points. -/
theorem decoders_agree_on_prefix_orbit {j k i : ℕ} {p q : X → ExtOrd}
    {G : Finset ExtOrd} {C C' : ExtOrd} {h : Ordinal.{0}}
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) (hC' : SelfVis j C')
    (hp : ∀ d, p d ≠ ⊤) (hq : ∀ d, q d ≠ ⊤) (hh : j ≤ finitePart h)
    (hpq : ∀ d, min (p d) (ofOrd h) = min (q d) (ofOrd h))
    (hk : k ≤ j) (hi : i ≤ k) (d : X) (hd : p d < ofOrd h) :
    PairedSlotDecoder.decode j (values p) G C
        (extVisibilityReplace (PairedSlotEncoding.normalize j p d) k i) =
      PairedSlotDecoder.decode j (values q) G C'
        (extVisibilityReplace (PairedSlotEncoding.normalize j p d) k i) := by
  rw [decode_other_orbit_prefix hG hC hp hh (fun _ => rfl) hk hi d hd,
    decode_other_orbit_prefix hG hC' hq hh hpq hk hi d hd]

end Profile

section Scheme
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  (sem : Semantics D) (BJ : Finset ι × ℕ) [Fintype (D.below BJ)] (j : ℕ)

/-- All lawful short rows in the fixed finite paired-slot alphabet. -/
def family : Set (D.below BJ → ExtOrd) :=
  {q | RespectsSemanticsBelow sem BJ q ∧
    (∀ d, q d ∈ ExtOrd.codedAlphabet (2 * Fintype.card (D.below BJ)) j) ∧
    ∀ d, Short j (q d)}

theorem family_finite : (family sem BJ j).Finite :=
  (ExtOrd.codedLabellings_finite (D.below BJ) (2 * Fintype.card (D.below BJ)) j).subset
    (fun _ h => h.2.1)

theorem normalize_mem_family {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) (ht : ∀ d, p d ≠ ⊤)
    (hg : ∀ d : D.below BJ, D.grade d.1 ≤ j) :
    PairedSlotEncoding.normalize j p ∈ family sem BJ j :=
  ⟨PairedSlotIncoming.normalize_respects hp hg,
    fun d => normalize_mem j p d (ht d), normalize_short j p⟩

/-- A fixed finite family covers every lawful proper-valued profile by an
explicit faithful decoder, with no pre-existing output transformation assumed. -/
theorem family_covers {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) (ht : ∀ d, p d ≠ ⊤)
    (hg : ∀ d : D.below BJ, D.grade d.1 ≤ j)
    {G : Finset ExtOrd} {C : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) :
    ∃ q ∈ family sem BJ j, ∃ ν : ExtOrd → ExtOrd,
      Witness (gTop j) ν ∧ (∀ d, ν (q d) = p d) ∧
      (∀ d, q d = ⊥ ↔ p d = ⊥) ∧ (∀ d, q d ≤ sourceCeiling j (D.below BJ)) := by
  refine ⟨PairedSlotEncoding.normalize j p, normalize_mem_family sem BJ j hp ht hg,
    PairedSlotDecoder.decode j (values p) G C, PairedSlotDecoder.decode_witness hG hC,
    PairedSlotDecoder.decode_normalize hG hC ht, normalize_bot_iff j p,
    normalize_le_ceiling ht⟩

end Scheme
end
end VaughtConjecture.Knight.PairedSlotProfiles

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CanonicalPairedEncoding
section _Consolidated_003

/-! # Canonical paired normalization

The canonical inventory uses fixed points of paired normalization, not all short
coded profiles. These scalar facts retain the complete finite field inventory.
They do not change the refuted `PairedMixedGradeLayers` construction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalPairedEncoding
open Transform Value ExtOrd PairedSlotEncoding
noncomputable section

def codeOrd (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : Ordinal.{0} :=
  Ordinal.omega0 * block j S a + offset j S a

def codedValues (j : ℕ) (S : Finset Ordinal.{0}) : Finset Ordinal.{0} :=
  S.image (codeOrd j S)

theorem codeOrd_finitePart (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) :
    finitePart (codeOrd j S a) = offset j S a := by
  exact finitePart_mul_add _ _

theorem codeOrd_limitPart (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) :
    limitPart (codeOrd j S a) = Ordinal.omega0 * block j S a := by
  exact limitPart_mul_add _ _

theorem orbit_codeOrd_iff {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : a ∈ S) : Orbit j (codedValues j S) (codeOrd j S a) ↔ Orbit j S a := by
  classical
  constructor
  · rintro ⟨_, b, hb, hbj, hba⟩
    obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hb
    rw [codeOrd_finitePart] at hbj
    have hob : Orbit j S b := by
      by_contra hn
      simp only [offset, ite_eq_right hn, lt_self_iff_false] at hbj
    have he : block j S b = block j S a := by
      simp only [codeOrd_limitPart] at hba
      have h := congrArg blockIdx hba
      have hz (n : ℕ) : blockIdx (Ordinal.omega0 * n) = (n : Ordinal.{0}) := by
        simpa only [Nat.cast_zero, add_zero] using blockIdx_mul_add n 0
      simpa only [hz, Nat.cast_inj] using h
    by_contra hoa
    simp only [block, ite_eq_left hob, ite_eq_right hoa] at he
    omega
  · intro hoa
    obtain ⟨b, hb, hbj, hk⟩ := orbit_witness_key hoa
    have hob := orbit_of_invisible hb hbj
    refine ⟨by rw [codeOrd_finitePart]; exact offset_le _ _ _,
      codeOrd j S b, Finset.mem_image_of_mem _ hb, ?_, ?_⟩
    · simpa only [codeOrd_finitePart, offset, ite_eq_left hob] using hbj
    · simp only [codeOrd_limitPart, block_eq_of_key_eq hb ha hk]

theorem key_codeOrd_eq_of_key_eq {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hb : b ∈ S) (hk : key j S a = key j S b) :
    key j (codedValues j S) (codeOrd j S a) =
      key j (codedValues j S) (codeOrd j S b) := by
  classical
  have he := block_eq_of_key_eq ha hb hk
  by_cases hoa : Orbit j S a
  · have hob := (orbit_iff_of_key_eq ha hb hk).mp hoa
    simp only [key, ite_eq_left ((orbit_codeOrd_iff ha).mpr hoa),
      ite_eq_left ((orbit_codeOrd_iff hb).mpr hob), codeOrd_limitPart, he]
  · have hob : ¬ Orbit j S b := fun h => hoa ((orbit_iff_of_key_eq ha hb hk).mpr h)
    have hab : a = b := by simpa only [key, ite_eq_right hoa, ite_eq_right hob] using hk
    rw [hab]

theorem key_codeOrd_lt_of_key_lt {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hk : key j S a < key j S b) :
    key j (codedValues j S) (codeOrd j S a) <
      key j (codedValues j S) (codeOrd j S b) := by
  have he := block_lt_of_key_lt ha hk
  have hlt : codeOrd j S a < limitPart (codeOrd j S b) := by
    rw [codeOrd_limitPart]
    exact code_add_lt_mul (Nat.cast_lt.mpr he) _
  apply (key_le _ _ _).trans_lt
  apply hlt.trans_le
  unfold key
  split_ifs
  · exact le_rfl
  · exact limitPart_le _

theorem key_codeOrd_lt_iff {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hb : b ∈ S) :
    key j (codedValues j S) (codeOrd j S a) <
      key j (codedValues j S) (codeOrd j S b) ↔ key j S a < key j S b := by
  constructor
  · intro h
    rcases lt_trichotomy (key j S a) (key j S b) with hlt | he | hgt
    · exact hlt
    · exact (h.ne (key_codeOrd_eq_of_key_eq ha hb he)).elim
    · exact (lt_asymm h (key_codeOrd_lt_of_key_lt hb hgt)).elim
  · exact key_codeOrd_lt_of_key_lt ha

theorem key_codeOrd_eq_iff {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hb : b ∈ S) :
    key j (codedValues j S) (codeOrd j S a) =
      key j (codedValues j S) (codeOrd j S b) ↔ key j S a = key j S b := by
  constructor
  · intro h
    rcases lt_trichotomy (key j S a) (key j S b) with hlt | he | hgt
    · exact ((key_codeOrd_lt_of_key_lt ha hlt).ne h).elim
    · exact he
    · exact ((key_codeOrd_lt_of_key_lt hb hgt).ne h.symm).elim
  · exact key_codeOrd_eq_of_key_eq ha hb

theorem rank_codeOrd {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : a ∈ S) : rank j (codedValues j S) (codeOrd j S a) = rank j S a := by
  classical
  let rep (x : Ordinal.{0}) (hx : x ∈ PairedSlotEncoding.keys j S) : Ordinal.{0} :=
    Classical.choose (Finset.mem_image.mp hx)
  have rep_spec (x : Ordinal.{0}) (hx : x ∈ PairedSlotEncoding.keys j S) :
      rep x hx ∈ S ∧ key j S (rep x hx) = x :=
    Classical.choose_spec (Finset.mem_image.mp hx)
  unfold PairedSlotEncoding.rank
  symm
  apply Finset.card_bij (fun x hx =>
    key j (codedValues j S) (codeOrd j S (rep x (Finset.mem_filter.mp hx).1)))
  · intro x hx
    obtain ⟨hm, hl⟩ := Finset.mem_filter.mp hx
    obtain ⟨hr, he⟩ := rep_spec x hm
    exact Finset.mem_filter.mpr ⟨Finset.mem_image_of_mem _
      (Finset.mem_image_of_mem _ hr),
      key_codeOrd_lt_of_key_lt hr (lt_of_eq_of_lt he hl)⟩
  · intro x hx y hy he
    obtain ⟨hr, hx'⟩ := rep_spec x (Finset.mem_filter.mp hx).1
    obtain ⟨hs, hy'⟩ := rep_spec y (Finset.mem_filter.mp hy).1
    exact hx'.symm.trans (((key_codeOrd_eq_iff hr hs).mp he).trans hy')
  · intro y hy
    obtain ⟨hy, hlt⟩ := Finset.mem_filter.mp hy
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hy
    obtain ⟨b, hb, he⟩ := Finset.mem_image.mp hw
    subst w
    have hk : key j S b ∈ PairedSlotEncoding.keys j S := Finset.mem_image_of_mem _ hb
    have hm : key j S b ∈ (PairedSlotEncoding.keys j S).filter (fun x => x < key j S a) :=
      Finset.mem_filter.mpr ⟨hk, (key_codeOrd_lt_iff hb ha).mp hlt⟩
    refine ⟨key j S b, hm, ?_⟩
    exact key_codeOrd_eq_of_key_eq (rep_spec _ hk).1 hb (rep_spec _ hk).2

theorem encode_codeOrd {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : a ∈ S) : encode j (codedValues j S) (codeOrd j S a) = encode j S a := by
  classical
  have hr := rank_codeOrd (j := j) ha
  by_cases ho : Orbit j S a
  · have hc := (orbit_codeOrd_iff ha).mpr ho
    simp only [encode, block, offset, ite_eq_left ho, ite_eq_left hc, hr,
      codeOrd_finitePart]
  · have hc : ¬ Orbit j (codedValues j S) (codeOrd j S a) :=
      fun h => ho ((orbit_codeOrd_iff ha).mp h)
    simp only [encode, block, offset, ite_eq_right ho, ite_eq_right hc, hr]

section Profile
variable {X : Type*} [Fintype X]

theorem values_normalize (j : ℕ) (p : X → ExtOrd) :
    values (normalize j p) = codedValues j (values p) := by
  classical
  ext a
  rw [mem_values, codedValues, Finset.mem_image]
  constructor
  · rintro ⟨d, hd⟩
    rcases ExtOrd.cases (p d) with hb | ht | ⟨b, hb⟩
    · simp only [PairedSlotEncoding.normalize, hb] at hd
      exact (ofOrd_ne_bot _ hd.symm).elim
    · simp only [PairedSlotEncoding.normalize, ht] at hd
      exact (ofOrd_ne_top _ hd.symm).elim
    · exact ⟨b, mem_values.mpr ⟨d, hb⟩, ofOrd_inj.mp ((normalize_ofOrd hb).symm.trans hd)⟩
  · rintro ⟨b, hb, rfl⟩
    obtain ⟨d, hd⟩ := mem_values.mp hb
    exact ⟨d, normalize_ofOrd hd⟩

/-- Paired normalization is a retraction, with no bound on the original ordinals.
Literal top stays top; membership of the finite proper catalogue is separate. -/
theorem normalize_idempotent (j : ℕ) (p : X → ExtOrd) :
    normalize j (normalize j p) = normalize j p := by
  funext d
  rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
  · simp only [PairedSlotEncoding.normalize, hb]
  · simp only [PairedSlotEncoding.normalize, ht]
  · rw [normalize_ofOrd (normalize_ofOrd ha), values_normalize, normalize_ofOrd ha]
    exact encode_codeOrd (mem_values.mpr ⟨d, ha⟩)

end Profile
end
end VaughtConjecture.Knight.CanonicalPairedEncoding

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.PairedSlotComparison
section _Consolidated_004

/-! # Constructed common cuts and whole paired-decoder comparison

For bottom/proper boundary profiles agreeing under a visible target grid cut,
the actual paired decoders agree under that cut at every source value. The
proof compares whole low pieces and their gaps, then reaches the cut through
the first upper gap or a shared orbit endpoint. A constructed visible common
source cut also supplies the required bounds at the largest agreement-grid cut.

The source grid reserves one block past every occupied slot, so its final
endpoint decodes to the chosen ceiling even for an empty boundary. The target
grid is shared and contains the external cut; both ceilings reach that cut.
External bottom and top caps are included. Literal-top boundary profiles are
not included. No coupled section operator or amalgamation is asserted.

The old encoder and decoder are unchanged. Matching a group means matching its
whole affine ray or point step, not just its represented boundary readings.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.PairedSlotComparison
open Transform Value ExtOrd PairedSlotEncoding PairedSlotDecoder
noncomputable section

theorem block_congr_below {j : ℕ} {S T : Finset Ordinal.{0}} {a h : Ordinal.{0}}
    (hh : j ≤ finitePart h) (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T)) (ha : a < h) :
    block j S a = block j T a := by
  have hr := rank_congr_below hh heq ha
  have ho := orbit_congr_below hh heq ((limitPart_le a).trans_lt ha)
  classical
  simp only [block, hr, ho]

theorem piece_eq_of_key_eq {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hb : b ∈ S) (hk : key j S a = key j S b) :
    piece j S a = piece j S b := by
  have hblock := block_eq_of_key_eq ha hb hk
  have ho := orbit_iff_of_key_eq ha hb hk
  classical
  by_cases hoa : Orbit j S a
  · have hob := ho.mp hoa
    have hl : limitPart a = limitPart b := by
      simpa only [key, ite_eq_left hoa, ite_eq_left hob] using hk
    simp only [piece, ite_eq_left hoa, ite_eq_left hob, hblock, hl]
  · have hob : ¬ Orbit j S b := fun h => hoa (ho.mpr h)
    have hab : a = b := by
      simpa only [key, ite_eq_right hoa, ite_eq_right hob] using hk
    rw [hab]

theorem piece_congr_below {j : ℕ} {S T : Finset Ordinal.{0}} {a h : Ordinal.{0}}
    (hh : j ≤ finitePart h) (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T)) (ha : a < h) :
    piece j S a = piece j T a := by
  have hb := block_congr_below hh heq ha
  have ho := orbit_congr_below hh heq ((limitPart_le a).trans_lt ha)
  classical
  simp only [piece, hb, ho]

/-- Every low key, even one represented only by an optional orbit endpoint,
has the same full decoding piece in the other inventory. -/
theorem low_group_transfer {j : ℕ} {S T : Finset Ordinal.{0}} {a h : Ordinal.{0}}
    (hh : j ≤ finitePart h) (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T))
    (ha : a ∈ S) (hk : key j S a < h) :
    ∃ b ∈ T, b < h ∧ key j S a = key j T b ∧
      block j S a = block j T b ∧ piece j S a = piece j T b := by
  obtain ⟨b, hb, hbh, hba⟩ := exists_low_key hh ha hk
  exact ⟨b, (heq b hbh).mp hb, hbh,
    hba.symm.trans (key_congr_below hh heq hbh),
    (block_eq_of_key_eq ha hb hba.symm).trans (block_congr_below hh heq hbh),
    (piece_eq_of_key_eq ha hb hba.symm).trans (piece_congr_below hh heq hbh)⟩

/-- The source gap before corresponding low groups is literally identical. -/
theorem gapStart_congr {j : ℕ} {S T : Finset Ordinal.{0}} {a b h : Ordinal.{0}}
    (hh : j ≤ finitePart h) (heq : ∀ c, c < h → (c ∈ S ↔ c ∈ T))
    (hk : key j S a = key j T b) (ha : key j S a < h) :
    gapStart j S a = gapStart j T b := by
  classical
  have one (S T : Finset Ordinal.{0}) (a b : Ordinal.{0})
      (heq : ∀ c, c < h → (c ∈ S ↔ c ∈ T))
      (hk : key j S a = key j T b) (ha : key j S a < h) :
      gapStart j S a ≤ gapStart j T b := by
    apply Finset.sup_le
    intro c hc
    split_ifs with hca
    · obtain ⟨d, hd, _, hkd, hbd, _⟩ := low_group_transfer hh heq hc (hca.trans ha)
      have hdb : key j T d < key j T b := by rwa [← hkd, ← hk]
      rw [hbd]
      exact block_lt_gapStart hd hdb
    · exact Nat.zero_le _
  exact le_antisymm (one S T a b heq hk ha)
    (one T S b a (fun c hc => (heq c hc).symm) hk.symm (hk ▸ ha))

theorem gap_congr {j : ℕ} {S T : Finset Ordinal.{0}} {a b h : Ordinal.{0}}
    (G : Finset ExtOrd) (hh : j ≤ finitePart h)
    (heq : ∀ c, c < h → (c ∈ S ↔ c ∈ T))
    (hk : key j S a = key j T b) (ha : key j S a < h) :
    gap j S G a = gap j T G b := by
  unfold gap
  rw [gapStart_congr hh heq hk ha, hk]

/-- First block after all groups with key strictly below the target cut.
With an empty prefix it is block zero, so the initial gap is retained. -/
def prefixEnd (j : ℕ) (S : Finset Ordinal.{0}) (h : Ordinal.{0}) : ℕ := by
  classical
  exact S.sup (fun a => if key j S a < h then block j S a + 1 else 0)

theorem block_lt_prefixEnd {j : ℕ} {S : Finset Ordinal.{0}} {a h : Ordinal.{0}}
    (ha : a ∈ S) (hk : key j S a < h) : block j S a < prefixEnd j S h := by
  classical
  change block j S a + 1 ≤ _
  apply Finset.le_sup_of_le ha
  simp only [ite_eq_left hk, le_refl]

theorem prefixEnd_congr {j : ℕ} {S T : Finset Ordinal.{0}} {h : Ordinal.{0}}
    (hh : j ≤ finitePart h) (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T)) :
    prefixEnd j S h = prefixEnd j T h := by
  classical
  have one (S T : Finset Ordinal.{0})
      (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T)) :
      prefixEnd j S h ≤ prefixEnd j T h := by
    apply Finset.sup_le
    intro a ha
    split_ifs with hk
    · obtain ⟨b, hb, _, hkb, hbb, _⟩ := low_group_transfer hh heq ha hk
      rw [hbb]
      exact block_lt_prefixEnd hb (hkb ▸ hk)
    · exact Nat.zero_le _
  exact le_antisymm (one S T heq) (one T S (fun b hb => (heq b hb).symm))

theorem prefixEnd_le_gapStart {j : ℕ} {S : Finset Ordinal.{0}} {a h : Ordinal.{0}}
    (ha : h ≤ key j S a) : prefixEnd j S h ≤ gapStart j S a := by
  classical
  apply Finset.sup_le
  intro b hb
  split_ifs with hbh
  · exact block_lt_gapStart hb (hbh.trans_le ha)
  · exact Nat.zero_le _

theorem prefixEnd_le_tailStart (j : ℕ) (S : Finset Ordinal.{0}) (h : Ordinal.{0}) :
    prefixEnd j S h ≤ tailStart j S := by
  classical
  apply Finset.sup_le
  intro a ha
  split_ifs
  · exact Nat.succ_le_succ (Finset.le_sup (f := block j S) ha)
  · exact Nat.zero_le _

theorem piece_of_lt_block {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    {x : ExtOrd} (hx : x < ofOrd (Ordinal.omega0 * block j S a)) :
    piece j S a x = ⊥ := by
  classical
  rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
  · unfold piece
    split_ifs <;> rfl
  · exact (not_lt_of_ge le_top hx).elim
  · unfold piece
    split_ifs
    · rw [FiniteOrbitEmbedding.ray_ofOrd,
        ite_eq_left ((limitPart_le b).trans_lt (ofOrd_lt_ofOrd.mp hx))]
    · exact stepShifter_of_lt (ofOrd_ne_bot _) hx

theorem step_of_lt_prefix {n k : ℕ} {C x : ExtOrd}
    (hn : n ≤ k) (hx : x < ofOrd (Ordinal.omega0 * n)) :
    stepShifter k ⊥ C x = ⊥ := by
  by_cases hb : x = ⊥
  · rw [hb]; rfl
  · apply stepShifter_of_lt hb
    exact hx.trans_le (ofOrd_le_ofOrd.mpr (by gcongr))

/-- Before the common prefix ends, every decoding contribution transports.
No restriction to short or represented source values is needed. -/
theorem decode_eq_before_prefix {j : ℕ} {S T : Finset Ordinal.{0}} {h : Ordinal.{0}}
    (G : Finset ExtOrd) (C C' : ExtOrd)
    (hh : j ≤ finitePart h) (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T))
    {x : ExtOrd} (hx : x < ofOrd (Ordinal.omega0 * prefixEnd j S h)) :
    decode j S G C x = decode j T G C' x := by
  classical
  have one (S T : Finset Ordinal.{0}) (C C' : ExtOrd)
      (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T))
      (hx : x < ofOrd (Ordinal.omega0 * prefixEnd j S h)) :
      decode j S G C x ≤ decode j T G C' x := by
    apply max_le
    · apply Finset.sup_le
      intro a ha
      by_cases hk : key j S a < h
      · obtain ⟨b, hb, _, _, _, hp⟩ := low_group_transfer hh heq ha hk
        rw [hp]
        exact (Finset.le_sup (f := fun b => piece j T b x) hb).trans (le_max_left _ _)
      · have hn := (prefixEnd_le_gapStart (le_of_not_gt hk)).trans (gapStart_le j S a)
        rw [piece_of_lt_block (hx.trans_le (ofOrd_le_ofOrd.mpr (by gcongr)))]
        exact bot_le
    · apply max_le
      · apply Finset.sup_le
        intro a ha
        by_cases hk : key j S a < h
        · obtain ⟨b, hb, _, hkb, _, _⟩ := low_group_transfer hh heq ha hk
          rw [gap_congr G hh heq hkb hk]
          exact (Finset.le_sup (f := fun b => gap j T G b x) hb).trans
            ((le_max_left _ _).trans (le_max_right _ _))
        · rw [gap, step_of_lt_prefix (prefixEnd_le_gapStart (le_of_not_gt hk)) hx]
          exact bot_le
      · rw [step_of_lt_prefix (prefixEnd_le_tailStart j S h) hx]
        exact bot_le
  exact le_antisymm (one S T C C' heq hx)
    (one T S C' C (fun b hb => (heq b hb).symm)
      (by rwa [prefixEnd_congr hh (fun b hb => (heq b hb).symm)]))

/-- The gap preceding the first upper group starts immediately after the
unchanged prefix, even when that upper group is an orbit rather than a point. -/
theorem gapStart_first_upper {j : ℕ} {S : Finset Ordinal.{0}} {a h : Ordinal.{0}}
    (ha : h ≤ key j S a)
    (hfirst : ∀ b ∈ S, key j S b < key j S a → key j S b < h) :
    gapStart j S a = prefixEnd j S h := by
  classical
  apply le_antisymm _ (prefixEnd_le_gapStart ha)
  apply Finset.sup_le
  intro b hb
  split_ifs with hba
  · exact block_lt_prefixEnd hb (hfirst b hb hba)
  · exact Nat.zero_le _

theorem decode_prefix_reaches_of_first_upper
    {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd} {C : ExtOrd}
    {a h : Ordinal.{0}} (ha : a ∈ S) (hhG : ofOrd h ∈ G)
    (hh : h ≤ key j S a)
    (hfirst : ∀ b ∈ S, key j S b < key j S a → key j S b < h) :
    ofOrd h ≤ decode j S G C (ofOrd (Ordinal.omega0 * prefixEnd j S h)) := by
  apply decode_gap_reaches ha hhG (ofOrd_le_ofOrd.mpr hh)
  rw [gapStart_first_upper hh hfirst]

/-- An upper boundary value guarantees that the decoder reaches the cut at
the end of its low-key prefix. A shared orbit endpoint is included. -/
theorem decode_prefix_reaches
    {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd} {C : ExtOrd}
    {h : Ordinal.{0}} (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C)
    (hhG : ofOrd h ∈ G) (hupper : ∃ a ∈ S, h ≤ a) :
    ofOrd h ≤ decode j S G C (ofOrd (Ordinal.omega0 * prefixEnd j S h)) := by
  classical
  obtain ⟨a, ha, hha⟩ := hupper
  by_cases hk : key j S a < h
  · have hcode : encode j S a ≤ ofOrd (Ordinal.omega0 * prefixEnd j S h) :=
      (ofOrd_lt_ofOrd.mpr (code_add_lt_mul
        (Nat.cast_lt.mpr (block_lt_prefixEnd ha hk)) _)).le
    calc ofOrd h ≤ ofOrd a := ofOrd_le_ofOrd.mpr hha
      _ = decode j S G C (encode j S a) := (decode_encode ha).symm
      _ ≤ _ := (decode_witness hG hC).mono hcode
  · let U := S.filter (fun b => h ≤ key j S b)
    have hU : U.Nonempty := ⟨a, Finset.mem_filter.mpr ⟨ha, le_of_not_gt hk⟩⟩
    obtain ⟨b, hb, hmin⟩ := U.exists_min_image (key j S) hU
    apply decode_prefix_reaches_of_first_upper (Finset.mem_filter.mp hb).1 hhG
      (Finset.mem_filter.mp hb).2
    intro c hc hcb
    by_contra hn
    exact not_lt_of_ge (hmin c (Finset.mem_filter.mpr ⟨hc, le_of_not_gt hn⟩)) hcb

theorem decode_cap_ceiling {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd}
    {C C' h : ExtOrd} (hC : min C h = min C' h) (x : ExtOrd) :
    min (decode j S G C x) h = min (decode j S G C' x) h := by
  have hs : min (stepShifter (tailStart j S) ⊥ C x) h =
      min (stepShifter (tailStart j S) ⊥ C' x) h := by
    classical
    rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
    · rfl
    · exact hC
    · change min (if _ then _ else _) h = min (if _ then _ else _) h
      split_ifs <;> first | rfl | exact hC
  simp only [decode, min_max_distrib_right, hs]

/-- The decoder comparison includes every source value, not only short
ones: below the prefix end the functions agree literally, and above it
both reach the external grid cut. -/
theorem decode_cap_agree_of_upper
    {j : ℕ} {S T : Finset Ordinal.{0}} {G : Finset ExtOrd} {C C' : ExtOrd}
    {h : Ordinal.{0}} (hG : ∀ z ∈ G, SelfVis j z)
    (hC : SelfVis j C) (hC' : SelfVis j C') (hhG : ofOrd h ∈ G)
    (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T))
    (hS : ∃ a ∈ S, h ≤ a) (hT : ∃ a ∈ T, h ≤ a) (x : ExtOrd) :
    min (decode j S G C x) (ofOrd h) = min (decode j T G C' x) (ofOrd h) := by
  have hh : j ≤ finitePart h := selfVis_ofOrd_iff.mp (hG _ hhG)
  by_cases hx : x < ofOrd (Ordinal.omega0 * prefixEnd j S h)
  · rw [decode_eq_before_prefix G C C' hh heq hx]
  · have hp := decode_prefix_reaches hG hC hhG hS
    have hq := decode_prefix_reaches hG hC' hhG hT
    rw [← prefixEnd_congr hh heq] at hq
    rw [min_eq_right (hp.trans ((decode_witness hG hC).mono (le_of_not_gt hx))),
      min_eq_right (hq.trans ((decode_witness hG hC').mono (le_of_not_gt hx)))]

theorem block_le_twice_card {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : a ∈ S) : block j S a ≤ 2 * S.card := by
  have hr := rank_lt_card (j := j) ha
  classical
  unfold block
  split_ifs <;> omega

/-- The unused odd slot before an orbit is genuine room for a visible cut. -/
theorem gapStart_lt_orbit_block {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : Orbit j S a) : gapStart j S a < block j S a := by
  classical
  have hg : gapStart j S a ≤ 2 * rank j S a + 1 := by
    apply Finset.sup_le
    intro b hb
    split_ifs with hk
    · have hr := rank_lt_of_key_lt hb hk
      unfold block
      split_ifs <;> omega
    · omega
  simp only [block, ite_eq_left ha]
  omega

/-- Each profile has a visible grid cut reaching the external cut and lying
below every upper boundary source. The spare terminal block handles profiles
whose entire boundary is below the external cut, including an empty boundary. -/
theorem exists_source_cut {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd}
    {C : ExtOrd} {h : Ordinal.{0}}
    (hG : ∀ z ∈ G, SelfVis j z) (_hC : SelfVis j C)
    (hhG : ofOrd h ∈ G) (hhC : ofOrd h ≤ C) :
    ∃ b ≤ 2 * S.card + 1,
      ofOrd h ≤ decode j S G C (ofOrd (Ordinal.omega0 * b + j)) ∧
      ∀ a ∈ S, h ≤ a → ofOrd (Ordinal.omega0 * b + j) ≤ encode j S a := by
  classical
  let U := S.filter (fun a => h ≤ a)
  by_cases hU : U.Nonempty
  · obtain ⟨a, haU, hmin⟩ := U.exists_min_image id hU
    have ha := (Finset.mem_filter.mp haU).1
    have hha := (Finset.mem_filter.mp haU).2
    have hmincode (b : Ordinal.{0}) (hb : b ∈ S) (hhb : h ≤ b) :
        encode j S a ≤ encode j S b :=
      (encode_strictMonoOn j S).monotoneOn ha hb
        (hmin b (Finset.mem_filter.mpr ⟨hb, hhb⟩))
    by_cases hv : j ≤ finitePart a
    · have hoff : offset j S a = j := by
        unfold offset
        split_ifs with ho
        · exact le_antisymm ho.1 hv
        · rfl
      have he : encode j S a = ofOrd (Ordinal.omega0 * block j S a + j) := by
        rw [encode, hoff]
      refine ⟨block j S a, (block_le_twice_card ha).trans (Nat.le_succ _), ?_, ?_⟩
      · rw [← he, decode_encode ha]
        exact ofOrd_le_ofOrd.mpr hha
      · intro b hb hhb
        rw [← he]
        exact hmincode b hb hhb
    · have ho := orbit_of_invisible ha (lt_of_not_ge hv)
      have hfloor : h ≤ key j S a := by
        simp only [key, ite_eq_left ho]
        apply le_of_not_gt
        intro hl
        exact not_lt_of_ge hha
          (invisible_lt_cut (lt_of_not_ge hv) (selfVis_ofOrd_iff.mp (hG _ hhG)) hl)
      refine ⟨gapStart j S a,
        ((gapStart_le j S a).trans (block_le_twice_card ha)).trans (Nat.le_succ _),
        ?_, ?_⟩
      · apply decode_gap_reaches ha hhG (ofOrd_le_ofOrd.mpr hfloor)
        exact ofOrd_le_ofOrd.mpr le_self_add
      · intro b hb hhb
        apply le_trans _ (hmincode b hb hhb)
        apply ofOrd_le_ofOrd.mpr
        exact (code_add_lt_mul (Nat.cast_lt.mpr (gapStart_lt_orbit_block ho)) _).le.trans
          le_self_add
  · have ht : tailStart j S ≤ 2 * S.card + 1 := by
      apply Nat.succ_le_succ
      exact Finset.sup_le (fun a ha => block_le_twice_card ha)
    refine ⟨tailStart j S, ht, hhC.trans (decode_tail (ofOrd_le_ofOrd.mpr le_self_add)), ?_⟩
    intro a ha hha
    exact (hU ⟨a, Finset.mem_filter.mpr ⟨ha, hha⟩⟩).elim

section Profile
variable {X : Type*} [Fintype X]

/-- Whole-function capped agreement for decoders of boundary profiles.
The grid must contain the external cut and both terminal ceilings must
reach it. No unsupported-grid-point comparison is left as a hypothesis. -/
theorem decode_cap_agree {j : ℕ} {p q : X → ExtOrd}
    {G : Finset ExtOrd} {C C' : ExtOrd} {h : Ordinal.{0}}
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) (hC' : SelfVis j C')
    (hhG : ofOrd h ∈ G) (hhC : ofOrd h ≤ C) (hhC' : ofOrd h ≤ C')
    (hp : ∀ d, p d ≠ ⊤) (hq : ∀ d, q d ≠ ⊤)
    (hpq : ∀ d, min (p d) (ofOrd h) = min (q d) (ofOrd h)) (x : ExtOrd) :
    min (decode j (values p) G C x) (ofOrd h) =
      min (decode j (values q) G C' x) (ofOrd h) := by
  classical
  by_cases hhigh : ∃ d, ofOrd h ≤ p d
  · obtain ⟨d, hd⟩ := hhigh
    have hqd : ofOrd h ≤ q d := by
      have he := hpq d
      rw [min_eq_right hd] at he
      exact he.trans_le (min_le_left _ _)
    have upper (v : X → ExtOrd) (hv : ∀ d, v d ≠ ⊤) (hd : ofOrd h ≤ v d) :
        ∃ a ∈ values v, h ≤ a := by
      rcases ExtOrd.cases (v d) with hb | ht | ⟨a, ha⟩
      · exact (not_ofOrd_le_bot h (hb ▸ hd)).elim
      · exact (hv d ht).elim
      · exact ⟨a, mem_values.mpr ⟨d, ha⟩, ofOrd_le_ofOrd.mp (ha ▸ hd)⟩
    apply decode_cap_agree_of_upper hG hC hC' hhG _ (upper p hp hd) (upper q hq hqd)
    intro b hb
    constructor
    · rintro hbS
      obtain ⟨e, he⟩ := mem_values.mp hbS
      have hlt : p e < ofOrd h := he ▸ ofOrd_lt_ofOrd.mpr hb
      exact mem_values.mpr ⟨e, (eq_of_cap_eq_lt (hpq e) hlt).symm.trans he⟩
    · rintro hbT
      obtain ⟨e, he⟩ := mem_values.mp hbT
      have hlt : q e < ofOrd h := he ▸ ofOrd_lt_ofOrd.mpr hb
      exact mem_values.mpr ⟨e, (eq_of_cap_eq_lt (hpq e).symm hlt).symm.trans he⟩
  · have he : p = q := funext fun d =>
      eq_of_cap_eq_lt (hpq d) (lt_of_not_ge (fun hd => hhigh ⟨d, hd⟩))
    rw [he]
    exact decode_cap_ceiling (by rw [min_eq_right hhC, min_eq_right hhC']) x

/-- A constructed common source-grid cut with all three scalar properties
needed by coupled source-prefix decoding. It covers unused gaps as well as
hosted orbits, and has a uniform finite source-grid bound. -/
theorem exists_common_source_cut {j : ℕ} {p q : X → ExtOrd}
    {G : Finset ExtOrd} {C C' : ExtOrd} {h : Ordinal.{0}}
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) (hC' : SelfVis j C')
    (hhG : ofOrd h ∈ G) (hhC : ofOrd h ≤ C) (hhC' : ofOrd h ≤ C')
    (hp : ∀ d, p d ≠ ⊤) (hq : ∀ d, q d ≠ ⊤)
    (hpq : ∀ d, min (p d) (ofOrd h) = min (q d) (ofOrd h)) :
    ∃ b ≤ 2 * Fintype.card X + 1,
      let e := ofOrd (Ordinal.omega0 * b + j)
      SelfVis j e ∧
      (∀ d, min (PairedSlotEncoding.normalize j p d) e =
        min (PairedSlotEncoding.normalize j q d) e) ∧
      ofOrd h ≤ decode j (values p) G C e ∧
      ofOrd h ≤ decode j (values q) G C' e ∧
      (∀ x, min (decode j (values p) G C x) (ofOrd h) =
        min (decode j (values q) G C' x) (ofOrd h)) := by
  obtain ⟨b, hb, hread, hupper⟩ := exists_source_cut (S := values p) hG hC hhG hhC
  obtain ⟨c, hc, hread', hupper'⟩ := exists_source_cut (S := values q) hG hC' hhG hhC'
  have hcompare := decode_cap_agree hG hC hC' hhG hhC hhC' hp hq hpq
  let e := ofOrd (Ordinal.omega0 * min b c + j)
  have hbound : min b c ≤ 2 * Fintype.card X + 1 := by
    have hn := values_card_le p
    omega
  have he₁ : e ≤ ofOrd (Ordinal.omega0 * b + j) := by
    apply ofOrd_le_ofOrd.mpr
    gcongr
    exact min_le_left b c
  have he₂ : e ≤ ofOrd (Ordinal.omega0 * c + j) := by
    apply ofOrd_le_ofOrd.mpr
    gcongr
    exact min_le_right b c
  have both : ofOrd h ≤ decode j (values p) G C e ∧
      ofOrd h ≤ decode j (values q) G C' e := by
    have he := hcompare e
    rcases le_total b c with hbc | hcb
    · have hpread : ofOrd h ≤ decode j (values p) G C e := by
        simpa only [e, min_eq_left hbc] using hread
      rw [min_eq_right hpread] at he
      exact ⟨hpread, he.trans_le (min_le_left _ _)⟩
    · have hqread : ofOrd h ≤ decode j (values q) G C' e := by
        simpa only [e, min_eq_right hcb] using hread'
      rw [min_eq_right hqread] at he
      exact ⟨he.symm.trans_le (min_le_left _ _), hqread⟩
  refine ⟨min b c, hbound, ?_, ?_, both.1, both.2, hcompare⟩
  · apply selfVis_ofOrd_iff.mpr
    simp only [finitePart_mul_add, le_refl]
  · intro d
    change min (PairedSlotEncoding.normalize j p d) e =
      min (PairedSlotEncoding.normalize j q d) e
    by_cases hd : p d < ofOrd h
    · rw [normalize_prefix (selfVis_ofOrd_iff.mp (hG _ hhG)) hpq d hd]
    · have hpd : ofOrd h ≤ p d := le_of_not_gt hd
      have hqd : ofOrd h ≤ q d := by
        have he := hpq d
        rw [min_eq_right hpd] at he
        exact he.trans_le (min_le_left _ _)
      have upper (v : X → ExtOrd) (hv : ∀ d, v d ≠ ⊤) (k : ℕ)
          (hk : e ≤ ofOrd (Ordinal.omega0 * k + j))
          (hu : ∀ a ∈ values v, h ≤ a →
            ofOrd (Ordinal.omega0 * k + j) ≤ encode j (values v) a)
          (hd : ofOrd h ≤ v d) : e ≤ PairedSlotEncoding.normalize j v d := by
        rcases ExtOrd.cases (v d) with hb | ht | ⟨a, ha⟩
        · exact (not_ofOrd_le_bot h (hb ▸ hd)).elim
        · exact (hv d ht).elim
        · rw [normalize_ofOrd ha]
          exact hk.trans (hu a (mem_values.mpr ⟨d, ha⟩) (ofOrd_le_ofOrd.mp (ha ▸ hd)))
      rw [min_eq_right (upper p hp b he₁ hupper hpd),
        min_eq_right (upper q hq c he₂ hupper' hqd)]

end Profile

/-- The common source grid has one reserved block beyond every occupied
paired slot. It includes bottom and every visible endpoint up to that block. -/
def sourceGrid (j n : ℕ) : Finset ExtOrd := by
  classical
  exact insert ⊥ ((Finset.range (2 * n + 2)).image
    (fun b : ℕ => ofOrd (Ordinal.omega0 * b + j)))

theorem sourceGrid_bot (j n : ℕ) : ⊥ ∈ sourceGrid j n := by
  classical
  exact Finset.mem_insert_self _ _

theorem sourceGrid_endpoint {j n b : ℕ} (hb : b ≤ 2 * n + 1) :
    ofOrd (Ordinal.omega0 * b + j) ∈ sourceGrid j n := by
  classical
  exact Finset.mem_insert_of_mem (Finset.mem_image.mpr
    ⟨b, Finset.mem_range.mpr (by omega), rfl⟩)

theorem sourceGrid_visible {j n : ℕ} {e : ExtOrd} (he : e ∈ sourceGrid j n) :
    SelfVis j e := by
  classical
  rcases Finset.mem_insert.mp he with rfl | he
  · exact selfVis_bot j
  · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp he
    apply selfVis_ofOrd_iff.mpr
    simp only [finitePart_mul_add, le_refl]

section Profile
variable {X : Type*} [Fintype X]

/-- The reserved terminal endpoint reads the chosen ceiling exactly. This
is separate from the bound on occupied alphabet values. -/
theorem decode_reserved_ceiling {j : ℕ} {p : X → ExtOrd} {G : Finset ExtOrd}
    {C : ExtOrd} (hC : SelfVis j C) (hpC : ∀ d, p d ≤ C) :
    decode j (values p) G C
      (ofOrd (Ordinal.omega0 * (2 * Fintype.card X + 1 : ℕ) + j)) = C := by
  have ht : tailStart j (values p) ≤ 2 * Fintype.card X + 1 := by
    apply Nat.succ_le_succ
    apply Finset.sup_le
    intro a ha
    have hn := values_card_le p
    have hb := block_le_twice_card (j := j) ha
    omega
  apply le_antisymm
  · apply decode_le hC
    intro a ha
    obtain ⟨d, hd⟩ := mem_values.mp ha
    simpa only [hd] using hpC d
  · apply decode_tail
    apply ofOrd_le_ofOrd.mpr
    exact (by gcongr : Ordinal.omega0 * tailStart j (values p) ≤
      Ordinal.omega0 * (2 * Fintype.card X + 1 : ℕ)).trans le_self_add

/-- All external cuts, including bottom and literal top. The returned cut
belongs to a fixed finite source grid independent of the target ordinals. -/
theorem exists_common_cut {j : ℕ} {p q : X → ExtOrd}
    {G : Finset ExtOrd} {C C' h : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) (hC' : SelfVis j C')
    (hhG : h ∈ G) (hhC : h ≤ C) (hhC' : h ≤ C')
    (hp : ∀ d, p d ≠ ⊤) (hq : ∀ d, q d ≠ ⊤)
    (hpq : ∀ d, min (p d) h = min (q d) h) :
    ∃ e ∈ sourceGrid j (Fintype.card X),
      (∀ d, min (PairedSlotEncoding.normalize j p d) e =
        min (PairedSlotEncoding.normalize j q d) e) ∧
      h ≤ decode j (values p) G C e ∧ h ≤ decode j (values q) G C' e ∧
      (∀ x, min (decode j (values p) G C x) h = min (decode j (values q) G C' x) h) := by
  rcases ExtOrd.cases h with rfl | rfl | ⟨a, rfl⟩
  · exact ⟨⊥, sourceGrid_bot _ _, fun _ => by simp, bot_le, bot_le, fun _ => by simp⟩
  · have he : p = q := funext fun d => by simpa only [min_top_right] using hpq d
    have hc : C = ⊤ := top_le_iff.mp hhC
    have hc' : C' = ⊤ := top_le_iff.mp hhC'
    subst q
    subst C
    subst C'
    refine ⟨ofOrd (Ordinal.omega0 * (2 * Fintype.card X + 1 : ℕ) + j),
      sourceGrid_endpoint le_rfl, fun _ => rfl, ?_, ?_, fun _ => rfl⟩ <;>
      rw [decode_reserved_ceiling (show SelfVis j ⊤ from rfl) (fun _ => le_top)]
  · obtain ⟨b, hb, _, hagree, hread, hread', hcompare⟩ :=
      exists_common_source_cut hG hC hC' hhG hhC hhC' hp hq hpq
    exact ⟨_, sourceGrid_endpoint hb, hagree, hread, hread', hcompare⟩

/-- The same largest-agreement-grid formula used by the source-row layer,
specialized to the paired normalization and its fixed endpoint grid. -/
def largestCommonCut (j : ℕ) (p q : X → ExtOrd) : ExtOrd := by
  classical
  exact ((sourceGrid j (Fintype.card X)).filter (fun e =>
    ∀ d, min (PairedSlotEncoding.normalize j p d) e =
      min (PairedSlotEncoding.normalize j q d) e)).sup id

/-- The coupled constructor may use its largest common grid cut, rather
than the smaller witness selected by the existence proof. -/
theorem largestCommonCut_spec {j : ℕ} {p q : X → ExtOrd}
    {G : Finset ExtOrd} {C C' h : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) (hC' : SelfVis j C')
    (hhG : h ∈ G) (hhC : h ≤ C) (hhC' : h ≤ C')
    (hp : ∀ d, p d ≠ ⊤) (hq : ∀ d, q d ≠ ⊤)
    (hpq : ∀ d, min (p d) h = min (q d) h) :
    let e := largestCommonCut j p q
    e ∈ sourceGrid j (Fintype.card X) ∧ SelfVis j e ∧
      (∀ d, min (PairedSlotEncoding.normalize j p d) e =
        min (PairedSlotEncoding.normalize j q d) e) ∧
      h ≤ decode j (values p) G C e ∧ h ≤ decode j (values q) G C' e ∧
      (∀ x, min (decode j (values p) G C x) h = min (decode j (values q) G C' x) h) := by
  classical
  let A := (sourceGrid j (Fintype.card X)).filter (fun e =>
    ∀ d, min (PairedSlotEncoding.normalize j p d) e =
      min (PairedSlotEncoding.normalize j q d) e)
  have hA : A.Nonempty :=
    ⟨⊥, Finset.mem_filter.mpr ⟨sourceGrid_bot _ _, fun _ => by simp⟩⟩
  obtain ⟨e, heA, he⟩ := Finset.sup_mem_of_nonempty (f := id) hA
  change e = largestCommonCut j p q at he
  have heG : largestCommonCut j p q ∈ sourceGrid j (Fintype.card X) :=
    he ▸ (Finset.mem_filter.mp heA).1
  have hagree : ∀ d, min (PairedSlotEncoding.normalize j p d) (largestCommonCut j p q) =
      min (PairedSlotEncoding.normalize j q d) (largestCommonCut j p q) :=
    he ▸ (Finset.mem_filter.mp heA).2
  obtain ⟨c, hcG, hc, hread, hread', hcompare⟩ :=
    exists_common_cut hG hC hC' hhG hhC hhC' hp hq hpq
  have hce : c ≤ largestCommonCut j p q :=
    Finset.le_sup (f := id) (Finset.mem_filter.mpr ⟨hcG, hc⟩)
  exact ⟨heG, sourceGrid_visible heG, hagree,
    hread.trans ((decode_witness hG hC).mono hce),
    hread'.trans ((decode_witness hG hC').mono hce), hcompare⟩

end Profile

end
end VaughtConjecture.Knight.PairedSlotComparison

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.CanonicalPairedPrefix
section _Consolidated_005

/-! # Relative prefix room for canonical paired inventories

A complete field inventory is normalized at once. Literal low-prefix stability
is only half the assertion: new upper groups must not enter below the old cut.
The canonical fixed-point hypothesis supplies exactly this relative slot bound.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalPairedPrefix
open Transform Value ExtOrd PairedSlotEncoding CanonicalPairedEncoding
noncomputable section

def lowerGroups (j : ℕ) (S : Finset Ordinal.{0}) (h : Ordinal.{0}) : ℕ :=
  ((PairedSlotEncoding.keys j S).filter (· < h)).card

/-- If a canonical field reaches a grid cut, the unchanged lower groups leave
enough room for a new point group at or above that cut. -/
theorem cut_le_next_slot {j B : ℕ} {S : Finset Ordinal.{0}}
    (hc : ∀ a ∈ S, encode j S a = ofOrd a)
    (hu : ∃ a ∈ S, Ordinal.omega0 * B + j ≤ a) :
    (Ordinal.omega0 : Ordinal.{0}) * B + j ≤
      Ordinal.omega0 * (2 * lowerGroups j S (Ordinal.omega0 * B + j) + 1 : ℕ) + j := by
  classical
  let h := Ordinal.omega0 * B + j
  let U := S.filter (fun a => h ≤ a)
  have hU : U.Nonempty := by
    obtain ⟨a, ha, hh⟩ := hu
    exact ⟨a, Finset.mem_filter.mpr ⟨ha, hh⟩⟩
  obtain ⟨a, haU, hmin⟩ := U.exists_min_image id hU
  have ha := (Finset.mem_filter.mp haU).1
  have hha : h ≤ a := (Finset.mem_filter.mp haU).2
  have he : a = codeOrd j S a := (ofOrd_inj.mp (hc a ha)).symm
  by_cases hk : key j S a < h
  · have hr : PairedSlotEncoding.rank j S a < lowerGroups j S h := by
      apply Finset.card_lt_card
      apply (Finset.ssubset_iff_of_subset (fun x hx =>
        Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hx).1,
          (Finset.mem_filter.mp hx).2.trans hk⟩)).mpr
      exact ⟨key j S a, Finset.mem_filter.mpr ⟨Finset.mem_image_of_mem _ ha, hk⟩,
        by simp⟩
    have hb : block j S a ≤ 2 * lowerGroups j S h + 1 := by
      unfold block
      split_ifs <;> omega
    apply hha.trans
    rw [he]
    exact add_le_add (by gcongr) (Nat.cast_le.mpr (offset_le j S a))
  · have hf : (PairedSlotEncoding.keys j S).filter (· < key j S a) =
        (PairedSlotEncoding.keys j S).filter (· < h) := by
      ext x
      simp only [Finset.mem_filter]
      constructor
      · rintro ⟨hx, hxa⟩
        obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hx
        have hba : b < a := by
          by_contra hn
          exact hxa.not_ge (key_mono j S (not_lt.mp hn))
        have hbh : b < h := by
          by_contra hn
          exact hba.not_ge (hmin b (Finset.mem_filter.mpr ⟨hb, not_lt.mp hn⟩))
        exact ⟨Finset.mem_image_of_mem _ hb, (key_le j S b).trans_lt hbh⟩
      · rintro ⟨hx, hxh⟩
        exact ⟨hx, hxh.trans_le (not_lt.mp hk)⟩
    have hr : PairedSlotEncoding.rank j S a = lowerGroups j S h := congrArg Finset.card hf
    by_cases ho : Orbit j S a
    · obtain ⟨b, hb, hbj, hba⟩ := ho.2
      have hhb : h ≤ b := by
        apply (not_lt.mp hk).trans
        simpa only [key, ite_eq_left ho, ← hba] using limitPart_le b
      have hab := hmin b (Finset.mem_filter.mpr ⟨hb, hhb⟩)
      have haj : finitePart a < j :=
        (finitePart_le_of_le_of_limitPart_eq hab hba.symm).trans_lt hbj
      have hB : B ≤ 2 * lowerGroups j S h + 1 := by
        by_contra hn
        have hblock : block j S a ≤ B := by
          simp only [block, ite_eq_left ho, hr]
          omega
        have hsmall : a < h := by
          rw [he]
          apply lt_of_lt_of_le
            ((add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr
              (show offset j S a < j by simpa only [offset, ite_eq_left ho] using haj)))
          exact add_le_add (by gcongr) le_rfl
        exact hsmall.not_ge hha
      exact add_le_add (by gcongr) le_rfl
    · have hh : codeOrd j S a =
          Ordinal.omega0 * (2 * lowerGroups j S h + 1 : ℕ) + j := by
        simp only [codeOrd, block, offset, ite_eq_right ho, hr]
      exact hha.trans_eq (he.trans hh)

section Profile
variable {X : Type*} [Fintype X]

theorem fixed_values {j : ℕ} {p : X → ExtOrd}
    (hc : normalize j p = p) : ∀ a ∈ values p, encode j (values p) a = ofOrd a := by
  intro a ha
  obtain ⟨d, hd⟩ := mem_values.mp ha
  exact (normalize_ofOrd hd).symm.trans ((congrFun hc d).trans hd)

theorem normalize_upper {j B : ℕ} {p q : X → ExtOrd}
    (hc : normalize j p = p) (hp : ∀ d, p d ≠ ⊤)
    (hag : ∀ d, min (p d) (ofOrd (Ordinal.omega0 * B + j)) =
      min (q d) (ofOrd (Ordinal.omega0 * B + j)))
    (d : X) (hd : ofOrd (Ordinal.omega0 * B + j) ≤ q d) :
    ofOrd (Ordinal.omega0 * B + j) ≤ normalize j q d := by
  classical
  let h := Ordinal.omega0 * B + j
  have hv : j ≤ finitePart h := by simp only [h, finitePart_mul_add, le_refl]
  have hpref := keys_prefix hv (values_prefix hag)
  have hl : lowerGroups j (values p) h = lowerGroups j (values q) h :=
    congrArg Finset.card hpref
  have hpd : ofOrd h ≤ p d := by
    have he := hag d
    rw [min_eq_right hd] at he
    exact (min_eq_right_iff.mp he)
  have hu : ∃ a ∈ values p, h ≤ a := by
    rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
    · exact (ofOrd_ne_bot h (le_bot_iff.mp (hb ▸ hpd))).elim
    · exact (hp d ht).elim
    · exact ⟨a, mem_values.mpr ⟨d, ha⟩, ofOrd_le_ofOrd.mp (ha ▸ hpd)⟩
  have hbound := cut_le_next_slot (B := B) (fixed_values hc) hu
  rw [hl] at hbound
  rcases ExtOrd.cases (q d) with hb | ht | ⟨a, ha⟩
  · exact (ofOrd_ne_bot h (le_bot_iff.mp (hb ▸ hd))).elim
  · simp only [PairedSlotEncoding.normalize, ht, le_top]
  · have haS : a ∈ values q := mem_values.mpr ⟨d, ha⟩
    have hha : h ≤ a := ofOrd_le_ofOrd.mp (ha ▸ hd)
    by_cases hk : key j (values q) a < h
    · have ho : Orbit j (values q) a := by
        by_contra hn
        simp only [key, ite_eq_right hn] at hk
        exact hk.not_ge hha
      obtain ⟨b, hbS, hbj, hba⟩ := ho.2
      have hbh : b < h := invisible_lt_cut hbj hv (by
        simpa only [key, ite_eq_left ho, ← hba] using hk)
      obtain ⟨e, he⟩ := mem_values.mp hbS
      have hlow : normalize j q e = q e := by
        have heqOld : p e = q e :=
          (eq_of_cap_eq_lt (hag e).symm (he ▸ ofOrd_lt_ofOrd.mpr hbh)).symm
        have hpe : p e < ofOrd h := heqOld ▸ he ▸ ofOrd_lt_ofOrd.mpr hbh
        calc
          normalize j q e = normalize j p e := (normalize_prefix hv hag e hpe).symm
          _ = p e := congrFun hc e
          _ = q e := heqOld
      have haround : ofOrd a ≤ extVisibilityReplace (ofOrd b) j j := by
        rw [extVisibilityReplace_ofOrd, visibilityReplace, ite_eq_left hbj,
          ordinalReplace, hba]
        apply ofOrd_le_ofOrd.mpr
        calc
          a = limitPart a + finitePart a := (limitPart_add_finitePart a).symm
          _ ≤ limitPart a + j := add_le_add_right (Nat.cast_le.mpr ho.1) _
      have hround : extVisibilityReplace (ofOrd b) j j = ofOrd h := by
        apply le_antisymm
        · exact (evr_mono (ofOrd_lt_ofOrd.mpr hbh).le (le_refl j)).trans_eq
            (selfVis_ofOrd_iff.mpr hv)
        · exact (ofOrd_le_ofOrd.mpr hha).trans haround
      have heq : ofOrd a = ofOrd h := le_antisymm
        (haround.trans_eq hround) (ofOrd_le_ofOrd.mpr hha)
      have hw := (PairedSlotIncoming.encoder_bounded j (values q)).comm
        (ofOrd b) j j le_rfl le_rfl
      rw [hround, ← heq, PairedSlotIncoming.encoder_at haS,
        ← he, PairedSlotIncoming.encoder_profile, hlow, he, hround] at hw
      rw [normalize_ofOrd ha, hw]
    · have hr : lowerGroups j (values q) h ≤ PairedSlotEncoding.rank j (values q) a :=
        Finset.card_le_card (fun x hx => Finset.mem_filter.mpr
          ⟨(Finset.mem_filter.mp hx).1, (Finset.mem_filter.mp hx).2.trans_le (not_lt.mp hk)⟩)
      rw [normalize_ofOrd ha]
      apply ofOrd_le_ofOrd.mpr
      apply hbound.trans
      by_cases ho : Orbit j (values q) a
      · have hb : 2 * lowerGroups j (values q) h + 1 < block j (values q) a := by
          simp only [block, ite_eq_left ho]
          omega
        exact (code_add_lt_mul (Nat.cast_lt.mpr hb) j).le.trans le_self_add
      · have hb : 2 * lowerGroups j (values q) h + 1 ≤ block j (values q) a := by
          simp only [block, ite_eq_right ho]
          omega
        exact add_le_add (by gcongr) (by simp only [offset, ite_eq_right ho, le_refl])

/-- Relative normalization retains the entire original cut, not only the
coordinates strictly below it. The ambient must be a proper canonical fixed point. -/
theorem normalize_cap {j B : ℕ} {p q : X → ExtOrd}
    (hc : normalize j p = p) (hp : ∀ d, p d ≠ ⊤)
    (hag : ∀ d, min (p d) (ofOrd (Ordinal.omega0 * B + j)) =
      min (q d) (ofOrd (Ordinal.omega0 * B + j))) (d : X) :
    min (normalize j q d) (ofOrd (Ordinal.omega0 * B + j)) =
      min (p d) (ofOrd (Ordinal.omega0 * B + j)) := by
  by_cases hd : p d < ofOrd (Ordinal.omega0 * B + j)
  · rw [← normalize_prefix (by simp only [finitePart_mul_add, le_refl]) hag d hd, hc]
  · have hqd : ofOrd (Ordinal.omega0 * B + j) ≤ q d := by
      have he := hag d
      rw [min_eq_right (not_lt.mp hd)] at he
      exact min_eq_right_iff.mp he.symm
    rw [min_eq_right (normalize_upper hc hp hag d hqd), min_eq_right (not_lt.mp hd)]

end Profile
end
end VaughtConjecture.Knight.CanonicalPairedPrefix

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.CanonicalPairedProfiles
section _Consolidated_006

/-! # Canonical inventories on the complete field vector

This is a separate inventory, not a change to the refuted all-short family.
The finite type `X` counts every field normalized together, including auxiliary
fields. No boundary-cardinality estimate is substituted for its cardinality.

The inventory supplies canonical representatives and relative capped agreement.
It does not yet supply a prefix-fixing inverse or coupled semantic sections.
The ordinary exact decoder below is deliberately not claimed to fix unused grids.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalPairedProfiles
open Transform Value ExtOrd PairedSlotEncoding PairedSlotProfiles SharpWitnessComposition
noncomputable section

section Inventory
variable (X : Type*) [Fintype X] (j : ℕ)

/-- Proper canonical fixed points on the complete inventory. -/
def inventory : Set (X → ExtOrd) :=
  {p | PairedSlotEncoding.normalize j p = p ∧ ∀ d, p d ≠ ⊤}

theorem inventory_coded {p : X → ExtOrd} (hp : p ∈ inventory X j) (d : X) :
    p d ∈ ExtOrd.codedAlphabet (2 * Fintype.card X) j := by
  rw [← congrFun hp.1 d]
  exact normalize_mem j p d (hp.2 d)

theorem inventory_finite : (inventory X j).Finite :=
  (ExtOrd.codedLabellings_finite X (2 * Fintype.card X) j).subset
    (fun _ hp => inventory_coded X j hp)

theorem inventory_short {p : X → ExtOrd} (hp : p ∈ inventory X j) (d : X) :
    Short j (p d) := by
  rw [← congrFun hp.1 d]
  exact normalize_short j p d

theorem inventory_bound {p : X → ExtOrd} (hp : p ∈ inventory X j) (d : X) :
    p d ≤ sourceCeiling j X := by
  rw [← congrFun hp.1 d]
  exact normalize_le_ceiling hp.2 d

theorem normalize_mem_inventory {p : X → ExtOrd} (hp : ∀ d, p d ≠ ⊤) :
    PairedSlotEncoding.normalize j p ∈ inventory X j := by
  refine ⟨CanonicalPairedEncoding.normalize_idempotent j p, ?_⟩
  intro d
  rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
  · simpa only [PairedSlotEncoding.normalize, hb] using
      (show (⊥ : ExtOrd) ≠ ⊤ from hb ▸ hp d)
  · exact (hp d ht).elim
  · rw [normalize_ofOrd ha]
    exact ofOrd_ne_top _

/-- The relative prefix theorem applies coordinatewise to the full field vector,
including auxiliary fields, and uses the original grid cut. -/
theorem normalize_cap {a p : X → ExtOrd} {B : ℕ}
    (ha : a ∈ inventory X j)
    (hag : ∀ d, min (a d) (ofOrd (Ordinal.omega0 * B + j)) =
      min (p d) (ofOrd (Ordinal.omega0 * B + j))) (d : X) :
    min (PairedSlotEncoding.normalize j p d) (ofOrd (Ordinal.omega0 * B + j)) =
      min (a d) (ofOrd (Ordinal.omega0 * B + j)) :=
  CanonicalPairedPrefix.normalize_cap ha.1 ha.2 hag d

/-- All fields, not merely the old boundary, contribute to the slot budget. -/
theorem complete_field_count {O A : Type*} [Fintype O] [Fintype A] :
    2 * Fintype.card (O ⊕ A) = 2 * (Fintype.card O + Fintype.card A) := by
  rw [Fintype.card_sum]

end Inventory

section Scheme
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  (sem : Semantics D) (BJ : Finset ι × ℕ) [Fintype (D.below BJ)] (j : ℕ)

/-- Lawful canonical profiles; membership includes no completion assumption. -/
def family : Set (D.below BJ → ExtOrd) :=
  {p | RespectsSemanticsBelow sem BJ p ∧ p ∈ inventory (D.below BJ) j}

theorem family_finite : (family sem BJ j).Finite :=
  (inventory_finite (D.below BJ) j).subset (fun _ hp => hp.2)

theorem normalize_mem_family {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) (ht : ∀ d, p d ≠ ⊤)
    (hg : ∀ d : D.below BJ, D.grade d.1 ≤ j) :
    PairedSlotEncoding.normalize j p ∈ family sem BJ j :=
  ⟨PairedSlotIncoming.normalize_respects hp hg,
    normalize_mem_inventory (D.below BJ) j ht⟩

/-- Canonical representatives have constructed incoming lawfulness and exact
ordinary decoding. This is not yet the supported prefix-fixing inverse. -/
theorem family_covers {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) (ht : ∀ d, p d ≠ ⊤)
    (hg : ∀ d : D.below BJ, D.grade d.1 ≤ j)
    {G : Finset ExtOrd} {C : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) :
    ∃ q ∈ family sem BJ j, ∃ ν : ExtOrd → ExtOrd,
      Witness (gTop j) ν ∧ (∀ d, ν (q d) = p d) ∧
      (∀ d, q d = ⊥ ↔ p d = ⊥) ∧
      (∀ d, q d ≤ sourceCeiling j (D.below BJ)) := by
  refine ⟨PairedSlotEncoding.normalize j p, normalize_mem_family sem BJ j hp ht hg,
    PairedSlotDecoder.decode j (values p) G C, PairedSlotDecoder.decode_witness hG hC,
    PairedSlotDecoder.decode_normalize hG hC ht, normalize_bot_iff j p,
    normalize_le_ceiling ht⟩

end Scheme
end
end VaughtConjecture.Knight.CanonicalPairedProfiles

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.CanonicalPairedInverse
section _Consolidated_007

/-! # Supported inverse with fixed unused grid endpoints

Occupied rays read the original observations. At every unhosted block through
the retained cut, an added constant step fixes that block's grid endpoint.
Hosted blocks retain their affine rays instead: a constant patch there would
destroy the invisible observations. This is separate from right-filled decoding.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalPairedInverse
open Transform Value ExtOrd PairedSlotEncoding
noncomputable section

def grid (j b : ℕ) : ExtOrd := ofOrd (Ordinal.omega0 * b + j)

def freeBlocks (j : ℕ) (S : Finset Ordinal.{0}) (B : ℕ) : Finset ℕ := by
  classical
  exact (Finset.range (B + 1)).filter
    (fun b => ¬ ∃ a ∈ S, Orbit j S a ∧ block j S a = b)

def patch (j : ℕ) (S : Finset Ordinal.{0}) (B : ℕ) (x : ExtOrd) : ExtOrd :=
  (freeBlocks j S B).sup (fun b => stepShifter b ⊥ (grid j b) x)

def inverse (j : ℕ) (S : Finset Ordinal.{0}) (B : ℕ) (x : ExtOrd) : ExtOrd :=
  max (PairedSlotDecoder.occupied j S x) (patch j S B x)

theorem grid_visible (j b : ℕ) : SelfVis j (grid j b) := by
  apply selfVis_ofOrd_iff.mpr
  simp only [finitePart_mul_add, le_refl]

theorem inverse_witness (j : ℕ) (S : Finset Ordinal.{0}) (B : ℕ) :
    Witness (gTop j) (inverse j S B) :=
  (PairedSlotDecoder.occupied_witness j S).max
    (Witness.finset_sup (MixedGradeInterpolation.zero_witness j) (freeBlocks j S B)
      (fun b _ => Witness.stepLimit j b bot_le (selfVis_bot j) (grid_visible j b)))

section Relative
variable {j B : ℕ} {S : Finset Ordinal.{0}}
  (hc : ∀ a ∈ S, min (encode j S a) (grid j B) = min (ofOrd a) (grid j B))
include hc

theorem encoded_low {a : Ordinal.{0}} (ha : a ∈ S) (hl : encode j S a < grid j B) :
    encode j S a = ofOrd a := eq_of_cap_eq_lt (hc a ha) hl

theorem original_reaches {a : Ordinal.{0}} (ha : a ∈ S) {b : ℕ}
    (hb : b ≤ B) (he : grid j b ≤ encode j S a) : grid j b ≤ ofOrd a := by
  have hcut : grid j b ≤ grid j B := ofOrd_le_ofOrd.mpr (by
    apply add_le_add
    · gcongr
    · exact le_rfl)
  exact (le_min he hcut).trans ((hc a ha) ▸ min_le_left (ofOrd a) (grid j B))

theorem patch_encode_le {a : Ordinal.{0}} (ha : a ∈ S) :
    patch j S B (encode j S a) ≤ ofOrd a := by
  classical
  apply Finset.sup_le
  intro b hb
  obtain ⟨hbB, hbfree⟩ := Finset.mem_filter.mp hb
  have hbB : b ≤ B := by simpa only [Finset.mem_range, Nat.lt_succ_iff] using hbB
  by_cases hba : b ≤ block j S a
  · apply (PairedSlotDecoder.step_zero_le _ _ _).trans
    apply original_reaches hc ha hbB
    rcases lt_or_eq_of_le hba with hlt | heq
    · exact ofOrd_le_ofOrd.mpr ((code_add_lt_mul (Nat.cast_lt.mpr hlt) j).le.trans
        le_self_add)
    · have ho : ¬ Orbit j S a := fun ho => hbfree ⟨a, ha, ho, heq.symm⟩
      simp only [encode, offset, ite_eq_right ho, grid, heq, le_refl]
  · rw [encode, stepShifter_of_lt (ofOrd_ne_bot _)
      (ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (not_le.mp hba)) _))]
    exact bot_le

theorem inverse_encode {a : Ordinal.{0}} (ha : a ∈ S) :
    inverse j S B (encode j S a) = ofOrd a := by
  rw [inverse, PairedSlotDecoder.occupied_encode ha, max_eq_left (patch_encode_le hc ha)]

theorem occupied_grid_le {b : ℕ} (hb : b < B) :
    PairedSlotDecoder.occupied j S (grid j b) ≤ grid j b := by
  classical
  apply Finset.sup_le
  intro a ha
  by_cases hab : block j S a ≤ b
  · have hes : encode j S a ≤ grid j b := ofOrd_le_ofOrd.mpr
      (add_le_add (by gcongr) (Nat.cast_le.mpr (offset_le j S a)))
    have hgrid : grid j b < grid j B := ofOrd_lt_ofOrd.mpr
      ((code_add_lt_mul (Nat.cast_lt.mpr hb) j).trans_le le_self_add)
    have hea : encode j S a = ofOrd a := encoded_low hc ha (hes.trans_lt hgrid)
    apply (PairedSlotDecoder.piece_le j S a _).trans
    rw [PairedSlotDecoder.ceiling_eq_replace ha, ← hea]
    exact (evr_mono hes le_rfl).trans_eq (grid_visible j b)
  · have hlt : grid j b < ofOrd (Ordinal.omega0 * block j S a) :=
      ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (not_le.mp hab)) j)
    unfold PairedSlotDecoder.piece
    split_ifs
    · rw [grid, FiniteOrbitEmbedding.ray_ofOrd, limitPart_mul_add,
        ite_eq_left (by simpa only [Nat.cast_zero, add_zero] using
          code_add_lt_mul (Nat.cast_lt.mpr (not_le.mp hab)) 0)]
      exact bot_le
    · change stepShifter (block j S a) ⊥ (ofOrd a)
        (ofOrd (Ordinal.omega0 * b + j)) ≤ grid j b
      rw [stepShifter_of_lt (ofOrd_ne_bot _) hlt]
      exact bot_le

omit hc in
theorem patch_grid_le (b : ℕ) : patch j S B (grid j b) ≤ grid j b := by
  classical
  apply Finset.sup_le
  intro n _
  by_cases hn : n ≤ b
  · apply (PairedSlotDecoder.step_zero_le _ _ _).trans
    exact ofOrd_le_ofOrd.mpr (add_le_add (by gcongr) le_rfl)
  · change stepShifter n ⊥ (grid j n) (ofOrd (Ordinal.omega0 * b + j)) ≤ grid j b
    rw [stepShifter_of_lt (ofOrd_ne_bot _)
      (ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (not_le.mp hn)) j))]
    exact bot_le

/-- Every retained grid point is reached. A hosted block is supplied by its
actual invisible anchor, not by a constant patch over that anchor. -/
theorem grid_reaches {b : ℕ} (hb : b ≤ B) : grid j b ≤ inverse j S B (grid j b) := by
  classical
  by_cases hh : ∃ a ∈ S, Orbit j S a ∧ block j S a = b
  · obtain ⟨a, ha, ho, hab⟩ := hh
    obtain ⟨v, hv, hvj, hva⟩ := ho.2
    have hov : Orbit j S v := orbit_of_invisible hv hvj
    have hkv : key j S v = key j S a := by
      simp only [key, ite_eq_left hov, ite_eq_left ho, hva]
    have hvb : block j S v = b := (block_eq_of_key_eq hv ha hkv).trans hab
    have he : encode j S v < grid j B := by
      simp only [encode, offset, ite_eq_left hov, hvb, grid]
      exact ofOrd_lt_ofOrd.mpr (lt_of_lt_of_le
        ((add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr hvj))
        (add_le_add (by gcongr) le_rfl))
    have hfix := encoded_low hc hv he
    have hread := inverse_encode hc hv
    have hw := inverse_witness j S B
    have hsrc : extVisibilityReplace (encode j S v) j j = grid j b := by
      simp only [encode, offset, ite_eq_left hov, hvb,
        extVisibilityReplace_ofOrd, visibilityReplace, finitePart_mul_add,
        ite_eq_left hvj, ordinalReplace, limitPart_mul_add, grid]
    have hcomm := hw.clause5 (encode j S v) j (by rw [gTop_of_le le_rfl]; exact le_top)
      j le_rfl
    rw [hsrc, hread, ← hfix, hsrc] at hcomm
    exact hcomm.ge
  · have hm : b ∈ freeBlocks j S B :=
      Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), hh⟩
    have hs : stepShifter b ⊥ (grid j b) (grid j b) = grid j b :=
      stepShifter_of_ge (ofOrd_le_ofOrd.mpr le_self_add)
    calc
      grid j b = stepShifter b ⊥ (grid j b) (grid j b) := hs.symm
      _ ≤ patch j S B (grid j b) := Finset.le_sup (f := fun n =>
        stepShifter n ⊥ (grid j n) (grid j b)) hm
      _ ≤ inverse j S B (grid j b) := le_max_right _ _

theorem inverse_grid {b : ℕ} (hb : b < B) : inverse j S B (grid j b) = grid j b :=
  le_antisymm (max_le (occupied_grid_le hc hb) (patch_grid_le b)) (grid_reaches hc hb.le)

end Relative

section Profile
variable {X : Type*} [Fintype X] {j B : ℕ} {a p : X → ExtOrd}

theorem encoded_cap
    (ha : a ∈ CanonicalPairedProfiles.inventory X j)
    (hag : ∀ d, min (a d) (grid j B) = min (p d) (grid j B)) :
    ∀ v ∈ values p, min (encode j (values p) v) (grid j B) =
      min (ofOrd v) (grid j B) := by
  intro v hv
  obtain ⟨d, hd⟩ := mem_values.mp hv
  have he := CanonicalPairedProfiles.normalize_cap X j ha hag d
  rw [normalize_ofOrd hd] at he
  exact he.trans (by simpa only [hd, grid] using hag d)

theorem inverse_normalize
    (ha : a ∈ CanonicalPairedProfiles.inventory X j) (hp : ∀ d, p d ≠ ⊤)
    (hag : ∀ d, min (a d) (grid j B) = min (p d) (grid j B)) (d : X) :
    inverse j (values p) B (PairedSlotEncoding.normalize j p d) = p d := by
  rcases ExtOrd.cases (p d) with hb | ht | ⟨v, hv⟩
  · simp only [PairedSlotEncoding.normalize, hb, (inverse_witness j (values p) B).bot]
  · exact (hp d ht).elim
  · rw [normalize_ofOrd hv, inverse_encode (encoded_cap ha hag) (mem_values.mpr ⟨d, hv⟩), hv]

/-- Only represented low anchors and their replacement orbits are fixed.
There is deliberately no identity assertion for unhosted invisible sources. -/
theorem inverse_supported
    (ha : a ∈ CanonicalPairedProfiles.inventory X j) (hp : ∀ d, p d ≠ ⊤)
    (hag : ∀ d, min (a d) (grid j B) = min (p d) (grid j B))
    (d : X) (hd : a d < grid j B) {k i : ℕ} (hk : k ≤ j) (hi : i ≤ k) :
    inverse j (values p) B (extVisibilityReplace (a d) k i) =
      extVisibilityReplace (a d) k i := by
  have he : a d = p d := eq_of_cap_eq_lt (hag d) hd
  have hn : PairedSlotEncoding.normalize j p d = a d := by
    rw [← normalize_prefix (by simp only [finitePart_mul_add, le_refl]) hag d hd, ha.1]
  have hr : inverse j (values p) B (a d) = a d := by
    calc
      inverse j (values p) B (a d) =
          inverse j (values p) B (PairedSlotEncoding.normalize j p d) := congrArg _ hn.symm
      _ = p d := inverse_normalize ha hp hag d
      _ = a d := he.symm
  rw [(inverse_witness j (values p) B).clause5 _ k
    (by rw [gTop_of_le hk]; exact le_top) i hi, hr]

/-- A constructed supported inverse, with no supplied scalar map or alignment.
The canonical source and the proper repaired field vector agree at the same
original grid cut. The whole field inventory determines the normalizer. -/
theorem exists_supported_inverse
    (ha : a ∈ CanonicalPairedProfiles.inventory X j) (hp : ∀ d, p d ≠ ⊤)
    (hag : ∀ d, min (a d) (grid j B) = min (p d) (grid j B)) :
    ∃ κ : ExtOrd → ExtOrd,
      Witness (gTop j) κ ∧
      (∀ d, κ (PairedSlotEncoding.normalize j p d) = p d) ∧
      (∀ b < B, κ (grid j b) = grid j b) ∧
      grid j B ≤ κ (grid j B) ∧
      (∀ d, a d < grid j B → ∀ k ≤ j, ∀ i ≤ k,
        κ (extVisibilityReplace (a d) k i) = extVisibilityReplace (a d) k i) := by
  refine ⟨inverse j (values p) B, inverse_witness j (values p) B,
    inverse_normalize ha hp hag, ?_, grid_reaches (encoded_cap ha hag) le_rfl, ?_⟩
  · exact fun b hb => inverse_grid (encoded_cap ha hag) hb
  · exact fun d hd k hk i hi => inverse_supported ha hp hag d hd hk hi

end Profile
end
end VaughtConjecture.Knight.CanonicalPairedInverse

end

end _Consolidated_007
