/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderDuality.Incidence
public import TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart01
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Checking local elimination orders by bit masks

Each removal specifies a triangle mask and the vertex of the corresponding
forest at which it is a leaf. For the dual forest this vertex is a tetrahedron.
For the other forest it is an edge of the original complex through the centre
of the star. We validate these simplices against the actual finite order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Dual.LinkCheck

open TopologyByExample.FiniteT0.Lefschetz (Chain)
open HomologyCert

variable {c : Code} {k : ℕ}

/-- Mask of the vertices of a simplex. -/
noncomputable def mask (s : Chain c.Space k) : ℕ := cm s.carrier

theorem bit (s : Chain c.Space k) (x : c.Space) :
    (mask s).testBit x.val = true ↔ x ∈ s.carrier := by
  rw [mask, testBit_cm, decide_eq_true_eq]
  exact ⟨fun ⟨y, h, eq⟩ ↦ val_injective eq ▸ h, fun h ↦ ⟨x, h, rfl⟩⟩

theorem mask_inj : Function.Injective (mask (c := c) (k := k)) := by
  intro a b eq
  apply Chain.ext
  ext x
  rw [← bit, ← bit, eq]

/-- Set inclusion on natural number masks. -/
def sub (a b : ℕ) : Bool := (a &&& b) == a

theorem sub_iff {j : ℕ} (a : Chain c.Space j) (b : Chain c.Space k) :
    sub (mask a) (mask b) = true ↔ a.carrier ⊆ b.carrier := by
  rw [sub, beq_iff_eq]
  constructor
  · intro h x hx
    have eq := congrArg (fun m ↦ Nat.testBit m x.val) h
    simpa [Nat.testBit_and, (bit a x).mpr hx, bit] using eq
  · intro h
    apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_and]
    by_cases ha : (mask a).testBit i = true
    · obtain ⟨x, hx, rfl⟩ := of_decide_eq_true ((testBit_cm a.carrier i).symm.trans ha)
      rw [(bit b x).mpr (h hx), Bool.and_true]
    · simp [Bool.eq_false_iff.mpr ha]

/-- A triangle mask and a pivot simplex in decreasing label order. -/
abbrev Step := ℕ × List ℕ

/-- Check each pivot against the remaining triangle masks. -/
def check (valid : List ℕ → Bool) (hit : ℕ → ℕ → Bool) : List Step → Bool
  | [] => true
  | (r, t) :: l =>
    valid t && hit (tmask t) r && l.all (fun a ↦ !hit (tmask t) a.1) && check valid hit l

theorem check_sound {E : Type*} (touch : E → Chain c.Space 3 → Prop)
    (valid : List ℕ → Bool) (hit : ℕ → ℕ → Bool)
    (sound : ∀ t, valid t = true → ∃ e, ∀ r, touch e r ↔ hit (tmask t) (mask r) = true)
    (l : List Step) (h : check valid hit l = true) :
    Peel touch {r | mask r ∈ l.map Prod.fst} := by
  induction l with
  | nil => simpa using peel_empty touch
  | cons a l ih =>
    obtain ⟨m, t⟩ := a
    simp only [check, Bool.and_eq_true, List.all_eq_true, Bool.not_eq_true'] at h
    obtain ⟨⟨⟨vt, hm⟩, tail⟩, rest⟩ := h
    obtain ⟨e, he⟩ := sound t vt
    intro s sub ne
    by_cases has : ∃ r ∈ s, mask r = m
    · obtain ⟨r, hr, rfl⟩ := has
      refine ⟨e, r, hr, (he r).mpr hm, fun b hb meet ↦ ?_⟩
      rcases List.mem_cons.mp (sub hb) with eq | mem
      · exact mask_inj eq
      obtain ⟨a, ha, eq⟩ := List.mem_map.mp mem
      exact False.elim <| Bool.false_ne_true ((tail a ha).symm.trans (eq.symm ▸ (he b).mp meet))
    · exact ih rest s (fun b hb ↦ (List.mem_cons.mp (sub hb)).resolve_left
        fun eq ↦ has ⟨b, hb, eq⟩) ne

theorem pivot {t : List ℕ} (h : validT c t = true) (len : t.length = k) :
    ∃ p : Chain c.Space k, mask p = tmask t := by
  obtain ⟨good, lt⟩ := good_of_validT h
  subst k
  exact ⟨good.chain lt, cm_maskSet (testBit_tmask_lt lt)⟩

/-- The two forests at a vertex. The first is a set of triangles with leaf
tetrahedra and the second has leaf edges through the given vertex. -/
def Resolved {P : Type*} [PartialOrder P] (x : P) : Prop :=
  ∃ s : Set (Chain P 3), s.Finite ∧
    Peel (fun (b : Chain P 4) r ↦ r.carrier ⊆ b.carrier) s ∧
    Peel (Chambers.through x) {r | x ∈ r.carrier ∧ r ∉ s}

/-- The complete list of triangle masks, computed by chain enumeration. -/
def triangles (c : Code) := (levelTuples c 3).map tmask

theorem triangle_mem (r : Chain c.Space 3) : mask r ∈ triangles c := by
  obtain ⟨t, good, lt, len, eq⟩ := exists_tuple r
  refine List.mem_map.mpr ⟨t, mem_levelTuples.mpr ⟨mem_allTuples good lt, len⟩, ?_⟩
  rw [mask, ← eq, cm_maskSet (testBit_tmask_lt lt)]

/-- Check both elimination lists and coverage of the triangles incident with a vertex. -/
def checkAt (c : Code) (ts : List ℕ) (x : ℕ) (l r : List Step) : Bool :=
  check (fun t ↦ t.length == 4 && validT c t) (fun b a ↦ sub a b) l &&
  check (fun t ↦ t.length == 2 && validT c t && (tmask t).testBit x) sub r &&
  ts.all (fun m ↦ !m.testBit x || (l ++ r).any (fun a ↦ a.1 == m))

theorem checkAt_sound {ts : List ℕ} (hts : triangles c = ts) (x : c.Space)
    {l r : List Step} (h : checkAt c ts x.val l r = true) : Resolved x := by
  simp only [checkAt, Bool.and_eq_true, List.all_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', List.any_eq_true, beq_iff_eq] at h
  obtain ⟨⟨hl, hr⟩, cover⟩ := h
  let s := {a : Chain c.Space 3 | mask a ∈ l.map Prod.fst}
  have fin : s.Finite := (List.finite_toSet _).preimage mask_inj.injOn
  refine ⟨s, fin, check_sound _ _ _ ?_ l hl, ?_⟩
  · intro t ht
    simp only [Bool.and_eq_true, beq_iff_eq] at ht
    obtain ⟨b, hb⟩ := pivot ht.2 ht.1
    exact ⟨b, fun a ↦ by rw [← hb, sub_iff]⟩
  · have hp : Peel (Chambers.through x) {a | mask a ∈ r.map Prod.fst} := by
      refine check_sound _ _ _ ?_ r hr
      intro t ht
      simp only [Bool.and_eq_true, beq_iff_eq] at ht
      obtain ⟨e, he⟩ := pivot ht.1.2 ht.1.1
      have hx := (bit e x).mp (he.symm ▸ ht.2)
      exact ⟨e, fun a ↦ by simp only [Chambers.through, hx, true_and, ← he, sub_iff]⟩
    intro u hu
    refine hp u (fun a ha ↦ ?_)
    obtain ⟨hx, no⟩ := hu ha
    obtain ⟨m, hm, eq⟩ := (cover (mask a) (hts ▸ triangle_mem a)).resolve_left
      (by rw [(bit a x).mpr hx]; decide)
    rcases List.mem_append.mp hm with left | right
    · exact (no (List.mem_map.mpr ⟨m, left, eq⟩)).elim
    · exact List.mem_map.mpr ⟨m, right, eq⟩

assert_standard_axioms checkAt_sound

end TopologyByExample.FinitePoset.Dual.LinkCheck
