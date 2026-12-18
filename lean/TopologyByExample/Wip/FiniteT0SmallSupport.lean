/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart06
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed points from the support of a top cycle on a retract

The only free block in reduced homology is in top degree. Its cycle uses
exactly the vertices of a retract with the fixed-point property. A map
missing a vertex on that restriction kills reduced rational homology.
Otherwise it induces a surjection of the retract to itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert

open Code OrderHomologyR

variable {c d : Code} {C : Cert} {k : ℕ} {a : Cell}

private theorem cycle_congr {f g : c.Space → c.Space} {z : List (List ℕ × ℤ)}
    (hz : validSum c k z)
    (eq : ∀ p ∈ z, ∀ y : c.Space, y.val ∈ p.1 → f y = g y) :
    FiniteT0.Lefschetz.chainMap f k (cycle ℚ k z) =
      FiniteT0.Lefschetz.chainMap g k (cycle ℚ k z) := by
  classical
  let : DecidableEq c.Space := fun a b ↦ Classical.propDecidable (a = b)
  rw [cycle, den, map_fsum_linear, map_fsum_linear]
  apply fsum_congr
  rw [masks, lmap_eq]
  intro p hp
  obtain ⟨u, hu, rfl⟩ := List.mem_map.mp hp
  have t := Tup.of_validSum hz u hu
  let s : FiniteT0.Lefschetz.Chain c.Space k :=
    ⟨_, t.good.isChain, (card_maskSet t.good.nodup t.lt).trans t.length⟩
  change FiniteT0.Lefschetz.chainMap f k (vecM ℚ c k (tmask u.1)) =
    FiniteT0.Lefschetz.chainMap g k (vecM ℚ c k (tmask u.1))
  rw [vecM_tuple s t rfl, FiniteT0.Lefschetz.chainMap_single, FiniteT0.Lefschetz.chainMap_single]
  congr 1
  exact Finset.image_congr (fun y hy ↦ eq u hu y (mem_maskSet_tmask.mp hy))

private theorem fixed_of_missing_on_retract (h : C.Sound c (k + 2))
    (ha : C.blocks.filter Block.isFree = [.free (k + 1) a])
    (i : d.Space →o c.Space) (r : c.Space →o d.Space)
    (onCycle : ∀ p ∈ a.z, ∀ y : c.Space, y.val ∈ p.1 → i (r y) = y)
    {f : c.Space → c.Space} (hf : Monotone f)
    (v : d.Space) (hv : ∀ y, f (i y) ≠ i v)
    (m : ℕ) (hm : m.testBit (i v).val = true) (hne : pairing (coordinate m) (masks a.z) ≠ 0) :
    ∃ x, f x = x := by
  have hfree (l : ℕ) (b : Cell) (hb : Block.free l b ∈ C.blocks) : l = k + 1 ∧ b = a := by
    have hb' : Block.free l b ∈ C.blocks.filter Block.isFree :=
      List.mem_filter.mpr ⟨hb, rfl⟩
    simpa only [ha, List.mem_singleton, Block.free.injEq] using hb'
  have hunit (l : ℕ) (v : ℤ) (b d : Cell) (hb : Block.pair l v b d ∈ C.blocks) :
      IsUnit (v : ℚ) :=
    isUnit_iff_ne_zero.mpr (by exact_mod_cast (Block.sound_pair (h.blocks _ hb)).1)
  have h₀ := surjective_zero h (fun b hb ↦ Nat.succ_ne_zero k (hfree _ b hb).1.symm) (hunit 0)
  refine FiniteT0.Lefschetz.exists_fixedPoint_of_boundaries h₀ hf fun n x hx ↦ ?_
  have hy : boundary ℚ c.Space n (FiniteT0.Lefschetz.chainMap f (n + 1) x) = 0 := by
    change FiniteT0.Lefschetz.boundary c.Space n _ = 0
    have hh := congr($(FiniteT0.Lefschetz.boundary_comp_chainMap hf n) x)
    simp only [LinearMap.comp_apply, hx, map_zero] at hh
    exact hh
  refine mem_range_succ h _ hy (fun b hb ↦ ?_) (hunit _)
  obtain ⟨hdeg, rfl⟩ := hfree _ b hb
  obtain rfl := Nat.succ.inj hdeg
  have valid := validSum_of_chainSound (Block.sound_free (h.blocks _ hb)).1
  let g := fun y ↦ f (i (r y))
  have same :
      FiniteT0.Lefschetz.chainMap g (n + 1) x = FiniteT0.Lefschetz.chainMap f (n + 1) x := by
    rw [top_cycle_multiple h ha _ hx, map_smul, map_smul]
    exact congrArg (_ • ·) (cycle_congr valid fun p hp y hy ↦ congrArg f (onCycle p hp y hy))
  have hz := coordinate_missing (f := g) (fun y ↦ hv (r y)) hm x
  rw [same, top_cycle_multiple h ha _ hy, map_smul, cochain_cycle _ valid, smul_eq_mul] at hz
  exact (mul_eq_zero.mp hz).resolve_right (by exact_mod_cast hne)

/-- Sum only coefficients whose mask matches the selected simplex. -/
def coefficientAt (m : ℕ) (s : List (ℕ × ℤ)) : ℤ :=
  s.rec 0 fun p _ ih ↦ bif Nat.beq m p.1 then p.2 + ih else ih

theorem coefficientAt_eq (m : ℕ) (s : List (ℕ × ℤ)) :
    coefficientAt m s = pairing (coordinate m) s := by
  induction s with
  | nil => rfl
  | cons p s ih =>
    change (bif Nat.beq m p.1 then p.2 + coefficientAt m s else coefficientAt m s) =
      p.2 * coordinate m p.1 + pairing (coordinate m) s
    rw [ih]
    by_cases e : m = p.1
    · simp [coordinate, e]
    · have h : Nat.beq m p.1 = false := Bool.eq_false_iff.mpr (mt Nat.beq_eq.mp e)
      simp [coordinate, e, h]

/-- The free cycle is carried by, and uses every vertex of, the initial segment. -/
def supportedOn (C : Cert) (k n : ℕ) (ms : List ℕ) : Bool :=
  match C.blocks.filter Block.isFree with
  | [.free l b] => l == k + 1 && b.z.all (fun p ↦ p.1.all (· < n)) &&
      (List.range n).all fun v ↦ (ms.getD v 0).testBit v &&
        decide (coefficientAt (ms.getD v 0) (masks b.z) ≠ 0)
  | _ => false

theorem fixedPointProperty_of_retractSupport (h : C.Sound c (k + 2))
    (i : d.Space →o c.Space) (r : c.Space →o d.Space)
    (lab : ∀ v, (i v).val = v.val) (split : ∀ v, r (i v) = v)
    {ms : List ℕ} (test : supportedOn C k d.n ms = true)
    (fixed : OrderFixedPointProperty d.Space) : OrderFixedPointProperty c.Space := by
  intro f hf
  let g := fun x ↦ r (f (i x))
  by_cases covers : ∀ v, ∃ y, f (i y) = i v
  · have surj : Function.Surjective g := by
      intro v
      obtain ⟨y, e⟩ := covers v
      exact ⟨y, (congrArg r e).trans (split v)⟩
    obtain ⟨x, hx⟩ := fixed g fun _ _ e ↦ r.monotone (hf _ _ (i.monotone e))
    obtain ⟨y, hy⟩ := covers x
    have yx : y = x := Finite.injective_iff_surjective.mpr surj
      (((congrArg r hy).trans (split x)).trans hx.symm)
    exact ⟨i x, yx ▸ hy⟩
  push Not at covers
  obtain ⟨v, hv⟩ := covers
  unfold supportedOn at test
  split at test
  next l b ha =>
    simp only [Bool.and_eq_true, beq_iff_eq, List.all_eq_true, coefficientAt_eq,
      decide_eq_true_eq] at test
    obtain ⟨⟨rfl, inside⟩, all⟩ := test
    obtain ⟨hm, hn⟩ := all v.val (List.mem_range.mpr v.lt)
    refine fixed_of_missing_on_retract h ha i r ?_ (fun _ _ ↦ hf _ _) v hv _
      (by rw [lab]; exact hm) hn
    intro p hp y hy
    let u : d.Space := ⟨y.val, inside p hp _ hy⟩
    have e : i u = y := val_injective (lab u)
    rw [← e, split]
  next => contradiction

assert_standard_axioms fixedPointProperty_of_retractSupport

end TopologyByExample.FinitePoset.HomologyCert
