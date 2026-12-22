/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer009
public import VaughtConjecture.Layer032
public import VaughtConjecture.Layer036
public import VaughtConjecture.Layer039
public import VaughtConjecture.Layer058
public import VaughtConjecture.Layer079
public import VaughtConjecture.Layer080

/-!
# `VaughtConjecture.Layer081`

DAG-level consolidated bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.FiniteOrbitEmbedding
section _Consolidated_001

/-! # Bottom-reflecting interpolation on finitely many ordinal blocks

The map is built from affine block rays and a nonbottom baseline. Its purpose is
incoming-face transport: a lawful requested labelling remains lawful when mapped
to source columns. This is not an inverse-transformation principle.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

namespace FiniteOrbitEmbedding

open Classical in
/-- An affine block, followed by its visible endpoint and preceded by bottom. -/
noncomputable def ray (K : ℕ) (μ ν : Ordinal.{0}) : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => ofOrd (ν + K)
  | some (some ξ) =>
      if limitPart ξ < μ then ⊥
      else if limitPart ξ = μ then ofOrd (ν + (min (finitePart ξ) K : ℕ))
      else ofOrd (ν + K)

@[simp] theorem ray_bot (K : ℕ) (μ ν : Ordinal.{0}) : ray K μ ν ⊥ = ⊥ := rfl

open Classical in
theorem ray_ofOrd (K : ℕ) (μ ν ξ : Ordinal.{0}) :
    ray K μ ν (ofOrd ξ) =
      if limitPart ξ < μ then ⊥
      else if limitPart ξ = μ then ofOrd (ν + (min (finitePart ξ) K : ℕ))
      else ofOrd (ν + K) := rfl

theorem ray_le (K : ℕ) (μ ν : Ordinal.{0}) (x : ExtOrd) :
    ray K μ ν x ≤ ofOrd (ν + K) := by
  classical
  rcases ExtOrd.cases x with rfl | rfl | ⟨ξ, rfl⟩
  · exact bot_le
  · exact le_rfl
  · change (if limitPart ξ < μ then ⊥ else if limitPart ξ = μ then _ else _) ≤ _
    split_ifs
    · exact bot_le
    · exact ofOrd_le_ofOrd.mpr (add_le_add_right (Nat.cast_le.mpr (min_le_right _ _)) _)
    · exact le_rfl

theorem ray_mono (K : ℕ) (μ ν : Ordinal.{0}) : Monotone (ray K μ ν) := by
  classical
  intro x y hxy
  rcases ExtOrd.cases x with rfl | rfl | ⟨ξ, rfl⟩
  · exact bot_le
  · have hy : y = ⊤ := top_le_iff.mp hxy
    rw [hy]
  · rcases ExtOrd.cases y with rfl | rfl | ⟨ζ, rfl⟩
    · exact False.elim (not_ofOrd_le_bot _ hxy)
    · exact ray_le K μ ν _
    · have hl := limitPart_mono (ofOrd_le_ofOrd.mp hxy)
      change (if limitPart ξ < μ then ⊥ else if limitPart ξ = μ then _ else _) ≤
        (if limitPart ζ < μ then ⊥ else if limitPart ζ = μ then _ else _)
      by_cases hx : limitPart ξ < μ
      · rw [ite_eq_left hx]; exact bot_le
      have hy : ¬ limitPart ζ < μ := fun h => hx (hl.trans_lt h)
      rw [ite_eq_right hx, ite_eq_right hy]
      by_cases he : limitPart ξ = μ
      · rw [ite_eq_left he]
        by_cases hf : limitPart ζ = μ
        · rw [ite_eq_left hf]
          apply ofOrd_le_ofOrd.mpr
          exact add_le_add_right (Nat.cast_le.mpr (min_le_min_right K
            (finitePart_le_of_le (he.trans hf.symm) (ofOrd_le_ofOrd.mp hxy)))) _
        · rw [ite_eq_right hf]
          exact ofOrd_le_ofOrd.mpr
            (add_le_add_right (Nat.cast_le.mpr (min_le_right _ _)) _)
      · have hf : ¬ limitPart ζ = μ := fun h =>
          he (le_antisymm (h ▸ hl) (not_lt.mp hx))
        rw [ite_eq_right he, ite_eq_right hf]

theorem ray_step (K : ℕ) {μ ν : Ordinal.{0}} (hν : limitPart ν = ν) :
    IsStepShifter K (ray K μ ν) where
  map_bot := rfl
  mono := ray_mono K μ ν
  selfVis := by
    classical
    intro x k hk hx
    have hfp (j : ℕ) : finitePart (ν + j) = j := by
      simpa only [hν] using finitePart_limitPart_add_nat ν j
    have hv (j : ℕ) (hj : k ≤ j) : extVisibilityReplace (ofOrd (ν + j)) k k =
        ofOrd (ν + j) := by
      apply selfVis_ofOrd_iff.mpr
      rwa [hfp j]
    rcases ExtOrd.cases x with rfl | rfl | ⟨ξ, rfl⟩
    · rfl
    · exact hv K hk
    · rw [ray_ofOrd]
      split_ifs
      · rfl
      · exact hv _ (le_min (selfVis_ofOrd_iff.mp hx) hk)
      · exact hv K hk
  blockwise := by
    classical
    intro ξ
    by_cases hl : limitPart ξ < μ
    · exact Or.inr ⟨⊥, rfl, fun i _ => by
        simp only [ray_ofOrd, limitPart_limitPart_add_nat, ite_eq_left hl]⟩
    by_cases he : limitPart ξ = μ
    · refine Or.inl ⟨ν, ?_, ?_⟩
      · have h := finitePart_limitPart ν
        rwa [hν] at h
      · intro i hi
        simp only [ray_ofOrd, limitPart_limitPart_add_nat, finitePart_limitPart_add_nat,
          ite_eq_right hl, ite_eq_left he, min_eq_left hi]
    · refine Or.inr ⟨ofOrd (ν + K), ?_, ?_⟩
      · apply selfVis_ofOrd_iff.mpr
        simpa only [hν] using (finitePart_limitPart_add_nat ν K).ge
      · intro i hi
        simp only [ray_ofOrd, limitPart_limitPart_add_nat, ite_eq_right hl, ite_eq_right he]
  bot_blocks := by
    classical
    intro ξ ζ he hx
    change (if limitPart ξ < μ then ⊥ else if limitPart ξ = μ then _ else _) = ⊥ at hx
    change (if limitPart ζ < μ then ⊥ else if limitPart ζ = μ then _ else _) = ⊥
    by_cases hl : limitPart ξ < μ
    · rw [← he, ite_eq_left hl]
    · split_ifs at hx <;> simp_all only [ofOrd_ne_bot]

/-- Exact readback on every finite offset up to the grade bound. -/
theorem ray_at (K : ℕ) {μ ν : Ordinal.{0}} (hμ : limitPart μ = μ)
    {i : ℕ} (hi : i ≤ K) : ray K μ ν (ofOrd (μ + i)) = ofOrd (ν + i) := by
  classical
  have hl : limitPart (μ + i) = μ := by
    simpa only [hμ] using limitPart_limitPart_add_nat μ i
  have hf : finitePart (μ + i) = i := by
    simpa only [hμ] using finitePart_limitPart_add_nat μ i
  rw [ray_ofOrd, hl, hf, ite_eq_right (lt_irrefl μ), ite_eq_left rfl, min_eq_left hi]

/-- The initial ray reflects bottom while retaining the finite offsets in block zero. -/
theorem baseline_reflects_bottom (K : ℕ) (x : ExtOrd)
    (hx : ray K 0 0 x = ⊥) : x = ⊥ := by
  classical
  rcases ExtOrd.cases x with rfl | rfl | ⟨ξ, rfl⟩
  · rfl
  · exact False.elim (ofOrd_ne_bot _ hx)
  · rw [ray_ofOrd, ite_eq_right (not_lt.mpr (zero_le (a := limitPart ξ)))] at hx
    split_ifs at hx <;> exact False.elim (ofOrd_ne_bot _ hx)

section Finite

variable {I : Type*} [Fintype I] (K : ℕ) (μ ν : I → Ordinal.{0})

/-- The nonbottom baseline and one ray per prescribed block. Repeated input blocks
are allowed; the agreement hypothesis of `interpolate_at` keeps their images equal. -/
noncomputable def interpolate (x : ExtOrd) : ExtOrd :=
  max (ray K 0 0 x) (Finset.univ.sup (fun i => ray K (μ i) (ν i) x))

theorem interpolate_witness (hν : ∀ i, limitPart (ν i) = ν i) :
    Witness (gTop K) (interpolate K μ ν) := by
  have h0 : limitPart (0 : Ordinal.{0}) = 0 := by
    simpa only [Nat.cast_zero] using limitPart_natCast 0
  exact (ray_step K h0).normalizedWitness.max
    (Witness.finset_sup (MixedGradeInterpolation.zero_witness K) Finset.univ
      (fun i _ => (ray_step K (hν i)).normalizedWitness))

theorem interpolate_reflects_bottom (x : ExtOrd)
    (hx : interpolate K μ ν x = ⊥) : x = ⊥ :=
  baseline_reflects_bottom K x (le_bot_iff.mp ((le_max_left _ _).trans_eq hx))

/-- Interpolation is exact on the entire prescribed low orbit, not just its sample.
Positive input blocks need room below their source block for the nonbottom baseline. -/
theorem interpolate_at
    (hμ : ∀ i, limitPart (μ i) = μ i) (hν : ∀ i, limitPart (ν i) = ν i)
    (horder : ∀ i j, μ i < μ j → ν i < ν j)
    (heq : ∀ i j, μ i = μ j → ν i = ν j)
    (hroom : ∀ i, μ i ≠ 0 → Ordinal.omega0 ≤ ν i)
    (j : I) {k : ℕ} (hk : k ≤ K) :
    interpolate K μ ν (ofOrd (μ j + k)) = ofOrd (ν j + k) := by
  classical
  apply le_antisymm
  · apply max_le
    · by_cases hzero : μ j = 0
      · rw [hzero, ray_at K (by simpa only [Nat.cast_zero] using limitPart_natCast 0) hk,
          zero_add]
        exact ofOrd_le_ofOrd.mpr le_add_self
      · calc ray K 0 0 (ofOrd (μ j + k)) ≤ ofOrd (0 + K) := ray_le _ _ _ _
             _ ≤ ofOrd (ν j + k) := ofOrd_le_ofOrd.mpr (by
               rw [zero_add]
               exact (Ordinal.natCast_lt_omega0 K).le.trans ((hroom j hzero).trans le_self_add))
    · apply Finset.sup_le
      intro i _
      have hl : limitPart (μ j + k) = μ j := by
        simpa only [hμ j] using limitPart_limitPart_add_nat (μ j) k
      rcases lt_trichotomy (μ j) (μ i) with hlt | he | hgt
      · rw [ray_ofOrd, hl, ite_eq_left hlt]; exact bot_le
      · rw [← he, ← heq j i he, ray_at K (hμ j) hk]
      · calc ray K (μ i) (ν i) (ofOrd (μ j + k)) ≤ ofOrd (ν i + K) := ray_le _ _ _ _
             _ ≤ ofOrd (ν j + k) := ofOrd_le_ofOrd.mpr (by
               have hh : limitPart (ν i) < limitPart (ν j) := by
                 rw [hν i, hν j]
                 exact horder i j hgt
               have hgap := limitPart_add_omega0_le hh
               rw [hν i, hν j] at hgap
               exact ((add_lt_add_right (Ordinal.natCast_lt_omega0 K) _).le.trans hgap).trans
                 le_self_add)
  · calc ofOrd (ν j + k) = ray K (μ j) (ν j) (ofOrd (μ j + k)) := (ray_at K (hμ j) hk).symm
         _ ≤ Finset.univ.sup (fun i => ray K (μ i) (ν i) (ofOrd (μ j + k))) :=
           Finset.le_sup (f := fun i => ray K (μ i) (ν i) (ofOrd (μ j + k)))
             (Finset.mem_univ j)
         _ ≤ interpolate K μ ν (ofOrd (μ j + k)) := le_max_right _ _

end Finite

/-- Witness form of bottom-reflecting respect transport, useful for finite maxima.
The semantic rows and availability incidences are unchanged. -/
theorem map_respects
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    {K : ℕ} {σ : ExtOrd → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (hσ : Witness (gTop K) σ) (hbot : ∀ x, σ x = ⊥ → x = ⊥) :
    RespectsSemanticsBelow sem BJ (fun d => σ (r d)) where
  orderly d := by
    have h := hσ.clause5 (r d) (D.grade d.1)
      (by rw [gTop_of_le (hK d)]; exact le_top) (D.grade d.1) le_rfl
    rwa [← hr.orderly d] at h
  locality c := by
    let owner : D.below (D.cell c.1) := ⟨c.1, GradedLe.refl _⟩
    let p : D.below (D.cell c.1) → ExtOrd := fun d => r (CellScheme.below.incl c d)
    exact map_capped_locality_of_bottom_reflecting
      (c := owner) (p := p) (fun d => d.2.2) (hK c) (hr.orderly c).symm
      (hr.locality c) hσ hbot
  availability c d hs hg := by
    obtain ⟨e, he, hle⟩ := hr.availability c d hs hg
    exact ⟨e, he, hσ.mono hle⟩

/-- All incoming localities and availability follow together from the constructed map. -/
theorem incoming_respects
    {ι I : Type*} [DecidableEq ι] [Fintype I]
    {A : Finset ι} {D : CellScheme A} {sem : Semantics D} {BJ : Finset ι × ℕ}
    {r : D.below BJ → ExtOrd} {K : ℕ} (μ ν : I → Ordinal.{0})
    (hν : ∀ i, limitPart (ν i) = ν i)
    (hr : RespectsSemanticsBelow sem BJ r) (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) :
    RespectsSemanticsBelow sem BJ (fun d => interpolate K μ ν (r d)) :=
  map_respects hr hK (interpolate_witness K μ ν hν) (interpolate_reflects_bottom K μ ν)

end FiniteOrbitEmbedding

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.PairedSlotDecoder
section _Consolidated_002

/-! # Constructed right-filled decoder for the paired slots

One affine ray serves each hosted orbit and one constant step serves each point.
Their finite maximum reads the occupied slots literally. Before each next group,
a step beginning just past every preceding occupied block raises unused strips
to the greatest grid value below the next group's floor. A final step supplies
the chosen ceiling after the last group. These are genuine faithful witnesses:
clause 5 holds at every threshold, including the bottom-suppressor tail.

The resulting decoder is exact, bounded by any visible ceiling of the inventory,
and orbit-supported over the original boundary when that ceiling belongs to the
grid. It constructs the outgoing transformation of a normalized finite profile.
Bottom reflection is neither needed nor claimed. The initial-gap control shows
where right-filling improves on the occupied rays alone.

Still open: a bottom-reflecting incoming normalization witness, the decoder
comparison at the largest common source-grid cut, normalization idempotence,
and the coupled lawful-section producer. Thus this is not source-prefix
extension, semantic amalgamation, or a bountifulness theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.PairedSlotDecoder
open Transform Value ExtOrd PairedSlotEncoding
noncomputable section

def piece (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : ExtOrd → ExtOrd := by
  classical
  exact if Orbit j S a then
    FiniteOrbitEmbedding.ray j (Ordinal.omega0 * block j S a) (limitPart a)
  else stepShifter (block j S a) ⊥ (ofOrd a)

theorem piece_witness {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : a ∈ S) : Witness (gTop j) (piece j S a) := by
  unfold piece
  split_ifs with ho
  · exact (FiniteOrbitEmbedding.ray_step j (limitPart_idem a)).normalizedWitness
  · exact Witness.stepLimit j _ bot_le (selfVis_bot j)
      (selfVis_ofOrd_iff.mpr (by
        by_contra hn
        exact ho (orbit_of_invisible ha (not_le.mp hn))))

theorem piece_le (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) (x : ExtOrd) :
    piece j S a x ≤ ofOrd (ceiling j S a) := by
  unfold piece ceiling
  split_ifs with ho
  · exact FiniteOrbitEmbedding.ray_le _ _ _ _
  · rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
    · exact bot_le
    · exact le_rfl
    · change (if _ then _ else _) ≤ _
      split_ifs <;> simp

theorem piece_at {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hb : b ∈ S) (hk : key j S a = key j S b) :
    piece j S a (encode j S b) = ofOrd b := by
  have hblock := block_eq_of_key_eq ha hb hk
  have ho := orbit_iff_of_key_eq ha hb hk
  by_cases hoa : Orbit j S a
  · have hob := ho.mp hoa
    have hl : limitPart a = limitPart b := by
      simpa only [key, ite_eq_left hoa, ite_eq_left hob] using hk
    simp only [piece, ite_eq_left hoa, encode, offset, ite_eq_left hob, hblock]
    rw [FiniteOrbitEmbedding.ray_at j (limitPart_mul_nat _) hob.1, hl,
      limitPart_add_finitePart]
  · have hob : ¬ Orbit j S b := fun h => hoa (ho.mpr h)
    have hab : a = b := by
      simpa only [key, ite_eq_right hoa, ite_eq_right hob] using hk
    simp only [piece, ite_eq_right hoa, hab]
    apply stepShifter_of_ge
    exact ofOrd_le_ofOrd.mpr le_self_add

theorem piece_before {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hk : key j S a < key j S b) :
    piece j S b (encode j S a) = ⊥ := by
  have hb := block_lt_of_key_lt ha hk
  have hbo : (block j S a : Ordinal.{0}) < block j S b := Nat.cast_lt.mpr hb
  unfold piece
  split_ifs
  · rw [encode, FiniteOrbitEmbedding.ray_ofOrd, limitPart_mul_add,
      ite_eq_left (by simpa only [Nat.cast_zero, add_zero] using code_add_lt_mul hbo 0)]
  · exact stepShifter_of_lt (ofOrd_ne_bot _)
      (ofOrd_lt_ofOrd.mpr (code_add_lt_mul hbo _))

def occupied (j : ℕ) (S : Finset Ordinal.{0}) (x : ExtOrd) : ExtOrd :=
  S.sup (fun a => piece j S a x)

theorem occupied_witness (j : ℕ) (S : Finset Ordinal.{0}) :
    Witness (gTop j) (occupied j S) :=
  Witness.finset_sup (MixedGradeInterpolation.zero_witness j) S (fun _ ha => piece_witness ha)

theorem occupied_encode {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : a ∈ S) : occupied j S (encode j S a) = ofOrd a := by
  apply le_antisymm
  · apply Finset.sup_le
    intro b hb
    rcases lt_trichotomy (key j S b) (key j S a) with hk | hk | hk
    · exact (piece_le j S b _).trans (ofOrd_le_ofOrd.mpr (ceiling_le_of_key_lt hk))
    · exact (piece_at hb ha hk).le
    · rw [piece_before ha hk]
      exact bot_le
  · rw [← piece_at ha ha rfl]
    exact Finset.le_sup (f := fun b => piece j S b (encode j S a)) ha
/-- The first source block not occupied by an earlier group. -/
def gapStart (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : ℕ :=
  S.sup (fun b => if key j S b < key j S a then block j S b + 1 else 0)

theorem gapStart_le (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) :
    gapStart j S a ≤ block j S a := by
  apply Finset.sup_le
  intro b hb
  split_ifs with hk
  · exact block_lt_of_key_lt hb hk
  · exact Nat.zero_le _

theorem block_lt_gapStart {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hk : key j S a < key j S b) :
    block j S a < gapStart j S b := by
  change block j S a + 1 ≤ gapStart j S b
  unfold gapStart
  apply Finset.le_sup_of_le ha
  simp only [ite_eq_left hk, le_refl]

def gap (j : ℕ) (S : Finset Ordinal.{0}) (G : Finset ExtOrd)
    (a : Ordinal.{0}) : ExtOrd → ExtOrd :=
  stepShifter (gapStart j S a) ⊥ (RightFilledGap.floor G (ofOrd (key j S a)))

theorem step_zero_le (n : ℕ) (c x : ExtOrd) : stepShifter n ⊥ c x ≤ c := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
  · exact bot_le
  · exact le_rfl
  · change (if _ then _ else _) ≤ _
    split_ifs <;> simp

theorem gap_witness {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd}
    (hG : ∀ z ∈ G, SelfVis j z) (a : Ordinal.{0}) :
    Witness (gTop j) (gap j S G a) := by
  apply Witness.stepLimit j _ bot_le (selfVis_bot j)
  rcases RightFilledGap.floor_eq_bot_or_mem G (ofOrd (key j S a)) with hb | hm
  · rw [hb]; exact selfVis_bot j
  · exact hG _ hm

theorem gap_encode_le {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd}
    {a b : Ordinal.{0}} (ha : a ∈ S) :
    gap j S G b (encode j S a) ≤ ofOrd a := by
  by_cases hk : key j S b ≤ key j S a
  · exact (step_zero_le _ _ _).trans ((RightFilledGap.floor_le _ _).trans
      (ofOrd_le_ofOrd.mpr (hk.trans (key_le j S a))))
  · have hblock := block_lt_gapStart ha (not_le.mp hk)
    have he : gap j S G b (encode j S a) = ⊥ :=
      stepShifter_of_lt (ofOrd_ne_bot _)
        (ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr hblock) _))
    rw [he]
    exact bot_le

def tailStart (j : ℕ) (S : Finset Ordinal.{0}) : ℕ := S.sup (block j S) + 1

/-- Occupied pieces, right-filled gaps, and the terminal ceiling. -/
def decode (j : ℕ) (S : Finset Ordinal.{0}) (G : Finset ExtOrd)
    (C x : ExtOrd) : ExtOrd :=
  max (occupied j S x)
    (max (S.sup (fun a => gap j S G a x)) (stepShifter (tailStart j S) ⊥ C x))

theorem decode_witness {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd} {C : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) :
    Witness (gTop j) (decode j S G C) :=
  (occupied_witness j S).max
    ((Witness.finset_sup (MixedGradeInterpolation.zero_witness j) S
      (fun a _ => gap_witness hG a)).max
      (Witness.stepLimit j _ bot_le (selfVis_bot j) hC))

theorem decode_encode {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd} {C : ExtOrd}
    {a : Ordinal.{0}} (ha : a ∈ S) : decode j S G C (encode j S a) = ofOrd a := by
  have htail : stepShifter (tailStart j S) ⊥ C (encode j S a) = ⊥ := by
    apply stepShifter_of_lt (ofOrd_ne_bot _)
    apply ofOrd_lt_ofOrd.mpr
    apply code_add_lt_mul
    exact Nat.cast_lt.mpr (Nat.lt_succ_of_le (Finset.le_sup (f := block j S) ha))
  rw [decode, occupied_encode ha, htail, max_eq_left bot_le]
  apply max_eq_left
  apply Finset.sup_le
  intro b _
  exact gap_encode_le ha

theorem decode_gap_reaches {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd}
    {C x h : ExtOrd} {a : Ordinal.{0}}
    (ha : a ∈ S) (hh : h ∈ G) (hfloor : h ≤ ofOrd (key j S a))
    (hx : ofOrd (Ordinal.omega0 * gapStart j S a) ≤ x) :
    h ≤ decode j S G C x := by
  have hg : gap j S G a x = RightFilledGap.floor G (ofOrd (key j S a)) :=
    stepShifter_of_ge hx
  calc h ≤ gap j S G a x := hg ▸ RightFilledGap.le_floor hh hfloor
    _ ≤ S.sup (fun b => gap j S G b x) := Finset.le_sup (f := fun b => gap j S G b x) ha
    _ ≤ decode j S G C x := (le_max_left _ _).trans (le_max_right _ _)

theorem decode_tail {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd}
    {C x : ExtOrd} (hx : ofOrd (Ordinal.omega0 * tailStart j S) ≤ x) :
    C ≤ decode j S G C x := by
  have he := stepShifter_of_ge (c₀ := (⊥ : ExtOrd)) (c₁ := C) hx
  rw [decode, he]
  exact (le_max_right _ _).trans (le_max_right _ _)

theorem ceiling_eq_replace {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : a ∈ S) : ofOrd (ceiling j S a) = extVisibilityReplace (ofOrd a) j j := by
  by_cases hf : finitePart a < j
  · simp only [ceiling, ite_eq_left (orbit_of_invisible ha hf),
      extVisibilityReplace_of_finitePart_lt hf]
  · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hf)]
    unfold ceiling
    split_ifs with ho
    · have he : finitePart a = j := le_antisymm ho.1 (not_lt.mp hf)
      rw [← he, limitPart_add_finitePart]
    · rfl

theorem decode_le {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd} {C : ExtOrd}
    (hC : SelfVis j C) (hS : ∀ a ∈ S, ofOrd a ≤ C) (x : ExtOrd) :
    decode j S G C x ≤ C := by
  apply max_le
  · apply Finset.sup_le
    intro a ha
    apply (piece_le j S a x).trans
    rw [ceiling_eq_replace ha]
    exact extVisibilityReplace_le_of_le_selfVis le_rfl hC (hS a ha)
  · apply max_le
    · apply Finset.sup_le
      intro a ha
      exact (step_zero_le _ _ _).trans ((RightFilledGap.floor_le _ _).trans
        ((ofOrd_le_ofOrd.mpr (key_le j S a)).trans (hS a ha)))
    · exact step_zero_le _ _ _

theorem decode_top {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd} {C : ExtOrd}
    (hC : SelfVis j C) (hS : ∀ a ∈ S, ofOrd a ≤ C) : decode j S G C ⊤ = C :=
  le_antisymm (decode_le hC hS _) (decode_tail le_top)

theorem initial_gap_reaches {j : ℕ} {a : Ordinal.{0}} {G : Finset ExtOrd}
    {C h : ExtOrd} (ha : finitePart a < j) (hh : h ∈ G)
    (hfloor : h ≤ ofOrd (limitPart a)) :
    h ≤ decode j {a} G C (ofOrd j) := by
  apply decode_gap_reaches (Finset.mem_singleton_self a) hh
  · simpa only [key, ite_eq_left (orbit_of_invisible (Finset.mem_singleton_self a) ha)]
      using hfloor
  · have hg : gapStart j {a} a = 0 := by simp [gapStart]
    rw [hg]
    apply ofOrd_le_ofOrd.mpr
    simp

theorem occupied_initial_gap {j : ℕ} {a : Ordinal.{0}} (ha : finitePart a < j) :
    occupied j {a} (ofOrd j) = ⊥ := by
  have ho := orbit_of_invisible (Finset.mem_singleton_self a) ha
  have hr : PairedSlotEncoding.rank j {a} a = 0 := by
    simp [PairedSlotEncoding.rank, PairedSlotEncoding.keys]
  have hb : block j {a} a = 2 := by simp [block, hr, ho]
  simp only [occupied, Finset.sup_singleton, piece, ite_eq_left ho, hb,
    FiniteOrbitEmbedding.ray_ofOrd, limitPart_natCast]
  have hpos : (0 : Ordinal.{0}) < ((2 : ℕ) : Ordinal.{0}) := by norm_num
  rw [ite_eq_left (mul_pos Ordinal.omega0_pos hpos)]

section Profile
variable {X : Type*} [Fintype X]

theorem decode_normalize {j : ℕ} {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C)
    (hp : ∀ d, p d ≠ ⊤) (d : X) :
    decode j (values p) G C (PairedSlotEncoding.normalize j p d) = p d := by
  rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
  · simp only [PairedSlotEncoding.normalize, hb]
    exact (decode_witness hG hC).bot
  · exact (hp d ht).elim
  · rw [normalize_ofOrd ha, ha]
    exact decode_encode (mem_values.mpr ⟨d, ha⟩)

/-- An actual outgoing witness, with no pre-existing transformation assumed. -/
theorem normalized_transforms {j : ℕ} {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (grade : X → ℕ) (hgrade : ∀ d, grade d ≤ j)
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) (hp : ∀ d, p d ≠ ⊤) :
    TransformsTo grade (PairedSlotEncoding.normalize j p) p := by
  apply (decode_witness (S := values p) hG hC).transformsTo
  intro d
  rw [decode_normalize hG hC hp d, gTop_of_le (hgrade d), min_top_right]

omit [Fintype X] in
private theorem supported_max {K : ℕ} {G : Set ExtOrd} {p : X → ExtOrd} {a b : ExtOrd}
    (ha : OrbitPrefixSupport.Supported K G p a)
    (hb : OrbitPrefixSupport.Supported K G p b) :
    OrbitPrefixSupport.Supported K G p (max a b) := by
  rcases le_total a b with h | h
  · rwa [max_eq_right h]
  · rwa [max_eq_left h]

omit [Fintype X] in
private theorem supported_sup {I : Type*} (s : Finset I) {K : ℕ} {G : Set ExtOrd}
    {p : X → ExtOrd} {f : I → ExtOrd}
    (hf : ∀ a ∈ s, OrbitPrefixSupport.Supported K G p (f a)) :
    OrbitPrefixSupport.Supported K G p (s.sup f) := by
  classical
  apply Finset.sup_induction (p := OrbitPrefixSupport.Supported K G p)
  · exact Or.inl rfl
  · intro a ha b hb
    exact supported_max ha hb
  · exact hf

omit [Fintype X] in
private theorem supported_boundary {K : ℕ} {G : Set ExtOrd} {p : X → ExtOrd} (d : X) :
    OrbitPrefixSupport.Supported K G p (p d) := by
  rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
  · exact Or.inl hb
  · exact Or.inr (Or.inr ⟨d, K, le_rfl, by rw [ht, extVisibilityReplace_top]⟩)
  · by_cases hk : finitePart a < K
    · exact Or.inr (Or.inr ⟨d, finitePart a, hk.le, by
        rw [ha, extVisibilityReplace_of_finitePart_lt hk, limitPart_add_finitePart]⟩)
    · exact Or.inr (Or.inr ⟨d, K, le_rfl, by
        rw [ha, extVisibilityReplace_of_le_finitePart (not_lt.mp hk)]⟩)

theorem piece_supported {j K : ℕ} {p : X → ExtOrd} {G : Set ExtOrd}
    (hj : j ≤ K) {a : Ordinal.{0}} (ha : a ∈ values p) (x : ExtOrd) :
    OrbitPrefixSupport.Supported K G p (piece j (values p) a x) := by
  unfold piece
  split_ifs with ho
  · obtain ⟨b, hb, hbj, hba⟩ := ho.2
    obtain ⟨d, hd⟩ := mem_values.mp hb
    have hs (i : ℕ) (hi : i ≤ j) :
        OrbitPrefixSupport.Supported K G p (ofOrd (limitPart a + i)) :=
      Or.inr (Or.inr ⟨d, i, hi.trans hj, by
        rw [hd, extVisibilityReplace_of_finitePart_lt (hbj.trans_le hj), hba]⟩)
    rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
    · exact Or.inl rfl
    · exact hs j le_rfl
    · rw [FiniteOrbitEmbedding.ray_ofOrd]
      split_ifs
      · exact Or.inl rfl
      · exact hs _ (min_le_right _ _)
      · exact hs j le_rfl
  · obtain ⟨d, hd⟩ := mem_values.mp ha
    have hs : OrbitPrefixSupport.Supported K G p (ofOrd a) := hd ▸ supported_boundary d
    rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
    · exact Or.inl rfl
    · exact hs
    · change OrbitPrefixSupport.Supported K G p (if _ then _ else _)
      split_ifs <;> first | exact Or.inl rfl | exact hs

/-- Every output, not only the represented boundary values, has orbit support. -/
theorem decode_supported {j K : ℕ} {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (hj : j ≤ K) (hC : C ∈ G) (x : ExtOrd) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (decode j (values p) G C x) := by
  apply supported_max
  · exact supported_sup _ (fun a ha => piece_supported hj ha x)
  · apply supported_max
    · apply supported_sup
      intro a _
      have hs : OrbitPrefixSupport.Supported K (G : Set ExtOrd) p
          (RightFilledGap.floor G (ofOrd (key j (values p) a))) := by
        rcases RightFilledGap.floor_eq_bot_or_mem G _ with hb | hm
        · exact Or.inl hb
        · exact Or.inr (Or.inl hm)
      rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
      · exact Or.inl rfl
      · exact hs
      · change OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (if _ then _ else _)
        split_ifs <;> first | exact Or.inl rfl | exact hs
    · rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
      · exact Or.inl rfl
      · exact Or.inr (Or.inl hC)
      · change OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (if _ then _ else _)
        split_ifs <;> first | exact Or.inl rfl | exact Or.inr (Or.inl hC)
theorem decode_other_prefix {j : ℕ} {p q : X → ExtOrd} {G : Finset ExtOrd}
    {C : ExtOrd} {h : Ordinal.{0}}
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) (hq : ∀ d, q d ≠ ⊤)
    (hh : j ≤ finitePart h)
    (hpq : ∀ d, min (p d) (ofOrd h) = min (q d) (ofOrd h))
    (d : X) (hd : p d < ofOrd h) :
    decode j (values q) G C (PairedSlotEncoding.normalize j p d) = p d := by
  rw [normalize_prefix hh hpq d hd, decode_normalize hG hC hq d]
  exact (eq_of_cap_eq_lt (hpq d) hd).symm

end Profile

end
end VaughtConjecture.Knight.PairedSlotDecoder

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.ReferenceOrbitRow
section _Consolidated_003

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

end _Consolidated_003

-- Source: VaughtConjecture.Knight.DonorRowInstall
section _Consolidated_004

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

end _Consolidated_004

-- Source: VaughtConjecture.Knight.OrbitCapCompletion
section _Consolidated_005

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

end _Consolidated_005

-- Source: VaughtConjecture.Knight.ReferenceOrbitIncoming
section _Consolidated_006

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

end _Consolidated_006
