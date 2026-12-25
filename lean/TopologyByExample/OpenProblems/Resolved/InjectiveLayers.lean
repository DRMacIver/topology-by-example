/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Ordinal.Basic
import TopologyByExample.Theorems.SparseTwin070
import Mathlib.SetTheory.Cardinal.Regular

/-!
# Functions that are injective outside one fibre

Let `B` consist of the natural numbers and `ℵ₂` further points. For a natural number `n` let
`Layer n` be the set of the functions from a set `A` to `B` that are injective outside the fibre of
`n`. We show: if each `U n` contains `Layer n` and membership of a function in `U n` depends on
countably many of its values only, then the sets `U n` have a common element.

A recursion of length `ω₂` gives an increasing sequence of injections `q ξ` with values in the
further points and with small domains, such that the values of the extension of `q ξ` by the
constant `n` on a countable set `S n ξ`, contained in the domain of the next injection, guarantee
membership in `U n`. For uncountably cofinal `ξ` the part of `S n ξ` in the domain of `q ξ` is
contained in the domain of an earlier injection. So there is one injection which contains these
parts for infinitely many `ξ`, and we assign one such `ξ` to each `n`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.InjectiveLayers

/-- A well-ordered set of type `ω₂`. -/
abbrev W : Type := (ℵ_ 2).ord.ToType

/-- The natural numbers and `ℵ₂` further points. -/
abbrev B : Type := ℕ ⊕ W

/-- The functions that take no value twice, except perhaps `n`. -/
def Layer (A : Type) (n : ℕ) : Set (A → B) :=
  {x | ∀ a b, a ≠ b → x a = x b → x a = Sum.inl n}

variable {A : Type}

/-- A set of pairs that is the graph of an injection with a small domain. -/
structure Good (p : Set (A × W)) : Prop where
  functional : ∀ {a b c}, (a, b) ∈ p → (a, c) ∈ p → b = c
  injective : ∀ {a b c}, (a, c) ∈ p → (b, c) ∈ p → a = b
  small : #p ≤ ℵ₁

open Classical in
/-- The extension of a partial function by the constant `n`. -/
def val (n : ℕ) (p : Set (A × W)) (a : A) : B :=
  if h : ∃ b, (a, b) ∈ p then .inr h.choose else .inl n

theorem val_of_mem {n : ℕ} {p : Set (A × W)}
    (hp : ∀ {a b c}, (a, b) ∈ p → (a, c) ∈ p → b = c) {a : A} {b : W} (h : (a, b) ∈ p) :
    val n p a = .inr b := by
  have h' : ∃ b, (a, b) ∈ p := ⟨b, h⟩
  rw [val, dite_eq_left h', hp h'.choose_spec h]

theorem val_of_not {n : ℕ} {p : Set (A × W)} {a : A} (h : ¬ ∃ b, (a, b) ∈ p) :
    val n p a = .inl n := by
  rw [val, dite_eq_right h]

theorem val_mem_layer {n : ℕ} {p : Set (A × W)} (hp : Good p) : val n p ∈ Layer A n := by
  intro a b hab h
  by_cases ha : ∃ c, (a, c) ∈ p
  · obtain ⟨c, hc⟩ := ha
    by_cases hb : ∃ d, (b, d) ∈ p
    · obtain ⟨d, hd⟩ := hb
      rw [val_of_mem hp.functional hc, val_of_mem hp.functional hd] at h
      cases h
      exact (hab (hp.injective hc hd)).elim
    · rw [h, val_of_not hb]
  · exact val_of_not ha

theorem mk_W : #W = ℵ_ 2 := by rw [mk_ord_toType]

/-- A small partial injection can be extended to a given countable set. -/
theorem exists_extension (T : Set A) (hT : T.Countable) (p : Set (A × W)) (hp : Good p) :
    ∃ q, p ⊆ q ∧ Good q ∧ ∀ a ∈ T, ∃ b, (a, b) ∈ q := by
  let N : Set A := {a ∈ T | ¬ ∃ b, (a, b) ∈ p}
  have hN : Countable N := (hT.mono (sep_subset _ _)).to_subtype
  let R : Set W := Prod.snd '' p
  have hR : Rᶜ.Infinite := by
    intro h
    have h1 : #W ≤ #R + #(Rᶜ : Set W) := by
      rw [mk_sum_compl]
    have h2 : #R + #(Rᶜ : Set W) ≤ ℵ₁ :=
      add_le_of_le aleph0_lt_aleph_one.le (mk_image_le.trans hp.small)
        ((lt_aleph0_iff_set_finite.mpr h).le.trans aleph0_lt_aleph_one.le)
    rw [mk_W] at h1
    exact absurd (h1.trans h2) (not_le.mpr (aleph_lt_aleph.mpr (by norm_num)))
  obtain ⟨e, he⟩ := exists_injective_nat N
  let f : N → W := fun a ↦ hR.natEmbedding _ (e a)
  have hf : Function.Injective f := fun a b h ↦
    he ((hR.natEmbedding _).injective (Subtype.ext h))
  have hfR (a : N) : f a ∉ R := (hR.natEmbedding _ (e a)).property
  let g : N → A × W := fun a ↦ (a.val, f a)
  refine ⟨p ∪ range g, subset_union_left, ⟨?_, ?_, ?_⟩, fun a ha ↦ ?_⟩
  · rintro a b c (h1 | ⟨⟨x, hx⟩, h1⟩) (h2 | ⟨⟨y, hy⟩, h2⟩)
    · exact hp.functional h1 h2
    · obtain ⟨rfl, -⟩ := Prod.ext_iff.mp h2
      exact (hy.2 ⟨b, h1⟩).elim
    · obtain ⟨rfl, -⟩ := Prod.ext_iff.mp h1
      exact (hx.2 ⟨c, h2⟩).elim
    · obtain ⟨rfl, rfl⟩ := Prod.ext_iff.mp h1
      obtain ⟨h3, rfl⟩ := Prod.ext_iff.mp h2
      exact congrArg f (Subtype.ext h3.symm)
  · rintro a b c (h1 | ⟨x, h1⟩) (h2 | ⟨y, h2⟩)
    · exact hp.injective h1 h2
    · obtain ⟨-, rfl⟩ := Prod.ext_iff.mp h2
      exact (hfR y ⟨_, h1, rfl⟩).elim
    · obtain ⟨-, rfl⟩ := Prod.ext_iff.mp h1
      exact (hfR x ⟨_, h2, rfl⟩).elim
    · obtain ⟨rfl, h3⟩ := Prod.ext_iff.mp h1
      obtain ⟨rfl, h4⟩ := Prod.ext_iff.mp h2
      exact congrArg Subtype.val (hf (h3.trans h4.symm))
  · exact (mk_union_le _ _).trans (add_le_of_le aleph0_lt_aleph_one.le hp.small
      ((mk_le_aleph0_iff.mpr (countable_range g)).trans aleph0_lt_aleph_one.le))
  · by_cases h : ∃ b, (a, b) ∈ p
    · obtain ⟨b, hb⟩ := h
      exact ⟨b, Or.inl hb⟩
    · exact ⟨f ⟨a, ha, h⟩, Or.inr ⟨⟨a, ha, h⟩, rfl⟩⟩

theorem aleph_two : (ℵ_ 2 : Cardinal.{0}) = Order.succ ℵ₁ := by
  rw [succ_aleph]
  congr 1
  norm_num

theorem mk_Iio_W (ξ : W) : #(Iio ξ) ≤ ℵ₁ := by
  have h : #(Iio ξ) < #W := mk_Iio_lt ξ (by rw [mk_W, Ordinal.type_toType])
  exact Order.lt_succ_iff.mp (h.trans_eq (mk_W.trans aleph_two))

/-- A set of at most `ℵ₁` elements of `W` is strictly bounded. -/
theorem exists_above {ι : Type} (hι : #ι ≤ ℵ₁) (f : ι → W) : ∃ a, ∀ i, f i < a := by
  have h2 : (ℵ_ 2 : Cardinal.{0}).IsRegular := by
    have := isRegular_aleph_add_one 1
    rwa [show (1 : Ordinal.{0}) + 1 = 2 by norm_num] at this
  refine KappaDowker.exists_toType_above_of_lt_cof ?_ f
  rw [h2.cof_ord]
  exact hι.trans_lt (aleph_lt_aleph.mpr (by norm_num))

section Recursion

variable (F : Set (A × W) → Set (A × W))

/-- The recursion: extend the union of all earlier stages. -/
def stage : W → Set (A × W) :=
  WellFounded.fix (wellFounded_lt (α := W)) fun ξ ih ↦ F (⋃ η : Iio ξ, ih η.val η.property)

/-- The union of the stages before `ξ`. -/
def before (ξ : W) : Set (A × W) := ⋃ η : Iio ξ, stage F η.val

theorem stage_eq (ξ : W) : stage F ξ = F (before F ξ) := by
  rw [stage, WellFounded.fix_eq]
  rfl

variable {F} (hF : ∀ p, p ⊆ F p) (hgood : ∀ p, Good p → Good (F p))
include hF

theorem before_subset_stage (ξ : W) : before F ξ ⊆ stage F ξ := stage_eq F ξ ▸ hF _

omit hF in
theorem stage_subset_before {η ξ : W} (h : η < ξ) : stage F η ⊆ before F ξ :=
  subset_iUnion (fun η : Iio ξ ↦ stage F η.val) ⟨η, h⟩

theorem stage_mono : Monotone (stage F) := fun η ξ h ↦ by
  rcases h.eq_or_lt with rfl | h
  · exact subset_rfl
  · exact (stage_subset_before h).trans (before_subset_stage hF ξ)

include hgood

theorem good_stage (ξ : W) : Good (before F ξ) ∧ Good (stage F ξ) := by
  induction ξ using WellFoundedLT.induction with
  | ind ξ ih =>
    have h : Good (before F ξ) := by
      refine ⟨?_, ?_, ?_⟩
      · intro a b c h1 h2
        obtain ⟨⟨η, hη⟩, h1⟩ := mem_iUnion.mp h1
        obtain ⟨⟨ζ, hζ⟩, h2⟩ := mem_iUnion.mp h2
        exact (ih _ (max_lt hη hζ)).2.functional (stage_mono hF (le_max_left _ _) h1)
          (stage_mono hF (le_max_right _ _) h2)
      · intro a b c h1 h2
        obtain ⟨⟨η, hη⟩, h1⟩ := mem_iUnion.mp h1
        obtain ⟨⟨ζ, hζ⟩, h2⟩ := mem_iUnion.mp h2
        exact (ih _ (max_lt hη hζ)).2.injective (stage_mono hF (le_max_left _ _) h1)
          (stage_mono hF (le_max_right _ _) h2)
      · refine (mk_iUnion_le _).trans ?_
        exact mul_le_of_le aleph0_lt_aleph_one.le (mk_Iio_W ξ)
          (ciSup_le' fun η : Iio ξ ↦ (ih η.val η.property).2.small)
    exact ⟨h, stage_eq F ξ ▸ hgood _ h⟩

end Recursion

/-- Sets `U n` that contain the layers and are determined by countably many values have a common
element. -/
theorem exists_common (U : ℕ → Set (A → B))
    (hU : ∀ n, ∀ x ∈ U n, ∃ S : Set A, S.Countable ∧ ∀ y : A → B, (∀ a ∈ S, y a = x a) → y ∈ U n)
    (hA : ∀ n, Layer A n ⊆ U n) : ∃ y, ∀ n, y ∈ U n := by
  classical
  have hU' (n : ℕ) (x : A → B) : ∃ S : Set A, S.Countable ∧
      (x ∈ U n → ∀ y : A → B, (∀ a ∈ S, y a = x a) → y ∈ U n) := by
    by_cases hx : x ∈ U n
    · obtain ⟨S, hS, h⟩ := hU n x hx
      exact ⟨S, hS, fun _ ↦ h⟩
    · exact ⟨∅, countable_empty, fun h ↦ (hx h).elim⟩
  choose S hS hSU using hU'
  let T (p : Set (A × W)) : Set A := ⋃ n, S n (val n p)
  have hT (p : Set (A × W)) : (T p).Countable := countable_iUnion fun n ↦ hS n _
  have hext (p : Set (A × W)) : ∃ q, p ⊆ q ∧ (Good p → Good q ∧ ∀ a ∈ T p, ∃ b, (a, b) ∈ q) := by
    by_cases hp : Good p
    · obtain ⟨q, h1, h2⟩ := exists_extension (T p) (hT p) p hp
      exact ⟨q, h1, fun _ ↦ h2⟩
    · exact ⟨p, subset_rfl, fun h ↦ (hp h).elim⟩
  choose F hF hFgood using hext
  have hg := good_stage hF fun p hp ↦ (hFgood p hp).1
  have hmono := stage_mono hF
  -- the part of the determining sets inside the domain comes from an earlier stage
  let Dom (p : Set (A × W)) : Set A := {a | ∃ b, (a, b) ∈ p}
  let K (ξ : W) : Set A := T (before F ξ) ∩ Dom (before F ξ)
  have hK (ξ : W) : (K ξ).Countable := (hT _).mono inter_subset_left
  obtain ⟨γ, hγ⟩ : ∃ γ, ∀ β, ∃ ξ, β < ξ ∧ γ < ξ ∧ K ξ ⊆ Dom (stage F γ) := by
    by_contra! hcon
    choose β hβ using hcon
    -- an increasing sequence of length `ω₁` that is closed under `β`
    let V : Type := (ℵ₁ : Cardinal.{0}).ord.ToType
    have hV : #V = ℵ₁ := by rw [mk_ord_toType]
    have hstep (i : V) (g : ∀ j, j < i → W) : ∃ d, ∀ j hj, g j hj < d ∧ β (g j hj) < d := by
      have h1 : #(Iio i ⊕ Iio i) ≤ ℵ₁ := by
        rw [← add_def]
        have h2 : #(Iio i) ≤ ℵ₁ := (mk_set_le _).trans hV.le
        exact add_le_of_le aleph0_lt_aleph_one.le h2 h2
      obtain ⟨d, hd⟩ := exists_above h1
        (Sum.elim (fun j ↦ g j.val j.property) fun j ↦ β (g j.val j.property))
      exact ⟨d, fun j hj ↦ ⟨hd (.inl ⟨j, hj⟩), hd (.inr ⟨j, hj⟩)⟩⟩
    choose next hnext using hstep
    let Δ : V → W := WellFounded.fix (wellFounded_lt (α := V)) next
    have hΔ (i j : V) (h : j < i) : Δ j < Δ i ∧ β (Δ j) < Δ i := by
      have h1 : Δ i = next i fun j _ ↦ Δ j := WellFounded.fix_eq _ _ _
      rw [h1]
      exact hnext i (fun j _ ↦ Δ j) j h
    obtain ⟨d, hd, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := W)) {d | ∀ i, Δ i < d}
      (exists_above hV.le Δ)
    have hearlier (a : A) (ha : a ∈ K d) : ∃ i, a ∈ Dom (stage F (Δ i)) := by
      obtain ⟨-, b, hb⟩ := ha
      obtain ⟨⟨η, hη⟩, hb⟩ := mem_iUnion.mp hb
      by_contra! hno
      refine hmin η (fun i ↦ ?_) hη
      by_contra hi
      exact hno i ⟨b, hmono (not_lt.mp hi) hb⟩
    have : Nonempty V := mk_ne_zero_iff.mp (hV ▸ (aleph0_pos.trans aleph0_lt_aleph_one).ne')
    choose! i hi using hearlier
    obtain ⟨k, hk⟩ : ∃ k : V, ∀ a ∈ K d, i a < k := by
      have hc : #(K d) < (ℵ₁ : Cardinal.{0}).ord.cof := by
        rw [isRegular_aleph_one.cof_ord]
        exact (mk_le_aleph0_iff.mpr (hK d).to_subtype).trans_lt aleph0_lt_aleph_one
      obtain ⟨k, hk⟩ := KappaDowker.exists_toType_above_of_lt_cof hc fun a ↦ i a.val
      exact ⟨k, fun a ha ↦ hk ⟨a, ha⟩⟩
    obtain ⟨l, hl⟩ : ∃ l : V, k < l := by
      have hc : #Unit < (ℵ₁ : Cardinal.{0}).ord.cof := by
        rw [isRegular_aleph_one.cof_ord, mk_unit]
        exact one_lt_aleph0.trans aleph0_lt_aleph_one
      obtain ⟨l, hl⟩ := KappaDowker.exists_toType_above_of_lt_cof hc fun _ ↦ k
      exact ⟨l, hl ()⟩
    refine hβ (Δ k) d ((hΔ l k hl).2.trans (hd l)) (hd k) fun a ha ↦ ?_
    obtain ⟨b, hb⟩ := hi a ha
    exact ⟨b, hmono (hΔ k _ (hk a ha)).1.le hb⟩
  -- one stage for each `n`
  choose next h1 h2 h3 using hγ
  let ξ : ℕ → W := fun n ↦ Nat.rec (next γ) (fun _ x ↦ next x) n
  have hξ : StrictMono ξ := strictMono_nat_of_lt_succ fun n ↦ h1 (ξ n)
  have hξγ (n : ℕ) : γ < ξ n ∧ K (ξ n) ⊆ Dom (stage F γ) := by
    cases n with
    | zero => exact ⟨h2 _, h3 _⟩
    | succ n => exact ⟨h2 _, h3 _⟩
  let Q : Set (A × W) := ⋃ ζ, stage F ζ
  have hQ : ∀ {a b c}, (a, b) ∈ Q → (a, c) ∈ Q → b = c := by
    intro a b c h1 h2
    obtain ⟨η, h1⟩ := mem_iUnion.mp h1
    obtain ⟨ζ, h2⟩ := mem_iUnion.mp h2
    exact (hg (max η ζ)).2.functional (hmono (le_max_left _ _) h1) (hmono (le_max_right _ _) h2)
  let R (n : ℕ) : Set A := S n (val n (before F (ξ n))) \ Dom (before F (ξ n))
  have hR (n : ℕ) (a : A) (ha : a ∈ R n) (m : ℕ) (hnm : n < m) : a ∈ Dom (before F (ξ m)) := by
    obtain ⟨b, hb⟩ := (hFgood _ (hg (ξ n)).1).2 a (mem_iUnion.mpr ⟨n, ha.1⟩)
    rw [← stage_eq F (ξ n)] at hb
    exact ⟨b, stage_subset_before (hξ hnm) hb⟩
  have hdisj (n m : ℕ) (a : A) (hn : a ∈ R n) (hm : a ∈ R m) : n = m := by
    rcases lt_trichotomy n m with h | h | h
    · exact (hm.2 (hR n a hn m h)).elim
    · exact h
    · exact (hn.2 (hR m a hm n h)).elim
  let y : A → B := fun a ↦ if h : ∃ n, a ∈ R n then .inl h.choose else val 0 Q a
  refine ⟨y, fun n ↦ hSU n _ (hA n (val_mem_layer (hg (ξ n)).1)) y fun a ha ↦ ?_⟩
  by_cases hdom : a ∈ Dom (before F (ξ n))
  · have hγa : a ∈ Dom (stage F γ) := (hξγ n).2 ⟨mem_iUnion.mpr ⟨n, ha⟩, hdom⟩
    have hno : ¬ ∃ m, a ∈ R m := by
      rintro ⟨m, hm⟩
      obtain ⟨b, hb⟩ := hγa
      exact hm.2 ⟨b, stage_subset_before (hξγ m).1 hb⟩
    obtain ⟨b, hb⟩ := hdom
    have hbQ : (a, b) ∈ Q := mem_iUnion.mpr ⟨_, before_subset_stage hF _ hb⟩
    rw [val_of_mem (hg (ξ n)).1.functional hb]
    exact (dite_eq_right hno).trans (val_of_mem hQ hbQ)
  · have hex : ∃ m, a ∈ R m := ⟨n, ha, hdom⟩
    rw [val_of_not hdom]
    refine (dite_eq_left hex).trans ?_
    rw [hdisj _ n a hex.choose_spec ⟨ha, hdom⟩]

end TopologyByExample.OpenProblems.Resolved.InjectiveLayers
