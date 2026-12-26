/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Base
public import TopologyByExample.Forcing.Layer006
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Terms

/-!
# Splitting a limit ordinal into real and discrete slots

Every ordinal `α` splits uniquely as `λ + n` with `λ` zero or a limit
ordinal and `n` finite. Sending `α` to `λ + 2n` and `λ + 2n + 1` gives
two disjoint, order-preserving copies of every limit ordinal inside
itself, with exact union equal to the ordinal.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureHorizontal

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {A B i j k κ x y z α β : ZFSet.{u}}

/-- The first coordinate of an ordered pair `ZFSet.pair a b`, or `∅` otherwise. -/
def fst (p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.sep (fun a ↦ ∃ b ∈ ZFSet.sUnion p, p = ZFSet.pair a b) (ZFSet.sUnion p))

/-- The second coordinate of an ordered pair `ZFSet.pair a b`, or `∅` otherwise. -/
def snd (p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.sep (fun b ↦ ∃ a ∈ ZFSet.sUnion p, p = ZFSet.pair a b) (ZFSet.sUnion p))

/-- First projection of an ordered pair. -/
theorem fst_pair (a b : ZFSet.{u}) : fst (ZFSet.pair a b) = a := by
  have ha : a ∈ ZFSet.sUnion (ZFSet.pair a b) :=
    ZFSet.mem_sUnion.mpr ⟨{a, b}, by simp [ZFSet.pair], by simp⟩
  have hb : b ∈ ZFSet.sUnion (ZFSet.pair a b) :=
    ZFSet.mem_sUnion.mpr ⟨{a, b}, by simp [ZFSet.pair], by simp⟩
  unfold fst
  ext z
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨a', ha', hz⟩
    obtain ⟨-, b', -, he⟩ := ZFSet.mem_sep.mp ha'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hz
  · intro hz
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, b, hb, rfl⟩, hz⟩

/-- Second projection of an ordered pair. -/
theorem snd_pair (a b : ZFSet.{u}) : snd (ZFSet.pair a b) = b := by
  have ha : a ∈ ZFSet.sUnion (ZFSet.pair a b) :=
    ZFSet.mem_sUnion.mpr ⟨{a, b}, by simp [ZFSet.pair], by simp⟩
  have hb : b ∈ ZFSet.sUnion (ZFSet.pair a b) :=
    ZFSet.mem_sUnion.mpr ⟨{a, b}, by simp [ZFSet.pair], by simp⟩
  unfold snd
  ext z
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨b', hb', hz⟩
    obtain ⟨-, a', -, he⟩ := ZFSet.mem_sep.mp hb'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hz
  · intro hz
    exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, a, ha, rfl⟩, hz⟩

/-- `fst` preserves membership in any transitive model. -/
theorem fst_mem {p : ZFSet.{u}} (hp : p ∈ V) : fst p ∈ V :=
  sUnion_mem (sep_mem_of_definable (by
    have hu := sUnion_mem hp
    zfdef) (sUnion_mem hp))

/-- `snd` preserves membership in any transitive model. -/
theorem snd_mem {p : ZFSet.{u}} (hp : p ∈ V) : snd p ∈ V :=
  sUnion_mem (sep_mem_of_definable (by
    have hu := sUnion_mem hp
    zfdef) (sUnion_mem hp))

/-- `fst` is definable. -/
theorem definable_fst : Definable2 V (fun p a ↦ a = fst p) := by
  have h : Definable2 V (fun p a ↦ ∀ z ∈ V, z ∈ a ↔
      ∃ u ∈ V, (∀ w ∈ V, w ∈ u ↔ ∃ q ∈ p, w ∈ q) ∧
        ∃ x ∈ u, (∃ b ∈ u, p = ZFSet.pair x b) ∧ z ∈ x) := by
    zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 1 = fst (ρ 0)
  have hu_iff {u} (hu : u ∈ V) : (∀ w ∈ V, w ∈ u ↔ ∃ q ∈ ρ 0, w ∈ q) ↔ u = ZFSet.sUnion (ρ 0) := by
    constructor
    · intro h
      ext w
      by_cases hw : w ∈ V
      · rw [h w hw, ZFSet.mem_sUnion]
      · exact ⟨fun h' ↦ (hw (TransitiveModel.trans hu h')).elim,
          fun h' ↦ (hw (TransitiveModel.trans (sUnion_mem (hρ 0)) h')).elim⟩
    · intro he w _
      rw [he, ZFSet.mem_sUnion]
  constructor
  · intro ha
    ext z
    by_cases hz : z ∈ V
    · rw [ha z hz, fst, ZFSet.mem_sUnion]
      simp only [ZFSet.mem_sep]
      constructor
      · rintro ⟨u, hu, huf, x, hx, hb, hzx⟩
        have he := (hu_iff hu).mp huf
        exact ⟨x, ⟨he ▸ hx, he ▸ hb⟩, hzx⟩
      · rintro ⟨x, ⟨hx, hb⟩, hzx⟩
        exact ⟨_, sUnion_mem (hρ 0), (hu_iff (sUnion_mem (hρ 0))).mpr rfl, x, hx, hb, hzx⟩
    · refine ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 1) h)).elim,
        fun h ↦ (hz (TransitiveModel.trans (fst_mem (hρ 0)) h)).elim⟩
  · intro he z _
    rw [he, fst, ZFSet.mem_sUnion]
    simp only [ZFSet.mem_sep]
    constructor
    · rintro ⟨x, ⟨hx, hb⟩, hzx⟩
      exact ⟨_, sUnion_mem (hρ 0), (hu_iff (sUnion_mem (hρ 0))).mpr rfl, x, hx, hb, hzx⟩
    · rintro ⟨u, hu, huf, x, hx, hb, hzx⟩
      have heu := (hu_iff hu).mp huf
      exact ⟨x, ⟨heu ▸ hx, heu ▸ hb⟩, hzx⟩

/-- `snd` is definable. -/
theorem definable_snd : Definable2 V (fun p b ↦ b = snd p) := by
  have h : Definable2 V (fun p b ↦ ∀ z ∈ V, z ∈ b ↔
      ∃ u ∈ V, (∀ w ∈ V, w ∈ u ↔ ∃ q ∈ p, w ∈ q) ∧
        ∃ y ∈ u, (∃ a ∈ u, p = ZFSet.pair a y) ∧ z ∈ y) := by
    zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 1 = snd (ρ 0)
  have hu_iff {u} (hu : u ∈ V) : (∀ w ∈ V, w ∈ u ↔ ∃ q ∈ ρ 0, w ∈ q) ↔ u = ZFSet.sUnion (ρ 0) := by
    constructor
    · intro h
      ext w
      by_cases hw : w ∈ V
      · rw [h w hw, ZFSet.mem_sUnion]
      · exact ⟨fun h' ↦ (hw (TransitiveModel.trans hu h')).elim,
          fun h' ↦ (hw (TransitiveModel.trans (sUnion_mem (hρ 0)) h')).elim⟩
    · intro he w _
      rw [he, ZFSet.mem_sUnion]
  constructor
  · intro hb
    ext z
    by_cases hz : z ∈ V
    · rw [hb z hz, snd, ZFSet.mem_sUnion]
      simp only [ZFSet.mem_sep]
      constructor
      · rintro ⟨u, hu, huf, y, hy, ha, hzy⟩
        have he := (hu_iff hu).mp huf
        exact ⟨y, ⟨he ▸ hy, he ▸ ha⟩, hzy⟩
      · rintro ⟨y, ⟨hy, ha⟩, hzy⟩
        exact ⟨_, sUnion_mem (hρ 0), (hu_iff (sUnion_mem (hρ 0))).mpr rfl, y, hy, ha, hzy⟩
    · refine ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 1) h)).elim,
        fun h ↦ (hz (TransitiveModel.trans (snd_mem (hρ 0)) h)).elim⟩
  · intro he z _
    rw [he, snd, ZFSet.mem_sUnion]
    simp only [ZFSet.mem_sep]
    constructor
    · rintro ⟨y, ⟨hy, ha⟩, hzy⟩
      exact ⟨_, sUnion_mem (hρ 0), (hu_iff (sUnion_mem (hρ 0))).mpr rfl, y, hy, ha, hzy⟩
    · rintro ⟨u, hu, huf, y, hy, ha, hzy⟩
      have heu := (hu_iff hu).mp huf
      exact ⟨y, ⟨heu ▸ hy, heu ▸ ha⟩, hzy⟩

open Classical in
/-- A recursion step for splitting an ordinal `x` into `(λ, n)` with `x = λ + n`. -/
def splitStep (x r : ZFSet.{u}) : ZFSet.{u} :=
  if x = ∅ then ZFSet.pair ∅ ∅
  else if h : ∃ y ∈ x, x = insert y y then
    let y := Classical.choose h
    let p := apply r y
    ZFSet.pair (fst p) (insert (snd p) (snd p))
  else ZFSet.pair x ∅

/-- Decomposition `α ↦ (λ, n)` as a pair of ordinals. -/
def splitOrd (α : ZFSet.{u}) : ZFSet.{u} :=
  wfRec splitStep α

/-- The limit part of an ordinal (or `∅` for finite ordinals). -/
def limPart (α : ZFSet.{u}) : ZFSet.{u} := fst (splitOrd α)

/-- The finite remainder of an ordinal past its limit part. -/
def finPart (α : ZFSet.{u}) : ZFSet.{u} := snd (splitOrd α)

/-- The recursion equation for `splitOrd` at `∅`. -/
theorem splitOrd_empty : splitOrd (∅ : ZFSet.{u}) = ZFSet.pair ∅ ∅ := by
  rw [splitOrd, wfRec_eq, splitStep, ite_eq_left rfl]

/-- The recursion equation for `splitOrd` at a successor ordinal. -/
theorem splitOrd_succ (α : ZFSet.{u}) :
    splitOrd (insert α α) = ZFSet.pair (limPart α) (insert (finPart α) (finPart α)) := by
  have hne : insert α α ≠ (∅ : ZFSet.{u}) :=
    fun h ↦ ZFSet.notMem_empty α (h ▸ ZFSet.mem_insert α α)
  have hex : ∃ y ∈ insert α α, insert α α = insert y y := ⟨α, ZFSet.mem_insert α α, rfl⟩
  rw [splitOrd, wfRec_eq, splitStep, ite_eq_right hne, dite_eq_left hex]
  have hy := Classical.choose_spec hex
  have hyeq : Classical.choose hex = α := by
    have h₁ : Classical.choose hex ∈ insert α α := hy.1
    have h₂ : α ∈ insert (Classical.choose hex) (Classical.choose hex) :=
      hy.2 ▸ ZFSet.mem_insert α α
    rcases ZFSet.mem_insert_iff.mp h₁ with he | hm
    · exact he
    rcases ZFSet.mem_insert_iff.mp h₂ with he | hm'
    · exact he.symm
    exact (ZFSet.mem_asymm hm hm').elim
  have hval : apply (wfRecGraph splitStep (insert α α)) α = splitOrd α := by
    apply apply_eq_of_mem
    · refine ⟨fun z hz ↦ ?_, fun a b c hb hc ↦ ?_⟩
      · obtain ⟨y, -, rfl⟩ := mem_wfRecGraph.mp hz
        exact ⟨y, wfRec splitStep y, rfl⟩
      · obtain ⟨y₁, -, h₁⟩ := mem_wfRecGraph.mp hb
        obtain ⟨y₂, -, h₂⟩ := mem_wfRecGraph.mp hc
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
        rfl
    · exact mem_wfRecGraph.mpr ⟨α, ZFSet.mem_insert α α, rfl⟩
  dsimp only
  rw [hyeq]
  change ZFSet.pair (fst (apply (wfRecGraph splitStep (insert α α)) α))
    (insert (snd (apply (wfRecGraph splitStep (insert α α)) α))
      (snd (apply (wfRecGraph splitStep (insert α α)) α))) = _
  rw [hval]
  rfl

/-- Decomposition at a limit ordinal. -/
theorem splitOrd_limit {α : ZFSet.{u}} (hl : IsLimitOrdinal α) :
    splitOrd α = ZFSet.pair α ∅ := by
  rw [splitOrd, wfRec_eq, splitStep, ite_eq_right hl.2.1]
  have hno : ¬ ∃ y ∈ α, α = insert y y := by
    rintro ⟨y, hy, he⟩
    have hsy : insert y y ∈ α := hl.2.2 y hy
    rw [← he] at hsy
    exact ZFSet.mem_irrefl α hsy
  rw [dite_eq_right hno]

/-- Case split on ordinals into zero, successor, or `IsLimitOrdinal`. -/
private theorem ord_split {α : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) :
    α = ∅ ∨ (∃ β, α = insert β β ∧ ZFSet.IsOrdinal β) ∨ IsLimitOrdinal α := by
  by_cases h0 : α = ∅
  · exact .inl h0
  by_cases hs : ∃ β ∈ α, α = insert β β
  · obtain ⟨β, hβ, he⟩ := hs
    exact .inr (.inl ⟨β, he, hα.mem hβ⟩)
  refine .inr (.inr ⟨hα, h0, fun β hβ ↦ ?_⟩)
  have hβo := hα.mem hβ
  have hsub : insert β β ⊆ α := fun z hz ↦ by
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    exacts [hβ, hα.isTransitive _ hβ hz]
  rcases ((ZFSet.isOrdinal_succ hβo).subset_iff_eq_or_mem hα).mp hsub with he | hm
  · exact (hs ⟨β, hβ, he.symm⟩).elim
  · exact hm

/-- Decomposition properties for any ordinal `α`. -/
theorem splitOrd_spec {α : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) :
    (limPart α = ∅ ∨ IsLimitOrdinal (limPart α)) ∧
      finPart α ∈ ZFSet.omega ∧
      ordAdd (limPart α) (finPart α) = α := by
  induction α using ZFSet.inductionOn with
  | h α ih =>
    rcases ord_split hα with rfl | ⟨β, rfl, hβ⟩ | hl
    · have he1 : limPart ∅ = ∅ := by rw [limPart, splitOrd_empty, fst_pair]
      have he2 : finPart ∅ = ∅ := by rw [finPart, splitOrd_empty, snd_pair]
      rw [he1, he2]
      exact ⟨.inl rfl, ZFSet.omega_zero, ordAdd_empty ZFSet.isOrdinal_empty⟩
    · have hβm : β ∈ insert β β := ZFSet.mem_insert β β
      obtain ⟨hlim, hfin, hadd⟩ := ih β hβm hβ
      have hlo : ZFSet.IsOrdinal (limPart β) :=
        hlim.elim (fun h ↦ h ▸ ZFSet.isOrdinal_empty) (fun h ↦ h.1)
      have he1 : limPart (insert β β) = limPart β := by
        rw [limPart, splitOrd_succ, fst_pair]
      have he2 : finPart (insert β β) = insert (finPart β) (finPart β) := by
        rw [finPart, splitOrd_succ, snd_pair]
      rw [he1, he2]
      refine ⟨hlim, ZFSet.omega_succ hfin, ?_⟩
      rw [ordAdd_succ hlo (isOrdinal_omega.mem hfin), hadd]
    · have he1 : limPart α = α := by rw [limPart, splitOrd_limit hl, fst_pair]
      have he2 : finPart α = ∅ := by rw [finPart, splitOrd_limit hl, snd_pair]
      rw [he1, he2]
      exact ⟨.inr hl, ZFSet.omega_zero, ordAdd_empty hl.1⟩

/-- The even slot associated with an ordinal `α`: if `α = λ + n` then
`evenIdx α = λ + (n + n)`. -/
def evenIdx (α : ZFSet.{u}) : ZFSet.{u} :=
  ordAdd (limPart α) (ordAdd (finPart α) (finPart α))

/-- The odd slot associated with an ordinal `α`: if `α = λ + n` then
`oddIdx α = λ + (n + n + 1)`. -/
def oddIdx (α : ZFSet.{u}) : ZFSet.{u} :=
  insert (evenIdx α) (evenIdx α)

private theorem rank_insert_self {α : ZFSet.{u}} :
    (insert α α).rank = α.rank + 1 := by
  have h := ZFSet.rank_insert α α
  rw [← Order.succ_eq_add_one]
  exact h.trans (by
    rw [Order.succ_eq_add_one]
    exact max_eq_left (le_of_lt (Order.lt_succ _)))

private theorem rank_zfNat (n : ℕ) : (zfNat.{u} n).rank = (n : Ordinal.{u}) := by
  induction n with
  | zero => simp [zfNat]
  | succ n ih =>
    change (insert (zfNat.{u} n) (zfNat.{u} n)).rank = _
    rw [rank_insert_self, ih, Nat.cast_succ]

private theorem add_nat_right_cancel {a b : Ordinal.{u}} {n : ℕ}
    (h : a + (n : Ordinal.{u}) = b + (n : Ordinal.{u})) : a = b := by
  induction n with
  | zero => simpa using h
  | succ n ih =>
    rw [Nat.cast_succ, ← add_assoc, ← add_assoc,
      ← Order.succ_eq_add_one, ← Order.succ_eq_add_one] at h
    exact ih (Order.succ_injective h)

private theorem zfNat_inj {m n : ℕ} (h : zfNat.{u} m = zfNat.{u} n) : m = n := by
  have := congrArg ZFSet.rank h
  rw [rank_zfNat, rank_zfNat] at this
  exact Nat.cast_inj.mp this

private theorem succ_inj_ord {a b : ZFSet.{u}}
    (h : insert a a = insert b b) : a = b := by
  have h1 : a ∈ insert b b := h ▸ ZFSet.mem_insert a a
  have h2 : b ∈ insert a a := h.symm ▸ ZFSet.mem_insert b b
  rcases ZFSet.mem_insert_iff.mp h1 with rfl | h1
  · rfl
  rcases ZFSet.mem_insert_iff.mp h2 with rfl | h2
  · rfl
  exact (ZFSet.mem_asymm h1 h2).elim

/-- Uniqueness of the decomposition `α = λ + n` with `λ` zero or limit and `n ∈ ω`. -/
theorem split_unique {l₁ l₂ n₁ n₂ : ZFSet.{u}}
    (h₁ : l₁ = ∅ ∨ IsLimitOrdinal l₁) (h₂ : l₂ = ∅ ∨ IsLimitOrdinal l₂)
    (hn₁ : n₁ ∈ ZFSet.omega) (hn₂ : n₂ ∈ ZFSet.omega)
    (he : ordAdd l₁ n₁ = ordAdd l₂ n₂) : l₁ = l₂ ∧ n₁ = n₂ := by
  have ho₁ : ZFSet.IsOrdinal l₁ := h₁.elim (fun h ↦ h ▸ ZFSet.isOrdinal_empty) (fun h ↦ h.1)
  have ho₂ : ZFSet.IsOrdinal l₂ := h₂.elim (fun h ↦ h ▸ ZFSet.isOrdinal_empty) (fun h ↦ h.1)
  have hlim_eq {l : ZFSet.{u}} (hl : l = ∅ ∨ IsLimitOrdinal l) :
      l.rank = 0 ∨ ∀ b : Ordinal.{u}, ¬ b ⋖ l.rank := by
    rcases hl with rfl | hl
    · left; simp
    · right
      intro b hb
      have h' : b.toZFSet ∈ l := by
        rw [← hl.1.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
        exact ⟨b, hb.lt, rfl⟩
      have hs := hl.2.2 _ h'
      have hr : (insert b.toZFSet b.toZFSet).rank < l.rank := ZFSet.rank_lt_of_mem hs
      rw [rank_insert_self, Ordinal.rank_toZFSet, ← Order.succ_eq_add_one] at hr
      exact hb.2 (Order.lt_succ b) hr
  obtain ⟨m₁, hm₁⟩ := mem_omega_iff.mp hn₁
  obtain ⟨m₂, hm₂⟩ := mem_omega_iff.mp hn₂
  subst hm₁ hm₂
  have heq : l₁.rank + (m₁ : Ordinal.{u}) = l₂.rank + (m₂ : Ordinal.{u}) := by
    rw [ordAdd_eq_toZFSet ho₁ (isOrdinal_omega.mem (zfNat_mem_omega m₁)),
      ordAdd_eq_toZFSet ho₂ (isOrdinal_omega.mem (zfNat_mem_omega m₂))] at he
    have := congrArg ZFSet.rank he
    simpa [Ordinal.rank_toZFSet, rank_zfNat] using this
  have hno_succ {a b : Ordinal.{u}} {k : ℕ} (hk : 0 < k)
      (ha : a = 0 ∨ ∀ c : Ordinal.{u}, ¬ c ⋖ a) (he : a = b + (k : Ordinal.{u})) : False := by
    have hsucc : a = Order.succ (b + ((k - 1 : ℕ) : Ordinal.{u})) := by
      rw [he, Order.succ_eq_add_one, add_assoc]
      congr 1
      have hnat : (k : Ordinal.{u}) = ((k - 1 : ℕ) : Ordinal.{u}) + 1 := by
        exact_mod_cast (Nat.sub_add_cancel hk).symm
      exact hnat
    rcases ha with hz | hlim
    · have : (0 : Ordinal.{u}) = Order.succ (b + ((k - 1 : ℕ) : Ordinal.{u})) := hz.symm.trans hsucc
      rw [Order.succ_eq_add_one] at this
      have hlt : b + ((k - 1 : ℕ) : Ordinal.{u}) < b + ((k - 1 : ℕ) : Ordinal.{u}) + 1 :=
        Order.succ_eq_add_one (b + ((k - 1 : ℕ) : Ordinal.{u})) ▸ Order.lt_succ _
      rw [← this] at hlt
      exact (not_lt_of_ge (by exact bot_le) hlt).elim
    · exact hlim (b + ((k - 1 : ℕ) : Ordinal.{u})) (hsucc ▸ Order.covBy_succ _)
  have hm_eq : m₁ = m₂ := by
    by_contra hne
    rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
    · have hd : m₂ = (m₂ - m₁) + m₁ := (Nat.sub_add_cancel (Nat.le_of_lt hlt)).symm
      rw [hd, Nat.cast_add, ← add_assoc] at heq
      exact hno_succ (Nat.sub_pos_of_lt hlt) (hlim_eq h₁) (add_nat_right_cancel heq)
    · have hd : m₁ = (m₁ - m₂) + m₂ := (Nat.sub_add_cancel (Nat.le_of_lt hgt)).symm
      rw [hd, Nat.cast_add, ← add_assoc] at heq
      exact hno_succ (Nat.sub_pos_of_lt hgt) (hlim_eq h₂) (add_nat_right_cancel heq).symm
  subst hm_eq
  have hl_eq : l₁.rank = l₂.rank := add_nat_right_cancel heq
  exact ⟨by rw [← ho₁.toZFSet_rank_eq, ← ho₂.toZFSet_rank_eq, hl_eq], rfl⟩

/-- `evenIdx` produces an ordinal. -/
theorem isOrdinal_evenIdx {α : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) :
    ZFSet.IsOrdinal (evenIdx α) := by
  obtain ⟨hlim, hfin, -⟩ := splitOrd_spec hα
  have hlo : ZFSet.IsOrdinal (limPart α) := hlim.elim (fun h ↦ h ▸ ZFSet.isOrdinal_empty) (·.1)
  exact isOrdinal_ordAdd hlo
    (isOrdinal_ordAdd (isOrdinal_omega.mem hfin) (isOrdinal_omega.mem hfin))

/-- `oddIdx` produces an ordinal. -/
theorem isOrdinal_oddIdx {α : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) :
    ZFSet.IsOrdinal (oddIdx α) :=
  ZFSet.isOrdinal_succ (isOrdinal_evenIdx hα)

/-- `evenIdx` lands below every limit ordinal containing `α`. -/
theorem evenIdx_mem_limit {κ α : ZFSet.{u}} (hl : IsLimitOrdinal κ) (hα : α ∈ κ) :
    evenIdx α ∈ κ := by
  have hαo := hl.1.mem hα
  obtain ⟨hlim, hfin, hadd⟩ := splitOrd_spec hαo
  have hlo : ZFSet.IsOrdinal (limPart α) := hlim.elim (fun h ↦ h ▸ ZFSet.isOrdinal_empty) (·.1)
  obtain ⟨n, hn⟩ := mem_omega_iff.mp hfin
  have hlm : limPart α ∈ κ := by
    have hr := ZFSet.rank_lt_of_mem hα
    rw [← hadd, hn, ordAdd_eq_toZFSet hlo (isOrdinal_omega.mem (zfNat_mem_omega n)),
      Ordinal.rank_toZFSet, rank_zfNat] at hr
    rw [← hl.1.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
    exact ⟨(limPart α).rank, lt_of_le_of_lt le_self_add hr, hlo.toZFSet_rank_eq⟩
  rw [evenIdx, hn, ordAdd_zfNat]
  exact ordAdd_mem_of_isLimitOrdinal hl hlm (zfNat_mem_omega (n + n))

/-- `oddIdx` lands below every limit ordinal containing `α`. -/
theorem oddIdx_mem_limit {κ α : ZFSet.{u}} (hl : IsLimitOrdinal κ) (hα : α ∈ κ) :
    oddIdx α ∈ κ :=
  hl.2.2 _ (evenIdx_mem_limit hl hα)

/-- `evenIdx` is injective on ordinals. -/
theorem evenIdx_inj {α β : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) (hβ : ZFSet.IsOrdinal β)
    (he : evenIdx α = evenIdx β) : α = β := by
  obtain ⟨hl₁, hf₁, ha₁⟩ := splitOrd_spec hα
  obtain ⟨hl₂, hf₂, ha₂⟩ := splitOrd_spec hβ
  obtain ⟨n₁, hn₁⟩ := mem_omega_iff.mp hf₁
  obtain ⟨n₂, hn₂⟩ := mem_omega_iff.mp hf₂
  unfold evenIdx at he
  rw [hn₁, hn₂, ordAdd_zfNat, ordAdd_zfNat] at he
  obtain ⟨hle, hne⟩ := split_unique hl₁ hl₂ (zfNat_mem_omega _) (zfNat_mem_omega _) he
  have hme : n₁ + n₁ = n₂ + n₂ := zfNat_inj hne
  have hm : n₁ = n₂ := by omega
  rw [← ha₁, ← ha₂, hle, hn₁, hn₂, hm]

/-- `oddIdx` is injective on ordinals. -/
theorem oddIdx_inj {α β : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) (hβ : ZFSet.IsOrdinal β)
    (he : oddIdx α = oddIdx β) : α = β :=
  evenIdx_inj hα hβ (succ_inj_ord he)

/-- Even and odd slots never collide. -/
theorem evenIdx_ne_oddIdx {α β : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) (hβ : ZFSet.IsOrdinal β) :
    evenIdx α ≠ oddIdx β := by
  intro he
  obtain ⟨hl₁, hf₁, -⟩ := splitOrd_spec hα
  obtain ⟨hl₂, hf₂, -⟩ := splitOrd_spec hβ
  obtain ⟨n₁, hn₁⟩ := mem_omega_iff.mp hf₁
  obtain ⟨n₂, hn₂⟩ := mem_omega_iff.mp hf₂
  have hlo₂ : ZFSet.IsOrdinal (limPart β) := hl₂.elim (fun h ↦ h ▸ ZFSet.isOrdinal_empty) (·.1)
  have hodd : oddIdx β = ordAdd (limPart β) (zfNat (n₂ + n₂ + 1)) := by
    rw [oddIdx, evenIdx, hn₂, ordAdd_zfNat,
      ← ordAdd_succ hlo₂ (isOrdinal_omega.mem (zfNat_mem_omega _))]
    rfl
  rw [evenIdx, hn₁, ordAdd_zfNat, hodd] at he
  obtain ⟨-, hne⟩ := split_unique hl₁ hl₂ (zfNat_mem_omega _) (zfNat_mem_omega _) he
  have := zfNat_inj hne
  omega

/-- Every ordinal is either an even slot or an odd slot. -/
theorem evenIdx_or_oddIdx {ξ : ZFSet.{u}} (hξ : ZFSet.IsOrdinal ξ) :
    (∃ α, ZFSet.IsOrdinal α ∧ evenIdx α = ξ) ∨
      (∃ α, ZFSet.IsOrdinal α ∧ oddIdx α = ξ) := by
  obtain ⟨hl, hf, ha⟩ := splitOrd_spec hξ
  obtain ⟨n, hn⟩ := mem_omega_iff.mp hf
  have hlo : ZFSet.IsOrdinal (limPart ξ) := hl.elim (fun h ↦ h ▸ ZFSet.isOrdinal_empty) (·.1)
  have hsplit_eq {m : ℕ} :
      splitOrd (ordAdd (limPart ξ) (zfNat m)) = ZFSet.pair (limPart ξ) (zfNat m) := by
    induction m with
    | zero =>
      change splitOrd (ordAdd (limPart ξ) ∅) = ZFSet.pair (limPart ξ) ∅
      rw [ordAdd_empty hlo]
      rcases hl with he | hlim
      · rw [he, splitOrd_empty]
      · exact splitOrd_limit hlim
    | succ m ih =>
      have hm : zfNat m ∈ ZFSet.omega := zfNat_mem_omega m
      change splitOrd (ordAdd (limPart ξ) (insert (zfNat m) (zfNat m))) = _
      rw [ordAdd_succ hlo (isOrdinal_omega.mem hm), splitOrd_succ]
      change ZFSet.pair (fst (splitOrd (ordAdd (limPart ξ) (zfNat m))))
        (insert (snd (splitOrd (ordAdd (limPart ξ) (zfNat m))))
          (snd (splitOrd (ordAdd (limPart ξ) (zfNat m))))) = _
      rw [ih, fst_pair, snd_pair]
      rfl
  have hlim_eq {m : ℕ} : limPart (ordAdd (limPart ξ) (zfNat m)) = limPart ξ := by
    rw [limPart, hsplit_eq, fst_pair]
  have hfin_eq {m : ℕ} : finPart (ordAdd (limPart ξ) (zfNat m)) = zfNat m := by
    rw [finPart, hsplit_eq, snd_pair]
  by_cases hev : n % 2 = 0
  · refine .inl ⟨ordAdd (limPart ξ) (zfNat (n / 2)),
      isOrdinal_ordAdd hlo (isOrdinal_omega.mem (zfNat_mem_omega _)), ?_⟩
    rw [evenIdx, hlim_eq, hfin_eq, ordAdd_zfNat, show n / 2 + n / 2 = n by omega, ← hn, ha]
  · refine .inr ⟨ordAdd (limPart ξ) (zfNat (n / 2)),
      isOrdinal_ordAdd hlo (isOrdinal_omega.mem (zfNat_mem_omega _)), ?_⟩
    rw [oddIdx, evenIdx, hlim_eq, hfin_eq, ordAdd_zfNat,
      ← ordAdd_succ hlo (isOrdinal_omega.mem (zfNat_mem_omega _))]
    have hodd_succ : insert (zfNat.{u} (n / 2 + n / 2)) (zfNat.{u} (n / 2 + n / 2)) = zfNat n := by
      have hk : n / 2 + n / 2 + 1 = n := by omega
      calc insert (zfNat.{u} (n / 2 + n / 2)) (zfNat.{u} (n / 2 + n / 2))
          = zfNat.{u} (n / 2 + n / 2 + 1) := rfl
        _ = zfNat.{u} n := congrArg zfNat hk
    rw [hodd_succ, ← hn, ha]

/-- Membership of an even slot in a limit ordinal reflects membership of the index. -/
theorem evenIdx_mem_limit_iff {κ α : ZFSet.{u}} (hl : IsLimitOrdinal κ)
    (hα : ZFSet.IsOrdinal α) : evenIdx α ∈ κ ↔ α ∈ κ := by
  refine ⟨fun h ↦ ?_, evenIdx_mem_limit hl⟩
  obtain ⟨hlim, hf, ha⟩ := splitOrd_spec hα
  obtain ⟨n, hn⟩ := mem_omega_iff.mp hf
  have hlo : ZFSet.IsOrdinal (limPart α) := hlim.elim (fun h ↦ h ▸ ZFSet.isOrdinal_empty) (·.1)
  rw [evenIdx, hn, ordAdd_zfNat] at h
  have hle : α.rank ≤ (ordAdd (limPart α) (zfNat (n + n))).rank := by
    have h1 := congrArg ZFSet.rank (by rw [← hn, ha] : ordAdd (limPart α) (zfNat n) = α)
    rw [ordAdd_eq_toZFSet hlo (isOrdinal_omega.mem (zfNat_mem_omega n)),
      Ordinal.rank_toZFSet] at h1
    rw [ordAdd_eq_toZFSet hlo (isOrdinal_omega.mem (zfNat_mem_omega (n + n))),
      Ordinal.rank_toZFSet, ← h1, rank_zfNat, rank_zfNat]
    have hle_nat : (n : Ordinal.{u}) ≤ ((n + n : ℕ) : Ordinal.{u}) := by
      exact_mod_cast (Nat.le_add_right n n)
    exact (add_le_add_iff_left (limPart α).rank).mpr hle_nat
  have hlt : (ordAdd (limPart α) (zfNat (n + n))).rank < κ.rank := ZFSet.rank_lt_of_mem h
  rw [← hl.1.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
  exact ⟨α.rank, lt_of_le_of_lt hle hlt, hα.toZFSet_rank_eq⟩

/-- Membership of an odd slot in a limit ordinal reflects membership of the index. -/
theorem oddIdx_mem_limit_iff {κ α : ZFSet.{u}} (hl : IsLimitOrdinal κ)
    (hα : ZFSet.IsOrdinal α) : oddIdx α ∈ κ ↔ α ∈ κ := by
  refine ⟨fun h ↦ (evenIdx_mem_limit_iff hl hα).mp
      (hl.1.isTransitive _ h (ZFSet.mem_insert _ _)), oddIdx_mem_limit hl⟩

/-- `splitStep` preserves membership in any transitive model. -/
theorem splitStep_mem {x r : ZFSet.{u}} (hx : x ∈ V) (hr : r ∈ V) : splitStep x r ∈ V := by
  unfold splitStep
  split_ifs with h₁ h₂
  · exact pair_mem (empty_mem V) (empty_mem V)
  · have hp := apply_mem hr (TransitiveModel.trans hx (Classical.choose_spec h₂).1)
    exact pair_mem (fst_mem hp) (insert_mem (snd_mem hp) (snd_mem hp))
  · exact pair_mem hx (empty_mem V)

/-- `splitStep` is definable. -/
theorem definable_splitStep : Definable3 V (fun x r z ↦ z = splitStep x r) := by
  have h : Definable3 V (fun x r z ↦
      (x = ∅ ∧ z = ZFSet.pair ∅ ∅) ∨
      (x ≠ ∅ ∧ ∃ y ∈ x, x = insert y y ∧
        ∃ p ∈ V, p = apply r y ∧
        ∃ a ∈ V, a = fst p ∧ ∃ b ∈ V, b = snd p ∧
        ∃ c ∈ V, c = insert b b ∧ z = ZFSet.pair a c) ∨
      (x ≠ ∅ ∧ (¬ ∃ y ∈ x, x = insert y y) ∧ z = ZFSet.pair x ∅)) := by
    have hsucc : Definable2 V (fun x y ↦ x = insert y y) := by zfdef
    have happ : Definable3 V (fun r y p ↦ p = apply r y) :=
      (CaptureIteration.apply_def (V := V)).reindex (fun | 0 => 2 | 1 => 0 | _ => 1)
    zfdef [hsucc, happ, definable_fst (V := V), definable_snd (V := V)]
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 2 = splitStep (ρ 0) (ρ 1)
  unfold splitStep
  by_cases h₁ : ρ 0 = ∅
  · simp [h₁]
  by_cases h₂ : ∃ y ∈ ρ 0, ρ 0 = insert y y
  · rw [ite_eq_right h₁, dite_eq_left h₂]
    constructor
    · rintro (⟨he, -⟩ | ⟨-, y, hy, he, p, -, hp, a, -, ha, b, -, hb, c, -, hc, hz⟩ |
        ⟨-, hno, -⟩)
      · exact (h₁ he).elim
      · have hyeq : Classical.choose h₂ = y := by
          have hc' := Classical.choose_spec h₂
          have hm₁ : Classical.choose h₂ ∈ insert y y := he ▸ hc'.1
          have hm₂ : y ∈ insert (Classical.choose h₂) (Classical.choose h₂) := hc'.2 ▸ hy
          rcases ZFSet.mem_insert_iff.mp hm₁ with h' | h'
          · exact h'
          · rcases ZFSet.mem_insert_iff.mp hm₂ with h'' | h''
            · exact h''.symm
            · exact (ZFSet.mem_asymm h' h'').elim
        subst hp ha hb hc
        simpa [hyeq] using hz
      · exact (hno h₂).elim
    · intro hz
      refine .inr (.inl ⟨h₁, Classical.choose h₂, (Classical.choose_spec h₂).1,
        (Classical.choose_spec h₂).2, ?_⟩)
      have hp := apply_mem (hρ 1) (TransitiveModel.trans (hρ 0) (Classical.choose_spec h₂).1)
      exact ⟨_, hp, rfl, _, fst_mem hp, rfl, _, snd_mem hp, rfl,
        _, insert_mem (snd_mem hp) (snd_mem hp), rfl, hz⟩
  · rw [ite_eq_right h₁, dite_eq_right h₂]
    constructor
    · rintro (⟨he, -⟩ | ⟨-, y, hy, he, -⟩ | ⟨-, -, hz⟩)
      · exact (h₁ he).elim
      · exact (h₂ ⟨y, hy, he⟩).elim
      · exact hz
    · intro hz
      exact .inr (.inr ⟨h₁, h₂, hz⟩)

/-- `splitOrd` is internal. -/
theorem splitOrd_mem {α : ZFSet.{u}} (hα : α ∈ V) : splitOrd α ∈ V :=
  wfRec_mem (fun _ hx _ hr ↦ splitStep_mem hx hr) definable_splitStep hα

/-- `evenIdx` is internal. -/
theorem evenIdx_mem {α : ZFSet.{u}} (hα : α ∈ V) : evenIdx α ∈ V :=
  ordAdd_mem (fst_mem (splitOrd_mem hα))
    (ordAdd_mem (snd_mem (splitOrd_mem hα)) (snd_mem (splitOrd_mem hα)))

/-- `oddIdx` is internal. -/
theorem oddIdx_mem {α : ZFSet.{u}} (hα : α ∈ V) : oddIdx α ∈ V :=
  insert_mem (evenIdx_mem hα) (evenIdx_mem hα)

/-- `evenIdx` is definable. -/
theorem definable_evenIdx : Definable2 V (fun α z ↦ z = evenIdx α) := by
  have hg : Definable2 V (fun α p ↦ p = splitOrd α) :=
    wfRec_definable (M := V) (fun _ hx _ hr ↦ splitStep_mem hx hr) definable_splitStep
  have h : Definable2 V (fun α z ↦ ∃ p ∈ V, p = splitOrd α ∧
      ∃ a ∈ V, a = fst p ∧ ∃ b ∈ V, b = snd p ∧
      ∃ s ∈ V, s = ordAdd b b ∧ z = ordAdd a s) := by
    zfdef [hg, definable_fst (V := V), definable_snd (V := V), definable3_ordAdd]
  refine h.of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨_, -, rfl, _, -, rfl, _, -, rfl, _, -, rfl, hz⟩; exact hz
  · intro hz
    have hp := splitOrd_mem (hρ 0)
    exact ⟨_, hp, rfl, _, fst_mem hp, rfl, _, snd_mem hp, rfl, _,
      ordAdd_mem (snd_mem hp) (snd_mem hp), rfl, hz⟩

/-- `oddIdx` is definable. -/
theorem definable_oddIdx : Definable2 V (fun α z ↦ z = oddIdx α) := by
  have h : Definable2 V (fun α z ↦ ∃ e ∈ V, e = evenIdx α ∧ z = insert e e) := by
    zfdef [definable_evenIdx (V := V)]
  refine h.of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨_, -, rfl, hz⟩; exact hz
  · intro hz; exact ⟨_, evenIdx_mem (hρ 0), rfl, hz⟩

/-- The image of a set `A` under `evenIdx`. -/
def evenSet (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun x : A ↦ evenIdx x.val)

/-- The image of a set `A` under `oddIdx`. -/
def oddSet (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun x : A ↦ oddIdx x.val)

/-- Membership in `evenSet`. -/
theorem mem_evenSet : x ∈ evenSet A ↔ ∃ α ∈ A, evenIdx α = x := by
  unfold evenSet
  rw [ZFSet.mem_range]
  exact ⟨fun ⟨⟨α, hα⟩, he⟩ ↦ ⟨α, hα, he⟩, fun ⟨α, hα, he⟩ ↦ ⟨⟨α, hα⟩, he⟩⟩

/-- Membership in `oddSet`. -/
theorem mem_oddSet : x ∈ oddSet A ↔ ∃ α ∈ A, oddIdx α = x := by
  unfold oddSet
  rw [ZFSet.mem_range]
  exact ⟨fun ⟨⟨α, hα⟩, he⟩ ↦ ⟨α, hα, he⟩, fun ⟨α, hα, he⟩ ↦ ⟨⟨α, hα⟩, he⟩⟩

/-- `evenSet` is internal. -/
theorem evenSet_mem (hA : A ∈ V) : evenSet A ∈ V := by
  obtain ⟨B, hB, hv⟩ := replacement_of_definable (definable_evenIdx (V := V)) hA
    (fun α hα ↦ ⟨evenIdx α, ⟨evenIdx_mem (TransitiveModel.trans hA hα), rfl⟩,
      fun _ h ↦ h.2⟩)
  have he : evenSet A = B := by
    ext x
    rw [mem_evenSet, hv]
    exact ⟨fun ⟨α, hα, he⟩ ↦ ⟨evenIdx_mem (TransitiveModel.trans hA hα) |> (he ▸ ·),
      α, hα, he.symm⟩, fun ⟨_, α, hα, he⟩ ↦ ⟨α, hα, he.symm⟩⟩
  rwa [he]

/-- `oddSet` is internal. -/
theorem oddSet_mem (hA : A ∈ V) : oddSet A ∈ V := by
  obtain ⟨B, hB, hv⟩ := replacement_of_definable (definable_oddIdx (V := V)) hA
    (fun α hα ↦ ⟨oddIdx α, ⟨oddIdx_mem (TransitiveModel.trans hA hα), rfl⟩,
      fun _ h ↦ h.2⟩)
  have he : oddSet A = B := by
    ext x
    rw [mem_oddSet, hv]
    exact ⟨fun ⟨α, hα, he⟩ ↦ ⟨oddIdx_mem (TransitiveModel.trans hA hα) |> (he ▸ ·),
      α, hα, he.symm⟩, fun ⟨_, α, hα, he⟩ ↦ ⟨α, hα, he.symm⟩⟩
  rwa [he]

/-- For any ordinal `A`, `evenSet A` and `oddSet A` are disjoint. -/
theorem evenSet_disjoint_oddSet {A : ZFSet.{u}} (hA : ZFSet.IsOrdinal A) :
    ∀ x ∈ evenSet A, x ∉ oddSet A := by
  intro x hx hy
  obtain ⟨α, hα, rfl⟩ := mem_evenSet.mp hx
  obtain ⟨β, hβ, he⟩ := mem_oddSet.mp hy
  exact evenIdx_ne_oddIdx (hA.mem hα) (hA.mem hβ) he.symm

/-- For any limit ordinal `κ`, `evenSet κ ∪ oddSet κ = κ`. -/
theorem evenSet_union_oddSet {κ : ZFSet.{u}} (hl : IsLimitOrdinal κ) :
    evenSet κ ∪ oddSet κ = κ := by
  ext x
  rw [ZFSet.mem_union, mem_evenSet, mem_oddSet]
  constructor
  · rintro (⟨α, hα, rfl⟩ | ⟨α, hα, rfl⟩)
    · exact evenIdx_mem_limit hl hα
    · exact oddIdx_mem_limit hl hα
  · intro hx
    rcases evenIdx_or_oddIdx (hl.1.mem hx) with ⟨α, hα, rfl⟩ | ⟨α, hα, rfl⟩
    · exact .inl ⟨α, (evenIdx_mem_limit_iff hl hα).mp hx, rfl⟩
    · exact .inr ⟨α, (oddIdx_mem_limit_iff hl hα).mp hx, rfl⟩

/-- `evenSet` is monotone. -/
theorem evenSet_mono (h : A ⊆ B) : evenSet A ⊆ evenSet B := fun _ hx ↦ by
  obtain ⟨α, hα, rfl⟩ := mem_evenSet.mp hx
  exact mem_evenSet.mpr ⟨α, h hα, rfl⟩

/-- `oddSet` is monotone. -/
theorem oddSet_mono (h : A ⊆ B) : oddSet A ⊆ oddSet B := fun _ hx ↦ by
  obtain ⟨α, hα, rfl⟩ := mem_oddSet.mp hx
  exact mem_oddSet.mpr ⟨α, h hα, rfl⟩

/-- `evenSet` commutes with `sdiff` on ordinals. -/
theorem evenSet_sdiff {A B : ZFSet.{u}} (hA : ZFSet.IsOrdinal A) (hB : ZFSet.IsOrdinal B) :
    evenSet (A \ B) = evenSet A \ evenSet B := by
  ext x
  rw [mem_evenSet, ZFSet.mem_sdiff, mem_evenSet, mem_evenSet]
  constructor
  · rintro ⟨α, hα, rfl⟩
    obtain ⟨ha, hb⟩ := ZFSet.mem_sdiff.mp hα
    exact ⟨⟨α, ha, rfl⟩, fun ⟨β, hβ, he⟩ ↦ hb (evenIdx_inj (hB.mem hβ) (hA.mem ha) he ▸ hβ)⟩
  · rintro ⟨⟨α, ha, rfl⟩, hn⟩
    exact ⟨α, ZFSet.mem_sdiff.mpr ⟨ha, fun hb ↦ hn ⟨α, hb, rfl⟩⟩, rfl⟩

/-- `oddSet` commutes with `sdiff` on ordinals. -/
theorem oddSet_sdiff {A B : ZFSet.{u}} (hA : ZFSet.IsOrdinal A) (hB : ZFSet.IsOrdinal B) :
    oddSet (A \ B) = oddSet A \ oddSet B := by
  ext x
  rw [mem_oddSet, ZFSet.mem_sdiff, mem_oddSet, mem_oddSet]
  constructor
  · rintro ⟨α, hα, rfl⟩
    obtain ⟨ha, hb⟩ := ZFSet.mem_sdiff.mp hα
    exact ⟨⟨α, ha, rfl⟩, fun ⟨β, hβ, he⟩ ↦ hb (oddIdx_inj (hB.mem hβ) (hA.mem ha) he ▸ hβ)⟩
  · rintro ⟨⟨α, ha, rfl⟩, hn⟩
    exact ⟨α, ZFSet.mem_sdiff.mpr ⟨ha, fun hb ↦ hn ⟨α, hb, rfl⟩⟩, rfl⟩

/-- On any ordinal `κ`, `evenSet κ` receives an injection from `κ`. -/
theorem hasInjectionIn_evenSet (hκ : κ ∈ V) (ho : ZFSet.IsOrdinal κ) :
    HasInjectionIn V κ (evenSet κ) := by
  let f := ZFSet.pairSep (fun α z ↦ z = evenIdx α) κ (evenSet κ)
  have hf : f ∈ V := pairSep_mem definable_evenIdx hκ (evenSet_mem hκ)
  refine ⟨f, hf, ⟨Filling.pairSep_subset, fun α hα ↦ ?_⟩, ?_⟩
  · refine ⟨evenIdx α, Filling.pair_mem_pairSep.mpr ⟨hα, mem_evenSet.mpr ⟨α, hα, rfl⟩, rfl⟩, ?_⟩
    intro z hz
    exact (Filling.pair_mem_pairSep.mp hz).2.2
  · intro a ha b hb z _ h₁ h₂
    have e₁ := (Filling.pair_mem_pairSep.mp h₁).2.2
    have e₂ := (Filling.pair_mem_pairSep.mp h₂).2.2
    exact evenIdx_inj (ho.mem ha) (ho.mem hb) (e₁.symm.trans e₂)

/-- On any ordinal `κ`, `oddSet κ` receives an injection from `κ`. -/
theorem hasInjectionIn_oddSet (hκ : κ ∈ V) (ho : ZFSet.IsOrdinal κ) :
    HasInjectionIn V κ (oddSet κ) := by
  let f := ZFSet.pairSep (fun α z ↦ z = oddIdx α) κ (oddSet κ)
  have hf : f ∈ V := pairSep_mem definable_oddIdx hκ (oddSet_mem hκ)
  refine ⟨f, hf, ⟨Filling.pairSep_subset, fun α hα ↦ ?_⟩, ?_⟩
  · refine ⟨oddIdx α, Filling.pair_mem_pairSep.mpr ⟨hα, mem_oddSet.mpr ⟨α, hα, rfl⟩, rfl⟩, ?_⟩
    intro z hz
    exact (Filling.pair_mem_pairSep.mp hz).2.2
  · intro a ha b hb z _ h₁ h₂
    have e₁ := (Filling.pair_mem_pairSep.mp h₁).2.2
    have e₂ := (Filling.pair_mem_pairSep.mp h₂).2.2
    exact oddIdx_inj (ho.mem ha) (ho.mem hb) (e₁.symm.trans e₂)

end TopologyByExample.Forcing.CaptureHorizontal
