/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.Recursion
public import TopologyByExample.Wip.EightModels.Ground.Numbers
public import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Wip.EightModels.Trees.Poset
import Mathlib.Tactic.Ring

/-!
# Lists from slaloms

The localization property for the bounds `tower r ∘ mark` and all widths `width a` gives the form of
localization which is used in the construction of the ultrafilter. A vector of `Q j ^ 2` values
below `tower r (mark j)` is coded by one number, which is still below a bound of this kind; the
digits of the members of a slalom form a slalom of a larger width.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel Forcing.EightModels RandomGuess PartitionForcing
  CreatureQSet Encodable

open PartitionTight hiding mark

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N] {U S : ZFSet.{u}}

/-- The slaloms of countably many widths form a set of the model. -/
theorem exists_slims {c : ℕ → ℕ → ℕ} (hc : Primrec₂ c) : ∃ T ∈ V, ∀ (i : ℕ) (S : ZFSet.{u}),
    ZFSet.pair (zfNat i) S ∈ T ↔ Slim V ZFSet.omega (c i) S := by
  obtain ⟨φ, hφ, hφ'⟩ := exists_graph_of_primrec (V := V) hc
  have hω := omega_mem (M := V)
  have hP := powersetIn_mem hω
  have hωω := prod_mem hω hω
  have hPP := powersetIn_mem hωω
  have hi := definable_hasInjectionIn (V := V)
  have hV (k : ℕ) : zfNat.{u} k ∈ V := trans hω (zfNat_mem_omega k)
  refine ⟨ZFSet.pairSep (fun i S ↦ ∀ n ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair i n) a ∈ φ ∧ ∃ y ∈ powersetIn V ZFSet.omega,
      (∀ x ∈ ZFSet.omega.{u}, x ∈ y ↔ ZFSet.pair n x ∈ S) ∧ HasInjectionIn V y a) ZFSet.omega
        (powersetIn V (ZFSet.prod ZFSet.omega ZFSet.omega)),
    pairSep_mem (by zfdef [hi]) hω hPP, fun i S ↦ ?_⟩
  rw [pair_mem_pairSep, and_iff_right (zfNat_mem_omega i), mem_powersetIn hωω]
  simp only [forall_omega, exists_omega, hφ', exists_eq_left]
  constructor
  · rintro ⟨⟨hS, hSs⟩, h⟩
    refine ⟨hS, hSs, fun n ↦ ?_⟩
    obtain ⟨y, hy, hyS, hinj⟩ := h n
    refine (Set.encard_le_encard fun x hx ↦ ?_).trans
      ((size_le_of_injection hinj).trans_eq (size_zfNat _))
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hSs hx)).2
    exact (hyS m).mpr hx
  · intro h
    refine ⟨⟨h.mem, h.sub⟩, fun n ↦ ?_⟩
    have hm := slice_sep_mem h.mem hω (hV n)
    refine ⟨_, (mem_powersetIn hω).mpr ⟨hm, ZFSet.sep_subset⟩, fun x ↦
      ZFSet.mem_sep.trans (and_iff_right (zfNat_mem_omega x)), ?_⟩
    rw [hasInjectionIn_iff_size hm (hV _) (size_zfNat _ ▸ ENat.natCast_ne_top _), size_zfNat,
      size, ← slice_eq_sep h.sub]
    exact h.bound n

/-- A set of pairs of numbers which belongs to the model is a test without parameters. -/
theorem bor_const (hU : IsSpace N U) (hS : S ∈ N) : Bor (Tests N U) fun _ (p : ℕ × ℕ) ↦
    ZFSet.pair (zfNat p.1) (zfNat p.2) ∈ S := by
  obtain ⟨φ, hφ, hφ'⟩ := exists_graph_of_primrec (V := N) (f := Nat.pair) Primrec₂.natPair
  have hω := omega_mem (M := N)
  have hD : {n : ℕ | ZFSet.pair (zfNat n.unpair.1) (zfNat n.unpair.2) ∈ S} ∈ reals N := by
    refine mem_reals (P := fun n ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair a b) n ∈ φ ∧ ZFSet.pair a b ∈ S) (by zfdef) fun n ↦ ?_
    simp only [exists_omega, hφ', Set.mem_ofPred_eq]
    constructor
    · rintro ⟨a, b, rfl, h⟩
      simpa using h
    · exact fun h ↦ ⟨_, _, (Nat.pair_unpair n).symm, h⟩
  have h := mem_tests_of_bo (R := fun _ n ↦ n ∈ {n : ℕ | ZFSet.pair (zfNat n.unpair.1)
    (zfNat n.unpair.2) ∈ S}) hU (Q := fun z (_ : ℕ) ↦ ∃ k n, Nat.pair 0 (Nat.pair k n) ∈ z ∧
      n ∈ {n : ℕ | ZFSet.pair (zfNat n.unpair.1) (zfNat n.unpair.2) ∈ S}) (by
    have h₁ := Bo.ar hU.tspace (ar_mem hD)
    have hT := hU.tspace
    borel hT [Primrec₂.natPair, h₁]) 0 fun l n ↦ by simp [Nat.pair_eq_pair]
  simpa [Bor] using h

/-- The bounds used in the construction. -/
@[expose] def bnd (i j : ℕ) : ℕ := tower i.unpair.1 (mark j)

/-- The number of values which are coded by one number is the square of this number. -/
@[expose] def cnt (i j : ℕ) : ℕ := width (4 * (i.unpair.2 + 1)) j

theorem primrec_bnd : Primrec₂ bnd :=
  primrec_tower.comp (Primrec.fst.comp (Primrec.unpair.comp .fst)) (primrec_mark.comp .snd)

theorem primrec_width₂ : Primrec₂ width := by
  have h : PrimrecRel fun (p : ℕ × ℕ) x ↦ x ^ p.1 ≤ mark p.2 := Primrec.nat_le.comp
    ((Primrec₂.unpaired'.mp Nat.Primrec.pow).comp .snd (Primrec.fst.comp .fst))
    (primrec_mark.comp (Primrec.snd.comp .fst))
  exact Primrec.nat_findGreatest (primrec_mark.comp .snd) h

theorem primrec_cnt (i : ℕ) : Primrec (cnt i) := primrec_width _

theorem cnt_mono (i : ℕ) : Monotone (cnt i) := width_mono (by omega)

theorem cnt_unbounded (i n : ℕ) : ∃ j, n < cnt i j :=
  ((tendsto_width (a := 4 * (i.unpair.2 + 1)) (by omega)).eventually_gt_atTop n).exists

private theorem cnt_mul_le (i j : ℕ) :
    width (2 * (i.unpair.2 + 1)) j * (cnt i j * cnt i j) ≤ width (i.unpair.2 + 1) j := by
  have h₁ := width_mul_pow_le (a := 2 * (i.unpair.2 + 1)) (b := 2) (by omega) (by omega) j
  have h₂ := width_mul_pow_le (a := i.unpair.2 + 1) (b := 2) (by omega) (by omega) j
  rw [show 2 * (i.unpair.2 + 1) * 2 = 4 * (i.unpair.2 + 1) by ring, pow_two] at h₁
  rw [show (i.unpair.2 + 1) * 2 = 2 * (i.unpair.2 + 1) by ring, pow_two] at h₂
  exact (Nat.mul_le_mul_left _ h₁).trans h₂

/-- The digits of the members of a slalom form a slalom. -/
private theorem exists_digits (i : ℕ)
    (hS : Slim V ZFSet.omega (width (2 * (i.unpair.2 + 1))) S) :
    ∃ S', Slim V ZFSet.omega (width (i.unpair.2 + 1)) S' ∧ ∀ j c i' : ℕ,
      ZFSet.pair (zfNat j) (zfNat c) ∈ S → i' < cnt i j * cnt i j →
        ZFSet.pair (zfNat j) (zfNat (digit (bnd i j) c i')) ∈ S' := by
  have hω := omega_mem (M := V)
  have hSV := hS.mem
  have hpow : Primrec₂ fun a b : ℕ ↦ a ^ b := Primrec₂.unpaired'.mp Nat.Primrec.pow
  have hj : Primrec fun p : ℕ × ℕ ↦ p.1.unpair.1 := Primrec.fst.comp (Primrec.unpair.comp .fst)
  have hB : Primrec fun p : ℕ × ℕ ↦ bnd i p.1.unpair.1 := primrec_bnd.comp (.const i) hj
  have hQ : Primrec fun p : ℕ × ℕ ↦ cnt i p.1.unpair.1 := (primrec_cnt i).comp hj
  let F (n i' : ℕ) : ℕ :=
    n.unpair.2 / bnd i n.unpair.1 ^ (i' % (cnt i n.unpair.1 * cnt i n.unpair.1)) %
      bnd i n.unpair.1
  obtain ⟨ψ, hψ, hψ'⟩ := exists_graph_of_primrec (V := V) (f := F)
    (Primrec.nat_mod.comp (Primrec.nat_div.comp (Primrec.snd.comp (Primrec.unpair.comp .fst))
      (hpow.comp hB (Primrec.nat_mod.comp .snd (Primrec.nat_mul.comp hQ hQ)))) hB)
  obtain ⟨φ, hφ, hφ'⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  let S' := ZFSet.pairSep (fun j e ↦ ∃ c ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u},
    ∃ i' ∈ ZFSet.omega.{u}, ZFSet.pair j c ∈ S ∧ ZFSet.pair (ZFSet.pair j c) n ∈ φ ∧
      ZFSet.pair (ZFSet.pair n i') e ∈ ψ) ZFSet.omega ZFSet.omega
  have hS' (j e : ℕ) : ZFSet.pair (zfNat j) (zfNat e) ∈ S' ↔ ∃ c i', ZFSet.pair (zfNat.{u} j)
      (zfNat c) ∈ S ∧ digit (bnd i j) c (i' % (cnt i j * cnt i j)) = e := by
    simp only [S', pair_mem_pairSep, exists_omega, hφ', hψ', F, digit, zfNat_mem_omega, true_and]
    constructor
    · rintro ⟨c, _, i', h, rfl, rfl⟩
      exact ⟨c, i', h, by simp⟩
    · rintro ⟨c, i', h, rfl⟩
      exact ⟨c, _, i', h, rfl, by simp⟩
  refine ⟨S', ⟨pairSep_mem (by zfdef) hω hω, pairSep_subset, fun j ↦ ?_⟩, fun j c i' hc hi' ↦
    (hS' _ _).mpr ⟨c, i', hc, by rw [Nat.mod_eq_of_lt hi']⟩⟩
  have hpos : 0 < cnt i j * cnt i j :=
    Nat.mul_pos (one_le_width (by omega) j) (one_le_width (by omega) j)
  let C : Set ℕ := {c | ZFSet.pair (zfNat j) (zfNat c) ∈ S}
  have hC : C.encard ≤ width (2 * (i.unpair.2 + 1)) j := by
    refine le_trans ?_ (hS.bound j)
    exact Set.encard_le_encard_of_injOn (f := zfNat) (fun c hc ↦ hc) Forcing.zfNat_injective.injOn
  have hsub : slice S' j ⊆ (fun p : ℕ × ℕ ↦ zfNat (digit (bnd i j) p.1 p.2)) ''
      (C ×ˢ (Finset.range (cnt i j * cnt i j) : Set ℕ)) := fun x hx ↦ by
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (pairSep_subset hx)).2
    obtain ⟨c, i', hc, rfl⟩ := (hS' j e).mp hx
    exact ⟨(c, _), ⟨hc, Finset.mem_coe.mpr (Finset.mem_range.mpr (Nat.mod_lt i' hpos))⟩, rfl⟩
  refine (Set.encard_le_encard hsub).trans ((Set.encard_image_le _ _).trans ?_)
  rw [Set.encard_prod, Set.encard_coe_eq_coe_finsetCard, Finset.card_range]
  calc C.encard * ((cnt i j * cnt i j : ℕ) : ℕ∞)
      ≤ (width (2 * (i.unpair.2 + 1)) j : ℕ∞) * ((cnt i j * cnt i j : ℕ) : ℕ∞) := by gcongr
    _ = ((width (2 * (i.unpair.2 + 1)) j * (cnt i j * cnt i j) : ℕ) : ℕ∞) := by push_cast; rfl
    _ ≤ _ := Nat.cast_le.mpr (cnt_mul_le i j)

/-- **Localization in the form for the recursion.** -/
theorem loc_of_localizes (hVN : V ⊆ N) (hU : IsSpace N U)
    (h : ∀ r a, a ≠ 0 → Localizes V N U (fun _ j ↦ tower r (mark j)) (width a)) {T : ZFSet.{u}}
    (hT : ∀ (i : ℕ) (S : ZFSet.{u}), ZFSet.pair (zfNat i) S ∈ T ↔
      Slim V ZFSet.omega (width (i.unpair.2 + 1)) S) : Loc N U T bnd cnt := by
  intro i G hG hGb
  obtain ⟨r, hr⟩ : Small fun j ↦ bnd i j ^ (cnt i j * cnt i j) :=
    Small.pow ⟨i.unpair.1, fun _ ↦ le_rfl⟩ (Small.width.mul Small.width)
  have hG' : (fun l n ↦ G l n.unpair.1 = n.unpair.2) ∈ Tests N U := by simpa [Bor] using hG
  obtain ⟨S, hS, hSG⟩ := h r (2 * (i.unpair.2 + 1)) (by omega) _
    (Tests.comapNat hU hG' (f := fun q ↦ q.2.unpair.2)
      (Primrec.snd.comp (Primrec.unpair.comp .snd)))
    (fun l k j v hv ↦ by
      simp only [Nat.unpair_pair] at hv
      exact hv ▸ (hGb l j).trans_le (hr j)) fun l k j v v' hv hv' ↦ by
        simp only [Nat.unpair_pair] at hv hv'
        exact hv.symm.trans hv'
  obtain ⟨S', hS', hSS'⟩ := exists_digits i hS
  refine ⟨fun j c ↦ ZFSet.pair (zfNat j) (zfNat c) ∈ S, bor_const hU (hVN hS.mem), fun l ↦ ?_,
    S', (hT i S').mpr hS', hSS'⟩
  obtain ⟨k, hk⟩ := hSG l 0
  exact ⟨k, fun j hj ↦ hk j hj _ (by simp)⟩

end TopologyByExample.EightModels.Trees
