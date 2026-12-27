/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.ZFC.Ordinal
public import TopologyByExample.Forcing.Satisfaction.CodedFormulas
public import TopologyByExample.OpenProblems.Resolved.LadderCones.Key
public import TopologyByExample.OpenProblems.Resolved.LadderCones.Names
public import TopologyByExample.OpenProblems.Resolved.LadderCones.Sentence

/-!
# The forcing statement holds in the universe

The conditions of `LadderCones.Basic` over the countable ordinals are coded
by sets. The combinatorial results on these conditions show that the forcing statement of
`LadderCones.Sentence` is true.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.LadderCones

open TopologyByExample.Forcing (zfNat_mem_iff)

/-! ### The countable ordinals -/

/-- The countable ordinals as a type. -/
abbrev Om : Type := (Cardinal.aleph 1).ord.ToType

theorem om_countable (a : Om) : (Set.Iic a).Countable := by
  have h : Cardinal.mk (Set.Iio a) < Cardinal.mk Om := Cardinal.mk_Iio_lt a (by simp)
  have h' : (Set.Iio a).Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable, ← Order.lt_succ_iff, Cardinal.succ_aleph0]
    exact h.trans_eq (by rw [Cardinal.mk_toType, Cardinal.card_ord])
  rw [← Set.insert_Iio]
  exact h'.insert a

noncomputable instance : Long Om where
  wf := wellFounded_lt
  countable_Iic := om_countable
  bounded s := by
    by_contra! h
    have hu : (Set.univ : Set Om) = ⋃ n, Set.Iic (s n) := by
      ext b
      obtain ⟨n, hn⟩ := h b
      simp only [Set.mem_univ, Set.mem_iUnion, Set.mem_Iic, true_iff]
      exact ⟨n, hn⟩
    have hc : (Set.univ : Set Om).Countable := by
      rw [hu]; exact Set.countable_iUnion fun n ↦ om_countable (s n)
    rw [Set.countable_univ_iff, ← Cardinal.mk_le_aleph0_iff, Cardinal.mk_toType,
      Cardinal.card_ord] at hc
    exact absurd Cardinal.aleph0_lt_aleph_one hc.not_gt

instance : Nonempty Om := by
  rw [← Cardinal.mk_ne_zero_iff, Cardinal.mk_toType, Cardinal.card_ord]
  exact (Cardinal.aleph_pos 1).ne'

/-- The order of the countable ordinals. -/
def OmLt (a b : Om) : Prop := a < b

instance : IsWellOrder Om OmLt := isWellOrder_lt (α := Om)

/-- Codes of the countable ordinals. -/
noncomputable def oc (a : Om) : ZFSet.{0} := (Ordinal.typein OmLt a).toZFSet

theorem oc_mem {a b : Om} : oc a ∈ oc b ↔ a < b := by
  rw [oc, oc, Ordinal.toZFSet_mem_toZFSet_iff, Ordinal.typein_lt_typein]
  rfl

theorem oc_inj {a b : Om} : oc a = oc b ↔ a = b := by
  rw [oc, oc, Ordinal.toZFSet_injective.eq_iff, Ordinal.typein_inj]

/-- Every type embeds into the universe of sets. -/
theorem exists_code (X : Type) : ∃ c : X → ZFSet.{0}, Function.Injective c :=
  ⟨fun x ↦ (Ordinal.typein (WellOrderingRel (α := X)) x).toZFSet, fun _ _ h ↦
    Ordinal.typein_injective _ (Ordinal.toZFSet_injective h)⟩

/-! ### Conditions -/

section Raw

variable {Ω : Type} [Long Ω]

/-- The word of `b` at the level `(β, k)` is an initial segment of length `n + 1` of the word
of `a`. -/
def Pre (r : Raw Ω (Crd Ω)) (b a β : Ω) (k n : ℕ) : Prop :=
  ∃ u w, r.fr b (β, k) = some u ∧ r.fr a (β, k) = some w ∧ u <+: w ∧ u.length = n + 1

theorem exists_pre {r : Raw Ω (Crd Ω)} (hr : Cond r) {a β : Ω} {k : ℕ} :
    (∃ n, Pre r a a β k n) ↔ r.fr a (β, k) ≠ none := by
  constructor
  · rintro ⟨n, u, w, h, -⟩ h'
    cases h.symm.trans h'
  · intro h
    obtain ⟨w, hw⟩ := Option.ne_none_iff_exists'.1 h
    have := hr.frame.last a _ w hw
    have hl : w.length ≠ 0 := by
      intro h0
      rw [List.length_eq_zero_iff.1 h0] at this
      cases this
    exact ⟨w.length - 1, w, w, hw, hw, List.prefix_rfl, by omega⟩

theorem pre_coh {r : Raw Ω (Crd Ω)} (hr : Cond r) {b a β : Ω} {k n : ℕ} (h : Pre r b a β k n) :
    n < k ∧ (∃ m, Pre r a a β k m) ∧ Pre r b b β k n ∧ (∀ b', Pre r b' a β k n → b' = b) ∧
      ∀ c m, Pre r c b β k m ↔ Pre r c a β k m ∧ m ≤ n := by
  obtain ⟨u, w, hu, hw, hp, hl⟩ := h
  refine ⟨?_, (exists_pre hr).2 (by rw [hw]; simp), ⟨u, u, hu, hu, List.prefix_rfl, hl⟩, ?_, ?_⟩
  · have := hr.frame.len b _ u hu
    change u.length ≤ k at this
    omega
  · rintro b' ⟨u', w', hu', hw', hp', hl'⟩
    cases hw.symm.trans hw'
    have he : u' = u := (List.prefix_of_prefix_length_le hp' hp (by omega)).eq_of_length (by omega)
    subst he
    exact Option.some.inj ((hr.frame.last b' _ _ hu').symm.trans (hr.frame.last b _ _ hu))
  · intro c m
    constructor
    · rintro ⟨v, u', hv, hu', hp', hl'⟩
      cases hu.symm.trans hu'
      exact ⟨⟨v, w, hv, hw, hp'.trans hp, hl'⟩, by have := hp'.length_le; omega⟩
    · rintro ⟨⟨v, w', hv, hw', hp', hl'⟩, hm⟩
      cases hw.symm.trans hw'
      exact ⟨v, u, hv, hu, List.prefix_of_prefix_length_le hp' hp (by omega), hl'⟩

theorem pre_mono {r s : Raw Ω (Crd Ω)} (hr : Cond r) (hs : s ≤ r) {b a β : Ω} {k n : ℕ}
    (h : Pre r b a β k n) : Pre s b a β k n := by
  obtain ⟨u, w, hu, hw, h⟩ := h
  exact ⟨u, w, fr_mono hr.frame (le_def.1 hs).1 hu, fr_mono hr.frame (le_def.1 hs).1 hw, h⟩

theorem pre_complete {r s : Raw Ω (Crd Ω)} (hr : Cond r) (hs : s ≤ r) {a β : Ω} {k n : ℕ}
    (ht : Tip r a) (h : Pre s a a β k n) : Pre r a a β k n := by
  obtain ⟨i, hi⟩ := ht
  obtain ⟨w, hw⟩ := Option.ne_none_iff_exists'.1 hi
  have := (le_def.1 hs).1.2 a (hr.frame.le a i w hw)
  unfold Pre at h ⊢
  rwa [this] at h

/-- The empty condition. -/
theorem exists_top [Nonempty Ω] : ∃ o : Raw Ω (Crd Ω), Cond o ∧ ∀ r, Cond r → r ≤ o := by
  obtain ⟨z, -, hz⟩ := (Long.wf (Ω := Ω)).has_min univ univ_nonempty
  refine ⟨⟨z, fun _ _ ↦ none, fun _ ↦ none⟩, ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩, fun r hr ↦ ?_⟩
  · exact ⟨fun _ _ _ h ↦ (by cases h), fun _ _ _ h ↦ (by cases h), fun _ _ _ h ↦ (by cases h),
      fun _ _ _ h ↦ (by cases h), fun _ _ _ h ↦ (h rfl).elim, fun _ _ _ ↦ (by simp),
      fun _ ⟨_, h⟩ ↦ (h rfl).elim⟩
  · convert countable_empty
    ext c
    simp [supp]
  · intro c x h; cases h
  · intro c x h; cases h
  · intro c h; exact (h rfl).elim
  · refine le_def.2 ⟨⟨not_lt.1 (hz _ trivial), fun δ hδ ↦ ?_⟩, fun c ↦ .none _⟩
    funext i
    by_contra h
    obtain ⟨w, hw⟩ := Option.ne_none_iff_exists'.1 h
    exact hz i.1 trivial ((hr.frame.lt δ i w hw).trans_le hδ)

variable (Ω) in
/-- The forcing notion. -/
abbrev Cnd : Type := {r : Raw Ω (Crd Ω) // Cond r}

/-- Names for sets of tips have names for selections. -/
theorem exists_selection [Nonempty Ω] (S : Cnd Ω → Ω → Prop)
    (hS : ∀ r s δ, S r δ → s ≤ r → S s δ) :
    ∃ F : Cnd Ω → Ω → ℕ → Ω → Prop,
      (∀ r β k b, F r β k b → (∀ s ≤ r, F s β k b) ∧ ∀ b', F r β k b' → b' = b) ∧
      ∀ a p, ∃ r ≤ p, Tip r.val a → ∃ l,
        (S r a ∧ ∀ β k, l < k → r.val.fr a (β, k) ≠ none →
          ∃ b, S r b ∧ F r β k b ∧ ∃ n, Pre r.val b a β k n) ∨
        ((∀ s ≤ r, ¬ S s a) ∧ ∀ β k, l < k → r.val.fr a (β, k) ≠ none →
          ∀ b, ∀ s ≤ r, ¬ F s β k b) := by
  obtain ⟨c, hc, hdec⟩ := exists_coordinate (fun r δ ↦ ∃ r' : Cnd Ω, r ≤ r'.val ∧ S r' δ)
    fun r s δ ⟨r', h, h'⟩ hs ↦ ⟨r', hs.trans h, h'⟩
  refine ⟨fun r β k b ↦ ∃ y, r.val.val c = some y ∧ β < y.h ∧ y.f (β, k) = some b, ?_, ?_⟩
  · rintro r β k b ⟨y, hy, hβ, hf⟩
    refine ⟨fun s hs ↦ ?_, ?_⟩
    · obtain ⟨x, hx, hh, hxy⟩ := (le_def.1 hs).2 c y hy
      exact ⟨x, hx, hβ.trans_le hh, (hxy (β, k) hβ).trans hf⟩
    · rintro b' ⟨y', hy', -, hf'⟩
      cases hy.symm.trans hy'
      exact Option.some.inj (hf'.symm.trans hf)
  · intro a p
    obtain ⟨h₁, h₁'⟩ := p.property.lift (le_max_left p.val.ht a)
    obtain ⟨s, hs, hsr, -, y, hy, hhy, -⟩ := hc.raises _ h₁ (max p.val.ht a, 0) none
      fun x hx ↦ h₁.h_le c x hx
    refine ⟨⟨s, hs⟩, hsr.trans h₁', fun ht ↦ ?_⟩
    have hay : a ≤ y.h := (le_max_right _ _).trans hhy
    obtain ⟨v, hv, l, hl⟩ := hs.settled c y hy a ht hay
    refine ⟨l, ?_⟩
    have hlt : ∀ β k, s.fr a (β, k) ≠ none → β < y.h := fun β k h ↦ by
      obtain ⟨w, hw⟩ := Option.ne_none_iff_exists'.1 h
      exact (hs.frame.lt a _ w hw).trans_le hay
    cases v with
    | true =>
      have hSs : ∀ b, Dec c s b true → S ⟨s, hs⟩ b := fun b hb ↦ by
        obtain ⟨r', h, h'⟩ := hdec s b true hb
        exact hS _ _ _ h' h
      refine Or.inl ⟨hSs a hv, fun β k hk h ↦ ?_⟩
      obtain ⟨w, hw⟩ := Option.ne_none_iff_exists'.1 h
      obtain ⟨b, u, hb, hu, hp, hd⟩ := (hl _ w hw hk.le).1 rfl
      obtain ⟨n, u', w', hu', -, -, hn⟩ :=
        (exists_pre hs).2 (by rw [hu]; simp : s.fr b (β, k) ≠ none)
      cases hu.symm.trans hu'
      exact ⟨b, hSs b hd, ⟨y, hy, hlt β k h, hb⟩, n, u, w, hu, hw, hp, hn⟩
    | false =>
      refine Or.inr ⟨fun t ht' h ↦ hdec s a false hv t.val ht' t.property ⟨t, le_rfl, h⟩, ?_⟩
      rintro β k hk h b t ht' ⟨y', hy', -, hf⟩
      obtain ⟨w, hw⟩ := Option.ne_none_iff_exists'.1 h
      obtain ⟨x, hx, -, hxy⟩ := (le_def.1 ht').2 c y hy
      cases hx.symm.trans hy'
      cases hf.symm.trans ((hxy (β, k) (hlt β k h)).trans ((hl _ w hw hk.le).2 rfl))

/-- Names for choices of levels are caught by a tip. -/
theorem exists_catch (g : Cnd Ω → Ω → Ω → ℕ → Prop) (p : Cnd Ω) :
    ∃ q ≤ p, ∃ a, Tip q.val a ∧ ∀ β k, q.val.fr a (β, k) ≠ none →
      (∀ r ≤ q, ¬ g r a β k) ∨ ∀ μ, ∀ r ≤ q, ∃ s ≤ r, ∃ b, μ < b ∧ g s b β k := by
  let D : Lev Ω → Set (Raw Ω (Crd Ω)) := fun i ↦
    {r | (∀ μ, ∀ s : Cnd Ω, s.val ≤ r → ∃ t ≤ s, ∃ b, μ < b ∧ g t b i.1 i.2) ∨
      ∃ μ < r.ht, ∀ s : Cnd Ω, s.val ≤ r → ∀ b, g s b i.1 i.2 → b ≤ μ}
  have hD : ∀ i, DenseOpen (D i) := by
    intro i
    constructor
    · intro r hr
      by_cases h : ∀ μ, ∀ s : Cnd Ω, s.val ≤ r → ∃ t ≤ s, ∃ b, μ < b ∧ g t b i.1 i.2
      · exact ⟨r, le_rfl, hr, Or.inl h⟩
      · push Not at h
        obtain ⟨μ, s, hs, h⟩ := h
        obtain ⟨ν, hν⟩ := exists_gt' μ
        obtain ⟨h₁, h₂⟩ := s.property.lift (le_max_left s.val.ht ν)
        exact ⟨_, h₂.trans hs, h₁, Or.inr ⟨μ, hν.trans_le (le_max_right _ _),
          fun t ht b hb ↦ not_lt.1 fun hlt ↦ h t (ht.trans h₂) b hlt hb⟩⟩
    · rintro r s (h | ⟨μ, hμ, h⟩) hs
      · exact Or.inl fun μ t ht ↦ h μ t (ht.trans hs)
      · exact Or.inr ⟨μ, hμ.trans_le (le_def.1 hs).1.1, fun t ht ↦ h t (ht.trans hs)⟩
  obtain ⟨q, hq, hqp, δ, hδ, h⟩ := exists_generic_tip hD p.property
  refine ⟨⟨q, hq⟩, hqp, δ, hδ, fun β k hi ↦ ?_⟩
  obtain ⟨r, hr | ⟨μ, hμ, hr⟩, hqr, hlt⟩ := h (β, k) hi
  · exact Or.inr fun μ s hs ↦ hr μ s (LE.le.trans (α := Raw Ω (Crd Ω)) hs hqr)
  · exact Or.inl fun s hs hg ↦
      (hr s (LE.le.trans (α := Raw Ω (Crd Ω)) hs hqr) δ hg).not_gt (hμ.trans hlt)

end Raw

/-! ### Coding -/

/-- The set of codes of elements with a given property. -/
noncomputable def cset {X : Type} (c : X → ZFSet.{0}) (R : X → Prop) : ZFSet.{0} :=
  ZFSet.range fun x : {x // R x} ↦ c x.val

theorem mem_cset {X : Type} {c : X → ZFSet.{0}} {R : X → Prop} {z : ZFSet.{0}} :
    z ∈ cset c R ↔ ∃ x, R x ∧ c x = z := by
  rw [cset, ZFSet.mem_range]
  exact ⟨fun ⟨x, h⟩ ↦ ⟨x.val, x.property, h⟩, fun ⟨x, h, h'⟩ ↦ ⟨⟨x, h⟩, h'⟩⟩

theorem cset_mem {X : Type} {c : X → ZFSet.{0}} (hc : Function.Injective c) {R : X → Prop}
    {x : X} : c x ∈ cset c R ↔ R x := by
  rw [mem_cset]
  exact ⟨fun ⟨y, h, h'⟩ ↦ hc h' ▸ h, fun h ↦ ⟨x, h, rfl⟩⟩

/-- The set of codes of countable ordinals. -/
noncomputable abbrev Oc : ZFSet.{0} := cset oc fun _ ↦ True

theorem forall_oc {p : ZFSet.{0} → Prop} : (∀ a ∈ Oc, p a) ↔ ∀ a, p (oc a) := by
  simp only [mem_cset, true_and]
  exact ⟨fun h a ↦ h _ ⟨a, rfl⟩, fun h _ ⟨a, ha⟩ ↦ ha ▸ h a⟩

theorem exists_oc {p : ZFSet.{0} → Prop} : (∃ a ∈ Oc, p a) ↔ ∃ a, p (oc a) := by
  simp only [mem_cset, true_and]
  exact ⟨fun ⟨_, ⟨a, ha⟩, h⟩ ↦ ⟨a, ha ▸ h⟩, fun ⟨a, h⟩ ↦ ⟨_, ⟨a, rfl⟩, h⟩⟩

theorem forall_om {p : ZFSet.{0} → Prop} :
    (∀ a ∈ ZFSet.omega, p a) ↔ ∀ n : ℕ, p (Forcing.zfNat n) := by
  simp only [Forcing.mem_omega_iff]
  exact ⟨fun h a ↦ h _ ⟨a, rfl⟩, fun h _ ⟨a, ha⟩ ↦ ha ▸ h a⟩

theorem exists_om {p : ZFSet.{0} → Prop} :
    (∃ a ∈ ZFSet.omega, p a) ↔ ∃ n : ℕ, p (Forcing.zfNat n) := by
  simp only [Forcing.mem_omega_iff]
  exact ⟨fun ⟨_, ⟨a, ha⟩, h⟩ ↦ ⟨a, ha ▸ h⟩, fun ⟨a, h⟩ ↦ ⟨_, ⟨a, rfl⟩, h⟩⟩

theorem nat_inj {m n : ℕ} : Forcing.zfNat.{0} m = Forcing.zfNat n ↔ m = n :=
  ⟨fun h ↦ by_contra fun h' ↦ Forcing.zfNat_ne_of_ne h' h, fun h ↦ h ▸ rfl⟩

section Code

variable {X : Type} {c : X → ZFSet.{0}} (hc : Function.Injective c)

theorem forall_cd {p : ZFSet.{0} → Prop} : (∀ a ∈ cset c fun _ ↦ True, p a) ↔ ∀ a, p (c a) := by
  simp only [mem_cset, true_and]
  exact ⟨fun h a ↦ h _ ⟨a, rfl⟩, fun h _ ⟨a, ha⟩ ↦ ha ▸ h a⟩

theorem exists_cd {p : ZFSet.{0} → Prop} : (∃ a ∈ cset c fun _ ↦ True, p a) ↔ ∃ a, p (c a) := by
  simp only [mem_cset, true_and]
  exact ⟨fun ⟨_, ⟨a, ha⟩, h⟩ ↦ ⟨a, ha ▸ h⟩, fun ⟨a, h⟩ ↦ ⟨_, ⟨a, rfl⟩, h⟩⟩

variable (c) in
/-- The code of a relation between conditions. -/
noncomputable def cle (R : X → X → Prop) : ZFSet.{0} :=
  cset (fun x : X × X ↦ ZFSet.pair (c x.1) (c x.2)) fun x ↦ R x.1 x.2

variable (c) in
/-- The code of the name for the chains. -/
noncomputable def cH (R : X → Om → Om → Om → ℕ → ℕ → Prop) : ZFSet.{0} :=
  cset (fun x : X × Om × Om × Om × ℕ × ℕ ↦ ZFSet.pair (c x.1) (tup (oc x.2.1) (oc x.2.2.1)
    (oc x.2.2.2.1) (Forcing.zfNat x.2.2.2.2.1) (Forcing.zfNat x.2.2.2.2.2)))
    fun x ↦ R x.1 x.2.1 x.2.2.1 x.2.2.2.1 x.2.2.2.2.1 x.2.2.2.2.2

variable (c) in
/-- The code of a name for a partial selection. -/
noncomputable def cF (R : X → Om → ℕ → Om → Prop) : ZFSet.{0} :=
  cset (fun x : X × Om × ℕ × Om ↦ ZFSet.pair (c x.1) (trip (oc x.2.1)
    (Forcing.zfNat x.2.2.1) (oc x.2.2.2))) fun x ↦ R x.1 x.2.1 x.2.2.1 x.2.2.2

include hc

theorem mem_cle {R : X → X → Prop} {x y : X} : ZFSet.pair (c x) (c y) ∈ cle c R ↔ R x y := by
  refine cset_mem (x := (x, y)) (c := fun x : X × X ↦ ZFSet.pair (c x.1) (c x.2)) ?_
  rintro ⟨x, y⟩ ⟨x', y'⟩ h
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.1 h
  rw [Prod.mk.injEq]
  exact ⟨hc h₁, hc h₂⟩

theorem mem_cH {R : X → Om → Om → Om → ℕ → ℕ → Prop} {x : X} {b a β : Om} {k n : ℕ} :
    At (cH c R) (c x) (oc b) (oc a) (oc β) (Forcing.zfNat k) (Forcing.zfNat n) ↔
      R x b a β k n := by
  refine cset_mem (x := (x, b, a, β, k, n)) (c := fun x : X × Om × Om × Om × ℕ × ℕ ↦
    ZFSet.pair (c x.1) (tup (oc x.2.1) (oc x.2.2.1) (oc x.2.2.2.1) (Forcing.zfNat x.2.2.2.2.1)
      (Forcing.zfNat x.2.2.2.2.2))) ?_
  rintro ⟨x, b, a, β, k, n⟩ ⟨x', b', a', β', k', n'⟩ h
  simp only [ZFSet.pair_inj, oc_inj, nat_inj] at h
  obtain ⟨h, rfl, rfl, rfl, rfl, rfl⟩ := h
  rw [hc h]

theorem mem_cF {R : X → Om → ℕ → Om → Prop} {x : X} {b β : Om} {k : ℕ} :
    ZFSet.pair (c x) (trip (oc β) (Forcing.zfNat k) (oc b)) ∈ cF c R ↔ R x β k b := by
  refine cset_mem (x := (x, β, k, b)) (c := fun x : X × Om × ℕ × Om ↦ ZFSet.pair (c x.1)
    (trip (oc x.2.1) (Forcing.zfNat x.2.2.1) (oc x.2.2.2))) ?_
  rintro ⟨x, β, k, b⟩ ⟨x', β', k', b'⟩ h
  simp only [ZFSet.pair_inj, oc_inj, nat_inj] at h
  obtain ⟨h, rfl, rfl, rfl⟩ := h
  rw [hc h]

end Code

/-- The forcing construction can use precisely the countable ordinals as indices. -/
theorem forcingAt_oc : ∃ P L o H, ForcingAt univ ZFSet.omega P L o Oc H := by
  obtain ⟨c, hc⟩ := exists_code (Cnd Om)
  obtain ⟨o, ho, htop⟩ := exists_top (Ω := Om)
  let H := cH c fun r b a β k n ↦ Pre r.val b a β k n
  have hlev : ∀ (r : Cnd Om) a β k, OnLev ZFSet.omega (At H (c r)) (oc a) (oc β)
      (Forcing.zfNat k) ↔ r.val.fr a (β, k) ≠ none := fun r a β k ↦ by
    rw [OnLev, exists_om, ← exists_pre r.property]
    simp only [H, mem_cH hc]
  have htip : ∀ (r : Cnd Om) a, IsTip Oc ZFSet.omega (At H (c r)) (oc a) ↔ Tip r.val a :=
    fun r a ↦ by
      simp only [IsTip, exists_oc, exists_om, hlev, Tip, Prod.exists]
  refine ⟨cset c fun _ ↦ True, cle c (· ≤ ·), c ⟨o, ho⟩, H, ⟨?_, ?_, ?_, ?_, ?_⟩, ?_, ?_, ?_⟩
  · exact (cset_mem hc).2 trivial
  · intro z hz
    obtain ⟨⟨x, y⟩, -, rfl⟩ := mem_cset.1 hz
    exact ⟨_, (cset_mem hc).2 trivial, _, (cset_mem hc).2 trivial, rfl⟩
  · simp only [forall_cd, mem_cle hc]
    exact fun r ↦ le_rfl
  · simp only [forall_cd, mem_cle hc]
    exact fun p q r h h' ↦ h.trans h'
  · simp only [forall_cd, mem_cle hc]
    exact fun r ↦ htop r.val r.property
  · simp only [NameOK, Coh, Lad, forall_cd, forall_om, exists_oc, exists_om, hlev, htip,
      H, mem_cH hc, mem_cle hc, oc_inj, nat_inj, zfNat_mem_iff]
    intro r
    refine ⟨fun b a β k n h ↦ ?_, ⟨fun a β k β' h h' ↦ ?_, fun a h l ↦ ?_⟩, fun s hs ↦
      ⟨fun b a β k n h ↦ pre_mono r.property hs h, fun a h β k n h' ↦
        pre_complete r.property hs h h'⟩⟩
    · obtain ⟨h₁, h₂, h₃, h₄, h₅⟩ := pre_coh r.property h
      refine ⟨h₁, (exists_pre r.property).1 h₂, h₃, h₄, fun c m ↦ ?_⟩
      rw [h₅ c m, le_iff_lt_or_eq]
    · exact congrArg Prod.fst (r.property.frame.uniq a (β', k) (β, k) h' h rfl)
    · obtain ⟨⟨β, k⟩, hk, h⟩ := r.property.frame.unb a h (l + 1)
      exact ⟨β, k, hk, h⟩
  · intro S _ hS
    simp only [Down, forall_cd, mem_cle hc] at hS
    obtain ⟨F, hF, hF'⟩ := exists_selection (fun r a ↦ ZFSet.pair (c r) (oc a) ∈ S)
      fun r s δ h hs ↦ hS r s hs δ h
    refine ⟨cF c F, trivial, ?_⟩
    simp only [NameSel, Correct, forall_cd, exists_cd, forall_om, exists_om, hlev, htip,
      H, mem_cH hc, mem_cF hc, mem_cle hc, oc_inj, zfNat_mem_iff]
    exact ⟨fun r β k b h ↦ hF r β k b h, hF'⟩
  · intro g _ _
    simp only [Catches, forall_cd, exists_cd, forall_om, hlev, htip, mem_cle hc, oc_mem]
    exact fun p ↦ exists_catch (fun r a β k ↦
      ZFSet.pair (c r) (trip (oc a) (oc β) (Forcing.zfNat k)) ∈ g) p

/-- The forcing statement is true. -/
theorem forcingIn_univ : ForcingIn univ := by
  obtain ⟨P, L, o, H, h⟩ := forcingAt_oc
  exact ⟨_, trivial, rfl, P, trivial, L, trivial, o, trivial, Oc, trivial, H, trivial, h⟩

end TopologyByExample.LadderCones
