/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Tactic

/-!
# Simultaneous limits of prescribed cofinality in a well-order

Let `l` be an element of a well-ordered set and let countably many sets be unbounded below `l`. For
every regular cardinal `ν` smaller than the cofinality of `l` there is an element `a < l` of
cofinality `ν` such that all the given sets are unbounded below `a`. This is the only property of
closed unbounded sets that we use.

We also colour the cardinals by the points of a set `Q` such that for every `m` and every `s` there
is a regular cardinal of colour `s` which is `m`-good: a cardinal is `(m + 1)`-good if it is larger
than `m`-good regular cardinals of all colours.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.OrdinalCube

variable {I : Type} [LinearOrder I] [WellFoundedLT I]

/-- The set `S` is unbounded below `a`. -/
def Unb (S : Set I) (a : I) : Prop := ∀ b < a, ∃ c ∈ S, b < c ∧ c < a

omit [WellFoundedLT I] in
theorem Unb.mono {S T : Set I} (h : S ⊆ T) {a : I} (hS : Unb S a) : Unb T a := fun b hb ↦
  let ⟨c, hc, hbc⟩ := hS b hb
  ⟨c, h hc, hbc⟩

/-- The cofinality of an element, that is, of the set of its predecessors. -/
noncomputable def cf (a : I) : Cardinal.{0} := Order.cof (Iio a)

omit [WellFoundedLT I] in
/-- Few elements below `l` have a common strict upper bound below `l`. -/
theorem exists_bound {l : I} {ι : Type} (hι : #ι < cf l) (f : ι → I) (hf : ∀ i, f i < l) :
    ∃ x < l, ∀ i, f i < x := by
  let g : ι → Iio l := fun i ↦ ⟨f i, hf i⟩
  have h : ¬ IsCofinal (range g) := fun h ↦ by
    have := (Order.cof_le h).trans mk_range_le
    exact this.not_gt hι
  obtain ⟨x, hx⟩ := not_isCofinal_iff.1 h
  exact ⟨x, x.property, fun i ↦ hx _ (mem_range_self i)⟩

omit [WellFoundedLT I] in
theorem exists_lt_of_aleph0_le {a b : I} (h : ℵ₀ ≤ cf a) (hb : b < a) : ∃ c, b < c ∧ c < a := by
  obtain ⟨x, hx, hbx⟩ := exists_bound (l := a) (ι := Unit) (by simpa using one_lt_aleph0.trans_le h)
    (fun _ ↦ b) fun _ ↦ hb
  exact ⟨x, hbx (), hx⟩

/-- A simultaneous limit of cofinality `ν` of countably many unbounded sets. -/
theorem exists_limit {l : I} {𝒯 : Set (Set I)} (h𝒯 : 𝒯.Countable) (hT : ∀ S ∈ 𝒯, Unb S l)
    {ν : Cardinal.{0}} (hν : ν.IsRegular) (hl : ν < cf l) :
    ∃ a < l, cf a = ν ∧ ∀ S ∈ 𝒯, Unb S a := by
  classical
  let J : Type := ν.ord.ToType
  have hJ : #J = ν := by simp [J]
  have hstep : ∀ (j : J) (e : ∀ k, k < j → Iio l), ∃ x : Iio l, ∀ k (hk : k < j),
      (e k hk).val < x.val ∧ ∀ S ∈ 𝒯, ∃ c ∈ S, (e k hk).val < c ∧ c < x.val := by
    intro j e
    let T : Set (Set I) := insert univ 𝒯
    have hTu : ∀ S ∈ T, Unb S l := by
      rintro S (rfl | hS)
      · intro b hb
        obtain ⟨c, hc⟩ := exists_lt_of_aleph0_le (hν.aleph0_le.trans hl.le) hb
        exact ⟨c, mem_univ _, hc⟩
      · exact hT S hS
    have : Countable T := (h𝒯.insert univ).to_subtype
    choose c hcS hc using fun (p : Iio j × T) ↦
      hTu p.2 p.2.property (e p.1 p.1.property).val (e p.1 p.1.property).property
    have hcard : #(Iio j × T) < cf l := by
      refine lt_of_le_of_lt ?_ hl
      rw [mk_prod, lift_id, lift_id]
      refine mul_le_of_le hν.aleph0_le ?_ (mk_le_aleph0.trans hν.aleph0_le)
      exact (mk_set_le _).trans hJ.le
    obtain ⟨x, hx, hcx⟩ := exists_bound hcard c fun p ↦ (hc p).2
    refine ⟨⟨x, hx⟩, fun k hk ↦ ⟨?_, fun S hS ↦ ?_⟩⟩
    · exact (hc (⟨k, hk⟩, ⟨univ, mem_insert (univ : Set I) 𝒯⟩)).1.trans (hcx _)
    · let p : Iio j × T := (⟨k, hk⟩, ⟨S, mem_insert_of_mem _ hS⟩)
      exact ⟨c p, hcS p, (hc p).1, hcx p⟩
  choose step hstep using hstep
  let e : J → Iio l := WellFoundedLT.fix (motive := fun _ ↦ Iio l) step
  have he : ∀ k j, k < j → (e k).val < (e j).val ∧
      ∀ S ∈ 𝒯, ∃ c ∈ S, (e k).val < c ∧ c < (e j).val := by
    intro k j hk
    have h : e j = step j fun k _ ↦ e k := WellFoundedLT.fix_eq _ _
    rw [h]
    exact hstep j (fun k _ ↦ e k) k hk
  obtain ⟨x, hx, hex⟩ := exists_bound (hJ.trans_lt hl) (fun j ↦ (e j).val) fun j ↦ (e j).property
  let A : Set I := {a | ∀ j, (e j).val < a}
  have hA : A.Nonempty := ⟨x, hex⟩
  let a := wellFounded_lt.min A hA
  have ha : ∀ j, (e j).val < a := wellFounded_lt.min_mem A hA
  have hb : ∀ b < a, ∃ j, b ≤ (e j).val := by
    intro b hb
    by_contra! h
    exact wellFounded_lt.not_lt_min A h hb
  have hord : Order.IsSuccLimit ν.ord := isSuccLimit_ord hν.aleph0_le
  have hmax : ∀ j : J, ∃ j', j < j' := by
    intro j
    have := Cardinal.noMaxOrder hν.aleph0_le
    exact exists_gt j
  refine ⟨a, (WellFoundedLT.min_le hex).trans_lt hx, ?_, fun S hS b hba ↦ ?_⟩
  · have hmono : StrictMono fun j ↦ (⟨(e j).val, ha j⟩ : Iio a) := fun k j hkj ↦ (he k j hkj).1
    have hcof : IsCofinal (range fun j ↦ (⟨(e j).val, ha j⟩ : Iio a)) := by
      rintro ⟨b, hba⟩
      obtain ⟨j, hj⟩ := hb b hba
      exact ⟨_, mem_range_self j, hj⟩
    have h := Order.cof_congr_of_strictMono hmono hcof
    rw [cf, ← h, Ordinal.cof_toType]
    exact hν.cof_ord
  · obtain ⟨j, hj⟩ := hb b hba
    obtain ⟨j', hj'⟩ := hmax j
    obtain ⟨c, hcS, hjc, hcj⟩ := (he j j' hj').2 S hS
    exact ⟨c, hcS, hj.trans_lt hjc, hcj.trans (ha j')⟩

/-- Goodness of a cardinal for a colouring of the cardinals. -/
def Good {Q : Type} (col : Cardinal.{0} → Q) : ℕ → Cardinal.{0} → Prop
  | 0, _ => True
  | m + 1, μ => ∀ s : Q, ∃ ν : Cardinal.{0}, ν.IsRegular ∧ ν < μ ∧ col ν = s ∧ Good col m ν

/-- There is a colouring of the cardinals with good regular cardinals of all colours. -/
theorem exists_colouring (Q : Type) [Nonempty Q] : ∃ col : Cardinal.{0} → Q, ∀ (m : ℕ) (s : Q),
    ∃ ν : Cardinal.{0}, ν.IsRegular ∧ col ν = s ∧ Good col m ν := by
  classical
  let W : Ordinal.{0} := (#Q).ord
  have hQ : ∃ g : Iio W → Q, Function.Surjective g := by
    have h : Cardinal.lift.{1} #Q = Cardinal.lift.{0} #(Iio W) := by
      simp [W]
    obtain ⟨g⟩ := Cardinal.lift_mk_eq'.1 h
    exact ⟨g.symm, g.symm.surjective⟩
  obtain ⟨g, hg⟩ := hQ
  let e : Ordinal.{0} → Q := fun o ↦ if h : o < W then g ⟨o, h⟩ else Classical.arbitrary Q
  have he : ∀ s, ∃ o < W, e o = s := fun s ↦ by
    obtain ⟨⟨o, ho⟩, h⟩ := hg s
    exact ⟨o, ho, (dite_eq_left (show o < W from ho)).trans h⟩
  let col : Cardinal.{0} → Q := fun ν ↦ e (sInf {o | ν = ℵ_ (o + 1)} % W)
  have hcol : ∀ (m : ℕ) (o : Ordinal.{0}), o < W → col (ℵ_ (W * m + o + 1)) = e o := by
    intro m o ho
    have h : {o' : Ordinal.{0} | ℵ_ (W * m + o + 1) = ℵ_ (o' + 1)} = {W * m + o} := by
      ext o'
      simp only [mem_ofPred_eq, mem_singleton_iff]
      constructor
      · intro h
        have := aleph.injective h
        exact (Order.succ_injective (by simpa [Order.succ_eq_add_one] using this)).symm
      · rintro rfl
        rfl
    simp only [col, h, csInf_singleton, Ordinal.mul_add_mod_self, Ordinal.mod_eq_of_lt ho]
  have hgood : ∀ (m : ℕ) (o : Ordinal.{0}), Good col m (ℵ_ (W * m + o + 1)) := by
    intro m
    induction m with
    | zero => exact fun _ ↦ trivial
    | succ m ih =>
      intro o s
      obtain ⟨o', ho', hs⟩ := he s
      refine ⟨ℵ_ (W * m + o' + 1), isRegular_aleph_add_one _, ?_, (hcol m o' ho').trans hs, ih o'⟩
      rw [aleph_lt_aleph, ← Order.succ_eq_add_one, ← Order.succ_eq_add_one, Order.succ_lt_succ_iff]
      calc W * m + o' < W * m + W := by gcongr
        _ = W * (m + 1 : ℕ) := by rw [Nat.cast_succ, mul_add_one]
        _ ≤ _ := le_self_add
  refine ⟨col, fun m s ↦ ?_⟩
  obtain ⟨o, ho, hs⟩ := he s
  exact ⟨_, isRegular_aleph_add_one _, (hcol m o ho).trans hs, hgood m o⟩

end TopologyByExample.OpenProblems.Resolved.OrdinalCube
