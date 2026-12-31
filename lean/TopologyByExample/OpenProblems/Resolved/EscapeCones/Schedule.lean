/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConeRecursion
import all TopologyByExample.OpenProblems.Resolved.ConeRecursion
public import TopologyByExample.Spaces.PoolBounds
import all TopologyByExample.Forcing.CohenEscape.Bridge
import Mathlib.Data.Finset.Sum

/-!
# Finite lists for a recursion on the countable ordinals

Allocate a stationary set of stages to every task by an Ulam matrix. A
table selects a point for each finite set of earlier points. The escape
principle gives finite lists long enough to include these selections at
arbitrarily large inputs at some stage of each task.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Order Filter Function

namespace TopologyByExample.OpenProblems.Resolved.EscapeCones

open ConeSystem ConeSystem.Recursion
open LabelledLadders
open scoped Cardinal

private noncomputable def ordIso : I ≃o OmegaOne := by
  unfold I OrdinalCombinatorics.OmegaOne RudinDowker.Index
  rw [Nat.cast_zero, zero_add]
  exact OrderIso.refl _

private theorem omega_card : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

private theorem cof_ne : Order.cof I ≠ ℵ₀ := by
  simpa only [I, OrdinalCombinatorics.OmegaOne, RudinDowker.cof_index,
    Nat.cast_zero, zero_add] using Cardinal.aleph0_lt_aleph_one.ne'

private theorem partition {A : Type} [Nonempty A] (hA : #A ≤ ℵ₁) :
    ∃ f : I → A, ∀ x, IsStationary {i | f i = x} := by
  classical
  choose e he using fun i : I ↦ Countable.exists_injective_nat (Iio i)
  let U (i : I) (n : ℕ) := {j : I | ∃ h : i < j, e j ⟨i, h⟩ = n}
  have h (i : I) : ∃ n, IsStationary (U i n) := by
    apply (isStationary_iUnion_iff_of_countable cof_ne).mp
    apply ((isClub_Ioi i).isStationary cof_ne).mono
    exact fun j hj ↦ mem_iUnion.mpr ⟨_, hj, rfl⟩
  choose n hn using h
  obtain ⟨m, hm⟩ : ∃ m, ¬{i | n i = m}.Countable := by
    by_contra! h
    have hc : (univ : Set I).Countable :=
      (countable_iUnion h).mono fun i _ ↦ mem_iUnion.mpr ⟨n i, rfl⟩
    have heq : #I = ℵ₁ := (Cardinal.mk_congr ordIso.toEquiv).trans omega_card
    exact Cardinal.aleph0_lt_aleph_one.not_ge
      (heq ▸ Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp hc))
  obtain ⟨j⟩ := (Cardinal.le_def A {i | n i = m}).mp (hA.trans
    (Cardinal.aleph_one_le_iff.mpr (lt_of_not_ge fun hc ↦ hm
      (Set.countable_coe_iff.mp (Cardinal.mk_le_aleph0_iff.mp hc)))))
  let f (i : I) := if h : ∃ x, i ∈ U (j x).val m then h.choose else Classical.arbitrary A
  refine ⟨f, fun x ↦ ?_⟩
  have hs := hn (j x).val
  rw [(j x).property] at hs
  refine hs.mono fun i hi ↦ ?_
  have h : ∃ x, i ∈ U (j x).val m := ⟨x, hi⟩
  change f i = x
  rw [show f i = h.choose by simp [f, h]]
  obtain ⟨h₁, h₁'⟩ := h.choose_spec
  obtain ⟨h₂, h₂'⟩ := hi
  exact j.injective (Subtype.ext (congrArg (fun z : Iio i ↦ z.val) (he i (h₁'.trans h₂'.symm))))

variable {T : Type} [Countable T] [Nonempty T]

/-- The finite set of points tested at step `n`. -/
@[expose] public noncomputable def prefixSet (e : ℕ → Pt T) (n : ℕ) : Finset (Pt T) := by
  classical
  exact (Finset.range n).image e

/-- At a stage devoted to `(x,b)`, every prescribed selection of points in response
to finite tests occurs in the lists at arbitrarily large inputs. -/
public theorem schedule (esc : StationaryEscape) :
    ∃ (l : OmegaOne → Pt T × OmegaOne) (e : OmegaOne → ℕ → Pt T) (g : OmegaOne → ℕ → ℕ),
      (∀ ξ, part T (Iio ξ) = range (e ξ)) ∧
      ∀ x b (Y : Finset (Pt T) → Pt T), ∃ ξ, l ξ = (x, b) ∧ x ∈ part T (Iio ξ) ∧
        ∀ N, ∃ n ≥ N, ∃ j < g ξ n, e ξ j = Y (prefixSet (e ξ) n) := by
  classical
  have hcard : #(Pt T × OmegaOne) ≤ ℵ₁ := by
    rw [Cardinal.mk_prod, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.lift_id, omega_card]
    have h := Cardinal.aleph0_le_aleph (1 : Ordinal.{0})
    exact Cardinal.mul_le_of_le h (Cardinal.add_le_of_le h
      (Cardinal.mk_le_aleph0.trans h) le_rfl) le_rfl
  obtain ⟨l, hl⟩ := partition hcard
  have hex (ξ : OmegaOne) : ∃ e, part T (Iio ξ) = range (e : ℕ → Pt T) := by
    have hc : (part T (Iio ξ)).Countable :=
      (countable_range _).union ((OmegaOne.countable_Iio ξ).image _)
    exact hc.exists_eq_range ⟨_, inl_mem_part (Classical.arbitrary T)⟩
  choose e he using hex
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat (Finset T)
  obtain ⟨b, hb⟩ := Countable.exists_injective_nat T
  let ask (u : Finset (Pt T)) := (u.toRight.map ordIso.symm.toEmbedding, f u.toLeft)
  have hinj : Injective ask := by
    intro s t h
    have hl := hf (congrArg Prod.snd h)
    have hr := Finset.map_injective ordIso.symm.toEmbedding (congrArg Prod.fst h)
    exact (Finset.toLeft_disjSum_toRight (u := s)).symm.trans
      ((congrArg₂ Finset.disjSum hl hr).trans (Finset.toLeft_disjSum_toRight (u := t)))
  let code : Pt T → I × ℕ × ℕ
    | .inl a => (⊥, 1, b a)
    | .inr ξ => (ordIso.symm ξ, 0, 0)
  let read (r : I × ℕ × ℕ) : Pt T :=
    if r.2.1 = 0 then .inr (ordIso r.1) else .inl (invFun b r.2.2)
  have read_code (y) : read (code y) = y := by
    cases y <;> simp [code, read, leftInverse_invFun hb _]
  let Q (a : I) (n : ℕ) := ask (prefixSet (e (ordIso a)) n)
  have below (a : I) (n : ℕ) (i) (hi : i ∈ (Q a n).1) : i < a := by
    obtain ⟨j, hj, rfl⟩ := Finset.mem_map.mp hi
    apply ordIso.symm_apply_lt.mpr
    apply (inr_mem_part (T := T) (J := Iio (ordIso a))).mp
    rw [he]
    exact (Finset.mem_image.mp (Finset.mem_toRight.mp hj)).imp
      fun k hk ↦ hk.2
  let H (a : I) (t : Table) (n : ℕ) := invFun (e (ordIso a)) (read (t (Q a n)))
  have hread (a : I) (n : ℕ) : ReadsBelow a (fun t ↦ H a t n) := by
    intro t
    refine ⟨{Q a n}, fun q hq ↦ (Finset.mem_singleton.mp hq).symm ▸ below a n,
      fun u hu ↦ ?_⟩
    exact congrArg (invFun (e (ordIso a)) ∘ read) (hu _ (Finset.mem_singleton_self _))
  choose g hg using fun p ↦ esc _ (hl p) H (fun a _ ↦ hread a)
  refine ⟨l ∘ ordIso.symm, e, fun ξ ↦ g (l (ordIso.symm ξ)) (ordIso.symm ξ), he, ?_⟩
  intro x β Y
  let t : Table := fun q ↦ code (Y (invFun ask q))
  obtain ⟨C, hc, hC⟩ := Forcing.CohenEscape.closed_queries (fun q ↦ (t q).1)
  have earlier (r : I × ℕ × ℕ) (a : I) (ha : r.1 < a) : read r ∈ part T (Iio (ordIso a)) := by
    unfold read
    split
    · exact inr_mem_part.mpr (ordIso.strictMono ha)
    · exact inl_mem_part _
  obtain ⟨a, ⟨ha, hn⟩, hac, hax⟩ := hg (x, β) t
    (hc.inter cof_ne (isClub_Ioi (code x).1))
  refine ⟨ordIso a, by simpa using ha, read_code x ▸ earlier (code x) a hax, fun N ↦ ?_⟩
  change l a = (x, β) at ha
  simp only [ordIso.symm_apply_apply, ha]
  obtain ⟨n, hn, hlt⟩ : ∃ n ≥ N, H a t n < g (x, β) a n := by
    by_contra! h
    exact hn (eventually_atTop.mpr ⟨N, h⟩)
  refine ⟨n, hn, H a t n, hlt, ?_⟩
  have hm := earlier (t (Q a n)) a (hC a hac (Q a n) (below a n))
  rw [he] at hm
  apply (invFun_eq hm).trans
  exact (read_code _).trans (congrArg Y (leftInverse_invFun hinj _))

end TopologyByExample.OpenProblems.Resolved.EscapeCones
