/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part07
public import VaughtConjecture.Knight.Part10
public import VaughtConjecture.Knight.Part15

/-!
# `VaughtConjecture.Knight.Part16`

Consolidated from 22 module(s) to reduce build overhead.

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

-- Source: VaughtConjecture.Knight.ReferenceOrbitRow
section _Consolidated_008

/-! # Completing finite reference orbits with the existing witness

An actual `ReferenceContext` supplies a coded old row whose cap dominates all finite requests.
The source for a new requested offset is the replacement of the old representative's source.
One normalized witness of the old row reads every such new source correctly. No inverse,
composition of faithful transformations, or independently chosen new source order is used.

Requests are indexed by their positions in the list, so repeated requests remain distinct
occurrences. Old row entries stay literal; their target values are capped at the controller,
not asserted to stay literal above that cap. The new sources have the requested finite parts,
are coded in existing source blocks, and lie strictly below the old diagonal source.

This is a source-row construction and faithful readback, not an enlarged cell scheme.
Candidate-side and mixed-scope localities, availability outside the row, bountifulness, and the
infinite-label branch are not supplied here. In particular it is not terminal comparison.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType Transform Value ExtOrd VaughtConjecture.AmalgamationPlan

universe w

namespace ReferenceContext

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M}
  {n : ℕ} {t : Fin n ↪ M} {reqs : List BlockRequest}
  (C : ReferenceContext R t reqs)

/-- A full-scope controller of the reference grade, dominating the reference cap. -/
structure FullController where
  cell : Cell C.p₀.scheme.scheme
  index : C.p₀.scheme.scheme.cell cell = (Finset.univ, C.N)
  dominates : C.p₀.label C.capBase ≤ C.p₀.label cell

/-- Completeness and actual availability choose the controller; no new row is postulated. -/
theorem exists_fullController : Nonempty C.FullController := by
  have hmem : ((Finset.univ : Finset (Fin C.m)), C.N) ∈
      Plan.gradedPlan C.p₀.scheme.scheme.plan := by
    refine Plan.mem_gradedPlan.mpr
      ⟨C.p₀.scheme.scheme.isPlan.domain_mem, ?_, ?_⟩
    · rw [← C.cap_grade]
      exact C.p₀.scheme.scheme.grade_pos C.capBase
    · rw [← C.cap_grade]
      exact (C.p₀.scheme.scheme.grade_le_card_scope C.capBase).trans
        (Finset.card_le_card (Finset.subset_univ _))
  obtain ⟨d, hd⟩ := C.p₀.scheme.complete _ hmem
  obtain ⟨c, hc, hle⟩ := C.p₀.respects.availability C.capBase d
    (by rw [show C.p₀.scheme.scheme.scope d = Finset.univ from congrArg Prod.fst hd]
        exact Finset.subset_univ _)
    (C.cap_grade.trans (congrArg Prod.snd hd).symm)
  exact ⟨⟨c, hc.trans hd, hle⟩⟩

/-- The grade bound on a reference cell is derived from its literal ordinal label. -/
theorem rep_grade_le {r : BlockRequest} (hr : r ∈ reqs)
    (hblock : limitPart r.block = r.block) :
    C.p₀.scheme.scheme.grade (C.repBase r.block) ≤ C.repOff r.block := by
  have h := (C.p₀.respects.orderly (C.repBase r.block)).symm
  rw [C.rep_label r hr] at h
  have hgrade := selfVis_ofOrd_iff.mp h
  have hfp := finitePart_limitPart_add_nat r.block (C.repOff r.block)
  rw [hblock] at hfp
  rwa [hfp] at hgrade

namespace FullController

variable {C} (F : C.FullController)

/-- The actual old lower domain, with occurrences retained. -/
abbrev Old := C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell F.cell)

/-- The old owner as an occurrence in its own lower domain. -/
def owner : F.Old := ⟨F.cell, GradedLe.refl _⟩

theorem grade_eq : C.p₀.scheme.scheme.grade F.cell = C.N :=
  congrArg Prod.snd F.index

theorem grade_le (d : F.Old) : C.p₀.scheme.scheme.grade d.1 ≤ C.N :=
  d.2.2.trans_eq F.grade_eq

/-- One exact bounded shifter for the actual reference row. -/
theorem exists_exact_witness :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop C.N) τ ∧
      (∀ x, τ x ≤ C.p₀.label F.cell) ∧
      (∀ d : F.Old, τ (C.p₀.scheme.rows.E F.cell d) =
        min (C.p₀.label d.1) (C.p₀.label F.cell)) := by
  have h := exists_bounded_exact_capped_witness
    (c := F.owner) (p := fun d : F.Old => C.p₀.label d.1)
    (fun d => d.2.2) (C.p₀.respects.orderly F.cell).symm
    (C.p₀.respects.locality F.cell)
  change ∃ τ, Witness (gTop (C.p₀.scheme.scheme.grade F.cell)) τ ∧ _ at h
  rwa [F.grade_eq] at h

variable (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)

/-- Position-indexed references: equal values do not identify occurrences. -/
def reference (i : Fin reqs.length) : F.Old :=
  ⟨C.repBase reqs[i.val].block, by
    rw [F.index]
    exact ⟨Finset.subset_univ _,
      (C.rep_grade_le (List.getElem_mem i.isLt) (hblocks _ (List.getElem_mem i.isLt))).trans
        (C.rep_off_lt _ (List.getElem_mem i.isLt)).le⟩⟩

/-- Fixed source columns, determined by the old row, the references, and requested offsets. -/
noncomputable def orbitSource (i : Fin reqs.length) : ExtOrd :=
  extVisibilityReplace (C.p₀.scheme.rows.E F.cell (F.reference hblocks i)) C.N reqs[i.val].offset

/-- The extended row leaves every old source literally unchanged. -/
noncomputable def source : F.Old ⊕ Fin reqs.length → ExtOrd :=
  Sum.elim (C.p₀.scheme.rows.E F.cell) (F.orbitSource hblocks)

/-- Old targets are capped; finite new requests are literal. -/
noncomputable def target : F.Old ⊕ Fin reqs.length → ExtOrd :=
  Sum.elim (fun d => min (C.p₀.label d.1) (C.p₀.label F.cell))
    (fun i => ofOrd reqs[i.val].value)

theorem source_old (d : F.Old) :
    F.source hblocks (Sum.inl d) = C.p₀.scheme.rows.E F.cell d := rfl

theorem target_new (i : Fin reqs.length) :
    F.target (Sum.inr i) = ofOrd reqs[i.val].value := rfl

/-- The same old shifter, not a composition, evaluates every new orbit column. -/
theorem orbit_readback {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop C.N) τ)
    (hread : ∀ d : F.Old, τ (C.p₀.scheme.rows.E F.cell d) =
      min (C.p₀.label d.1) (C.p₀.label F.cell)) (i : Fin reqs.length) :
    τ (F.orbitSource hblocks i) = ofOrd reqs[i.val].value := by
  have hr := List.getElem_mem i.isLt
  rw [orbitSource, hτ.clause5 _ C.N (by rw [gTop_of_le le_rfl]; exact le_top)
    _ (C.offset_lt _ hr).le, hread]
  change extVisibilityReplace
    (min (C.p₀.label (C.repBase reqs[i.val].block)) (C.p₀.label F.cell)) C.N reqs[i.val].offset = _
  rw [min_eq_left ((C.rep_le_cap _ hr).trans F.dominates), C.rep_label _ hr]
  exact extVisibilityReplace_rep (hblocks _ hr) (C.rep_off_lt _ hr)

/-- Simultaneous faithful readback on the old lower domain and all new occurrences. -/
theorem transformsTo (newGrade : Fin reqs.length → ℕ)
    (hgrade : ∀ i, newGrade i ≤ C.N) :
    TransformsTo (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade)
      (F.source hblocks) F.target := by
  obtain ⟨τ, hτ, _, hread⟩ := F.exists_exact_witness
  apply hτ.transformsTo
  intro d
  cases d with
  | inl d =>
    change min (C.p₀.label d.1) (C.p₀.label F.cell) =
      min (τ (C.p₀.scheme.rows.E F.cell d)) (gTop C.N (C.p₀.scheme.scheme.grade d.1))
    rw [gTop_of_le (F.grade_le d), min_top_right, hread]
  | inr i =>
    change ofOrd reqs[i.val].value = min (τ (F.orbitSource hblocks i)) (gTop C.N (newGrade i))
    rw [gTop_of_le (hgrade i), min_top_right, F.orbit_readback hblocks hτ hread]

/-- Strict domination of the requested outputs forces strict domination of their sources
by the unchanged diagonal. This is a row inequality, not scheme-wide availability. -/
theorem orbitSource_lt_diagonal (i : Fin reqs.length) :
    F.orbitSource hblocks i < C.p₀.scheme.rows.E F.cell F.owner := by
  obtain ⟨τ, hτ, _, hread⟩ := F.exists_exact_witness
  apply lt_of_not_ge
  intro hle
  have h := hτ.mono hle
  rw [F.orbit_readback hblocks hτ hread, hread] at h
  change min (C.p₀.label F.cell) (C.p₀.label F.cell) ≤ ofOrd reqs[i.val].value at h
  rw [min_self] at h
  exact (not_le_of_gt ((C.cap_dom _ (List.getElem_mem i.isLt)).trans_le F.dominates)) h

/-- The finite part of a reference source is forced by its invisible output. -/
theorem reference_source_code (i : Fin reqs.length) :
    ∃ b : ℕ, C.p₀.scheme.rows.E F.cell (F.reference hblocks i) =
      ofOrd (Ordinal.omega0 * b + C.repOff reqs[i.val].block) := by
  obtain ⟨τ, hτ, _, hread⟩ := F.exists_exact_witness
  have hr := List.getElem_mem i.isLt
  have hrep : τ (C.p₀.scheme.rows.E F.cell (F.reference hblocks i)) =
      ofOrd (reqs[i.val].block + C.repOff reqs[i.val].block) := by
    rw [hread]
    change min (C.p₀.label (C.repBase reqs[i.val].block)) (C.p₀.label F.cell) = _
    rw [min_eq_left ((C.rep_le_cap _ hr).trans F.dominates), C.rep_label _ hr]
  rcases C.p₀.scheme.rows_coded F.cell (F.reference hblocks i) with hb | ⟨b, j, _, hs⟩
  · rw [hb, hτ.bot] at hrep
    exact False.elim ((ofOrd_ne_bot _ ) hrep.symm)
  · have hout := finitePart_limitPart_add_nat reqs[i.val].block (C.repOff reqs[i.val].block)
    rw [hblocks _ hr] at hout
    have hfp := finitePart_eq_of_nonvisible_image
      (fun x k hk => hτ.clause5 x C.N (by rw [gTop_of_le le_rfl]; exact le_top) k hk)
      (hs ▸ hrep) (by simpa only [hout] using C.rep_off_lt _ hr)
    rw [finitePart_mul_add, hout] at hfp
    exact ⟨b, by simpa only [hfp] using hs⟩

/-- New finite columns use existing blocks and exactly the requested finite parts. -/
theorem orbitSource_code (i : Fin reqs.length) :
    ∃ b : ℕ, F.orbitSource hblocks i = ofOrd (Ordinal.omega0 * b + reqs[i.val].offset) := by
  obtain ⟨b, hb⟩ := F.reference_source_code hblocks i
  refine ⟨b, ?_⟩
  rw [orbitSource, hb, extVisibilityReplace_of_finitePart_lt
    (by simpa only [finitePart_mul_add] using C.rep_off_lt _ (List.getElem_mem i.isLt))]
  rw [limitPart_mul_add]

/-- The completed row retains the original owner's coding convention. -/
theorem source_coded (d : F.Old ⊕ Fin reqs.length) : IsCodedLabel C.N (F.source hblocks d) := by
  cases d with
  | inl d => simpa only [source, Sum.elim_inl, F.grade_eq] using C.p₀.scheme.rows_coded F.cell d
  | inr i =>
    obtain ⟨b, hb⟩ := F.orbitSource_code hblocks i
    exact Or.inr ⟨b, reqs[i.val].offset, (C.offset_lt _ (List.getElem_mem i.isLt)).le.trans
      (Nat.le_succ _), hb⟩

/-- Source orderliness is checked at each requested cell's own grade, not the controller grade. -/
theorem source_orderly (newGrade : Fin reqs.length → ℕ)
    (hgrade : ∀ i, newGrade i ≤ reqs[i.val].offset) :
    IsOrderly (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade)
      (F.source hblocks) := by
  intro d
  cases d with
  | inl d => exact C.p₀.scheme.rows.orderly F.cell d
  | inr i =>
    obtain ⟨b, hb⟩ := F.orbitSource_code hblocks i
    change F.orbitSource hblocks i = extVisibilityReplace (F.orbitSource hblocks i)
      (newGrade i) (newGrade i)
    rw [hb]
    exact (selfVis_ofOrd_iff.mpr (by simpa only [finitePart_mul_add] using hgrade i)).symm

/-- Re-evaluate the fixed orbit columns from an arbitrary old capped reading. -/
noncomputable def retunedTarget (p : F.Old → ExtOrd) : F.Old ⊕ Fin reqs.length → ExtOrd :=
  Sum.elim (fun d => min (p d) (p F.owner))
    (fun i => extVisibilityReplace (min (p (F.reference hblocks i)) (p F.owner))
      C.N reqs[i.val].offset)

theorem retunedTarget_owner (p : F.Old → ExtOrd) :
    F.retunedTarget hblocks p (Sum.inl F.owner) = p F.owner := min_self _

/-- Replacement does not exceed a controller-visible cap. -/
theorem retunedTarget_le (p : F.Old → ExtOrd) (hvis : SelfVis C.N (p F.owner))
    (d : F.Old ⊕ Fin reqs.length) : F.retunedTarget hblocks p d ≤ p F.owner := by
  cases d with
  | inl d => exact min_le_right _ _
  | inr i =>
    exact extVisibilityReplace_le_of_le_selfVis
      (C.offset_lt _ (List.getElem_mem i.isLt)).le hvis (min_le_right _ _)

/-- Every faithful old capped reading extends by this formula, including bottom and top.
This is relative retuning of one row, not a theorem about all controllers in a scheme. -/
theorem retunedTarget_transformsTo (newGrade : Fin reqs.length → ℕ)
    (hgrade : ∀ i, newGrade i ≤ C.N) (p : F.Old → ExtOrd)
    (hvis : SelfVis C.N (p F.owner))
    (hloc : TransformsTo (fun d : F.Old => C.p₀.scheme.scheme.grade d.1)
      (C.p₀.scheme.rows.E F.cell) (fun d => min (p d) (p F.owner))) :
    TransformsTo (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade)
      (F.source hblocks) (F.retunedTarget hblocks p) := by
  obtain ⟨τ, hτ, _, hread⟩ := exists_bounded_exact_capped_witness
    (c := F.owner) (fun d => d.2.2) (by
      change SelfVis (C.p₀.scheme.scheme.grade F.cell) (p F.owner)
      exact F.grade_eq.symm ▸ hvis) hloc
  change Witness (gTop (C.p₀.scheme.scheme.grade F.cell)) τ at hτ
  rw [F.grade_eq] at hτ
  apply hτ.transformsTo
  intro d
  cases d with
  | inl d =>
    change min (p d) (p F.owner) =
      min (τ (C.p₀.scheme.rows.E F.cell d)) (gTop C.N (C.p₀.scheme.scheme.grade d.1))
    rw [gTop_of_le (F.grade_le d), min_top_right, hread]
  | inr i =>
    change extVisibilityReplace (min (p (F.reference hblocks i)) (p F.owner))
      C.N reqs[i.val].offset = min
        (τ (extVisibilityReplace (C.p₀.scheme.rows.E F.cell (F.reference hblocks i))
          C.N reqs[i.val].offset)) (gTop C.N (newGrade i))
    rw [gTop_of_le (hgrade i), min_top_right,
      hτ.clause5 _ C.N (by rw [gTop_of_le le_rfl]; exact le_top)
        _ (C.offset_lt _ (List.getElem_mem i.isLt)).le, hread]

/-- The re-evaluation formula preserves every capped output at an `N`-visible cap,
provided all old capped values (the controller's included) are preserved. -/
theorem retunedTarget_agrees {p q : F.Old → ExtOrd} {γ : ExtOrd}
    (hγ : SelfVis C.N γ) (hpq : ∀ d, min (p d) γ = min (q d) γ)
    (d : F.Old ⊕ Fin reqs.length) :
    min (F.retunedTarget hblocks p d) γ = min (F.retunedTarget hblocks q d) γ := by
  have hcap (e : F.Old) : min (min (p e) (p F.owner)) γ =
      min (min (q e) (q F.owner)) γ := by
    calc
      min (min (p e) (p F.owner)) γ = min (min (p e) γ) (min (p F.owner) γ) := by
        rw [min_min_min_comm, min_self]
      _ = min (min (q e) γ) (min (q F.owner) γ) := by rw [hpq, hpq]
      _ = min (min (q e) (q F.owner)) γ := by rw [min_min_min_comm, min_self]
  cases d with
  | inl d => exact hcap d
  | inr i =>
    have hm : Monotone (fun x => extVisibilityReplace x C.N reqs[i.val].offset) :=
      fun _ _ h => evr_mono h (C.offset_lt _ (List.getElem_mem i.isLt)).le
    have hclip (x : ExtOrd) : min (extVisibilityReplace x C.N reqs[i.val].offset) γ =
        extVisibilityReplace (min x γ) C.N reqs[i.val].offset := by
      rw [hm.map_min, evr_eq_self_of_selfVis hγ]
    change min (extVisibilityReplace _ _ _) γ = min (extVisibilityReplace _ _ _) γ
    rw [hclip, hclip, hcap]

/-- On the model-produced reference labels, the retuning formula is the intended target. -/
theorem retunedTarget_original :
    F.retunedTarget hblocks (fun d => C.p₀.label d.1) = F.target := by
  funext d
  cases d with
  | inl d => rfl
  | inr i =>
    have hr := List.getElem_mem i.isLt
    change extVisibilityReplace
      (min (C.p₀.label (C.repBase reqs[i.val].block)) (C.p₀.label F.cell))
      C.N reqs[i.val].offset = ofOrd reqs[i.val].value
    rw [min_eq_left ((C.rep_le_cap _ hr).trans F.dominates), C.rep_label _ hr]
    exact extVisibilityReplace_rep (hblocks _ hr) (C.rep_off_lt _ hr)

/-- The old part of the constructed source row respects the old semantics, including
availability: it is literally a row of the consistent reference scheme. -/
theorem source_old_respects :
    RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell F.cell)
      (fun d => F.source hblocks (Sum.inl d)) := C.p₀.scheme.consistent F.cell

/-- Capping the actual old labelling preserves its old incidences and availability. -/
theorem target_old_respects :
    RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell F.cell)
      (fun d => F.target (Sum.inl d)) := by
  have hold : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell F.cell)
      (fun d => C.p₀.label d.1) := by
    refine ⟨fun d => C.p₀.respects.orderly d.1, fun d => C.p₀.respects.locality d.1, ?_⟩
    intro d e hs hg
    obtain ⟨a, ha, hle⟩ := C.p₀.respects.availability d.1 e.1 hs hg
    exact ⟨⟨a, by rw [ha]; exact e.2⟩, ha, hle⟩
  exact hold.cap (C.p₀.respects.orderly F.cell).symm

include hblocks in
/-- The intended target is orderly at the actual individual grades when each requested
offset permits that grade. No grade-`N` visibility of a lower-grade request is assumed. -/
theorem target_orderly (newGrade : Fin reqs.length → ℕ)
    (hgrade : ∀ i, newGrade i ≤ reqs[i.val].offset) :
    IsOrderly (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade) F.target := by
  intro d
  cases d with
  | inl d => exact F.target_old_respects.orderly d
  | inr i =>
    change ofOrd reqs[i.val].value =
      extVisibilityReplace (ofOrd reqs[i.val].value) (newGrade i) (newGrade i)
    apply (selfVis_ofOrd_iff.mpr ?_).symm
    have hfp := finitePart_limitPart_add_nat reqs[i.val].block reqs[i.val].offset
    rw [hblocks _ (List.getElem_mem i.isLt)] at hfp
    exact (hgrade i).trans_eq hfp.symm

/-- Every later faithful capped response to the fixed row obeys the orbit equation.
The response and its shifter may change; the source row does not. -/
theorem capped_orbit (newGrade : Fin reqs.length → ℕ)
    (hgrade : ∀ i, newGrade i ≤ C.N) (q : F.Old ⊕ Fin reqs.length → ExtOrd)
    (hvis : SelfVis C.N (q (Sum.inl F.owner)))
    (hloc : TransformsTo
      (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade)
      (F.source hblocks) (fun d => min (q d) (q (Sum.inl F.owner))))
    (i : Fin reqs.length) :
    min (q (Sum.inr i)) (q (Sum.inl F.owner)) =
      extVisibilityReplace (min (q (Sum.inl (F.reference hblocks i)))
        (q (Sum.inl F.owner))) C.N reqs[i.val].offset := by
  let gr := Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade
  have hc : gr (Sum.inl F.owner) = C.N := F.grade_eq
  have hmax : ∀ d, gr d ≤ gr (Sum.inl F.owner) := by
    intro d
    rw [hc]
    cases d with
    | inl d => exact F.grade_le d
    | inr j => exact hgrade j
  obtain ⟨τ, hτ, _, hread⟩ := exists_bounded_exact_capped_witness
    hmax (by rwa [hc]) hloc
  rw [hc] at hτ
  have hnew := hread (Sum.inr i)
  have href := hread (Sum.inl (F.reference hblocks i))
  change τ (extVisibilityReplace (C.p₀.scheme.rows.E F.cell (F.reference hblocks i))
    C.N reqs[i.val].offset) = _ at hnew
  rw [hτ.clause5 _ C.N (by rw [gTop_of_le le_rfl]; exact le_top)
    _ (C.offset_lt _ (List.getElem_mem i.isLt)).le] at hnew
  change τ (C.p₀.scheme.rows.E F.cell (F.reference hblocks i)) = _ at href
  rw [href] at hnew
  exact hnew.symm

/-- Literal reference readback and domination of the old cap force every finite request.
This is a universal response statement, not just verification of the intended target. -/
theorem forced_readback (newGrade : Fin reqs.length → ℕ)
    (hgrade : ∀ i, newGrade i ≤ C.N) (q : F.Old ⊕ Fin reqs.length → ExtOrd)
    (hvis : SelfVis C.N (q (Sum.inl F.owner)))
    (hloc : TransformsTo
      (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade)
      (F.source hblocks) (fun d => min (q d) (q (Sum.inl F.owner))))
    (hcap : C.p₀.label C.capBase ≤ q (Sum.inl F.owner))
    (href : ∀ i, q (Sum.inl (F.reference hblocks i)) =
      C.p₀.label (C.repBase reqs[i.val].block)) (i : Fin reqs.length) :
    q (Sum.inr i) = ofOrd reqs[i.val].value := by
  have hr := List.getElem_mem i.isLt
  have heq := F.capped_orbit hblocks newGrade hgrade q hvis hloc i
  rw [href, min_eq_left ((C.rep_le_cap _ hr).trans hcap), C.rep_label _ hr,
    extVisibilityReplace_rep (hblocks _ hr) (C.rep_off_lt _ hr)] at heq
  have hlt := (C.cap_dom _ hr).trans_le hcap
  rcases le_total (q (Sum.inr i)) (q (Sum.inl F.owner)) with h | h
  · rwa [min_eq_left h] at heq
  · rw [min_eq_right h] at heq
    exact False.elim ((lt_irrefl _) (heq ▸ hlt))

/-- A wrong finite response is impossible for this fixed completed row under the actual
reference and cap conditions. No bounded search or chosen witness template is involved. -/
theorem wrong_response_not_faithful (newGrade : Fin reqs.length → ℕ)
    (hgrade : ∀ i, newGrade i ≤ C.N) (q : F.Old ⊕ Fin reqs.length → ExtOrd)
    (hvis : SelfVis C.N (q (Sum.inl F.owner)))
    (hcap : C.p₀.label C.capBase ≤ q (Sum.inl F.owner))
    (href : ∀ i, q (Sum.inl (F.reference hblocks i)) =
      C.p₀.label (C.repBase reqs[i.val].block))
    (i : Fin reqs.length) (hwrong : q (Sum.inr i) ≠ ofOrd reqs[i.val].value) :
    ¬ TransformsTo
      (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade)
      (F.source hblocks) (fun d => min (q d) (q (Sum.inl F.owner))) := by
  intro hloc
  exact hwrong (F.forced_readback hblocks newGrade hgrade q hvis hloc hcap href i)

/-- Add an actual fresh owner occurrence after fixing the entire source inventory.
The same source-only cutoff works for every faithful old capped reading and every larger
visible new-owner value. Its diagonal dominates every old and requested source. Scope and
the other owners' rows are deliberately not asserted. -/
theorem exists_fixed_owned_row (newGrade : Fin reqs.length → ℕ)
    (hgrade : ∀ i, newGrade i ≤ reqs[i.val].offset) :
    ∃ b : ℕ, 0 < b ∧
      (∀ d, F.source hblocks d < FreeDiagonal.source C.N b) ∧
      (∀ d, IsCodedLabel C.N (FreeDiagonal.append (F.source hblocks)
        (FreeDiagonal.source C.N b) d)) ∧
      (∀ d, SelfVis
        (FreeDiagonal.append
          (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade) C.N d)
        (FreeDiagonal.append (F.source hblocks) (FreeDiagonal.source C.N b) d)) ∧
      ∀ (p : F.Old → ExtOrd), SelfVis C.N (p F.owner) →
        TransformsTo (fun d : F.Old => C.p₀.scheme.scheme.grade d.1)
          (C.p₀.scheme.rows.E F.cell) (fun d => min (p d) (p F.owner)) →
        ∀ U, SelfVis C.N U → p F.owner ≤ U →
          TransformsTo
            (FreeDiagonal.append
              (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade) C.N)
            (FreeDiagonal.append (F.source hblocks) (FreeDiagonal.source C.N b))
            (FreeDiagonal.append (F.retunedTarget hblocks p) U) := by
  let gr := Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade
  have hc : gr (Sum.inl F.owner) = C.N := F.grade_eq
  have hn (i : Fin reqs.length) : newGrade i ≤ C.N :=
    (hgrade i).trans (C.offset_lt _ (List.getElem_mem i.isLt)).le
  have hmax : ∀ d, gr d ≤ gr (Sum.inl F.owner) := by
    intro d
    rw [hc]
    cases d with
    | inl d => exact F.grade_le d
    | inr i => exact hn i
  obtain ⟨b, hb, hcut, hcode, ho, hserve⟩ := FreeDiagonal.exists_fixed_extension
    gr (F.source hblocks) (Sum.inl F.owner) hmax
    (fun d => hc.symm ▸ F.source_coded hblocks d)
    (fun d => (F.source_orderly hblocks newGrade hgrade d).symm)
  rw [hc] at hcode ho hserve
  refine ⟨b, hb, fun d => (hcut d).trans_le (FreeDiagonal.limit_le_source _ _),
    hcode, ho, ?_⟩
  intro p hp hloc U hU hle
  have hq := F.retunedTarget_transformsTo hblocks newGrade hn p hp hloc
  have heq : (fun d => min (F.retunedTarget hblocks p d)
      (F.retunedTarget hblocks p (Sum.inl F.owner))) = F.retunedTarget hblocks p := by
    funext d
    rw [F.retunedTarget_owner, min_eq_left (F.retunedTarget_le hblocks p hp d)]
  have hq' : TransformsTo gr (F.source hblocks)
      (fun d => min (F.retunedTarget hblocks p d)
        (F.retunedTarget hblocks p (Sum.inl F.owner))) := heq.symm ▸ hq
  have result := hserve (F.retunedTarget hblocks p)
    (by rwa [F.retunedTarget_owner]) hq' U hU (by rwa [F.retunedTarget_owner])
  rwa [heq] at result

/-- Readback at the genuinely fresh owner, whose label need not equal the old controller's.
The only cap requirement is domination of the reference cap, as supplied by availability
in a future installation. This theorem does not assume that availability itself. -/
theorem owned_forced_readback (b : ℕ) (newGrade : Fin reqs.length → ℕ)
    (hgrade : ∀ i, newGrade i ≤ C.N)
    (q : Option (F.Old ⊕ Fin reqs.length) → ExtOrd)
    (hvis : SelfVis C.N (q none))
    (hloc : TransformsTo
      (FreeDiagonal.append
        (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade) C.N)
      (FreeDiagonal.append (F.source hblocks) (FreeDiagonal.source C.N b))
      (fun d => min (q d) (q none)))
    (hcap : C.p₀.label C.capBase ≤ q none)
    (href : ∀ i, q (some (Sum.inl (F.reference hblocks i))) =
      C.p₀.label (C.repBase reqs[i.val].block)) (i : Fin reqs.length) :
    q (some (Sum.inr i)) = ofOrd reqs[i.val].value := by
  let gr := FreeDiagonal.append
    (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade) C.N
  have hmax : ∀ d, gr d ≤ gr none := by
    rintro (_ | d)
    · exact le_rfl
    · cases d with
      | inl d => exact F.grade_le d
      | inr j => exact hgrade j
  obtain ⟨τ, hτ, _, hread⟩ := exists_bounded_exact_capped_witness hmax hvis hloc
  have hr := List.getElem_mem i.isLt
  have hrep := hread (some (Sum.inl (F.reference hblocks i)))
  change τ (C.p₀.scheme.rows.E F.cell (F.reference hblocks i)) = _ at hrep
  rw [href, min_eq_left ((C.rep_le_cap _ hr).trans hcap), C.rep_label _ hr] at hrep
  have hnew := hread (some (Sum.inr i))
  change Witness (gTop C.N) τ at hτ
  change τ (extVisibilityReplace (C.p₀.scheme.rows.E F.cell (F.reference hblocks i))
    C.N reqs[i.val].offset) = _ at hnew
  rw [hτ.clause5 _ C.N (by rw [gTop_of_le le_rfl]; exact le_top)
    _ (C.offset_lt _ hr).le, hrep,
    extVisibilityReplace_rep (hblocks _ hr) (C.rep_off_lt _ hr)] at hnew
  have hlt := (C.cap_dom _ hr).trans_le hcap
  rcases le_total (q (some (Sum.inr i))) (q none) with h | h
  · rw [min_eq_left h] at hnew
    exact hnew.symm
  · rw [min_eq_right h] at hnew
    exact False.elim ((lt_irrefl _) (hnew.symm ▸ hlt))

end FullController
end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.DonorRowInstall
section _Consolidated_009

/-! # Installing the donor row on the actual request inventory

The reviewer's assignment (2026-09-15): reuse the actual full-controller reference-orbit
construction (`Knight/ReferenceOrbitRow.lean`, ported with attribution) and install its unary
fresh reading on the actual request inventory at the unchanged threshold `N`; prove the exact
old-source, fresh-source, lower-domain and availability equations; identify the selected
section's controller-cap compatibility explicitly; then test bottom-cap sections and
positive-cap lifting; stop at the first concrete failed obligation.

**The donor.**  `C.FullController` (`exists_fullController`) is an actual old cell `F.cell`
of the context at `(univ, N)` dominating the cap, chosen by completeness and availability.
Its lower domain `F.Old` — the old cells of grade `≤ N` — is **literally the old part of the
inventory controller's lower set** (`oldPart`, `oldPart_surjective`: the lower-domain
equation).  The new controller is the remaining-index cell at `(univ, N)` of the inventory
(`controllerIndex`, threshold unchanged).

**The installed row** (`installedRow`): at an old cell the donor's own source, literally
(`installedRow_old`, the old-source equation); at a fresh request cell the donor's orbit source
for the request it answers — the visibility replacement of the donor's reading of the actual
representative (`installedRow_fresh`, the fresh-source equation); at a remaining-index cell of
the lower set, a reading `mixedRead` that this module does **not** construct.

**The selected section** (`selectedSection`): the context's labels capped at the donor's
value on old cells, the requested values at fresh cells, the donor's value at the new
controller.  Its **controller-cap compatibility** is explicit: the donor's value is
self-visible at `N` (`donor_selfVis`), every requested value lies strictly below it
(`request_lt_donor`: cap dominance and the donor's domination of the cap), and the faithful
witness carrying the installed row to the section capped at the donor is **the donor's own
exact witness** — one shifter with the step suppressor `gTop N` and unguarded clause 5
(`installed_transformsTo`, from `FullController.transformsTo`; no composition).  Availability
of the section **among the old cells** is the context's own (`section_old_respects`, from
`target_old_respects`).

**The first concrete obligation, where this stops.**  The lower set of the new controller
also contains the remaining-index cells of grade `≤ N` — the mixed indices `(B ∪ {last}, j)`.
The installed row needs readings there (`mixedRead`), the section needs values there, and
availability of a fresh cell toward every mixed index of its grade must be met by those
values; and each mixed cell needs its own row with restrictions coherent with the installed
row.  None of this is supplied by the donor row (its carrier is `F.Old ⊕ requests`), and the
readings cannot be mute (a mute reading forces the mixed cell to `⊥` under the controller,
contradicting availability from a nonbottom old or fresh cell of its grade).  This is the
reviewer's qualification 3, met here as the stop: **the mixed-cell readings and rows coherent
with the donor row**.  The bottom-cap section tests and the positive-cap lifting test are not
reached.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd
open CellScheme.restrictFace (pushGraded)

namespace ReferenceContext

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} {C : ReferenceContext R t reqs} (F : C.FullController)
  (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)
  {Y : CellScheme (ι := Fin (n + 1)) Finset.univ}
  {Rp : Finset (Finset (Fin (C.m + 1)))} {hR : Plan.IsPlan Finset.univ Rp}
  {hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
    C.p₀.scheme.scheme.plan.image (Finset.image Fin.castSuccEmb)}
  {hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj C.proj)) =
    Y.plan.image (Finset.image (onePointProj C.proj))}
  (hn : ∀ i : Cell C.p₀.scheme.scheme, ¬ C.p₀.scheme.scheme.scope i ⊆ Finset.univ.image C.proj)

local notation "Inv" => requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB

/-- The new controller: the remaining-index cell at `(univ, N)`. -/
noncomputable def newController : OutsideIndex C.proj Rp :=
  controllerIndex (hR := hR) C.capBase hn

theorem newController_grade : (newController (hR := hR) hn).1.2 = C.N := C.cap_grade

/-! ## The lower-domain equation -/

/-- An old cell of the donor's lower domain, as a cell of the new controller's lower set. -/
def oldPart (d : F.Old) : (Inv).below ((Inv).cell (outsideCell (newController (hR := hR) hn))) :=
  ⟨Fin.castAdd _ d.1, by
    rw [cell_outsideCell]
    refine ⟨Finset.subset_univ _, ?_⟩
    change (Inv).grade (Fin.castAdd _ d.1) ≤ C.p₀.scheme.scheme.grade C.capBase
    rw [grade_castAdd, C.cap_grade]
    exact F.grade_le d⟩

theorem oldPart_val (d : F.Old) :
    (oldPart (hR := hR) (hRA := hRA) (hRB := hRB) F hn d).1 = Fin.castAdd _ d.1 := rfl

/-- **The lower-domain equation**: every old cell of the new controller's lower set is an old
cell of the donor's lower domain. -/
theorem oldPart_surjective
    (x : (Inv).below ((Inv).cell (outsideCell (newController (hR := hR) hn))))
    (i : Cell C.p₀.scheme.scheme) (hx : x.1 = Fin.castAdd _ i) :
    ∃ d : F.Old, oldPart (hR := hR) (hRA := hRA) (hRB := hRB) F hn d = x := by
  have hg : C.p₀.scheme.scheme.grade i ≤ C.N := by
    have h := x.2.2
    rw [hx, cell_outsideCell] at h
    change (Inv).grade (Fin.castAdd _ i) ≤ C.p₀.scheme.scheme.grade C.capBase at h
    rwa [grade_castAdd, C.cap_grade] at h
  refine ⟨⟨i, ?_⟩, Subtype.ext hx.symm⟩
  rw [F.index]
  exact ⟨Finset.subset_univ _, hg⟩

/-- A fresh request cell of grade `≤ N`, as a cell of the new controller's lower set. -/
noncomputable def freshPart (c : FreshReq Y) (hc : Y.grade c.1 ≤ C.N) :
    (Inv).below ((Inv).cell (outsideCell (newController (hR := hR) hn))) :=
  ⟨freshCell c, by
    rw [cell_outsideCell]
    refine ⟨Finset.subset_univ _, ?_⟩
    change (Inv).grade (freshCell c) ≤ C.p₀.scheme.scheme.grade C.capBase
    rw [grade_freshCell, C.cap_grade]
    exact hc⟩

/-! ## The installed row -/

open Classical in
/-- **The donor row installed on the new controller's lower set**: the donor's source at old
cells, its orbit source at fresh cells (for the request each answers), and a reading
`mixedRead` at the remaining-index cells — the latter not constructed here. -/
noncomputable def installedRow (readFresh : FreshReq Y → Fin reqs.length)
    (mixedRead : OutsideIndex C.proj Rp → ExtOrd)
    (x : (Inv).below ((Inv).cell (outsideCell (newController (hR := hR) hn)))) : ExtOrd :=
  Fin.addCases (motive := fun _ => ExtOrd)
    (fun i => if h : C.p₀.scheme.scheme.grade i ≤ C.N then
      F.source hblocks (Sum.inl ⟨i, by
        rw [F.index]; exact ⟨Finset.subset_univ _, h⟩⟩) else ⊥)
    (fun j => match (Fintype.equivFin (FreshReq Y ⊕ OutsideIndex C.proj Rp)).symm j with
      | Sum.inl c => F.orbitSource hblocks (readFresh c)
      | Sum.inr b => mixedRead b) x.1

/-- **The old-source equation**: the installed row reads every old cell as the donor does. -/
theorem installedRow_old (readFresh : FreshReq Y → Fin reqs.length)
    (mixedRead : OutsideIndex C.proj Rp → ExtOrd) (d : F.Old) :
    installedRow (hR := hR) (hRA := hRA) (hRB := hRB) F hblocks hn readFresh mixedRead
      (oldPart (hR := hR) (hRA := hRA) (hRB := hRB) F hn d) =
      C.p₀.scheme.rows.E F.cell d := by
  unfold installedRow
  rw [oldPart_val, Fin.addCases_left, dite_eq_left (F.grade_le d)]
  rfl

/-- **The fresh-source equation**: the installed row reads a fresh cell as the donor's orbit
source for the request it answers — the visibility replacement, at `N` and the requested
offset, of the donor's reading of the actual representative. -/
theorem installedRow_fresh (readFresh : FreshReq Y → Fin reqs.length)
    (mixedRead : OutsideIndex C.proj Rp → ExtOrd) (c : FreshReq Y) (hc : Y.grade c.1 ≤ C.N) :
    installedRow (hR := hR) (hRA := hRA) (hRB := hRB) F hblocks hn readFresh mixedRead
      (freshPart (hR := hR) (hRA := hRA) (hRB := hRB) hn c hc) =
      extVisibilityReplace (C.p₀.scheme.rows.E F.cell (F.reference hblocks (readFresh c))) C.N
        reqs[(readFresh c).val].offset := by
  unfold installedRow freshPart freshCell
  rw [Fin.addCases_right, Equiv.symm_apply_apply]
  rfl

/-! ## The selected section and its controller-cap compatibility -/

/-- **The selected section** on the donor's carrier: old labels capped at the donor, requested
values at fresh cells (`FullController.target`). -/
noncomputable def selectedSection : F.Old ⊕ Fin reqs.length → ExtOrd := F.target

/-- The donor's value is self-visible at `N`: the cap of the section. -/
theorem donor_selfVis : SelfVis C.N (C.p₀.label F.cell) := by
  have h := (C.p₀.respects.orderly F.cell).symm
  rwa [F.grade_eq] at h

/-- Every requested value lies strictly below the donor's value: cap dominance and the donor's
domination of the cap. -/
theorem request_lt_donor (i : Fin reqs.length) :
    ofOrd reqs[i.val].value < C.p₀.label F.cell :=
  (C.cap_dom _ (List.getElem_mem i.isLt)).trans_le F.dominates

/-- The section at the donor's owner is the donor's value: the cap is literal there. -/
theorem selectedSection_owner : selectedSection F (Sum.inl F.owner) = C.p₀.label F.cell := by
  change min (C.p₀.label F.cell) (C.p₀.label F.cell) = _
  exact min_self _

/-- **The faithful witness at the controller cap**: the donor's own exact witness carries the
installed row (old sources and fresh orbit sources) to the selected section — with the step
suppressor `gTop N` and unguarded clause 5, no composition (`FullController.transformsTo`). -/
theorem installed_transformsTo (readFresh : FreshReq Y → Fin reqs.length)
    (mixedRead : OutsideIndex C.proj Rp → ExtOrd) (newGrade : Fin reqs.length → ℕ)
    (hgrade : ∀ i, newGrade i ≤ C.N) (hfr : ∀ c, Y.grade c.1 ≤ C.N) :
    TransformsTo
      (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) (fun c => newGrade (readFresh c)))
      (Sum.elim
        (fun d => installedRow (hR := hR) (hRA := hRA) (hRB := hRB) F hblocks hn readFresh mixedRead
          (oldPart (hR := hR) (hRA := hRA) (hRB := hRB) F hn d))
        (fun c : FreshReq Y => installedRow (hR := hR) (hRA := hRA) (hRB := hRB) F hblocks hn
          readFresh mixedRead (freshPart (hR := hR) (hRA := hRA) (hRB := hRB) hn c (hfr c))))
      (Sum.elim (fun d => selectedSection F (Sum.inl d))
        (fun c => selectedSection F (Sum.inr (readFresh c)))) := by
  have key := (F.transformsTo hblocks newGrade hgrade).reindex (Sum.map id readFresh)
  refine transformsTo_congr ?_ ?_ ?_ key
  · funext x
    rcases x with d | c <;> rfl
  · funext x
    rcases x with d | c
    · exact (installedRow_old (hR := hR) (hRA := hRA) (hRB := hRB) F hblocks hn readFresh
        mixedRead d).symm
    · exact (installedRow_fresh (hR := hR) (hRA := hRA) (hRB := hRB) F hblocks hn readFresh
        mixedRead c (hfr c)).symm
  · funext x
    rcases x with d | c <;> rfl

/-- **Availability among the old cells** of the selected section: the context's own, capped
(`FullController.target_old_respects`). -/
theorem section_old_respects :
    RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell F.cell)
      (fun d => selectedSection F (Sum.inl d)) :=
  F.target_old_respects

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.MixedDonor
section _Consolidated_010

/-! # Donor admissibility at a mixed index, and one coherent mixed incidence

The reviewer's tasks (2026-09-15): (1) grade the fresh cell by its actual grade and keep the
receiver's old labels literal in the whole labelling, the capped versions being the
controller's transformation target only; (2) classify where a smaller donor actually exists
at a mixed index, separating the top-grade case, the representative's membership in the
donor's lower domain, and the availability requirement; (3) construct one admissible mixed
incidence completely, with old-source transport, the fresh-source equation and locality at
the actual cap, checking clause 5 when the donor's grade is below `N`.

**(1) Actual grades, literal labels** (`installed_transformsTo_actual`): the donor's own exact
witness carries the installed row to the **literal** whole labelling — the receiver's labels on
old cells, the requested values on fresh cells — capped at the donor's value, with every fresh
cell graded by its actual grade `Y.grade c`.  The capped labels are the target of locality at
the controller; the labelling itself is literal.

**(2) Classification at a mixed index `(B ∪ {fresh}, j)`.**
* *Top grade.*  When `j` is the size of the whole index scope, every same-grade cell of the
  inventory with scope inside it is the index's own cell (`top_grade_only_self`): there is no
  same-grade requester, so availability toward it is satisfied by the cell itself and a mute
  reading is not excluded by availability.  In particular no old cell can serve as donor
  (`grade_le_card_of_scope_subset`: an old cell inside `B` has grade at most `|B| < j`).
* *A donor exists* at `(B, j)` exactly when `(B, j)` is a graded pair of the context's plan,
  by completeness (`exists_donor`).
* *The representative* enters the replacement formula only when it lies in the donor's lower
  domain, i.e. its scope is inside `B` and its grade at most `j` (`rep_below_iff`, the graded
  order unfolded), and the replacement reads it at the donor's grade only when its offset is
  below that grade (the hypothesis `rep_off_lt` of `MixedDonor`).

**(3) One coherent mixed incidence** (`MixedDonor`, data satisfying the classification
conditions: a donor cell with the representative below it, the representative's offset below
the donor's grade, the requested offset at most it, and the representative's label at most
the donor's).  Its row (`mixedSource`) reads every cell of the donor's lower domain as the
donor does (`mixedSource_old`, old-source transport) and reads the fresh cell as the
visibility replacement **at the donor's grade** of the donor's reading of the representative
(`mixedSource_fresh`, the fresh-source equation).  The donor's exact witness — suppressor
`gTop (grade donor)`, clause 5 unguarded up to the donor's grade — reads the fresh source back
as the requested value (`fresh_readback`: clause 5 at threshold the donor's grade, which is
exactly why the replacement is taken there and not at `N`), and carries the row to the
literal labelling capped at the donor (`mixed_transformsTo`, locality at the actual cap), the
requested value lying at or below the donor's value (`request_le_donor`).

Not here: coherence between the incidences chosen at different mixed indices, the mixed
cells' readings in the full controller's row, and any bountifulness test.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

namespace ReferenceContext

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} {C : ReferenceContext R t reqs} (F : C.FullController)
  (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)

/-! ## (1) Actual grades and literal labels -/

section Actual

variable {Y : CellScheme (ι := Fin (n + 1)) Finset.univ}
  {Rp : Finset (Finset (Fin (C.m + 1)))} {hR : Plan.IsPlan Finset.univ Rp}
  {hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
    C.p₀.scheme.scheme.plan.image (Finset.image Fin.castSuccEmb)}
  {hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj C.proj)) =
    Y.plan.image (Finset.image (onePointProj C.proj))}
  (hn : ∀ i : Cell C.p₀.scheme.scheme, ¬ C.p₀.scheme.scheme.scope i ⊆ Finset.univ.image C.proj)

/-- **The literal whole labelling** on the donor's carrier: the receiver's labels on old cells,
the requested values on fresh cells. -/
noncomputable def wholeLabel (readFresh : FreshReq Y → Fin reqs.length) :
    F.Old ⊕ FreshReq Y → ExtOrd :=
  Sum.elim (fun d => C.p₀.label d.1) (fun c => ofOrd reqs[(readFresh c).val].value)

/-- **Locality at the controller with actual grades and literal labels**: the donor's own exact
witness carries the installed row to the literal whole labelling capped at the donor's value,
each fresh cell graded by its actual grade. -/
theorem installed_transformsTo_actual (readFresh : FreshReq Y → Fin reqs.length)
    (mixedRead : OutsideIndex C.proj Rp → ExtOrd) (hfr : ∀ c : FreshReq Y, Y.grade c.1 ≤ C.N) :
    TransformsTo (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1)
        (fun c : FreshReq Y => Y.grade c.1))
      (Sum.elim
        (fun d => installedRow (hR := hR) (hRA := hRA) (hRB := hRB) F hblocks hn readFresh mixedRead
          (oldPart (hR := hR) (hRA := hRA) (hRB := hRB) F hn d))
        (fun c : FreshReq Y => installedRow (hR := hR) (hRA := hRA) (hRB := hRB) F hblocks hn
          readFresh mixedRead (freshPart (hR := hR) (hRA := hRA) (hRB := hRB) hn c (hfr c))))
      (fun x => min (wholeLabel F readFresh x) (C.p₀.label F.cell)) := by
  obtain ⟨τ, hτ, -, hread⟩ := F.exists_exact_witness
  apply hτ.transformsTo
  intro x
  rcases x with d | c
  · change min (C.p₀.label d.1) (C.p₀.label F.cell) =
      min (τ (installedRow (hR := hR) (hRA := hRA) (hRB := hRB) F hblocks hn readFresh mixedRead
        (oldPart (hR := hR) (hRA := hRA) (hRB := hRB) F hn d)))
        (gTop C.N (C.p₀.scheme.scheme.grade d.1))
    rw [installedRow_old, gTop_of_le (F.grade_le d), min_top_right, hread]
  · change min (ofOrd reqs[(readFresh c).val].value) (C.p₀.label F.cell) =
      min (τ (installedRow (hR := hR) (hRA := hRA) (hRB := hRB) F hblocks hn readFresh mixedRead
        (freshPart (hR := hR) (hRA := hRA) (hRB := hRB) hn c (hfr c)))) (gTop C.N (Y.grade c.1))
    rw [installedRow_fresh, gTop_of_le (hfr c), min_top_right,
      min_eq_left (request_lt_donor F (readFresh c)).le]
    exact (F.orbit_readback hblocks hτ hread (readFresh c)).symm

/-! ## (2) Classification at a mixed index -/

/-- **Top grade: no same-grade requester.**  At a remaining index whose grade is the size of
its scope, every cell of the inventory of that grade with scope inside it is the index's own
cell. -/
theorem top_grade_only_self (b : OutsideIndex C.proj Rp) (htop : b.1.2 = b.1.1.card)
    (Sig : Cell (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB))
    (hs : (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).scope Sig ⊆ b.1.1)
    (hg : (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).grade Sig = b.1.2) :
    Sig = outsideCell b := by
  apply eq_outsideCell_of_cell_eq
  rw [cell_outsideCell]
  refine Prod.ext ?_ hg
  change (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).scope Sig = b.1.1
  refine Finset.eq_of_subset_of_card_le hs ?_
  rw [← htop, ← hg]
  exact (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).grade_le_card_scope Sig

end Actual

/-- An old cell inside a face has grade at most the face's size: no old donor at a top-grade
index. -/
theorem grade_le_card_of_scope_subset (o : Cell C.p₀.scheme.scheme) {B : Finset (Fin C.m)}
    (h : C.p₀.scheme.scheme.scope o ⊆ B) : C.p₀.scheme.scheme.grade o ≤ B.card :=
  (C.p₀.scheme.scheme.grade_le_card_scope o).trans (Finset.card_le_card h)

/-- **A donor exists** at `(B, j)` exactly when it is a graded pair of the context's plan
(completeness). -/
theorem exists_donor {B : Finset (Fin C.m)} {j : ℕ}
    (h : (B, j) ∈ Plan.gradedPlan C.p₀.scheme.scheme.plan) :
    ∃ o : Cell C.p₀.scheme.scheme, C.p₀.scheme.scheme.cell o = (B, j) :=
  C.p₀.scheme.complete _ h

/-- **The representative lies in the donor's lower domain** iff its scope is inside the donor's
and its grade at most the donor's. -/
theorem rep_below_iff (o : Cell C.p₀.scheme.scheme) (μ : Ordinal.{0}) :
    GradedLe (C.p₀.scheme.scheme.cell (C.repBase μ)) (C.p₀.scheme.scheme.cell o) ↔
      C.p₀.scheme.scheme.scope (C.repBase μ) ⊆ C.p₀.scheme.scheme.scope o ∧
        C.p₀.scheme.scheme.grade (C.repBase μ) ≤ C.p₀.scheme.scheme.grade o :=
  Iff.rfl

/-! ## (3) One coherent mixed incidence -/

variable (C) in
/-- **A mixed donor for request `i`**: an old cell with the representative in its lower domain,
the representative's offset below the donor's grade, the requested offset at most it, and the
representative's label at most the donor's. -/
structure MixedDonor (i : Fin reqs.length) where
  /-- The donor cell. -/
  cell : Cell C.p₀.scheme.scheme
  /-- The representative lies in the donor's lower domain. -/
  rep_le : GradedLe (C.p₀.scheme.scheme.cell (C.repBase reqs[i.val].block))
    (C.p₀.scheme.scheme.cell cell)
  /-- The representative's offset is below the donor's grade. -/
  rep_off_lt : C.repOff reqs[i.val].block < C.p₀.scheme.scheme.grade cell
  /-- The requested offset is at most the donor's grade. -/
  offset_le : reqs[i.val].offset ≤ C.p₀.scheme.scheme.grade cell
  /-- The representative's label is at most the donor's. -/
  rep_le_label : C.p₀.label (C.repBase reqs[i.val].block) ≤ C.p₀.label cell

namespace MixedDonor

variable {i : Fin reqs.length} (D : C.MixedDonor i)

/-- The donor's lower domain. -/
abbrev Old := C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell D.cell)

/-- The donor itself in its lower domain. -/
def owner : D.Old := ⟨D.cell, GradedLe.refl _⟩

/-- The representative in the donor's lower domain. -/
def rep : D.Old := ⟨C.repBase reqs[i.val].block, D.rep_le⟩

/-- **The mixed row**: the donor's source at its lower domain, and at the fresh cell the
visibility replacement at the donor's grade of the donor's reading of the representative. -/
noncomputable def mixedSource : D.Old ⊕ Unit → ExtOrd :=
  Sum.elim (C.p₀.scheme.rows.E D.cell)
    (fun _ => extVisibilityReplace (C.p₀.scheme.rows.E D.cell D.rep)
      (C.p₀.scheme.scheme.grade D.cell) reqs[i.val].offset)

/-- The literal labelling: the receiver's labels and the requested value. -/
noncomputable def whole : D.Old ⊕ Unit → ExtOrd :=
  Sum.elim (fun d => C.p₀.label d.1) (fun _ => ofOrd reqs[i.val].value)

/-- **Old-source transport**: the mixed row reads the donor's lower domain as the donor. -/
theorem mixedSource_old (d : D.Old) : D.mixedSource (Sum.inl d) = C.p₀.scheme.rows.E D.cell d :=
  rfl

/-- **The fresh-source equation** at the donor's grade. -/
theorem mixedSource_fresh :
    D.mixedSource (Sum.inr ()) = extVisibilityReplace (C.p₀.scheme.rows.E D.cell D.rep)
      (C.p₀.scheme.scheme.grade D.cell) reqs[i.val].offset :=
  rfl

/-- The donor's exact witness on its own lower domain. -/
theorem exists_exact_witness :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop (C.p₀.scheme.scheme.grade D.cell)) τ ∧
      (∀ x, τ x ≤ C.p₀.label D.cell) ∧
      (∀ d : D.Old, τ (C.p₀.scheme.rows.E D.cell d) =
        min (C.p₀.label d.1) (C.p₀.label D.cell)) :=
  exists_bounded_exact_capped_witness (c := D.owner) (p := fun d : D.Old => C.p₀.label d.1)
    (fun d => d.2.2) (C.p₀.respects.orderly D.cell).symm (C.p₀.respects.locality D.cell)

include hblocks in
/-- **Fresh readback at the donor's grade**: the donor's witness reads the fresh source as the
requested value.  Clause 5 is applied at threshold the donor's grade, where the suppressor is
`⊤`; at a threshold above the donor's grade it would be unavailable. -/
theorem fresh_readback {τ : ExtOrd → ExtOrd}
    (hτ : Witness (gTop (C.p₀.scheme.scheme.grade D.cell)) τ)
    (hread : ∀ d : D.Old, τ (C.p₀.scheme.rows.E D.cell d) =
      min (C.p₀.label d.1) (C.p₀.label D.cell)) :
    τ (D.mixedSource (Sum.inr ())) = ofOrd reqs[i.val].value := by
  have hr := List.getElem_mem i.isLt
  rw [mixedSource_fresh, hτ.clause5 _ (C.p₀.scheme.scheme.grade D.cell)
    (by rw [gTop_of_le le_rfl]; exact le_top) _ D.offset_le, hread]
  change extVisibilityReplace (min (C.p₀.label (C.repBase reqs[i.val].block)) (C.p₀.label D.cell))
    (C.p₀.scheme.scheme.grade D.cell) reqs[i.val].offset = _
  rw [min_eq_left D.rep_le_label, C.rep_label _ hr]
  exact extVisibilityReplace_rep (hblocks _ hr) D.rep_off_lt

include hblocks in
/-- The requested value lies at or below the donor's label: the donor is at least the
representative, so at least its block, and is self-visible at its grade, which is at least the
requested offset. -/
theorem request_le_donor : ofOrd reqs[i.val].value ≤ C.p₀.label D.cell := by
  have hr := List.getElem_mem i.isLt
  have hrep := D.rep_le_label
  rw [C.rep_label _ hr] at hrep
  have hvis := (C.p₀.respects.orderly D.cell).symm
  rcases ExtOrd.cases (C.p₀.label D.cell) with h | h | ⟨L, h⟩
  · rw [h] at hrep; exact absurd hrep (not_ofOrd_le_bot _)
  · rw [h]; exact le_top
  · rw [h] at hrep hvis ⊢
    rw [ofOrd_le_ofOrd] at hrep ⊢
    have hfp : C.p₀.scheme.scheme.grade D.cell ≤ finitePart L := selfVis_ofOrd_iff.mp hvis
    have hlp : reqs[i.val].block ≤ limitPart L := by
      have key : limitPart (reqs[i.val].block + (C.repOff reqs[i.val].block : Ordinal)) =
          reqs[i.val].block := by
        have h := limitPart_limitPart_add_nat reqs[i.val].block (C.repOff reqs[i.val].block)
        rwa [hblocks _ hr] at h
      have := limitPart_mono hrep
      rwa [key] at this
    calc reqs[i.val].value = reqs[i.val].block + (reqs[i.val].offset : Ordinal) := rfl
      _ ≤ limitPart L + (reqs[i.val].offset : Ordinal) := add_le_add_left hlp _
      _ ≤ limitPart L + (finitePart L : Ordinal) :=
          add_le_add_right (Nat.cast_le.mpr (D.offset_le.trans hfp)) _
      _ = L := decomposition L

include hblocks in
/-- **Locality at the actual cap**: the donor's own witness carries the mixed row to the
literal labelling capped at the donor's value, the fresh cell graded by any grade at most the
donor's. -/
theorem mixed_transformsTo (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell) :
    TransformsTo (Sum.elim (fun d : D.Old => C.p₀.scheme.scheme.grade d.1) (fun _ => g₀))
      D.mixedSource (fun x => min (D.whole x) (C.p₀.label D.cell)) := by
  obtain ⟨τ, hτ, -, hread⟩ := D.exists_exact_witness
  apply hτ.transformsTo
  intro x
  rcases x with d | u
  · change min (C.p₀.label d.1) (C.p₀.label D.cell) =
      min (τ (D.mixedSource (Sum.inl d))) (gTop (C.p₀.scheme.scheme.grade D.cell)
        (C.p₀.scheme.scheme.grade d.1))
    rw [mixedSource_old, gTop_of_le (show C.p₀.scheme.scheme.grade d.1 ≤
      C.p₀.scheme.scheme.grade D.cell from d.2.2), min_top_right, hread]
  · change min (ofOrd reqs[i.val].value) (C.p₀.label D.cell) =
      min (τ (D.mixedSource (Sum.inr ()))) (gTop (C.p₀.scheme.scheme.grade D.cell) g₀)
    rw [gTop_of_le hg₀, min_top_right, D.fresh_readback hblocks hτ hread,
      min_eq_left (D.request_le_donor hblocks)]

end MixedDonor

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.NestedDonors
section _Consolidated_011

/-! # Two nested mixed incidences, and the mute top-grade case

The reviewer's task (2026-09-15): construct two nested mixed incidences together; give the
upper row its actual reading at the lower mixed controller and prove the lower row transforms
to the upper row's capped restriction, including the fresh column and both owner occurrences;
derive the fresh-column agreement across the two donor grades from the actual reference
witness, without assuming it or composing transformations; separately test the top-grade mute
case against larger owners.

**Source pinning at any donor** (`MixedDonor.rep_source_code`): a donor's exact witness reads
its source at the representative as the representative's actual label, a proper value whose
finite part is the representative's offset, below the donor's grade; the invisible-image
argument then pins the source to a proper code with that finite part.  Hence the fresh source
is a code with the requested offset as finite part (`mixedSource_fresh_code`).

**The nested pair** (`lowerRow`, `upperRead`, `nested_transformsTo`).  For donors `D₁ ≤ D₂` in
the graded order, the lower row lives on the lower donor's lower domain with the fresh cell
and **its own owner occurrence** (the lower mixed cell, `none`), reading the owner as the
lower donor's diagonal.  The upper row reads each old cell as the upper donor does, the fresh
cell as its own fresh source, and **the lower mixed cell as the upper donor's reading of the
lower donor**.  The lower row transforms to the upper row capped at that reading.  The
witness is the upper donor's exact bounded witness at the lower donor (`FreeDiagonal`'s
normalization of the receiver's own consistency locality at the lower donor), used **once**:
old cells by its reading equation; the lower owner occurrence by the same equation at the
lower donor itself; the fresh column by clause 5 at the lower donor's grade (its suppressor is
`⊤` there) followed by the **cross-grade agreement**: the upper source at the representative
is pinned to a code with finite part below both grades, so its replacements at the two grades
coincide, and a case split on whether the upper donor reads the representative below or above
its reading of the lower donor closes the capped equation (`fresh_column_agree`).  No
transformation is composed and no agreement is assumed.

**The mute top-grade case** (`transformsTo_bot_source_iff`, `mute_incoming_iff`): a constantly
`⊥` lower row transforms to a capped reading iff that reading is `⊥` at the owner — so a mute
top-grade cell is consistent inside every larger owner **exactly when the larger owner reads it
as `⊥`**; the absence of a same-grade requester removed the availability obstruction, and this
is the remaining incoming locality, satisfiable but not free.

Not here: bottom-cap sections on the resulting small carrier.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

/-! ## A constantly-`⊥` source transforms only to `⊥` -/

/-- A constantly-`⊥` source transforms to a labelling iff that labelling is `⊥`. -/
theorem transformsTo_bot_source_iff {D : Type*} (grade : D → ℕ) (q : D → ExtOrd) :
    TransformsTo grade (fun _ => (⊥ : ExtOrd)) q ↔ ∀ d, q d = ⊥ := by
  constructor
  · rintro ⟨g, σ, -, -, hσ, -, -, heq⟩ d
    rw [heq d, hσ]
    exact min_eq_left bot_le
  · intro h
    have := TransformsTo.to_bot (grade := grade) (fun _ => (⊥ : ExtOrd))
    convert this using 1
    funext d
    exact h d

/-- **The mute incoming locality**: a constantly-`⊥` lower row transforms to a reading capped
at a distinguished owner iff the reading is `⊥` at the owner. -/
theorem mute_incoming_iff {D : Type*} (grade : D → ℕ) (u : D → ExtOrd) (o : D) :
    TransformsTo grade (fun _ => (⊥ : ExtOrd)) (fun d => min (u d) (u o)) ↔ u o = ⊥ := by
  rw [transformsTo_bot_source_iff]
  constructor
  · intro h
    have := h o
    rwa [min_self] at this
  · intro h d
    rw [h]
    exact min_eq_right bot_le

namespace ReferenceContext

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} {C : ReferenceContext R t reqs}
  (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) {i : Fin reqs.length}

namespace MixedDonor

variable (D : C.MixedDonor i)

include hblocks in
/-- **Source pinning**: the donor's source at the representative is a proper code whose finite
part is the representative's offset. -/
theorem rep_source_code : ∃ b : ℕ, C.p₀.scheme.rows.E D.cell D.rep =
    ofOrd (Ordinal.omega0 * b + C.repOff reqs[i.val].block) := by
  obtain ⟨τ, hτ, -, hread⟩ := D.exists_exact_witness
  have hr := List.getElem_mem i.isLt
  have hrep : τ (C.p₀.scheme.rows.E D.cell D.rep) =
      ofOrd (reqs[i.val].block + C.repOff reqs[i.val].block) := by
    rw [hread]
    change min (C.p₀.label (C.repBase reqs[i.val].block)) (C.p₀.label D.cell) = _
    rw [min_eq_left D.rep_le_label, C.rep_label _ hr]
  rcases C.p₀.scheme.rows_coded D.cell D.rep with hb | ⟨b, j, -, hs⟩
  · rw [hb, hτ.bot] at hrep
    exact False.elim ((ofOrd_ne_bot _) hrep.symm)
  · have hout := finitePart_limitPart_add_nat reqs[i.val].block (C.repOff reqs[i.val].block)
    rw [hblocks _ hr] at hout
    have hfp := finitePart_eq_of_nonvisible_image
      (fun x k hk => hτ.clause5 x (C.p₀.scheme.scheme.grade D.cell)
        (by rw [gTop_of_le le_rfl]; exact le_top) k hk)
      (hs ▸ hrep) (by simpa only [hout] using D.rep_off_lt)
    rw [finitePart_mul_add, hout] at hfp
    exact ⟨b, by simpa only [hfp] using hs⟩

include hblocks in
/-- The fresh source is a code with the requested offset as finite part. -/
theorem mixedSource_fresh_code : ∃ b : ℕ, D.mixedSource (Sum.inr ()) =
    ofOrd (Ordinal.omega0 * b + reqs[i.val].offset) := by
  obtain ⟨b, hb⟩ := D.rep_source_code hblocks
  refine ⟨b, ?_⟩
  rw [mixedSource_fresh, hb, extVisibilityReplace_of_finitePart_lt
    (by simpa only [finitePart_mul_add] using D.rep_off_lt), limitPart_mul_add]

end MixedDonor

/-! ## Two nested incidences -/

section Nested

variable (D₁ D₂ : C.MixedDonor i)
  (hle : GradedLe (C.p₀.scheme.scheme.cell D₁.cell) (C.p₀.scheme.scheme.cell D₂.cell))

/-- The lower donor as an occurrence in the upper donor's lower domain. -/
def lowerIn : D₂.Old := ⟨D₁.cell, hle⟩

/-- An occurrence of the lower domain, lifted to the upper. -/
def liftOld (d : D₁.Old) : D₂.Old := ⟨d.1, d.2.trans hle⟩

/-- **The lower row with its owner occurrence** (`none`): the lower donor's diagonal at the owner,
the lower mixed row elsewhere. -/
noncomputable def lowerRow : Option (D₁.Old ⊕ Unit) → ExtOrd
  | none => C.p₀.scheme.rows.E D₁.cell D₁.owner
  | some x => D₁.mixedSource x

/-- **The upper row's reading on the lower carrier**: the upper donor's reading of each old
cell, the upper fresh source, and at the lower mixed cell the upper donor's reading of the
lower donor. -/
noncomputable def upperRead : Option (D₁.Old ⊕ Unit) → ExtOrd
  | none => C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle)
  | some (Sum.inl d) => C.p₀.scheme.rows.E D₂.cell (liftOld D₁ D₂ hle d)
  | some (Sum.inr _) => D₂.mixedSource (Sum.inr ())

/-- The grades on the lower carrier: the lower mixed cell at the lower donor's grade, the fresh
cell at `g₀`. -/
def nestedGrade (g₀ : ℕ) : Option (D₁.Old ⊕ Unit) → ℕ
  | none => C.p₀.scheme.scheme.grade D₁.cell
  | some (Sum.inl d) => C.p₀.scheme.scheme.grade d.1
  | some (Sum.inr _) => g₀

theorem liftOld_rep : liftOld D₁ D₂ hle D₁.rep = D₂.rep := Subtype.ext rfl

theorem liftOld_owner : liftOld D₁ D₂ hle D₁.owner = lowerIn D₁ D₂ hle := Subtype.ext rfl

/-- The upper donor's reading of the lower donor is self-visible at the lower donor's grade. -/
theorem upper_at_lower_selfVis :
    SelfVis (C.p₀.scheme.scheme.grade D₁.cell)
      (C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle)) :=
  (C.p₀.scheme.rows.orderly D₂.cell (lowerIn D₁ D₂ hle)).symm

/-- **The upper donor's exact bounded witness at the lower donor**: the receiver's own
consistency locality at the lower donor, normalized. -/
theorem exists_nested_witness :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop (C.p₀.scheme.scheme.grade D₁.cell)) τ ∧
      (∀ x, τ x ≤ C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle)) ∧
      (∀ d : D₁.Old, τ (C.p₀.scheme.rows.E D₁.cell d) =
        min (C.p₀.scheme.rows.E D₂.cell (liftOld D₁ D₂ hle d))
          (C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle))) :=
  exists_bounded_exact_capped_witness (c := D₁.owner)
    (p := fun d : D₁.Old => C.p₀.scheme.rows.E D₂.cell (liftOld D₁ D₂ hle d))
    (fun d => d.2.2) (upper_at_lower_selfVis D₁ D₂ hle)
    ((C.p₀.scheme.consistent D₂.cell).locality (lowerIn D₁ D₂ hle))

include hblocks in
/-- **The cross-grade fresh-column agreement**: the replacement at the lower grade of the upper
reading of the representative capped at the upper reading of the lower donor equals the upper
fresh source capped there.  The upper source at the representative is a code with finite part
below both grades, so both replacements land on the same value; a case split on the cap
finishes. -/
theorem fresh_column_agree :
    extVisibilityReplace
      (min (C.p₀.scheme.rows.E D₂.cell D₂.rep) (C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle)))
      (C.p₀.scheme.scheme.grade D₁.cell) reqs[i.val].offset =
    min (D₂.mixedSource (Sum.inr ())) (C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle)) := by
  obtain ⟨b, hb⟩ := D₂.rep_source_code hblocks
  have hb' : D₂.mixedSource (Sum.inr ()) =
      ofOrd (Ordinal.omega0 * b + reqs[i.val].offset) := by
    rw [MixedDonor.mixedSource_fresh, hb, extVisibilityReplace_of_finitePart_lt
      (by simpa only [finitePart_mul_add] using D₂.rep_off_lt), limitPart_mul_add]
  set L := C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle) with hL
  have hj' : C.repOff reqs[i.val].block < C.p₀.scheme.scheme.grade D₁.cell := D₁.rep_off_lt
  have hvis := upper_at_lower_selfVis D₁ D₂ hle
  rw [← hL] at hvis
  rcases ExtOrd.cases L with h0 | h0 | ⟨ℓ, h0⟩
  · rw [h0, min_bot_right, extVisibilityReplace_bot, min_bot_right]
  · exact absurd h0 ((C.p₀.scheme.rows_coded D₂.cell (lowerIn D₁ D₂ hle)).ne_top)
  · rw [h0] at hvis ⊢
    have hfp : C.p₀.scheme.scheme.grade D₁.cell ≤ finitePart ℓ := selfVis_ofOrd_iff.mp hvis
    rw [hb, hb']
    rcases le_or_gt (Ordinal.omega0 * b + (C.repOff reqs[i.val].block : Ordinal)) ℓ with hx | hx
    · -- the representative is read below the lower donor: both sides are the replaced code
      rw [min_eq_left (ofOrd_le_ofOrd.mpr hx), extVisibilityReplace_of_finitePart_lt
        (by simpa only [finitePart_mul_add] using hj'), limitPart_mul_add]
      have hlp : Ordinal.omega0 * b ≤ limitPart ℓ := by
        have := limitPart_mono hx
        rwa [limitPart_mul_add] at this
      refine (min_eq_left (ofOrd_le_ofOrd.mpr ?_)).symm
      calc Ordinal.omega0 * b + (reqs[i.val].offset : Ordinal)
          ≤ limitPart ℓ + (reqs[i.val].offset : Ordinal) := add_le_add_left hlp _
        _ ≤ limitPart ℓ + (finitePart ℓ : Ordinal) :=
            add_le_add_right (Nat.cast_le.mpr (D₁.offset_le.trans hfp)) _
        _ = ℓ := decomposition ℓ
    · -- the representative is read above the lower donor: the cap is below the code's block
      rw [min_eq_right (ofOrd_le_ofOrd.mpr hx.le), extVisibilityReplace_of_le_finitePart hfp]
      have hlp : limitPart ℓ < Ordinal.omega0 * b := by
        by_contra hcon
        have hcon' := not_lt.mp hcon
        have : Ordinal.omega0 * b + (C.repOff reqs[i.val].block : Ordinal) ≤ ℓ :=
          calc Ordinal.omega0 * b + (C.repOff reqs[i.val].block : Ordinal)
              ≤ limitPart ℓ + (finitePart ℓ : Ordinal) :=
                add_le_add hcon' (Nat.cast_le.mpr (hj'.le.trans hfp))
            _ = ℓ := decomposition ℓ
        exact absurd this (not_le.mpr hx)
      refine (min_eq_right (ofOrd_le_ofOrd.mpr ?_)).symm
      have hstep : limitPart ℓ + (finitePart ℓ : Ordinal) ≤ Ordinal.omega0 * b := by
        have := limitPart_add_nat_le_of_lt (α := ℓ)
          (β := Ordinal.omega0 * b + (reqs[i.val].offset : Ordinal))
          (by rwa [limitPart_mul_add]) (finitePart ℓ)
        rwa [limitPart_mul_add] at this
      calc ℓ = limitPart ℓ + (finitePart ℓ : Ordinal) := (decomposition ℓ).symm
        _ ≤ Ordinal.omega0 * b := hstep
        _ ≤ Ordinal.omega0 * b + (reqs[i.val].offset : Ordinal) := le_self_add

include hblocks in
/-- **The lower row transforms to the upper row's capped restriction** on its whole carrier —
old cells, the fresh column, and both owner occurrences — by the upper donor's exact witness at
the lower donor, used once. -/
theorem nested_transformsTo (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D₁.cell) :
    TransformsTo (nestedGrade D₁ g₀) (lowerRow D₁)
      (fun x => min (upperRead D₁ D₂ hle x) (upperRead D₁ D₂ hle none)) := by
  obtain ⟨τ, hτ, -, hread⟩ := exists_nested_witness D₁ D₂ hle
  apply hτ.transformsTo
  intro x
  rcases x with _ | d | u
  · change min (C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle))
        (C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle)) =
      min (τ (C.p₀.scheme.rows.E D₁.cell D₁.owner))
        (gTop (C.p₀.scheme.scheme.grade D₁.cell) (C.p₀.scheme.scheme.grade D₁.cell))
    rw [gTop_of_le le_rfl, min_top_right, hread, liftOld_owner]
  · change min (C.p₀.scheme.rows.E D₂.cell (liftOld D₁ D₂ hle d))
        (C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle)) =
      min (τ (C.p₀.scheme.rows.E D₁.cell d))
        (gTop (C.p₀.scheme.scheme.grade D₁.cell) (C.p₀.scheme.scheme.grade d.1))
    rw [gTop_of_le (show C.p₀.scheme.scheme.grade d.1 ≤ C.p₀.scheme.scheme.grade D₁.cell from
      d.2.2), min_top_right, hread]
  · change min (D₂.mixedSource (Sum.inr ())) (C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle)) =
      min (τ (D₁.mixedSource (Sum.inr ()))) (gTop (C.p₀.scheme.scheme.grade D₁.cell) g₀)
    rw [gTop_of_le hg₀, min_top_right, MixedDonor.mixedSource_fresh D₁,
      hτ.clause5 _ (C.p₀.scheme.scheme.grade D₁.cell)
        (by rw [gTop_of_le le_rfl]; exact le_top) _ D₁.offset_le, hread, liftOld_rep]
    exact (fresh_column_agree hblocks D₁ D₂ hle).symm

end Nested

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.DonorInventory
section _Consolidated_012

/-! # Classifying the remaining indices of the actual inventory for a donor-based domain

The reviewer's task (2026-09-15, V-C item 1): for each remaining mixed index of the actual
inventory, establish whether an admissible donor exists, whether a mute row is lawful, or
whether another construction is required — accounting for scopes missing the representative
and for the bottom readings larger owners owe mute cells — before assembling the complete
donor-based extension.  This module supplies the classification and the incidence facts each
bucket rests on; the assembly itself is not here.

**The buckets** at a remaining index `(B ∪ {fresh}, j)`, `B` its old face (`oldFace`):
* **Top**: `j` is the size of the whole scope.  No same-grade cell of the inventory lies
  inside it except itself (`top_grade_only_self`), so a mute row is lawful on its own lower
  set (`respectsBelow_bot`) and availability toward it needs nothing; the price is that every
  larger owner must read it as `⊥` (`mute_incoming_iff`).
* **Donor**: an old cell at `(B, j)` with the representative in its lower domain, offsets
  admissible, and the representative's label at most the donor's — an `IndexDonor`, a
  `MixedDonor` at exactly that index.  Its row is the donor's (`MixedDonor.mixedSource`); the
  incidence of an old cell below it is the receiver's **own consistency at the donor**
  (`old_to_donor_locality`: no recoding is involved), the incidence of the fresh cell is a
  one-cell transformation from the request's own source (`transformsTo_const_of_selfVis`),
  and nested donors are `nested_transformsTo`.
* **Other**: a same-grade old requester exists inside `B` (so a mute row is not lawful —
  `mute_unlawful_of_requester`), but no index donor is admissible: either no old cell sits at
  `(B, j)`, or the representative is outside every such cell's lower domain (a scope missing
  the representative), or an offset condition fails.  `DonorCovered` is the explicit
  restriction on the receiver context and request that this bucket is empty.

**Not here**: the assembled semantics and its consistency, coding and selected labelling.
`DonorCovered` is one necessary condition for it, not an assembly theorem: `Knight/DonorAudit.lean`
records the further obligations (the fresh requester, the grade-one rows, source-row
availability across upper donors).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

/-! ## A one-cell transformation from any nonbottom source -/

/-- **Any nonbottom source reaches any label self-visible at the cell's grade** on a one-cell
family: the fresh cell's own row imposes no constraint on the reading a larger owner gives it,
beyond visibility. -/
theorem transformsTo_const_of_selfVis {k : ℕ} {e x : ExtOrd} (he : e ≠ ⊥) (hx : SelfVis k x) :
    TransformsTo (fun _ : Unit => k) (fun _ => e) (fun _ => x) := by
  by_cases hx0 : x = ⊥
  · subst hx0
    exact TransformsTo.to_bot _
  refine ⟨fun n => if n ≤ k then x else ⊥, fun y => if y = ⊥ then ⊥ else x,
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro a b hab
    dsimp only
    split_ifs with h1 h2 <;> first | exact le_rfl | exact bot_le | omega
  · intro m
    dsimp only
    split_ifs with h
    · exact (hx.mono h).symm
    · exact (extVisibilityReplace_bot _ _).symm
  · exact ite_eq_left rfl
  · intro y y' hyy'
    dsimp only
    by_cases hy : y = ⊥
    · rw [ite_eq_left hy]
      exact bot_le
    · have hy' : y' ≠ ⊥ := fun h => hy (le_antisymm (h ▸ hyy') bot_le)
      rw [ite_eq_right hy, ite_eq_right hy']
  · intro α kk hle i hi
    dsimp only at hle ⊢
    by_cases hα : α = ⊥
    · subst hα
      rw [extVisibilityReplace_bot, ite_eq_left rfl, extVisibilityReplace_bot]
    · rw [ite_eq_right hα] at hle
      have hkk : kk ≤ k := by
        by_contra hcon
        rw [ite_eq_right hcon] at hle
        exact hx0 (le_antisymm hle bot_le)
      have hα' : extVisibilityReplace α kk i ≠ ⊥ := by
        rcases ExtOrd.cases α with rfl | rfl | ⟨a, rfl⟩
        · exact absurd rfl hα
        · rw [extVisibilityReplace_top]
          exact top_ne_bot
        · rw [extVisibilityReplace_ofOrd]
          exact ofOrd_ne_bot _
      rw [ite_eq_right hα', ite_eq_right hα, evr_eq_self_of_selfVis (hx.mono hkk)]
  · intro u
    dsimp only
    rw [ite_eq_right he, ite_eq_left le_rfl, min_self]

namespace ReferenceContext

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} {C : ReferenceContext R t reqs} {i : Fin reqs.length}

/-! ## The old face of an index and the index donor -/

/-- The old face of a scope on the enlarged points: the old points it contains. -/
def oldFace (S : Finset (Fin (C.m + 1))) : Finset (Fin C.m) :=
  Finset.univ.filter fun x => Fin.castSucc x ∈ S

theorem mem_oldFace {S : Finset (Fin (C.m + 1))} {x : Fin C.m} :
    x ∈ oldFace (C := C) S ↔ Fin.castSucc x ∈ S := by
  simp [oldFace]

variable (C) in
/-- **An index donor**: a mixed donor sitting at exactly the old face and grade of a remaining
index. -/
structure IndexDonor (S : Finset (Fin (C.m + 1))) (j : ℕ) extends MixedDonor C i where
  /-- The donor sits at the old face of the index, at its grade. -/
  at_index : C.p₀.scheme.scheme.cell cell = (oldFace (C := C) S, j)

/-- **A same-grade old requester makes a mute row unlawful**: a nonbottom old cell of the
index's grade inside its old face must be dominated at the index under any respecting
labelling, so the index's cell cannot carry `⊥` there. -/
theorem mute_unlawful_of_requester {j : ℕ} (d : Cell C.p₀.scheme.scheme)
    (hne : C.p₀.label d ≠ ⊥) {q : Cell C.p₀.scheme.scheme → ExtOrd}
    (hq : q d = C.p₀.label d) (hmute : ∀ Xi, C.p₀.scheme.scheme.grade Xi = j →
      C.p₀.scheme.scheme.scope d ⊆ C.p₀.scheme.scheme.scope Xi → q Xi = ⊥)
    (Xi : Cell C.p₀.scheme.scheme) (hXi : C.p₀.scheme.scheme.grade Xi = j)
    (hs : C.p₀.scheme.scheme.scope d ⊆ C.p₀.scheme.scheme.scope Xi) :
    ¬ q d ≤ q Xi := by
  rw [hmute Xi hXi hs, hq]
  exact fun h => hne (le_antisymm h bot_le)

/-! ## The incidences a donor row rests on -/

/-- **Old-to-donor locality needs no recoding**: an old cell below the donor transforms to the
donor's row capped at its reading of that cell — the receiver's own consistency at the
donor. -/
theorem old_to_donor_locality (D : C.MixedDonor i) (d : D.Old) :
    TransformsTo (fun x : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell d.1) =>
        C.p₀.scheme.scheme.grade x.1)
      (C.p₀.scheme.rows.E d.1)
      (fun x => min (D.mixedSource (Sum.inl (CellScheme.below.incl d x)))
        (D.mixedSource (Sum.inl d))) :=
  (C.p₀.scheme.consistent D.cell).locality d

/-- **Fresh-to-donor locality**: the request's own source at the fresh cell transforms to the
donor row's fresh reading whenever that reading is self-visible at the fresh cell's grade. -/
theorem fresh_to_donor_locality (D : C.MixedDonor i) {e : ExtOrd} (he : e ≠ ⊥) {k : ℕ}
    (hx : SelfVis k (D.mixedSource (Sum.inr ()))) :
    TransformsTo (fun _ : Unit => k) (fun _ => e) (fun _ => D.mixedSource (Sum.inr ())) :=
  transformsTo_const_of_selfVis he hx

/-- The donor row's fresh reading is self-visible at every grade at most the requested offset:
it is a code with the requested offset as finite part. -/
theorem fresh_reading_selfVis (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)
    (D : C.MixedDonor i) {k : ℕ} (hk : k ≤ reqs[i.val].offset) :
    SelfVis k (D.mixedSource (Sum.inr ())) := by
  obtain ⟨b, hb⟩ := D.mixedSource_fresh_code hblocks
  rw [hb, selfVis_ofOrd_iff, finitePart_mul_add]
  exact hk

/-! ## The explicit restriction -/

variable (C) in
/-- **Donor coverage**: every remaining index of the plan with a same-grade old requester inside
its old face admits an index donor — the explicit restriction on the receiver context and the
request under which a complete donor-based extension can be assembled.  Indices without a
same-grade requester may be mute (`top_grade_only_self` covers the top-grade ones). -/
def DonorCovered (Rp : Finset (Finset (Fin (C.m + 1)))) : Prop :=
  ∀ S ∈ Rp, ∀ j : ℕ, Fin.last C.m ∈ S →
    (∃ d : Cell C.p₀.scheme.scheme, C.p₀.scheme.scheme.grade d = j ∧
      C.p₀.scheme.scheme.scope d ⊆ oldFace (C := C) S ∧ C.p₀.label d ≠ ⊥) →
    Nonempty (C.IndexDonor (i := i) S j)

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.DonorAudit
section _Consolidated_013

/-! # Auditing the donor classification: fresh requesters, grade one, source-row availability

The reviewer's qualifications (2026-09-15) to the classification of `Knight/DonorInventory.lean`,
formalized before any assembly:

* **Fresh requesters.**  `DonorCovered` checks only nonbottom **old** requesters.  But the fresh
  cell is a nonbottom grade-one requester into **every** grade-one mixed index containing it:
  under any labelling satisfying availability on the inventory, the cell at such an index is
  nonbottom (`fresh_requester_forbids_mute`).  So a grade-one mixed index may never be mute,
  whether or not an old requester exists.
* **No grade-one donor.**  The mixed-donor rule replaces the representative's reading at the
  donor's grade and needs the representative's offset **below** that grade; but a proper
  representative's offset is at least its own grade, hence positive.  So every mixed donor has
  grade at least two (`two_le_grade_of_mixedDonor`): the rule cannot supply a grade-one mixed
  row, and the grade-one indices — which the fresh requester forbids to be mute — need
  **another low-row construction**.
* **Availability in source rows.**  Choosing a lower donor at `(B, j)` that dominates the
  representative's label does not make an upper donor's row read it above every requester into
  that index.  What receiver consistency gives is a witness **of the upper donor's own
  choosing**: some old cell at `(B, j)`, possibly a different one.  Fixing this under one upper
  donor is possible — choose the lower donor with the **maximal reading** under that upper
  donor's row among the cells at `(B, j)` (`exists_reading_maximal`), and then every requester is
  read at most it (`availability_of_reading_maximal`).  What is **not** supplied is one lower
  donor that is reading-maximal under **every** upper donor simultaneously; that is the
  obligation a donor selection must meet, and it is left open here.

Accordingly the earlier claim that the assembly is possible "exactly on covered contexts" is
withdrawn: coverage is one necessary condition among these, not an assembly theorem.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

/-! ## The fresh requester -/

section Fresh

variable {m n : ℕ} {X : CellScheme (ι := Fin m) Finset.univ}
  {Y : CellScheme (ι := Fin (n + 1)) Finset.univ} {e : Fin n ↪ Fin m}
  {Rp : Finset (Finset (Fin (m + 1)))} {hR : Plan.IsPlan Finset.univ Rp}
  {hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
    X.plan.image (Finset.image Fin.castSuccEmb)}
  {hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj e)) =
    Y.plan.image (Finset.image (onePointProj e))}

/-- **A nonbottom fresh cell forbids a mute cell at every mixed index of its grade containing
it**: availability lifts it to the unique cell at that index. -/
theorem fresh_requester_forbids_mute
    {q : Cell (requestInventory X Y e Rp hR hRA hRB) → ExtOrd}
    (hav : ∀ Sig Xi₀ : Cell (requestInventory X Y e Rp hR hRA hRB),
      (requestInventory X Y e Rp hR hRA hRB).scope Sig ⊆
        (requestInventory X Y e Rp hR hRA hRB).scope Xi₀ →
      (requestInventory X Y e Rp hR hRA hRB).grade Sig =
        (requestInventory X Y e Rp hR hRA hRB).grade Xi₀ →
      ∃ Xi, (requestInventory X Y e Rp hR hRA hRB).cell Xi =
        (requestInventory X Y e Rp hR hRA hRB).cell Xi₀ ∧ q Sig ≤ q Xi)
    (c : FreshReq Y) (hc : q (freshCell c) ≠ ⊥) (b : OutsideIndex e Rp)
    (hs : (Y.scope c.1).image (onePointProj e) ⊆ b.1.1) (hg : Y.grade c.1 = b.1.2) :
    q (outsideCell b) ≠ ⊥ := by
  obtain ⟨Xi, hXi, hle⟩ := hav (freshCell c) (outsideCell b)
    (by rw [scope_freshCell, scope_outsideCell]; exact hs)
    (by rw [grade_freshCell, grade_outsideCell]; exact hg)
  rw [eq_outsideCell_of_cell_eq hXi] at hle
  exact fun h => hc (le_antisymm (h ▸ hle) bot_le)

end Fresh

namespace ReferenceContext

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} {C : ReferenceContext R t reqs} {i : Fin reqs.length}

/-! ## No grade-one mixed donor -/

/-- **Every mixed donor has grade at least two**: the representative's offset is at least its own
grade (orderliness of a proper label), hence positive, and it must lie below the donor's
grade. -/
theorem two_le_grade_of_mixedDonor (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)
    (D : C.MixedDonor i) : 2 ≤ C.p₀.scheme.scheme.grade D.cell := by
  have hr := List.getElem_mem i.isLt
  have h1 : C.p₀.scheme.scheme.grade (C.repBase reqs[i.val].block) ≤ C.repOff reqs[i.val].block :=
    C.rep_grade_le hr (hblocks _ hr)
  have h2 := C.p₀.scheme.scheme.grade_pos (C.repBase reqs[i.val].block)
  have h3 := D.rep_off_lt
  omega

/-- The mixed-donor rule supplies no grade-one row. -/
theorem no_grade_one_mixedDonor (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)
    (D : C.MixedDonor i) : C.p₀.scheme.scheme.grade D.cell ≠ 1 := by
  have := two_le_grade_of_mixedDonor hblocks D
  omega

/-! ## Source-row availability under one upper donor -/

open Classical in
/-- The reading of a cell in the row of `Sig`, extended by `⊥` off the lower set. -/
noncomputable def readAt (Sig d : Cell C.p₀.scheme.scheme) : ExtOrd :=
  if h : GradedLe (C.p₀.scheme.scheme.cell d) (C.p₀.scheme.scheme.cell Sig)
  then C.p₀.scheme.rows.E Sig ⟨d, h⟩ else ⊥

theorem readAt_of_le {Sig d : Cell C.p₀.scheme.scheme}
    (h : GradedLe (C.p₀.scheme.scheme.cell d) (C.p₀.scheme.scheme.cell Sig)) :
    readAt (C := C) Sig d = C.p₀.scheme.rows.E Sig ⟨d, h⟩ := by
  unfold readAt
  rw [dite_eq_left h]

/-- The cells of the context at a graded index. -/
noncomputable def cellsAt (BJ : Finset (Fin C.m) × ℕ) : Finset (Cell C.p₀.scheme.scheme) :=
  Finset.univ.filter fun d => C.p₀.scheme.scheme.cell d = BJ

theorem mem_cellsAt {BJ : Finset (Fin C.m) × ℕ} {d : Cell C.p₀.scheme.scheme} :
    d ∈ cellsAt (C := C) BJ ↔ C.p₀.scheme.scheme.cell d = BJ := by
  unfold cellsAt
  rw [Finset.mem_filter]
  exact ⟨fun h => h.2, fun h => ⟨Finset.mem_univ _, h⟩⟩

/-- **A reading-maximal cell at an index exists** under any upper donor's row (the cells at an
index are finite; nonempty by completeness when the index is in the graded plan). -/
theorem exists_reading_maximal (Sig : Cell C.p₀.scheme.scheme) {BJ : Finset (Fin C.m) × ℕ}
    (hne : (cellsAt (C := C) BJ).Nonempty) :
    ∃ D' ∈ cellsAt (C := C) BJ, ∀ Xi ∈ cellsAt (C := C) BJ,
      readAt (C := C) Sig Xi ≤ readAt (C := C) Sig D' :=
  Finset.exists_max_image _ (readAt (C := C) Sig) hne

/-- **Availability of the upper row toward a reading-maximal lower donor**: every requester of
the index's grade with scope inside it, below the upper donor, is read at most the
reading-maximal cell at that index — by the receiver's own consistency at the upper donor,
whose witness at the index is then dominated by maximality.  Under one upper donor this is the
source-row availability the mixed row needs; across several upper donors the same lower cell
need not be maximal for each, which is the open obligation. -/
theorem availability_of_reading_maximal (Sig : Cell C.p₀.scheme.scheme)
    {BJ : Finset (Fin C.m) × ℕ} (hBJ : GradedLe BJ (C.p₀.scheme.scheme.cell Sig))
    {D' : Cell C.p₀.scheme.scheme} (hD' : D' ∈ cellsAt (C := C) BJ)
    (hmax : ∀ Xi ∈ cellsAt (C := C) BJ, readAt (C := C) Sig Xi ≤ readAt (C := C) Sig D')
    (d : Cell C.p₀.scheme.scheme)
    (hd : GradedLe (C.p₀.scheme.scheme.cell d) (C.p₀.scheme.scheme.cell Sig))
    (hs : C.p₀.scheme.scheme.scope d ⊆ BJ.1) (hg : C.p₀.scheme.scheme.grade d = BJ.2) :
    readAt (C := C) Sig d ≤ readAt (C := C) Sig D' := by
  have hD'cell := (mem_cellsAt (C := C)).mp hD'
  have hD'le : GradedLe (C.p₀.scheme.scheme.cell D') (C.p₀.scheme.scheme.cell Sig) := by
    rw [hD'cell]; exact hBJ
  obtain ⟨Xi, hXi, hle⟩ := (C.p₀.scheme.consistent Sig).availability ⟨d, hd⟩ ⟨D', hD'le⟩
    (by change C.p₀.scheme.scheme.scope d ⊆ C.p₀.scheme.scheme.scope D'
        rw [show C.p₀.scheme.scheme.scope D' = BJ.1 from congrArg Prod.fst hD'cell]
        exact hs)
    (by change C.p₀.scheme.scheme.grade d = C.p₀.scheme.scheme.grade D'
        rw [show C.p₀.scheme.scheme.grade D' = BJ.2 from congrArg Prod.snd hD'cell]
        exact hg)
  have hXimem : Xi.1 ∈ cellsAt (C := C) BJ := (mem_cellsAt (C := C)).mpr (hXi.trans hD'cell)
  calc readAt (C := C) Sig d = C.p₀.scheme.rows.E Sig ⟨d, hd⟩ := readAt_of_le hd
    _ ≤ C.p₀.scheme.rows.E Sig Xi := hle
    _ = readAt (C := C) Sig Xi.1 := (readAt_of_le Xi.2).symm
    _ ≤ readAt (C := C) Sig D' := hmax Xi.1 hXimem

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.OrbitCapCompletion
section _Consolidated_014

/-! # Exact controller-cap completion for fixed orbit rows

Old and fresh labels are fixed independently. Only the new controller cap may change.
At a visible controller cap, each orbit equation is equality of two capped values.
The least visible cap preserving the old controller's external receipt and a demanded
lower bound is explicit. Testing the equations at that cap decides existence at any
smaller-than-old cap. The external cap itself need not be visible at the row's grade.

The row theorem constructs a faithful witness, including clause 5, from the donor's
actual locality. It does not construct a scheme, availability, or simultaneous localities
at other controllers. In particular, changing a prescribed controller label is not licensed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.OrbitCap

open Transform Value ExtOrd

/-- Visibility replacement at the grade is the least visible value above its input. -/
theorem ceiling_visible (K : ℕ) (x : ExtOrd) :
    SelfVis K (extVisibilityReplace x K K) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact extVisibilityReplace_bot K K
  · exact extVisibilityReplace_top K K
  · rw [extVisibilityReplace_ofOrd, selfVis_ofOrd_iff, finitePart_visibilityReplace]
    split_ifs <;> omega

/-- Least controller cap meeting a lower bound and the old external capped value. -/
noncomputable def requiredCap (K : ℕ) (H γ b : ExtOrd) : ExtOrd :=
  extVisibilityReplace (max b (min H γ)) K K

theorem requiredCap_visible (K : ℕ) (H γ b : ExtOrd) :
    SelfVis K (requiredCap K H γ b) := ceiling_visible _ _

theorem bound_le_requiredCap (K : ℕ) (H γ b : ExtOrd) : b ≤ requiredCap K H γ b :=
  (le_max_left _ _).trans (le_extVisibilityReplace_self _ _)

theorem receipt_le_requiredCap (K : ℕ) (H γ b : ExtOrd) :
    min H γ ≤ requiredCap K H γ b :=
  (le_max_right _ _).trans (le_extVisibilityReplace_self _ _)

theorem requiredCap_le {K : ℕ} {H γ b U : ExtOrd} (hU : SelfVis K U)
    (hb : b ≤ U) (hr : min H γ ≤ U) : requiredCap K H γ b ≤ U :=
  extVisibilityReplace_le_of_le_selfVis le_rfl hU (max_le hb hr)

theorem requiredCap_le_old {K : ℕ} {H γ b : ExtOrd}
    (hH : SelfVis K H) (hb : b ≤ H) : requiredCap K H γ b ≤ H :=
  requiredCap_le hH hb (min_le_left _ _)

/-- The original external cap is retained, not raised to a visible replacement. -/
theorem requiredCap_receipt {K : ℕ} {H γ b : ExtOrd}
    (hH : SelfVis K H) (hb : b ≤ H) :
    min (requiredCap K H γ b) γ = min H γ := by
  apply le_antisymm (min_le_min_right γ (requiredCap_le_old hH hb))
  exact le_min (receipt_le_requiredCap _ _ _ _) (min_le_right _ _)

theorem requiredCap_minimal {K : ℕ} {H γ b U : ExtOrd}
    (hU : SelfVis K U) (hb : b ≤ U) (hr : min U γ = min H γ) :
    requiredCap K H γ b ≤ U :=
  requiredCap_le hU hb (by rw [← hr]; exact min_le_left _ _)

/-- A demanded lower bound can exceed the ambient controller when its old value
already reaches the external cap. This is the exact condition, not `b ≤ H`. -/
theorem requiredCap_receipt_iff {K : ℕ} {H γ b : ExtOrd} (hH : SelfVis K H) :
    min (requiredCap K H γ b) γ = min H γ ↔ min b γ ≤ min H γ := by
  constructor
  · intro h
    rw [← h]
    exact min_le_min_right γ (bound_le_requiredCap _ _ _ _)
  · intro h
    by_cases hγH : γ ≤ H
    · rw [min_eq_right hγH]
      exact min_eq_right (by
        simpa only [min_eq_right hγH] using receipt_le_requiredCap K H γ b)
    · have hb : b ≤ H := by
        rw [min_eq_left (le_of_not_ge hγH)] at h
        exact (min_le_iff.mp h).resolve_right hγH
      exact requiredCap_receipt hH hb

/-- A mismatched pair permits exactly the caps below both values. -/
theorem cap_eq_iff {x y U : ExtOrd} :
    min x U = min y U ↔ x = y ∨ U ≤ min x y := by
  constructor
  · intro h
    by_cases he : x = y
    · exact Or.inl he
    · right
      rcases lt_or_gt_of_ne he with hxy | hyx
      · have hU : U ≤ x := by
          by_contra hn
          have hxU := lt_of_not_ge hn
          rw [min_eq_left hxU.le] at h
          exact (not_lt_of_ge h.ge) (lt_min hxy hxU)
        exact le_min hU (hU.trans hxy.le)
      · have hU : U ≤ y := by
          by_contra hn
          have hyU := lt_of_not_ge hn
          rw [min_eq_left hyU.le] at h
          exact (not_lt_of_ge h.le) (lt_min hyx hyU)
        exact le_min (hU.trans hyx.le) hU
  · rintro (rfl | h)
    · rfl
    · rw [min_eq_right (h.trans (min_le_left _ _)),
        min_eq_right (h.trans (min_le_right _ _))]

theorem cap_eq_down {x y U V : ExtOrd} (hUV : U ≤ V)
    (h : min x V = min y V) : min x U = min y U := by
  have hh := congrArg (fun z => min z U) h
  simpa only [min_assoc, min_eq_right hUV] using hh

/-- Replacement commutes with capping at a controller-visible value. -/
theorem replace_min {K i : ℕ} {U : ExtOrd} (hi : i ≤ K) (hU : SelfVis K U)
    (x : ExtOrd) :
    extVisibilityReplace (min x U) K i = min (extVisibilityReplace x K i) U := by
  have hm : Monotone (fun z => extVisibilityReplace z K i) := fun _ _ h => evr_mono h hi
  rw [hm.map_min, evr_eq_self_of_selfVis hU]

/-- A simultaneous scalar feasibility test, with arbitrary many fixed requests.
No finiteness, visibility of the external cap, or equality of fresh labels is assumed. -/
theorem exists_cap_iff {I : Type*} (x y : I → ExtOrd) {K : ℕ} {H γ b : ExtOrd}
    (hH : SelfVis K H) (hb : b ≤ H) :
    (∃ U, SelfVis K U ∧ U ≤ H ∧ b ≤ U ∧ min U γ = min H γ ∧
      ∀ i, min (x i) U = min (y i) U) ↔
    ∀ i, min (x i) (requiredCap K H γ b) = min (y i) (requiredCap K H γ b) := by
  constructor
  · rintro ⟨U, hU, _, hbU, hr, he⟩ i
    exact cap_eq_down (requiredCap_minimal hU hbU hr) (he i)
  · intro he
    exact ⟨requiredCap K H γ b, requiredCap_visible _ _ _ _, requiredCap_le_old hH hb,
      bound_le_requiredCap _ _ _ _, requiredCap_receipt hH hb, he⟩

section Row

variable {D I : Type*} (grade : D → ℕ) (newGrade : I → ℕ) (E : D → ExtOrd)
  (ref : I → D) (offset : I → ℕ) (K : ℕ)

/-- Literal old sources with one visibility-orbit column per new occurrence. -/
noncomputable def row : D ⊕ I → ExtOrd :=
  Sum.elim E (fun i => extVisibilityReplace (E (ref i)) K (offset i))

/-- Fixed old labels and independently prescribed fresh labels. -/
def labels (p : D → ExtOrd) (y : I → ExtOrd) : D ⊕ I → ExtOrd := Sum.elim p y

variable {grade newGrade E ref offset K} {p : D → ExtOrd} {y : I → ExtOrd}
  {c : D} (hc : grade c = K) (hgrade : ∀ d, grade d ≤ K)
  (hnew : ∀ i, newGrade i ≤ K) (hoff : ∀ i, offset i ≤ K)

include hc hgrade hnew hoff

/-- The orbit equations are sufficient at a fixed cap. The old locality is used
at its own controller and clipped explicitly, never composed with another witness. -/
theorem transforms_of_equations (hH : SelfVis K (p c))
    (hold : TransformsTo grade E (fun d => min (p d) (p c)))
    {U : ExtOrd} (hU : SelfVis K U) (hUH : U ≤ p c)
    (he : ∀ i, min (y i) U = min (extVisibilityReplace (p (ref i)) K (offset i)) U) :
    TransformsTo (Sum.elim grade newGrade) (row E ref offset K)
      (fun d => min (labels p y d) U) := by
  obtain ⟨τ, hτ, _, hread⟩ := exists_bounded_exact_capped_witness
    (c := c) (fun d => by simpa only [hc] using hgrade d) (hc.symm ▸ hH) hold
  rw [hc] at hτ
  have hclip := FreeDiagonal.clip_witness hτ hU
  have hr (d : D) : min (τ (E d)) U = min (p d) U := by
    rw [hread, min_assoc, min_eq_right hUH]
  apply hclip.transformsTo
  intro d
  cases d with
  | inl d =>
    change min (p d) U = min (min (τ (E d)) U) (gTop K (grade d))
    rw [gTop_of_le (hgrade d), min_top_right, hr]
  | inr i =>
    change min (y i) U = min
      (min (τ (extVisibilityReplace (E (ref i)) K (offset i))) U)
      (gTop K (newGrade i))
    rw [gTop_of_le (hnew i), min_top_right]
    have hh := hclip.clause5 (E (ref i)) K
      (by rw [gTop_of_le le_rfl]; exact le_top) (offset i) (hoff i)
    rw [hh, hr, replace_min (hoff i) hU]
    exact he i

/-- Conversely every faithful response satisfies the same equations, regardless
of which shifter supplied it. The old owner is an actual maximal-grade occurrence. -/
theorem equations_of_transforms {U : ExtOrd} (hU : SelfVis K U) (hUH : U ≤ p c)
    (h : TransformsTo (Sum.elim grade newGrade) (row E ref offset K)
      (fun d => min (labels p y d) U)) :
    ∀ i, min (y i) U = min (extVisibilityReplace (p (ref i)) K (offset i)) U := by
  let q : D ⊕ I → ExtOrd := fun d => min (labels p y d) U
  have howner : q (Sum.inl c) = U := min_eq_right hUH
  have hmax : ∀ d, Sum.elim grade newGrade d ≤ Sum.elim grade newGrade (Sum.inl c) := by
    intro d
    cases d with
    | inl d => simpa only [Sum.elim_inl, hc] using hgrade d
    | inr i => simpa only [Sum.elim_inl, Sum.elim_inr, hc] using hnew i
  have hh : TransformsTo (Sum.elim grade newGrade) (row E ref offset K)
      (fun d => min (q d) (q (Sum.inl c))) := by
    simpa only [howner, q, min_assoc, min_self] using h
  obtain ⟨τ, hτ, _, hread⟩ := exists_bounded_exact_capped_witness
    hmax (by change SelfVis (grade c) (q (Sum.inl c)); rw [hc, howner]; exact hU) hh
  change Witness (gTop (grade c)) τ at hτ
  rw [hc] at hτ
  have hr (d : D ⊕ I) : τ (row E ref offset K d) = min (labels p y d) U := by
    simpa only [howner, q, min_assoc, min_self] using hread d
  intro i
  have hn := hr (Sum.inr i)
  have ho := hr (Sum.inl (ref i))
  change τ (extVisibilityReplace (E (ref i)) K (offset i)) = min (y i) U at hn
  change τ (E (ref i)) = min (p (ref i)) U at ho
  rw [hτ.clause5 _ K (by rw [gTop_of_le le_rfl]; exact le_top) _ (hoff i), ho,
    replace_min (hoff i) hU] at hn
  exact hn.symm

/-- Exact feasibility for a fixed row, preserving all face labels and the original
external capped controller value. When feasible, `requiredCap` constructs a witness. -/
theorem exists_response_iff (hH : SelfVis K (p c))
    (hold : TransformsTo grade E (fun d => min (p d) (p c)))
    {γ b : ExtOrd} (hb : b ≤ p c) :
    (∃ U, SelfVis K U ∧ U ≤ p c ∧ b ≤ U ∧ min U γ = min (p c) γ ∧
      TransformsTo (Sum.elim grade newGrade) (row E ref offset K)
        (fun d => min (labels p y d) U)) ↔
    ∀ i, min (y i) (requiredCap K (p c) γ b) =
      min (extVisibilityReplace (p (ref i)) K (offset i)) (requiredCap K (p c) γ b) := by
  constructor
  · rintro ⟨U, hU, hUH, hbU, hr, ht⟩ i
    exact cap_eq_down (requiredCap_minimal hU hbU hr)
      (equations_of_transforms hc hgrade hnew hoff hU hUH ht i)
  · intro he
    exact ⟨requiredCap K (p c) γ b, requiredCap_visible _ _ _ _,
      requiredCap_le_old hH hb, bound_le_requiredCap _ _ _ _, requiredCap_receipt hH hb,
      transforms_of_equations hc hgrade hnew hoff hH hold
        (requiredCap_visible _ _ _ _) (requiredCap_le_old hH hb) he⟩

/-- The ambient value of a newly added owner need not be the old donor's label.
This version keeps those values independent and characterizes every missing scalar bound. -/
theorem exists_response_at_receipt_iff (hH : SelfVis K (p c))
    (hold : TransformsTo grade E (fun d => min (p d) (p c)))
    {V γ b : ExtOrd} (hV : SelfVis K V) :
    (∃ U, SelfVis K U ∧ U ≤ p c ∧ b ≤ U ∧ min U γ = min V γ ∧
      TransformsTo (Sum.elim grade newGrade) (row E ref offset K)
        (fun d => min (labels p y d) U)) ↔
    requiredCap K V γ b ≤ p c ∧ min b γ ≤ min V γ ∧
      ∀ i, min (y i) (requiredCap K V γ b) =
        min (extVisibilityReplace (p (ref i)) K (offset i)) (requiredCap K V γ b) := by
  constructor
  · rintro ⟨U, hU, hUH, hbU, hr, ht⟩
    have hCU := requiredCap_minimal hU hbU hr
    refine ⟨hCU.trans hUH, ?_, ?_⟩
    · rw [← hr]
      exact min_le_min_right γ hbU
    · intro i
      exact cap_eq_down hCU (equations_of_transforms hc hgrade hnew hoff hU hUH ht i)
  · rintro ⟨hCH, hr, he⟩
    exact ⟨requiredCap K V γ b, requiredCap_visible _ _ _ _, hCH,
      bound_le_requiredCap _ _ _ _, (requiredCap_receipt_iff hV).mpr hr,
      transforms_of_equations hc hgrade hnew hoff hH hold
        (requiredCap_visible _ _ _ _) hCH he⟩

end Row

end VaughtConjecture.Knight.OrbitCap

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.ReferenceOrbitCompletion
section _Consolidated_015

/-! # A fixed owned donor row with independently prescribed fresh labels

The source-only cutoff and the new diagonal are chosen before any new labels or caps.
All old and fresh labels are kept literally in the completed vector; only its new owner
value is chosen. Locality reads that vector at the actual owner's cap.

This is a row completion, not a respecting labelling of an enlarged scheme. In particular,
availability may demand a larger owner value than the least cap used here. Such a lower
bound must be supplied as `b`; it is not dropped by the construction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

namespace OrbitCap

variable {D I : Type*} {grade : D → ℕ} {newGrade : I → ℕ} {E : D → ExtOrd}
  {ref : I → D} {offset : I → ℕ} {K : ℕ} {p : D → ExtOrd} {y : I → ExtOrd} {c : D}

/-- At a fixed new owner, the owned row and its prefix have equivalent locality
for the chosen capped vector. The reverse direction uses literal restriction. -/
theorem owned_transforms_iff (hc : grade c = K) (hgrade : ∀ d, grade d ≤ K)
    (hnew : ∀ i, newGrade i ≤ K) {n : ℕ}
    (hcut : ∀ d, row E ref offset K d < ofOrd (Ordinal.omega0 * (n : Ordinal)))
    {U : ExtOrd} (hU : SelfVis K U) (hUH : U ≤ p c) :
    TransformsTo (FreeDiagonal.append (Sum.elim grade newGrade) K)
        (FreeDiagonal.append (row E ref offset K) (FreeDiagonal.source K n))
        (fun d => min (FreeDiagonal.append (labels p y) U d) U) ↔
      TransformsTo (Sum.elim grade newGrade) (row E ref offset K)
        (fun d => min (labels p y d) U) := by
  constructor
  · intro h
    exact h.reindex some
  · intro h
    let q : D ⊕ I → ExtOrd := fun d => min (labels p y d) U
    have howner : q (Sum.inl c) = U := min_eq_right hUH
    have hmax : ∀ d, Sum.elim grade newGrade d ≤ Sum.elim grade newGrade (Sum.inl c) := by
      intro d
      cases d with
      | inl d => simpa only [Sum.elim_inl, hc] using hgrade d
      | inr i => simpa only [Sum.elim_inl, Sum.elim_inr, hc] using hnew i
    have hh : TransformsTo (Sum.elim grade newGrade) (row E ref offset K)
        (fun d => min (q d) (q (Sum.inl c))) := by
      simpa only [howner, q, min_assoc, min_self] using h
    have hs := FreeDiagonal.transforms_append hmax
      (by change SelfVis (grade c) (q (Sum.inl c)); rw [hc, howner]; exact hU)
      hh hcut (hc.symm ▸ hU) (by rw [howner])
    change TransformsTo (FreeDiagonal.append (Sum.elim grade newGrade) (grade c))
      (FreeDiagonal.append (row E ref offset K) (FreeDiagonal.source (grade c) n))
      (FreeDiagonal.append (fun d => min (q d) (q (Sum.inl c))) U) at hs
    rw [hc] at hs
    convert hs using 1
    funext d
    cases d <;> simp only [FreeDiagonal.append, howner, q, min_assoc, min_self]

/-- Exact completion criterion at a genuine fresh diagonal, not a phantom cap.
The scalar test is necessary for all witnesses and sufficient by an explicit one. -/
theorem exists_owned_response_iff (hc : grade c = K) (hgrade : ∀ d, grade d ≤ K)
    (hnew : ∀ i, newGrade i ≤ K) (hoff : ∀ i, offset i ≤ K) {n : ℕ}
    (hcut : ∀ d, row E ref offset K d < ofOrd (Ordinal.omega0 * (n : Ordinal)))
    (hH : SelfVis K (p c))
    (hold : TransformsTo grade E (fun d => min (p d) (p c)))
    {V γ b : ExtOrd} (hV : SelfVis K V) :
    (∃ U, SelfVis K U ∧ U ≤ p c ∧ b ≤ U ∧ min U γ = min V γ ∧
      TransformsTo (FreeDiagonal.append (Sum.elim grade newGrade) K)
        (FreeDiagonal.append (row E ref offset K) (FreeDiagonal.source K n))
        (fun d => min (FreeDiagonal.append (labels p y) U d) U)) ↔
    requiredCap K V γ b ≤ p c ∧ min b γ ≤ min V γ ∧
      ∀ i, min (y i) (requiredCap K V γ b) =
        min (extVisibilityReplace (p (ref i)) K (offset i)) (requiredCap K V γ b) := by
  rw [← exists_response_at_receipt_iff hc hgrade hnew hoff hH hold hV]
  constructor <;> rintro ⟨U, hU, hUH, hbU, hr, ht⟩
  · exact ⟨U, hU, hUH, hbU, hr, (owned_transforms_iff hc hgrade hnew hcut hU hUH).mp ht⟩
  · exact ⟨U, hU, hUH, hbU, hr, (owned_transforms_iff hc hgrade hnew hcut hU hUH).mpr ht⟩

/-- If availability requires the old donor's full label, the minimal feasible
cap is that label. Lowering a controller cannot evade this requirement. -/
theorem requiredCap_of_domination {K : ℕ} {H γ : ExtOrd} (hH : SelfVis K H) :
    requiredCap K H γ H = H := by
  apply le_antisymm (requiredCap_le_old hH le_rfl)
  exact bound_le_requiredCap _ _ _ _

end OrbitCap

namespace ReferenceContext.FullController

variable {M : Type*} {α : LimitStage} {R : KnightRealization α M}
  {n : ℕ} {t : Fin n ↪ M} {reqs : List BlockRequest}
  {C : ReferenceContext R t reqs} (F : C.FullController)
  (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)

/-- A source-only choice for the actual reference row. Every later old input and
independent fresh prescription uses this same row and this same diagonal. -/
theorem exists_owned_completion_test (newGrade : Fin reqs.length → ℕ)
    (hgrade : ∀ i, newGrade i ≤ reqs[i.val].offset) :
    ∃ m : ℕ, 0 < m ∧
      (∀ d, IsCodedLabel C.N
        (FreeDiagonal.append (F.source hblocks) (FreeDiagonal.source C.N m) d)) ∧
      ∀ (p : F.Old → ExtOrd) (y : Fin reqs.length → ExtOrd),
        SelfVis C.N (p F.owner) →
        TransformsTo (fun d : F.Old => C.p₀.scheme.scheme.grade d.1)
          (C.p₀.scheme.rows.E F.cell) (fun d => min (p d) (p F.owner)) →
        ∀ V γ b, SelfVis C.N V →
          ((∃ U, SelfVis C.N U ∧ U ≤ p F.owner ∧ b ≤ U ∧ min U γ = min V γ ∧
            TransformsTo (FreeDiagonal.append
              (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade) C.N)
              (FreeDiagonal.append (F.source hblocks) (FreeDiagonal.source C.N m))
              (fun d => min (FreeDiagonal.append (Sum.elim p y) U d) U)) ↔
          OrbitCap.requiredCap C.N V γ b ≤ p F.owner ∧ min b γ ≤ min V γ ∧
            ∀ i, min (y i) (OrbitCap.requiredCap C.N V γ b) =
              min (extVisibilityReplace (p (F.reference hblocks i)) C.N reqs[i.val].offset)
                (OrbitCap.requiredCap C.N V γ b)) := by
  obtain ⟨m, hm, hcut⟩ := FreeDiagonal.exists_limit_above (F.source hblocks)
    (F.source_coded hblocks)
  refine ⟨m, hm, ?_, ?_⟩
  · rintro (_ | d)
    · exact FreeDiagonal.source_coded _ _
    · exact F.source_coded hblocks d
  · intro p y hp hloc V γ b hV
    exact OrbitCap.exists_owned_response_iff
      (grade := fun d : F.Old => C.p₀.scheme.scheme.grade d.1) (c := F.owner)
      (ref := F.reference hblocks) (offset := fun i => reqs[i.val].offset)
      F.grade_eq F.grade_le
      (fun i => (hgrade i).trans (C.offset_lt _ (List.getElem_mem i.isLt)).le)
      (fun i => (C.offset_lt _ (List.getElem_mem i.isLt)).le) hcut hp hloc hV

end ReferenceContext.FullController

end VaughtConjecture.Knight

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.ReferenceOrbitIncoming
section _Consolidated_016

/-! # Incoming finite-face transport for model-derived orbit columns

The actual old witness determines the order of the source blocks. Padding the
new row by one block provides room for a bottom-reflecting interpolation from
requested proper labels to those columns. No inverse transformation is assumed.
The old semantic rows are unchanged; the new row's inherited source entries are
padded, rather than left literal as in `ReferenceOrbitRow`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.ReferenceContext

open TypeTower StageType Transform Value ExtOrd VaughtConjecture.AmalgamationPlan

universe w
variable {M : Type w} {α : LimitStage} {R : KnightRealization α M}
  {n : ℕ} {t : Fin n ↪ M} {reqs : List BlockRequest}
  {C : ReferenceContext R t reqs}

namespace FullController

variable (F : C.FullController)
variable (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)

/-- The block is extracted from the actual reference source, not chosen from
the requested face's order type. -/
noncomputable def sourceBlock (i : Fin reqs.length) : ℕ :=
  (F.reference_source_code hblocks i).choose

theorem reference_sourceBlock (i : Fin reqs.length) :
    C.p₀.scheme.rows.E F.cell (F.reference hblocks i) =
      ofOrd (Ordinal.omega0 * F.sourceBlock hblocks i + C.repOff reqs[i.val].block) :=
  (F.reference_source_code hblocks i).choose_spec

theorem orbit_sourceBlock (i : Fin reqs.length) :
    F.orbitSource hblocks i =
      ofOrd (Ordinal.omega0 * F.sourceBlock hblocks i + reqs[i.val].offset) := by
  rw [orbitSource, F.reference_sourceBlock hblocks i,
    extVisibilityReplace_of_finitePart_lt
      (by simpa only [finitePart_mul_add] using C.rep_off_lt _ (List.getElem_mem i.isLt)),
    limitPart_mul_add]

/-- The existing witness reads the floor of every reference source as the
requested block floor. This is derived by its orbit clause at offset zero. -/
theorem sourceBlock_readback {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop C.N) τ)
    (hread : ∀ d : F.Old, τ (C.p₀.scheme.rows.E F.cell d) =
      min (C.p₀.label d.1) (C.p₀.label F.cell)) (i : Fin reqs.length) :
    τ (ofOrd (Ordinal.omega0 * F.sourceBlock hblocks i)) = ofOrd reqs[i.val].block := by
  have hr := List.getElem_mem i.isLt
  have hrep : τ (C.p₀.scheme.rows.E F.cell (F.reference hblocks i)) =
      ofOrd (reqs[i.val].block + C.repOff reqs[i.val].block) := by
    rw [hread]
    change min (C.p₀.label (C.repBase reqs[i.val].block)) (C.p₀.label F.cell) = _
    rw [min_eq_left ((C.rep_le_cap _ hr).trans F.dominates), C.rep_label _ hr]
  have hc := hτ.clause5 (C.p₀.scheme.rows.E F.cell (F.reference hblocks i)) C.N
    (by rw [gTop_of_le le_rfl]; exact le_top) 0 (Nat.zero_le _)
  rw [hrep, extVisibilityReplace_rep (hblocks _ hr) (C.rep_off_lt _ hr),
    Nat.cast_zero, add_zero] at hc
  rw [F.reference_sourceBlock hblocks i, extVisibilityReplace_of_finitePart_lt
    (by simpa only [finitePart_mul_add] using C.rep_off_lt _ hr),
    limitPart_mul_add, Nat.cast_zero, add_zero] at hc
  exact hc

theorem sourceBlock_strict (i j : Fin reqs.length)
    (h : reqs[i.val].block < reqs[j.val].block) :
    F.sourceBlock hblocks i < F.sourceBlock hblocks j := by
  obtain ⟨τ, hτ, _, hread⟩ := F.exists_exact_witness
  apply lt_of_not_ge
  intro hle
  have hs : ofOrd (Ordinal.omega0 * F.sourceBlock hblocks j) ≤
      ofOrd (Ordinal.omega0 * F.sourceBlock hblocks i) :=
    ofOrd_le_ofOrd.mpr (mul_le_mul_right (Nat.cast_le.mpr hle) _)
  have hh := hτ.mono hs
  rw [F.sourceBlock_readback hblocks hτ hread j,
    F.sourceBlock_readback hblocks hτ hread i, ofOrd_le_ofOrd] at hh
  exact (not_le_of_gt h) hh

theorem sourceBlock_equal (i j : Fin reqs.length)
    (h : reqs[i.val].block = reqs[j.val].block) :
    F.sourceBlock hblocks i = F.sourceBlock hblocks j := by
  have href : F.reference hblocks i = F.reference hblocks j :=
    Subtype.ext (congrArg C.repBase h)
  have hs := congrArg (C.p₀.scheme.rows.E F.cell) href
  rw [F.reference_sourceBlock hblocks i, F.reference_sourceBlock hblocks j] at hs
  exact_mod_cast (code_inj (ofOrd_inj.mp hs)).1

/-- The fixed source map uses the actual source blocks, each with one spare
initial block. It fixes bottom and preserves respect for the original face rows. -/
noncomputable def incomingMap : ExtOrd → ExtOrd :=
  FiniteOrbitEmbedding.interpolate C.N (fun i : Fin reqs.length => reqs[i.val].block)
    (fun i => Ordinal.omega0 * (F.sourceBlock hblocks i + 1 : ℕ))

theorem incomingMap_witness : Witness (gTop C.N) (F.incomingMap hblocks) :=
  FiniteOrbitEmbedding.interpolate_witness _ _ _ (fun _ => limitPart_omega0_mul _)

theorem incomingMap_reflects_bottom (x : ExtOrd) (hx : F.incomingMap hblocks x = ⊥) :
    x = ⊥ := FiniteOrbitEmbedding.interpolate_reflects_bottom _ _ _ x hx

/-- The map agrees with every padded orbit source at the requested offset. -/
theorem incomingMap_request (i : Fin reqs.length) :
    F.incomingMap hblocks (ofOrd reqs[i.val].value) =
      SourceBlockPadding.pad (F.orbitSource hblocks i) := by
  rw [F.orbit_sourceBlock hblocks i, SourceBlockPadding.pad_code]
  apply FiniteOrbitEmbedding.interpolate_at
  · intro j; exact hblocks _ (List.getElem_mem j.isLt)
  · intro j; exact limitPart_omega0_mul _
  · intro j k h
    exact (Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono
      (Nat.cast_lt.mpr (Nat.add_lt_add_right (F.sourceBlock_strict hblocks j k h) 1))
  · intro j k h
    rw [F.sourceBlock_equal hblocks j k h]
  · intro j _
    have hn : (1 : Ordinal.{0}) ≤ (F.sourceBlock hblocks j + 1 : ℕ) := by
      exact_mod_cast Nat.succ_le_succ (Nat.zero_le (F.sourceBlock hblocks j))
    simpa only [mul_one] using mul_le_mul_right hn Ordinal.omega0
  · exact (C.offset_lt _ (List.getElem_mem i.isLt)).le

/-- New-row sources, including its inherited columns, are padded together. -/
noncomputable def paddedSource (d : F.Old ⊕ Fin reqs.length) : ExtOrd :=
  SourceBlockPadding.pad (F.source hblocks d)

theorem paddedSource_coded (d : F.Old ⊕ Fin reqs.length) :
    IsCodedLabel C.N (F.paddedSource hblocks d) :=
  SourceBlockPadding.pad_coded (F.source_coded hblocks d)

/-- Padding retains the exact old and requested target readback. -/
theorem paddedSource_transformsTo (newGrade : Fin reqs.length → ℕ)
    (hgrade : ∀ i, newGrade i ≤ C.N) :
    TransformsTo (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade)
      (F.paddedSource hblocks) F.target :=
  SourceBlockPadding.transforms_padded_source (F.transformsTo hblocks newGrade hgrade)

/-- The padded old prefix still respects the literal inherited semantics. -/
theorem paddedSource_old_respects :
    RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell F.cell)
      (fun d => F.paddedSource hblocks (Sum.inl d)) :=
  SourceBlockPadding.pad_respects (F.source_old_respects hblocks) F.grade_le

/-- The bottom-source condition is automatic at an inherited mute occurrence:
actual old-row consistency, not the intended target's bottom label, supplies it. -/
theorem source_bot_of_inherited_diagonal_bot (d : F.Old)
    (hd : C.p₀.scheme.rows.E d.1 ⟨d.1, GradedLe.refl _⟩ = ⊥) :
    F.source hblocks (Sum.inl d) = ⊥ := by
  obtain ⟨g, σ, _, _, hb, _, _, he⟩ := (F.source_old_respects hblocks).locality d
  have hh := he ⟨d.1, GradedLe.refl _⟩
  change min (F.source hblocks (Sum.inl d)) (F.source hblocks (Sum.inl d)) =
    min (σ (C.p₀.scheme.rows.E d.1 ⟨d.1, GradedLe.refl _⟩)) (g _) at hh
  simpa only [min_self, hd, hb, min_bot_left] using hh

/-- Incoming-face closure for any occurrence-indexed requested labelling,
including bottom occurrences. The indexing does not identify cells. -/
theorem incoming_face_respects
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ}
    (occ : D.below BJ → Option (Fin reqs.length))
    (hgrade : ∀ d : D.below BJ, D.grade d.1 ≤ C.N)
    (hr : RespectsSemanticsBelow sem BJ
      (fun d => (occ d).elim ⊥ (fun i => ofOrd reqs[i.val].value))) :
    RespectsSemanticsBelow sem BJ
      (fun d => (occ d).elim ⊥ (fun i => SourceBlockPadding.pad (F.orbitSource hblocks i))) := by
  have hm := FiniteOrbitEmbedding.map_respects hr hgrade
    (F.incomingMap_witness hblocks) (F.incomingMap_reflects_bottom hblocks)
  have he : (fun d => F.incomingMap hblocks
      ((occ d).elim ⊥ (fun i => ofOrd reqs[i.val].value))) =
      (fun d => (occ d).elim ⊥ (fun i => SourceBlockPadding.pad (F.orbitSource hblocks i))) := by
    funext d
    cases occ d with
    | none => exact (F.incomingMap_witness hblocks).bot
    | some i => exact F.incomingMap_request hblocks i
  rw [he] at hm
  exact hm

private theorem sources_equal_at_invisible_output
    {K : ℕ} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop K) τ)
    {a b t : Ordinal.{0}} (ha : τ (ofOrd a) = ofOrd t) (hb : τ (ofOrd b) = ofOrd t)
    (ht : finitePart t < K) : a = b := by
  have hcomm : ∀ x i, i ≤ K →
      τ (extVisibilityReplace x K i) = extVisibilityReplace (τ x) K i :=
    fun x i hi => hτ.clause5 x K (by rw [gTop_of_le le_rfl]; exact le_top) i hi
  have hnv : ¬ SelfVis K (ofOrd t) := by
    rw [selfVis_ofOrd_iff]; exact not_le_of_gt ht
  have hblock : limitPart a = limitPart b := by
    rcases lt_trichotomy (limitPart a) (limitPart b) with h | h | h
    · have hv := selfVis_of_equal_images_separated_blocks hτ.mono
        (fun x => hcomm x K le_rfl) h (ha.trans hb.symm)
      exact False.elim (hnv (ha ▸ hv))
    · exact h
    · have hv := selfVis_of_equal_images_separated_blocks hτ.mono
        (fun x => hcomm x K le_rfl) h (hb.trans ha.symm)
      exact False.elim (hnv (hb ▸ hv))
  have hfa := finitePart_eq_of_nonvisible_image hcomm ha ht
  have hfb := finitePart_eq_of_nonvisible_image hcomm hb ht
  rw [← decomposition a, ← decomposition b, hblock, hfa, hfb]

/-- At a proper requested value, overlap source agreement is forced by the
actual witness. It is not an extra source-equality assumption. -/
theorem source_eq_orbit_of_target (d : F.Old ⊕ Fin reqs.length) (i : Fin reqs.length)
    (hd : F.target d = ofOrd reqs[i.val].value) :
    F.source hblocks d = F.orbitSource hblocks i := by
  obtain ⟨τ, hτ, _, hread⟩ := F.exists_exact_witness
  have htarget : ∀ e, τ (F.source hblocks e) = F.target e := by
    intro e
    cases e with
    | inl e => exact hread e
    | inr j => exact F.orbit_readback hblocks hτ hread j
  have ha := (htarget d).trans hd
  have hb := F.orbit_readback hblocks hτ hread i
  obtain ⟨b, hsrc⟩ := F.orbitSource_code hblocks i
  rcases F.source_coded hblocks d with hbot | ⟨a, j, _, hsrc'⟩
  · rw [hbot, hτ.bot] at ha
    exact False.elim (ofOrd_ne_bot _ ha.symm)
  · have ht : finitePart reqs[i.val].value < C.N := by
      have hf := finitePart_limitPart_add_nat reqs[i.val].block reqs[i.val].offset
      rw [hblocks _ (List.getElem_mem i.isLt)] at hf
      exact hf ▸ C.offset_lt _ (List.getElem_mem i.isLt)
    rw [hsrc', hsrc, ofOrd_inj]
    exact sources_equal_at_invisible_output hτ (hsrc' ▸ ha) (hsrc ▸ hb) ht

/-- An actual incoming face can use both old and new occurrences. Proper labels
need target agreement only: the previous lemma supplies their source agreement.
Bottom occurrences must really be bottom in the source row; witness collapse
alone would not establish this. -/
theorem incoming_actual_respects
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ}
    (r : D.below BJ → ExtOrd) (occ : D.below BJ → F.Old ⊕ Fin reqs.length)
    (hgrade : ∀ d : D.below BJ, D.grade d.1 ≤ C.N)
    (hr : RespectsSemanticsBelow sem BJ r)
    (hcover : ∀ d, (r d = ⊥ ∧ F.source hblocks (occ d) = ⊥) ∨
      ∃ i : Fin reqs.length, r d = ofOrd reqs[i.val].value ∧ F.target (occ d) = r d) :
    RespectsSemanticsBelow sem BJ (fun d => F.paddedSource hblocks (occ d)) := by
  have hm := FiniteOrbitEmbedding.map_respects hr hgrade
    (F.incomingMap_witness hblocks) (F.incomingMap_reflects_bottom hblocks)
  have he : (fun d => F.incomingMap hblocks (r d)) =
      (fun d => F.paddedSource hblocks (occ d)) := by
    funext d
    rcases hcover d with ⟨hb, hs⟩ | ⟨i, hi, ht⟩
    · rw [hb, (F.incomingMap_witness hblocks).bot, paddedSource, hs,
        SourceBlockPadding.pad_bot]
    · rw [hi, F.incomingMap_request hblocks i, paddedSource,
        F.source_eq_orbit_of_target hblocks (occ d) i (ht.trans hi)]
  rw [he] at hm
  exact hm

/-- The same padded sources still serve every canonical row retuning. This is
not arbitrary-profile or whole-domain bountifulness. -/
theorem paddedSource_retuned (newGrade : Fin reqs.length → ℕ)
    (hgrade : ∀ i, newGrade i ≤ C.N) (p : F.Old → ExtOrd)
    (hvis : SelfVis C.N (p F.owner))
    (hloc : TransformsTo (fun d : F.Old => C.p₀.scheme.scheme.grade d.1)
      (C.p₀.scheme.rows.E F.cell) (fun d => min (p d) (p F.owner))) :
    TransformsTo (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade)
      (F.paddedSource hblocks) (F.retunedTarget hblocks p) :=
  SourceBlockPadding.transforms_padded_source
    (F.retunedTarget_transformsTo hblocks newGrade hgrade p hvis hloc)

/-- Padding includes the genuinely fresh owner's diagonal. -/
noncomputable def paddedOwnedSource (b : ℕ) (d : Option (F.Old ⊕ Fin reqs.length)) : ExtOrd :=
  SourceBlockPadding.pad
    (FreeDiagonal.append (F.source hblocks) (FreeDiagonal.source C.N b) d)

theorem paddedOwnedSource_none (b : ℕ) :
    F.paddedOwnedSource hblocks b none = FreeDiagonal.source C.N (b + 1) :=
  SourceBlockPadding.pad_code b C.N

theorem paddedOwnedSource_some (b : ℕ) (d : F.Old ⊕ Fin reqs.length) :
    F.paddedOwnedSource hblocks b (some d) = F.paddedSource hblocks d := rfl

/-- The already constructed fixed free diagonal remains available after padding,
before any later retuning or choice of the new owner's high label. -/
theorem exists_padded_owned_row (newGrade : Fin reqs.length → ℕ)
    (hgrade : ∀ i, newGrade i ≤ reqs[i.val].offset) :
    ∃ b : ℕ, 0 < b ∧
      (∀ d, IsCodedLabel C.N (F.paddedOwnedSource hblocks b d)) ∧
      (∀ d, SelfVis
        (FreeDiagonal.append
          (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade) C.N d)
        (F.paddedOwnedSource hblocks b d)) ∧
      ∀ (p : F.Old → ExtOrd), SelfVis C.N (p F.owner) →
        TransformsTo (fun d : F.Old => C.p₀.scheme.scheme.grade d.1)
          (C.p₀.scheme.rows.E F.cell) (fun d => min (p d) (p F.owner)) →
        ∀ U, SelfVis C.N U → p F.owner ≤ U →
          TransformsTo
            (FreeDiagonal.append
              (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade) C.N)
            (F.paddedOwnedSource hblocks b)
            (FreeDiagonal.append (F.retunedTarget hblocks p) U) := by
  obtain ⟨b, hb, _, hcode, ho, hserve⟩ := F.exists_fixed_owned_row hblocks newGrade hgrade
  refine ⟨b, hb, fun d => SourceBlockPadding.pad_coded (hcode d), ?_, ?_⟩
  · intro d
    change extVisibilityReplace (SourceBlockPadding.pad _) _ _ = SourceBlockPadding.pad _
    rw [← SourceBlockPadding.pad_comm, ho d]
  · intro p hp hloc U hU hle
    exact SourceBlockPadding.transforms_padded_source (hserve p hp hloc U hU hle)

/-- Universal response readback is retained, not merely the intended display:
every faithful response at the fresh owner still has the requested finite labels. -/
theorem padded_owned_forced_readback (b : ℕ) (newGrade : Fin reqs.length → ℕ)
    (hgrade : ∀ i, newGrade i ≤ C.N)
    (q : Option (F.Old ⊕ Fin reqs.length) → ExtOrd)
    (hvis : SelfVis C.N (q none))
    (hloc : TransformsTo
      (FreeDiagonal.append
        (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade) C.N)
      (F.paddedOwnedSource hblocks b) (fun d => min (q d) (q none)))
    (hcap : C.p₀.label C.capBase ≤ q none)
    (href : ∀ i, q (some (Sum.inl (F.reference hblocks i))) =
      C.p₀.label (C.repBase reqs[i.val].block)) (i : Fin reqs.length) :
    q (some (Sum.inr i)) = ofOrd reqs[i.val].value :=
  F.owned_forced_readback hblocks b newGrade hgrade q hvis
    (SourceBlockPadding.transforms_padded_source_iff.mp hloc) hcap href i

end FullController

end VaughtConjecture.Knight.ReferenceContext

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.RelativePrefixEncoding
section _Consolidated_017

/-! # Encoding a prescribed face without moving its low prefix

Keep labels at or below a visible cap literally, and put the remaining labels in
a canonically encoded tail above reserved source blocks. This is a faithful,
bottom-reflecting map, not a pointwise patch of unrelated lawful labellings.
Only the new high labels enter the inventory. Its size and the required source
alphabet are explicit; room in an already fixed tower is not automatic.

The decoder-tail construction recovers the original prescribed labels when its
old shifter fixes this prefix. That hypothesis is a genuine restriction, not a
normal form for arbitrary ambient witnesses. The encoder itself constructs no
extension; the final transport lemma consumes a lawful coded lift.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.RelativePrefixEncoding

open Transform Value ExtOrd SharpWitnessComposition SourceBlockPadding

private theorem tail_witness (S : Finset Ordinal.{0}) (K b : ℕ) :
    Witness (gTop K) (PaddedSourceDecoder.encode S K b) := by
  induction b with
  | zero => exact (isStepShifter_canonicalNormalizer (S := S) (K := K)).normalizedWitness
  | succ b ih =>
    exact ih.comp_of_bottom_reflecting (pad_step K).normalizedWitness le_rfl
      pad_reflects_bottom

private theorem tail_reflects_bottom {S : Finset Ordinal.{0}} {K b : ℕ}
    (h0 : (0 : Ordinal.{0}) ∈ S) (y : ExtOrd)
    (hy : PaddedSourceDecoder.encode S K b y = ⊥) : y = ⊥ := by
  have h := congrArg (PaddedSourceDecoder.release b) hy
  rw [PaddedSourceDecoder.encode, PaddedSourceDecoder.release_reserve,
    PaddedSourceDecoder.release_bot] at h
  exact canonicalNormalizer_reflects_bottom_of_zero_mem h0 y h

private theorem tail_ge_floor {S : Finset Ordinal.{0}} {K b : ℕ}
    (h0 : (0 : Ordinal.{0}) ∈ S) {y : ExtOrd} (hy : y ≠ ⊥) :
    ofOrd (Ordinal.omega0 * b) ≤ PaddedSourceDecoder.encode S K b y := by
  by_contra hn
  have h := PaddedSourceDecoder.release_eq_bot_of_lt (not_le.mp hn)
  rw [PaddedSourceDecoder.encode, PaddedSourceDecoder.release_reserve] at h
  exact hy (canonicalNormalizer_reflects_bottom_of_zero_mem h0 y h)

/-- The closed low prefix is literal; only values strictly above the cap are coded. -/
noncomputable def encode (S : Finset Ordinal.{0}) (K b : ℕ) (γ : ExtOrd) :
    ExtOrd → ExtOrd := prefixSplice γ id (PaddedSourceDecoder.encode S K b)

theorem encode_of_le {S : Finset Ordinal.{0}} {K b : ℕ} {γ y : ExtOrd}
    (hy : y ≤ γ) : encode S K b γ y = y := prefixSplice_of_le hy

theorem encode_of_gt {S : Finset Ordinal.{0}} {K b : ℕ} {γ y : ExtOrd}
    (hy : γ < y) : encode S K b γ y = PaddedSourceDecoder.encode S K b y :=
  prefixSplice_of_gt hy

@[simp] theorem encode_bot (S : Finset Ordinal.{0}) (K b : ℕ) (γ : ExtOrd) :
    encode S K b γ ⊥ = ⊥ := encode_of_le bot_le

/-- Inserting zero prevents the tail encoder from killing a nonbottom label. -/
theorem encode_reflects_bottom {S : Finset Ordinal.{0}} {K b : ℕ} {γ : ExtOrd}
    (h0 : (0 : Ordinal.{0}) ∈ S) (y : ExtOrd) (hy : encode S K b γ y = ⊥) : y = ⊥ := by
  by_cases h : y ≤ γ
  · rwa [encode_of_le h] at hy
  · rw [encode_of_gt (not_le.mp h)] at hy
    exact tail_reflects_bottom h0 y hy

/-- The jump to the tail is lawful because the cut is visible and the tail lies
strictly above it. Above the grade bound, bottom reflection discharges clause 5. -/
theorem encode_witness {S : Finset Ordinal.{0}} {K b : ℕ} {γ : ExtOrd}
    (h0 : (0 : Ordinal.{0}) ∈ S) (hγ : SelfVis K γ)
    (hroom : γ < ofOrd (Ordinal.omega0 * b)) :
    Witness (gTop K) (encode S K b γ) where
  anti := (witness_id K).anti
  vis := (witness_id K).vis
  bot := encode_bot S K b γ
  mono := by
    intro x y hxy
    by_cases hx : x ≤ γ <;> by_cases hy : y ≤ γ
    · rw [encode_of_le hx, encode_of_le hy]; exact hxy
    · rw [encode_of_le hx, encode_of_gt (not_le.mp hy)]
      exact hx.trans (hroom.le.trans (tail_ge_floor h0
        (ne_of_gt (bot_le.trans_lt (not_le.mp hy)))))
    · exact False.elim (hx (hxy.trans hy))
    · rw [encode_of_gt (not_le.mp hx), encode_of_gt (not_le.mp hy)]
      exact (tail_witness S K b).mono hxy
  clause5 := by
    intro x k hact i hi
    by_cases hk : k ≤ K
    · by_cases hx : x ≤ γ
      · rw [encode_of_le hx,
          encode_of_le ((replace_le_visible_cut_iff hγ hk hi).mpr hx)]
      · rw [encode_of_gt (not_le.mp hx),
          encode_of_gt (replace_gt_visible_cut hγ hk (not_le.mp hx))]
        exact (tail_witness S K b).clause5 x k
          (by rw [gTop_of_le hk]; exact le_top) i hi
    · have hz : encode S K b γ x = ⊥ := by
        rwa [gTop_of_gt (not_le.mp hk), le_bot_iff] at hact
      rw [encode_reflects_bottom h0 x hz, extVisibilityReplace_bot,
        encode_bot, extVisibilityReplace_bot]

/-- Every old cap equation survives, including bottom and a value equal to the cut. -/
theorem encode_cap {S : Finset Ordinal.{0}} {K b : ℕ} {γ y : ExtOrd}
    (h0 : (0 : Ordinal.{0}) ∈ S) (hroom : γ < ofOrd (Ordinal.omega0 * b)) :
    min (encode S K b γ y) γ = min y γ := by
  by_cases hy : y ≤ γ
  · rw [encode_of_le hy]
  · have hgt := not_le.mp hy
    rw [encode_of_gt hgt, min_eq_right hgt.le,
      min_eq_right (hroom.le.trans (tail_ge_floor h0 (ne_of_gt (bot_le.trans_lt hgt))))]

/-- The original rows remain fixed; the new prescribed labelling is actually lawful. -/
theorem encode_respects
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ} {p : D.below BJ → ExtOrd}
    {S : Finset Ordinal.{0}} {K b : ℕ} {γ : ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p)
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (h0 : (0 : Ordinal.{0}) ∈ S) (hγ : SelfVis K γ)
    (hroom : γ < ofOrd (Ordinal.omega0 * b)) :
    RespectsSemanticsBelow sem BJ (fun d => encode S K b γ (p d)) := by
  apply (map_respects_iff_rowBlockBottom hp hK
    (boundedMap_of_witness (encode_witness h0 hγ hroom))).mpr
  apply rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects hp)
  intro d
  exact ⟨encode_reflects_bottom h0 _, fun h => by rw [h, encode_bot]⟩

/-- Only an identity low prefix is assumed here; a general ambient shifter need
not admit this form. Above the cap, decoding is exact even at literal top. -/
theorem decode_encode {S : Finset Ordinal.{0}} {K b : ℕ} {σ : ExtOrd → ExtOrd}
    {γ y : ExtOrd} (hroom : γ < ofOrd (Ordinal.omega0 * b))
    (hprefix : ∀ x, x ≤ γ → σ x = x)
    (hy : y = ⊥ ∨ y = ⊤ ∨ ∃ α ∈ S, y = ofOrd α) :
    PaddedSourceDecoder.extend S K b σ γ (encode S K b γ y) = y := by
  by_cases h : y ≤ γ
  · rw [encode_of_le h, PaddedSourceDecoder.extend_before S (h.trans_lt hroom),
      hprefix y h, min_eq_left h]
  · rw [encode_of_gt (not_le.mp h)]
    exact PaddedSourceDecoder.extend_encode S hy (not_le.mp h).le

section FiniteInventory

variable {X : Type*} [Fintype X]

open Classical in
/-- High occurrences are retained individually when counting the budget. -/
noncomputable def highCells (p : X → ExtOrd) (γ : ExtOrd) : Finset X :=
  Finset.univ.filter (fun d => γ < p d)

open Classical in
/-- Only high proper values need tracking; zero guarantees bottom reflection. -/
noncomputable def inventory (p : X → ExtOrd) (γ : ExtOrd) : Finset Ordinal.{0} :=
  insert 0 ((highCells p γ).image (fun d => ordOf (p d)))

theorem zero_mem_inventory (p : X → ExtOrd) (γ : ExtOrd) :
    (0 : Ordinal.{0}) ∈ inventory p γ := by
  classical
  exact Finset.mem_insert_self _ _

/-- This bound counts occurrences, not distinct source indices. Duplicate values
can save room, but are never needed for the bound. -/
theorem inventory_card_le (p : X → ExtOrd) (γ : ExtOrd) :
    (inventory p γ).card ≤ (highCells p γ).card + 1 := by
  classical
  exact (Finset.card_insert_le _ _).trans
    (Nat.add_le_add_right (Finset.card_image_le) 1)

theorem tracked_high (p : X → ExtOrd) (γ : ExtOrd) (d : X) (hd : γ < p d) :
    p d = ⊥ ∨ p d = ⊤ ∨ ∃ α ∈ inventory p γ, p d = ofOrd α := by
  classical
  rcases ExtOrd.cases (p d) with h | h | ⟨α, h⟩
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · refine Or.inr (Or.inr ⟨α, Finset.mem_insert_of_mem ?_, h⟩)
    exact Finset.mem_image.mpr ⟨d, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩,
      by rw [h, ordOf_ofOrd]⟩

/-- The complete face decodes, although its low ordinal values were not put in
the new inventory. -/
theorem decode_face (p : X → ExtOrd) {K b : ℕ} {γ : ExtOrd}
    {σ : ExtOrd → ExtOrd} (hroom : γ < ofOrd (Ordinal.omega0 * b))
    (hprefix : ∀ x, x ≤ γ → σ x = x) (d : X) :
    PaddedSourceDecoder.extend (inventory p γ) K b σ γ
      (encode (inventory p γ) K b γ (p d)) = p d := by
  by_cases hd : p d ≤ γ
  · rw [encode_of_le hd, PaddedSourceDecoder.extend_before _ (hd.trans_lt hroom),
      hprefix _ hd, min_eq_left hd]
  · exact decode_encode hroom hprefix (tracked_high p γ d (not_le.mp hd))

/-- A fixed alphabet suffices only under the displayed room bound and coded-low
input condition. This does not resize a previously fixed tower. -/
theorem encode_face_mem (p : X → ExtOrd) {K b t : ℕ} {γ : ExtOrd}
    (hlow : ∀ d, p d ≤ γ → p d ∈ ExtOrd.codedAlphabet t K)
    (hbudget : (highCells p γ).card + 1 + b ≤ t) (d : X) :
    encode (inventory p γ) K b γ (p d) ∈ ExtOrd.codedAlphabet t K := by
  by_cases hd : p d ≤ γ
  · rw [encode_of_le hd]; exact hlow d hd
  · rw [encode_of_gt (not_le.mp hd)]
    rcases mem_codedAlphabet_iff.mp (PaddedSourceDecoder.encode_mem (inventory p γ) K b
      (p d)) with hb | ⟨u, j, hu, hj, he⟩
    · exact mem_codedAlphabet_iff.mpr (Or.inl hb)
    · exact mem_codedAlphabet_iff.mpr (Or.inr ⟨u, j,
        hu.trans ((Nat.add_le_add_right (inventory_card_le p γ) b).trans hbudget), hj, he⟩)

/-- Decode a lawful coded lift produced independently. Every ambient cap is
preserved by construction, so the positive-cap transport proves lawfulness of
the decoded lift. A coded lift is still an input to this generic lemma. -/
theorem decode_lift
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ} {r q : D.below BJ → ExtOrd}
    (p : X → ExtOrd) (incl : X → D.below BJ) {K b : ℕ} {γ : ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) (hq : RespectsSemanticsBelow sem BJ q)
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (hγ : SelfVis K γ) (hγb : γ ≠ ⊥) (hroom : γ < ofOrd (Ordinal.omega0 * b))
    (hcap : ∀ d, min (r d) γ = min (q d) γ)
    (hlit : ∀ d, r (incl d) = encode (inventory p γ) K b γ (p d)) :
    ∃ q' : D.below BJ → ExtOrd, RespectsSemanticsBelow sem BJ q' ∧
      (∀ d, q' (incl d) = p d) ∧ ∀ d, min (q' d) γ = min (q d) γ := by
  let τ := PaddedSourceDecoder.extend (inventory p γ) K b id γ
  have hτ : Witness (gTop K) τ :=
    PaddedSourceDecoder.extend_witness _ (witness_id K) hγ
  have hag d : min (τ (r d)) γ = min (q d) γ :=
    (PaddedSourceDecoder.extend_cap_agreement _ (witness_id K) hγ hroom le_rfl
      (show min (r d) γ = min (q d) γ from hcap d))
  refine ⟨fun d => τ (r d),
    map_respects_of_positive_cap_agreement hr hq hK (boundedMap_of_witness hτ) hγb hag,
    ?_, hag⟩
  intro d
  change PaddedSourceDecoder.extend (inventory p γ) K b id γ (r (incl d)) = p d
  rw [hlit d]
  exact decode_face p hroom (fun _ _ => rfl) d

end FiniteInventory

end VaughtConjecture.Knight.RelativePrefixEncoding

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.AlignedCutJoin
section _Consolidated_018

/-! # A lawful two-input paste at aligned cuts

Keep the old source labelling below a source cut, and attach a coded tail only
where the prescribed output exceeds a separate output cap. Raised outputs must
come from old sources at or above the source cut. Under this explicit alignment,
the paste respects the unchanged semantics. Locality is proved by bounded
commutation and repair on the actual source blocks; availability may use either
input's witnesses. No general closure under pointwise maximum is asserted.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.AlignedCutJoin

open Transform Value ExtOrd SharpWitnessComposition

/-- Bounded commutation is closed under pointwise maximum. The above-grade
bottom clause of a faithful witness is deliberately not asserted here. -/
theorem bounded_max {K : ℕ} {f g : ExtOrd → ExtOrd}
    (hf : BoundedMap K f) (hg : BoundedMap K g) :
    BoundedMap K (fun x => max (f x) (g x)) where
  bot := by rw [hf.bot, hg.bot, max_self]
  mono := fun _ _ h => max_le_max (hf.mono h) (hg.mono h)
  comm x k i hk hi := by
    have hm : Monotone (fun y => extVisibilityReplace y k i) := fun _ _ h => evr_mono h hi
    rw [hf.comm x k i hk hi, hg.comm x k i hk hi, hm.map_max]

/-- A scalar tail gated at a visible output cap. It need not be faithful above
the grade bound, so its consumer repairs actual source blocks instead. -/
noncomputable def above (γ : ExtOrd) (f : ExtOrd → ExtOrd) (y : ExtOrd) : ExtOrd :=
  if y ≤ γ then ⊥ else f y

theorem above_of_le {γ y : ExtOrd} {f : ExtOrd → ExtOrd} (hy : y ≤ γ) :
    above γ f y = ⊥ := ite_eq_left hy

theorem above_of_gt {γ y : ExtOrd} {f : ExtOrd → ExtOrd} (hy : γ < y) :
    above γ f y = f y := ite_eq_right (not_le.mpr hy)

theorem above_bounded {K : ℕ} {γ : ExtOrd} {f : ExtOrd → ExtOrd}
    (hf : BoundedMap K f) (hγ : SelfVis K γ) : BoundedMap K (above γ f) where
  bot := above_of_le bot_le
  mono := by
    intro x y hxy
    by_cases hx : x ≤ γ
    · rw [above_of_le hx]; exact bot_le
    · have hy : γ < y := (not_le.mp hx).trans_le hxy
      rw [above_of_gt (not_le.mp hx), above_of_gt hy]
      exact hf.mono hxy
  comm x k i hk hi := by
    by_cases hx : x ≤ γ
    · rw [above_of_le hx, above_of_le ((replace_le_visible_cut_iff hγ hk hi).mpr hx),
        extVisibilityReplace_bot]
    · rw [above_of_gt (not_le.mp hx),
        above_of_gt (replace_gt_visible_cut hγ hk (not_le.mp hx))]
      exact hf.comm x k i hk hi

/-- The old source prefix and the new output tail are separate inputs. -/
noncomputable def paste {X : Type*} (s p : X → ExtOrd) (a : ExtOrd)
    (v : ExtOrd → ExtOrd) (d : X) : ExtOrd := max (min (s d) a) (v (p d))

section Scalar

variable {X : Type*} {s p : X → ExtOrd} {a γ : ExtOrd} {v : ExtOrd → ExtOrd}
  (hlow : ∀ d, p d ≤ γ → v (p d) = ⊥)
  (hhigh : ∀ d, γ < p d → a < v (p d))
  (halign : ∀ d, γ < p d → a ≤ s d)

include hlow in
theorem paste_of_le (d : X) (hd : p d ≤ γ) : paste s p a v d = min (s d) a := by
  rw [paste, hlow d hd, max_bot_right]

include hhigh in
theorem paste_of_gt (d : X) (hd : γ < p d) : paste s p a v d = v (p d) := by
  exact max_eq_right ((min_le_right _ _).trans (hhigh d hd).le)

include hlow hhigh halign in
/-- Every old source cut is preserved, even when the old output witness
identifies distinct source values. -/
theorem paste_cap (d : X) : min (paste s p a v d) a = min (s d) a := by
  by_cases hd : p d ≤ γ
  · rw [paste_of_le hlow d hd, min_assoc, min_self]
  · have hgt := not_le.mp hd
    rw [paste_of_gt hhigh d hgt, min_eq_right (hhigh d hgt).le,
      min_eq_right (halign d hgt)]

include hlow hhigh halign in
/-- This lattice identity is where the alignment hypothesis is used. It
identifies the actual capped target at every controller, not just global caps. -/
theorem paste_read (hv : Monotone v) (d c : X) :
    max (min (min (s d) (s c)) a) (v (min (p d) (p c))) =
      min (paste s p a v d) (paste s p a v c) := by
  rw [hv.map_min]
  by_cases hd : p d ≤ γ <;> by_cases hc : p c ≤ γ
  · rw [hlow d hd, hlow c hc, min_self, max_bot_right,
      paste_of_le hlow d hd, paste_of_le hlow c hc]
    simpa only [min_self] using (min_min_min_comm (s d) a (s c) a).symm
  · have hc' := not_le.mp hc
    rw [hlow d hd, min_bot_left, max_bot_right,
      paste_of_le hlow d hd, paste_of_gt hhigh c hc',
      min_eq_left ((min_le_right _ _).trans (hhigh c hc').le),
      min_assoc, min_eq_right (halign c hc')]
  · have hd' := not_le.mp hd
    rw [hlow c hc, min_bot_right, max_bot_right,
      paste_of_gt hhigh d hd', paste_of_le hlow c hc,
      min_eq_right ((min_le_right _ _).trans (hhigh d hd').le)]
    rw [min_comm (s d) (s c), min_assoc, min_eq_right (halign d hd')]
  · have hd' := not_le.mp hd
    have hc' := not_le.mp hc
    rw [paste_of_gt hhigh d hd', paste_of_gt hhigh c hc']
    exact max_eq_right ((min_le_right _ _).trans
      (le_min (hhigh d hd').le (hhigh c hc').le))

end Scalar

section Scheme

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ}

/-- Convert bounded read equations into an actual faithful locality using
only the block-bottom condition at the controller's actual source occurrences. -/
theorem locality_of_bounded_read {q : D.below BJ → ExtOrd}
    (hb : RowBlockBottom sem BJ q) (c : D.below BJ) {f : ExtOrd → ExtOrd}
    (hf : BoundedMap (D.grade c.1) f)
    (hread : ∀ d, f (sem.E c.1 d) = min (q (CellScheme.below.incl c d)) (q c)) :
    TransformsTo (fun d : D.below (D.cell c.1) => D.grade d.1) (sem.E c.1)
      (fun d => min (q (CellScheme.below.incl c d)) (q c)) := by
  classical
  let _ := Fintype.ofFinite (D.below (D.cell c.1))
  let sources := Finset.univ.image (sem.E c.1)
  have hbs : BlockBottom sources f := by
    intro x hx y hy hxy hz
    obtain ⟨d, _, rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨e, _, rfl⟩ := Finset.mem_image.mp hy
    rw [hread d] at hz
    rw [hread e]
    exact hb c d e hxy hz
  obtain ⟨τ, hτ, hr⟩ := (hf.interpolate_iff_source_blocks sources).mpr hbs
  apply hτ.transformsTo
  intro d
  have hd : D.grade d.1 ≤ D.grade c.1 := d.2.2
  rw [gTop_of_le hd, min_top_right,
    hr _ (Finset.mem_image.mpr ⟨d, Finset.mem_univ _, rfl⟩), hread d]

/-- The pasted labelling is lawful on the original scheme. No shared
availability selector, injective decoder, or pre-existing completion is assumed. -/
theorem paste_respects {s p : D.below BJ → ExtOrd} {K : ℕ} {a γ : ExtOrd}
    {v : ExtOrd → ExtOrd}
    (hs : RespectsSemanticsBelow sem BJ s) (hp : RespectsSemanticsBelow sem BJ p)
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (ha : SelfVis K a) (hab : a ≠ ⊥) (hv : BoundedMap K v)
    (hlow : ∀ d, p d ≤ γ → v (p d) = ⊥)
    (hhigh : ∀ d, γ < p d → a < v (p d))
    (halign : ∀ d, γ < p d → a ≤ s d) :
    RespectsSemanticsBelow sem BJ (paste s p a v) := by
  have hbottom : RowBlockBottom sem BJ (paste s p a v) :=
    rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects hs)
      (bottom_pattern_of_cap_agreement hab (paste_cap hlow hhigh halign))
  obtain ⟨Cs⟩ := exists_localCharts hs
  obtain ⟨Cp⟩ := exists_localCharts hp
  refine ⟨?_, ?_, ?_⟩
  · intro d
    have hpv : SelfVis (D.grade d.1) (v (p d)) := by
      have h := hv.comm (p d) (D.grade d.1) (D.grade d.1) (hK d) le_rfl
      rw [← hp.orderly d] at h
      exact h.symm
    exact (selfVis_max (selfVis_min (hs.orderly d).symm (ha.mono (hK d))) hpv).symm
  · intro c
    apply locality_of_bounded_read hbottom c
      (bounded_max (boundedMap_of_witness
        (FreeDiagonal.clip_witness (Cs.witness c) (ha.mono (hK c))))
        (hv.comp_witness (Cp.witness c) (hK c)))
    intro d
    change max (min (Cs.shift c (sem.E c.1 d)) a) (v (Cp.shift c (sem.E c.1 d))) = _
    rw [Cs.read c d, Cp.read c d]
    exact paste_read hlow hhigh halign hv.mono _ _
  · intro d c hscope hgrade
    by_cases h : v (p d) ≤ min (s d) a
    · obtain ⟨e, he, hde⟩ := hs.availability d c hscope hgrade
      refine ⟨e, he, ?_⟩
      change max (min (s d) a) (v (p d)) ≤ max (min (s e) a) (v (p e))
      rw [max_eq_left h]
      exact (min_le_min hde le_rfl).trans (le_max_left _ _)
    · obtain ⟨e, he, hde⟩ := hp.availability d c hscope hgrade
      refine ⟨e, he, ?_⟩
      change max (min (s d) a) (v (p d)) ≤ max (min (s e) a) (v (p e))
      rw [max_eq_right (not_le.mp h).le]
      exact (hv.mono hde).trans (le_max_right _ _)

end Scheme

end VaughtConjecture.Knight.AlignedCutJoin

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.AlignedCutEncoding
section _Consolidated_019

/-! # Encoding above a source cut without inverting the ambient witness

The low codes come from the old lawful source labelling, not from an inverse of
its shifter. Only prescribed outputs above the external cap get new tail codes.
The aligned paste is lawful and decodes literally. The source cut and the output
cap may differ; the latter need not belong to the source alphabet. Existence of
an aligned cut and room in a fixed alphabet remain explicit hypotheses.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.AlignedCutEncoding

open Transform Value ExtOrd SharpWitnessComposition AlignedCutJoin

private theorem tail_witness (S : Finset Ordinal.{0}) (K b : ℕ) :
    Witness (gTop K) (PaddedSourceDecoder.encode S K b) := by
  induction b with
  | zero => exact (isStepShifter_canonicalNormalizer (S := S) (K := K)).normalizedWitness
  | succ b ih =>
    exact ih.comp_of_bottom_reflecting (SourceBlockPadding.pad_step K).normalizedWitness
      le_rfl SourceBlockPadding.pad_reflects_bottom

section Finite

variable {X : Type*} [Fintype X]

/-- Old low sources are retained; new high outputs receive separate codes. -/
noncomputable def encode (s p : X → ExtOrd) (K b : ℕ) (a γ : ExtOrd) : X → ExtOrd :=
  AlignedCutJoin.paste s p a
    (above γ (PaddedSourceDecoder.encode (RelativePrefixEncoding.inventory p γ) K b))

theorem encode_of_le (s p : X → ExtOrd) (K b : ℕ) (a γ : ExtOrd)
    (d : X) (hd : p d ≤ γ) : encode s p K b a γ d = min (s d) a :=
  paste_of_le (fun _ h => above_of_le h) d hd

private theorem high_gap (p : X → ExtOrd) {K b : ℕ} {a γ : ExtOrd}
    (hroom : a < ofOrd (Ordinal.omega0 * b)) (d : X) (hd : γ < p d) :
    a < above γ (PaddedSourceDecoder.encode (RelativePrefixEncoding.inventory p γ) K b)
      (p d) := by
  rw [above_of_gt hd]
  exact hroom.trans_le (PaddedSourceDecoder.encode_ge_floor _
    (RelativePrefixEncoding.tracked_high p γ d hd) (ne_of_gt (bot_le.trans_lt hd)))

theorem encode_of_gt (s p : X → ExtOrd) {K b : ℕ} {a γ : ExtOrd}
    (hroom : a < ofOrd (Ordinal.omega0 * b)) (d : X) (hd : γ < p d) :
    encode s p K b a γ d =
      PaddedSourceDecoder.encode (RelativePrefixEncoding.inventory p γ) K b (p d) := by
  rw [encode, paste_of_gt (high_gap p hroom) d hd, above_of_gt hd]

/-- Capped source agreement is derived from the alignment of raised outputs. -/
theorem encode_cap (s p : X → ExtOrd) {K b : ℕ} {a γ : ExtOrd}
    (hroom : a < ofOrd (Ordinal.omega0 * b))
    (halign : ∀ d, γ < p d → a ≤ s d) (d : X) :
    min (encode s p K b a γ d) a = min (s d) a :=
  AlignedCutJoin.paste_cap (fun _ h => above_of_le h) (high_gap p hroom) halign d

/-- Literal readback uses no inverse or identity-prefix hypothesis on `σ`.
Only the new high outputs are inserted into the decoder's finite inventory. -/
theorem decode_encode (s p : X → ExtOrd) {K b : ℕ} {a γ : ExtOrd}
    {σ : ExtOrd → ExtOrd} (hσ : Monotone σ)
    (hroom : a < ofOrd (Ordinal.omega0 * b)) (hactive : γ ≤ σ a)
    (hread : ∀ d, min (σ (s d)) γ = min (p d) γ) (d : X) :
    PaddedSourceDecoder.extend (RelativePrefixEncoding.inventory p γ) K b σ γ
      (encode s p K b a γ d) = p d := by
  by_cases hd : p d ≤ γ
  · rw [encode_of_le s p K b a γ d hd,
      PaddedSourceDecoder.extend_before _ ((min_le_right _ _).trans_lt hroom),
      hσ.map_min, min_assoc, min_eq_right hactive, hread d, min_eq_left hd]
  · rw [encode_of_gt s p hroom d (not_le.mp hd)]
    exact PaddedSourceDecoder.extend_encode _
      (RelativePrefixEncoding.tracked_high p γ d (not_le.mp hd)) (not_le.mp hd).le

/-- Alphabet room is measured only for new high occurrences. Low output labels
need not be alphabet values: their codes come from the old source labelling. -/
theorem encode_mem (s p : X → ExtOrd) {K b t : ℕ} {a γ : ExtOrd}
    (hs : ∀ d, s d ∈ ExtOrd.codedAlphabet t K) (ha : a ∈ ExtOrd.codedAlphabet t K)
    (hroom : a < ofOrd (Ordinal.omega0 * b))
    (hbudget : (RelativePrefixEncoding.highCells p γ).card + 1 + b ≤ t) (d : X) :
    encode s p K b a γ d ∈ ExtOrd.codedAlphabet t K := by
  by_cases hd : p d ≤ γ
  · rw [encode_of_le s p K b a γ d hd]
    rcases le_total (s d) a with h | h
    · rw [min_eq_left h]; exact hs d
    · rwa [min_eq_right h]
  · rw [encode_of_gt s p hroom d (not_le.mp hd)]
    rcases mem_codedAlphabet_iff.mp
        (PaddedSourceDecoder.encode_mem (RelativePrefixEncoding.inventory p γ) K b (p d))
        with hb | ⟨u, j, hu, hj, he⟩
    · exact mem_codedAlphabet_iff.mpr (Or.inl hb)
    · exact mem_codedAlphabet_iff.mpr (Or.inr ⟨u, j,
        hu.trans ((Nat.add_le_add_right (RelativePrefixEncoding.inventory_card_le p γ) b).trans
          hbudget), hj, he⟩)

end Finite

/-- Alignment is necessary for this clipped-prefix recipe, not just for the
displayed paste. This is not a semantic impossibility theorem for other lifts. -/
theorem alignment_of_prefix_read {a γ s r p : ExtOrd} {σ τ : ExtOrd → ExtOrd}
    (hprefix : ∀ x, x ≤ a → τ x = min (σ x) γ)
    (hcap : min r a = min s a) (hread : τ r = p) (hhigh : γ < p) : a ≤ s := by
  by_contra hn
  have hs := not_le.mp hn
  have hr : r < a := by
    by_contra h
    rw [min_eq_right (not_lt.mp h), min_eq_left hs.le] at hcap
    exact hs.ne' hcap
  have hp : p ≤ γ := by
    rw [← hread, hprefix r hr.le]
    exact min_le_right _ _
  exact not_lt_of_ge hp hhigh

/-- The new codes form a lawful face on the original rows, not just a scalar
solution of the prescribed equations. Source block repair supplies locality. -/
theorem encode_respects
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ} [Fintype (D.below BJ)]
    {s p : D.below BJ → ExtOrd} {K b : ℕ} {a γ : ExtOrd}
    (hs : RespectsSemanticsBelow sem BJ s) (hp : RespectsSemanticsBelow sem BJ p)
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (ha : SelfVis K a) (hab : a ≠ ⊥) (hγ : SelfVis K γ)
    (hroom : a < ofOrd (Ordinal.omega0 * b))
    (halign : ∀ d, γ < p d → a ≤ s d) :
    RespectsSemanticsBelow sem BJ (encode s p K b a γ) :=
  paste_respects hs hp hK ha hab
    (above_bounded (boundedMap_of_witness (tail_witness _ K b)) hγ)
    (fun _ h => above_of_le h) (high_gap p hroom) halign

/-- Decode an independently constructed coded lift. Agreement at the source
cut preserves every ambient output cap, and positive-cap transport proves
respect of the output without assuming faithful transformations compose. -/
theorem decode_lift
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ} {X : Type*} [Fintype X]
    (s : D.below BJ → ExtOrd) (p : X → ExtOrd) (incl : X → D.below BJ)
    {r q : D.below BJ → ExtOrd} {K b : ℕ} {a γ : ExtOrd} {σ : ExtOrd → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) (hq : RespectsSemanticsBelow sem BJ q)
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (hσ : Witness (gTop K) σ) (hγ : SelfVis K γ) (hγb : γ ≠ ⊥)
    (hroom : a < ofOrd (Ordinal.omega0 * b)) (hactive : γ ≤ σ a)
    (hsource : ∀ d, min (r d) a = min (s d) a)
    (hambient : ∀ d, min (σ (s d)) γ = min (q d) γ)
    (hface : ∀ d, min (p d) γ = min (q (incl d)) γ)
    (hlit : ∀ d, r (incl d) = encode (s ∘ incl) p K b a γ d) :
    ∃ q' : D.below BJ → ExtOrd, RespectsSemanticsBelow sem BJ q' ∧
      (∀ d, q' (incl d) = p d) ∧ ∀ d, min (q' d) γ = min (q d) γ := by
  let S := RelativePrefixEncoding.inventory p γ
  let τ := PaddedSourceDecoder.extend S K b σ γ
  have hτ : Witness (gTop K) τ := PaddedSourceDecoder.extend_witness S hσ hγ
  have hag d : min (τ (r d)) γ = min (q d) γ :=
    (PaddedSourceDecoder.extend_cap_agreement S hσ hγ hroom hactive (hsource d)).trans
      (hambient d)
  refine ⟨fun d => τ (r d),
    map_respects_of_positive_cap_agreement hr hq hK (boundedMap_of_witness hτ) hγb hag,
    ?_, hag⟩
  intro d
  change PaddedSourceDecoder.extend S K b σ γ (r (incl d)) = p d
  rw [hlit d]
  exact decode_encode (s ∘ incl) p hσ.mono hroom hactive
    (fun e => (hambient (incl e)).trans (hface e).symm) d

end VaughtConjecture.Knight.AlignedCutEncoding

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.RetunedCutDecoding
section _Consolidated_020

/-! # Separate the retuned readback level from the original agreement cap

Plan 29 may retune the first saturated strip to a level delta above gamma.
`decode_lift` then applies at delta, NOT at gamma. Its intermediate ambient
is constructed from the lawful source and the retuned witness. Positive-cap
transport against the original ambient proves its lawfulness, even on long
rows. The final output still agrees at the original gamma on every coordinate.

This discharges the two-cap transport step. Producing the retuned witness
and the lawful prefix-preserving coded completion remains separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.RetunedCutDecoding

open Transform Value ExtOrd SharpWitnessComposition

/-- No lawful intermediate ambient is supplied. It is constructed as sigma(s)
using original-cap agreement, before consuming the existing aligned decoder. -/
theorem decode_lift
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ} {X : Type*} [Fintype X]
    (s : D.below BJ → ExtOrd) (p : X → ExtOrd) (incl : X → D.below BJ)
    {r q : D.below BJ → ExtOrd} {K b : ℕ} {a γ δ : ExtOrd} {σ : ExtOrd → ExtOrd}
    (hs : RespectsSemanticsBelow sem BJ s)
    (hr : RespectsSemanticsBelow sem BJ r) (hq : RespectsSemanticsBelow sem BJ q)
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (hσ : Witness (gTop K) σ) (hδ : SelfVis K δ) (hγb : γ ≠ ⊥) (hγδ : γ ≤ δ)
    (hroom : a < ofOrd (Ordinal.omega0 * b)) (hactive : δ ≤ σ a)
    (hsource : ∀ d, min (r d) a = min (s d) a)
    (hambient : ∀ d, min (σ (s d)) γ = min (q d) γ)
    (hface : ∀ d, min (p d) δ = min (σ (s (incl d))) δ)
    (hlit : ∀ d, r (incl d) = AlignedCutEncoding.encode (s ∘ incl) p K b a δ d) :
    ∃ q' : D.below BJ → ExtOrd, RespectsSemanticsBelow sem BJ q' ∧
      (∀ d, q' (incl d) = p d) ∧ ∀ d, min (q' d) γ = min (q d) γ := by
  have hδb : δ ≠ ⊥ := fun he => hγb (le_bot_iff.mp (he ▸ hγδ))
  have hmid : RespectsSemanticsBelow sem BJ (fun d => σ (s d)) :=
    map_respects_of_positive_cap_agreement hs hq hK (boundedMap_of_witness hσ) hγb hambient
  obtain ⟨q', hq', hread, hcap⟩ := AlignedCutEncoding.decode_lift s p incl hr hmid hK
    hσ hδ hδb hroom hactive hsource (fun _ => rfl) hface hlit
  refine ⟨q', hq', hread, ?_⟩
  intro d
  have he := congrArg (fun z => min z γ) (hcap d)
  simp only [min_assoc, min_eq_right hγδ] at he
  exact he.trans (hambient d)

end VaughtConjecture.Knight.RetunedCutDecoding

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.SlotControllerFamily
section _Consolidated_021

/-! # Joint rows for an arbitrary finite family of insertion slots

Old levels occupy even blocks and one independent fresh reading occupies an
odd block. Controllers read each other at their first order disagreement.
The two directed cross-readings need not coincide. All incoming row-family
localities follow from a natural-number source-order identity and explicit
faithful interpolation. No transformation is composed.

This is a grade-one row layer, not a support plan or a bountiful domain.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SlotControllerFamily

open Transform Value ExtOrd FreshSourceSlots

/-- Bottom occurrence, fresh occurrence, old levels, and the slot controllers. -/
abbrev Point (n : ℕ) := Option (Option (Fin n)) ⊕ Fin (n + 1)

def bottomPoint {n : ℕ} : Point n := .inl none
def fresh {n : ℕ} : Point n := .inl (some none)
def old {n : ℕ} (i : Fin n) : Point n := .inl (some (some i))
def controller {n : ℕ} (j : Fin (n + 1)) : Point n := .inr j

def height (n : ℕ) : ℕ := 2 * n + 4

/-- The first divergence is read in the owner's source order, not symmetrically. -/
def cross {n : ℕ} (q p : Fin (n + 1)) : ℕ :=
  if q = p then height n else if p < q then 2 * p.val + 2 else 2 * q.val + 1

def index {n : ℕ} (q : Fin (n + 1)) : Point n → ℕ
  | .inl none => 0
  | .inl (some none) => 2 * q.val + 1
  | .inl (some (some i)) => 2 * i.val + 2
  | .inr p => cross q p

theorem cross_pos {n : ℕ} (q p : Fin (n + 1)) : 0 < cross q p := by
  unfold cross height
  split_ifs <;> omega

theorem index_zero_iff {n : ℕ} (q : Fin (n + 1)) (d : Point n) :
    index q d = 0 ↔ d = bottomPoint := by
  rcases d with (_ | (_ | d)) | d
  · simp [index, bottomPoint]
  · simp [index, bottomPoint]
  · simp [index, bottomPoint]
  · simp only [index, bottomPoint, Sum.inr_ne_inl, iff_false]
    exact Nat.ne_of_gt (cross_pos q d)

theorem index_le_height {n : ℕ} (q : Fin (n + 1)) (d : Point n) :
    index q d ≤ height n := by
  rcases d with (_ | (_ | d)) | d
  · exact Nat.zero_le _
  · have hq := q.isLt
    simp only [index, height]
    omega
  · have hd := d.isLt
    simp only [index, height]
    omega
  · have hq := q.isLt
    have hd := d.isLt
    simp only [index, cross, height]
    split_ifs <;> omega

@[simp] theorem index_diagonal {n : ℕ} (q : Fin (n + 1)) :
    index q (controller q) = height n := by simp [index, controller, cross]

set_option maxHeartbeats 1200000 in
-- The finite point-class and directed-cross cases require many Presburger branches.
/-- Every upper row, capped at its actual reading of a lower controller,
is ordered by that controller's source table, on every occurrence. -/
theorem capped_order {n : ℕ} (p q : Fin (n + 1)) (d e : Point n)
    (h : index p d ≤ index p e) :
    min (index q d) (cross q p) ≤ min (index q e) (cross q p) := by
  have hp := p.isLt
  have hq := q.isLt
  rcases d with (_ | (_ | d)) | d <;>
    rcases e with (_ | (_ | e)) | e <;>
    simp only [index, cross, height] at h ⊢ <;>
    split_ifs at * <;> omega

noncomputable def value (i : ℕ) : ExtOrd :=
  if i = 0 then ⊥ else SeparatedGradeOne.band i

theorem value_visible (i : ℕ) : SelfVis 1 (value i) := by
  unfold value
  split_ifs
  · exact selfVis_bot 1
  · exact SeparatedGradeOne.band_visible i

theorem value_coded (i : ℕ) : IsCodedLabel 1 (value i) := by
  unfold value
  split_ifs
  · exact Or.inl rfl
  · exact SeparatedGradeOne.band_coded i 1

theorem value_le_iff (i j : ℕ) : value i ≤ value j ↔ i ≤ j := by
  by_cases hi : i = 0
  · simp [value, hi]
  by_cases hj : j = 0
  · simp [value, hi, hj, SeparatedGradeOne.band]
  simp only [value, ite_eq_right hi, ite_eq_right hj, band_le_iff]

theorem value_mono : Monotone value := fun i j h => (value_le_iff i j).mpr h

noncomputable def row {n : ℕ} (q : Fin (n + 1)) (d : Point n) : ExtOrd := value (index q d)

noncomputable def label {n : ℕ} (q : Fin (n + 1)) (f : ℕ → ExtOrd)
    (d : Point n) : ExtOrd := f (index q d)

/-- Any ordered, visible table with bottom at index zero is a faithful target
of the corresponding row. The witness is constructed directly. -/
theorem transforms_of_order {n : ℕ} (p : Fin (n + 1)) (t : Point n → ExtOrd)
    (hv : ∀ d, SelfVis 1 (t d)) (hb : t bottomPoint = ⊥)
    (hm : ∀ d e, index p d ≤ index p e → t d ≤ t e) :
    TransformsTo (fun _ : Point n => 1) (row p) t := by
  classical
  let r : Point n → Option ℕ := fun d => if index p d = 0 then none else some (index p d)
  have hr : ∀ d, source (r d) = row p d := by
    intro d
    dsimp only [r, row, value]
    split_ifs <;> rfl
  have hbot : ∀ d, r d = none → t d = ⊥ := by
    intro d hd
    by_cases hz : index p d = 0
    · exact (index_zero_iff p d).mp hz ▸ hb
    · simp only [r, ite_eq_right hz, Option.some_ne_none] at hd
  apply (decoder_witness r t hv).transformsTo
  intro d
  rw [gTop_of_le le_rfl, min_top_right, ← hr d]
  apply (decoder_read r t ?_ hbot d).symm
  intro a b hab
  rw [hr a, hr b] at hab
  exact hm a b ((value_le_iff _ _).mp hab)

/-- All sibling localities hold for a single ordered branch. These are the
actual controller caps of this labelling, not freely chosen overlap caps. -/
theorem label_locality {n : ℕ} (p q : Fin (n + 1)) (f : ℕ → ExtOrd)
    (hm : Monotone f) (hb : f 0 = ⊥) (hv : ∀ d : Point n, SelfVis 1 (label q f d)) :
    TransformsTo (fun _ : Point n => 1) (row p)
      (fun d => min (label q f d) (label q f (controller p))) := by
  apply transforms_of_order
  · intro d
    exact selfVis_min (hv d) (hv (controller p))
  · simp only [label, bottomPoint, index, hb, min_bot_left]
  · intro d e h
    change min (f (index q d)) (f (cross q p)) ≤ min (f (index q e)) (f (cross q p))
    rw [← hm.map_min, ← hm.map_min]
    exact hm (capped_order p q d e h)

/-- All controller localities and full-index availability, with distinct
occurrences retained. Proper-index availability is not part of this predicate. -/
def Joint {n : ℕ} (p : Point n → ExtOrd) : Prop :=
  (∀ d, SelfVis 1 (p d)) ∧ p bottomPoint = ⊥ ∧
  (∀ c, TransformsTo (fun _ : Point n => 1) (row c)
    (fun d => min (p d) (p (controller c)))) ∧
  ∀ d, ∃ c, p d ≤ p (controller c)

theorem label_joint {n : ℕ} (q : Fin (n + 1)) (f : ℕ → ExtOrd)
    (hm : Monotone f) (hb : f 0 = ⊥) (hv : ∀ d : Point n, SelfVis 1 (label q f d)) :
    Joint (label q f) := by
  refine ⟨hv, hb, fun c => label_locality c q f hm hb hv, ?_⟩
  intro d
  refine ⟨q, ?_⟩
  change f (index q d) ≤ f (index q (controller q))
  rw [index_diagonal]
  exact hm (index_le_height q d)

/-- Every row is jointly consistent with every controller and supplies
availability at the common full index, for arbitrary family size. -/
theorem rows_joint {n : ℕ} (q : Fin (n + 1)) : Joint (row q) :=
  label_joint q value value_mono rfl (fun _ => value_visible _)

/-- A faithful target of band sources extends to a monotone visible table on
all natural source indices. This reuses one witness, without composing it. -/
theorem table_of_transform {Y : Type*} {a : Y → ℕ} {t : Y → ExtOrd}
    (h : TransformsTo (fun _ : Y => 1) (fun d => value (a d)) t) :
    ∃ f : ℕ → ExtOrd, Monotone f ∧ f 0 = ⊥ ∧ (∀ i, SelfVis 1 (f i)) ∧
      ∀ d, f (a d) = t d := by
  obtain ⟨g, σ, _, hg, hb, hm, h5, hr⟩ := h
  refine ⟨fun i => min (σ (value i)) (g 1),
    fun _ _ h => min_le_min_right _ (hm (value_mono h)), ?_, ?_, fun d => (hr d).symm⟩
  · simp only [value, ↓reduceIte, hb, min_bot_left]
  · intro i
    change SelfVis 1 (min (σ (value i)) (g 1))
    by_cases hi : σ (value i) ≤ g 1
    · rw [min_eq_left hi]
      have he := h5 (value i) 1 hi 1 le_rfl
      rw [value_visible i] at he
      exact he.symm
    · rw [min_eq_right (not_le.mp hi).le]
      exact (hg 1).symm

/-- Finite ordered targets of separated natural block codes have an explicit
faithful witness, even when the inventory skips source levels. -/
theorem transforms_of_table {Y : Type*} [Finite Y] (a : Y → ℕ) (t : Y → ExtOrd)
    (hv : ∀ d, SelfVis 1 (t d)) (hb : ∀ d, a d = 0 → t d = ⊥)
    (hm : ∀ d e, a d ≤ a e → t d ≤ t e) :
    TransformsTo (fun _ : Y => 1) (fun d => value (a d)) t := by
  classical
  let : Fintype Y := Fintype.ofFinite Y
  let r : Y → Option ℕ := fun d => if a d = 0 then none else some (a d)
  have hr : ∀ d, source (r d) = value (a d) := by
    intro d
    dsimp only [r, value]
    split_ifs <;> rfl
  have hbot : ∀ d, r d = none → t d = ⊥ := by
    intro d hd
    by_cases hz : a d = 0
    · exact hb d hz
    · simp only [r, ite_eq_right hz, Option.some_ne_none] at hd
  apply (decoder_witness r t hv).transformsTo
  intro d
  rw [gTop_of_le le_rfl, min_top_right, ← hr d]
  apply (decoder_read r t ?_ hbot d).symm
  intro x y hxy
  rw [hr x, hr y] at hxy
  exact hm x y ((value_le_iff _ _).mp hxy)

/-- Finite full-index availability yields an actual dominating controller. -/
theorem Joint.exists_dominator {n : ℕ} {p : Point n → ExtOrd} (hp : Joint p) :
    ∃ q, ∀ d, p d ≤ p (controller q) := by
  obtain ⟨q, hq⟩ := Finite.exists_max (fun q : Fin (n + 1) => p (controller q))
  refine ⟨q, ?_⟩
  intro d
  obtain ⟨r, hr⟩ := hp.2.2.2 d
  exact hr.trans (hq r)

/-- Every lawful row-layer ambient is represented by an ordered branch.
No assumption that it was selected or was already a member row is made. -/
theorem Joint.exists_shape {n : ℕ} {p : Point n → ExtOrd} (hp : Joint p) :
    ∃ q f, Monotone f ∧ f 0 = ⊥ ∧ (∀ i, SelfVis 1 (f i)) ∧ p = label q f := by
  obtain ⟨q, hq⟩ := hp.exists_dominator
  have hl := hp.2.2.1 q
  have he : (fun d => min (p d) (p (controller q))) = p :=
    funext (fun d => min_eq_left (hq d))
  rw [he] at hl
  obtain ⟨f, hm, hb, hv, hf⟩ := table_of_transform hl
  exact ⟨q, f, hm, hb, hv, funext (fun d => (hf d).symm)⟩

end VaughtConjecture.Knight.SlotControllerFamily

end

end _Consolidated_021

-- Source: VaughtConjecture.Knight.DonorSlotAssembly
section _Consolidated_022

/-! # A jointly consistent slot layer retaining actual old occurrences

All slot controllers are supplied simultaneously, with literal old readings
and one fresh column. Every old occurrence remains a distinct occurrence even
when sources coincide. The common old profile respects the unchanged old rows.
Every lawful old input and independent fresh value has a joint whole-layer
section. Arbitrary row-layer ambients have an actual dominating controller.

This does not add intermediate mixed scopes or prove a bountiful cell scheme.
Full-index availability is proved; proper-index availability and original-cap
lifting are separate obligations.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.DonorSlotAssembly

open Transform Value ExtOrd FreshSourceSlots

variable {X : Type*} [Fintype X]

abbrev Occ (X : Type*) [Fintype X] := Option X ⊕ Fin (Fintype.card X + 1)

def old (d : X) : Occ X := .inl (some d)
def fresh : Occ X := .inl none
def controller (j : Fin (Fintype.card X + 1)) : Occ X := .inr j

open Classical in
/-- This map is only a proof device. The carrier remains `Occ X`, not its image. -/
noncomputable def position (E : X → ExtOrd) : Occ X → SlotControllerFamily.Point (Fintype.card X)
  | .inl none => SlotControllerFamily.fresh
  | .inl (some d) => if E d = ⊥ then SlotControllerFamily.bottomPoint
      else SlotControllerFamily.old ⟨rank E d, rank_lt_card E d⟩
  | .inr j => SlotControllerFamily.controller j

noncomputable def row (E : X → ExtOrd) (q : Fin (Fintype.card X + 1))
    (d : Occ X) : ExtOrd := SlotControllerFamily.row q (position E d)

theorem old_reading (E : X → ExtOrd) (q : Fin (Fintype.card X + 1)) (d : X) :
    row E q (old d) = oldSource E d := by
  classical
  by_cases hd : E d = ⊥
  · simp [row, old, position, hd, SlotControllerFamily.row, SlotControllerFamily.bottomPoint,
      SlotControllerFamily.index, SlotControllerFamily.value, oldSource, oldBlock, source]
  · simp [row, old, position, hd, SlotControllerFamily.row, SlotControllerFamily.old,
      SlotControllerFamily.index, SlotControllerFamily.value, oldSource, oldBlock, source]

theorem fresh_reading (E : X → ExtOrd) (q : Fin (Fintype.card X + 1)) :
    row E q fresh = SeparatedGradeOne.band (2 * q.val + 1) := by
  simp [row, fresh, position, SlotControllerFamily.row, SlotControllerFamily.fresh,
    SlotControllerFamily.index, SlotControllerFamily.value]

theorem diagonal (E : X → ExtOrd) (q : Fin (Fintype.card X + 1)) :
    row E q (controller q) = SeparatedGradeOne.band (ownerBlock X) := by
  simp [row, controller, position, SlotControllerFamily.row, SlotControllerFamily.value,
    SlotControllerFamily.height, ownerBlock]

theorem base_reading (E : X → ExtOrd) (q : Fin (Fintype.card X + 1)) (d : Option X) :
    row E q (.inl d) = FreshSourceSlots.row E q.val d := by
  cases d with
  | none => exact fresh_reading E q
  | some d => exact old_reading E q d

def Joint (E : X → ExtOrd) (p : Occ X → ExtOrd) : Prop :=
  (∀ d, SelfVis 1 (p d)) ∧
  (∀ c, TransformsTo (fun _ : Occ X => 1) (row E c)
    (fun d => min (p d) (p (controller c)))) ∧
  ∀ d, ∃ c, p d ≤ p (controller c)

theorem pull_joint (E : X → ExtOrd) {p : SlotControllerFamily.Point (Fintype.card X) → ExtOrd}
    (hp : SlotControllerFamily.Joint p) : Joint E (fun d => p (position E d)) := by
  refine ⟨fun d => hp.1 _, ?_, ?_⟩
  · intro c
    exact (hp.2.2.1 c).reindex (position E)
  · intro d
    exact hp.2.2.2 (position E d)

theorem rows_joint (E : X → ExtOrd) (q : Fin (Fintype.card X + 1)) : Joint E (row E q) :=
  pull_joint E (SlotControllerFamily.rows_joint q)

theorem row_coded (E : X → ExtOrd) (q : Fin (Fintype.card X + 1)) (d : Occ X) :
    IsCodedLabel 1 (row E q d) := SlotControllerFamily.value_coded _

/-- Source order, visibility and bottom flags suffice for joint respect in
this particular family. This is proved from its explicit cross-readings. -/
theorem ordered_joint (E : X → ExtOrd) (q : Fin (Fintype.card X + 1)) (p : Occ X → ExtOrd)
    (hv : ∀ d, SelfVis 1 (p d)) (hb : ∀ d, row E q d = ⊥ → p d = ⊥)
    (hm : ∀ d e, row E q d ≤ row E q e → p d ≤ p e) : Joint E p := by
  have ht : TransformsTo (fun _ : Occ X => 1) (row E q) p := by
    apply SlotControllerFamily.transforms_of_table
    · exact hv
    · intro d hd
      apply hb d
      change SlotControllerFamily.value (SlotControllerFamily.index q (position E d)) = ⊥
      rw [hd]
      rfl
    · intro d e h
      exact hm d e (SlotControllerFamily.value_mono h)
  obtain ⟨f, hf, hfbot, hfvis, he⟩ := SlotControllerFamily.table_of_transform ht
  have hj := pull_joint E
    (SlotControllerFamily.label_joint q f hf hfbot (fun _ => hfvis _))
  have hfun : (fun d => SlotControllerFamily.label q f (position E d)) = p := funext he
  rwa [hfun] at hj

/-- Arbitrary ordered old inputs and independent fresh readings have a
simultaneous section across all controllers, with a prescribed serving diagonal. -/
theorem exists_section {E p : X → ExtOrd} {v U : ExtOrd}
    (hp : ∀ d, SelfVis 1 (p d)) (hv : SelfVis 1 v) (hU : SelfVis 1 U)
    (horder : ∀ d e, E d ≤ E e → p d ≤ p e) (hbot : ∀ d, E d = ⊥ → p d = ⊥)
    (hpU : ∀ d, p d ≤ U) (hvU : v ≤ U) :
    ∃ r : Occ X → ExtOrd, Joint E r ∧ (∀ d, r (old d) = p d) ∧ r fresh = v ∧
      ∃ j, r (controller j) = U := by
  obtain ⟨j, hj⟩ := exists_slot_with_owner hp hv hU horder hbot hpU hvU
  let inc : Option (Option X) → Occ X := FreeDiagonal.append Sum.inl (controller j)
  have hread : ∀ d, row E j (inc d) =
      FreeDiagonal.append (FreshSourceSlots.row E j.val)
        (SeparatedGradeOne.band (ownerBlock X)) d := by
    rintro (_ | d)
    · exact diagonal E j
    · exact base_reading E j d
  have ht : TransformsTo (fun _ : Option (Option X) => 1)
      (fun d => SlotControllerFamily.value
        (SlotControllerFamily.index j (position E (inc d))))
      (FreeDiagonal.append (FreeDiagonal.append p v) U) := by
    change TransformsTo _ (fun d => row E j (inc d)) _
    simpa only [hread] using hj
  obtain ⟨f, hm, hb, hf, hliteral⟩ := SlotControllerFamily.table_of_transform ht
  let r : Occ X → ExtOrd := fun d => SlotControllerFamily.label j f (position E d)
  refine ⟨r, pull_joint E (SlotControllerFamily.label_joint j f hm hb (fun _ => hf _)),
    fun d => hliteral (some (some d)), hliteral (some none), j, hliteral none⟩

theorem Joint.exists_dominator {E : X → ExtOrd} {p : Occ X → ExtOrd} (hp : Joint E p) :
    ∃ q, ∀ d, p d ≤ p (controller q) := by
  obtain ⟨q, hq⟩ := Finite.exists_max (fun q : Fin (Fintype.card X + 1) => p (controller q))
  refine ⟨q, ?_⟩
  intro d
  obtain ⟨j, hj⟩ := hp.2.2 d
  exact hj.trans (hq j)

/-- Every row-layer ambient, not only a selected section, has a whole-table
ordered representation at an actual dominating controller. -/
theorem Joint.exists_shape {E : X → ExtOrd} {p : Occ X → ExtOrd} (hp : Joint E p) :
    ∃ q f, Monotone f ∧ f 0 = ⊥ ∧ (∀ i, SelfVis 1 (f i)) ∧
      ∀ d, p d = f (SlotControllerFamily.index q (position E d)) := by
  obtain ⟨q, hq⟩ := hp.exists_dominator
  have hl := hp.2.1 q
  have he : (fun d => min (p d) (p (controller q))) = p :=
    funext (fun d => min_eq_left (hq d))
  rw [he] at hl
  obtain ⟨f, hm, hb, hv, hf⟩ := SlotControllerFamily.table_of_transform hl
  exact ⟨q, f, hm, hb, hv, fun d => (hf d).symm⟩

section ActualDonor

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {o : Cell D} [Fintype (D.below (D.cell o))]

theorem old_restriction_respects (hc : sem.IsConsistent) (ho : D.grade o = 1)
    (j : Fin (Fintype.card (D.below (D.cell o)) + 1)) :
    RespectsSemanticsBelow sem (D.cell o) (fun d => row (sem.E o) j (old d)) := by
  simpa only [old_reading] using DonorFreshSlots.donor_profile_respects hc ho

/-- Simultaneous whole-layer sections retain every actual old occurrence and
the independent fresh value; no new-controller locality is an input. -/
theorem lawful_section {p : D.below (D.cell o) → ExtOrd} {v U : ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) (hu : DonorSourceRefinement.UniqueAt o)
    (ho : D.grade o = 1) (hv : SelfVis 1 v) (hU : SelfVis 1 U)
    (hpU : p (DonorSourceRefinement.owner o) ≤ U) (hvU : v ≤ U) :
    ∃ r : Occ (D.below (D.cell o)) → ExtOrd, Joint (sem.E o) r ∧
      (∀ d, r (old d) = p d) ∧ r fresh = v ∧ ∃ j, r (controller j) = U := by
  apply exists_section
  · intro d
    simpa only [DonorFreshSlots.grade_one ho d] using (hp.orderly d).symm
  · exact hv
  · exact hU
  · exact DonorFreshSlots.lawful_order hp hu ho
  · exact DonorFreshSlots.lawful_bottom hp hu ho
  · intro d
    exact (DonorSourceRefinement.label_le_owner hp hu d
      ((DonorFreshSlots.grade_one ho d).trans ho.symm)).trans hpU
  · exact hvU

end ActualDonor

end VaughtConjecture.Knight.DonorSlotAssembly

end

end _Consolidated_022
