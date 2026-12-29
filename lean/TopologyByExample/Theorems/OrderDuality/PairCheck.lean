/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderDuality.Criterion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Checking oriented pairs in a three-dimensional order complex

Enumerate simplices by descending tuples. For each triangle there must be
exactly two distinct incident tetrahedra, and their signed contributions to
the boundary must cancel. The tests use the same masks and signed face lists
as the integral homology certificates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Dual.PairCheck

open TopologyByExample.FiniteT0.Lefschetz (Chain)
open HomologyCert LinkCheck
open OrderHomologyR

variable {c : Code} {k : ℕ}

theorem represented (s : Chain c.Space k) :
    ∃ t ∈ levelTuples c k, tmask t = mask s := by
  obtain ⟨t, good, lt, len, eq⟩ := exists_tuple s
  refine ⟨t, mem_levelTuples.mpr ⟨mem_allTuples good lt, len⟩, ?_⟩
  rw [mask, ← eq, cm_maskSet (testBit_tmask_lt lt)]

theorem bounded (h : levelTuples c 5 = []) : FiniteT0.NoSpecializationChain c.Space 4 := by
  classical
  intro f inj hf
  let t := Finset.univ.image f
  have ht : IsChain (· ≤ ·) (t : Set c.Space) := by
    intro a ha b hb _
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hb
    rcases le_total i j with le | le
    · exact Or.inl (Topology.IsUpperSet.specializes_iff_le.mp (hf i j le))
    · exact Or.inr (Topology.IsUpperSet.specializes_iff_le.mp (hf j i le))
  have card : t.card = 5 := by simp [t, Finset.card_image_of_injective _ inj]
  obtain ⟨_, mem, _⟩ := represented (⟨t, ht, card⟩ : Chain c.Space 5)
  simp [h] at mem

/-- Kronecker delta on simplex masks. -/
def delta (m j : ℕ) : ℤ := if j == m then 1 else 0

theorem evaluate (r : Chain c.Space k) (z : ChainSpace ℤ c.Space k) :
    cochain ℤ (delta (mask r)) k z = z r := by
  classical
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add _ _ ih ih' => rw [map_add, Finsupp.add_apply, ih, ih']
  | single t m =>
    simp [cochain, delta, show cm t.carrier = mask t from rfl, mask_inj.eq_iff,
      Finsupp.single_apply]

theorem decode {t : List ℕ} (valid : validT c t = true) (len : t.length = 4) :
    ∃ b : Chain c.Space 4, mask b = tmask t ∧
      ∀ r : Chain c.Space 3, incidence r b = pairing (delta (mask r)) (faces t) := by
  obtain ⟨good, lt⟩ := good_of_validT valid
  let b : Chain c.Space 4 :=
    ⟨_, good.isChain, (card_maskSet good.nodup lt).trans len⟩
  refine ⟨b, cm_maskSet (testBit_tmask_lt lt), fun r ↦ ?_⟩
  have ht : Tup c (3 + 1) t := ⟨good, lt, len⟩
  have eq := cochain_boundary_vecM (R := ℤ) (delta (mask r)) ht
  rw [vecM_tuple (R := ℤ) b ht rfl, evaluate, Int.cast_id] at eq
  exact eq

/-- Tetrahedra listed in the positive orientation have coefficient one. -/
def colour (pos : List ℕ) (m : ℕ) : ℤ := if pos.contains m then 1 else -1

theorem unit (pos : List ℕ) (m : ℕ) : colour pos m * colour pos m = 1 := by
  unfold colour
  split <;> decide

/-- Union of the vertex sets in a list of flags. -/
def support (ts : List (List ℕ)) : ℕ := ts.rec 0 fun t _ m ↦ tmask t ||| m

/-- Split the list into intervals and prune intervals missing a required vertex. -/
def selectFlags (depth : ℕ) : List (List ℕ) → ℕ → List (List ℕ) :=
  depth.rec (fun ts m ↦ lfilter (fun t ↦ sub m (tmask t)) ts) fun _ ih ts m ↦
    bif subMask m (support ts) then
      let k := llen ts / 2
      lapp (ih (ts.take k) m) (ih (ts.drop k) m)
    else []

private theorem in_support {ts : List (List ℕ)} {t : List ℕ} (ht : t ∈ ts) {i : ℕ}
    (h : (tmask t).testBit i = true) : (support ts).testBit i = true := by
  induction ts with
  | nil => contradiction
  | cons u ts ih =>
    change (tmask u ||| support ts).testBit i = true
    rw [Nat.testBit_lor, Bool.or_eq_true]
    rcases List.mem_cons.mp ht with rfl | hm
    · exact Or.inl h
    · exact Or.inr (ih hm)

theorem selectFlags_eq (d : ℕ) (ts : List (List ℕ)) (m : ℕ) :
    selectFlags d ts m = ts.filter (fun t ↦ sub m (tmask t)) := by
  induction d generalizing ts with
  | zero => exact lfilter_eq _ _
  | succ d ih =>
    let k := llen ts / 2
    change (bif subMask m (support ts) then
      lapp (selectFlags d (ts.take k) m) (selectFlags d (ts.drop k) m) else []) = _
    cases h : subMask m (support ts) with
    | false =>
      apply Eq.symm
      apply List.filter_eq_nil_iff.mpr
      intro t ht e
      rw [sub, beq_iff_eq] at e
      have hm : subMask m (tmask t) = true := Nat.beq_eq.mpr e
      exact Bool.false_ne_true (h.symm.trans (subMask_eq_true.mpr fun i hi ↦
        in_support ht (subMask_eq_true.mp hm i hi)))
    | true =>
      rw [Bool.cond_true, lapp_eq, ih, ih, ← List.filter_append, List.take_append_drop]

/-- Check one triangle against a complete enumeration of tetrahedra. -/
def pair (flags : List (List ℕ)) (pos : List ℕ) (m : ℕ) : Bool :=
  match selectFlags 7 flags m with
  | [a, b] => tmask a != tmask b &&
      pairing (delta m) (faces a) * colour pos (tmask a) ==
      -(pairing (delta m) (faces b) * colour pos (tmask b))
  | _ => false

theorem pair_sound {pos : List ℕ} (ok : (levelTuples c 4).all (validT c) = true)
    (r : Chain c.Space 3) (h : pair (levelTuples c 4) pos (mask r) = true) :
    ∃ a b : Chain c.Space 4, a ≠ b ∧
      (∀ t : Chain c.Space 4, t = a ∨ t = b ↔ r.carrier ⊆ t.carrier) ∧
      incidence r a * colour pos (mask a) = -(incidence r b * colour pos (mask b)) := by
  rw [pair, selectFlags_eq] at h
  split at h
  next s t eq =>
    simp only [Bool.and_eq_true, bne_iff_ne, beq_iff_eq] at h
    have mem (u : List ℕ) : u ∈ levelTuples c 4 ∧ sub (mask r) (tmask u) = true ↔
        u = s ∨ u = t := by
      rw [← List.mem_filter (p := fun t ↦ sub (mask r) (tmask t)), eq]
      simp
    have hs := (mem s).mpr (Or.inl rfl)
    have ht := (mem t).mpr (Or.inr rfl)
    obtain ⟨a, ha, ea⟩ := decode (List.all_eq_true.mp ok s hs.1) (mem_levelTuples.mp hs.1).2
    obtain ⟨b, hb, eb⟩ := decode (List.all_eq_true.mp ok t ht.1) (mem_levelTuples.mp ht.1).2
    refine ⟨a, b, fun e ↦ h.1 (ha.symm.trans ((congrArg mask e).trans hb)), ?_, ?_⟩
    · intro u
      rw [← sub_iff]
      constructor
      · rintro (rfl | rfl)
        · rw [ha]; exact hs.2
        · rw [hb]; exact ht.2
      intro hit
      obtain ⟨v, hv, ev⟩ := represented u
      rw [← ev] at hit
      rcases (mem v).mp ⟨hv, hit⟩ with rfl | rfl
      · exact Or.inl (mask_inj (ev.symm.trans ha.symm))
      · exact Or.inr (mask_inj (ev.symm.trans hb.symm))
    · rw [ea, eb, ha, hb]
      exact h.2
  next => contradiction

end TopologyByExample.FinitePoset.Dual.PairCheck
