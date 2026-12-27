/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.OmegaOneRandom.SmallNonmeagre
import Mathlib.Data.Set.Finite.List
import TopologyByExample.Forcing.Arithmetic.Choice

/-!
# Points which are not meagre after a continuous reading

Let `V ⊆ W` be transitive models with the same `ℵ₁` such that every function in `W` is bounded by a
function in `V`, and every set of natural numbers in `W` is read continuously by codes in `V` from a
member of a small family of `W`. If the uniformity number of the ideal of meagre sets is `ℵ₁` in
`V`, then it is `ℵ₁` in `W`.

For the proof we regard a point `x` of the Cantor space as a name for a point. The place `i` with
`x i = 1` stands for the pair of strings with a code given by `i`: if the first string is an initial
segment of the point `y` from which we read, the second one is appended to the value. So a finite
string `s` has a value `ev s y`, which is a finite string, and depends on finitely many bits of `y`
only. Given a sequence of dense sets read from `y`, the set of the strings `s` such that `ev s y`
meets the dense set with index `k` for all `y` is dense and belongs to `V`, by compactness of the
Cantor space. So a point `x` in a set of `V` which is not meagre has a value which meets all the
dense sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OmegaOneRandom

open TransitiveModel PartitionTight Encodable

/-! ### The value of a string -/

/-- The pair of strings with a code given by the number. -/
private def instr (i : ℕ) : Str × Str := (decode i.unpair.1).getD ([], [])

/-- The part of the value given by the place `i`. -/
private def piece (ρ : Str) (i : ℕ) (b : Option Bool) : Str :=
  if b = some true ∧ (instr i).1.length ≤ i ∧ ρ.take (instr i).1.length = (instr i).1 then
    (instr i).2 else []

/-- The value of the string `s` at the points which extend `ρ`. -/
private def ev (s ρ : Str) : Str := (List.range s.length).flatMap fun i ↦ piece ρ i s[i]?

private theorem primrec_ev : Primrec₂ ev := by
  have hi : Primrec instr := Primrec.option_getD.comp
    (Primrec.decode.comp (Primrec.fst.comp Primrec.unpair)) (Primrec.const _)
  have h1 : Primrec fun q : (Str × Str) × ℕ ↦ instr q.2 := hi.comp Primrec.snd
  have h2 : Primrec fun q : (Str × Str) × ℕ ↦ (instr q.2).1.length :=
    Primrec.list_length.comp (Primrec.fst.comp h1)
  have h3 : Primrec fun q : (Str × Str) × ℕ ↦ piece q.1.2 q.2 q.1.1[q.2]? := by
    unfold piece
    refine Primrec.ite ?_ (Primrec.snd.comp h1) (Primrec.const _)
    refine PrimrecPred.and (Primrec.eq.comp (Primrec.list_getElem?.comp
      (Primrec.fst.comp Primrec.fst) Primrec.snd) (Primrec.const _)) (PrimrecPred.and ?_ ?_)
    · exact Primrec.nat_le.comp h2 Primrec.snd
    · exact Primrec.eq.comp (Primrec.list_take.comp h2 (Primrec.snd.comp Primrec.fst))
        (Primrec.fst.comp h1)
  exact Primrec.list_flatMap (Primrec.list_range.comp (Primrec.list_length.comp Primrec.fst)) h3

private theorem ev_snoc (s ρ : Str) (b : Bool) :
    ev (s ++ [b]) ρ = ev s ρ ++ piece ρ s.length (some b) := by
  unfold ev
  rw [List.length_append, List.length_singleton, List.range_succ, List.flatMap_append]
  congr 1
  · refine List.flatMap_congr fun i hi ↦ ?_
    rw [List.getElem?_append_left (List.mem_range.mp hi)]
  · simp

private theorem ev_mono {s s' : Str} (h : s <+: s') (ρ : Str) : ev s ρ <+: ev s' ρ := by
  obtain ⟨r, rfl⟩ := h
  induction r using List.reverseRecOn with
  | nil => simp
  | append_singleton r b ih =>
    rw [← List.append_assoc, ev_snoc]
    exact ih.trans (List.prefix_append _ _)

/-- The value depends on an initial segment of the point only. -/
private theorem ev_congr {s ρ ρ' : Str} (h : ρ <+: ρ') (hs : s.length ≤ ρ.length) :
    ev s ρ = ev s ρ' := by
  refine List.flatMap_congr fun i hi ↦ ?_
  have hi := List.mem_range.mp hi
  unfold piece
  by_cases hl : (instr i).1.length ≤ i
  · obtain ⟨r, rfl⟩ := h
    rw [List.take_append_of_le_length (by omega)]
  · simp [hl]

private theorem ev_zeros (s ρ : Str) (m : ℕ) : ev (s ++ List.replicate m false) ρ = ev s ρ := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [List.replicate_succ', ← List.append_assoc, ev_snoc, ih]
    simp [piece]

/-- The string which is appended by an instruction. -/
private def add (ρ : Str) (p : Str × Str) : Str := if ρ.take p.1.length = p.1 then p.2 else []

private theorem exists_add (s : Str) (p : Str × Str) :
    ∃ s', s <+: s' ∧ ∀ ρ, ev s' ρ = ev s ρ ++ add ρ p := by
  let i := Nat.pair (encode p) s.length
  have hi : s.length ≤ i := Nat.right_le_pair _ _
  have hp : instr i = p := by simp [instr, i]
  have hl : p.1.length ≤ i := (PartitionTight.length_le_encode p.1).trans
    ((Nat.left_le_pair (encode p.1) (encode p.2)).trans (Nat.left_le_pair (encode p) s.length))
  refine ⟨s ++ List.replicate (i - s.length) false ++ [true],
    (List.prefix_append _ _).trans (List.prefix_append _ _), fun ρ ↦ ?_⟩
  rw [ev_snoc, ev_zeros, List.length_append, List.length_replicate, Nat.add_sub_cancel' hi]
  simp [piece, add, hp, hl]

private theorem exists_adds (s : Str) (E : List (Str × Str)) :
    ∃ s', s <+: s' ∧ ∀ ρ, ev s' ρ = ev s ρ ++ E.flatMap (add ρ) := by
  induction E using List.reverseRecOn with
  | nil => exact ⟨s, List.prefix_refl s, by simp⟩
  | append_singleton E p ih =>
    obtain ⟨s', hs, h⟩ := ih
    obtain ⟨s'', hs', h'⟩ := exists_add s' p
    exact ⟨s'', hs.trans hs', fun ρ ↦ by simp [h', h]⟩

/-- Of instructions with different strings of the same length only one is used. -/
private theorem flatMap_add {L : ℕ} {ρ : Str} (w : Str → Str) {l : List Str} (hl : l.Nodup)
    (hL : ∀ σ ∈ l, σ.length = L) (hρ : ρ.take L ∈ l) :
    (l.map fun σ ↦ (σ, w σ)).flatMap (add ρ) = w (ρ.take L) := by
  have h0 (l : List Str) (hL : ∀ σ ∈ l, σ.length = L) (h : ρ.take L ∉ l) :
      (l.map fun σ ↦ (σ, w σ)).flatMap (add ρ) = [] := by
    refine List.flatMap_eq_nil_iff.mpr fun p hp ↦ ?_
    obtain ⟨σ, hσ, rfl⟩ := List.mem_map.mp hp
    refine ite_eq_right fun he ↦ h ?_
    rw [hL σ hσ] at he
    exact he ▸ hσ
  induction l with
  | nil => simp at hρ
  | cons σ l ih =>
    obtain ⟨hσ, hl⟩ := List.nodup_cons.mp hl
    have hL' : ∀ τ ∈ l, τ.length = L := fun τ h ↦ hL τ (List.mem_cons_of_mem _ h)
    have hσL := hL σ List.mem_cons_self
    rw [List.map_cons, List.flatMap_cons]
    by_cases h : ρ.take L = σ
    · rw [h0 l hL' (h ▸ hσ), add, ite_eq_left (by simpa [hσL] using h), h, List.append_nil]
    · rw [add, ite_eq_right (by simpa [hσL] using h), List.nil_append]
      exact ih hl hL' ((List.mem_cons.mp hρ).resolve_left h)

/-! ### The value of a point -/

/-- The value of the point given by `S` at the point given by `Y`. -/
private def value (S Y : Set ℕ) : Set ℕ :=
  {n | ∃ s ρ : Str, s.length ≤ ρ.length ∧
    (∀ (i : ℕ) (b : Bool), s[i]? = some b → (i ∈ S ↔ b = true)) ∧
    (∀ (i : ℕ) (b : Bool), ρ[i]? = some b → (i ∈ Y ↔ b = true)) ∧ (ev s ρ)[n]? = some true}

private theorem uar_value {W : Set ZFSet.{u}} [TransitiveModel W] :
    UAr W fun S Y (n : ℕ) ↦ n ∈ value S Y := by
  simp only [value, Set.mem_ofPred_eq]
  uarith [primrec_ev]

private theorem ev_eq_seg (S Y : Set ℕ) {l m : ℕ} (h : l ≤ m) :
    seg (pt (value S Y)) (ev (seg (pt S) l) (seg (pt Y) m)).length =
      ev (seg (pt S) l) (seg (pt Y) m) := by
  have hseg (S : Set ℕ) (l : ℕ) : ∀ (i : ℕ) (b : Bool), (seg (pt S) l)[i]? = some b →
      (i ∈ S ↔ b = true) := seg_pt_iff.mp (by simp)
  refine seg_pt_iff.mpr fun i b hb ↦ ?_
  constructor
  · rintro ⟨s, ρ, hle, hs, hρ, hi⟩
    have hs := seg_pt_iff.mpr hs
    have hρ := seg_pt_iff.mpr hρ
    let N := max m ρ.length
    have h1 : ev (seg (pt S) l) (seg (pt Y) m) = ev (seg (pt S) l) (seg (pt Y) N) :=
      ev_congr (seg_prefix _ (le_max_left _ _)) (by simpa using h)
    have h2 : ev s ρ = ev s (seg (pt Y) N) := by
      refine ev_congr ?_ hle
      conv_lhs => rw [← hρ]
      exact seg_prefix _ (le_max_right _ _)
    rw [h1] at hb
    rw [h2] at hi
    have h3 := ev_mono (seg_prefix (pt S) (le_max_left l s.length)) (seg (pt Y) N)
    have h4 := ev_mono (seg_prefix (pt S) (le_max_right l s.length)) (seg (pt Y) N)
    rw [hs] at h4
    obtain ⟨r, hr⟩ := h3
    obtain ⟨r', hr'⟩ := h4
    have h5 : (ev (seg (pt S) (max l s.length)) (seg (pt Y) N))[i]? = some b := by
      rw [← hr, List.getElem?_append_left (List.getElem?_eq_some_iff.mp hb).1, hb]
    have h6 : (ev (seg (pt S) (max l s.length)) (seg (pt Y) N))[i]? = some true := by
      rw [← hr', List.getElem?_append_left (List.getElem?_eq_some_iff.mp hi).1, hi]
    exact Option.some.inj (h5.symm.trans h6)
  · rintro rfl
    exact ⟨_, _, by simpa using h, hseg S l, hseg Y m, hb⟩

/-! ### Readings -/

/-- The relations `P` and `Q` in the family `𝒱` decide for each number, from finitely many bits of a
point, whether it belongs to a set. -/
structure Reading (𝒱 : Set (Set ℕ)) (P Q : ℕ → Str → Prop) : Prop where
  /-- The positive decisions belong to the family. -/
  arP : Ar 𝒱 fun p : ℕ × Str ↦ P p.1 p.2
  /-- The negative decisions belong to the family. -/
  arQ : Ar 𝒱 fun p : ℕ × Str ↦ Q p.1 p.2
  /-- Positive decisions are kept. -/
  monoP : ∀ m ρ ρ', ρ <+: ρ' → P m ρ → P m ρ'
  /-- Negative decisions are kept. -/
  monoQ : ∀ m ρ ρ', ρ <+: ρ' → Q m ρ → Q m ρ'
  /-- All strings of a certain length decide. -/
  total : ∀ m, ∃ L, ∀ ρ : Str, L ≤ ρ.length → P m ρ ∨ Q m ρ

/-- The reading gives the set `D` at the point given by `Y`. -/
structure Reads (P Q : ℕ → Str → Prop) (Y D : Set ℕ) : Prop where
  /-- Positive decisions are correct. -/
  pos : ∀ m L, P m (seg (pt Y) L) → m ∈ D
  /-- Negative decisions are correct. -/
  neg : ∀ m L, Q m (seg (pt Y) L) → m ∉ D

variable {𝒱 : Set (Set ℕ)} {P Q : ℕ → Str → Prop}

/-- The string `t` extends `s₀`, and it belongs to the dense set with index `k` according to the
reading, unless no string within the bound does. -/
private def Next (P Q : ℕ → Str → Prop) (f : ℕ → ℕ) (k : ℕ) (s₀ ρ t : Str) : Prop :=
  s₀ <+: t ∧ (P (Nat.pair k (encode t)) ρ ∨ ∀ t' : Str, s₀ <+: t' →
    encode t' ≤ f (Nat.pair k (encode s₀)) → Q (Nat.pair k (encode t')) ρ)

/-- The value of `s` meets the dense set with index `k` at all points. -/
private def Good (P Q : ℕ → Str → Prop) (f : ℕ → ℕ) (k : ℕ) (s : Str) : Prop :=
  ∃ L : ℕ, s.length ≤ L ∧ ∀ ρ : Str, ρ.length = L →
    ∃ s₀ t : Str, s₀ <+: ev s ρ ∧ t <+: ev s ρ ∧ Next P Q f k s₀ ρ t

private theorem exists_next (h : Reading 𝒱 P Q) (f : ℕ → ℕ) (k : ℕ) (s₀ : Str) :
    ∃ L, ∀ ρ : Str, L ≤ ρ.length → ∃ t, Next P Q f k s₀ ρ t := by
  choose L hL using h.total
  refine ⟨(Finset.range (f (Nat.pair k (encode s₀)) + 1)).sup fun i ↦ L (Nat.pair k i),
    fun ρ hρ ↦ ?_⟩
  by_cases ht : ∃ t : Str, s₀ <+: t ∧ P (Nat.pair k (encode t)) ρ
  · obtain ⟨t, ht, hP⟩ := ht
    exact ⟨t, ht, .inl hP⟩
  · refine ⟨s₀, List.prefix_refl _, .inr fun t' ht' hle ↦ ?_⟩
    refine (hL _ ρ (le_trans ?_ hρ)).resolve_left fun hP ↦ ht ⟨t', ht', hP⟩
    exact Finset.le_sup (f := fun i ↦ L (Nat.pair k i))
      (Finset.mem_range.mpr (Nat.lt_succ_of_le hle))

/-- Each string has an extension whose value meets the dense set at all points. -/
private theorem exists_good (h : Reading 𝒱 P Q) (f : ℕ → ℕ) (k : ℕ) (s : Str) :
    ∃ s', s <+: s' ∧ Good P Q f k s' := by
  classical
  let lev (L : ℕ) : List Str := (List.finite_length_eq Bool L).toFinset.toList
  have hlev (L : ℕ) (σ : Str) : σ ∈ lev L ↔ σ.length = L := by simp [lev]
  choose B hB using exists_next h f k
  let L := max s.length ((lev s.length).toFinset.sup fun σ ↦ B (ev s σ))
  have hsL : s.length ≤ L := le_max_left _ _
  have hex (σ : Str) : ∃ t, σ.length = L → Next P Q f k (ev s σ) σ t := by
    by_cases hσ : σ.length = L
    · have h1 : (σ.take s.length).length = s.length := by simp [hσ, hsL]
      have h2 : ev s (σ.take s.length) = ev s σ := ev_congr (List.take_prefix _ _) h1.ge
      have h3 : B (ev s σ) ≤ L := by
        rw [← h2]
        exact (Finset.le_sup (f := fun σ ↦ B (ev s σ))
          (List.mem_toFinset.mpr ((hlev _ _).mpr h1))).trans (le_max_right _ _)
      obtain ⟨t, ht⟩ := hB (ev s σ) σ (h3.trans hσ.ge)
      exact ⟨t, fun _ ↦ ht⟩
    · exact ⟨[], fun h ↦ (hσ h).elim⟩
  choose t ht using hex
  obtain ⟨s', hs, hs'⟩ := exists_adds s
    ((lev L).map fun σ ↦ (σ, (t σ).drop (ev s σ).length))
  refine ⟨s', hs, max s'.length L, le_max_left _ _, fun ρ hρ ↦ ?_⟩
  have hLρ : L ≤ ρ.length := hρ ▸ le_max_right _ _
  have h1 : (ρ.take L).length = L := by simp [hLρ]
  have h2 : ev s (ρ.take L) = ev s ρ := ev_congr (List.take_prefix _ _) (h1.symm ▸ hsL)
  obtain ⟨h3, h4⟩ := ht _ h1
  have h5 : ev s' ρ = t (ρ.take L) := by
    rw [hs', flatMap_add (L := L) (fun σ ↦ (t σ).drop (ev s σ).length)
      (Finset.nodup_toList _) (fun σ ↦ (hlev L σ).mp) ((hlev L _).mpr h1), ← h2]
    obtain ⟨r, hr⟩ := h3
    rw [← hr, List.drop_left]
  refine ⟨ev s (ρ.take L), t (ρ.take L), h5 ▸ h3, h5 ▸ List.prefix_refl _, h3, ?_⟩
  exact h4.imp (h.monoP _ _ _ (List.take_prefix _ _))
    fun h6 t' ht' hle ↦ h.monoQ _ _ _ (List.take_prefix _ _) (h6 t' ht' hle)

private theorem ar_good (h𝒱 : ArithClosed 𝒱) (h : Reading 𝒱 P Q) {f : ℕ → ℕ}
    (hf : Ar 𝒱 fun p : ℕ × ℕ ↦ f p.1 = p.2) : Ar 𝒱 fun p : ℕ × Str ↦ Good P Q f p.1 p.2 := by
  obtain ⟨P', hP, hP'⟩ : ∃ A : ℕ × Str → Prop, Ar 𝒱 A ∧ ∀ m ρ, P m ρ ↔ A (m, ρ) :=
    ⟨_, h.arP, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨Q', hQ, hQ'⟩ : ∃ A : ℕ × Str → Prop, Ar 𝒱 A ∧ ∀ m ρ, Q m ρ ↔ A (m, ρ) :=
    ⟨_, h.arQ, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨F, hF, hF'⟩ : ∃ A : ℕ × ℕ → Prop, Ar 𝒱 A ∧ ∀ n v, f n = v ↔ A (n, v) :=
    ⟨_, hf, fun _ _ ↦ Iff.rfl⟩
  have hle (n v : ℕ) : v ≤ f n ↔ ∃ w : ℕ, F (n, w) ∧ v ≤ w := by simp [← hF']
  have hN : Ar 𝒱 fun p : (ℕ × Str) × Str × Str ↦ Next P Q f p.1.1 p.1.2 p.2.1 p.2.2 := by
    simp only [Next, hP', hQ', hle]
    arith h𝒱 [hP, hQ, hF, Primrec₂.natPair]
  obtain ⟨N, hN, hN'⟩ : ∃ A : (ℕ × Str) × Str × Str → Prop, Ar 𝒱 A ∧
      ∀ k s ρ t, Next P Q f k s ρ t ↔ A ((k, s), ρ, t) := ⟨_, hN, fun _ _ _ _ ↦ Iff.rfl⟩
  simp only [Good, hN']
  arith h𝒱 [hN, primrec_ev]

/-- **Values of points.** For each reading of a dense code there is a dense code of the family `𝒱`
such that the values of the points which meet it meet the code which is read. -/
private theorem exists_denseCode (h𝒱 : ArithClosed 𝒱) (h : Reading 𝒱 P Q) {f : ℕ → ℕ}
    (hf : Ar 𝒱 fun p : ℕ × ℕ ↦ f p.1 = p.2) : ∃ E ∈ 𝒱, DenseCode E ∧ ∀ S Y D, Reads P Q Y D →
      (∀ (k : ℕ) (s : Str), ∃ t : Str, s <+: t ∧ encode t ≤ f (Nat.pair k (encode s)) ∧
        Nat.pair k (encode t) ∈ D) → MeetsAll S E → MeetsAll (value S Y) D := by
  obtain ⟨A, hA, hA'⟩ : ∃ A : ℕ × Str → Prop, Ar 𝒱 A ∧ ∀ k s, Good P Q f k s ↔ A (k, s) :=
    ⟨_, ar_good h𝒱 h hf, fun _ _ ↦ Iff.rfl⟩
  have hE : Ar 𝒱 fun n : ℕ ↦ ∃ (k : ℕ) (s : Str), n = Nat.pair k (encode s) ∧ A (k, s) := by
    arith h𝒱 [hA, Primrec₂.natPair]
  refine ⟨{n | ∃ (k : ℕ) (s : Str), n = Nat.pair k (encode s) ∧ A (k, s)},
    by unfold Ar at hE; simpa using hE, fun k s ↦ ?_, fun S Y D hR hD hS k ↦ ?_⟩
  · obtain ⟨t, hst, ht⟩ := exists_good h f k s
    exact ⟨t, hst, k, t, rfl, (hA' k t).mp ht⟩
  · obtain ⟨l, k', s, he, hs⟩ := hS k
    obtain ⟨rfl, he'⟩ := Nat.pair_eq_pair.mp he
    obtain rfl := encode_injective he'
    obtain ⟨L, hlL, hL⟩ := (hA' _ _).mpr hs
    obtain ⟨s₀, t, -, ht, -, h1⟩ := hL (seg (pt Y) L) (by simp)
    have h2 := ev_eq_seg S Y (l := l) (m := L) (by simpa using hlL)
    rw [← h2] at ht
    refine ⟨t.length, ?_⟩
    rw [← eq_seg ht]
    rcases h1 with h1 | h1
    · exact hR.pos _ _ h1
    · obtain ⟨t', ht', hle, hD'⟩ := hD k s₀
      exact (hR.neg _ _ (h1 t' ht' hle) hD').elim

/-! ### The transfer -/

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ℛ : Set (Set ℕ)}

/-- **Transfer of the uniformity number.** Suppose that the functions in `W` are bounded by
functions in `V`, and that each set of natural numbers in `W` is read by codes in `V` from a member
of a small family of `W`. If the uniformity number of the ideal of meagre sets is `ℵ₁` in `V`, then
it is `ℵ₁` in `W`. -/
theorem meagreUniformityEqAleph1In_of_reading (hVW : V ⊆ W) (h1 : aleph1In V = aleph1In W)
    (hℛ : SmallIn W ℛ)
    (hb : ∀ a : ℕ → ℕ, gr a ∈ reals W → ∃ f : ℕ → ℕ, gr f ∈ reals V ∧ ∀ n, a n ≤ f n)
    (hr : ∀ D ∈ reals W, ∃ Y ∈ ℛ, ∃ P Q, Reading (reals V) P Q ∧ Reads P Q Y D)
    (h : MeagreUniformityEqAleph1In V) : MeagreUniformityEqAleph1In W := by
  have h𝒱 := arithClosed_reals (V := V)
  have h𝒲 := arithClosed_reals (V := W)
  obtain ⟨𝒜, h𝒜, hA⟩ := exists_small_of_meagreUniformity h
  refine meagreUniformityEqAleph1In_of_small
    (smallIn_image₂ (h𝒜.mono hVW h1) hℛ uar_value) fun D hD hDd ↦ ?_
  obtain ⟨Y, hY, P, Q, hPQ, hR⟩ := hr D hD
  have hD' : Ar (reals W) fun n : ℕ ↦ n ∈ D := by unfold Ar; simpa using hD
  obtain ⟨a, ha, haA⟩ := RandomGuess.exists_choice h𝒲 (R := fun n v : ℕ ↦ ∀ (k : ℕ) (s : Str),
      n = Nat.pair k (encode s) → ∃ t : Str, v = encode t ∧ s <+: t ∧ Nat.pair k v ∈ D)
    (by arith h𝒲 [hD', Primrec₂.natPair]) fun n ↦ by
      by_cases hn : ∃ (k : ℕ) (s : Str), n = Nat.pair k (encode s)
      · obtain ⟨k, s, rfl⟩ := hn
        obtain ⟨t, hst, ht⟩ := hDd k s
        refine ⟨encode t, fun k' s' he ↦ ?_⟩
        obtain ⟨rfl, he'⟩ := Nat.pair_eq_pair.mp he
        obtain rfl := encode_injective he'
        exact ⟨t, rfl, hst, ht⟩
      · exact ⟨0, fun k s h ↦ (hn ⟨k, s, h⟩).elim⟩
  obtain ⟨f, hf, haf⟩ := hb a ((ar_gr h𝒲).mp haA)
  obtain ⟨E, hE, hEd, hEm⟩ := exists_denseCode h𝒱 hPQ ((ar_gr h𝒱).mpr hf)
  obtain ⟨S, hS, hSE⟩ := hA E hE hEd
  refine ⟨_, ⟨S, hS, Y, hY, rfl⟩, hEm S Y D hR (fun k s ↦ ?_) hSE⟩
  obtain ⟨t, h2, hst, ht⟩ := ha _ k s rfl
  exact ⟨t, hst, h2 ▸ haf _, h2 ▸ ht⟩

end TopologyByExample.Forcing.OmegaOneRandom
