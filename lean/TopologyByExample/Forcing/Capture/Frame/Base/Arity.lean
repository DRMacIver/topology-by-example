/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Combine
public import TopologyByExample.Forcing.Capture.Frame.Base.Stored

/-!
# Removing an arity bound

A definable predicate is measurable if it is measurable on all configurations
of bounded arity. The support relation gives a uniform definition of these
bounds in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}

variable {V : Set ZFSet.{u}} {X p q t a z : ZFSet.{u}}
variable {P : (ZFSet.{u} → Prop) → Prop} {Γ Δ E : ZFSet.{u} → ZFSet.{u} → Prop}

namespace Frame

variable (F : Frame V S X B)

/-- Counting variables with no fixed constants counts the full support. -/
theorem arity_iff (hx : x ∈ S) (m : ℕ) : F.Arity m x ↔ (F.supp x).ncard ≤ m := by
  have he : F.vars ∅ ∅ x = F.supp x := by
    ext y
    exact ⟨And.left, fun hy ↦ ⟨hy, F.atom hx hy, ZFSet.notMem_empty _,
      by simp [F.supp_empty]⟩⟩
  rw [Arity, Level, he]

/-- Natural numbers are supported by no vertices. -/
theorem supp_nat (n : ℕ) : F.supp (zfNat n) = ∅ := by
  induction n with
  | zero => exact F.supp_empty
  | succ n ih =>
    have hs : Small S (zfNat (n + 1)) := by
      refine ⟨Set.encard_ne_top_iff.mp ?_, F.alg.trans (F.alg.nat (zfNat_mem_omega _))⟩
      rw [show {x | x ∈ zfNat.{u} (n + 1)}.encard = _ from PartitionForcing.size_zfNat _]
      exact ENat.natCast_ne_top _
    have hs' : Small S (zfNat n) :=
      hs.subset fun _ he ↦ ZFSet.mem_insert_iff.mpr (.inr he)
    refine Set.eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    obtain ⟨y, hy, hx⟩ := (F.members hs x).mp hx
    rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
    · exact (show x ∉ F.supp (zfNat n) by simp [ih]) hx
    exact (show x ∉ F.supp (zfNat n) by simp [ih]) ((F.members hs' x).mpr ⟨_, hy, hx⟩)

/-- Pairing with a natural number leaves the arity unchanged. -/
theorem arity_pair_nat (hx : x ∈ S) (hy : y ∈ ZFSet.omega) (m : ℕ) :
    F.Arity m (ZFSet.pair x y) ↔ F.Arity m x := by
  rw [F.arity_iff (F.alg.pair hx (F.alg.nat hy)), F.arity_iff hx, F.pair hx (F.alg.nat hy)]
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
  rw [F.supp_nat, Set.union_empty]

open PartitionForcing

variable [TransitiveModel V]

/-- The arity predicate in the language of the model. -/
def AtMost (i z : ZFSet.{u}) : Prop :=
  ∃ t ∈ S, t ∉ X ∧ (∀ x ∈ S, x ∈ t ↔ row (code S fun x u ↦ x ∈ F.supp u) x z) ∧
    HasInjectionIn V t i

/-- The support graph and a finite injection suffice to define arity. -/
theorem atMost_def (hs : Stored V S B) : Definable2 V F.AtMost := by
  have h := trans hs.tests (show code S (fun x u ↦ x ∈ F.supp u) ∈ B from F.occurs.test)
  have hS := hs.domain
  have hX := trans hs.tests F.vertices
  unfold AtMost row
  zfdef [definable_hasInjectionIn (V := V)]

/-- Agreement between the internal and external arity predicates. -/
theorem atMost_iff (hs : Stored V S B) (m : ℕ) (hz : z ∈ S) :
    F.AtMost (zfNat m) z ↔ F.Arity m z := by
  have h (t) (ht : t ∈ S) (he : ∀ x ∈ S, x ∈ t ↔ row (code S fun x u ↦ x ∈ F.supp u) x z) :
      HasInjectionIn V t (zfNat m) ↔ F.Arity m z := by
    have hset : {x | x ∈ t} = F.supp z := by
      ext x
      by_cases hx : x ∈ S
      · exact (he x hx).trans (row_code F.alg.toDomain hx hz)
      exact iff_of_false (fun h ↦ hx (F.alg.trans ht h)) fun h ↦ hx (F.vertex (F.atom hz h))
    rw [hasInjectionIn_iff_size (trans hs.domain ht) (trans omega_mem (zfNat_mem_omega m))
      (size_zfNat m ▸ ENat.natCast_ne_top m), size_zfNat, F.arity_iff hz]
    change {x | x ∈ t}.encard ≤ (m : ℕ∞) ↔ _
    rw [hset, ← Set.Finite.cast_ncard_eq (F.finite hz)]
    exact Nat.cast_le
  constructor
  · rintro ⟨t, ht, _, he, hi⟩
    exact (h t ht he).mp hi
  · intro hm
    obtain ⟨t, -, ht⟩ := finite_mem (V := V) (F.finite hz)
      (fun _ hx ↦ trans hs.domain (F.vertex (F.atom hz hx)))
    have he : {x | x ∈ t} = F.supp z := Set.ext ht
    have ht' : Small S t := ⟨he ▸ F.finite hz,
      fun x hx ↦ F.vertex (F.atom hz ((ht x).mp hx))⟩
    have hts := ht'.mem F.alg.toDomain
    have hg (x) (hx : x ∈ S) := (ht x).trans
      (row_code (Γ := fun x u ↦ x ∈ F.supp u) F.alg.toDomain hx hz).symm
    exact ⟨t, hts, (F.small hts).mp ht', hg, (h t hts hg).mpr hm⟩

/-- It suffices to check a definable test on each finite arity. -/
theorem all_arity (hs : Stored V S B) {R : ZFSet.{u} → Prop}
    (hd : Definable1 V R) (h : ∀ m, Test S B fun z ↦ F.Arity m z ∧ R z) : Test S B R := by
  have hd' : Definable2 V (fun i z ↦ F.AtMost i z ∧ R z) := by zfdef [F.atMost_def hs, hd]
  have ht (i) (hi : i ∈ ZFSet.omega) : Test S B (fun z ↦ F.AtMost i z ∧ R z) := by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hi
    exact (h m).of_iff fun _ hz ↦ and_congr_left fun _ ↦ (F.atMost_iff hs m hz).symm
  refine (hs.union omega_mem isCountableIn_omega hd' ht).of_iff fun z hz ↦ ?_
  exact ⟨fun ⟨_, _, _, hr⟩ ↦ hr, fun hr ↦ ⟨_, zfNat_mem_omega _,
    (F.atMost_iff hs _ hz).mpr (le_refl _), hr⟩⟩

end Frame

end Trace

end TopologyByExample.Forcing.Capture
