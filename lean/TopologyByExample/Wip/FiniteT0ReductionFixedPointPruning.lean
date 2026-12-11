/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.MapSearchCode
public import TopologyByExample.Wip.FiniteT0ReductionFixedPointLRAT

/-!
# Sound domain pruning before fixed-point SAT search

Arc propagation preserves all monotone self-maps in its input state. An image may
also be excluded when forcing it and propagating empties some domain. These two
steps justify using the reduced domains in the SAT encoding.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.FixedPointLRAT

open MapSearch

namespace Problem

/-- Propagation halts as soon as any point has no allowed images. -/
def prune (P : MapSearch.Problem) (state : ℕ) : ℕ :=
  P.propagate (fun s ↦ hasZero P.n s P.n) P.fuel state

/-- Try forcing an image and remove it if propagation discovers a contradiction. -/
def exclude (P : MapSearch.Problem) (state x y : ℕ) : ℕ :=
  if hasZero P.n (prune P (andBlk P.n state x (1 <<< y))) P.n then
    diffBlk P.n state x (1 <<< y)
  else state

/-- Apply a list of tentative images to an existing state. -/
def pruneFrom (P : MapSearch.Problem) (state : ℕ) (probes : List (ℕ × ℕ)) : ℕ :=
  probes.foldl (fun s (x, y) ↦ prune P (exclude P s x y)) state

/-- Apply propagation and a list of tentative images to the incomparability domains. -/
def reducedState (P : MapSearch.Problem) (probes : List (ℕ × ℕ)) : ℕ :=
  pruneFrom P (prune P P.incomparableState) probes

theorem pruneFrom_append (P : MapSearch.Problem) (s : ℕ) (a b : List (ℕ × ℕ)) :
    pruneFrom P s (a ++ b) = pruneFrom P (pruneFrom P s a) b :=
  List.foldl_append

private theorem sat_prune {P : MapSearch.Problem} {f : ℕ → ℕ} {state : ℕ}
    (hwf : P.downs < 2 ^ (P.n * P.n)) (hu : P.upsValid = true)
    (hf : P.Admissible f) (hs : Sat P.n state f) : Sat P.n (prune P state) f :=
  MapSearch.Problem.sat_propagate hwf hu hf _ _ hs

private theorem sat_exclude {P : MapSearch.Problem} {f : ℕ → ℕ} {state x y : ℕ}
    (hwf : P.downs < 2 ^ (P.n * P.n)) (hu : P.upsValid = true)
    (hf : P.Admissible f) (hs : Sat P.n state f) : Sat P.n (exclude P state x y) f := by
  unfold exclude
  split
  · rename_i hempty
    apply sat_diffBlk hs
    intro hx
    cases he : (1 <<< y).testBit (f x)
    · rfl
    · have hforced := sat_andBlk hs (fun _ : x < P.n ↦ he)
      have hvalid := sat_prune hwf hu hf hforced
      have hnonempty := not_sat_of_hasZero hvalid (Nat.le_refl P.n)
      rw [hempty] at hnonempty
      cases hnonempty
  · exact hs

private theorem sat_reducedState {P : MapSearch.Problem} {f : ℕ → ℕ}
    (hwf : P.downs < 2 ^ (P.n * P.n)) (hu : P.upsValid = true)
    (hf : P.Admissible f) (h : Sat P.n P.incomparableState f) (probes : List (ℕ × ℕ)) :
    Sat P.n (reducedState P probes) f := by
  unfold reducedState pruneFrom
  suffices ∀ s, Sat P.n s f → Sat P.n
      (probes.foldl (fun s (x, y) ↦ prune P (exclude P s x y)) s) f from
    this _ (sat_prune hwf hu hf h)
  induction probes with
  | nil => exact fun _ h ↦ h
  | cons probe remaining ih =>
    obtain ⟨x, y⟩ := probe
    exact fun _ h ↦ ih _ (sat_prune hwf hu hf (sat_exclude hwf hu hf h))

end Problem

/-- The code's points whose bits survive pruning for a given source point. -/
def prunedDomain (c : Code) (P : MapSearch.Problem) (probes : List (ℕ × ℕ)) (x : c.Space) :
    List c.Space :=
  (points c).filter fun y ↦ (blk P.n (Problem.reducedState P probes) x.val).testBit y.val

theorem prunedDomain_nodup (c : Code) (P : MapSearch.Problem) (probes : List (ℕ × ℕ))
    (x : c.Space) : (prunedDomain c P probes x).Nodup :=
  ((List.nodup_finRange c.n).map c.equivFin.symm.injective).filter _

theorem mem_prunedDomain_of_free {c : Code} {P : MapSearch.Problem}
    (hm : P.Matches c = true) (hwf : P.downs < 2 ^ (P.n * P.n)) (hu : P.upsValid = true)
    (hs : P.strict = false) (probes : List (ℕ × ℕ)) {f : c.Space → c.Space}
    (hmono : Monotone f) (hfree : ∀ x, f x ≠ x) (x : c.Space) :
    f x ∈ prunedDomain c P probes x := by
  let e := MapSearch.Problem.codeEquiv hm
  let g := P.toNat e f
  have he := MapSearch.Problem.isModel_of_matches hm
  have hg : P.Admissible g := {
    lt := fun _ hi ↦ MapSearch.Problem.toNat_lt f hi
    mono := by
      intro i j hij
      obtain ⟨hi, hj⟩ := MapSearch.Problem.rel_lt hwf hij
      obtain ⟨a, rfl⟩ := MapSearch.Problem.exists_eq_of_lt (e := e) hi
      obtain ⟨b, rfl⟩ := MapSearch.Problem.exists_eq_of_lt (e := e) hj
      change P.Rel (P.toNat e f (e a)) (P.toNat e f (e b))
      rw [MapSearch.Problem.toNat_apply, MapSearch.Problem.toNat_apply, ← he]
      exact hmono ((he a b).mpr hij)
    reflect := fun h ↦ (Bool.false_ne_true (hs.symm.trans h)).elim
    inj := fun h ↦ (Bool.false_ne_true (hs.symm.trans h)).elim }
  have hstart : Sat P.n P.incomparableState g := by
    intro i hi
    obtain ⟨a, rfl⟩ := MapSearch.Problem.exists_eq_of_lt (e := e) hi
    change (blk P.n P.incomparableState (e a)).testBit (P.toNat e f (e a)) = true
    rw [MapSearch.Problem.toNat_apply, MapSearch.Problem.incomparableState,
      testBit_blk_buildState, decide_eq_true (e (f a)).isLt, decide_eq_true hi,
      Bool.true_and, Bool.true_and]
    change (full P.n ^^^ (blk P.n P.downs (e a) ||| blk P.n P.ups (e a))).testBit _ = true
    rw [Nat.testBit_xor, Nat.testBit_or, testBit_full, decide_eq_true (e (f a)).isLt]
    have hinc := (List.mem_filter.mp (mem_incomparable_of_free hmono hfree a)).2
    have hno : ¬a ≤ f a ∧ ¬f a ≤ a := of_decide_eq_true hinc
    have hdown : (blk P.n P.downs (e a)).testBit (e (f a)) = false :=
      Bool.eq_false_iff.mpr fun h ↦ hno.2 ((he (f a) a).mpr h)
    have hup : (blk P.n P.ups (e a)).testBit (e (f a)) = false :=
      Bool.eq_false_iff.mpr fun h ↦ by
        apply hno.1 ((he a (f a)).mpr ?_)
        change (blk P.n P.downs (e (f a))).testBit (e a) = true
        rwa [MapSearch.Problem.ups_spec hu (e a).isLt (e (f a)).isLt] at h
    simp [hdown, hup]
  have hx := Problem.sat_reducedState hwf hu hg hstart probes (e x) (e x).isLt
  change (blk P.n (Problem.reducedState P probes) (e x)).testBit (P.toNat e f (e x)) = true at hx
  rw [MapSearch.Problem.toNat_apply] at hx
  exact List.mem_filter.mpr ⟨List.mem_map.mpr ⟨c.equivFin (f x), List.mem_finRange _, by simp⟩, hx⟩

/-- If a point's pruned domain is empty, the code has the fixed-point property. -/
theorem orderFixedPointProperty_of_empty_prunedDomain {c : Code} {P : MapSearch.Problem}
    (hm : P.Matches c = true) (hwf : P.downs < 2 ^ (P.n * P.n)) (hu : P.upsValid = true)
    (hs : P.strict = false) (probes : List (ℕ × ℕ)) (x : c.Space)
    (he : blk P.n (Problem.reducedState P probes) x.val = 0) :
    OrderFixedPointProperty c.Space := by
  classical
  intro f hmono
  by_contra! hfree
  have hh := mem_prunedDomain_of_free hm hwf hu hs probes hmono hfree x
  simp [prunedDomain, he] at hh

assert_standard_axioms mem_prunedDomain_of_free
assert_standard_axioms orderFixedPointProperty_of_empty_prunedDomain

end TopologyByExample.FinitePoset.FixedPointLRAT
