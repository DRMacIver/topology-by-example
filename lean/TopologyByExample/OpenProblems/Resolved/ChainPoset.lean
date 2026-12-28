/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cohen.Poset
public import TopologyByExample.Forcing.Logic.Realize
public import TopologyByExample.Forcing.Model.Naturals
public import TopologyByExample.Forcing.Square.Bound
public import TopologyByExample.Forcing.Cardinals.Finite

/-!
# A poset that adds long increasing sequences modulo finite sets

Let `κ` be an ordinal of a transitive model. A condition is a finite partial function `p` from
`(κ ∪ {κ}) × ω` to `{0, 1}`. There are a finite set `F ⊆ κ` and a number `k` such that the domain
of `p` contains exactly the pairs `(α, m)` with `α ∈ F` and `m < k`, apart from the row with number
`κ`, in which the value `0` at all `m < k` and the value `1` at `k` record the number `k`. A
stronger condition `p` extends `q` in the rows from `κ`, and if `β < α` are rows of `q`, then
`p (β, m) ≤ p (α, m)` for the new places `m`.

Two conditions that are compatible as functions have the same number `k`, and then their union is a
common extension. Thus an antichain of the poset is an antichain of Cohen forcing, and the poset
has the countable chain condition. A generic filter gives a sequence of `κ` subsets of `ω` that
increases strictly modulo finite sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LongChain

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ p q r α : ZFSet.{u}} {k l m : ℕ}

/-- The function `p` has the value `b` at `(α, m)`. -/
def V (p α : ZFSet.{u}) (m b : ℕ) : Prop :=
  ZFSet.pair (ZFSet.pair α (zfNat.{u} m)) (zfNat.{u} b) ∈ p

/-- The function `p` has one of the values `0` and `1` at `(α, m)`. -/
def D (p α : ZFSet.{u}) (m : ℕ) : Prop := V p α m 0 ∨ V p α m 1

/-- The function `p` is a condition with height `k`. -/
structure IsCond (κ p : ZFSet.{u}) (k : ℕ) : Prop where
  /-- The row with number `κ` below `k`. -/
  tag : ∀ m < k, V p κ m 0
  /-- The row with number `κ` at `k`. -/
  last : V p κ k 1
  /-- The other rows are contained in `k`. -/
  lt : ∀ α ∈ κ, ∀ m, D p α m → m < k
  /-- The other rows are empty or equal to `k`. -/
  row : ∀ α ∈ κ, ∀ m, D p α m → ∀ j < k, D p α j

/-- The condition `p` is stronger than `q`. -/
structure CLe (κ p q : ZFSet.{u}) : Prop where
  /-- The function `p` extends `q` in the rows from `κ`. -/
  sub : ∀ α ∈ κ, ∀ m, (V q α m 0 → V p α m 0) ∧ (V q α m 1 → V p α m 1)
  /-- At the new places the rows of `q` increase. -/
  mono : ∀ α ∈ κ, ∀ β ∈ α, ∀ m, D q β 0 → D q α 0 → V p β m 1 → ¬D q β m → V p α m 1

theorem forall_mem_omega {P : ZFSet.{u} → Prop} :
    (∀ x ∈ ZFSet.omega.{u}, P x) ↔ ∀ m : ℕ, P (zfNat m) :=
  ⟨fun h m ↦ h _ (zfNat_mem_omega m), fun h x hx ↦ by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hx
    exact h m⟩

theorem exists_mem_omega {P : ZFSet.{u} → Prop} :
    (∃ x ∈ ZFSet.omega.{u}, P x) ↔ ∃ m : ℕ, P (zfNat m) :=
  ⟨fun ⟨x, hx, h⟩ ↦ by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hx
    exact ⟨m, h⟩, fun ⟨m, h⟩ ↦ ⟨_, zfNat_mem_omega m, h⟩⟩

theorem forall_mem_zfNat {P : ZFSet.{u} → Prop} :
    (∀ x ∈ zfNat.{u} k, P x) ↔ ∀ m < k, P (zfNat m) :=
  ⟨fun h m hm ↦ h _ (zfNat_mem_iff.mpr hm), fun h x hx ↦ by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hx)
    exact h m (zfNat_mem_iff.mp hx)⟩

theorem CLe.refl : CLe κ p p :=
  ⟨fun _ _ _ ↦ ⟨id, id⟩, fun _ _ _ _ _ _ _ h h' ↦ (h' (.inr h)).elim⟩

theorem val_unique (hp : IsFunction p) (h : V p α m 0) : ¬V p α m 1 := fun h' ↦
  absurd (zfNat_injective (hp.2 _ _ _ h h')) (by decide)

theorem CLe.d (h : CLe κ p q) (hα : α ∈ κ) (h' : D q α m) : D p α m :=
  h'.imp (h.sub α hα m).1 (h.sub α hα m).2

theorem CLe.trans (hκ : κ.IsOrdinal) (hr : IsFunction r) (h : CLe κ r q) (h' : CLe κ q p) :
    CLe κ r p := by
  refine ⟨fun α hα m ↦ ⟨(h.sub α hα m).1 ∘ (h'.sub α hα m).1,
    (h.sub α hα m).2 ∘ (h'.sub α hα m).2⟩, fun α hα β hβ m h₁ h₂ h₃ h₄ ↦ ?_⟩
  have hβκ : β ∈ κ := hκ.isTransitive.mem_trans hβ hα
  by_cases hd : D q β m
  · refine (h.sub α hα m).2 (h'.mono α hα β hβ m h₁ h₂ (hd.resolve_left fun h₅ ↦ ?_) h₄)
    exact val_unique hr ((h.sub β hβκ m).1 h₅) h₃
  · exact h.mono α hα β hβ m (h'.d hβκ h₁) (h'.d hα h₂) h₃ hd

theorem IsCond.unique (hp : IsFunction p) (h : IsCond κ p k) (h' : IsCond κ p l) : k = l := by
  rcases lt_trichotomy k l with hl | hl | hl
  · exact (val_unique hp (h'.tag _ hl) h.last).elim
  · exact hl
  · exact (val_unique hp (h.tag _ hl) h'.last).elim

/-- Conditions that are compatible as functions have the same height. -/
theorem IsCond.eq_of_union (hf : IsFunction (p ∪ q)) (hp : IsCond κ p k) (hq : IsCond κ q l) :
    k = l := by
  rcases lt_trichotomy k l with hl | hl | hl
  · exact (val_unique hf (ZFSet.mem_union.mpr (.inr (hq.tag _ hl)))
      (ZFSet.mem_union.mpr (.inl hp.last))).elim
  · exact hl
  · exact (val_unique hf (ZFSet.mem_union.mpr (.inl (hp.tag _ hl)))
      (ZFSet.mem_union.mpr (.inr hq.last))).elim

theorem v_union {b : ℕ} : V (p ∪ q) α m b ↔ V p α m b ∨ V q α m b := ZFSet.mem_union

theorem d_union : D (p ∪ q) α m ↔ D p α m ∨ D q α m := by
  simp only [D, v_union]
  tauto

theorem IsCond.union (hp : IsCond κ p k) (hq : IsCond κ q k) : IsCond κ (p ∪ q) k := by
  refine ⟨fun m hm ↦ v_union.mpr (.inl (hp.tag m hm)), v_union.mpr (.inl hp.last),
    fun α hα m h ↦ (d_union.mp h).elim (hp.lt α hα m) (hq.lt α hα m), fun α hα m h j hj ↦ ?_⟩
  exact d_union.mpr ((d_union.mp h).imp (fun h ↦ hp.row α hα m h j hj)
    fun h ↦ hq.row α hα m h j hj)

theorem CLe.union_left (hκ : κ.IsOrdinal) (hp : IsCond κ p k) (hq : IsCond κ q k) :
    CLe κ (p ∪ q) p := by
  refine ⟨fun α _ m ↦ ⟨fun h ↦ v_union.mpr (.inl h), fun h ↦ v_union.mpr (.inl h)⟩,
    fun α hα β hβ m h₁ _ h₃ h₄ ↦ ?_⟩
  have hβκ : β ∈ κ := hκ.isTransitive.mem_trans hβ hα
  have hm : m < k := (hp.union hq).lt β hβκ m (.inr h₃)
  exact (h₄ (hp.row β hβκ 0 h₁ m hm)).elim

theorem CLe.union_right (hκ : κ.IsOrdinal) (hp : IsCond κ p k) (hq : IsCond κ q k) :
    CLe κ (p ∪ q) q := by
  have h : p ∪ q = q ∪ p := by
    ext
    simp only [ZFSet.mem_union, or_comm]
  rw [h]
  exact .union_left hκ hq hp

/-! ### The poset -/

/-- The Cohen poset that contains the conditions. -/
noncomputable abbrev Cells (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) (hκ : κ ∈ M) :
    ForcingPoset M :=
  cohenPoset M (insert κ κ) (insert_mem hκ hκ)

/-- The set of conditions. -/
noncomputable def conds (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) (hκ : κ ∈ M) :
    ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ k, IsCond κ p k) (Cells M κ hκ).P

/-- The order as a set of pairs. -/
noncomputable def order (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) (hκ : κ ∈ M) :
    ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ p ∈ conds M κ hκ, ∃ q ∈ conds M κ hκ, z = ZFSet.pair p q ∧ CLe κ p q)
    (ZFSet.prod (conds M κ hκ) (conds M κ hκ))

private theorem delta0_d (a m p z o : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ZFSet.pair (ρ a) (ρ m)) (ρ z) ∈ ρ p ∨
      ZFSet.pair (ZFSet.pair (ρ a) (ρ m)) (ρ o) ∈ ρ p) :=
  (rnd_pureDelta0_pairPairMem a m z p).or (rnd_pureDelta0_pairPairMem a m o p)

private theorem numbers_mem : zfNat.{u} 0 ∈ M ∧ zfNat.{u} 1 ∈ M :=
  ⟨trans omega_mem (zfNat_mem_omega 0), trans omega_mem (zfNat_mem_omega 1)⟩

theorem conds_mem (hκ : κ ∈ M) : conds M κ hκ ∈ M := by
  have h₀ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∃ k ∈ ρ 2, (∀ m ∈ k, ZFSet.pair (ZFSet.pair (ρ 1) m) (ρ 3) ∈ ρ 0) ∧
        ZFSet.pair (ZFSet.pair (ρ 1) k) (ρ 4) ∈ ρ 0 ∧ ∀ α ∈ ρ 1, ∀ m ∈ ρ 2,
          (ZFSet.pair (ZFSet.pair α m) (ρ 3) ∈ ρ 0 ∨ ZFSet.pair (ZFSet.pair α m) (ρ 4) ∈ ρ 0) →
            m ∈ k ∧ ∀ j ∈ k, ZFSet.pair (ZFSet.pair α j) (ρ 3) ∈ ρ 0 ∨
              ZFSet.pair (ZFSet.pair α j) (ρ 4) ∈ ρ 0) :=
    .bex 2 ((PureDelta0.ball 0 (rnd_pureDelta0_pairPairMem 3 0 5 2)).and
      ((rnd_pureDelta0_pairPairMem 2 0 5 1).and (.ball 2 (.ball 4 ((delta0_d 1 0 3 6 7).imp
        ((PureDelta0.mem 0 2).and (.ball 2 (delta0_d 2 0 4 7 8))))))))
  have h₁ := h₀.toDefinable1 (M := M) [κ, ZFSet.omega, zfNat 0, zfNat 1] (by
    simp [hκ, omega_mem, numbers_mem])
  refine sep_mem_of_definable (h₁.of_iff fun ρ _ ↦ ?_) (Cells M κ hκ).P_mem
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
    exists_mem_omega, forall_mem_omega, forall_mem_zfNat, zfNat_mem_iff]
  refine exists_congr fun k ↦ ⟨fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, h₂, fun α hα m h ↦ (h₃ α hα m h).1,
    fun α hα m h ↦ (h₃ α hα m h).2⟩, fun ⟨h₁, h₂, h₃, h₄⟩ ↦ ⟨h₁, h₂, fun α hα m h ↦
      ⟨h₃ α hα m h, h₄ α hα m h⟩⟩⟩

theorem order_mem (hκ : κ ∈ M) : order M κ hκ ∈ M := by
  have h₀ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∃ p ∈ ρ 1, ∃ q ∈ ρ 1, ρ 0 = ZFSet.pair p q ∧
        (∀ α ∈ ρ 2, ∀ m ∈ ρ 3, (ZFSet.pair (ZFSet.pair α m) (ρ 4) ∈ q →
          ZFSet.pair (ZFSet.pair α m) (ρ 4) ∈ p) ∧ (ZFSet.pair (ZFSet.pair α m) (ρ 5) ∈ q →
          ZFSet.pair (ZFSet.pair α m) (ρ 5) ∈ p)) ∧
        ∀ α ∈ ρ 2, ∀ β ∈ α, ∀ m ∈ ρ 3,
          (ZFSet.pair (ZFSet.pair β (ρ 4)) (ρ 4) ∈ q ∨
            ZFSet.pair (ZFSet.pair β (ρ 4)) (ρ 5) ∈ q) →
          (ZFSet.pair (ZFSet.pair α (ρ 4)) (ρ 4) ∈ q ∨
            ZFSet.pair (ZFSet.pair α (ρ 4)) (ρ 5) ∈ q) →
          ZFSet.pair (ZFSet.pair β m) (ρ 5) ∈ p →
          ¬(ZFSet.pair (ZFSet.pair β m) (ρ 4) ∈ q ∨ ZFSet.pair (ZFSet.pair β m) (ρ 5) ∈ q) →
          ZFSet.pair (ZFSet.pair α m) (ρ 5) ∈ p) :=
    .bex 1 (.bex 2 ((PureDelta0.isPair 1 0 2).and ((PureDelta0.ball 4 (.ball 6
      (((rnd_pureDelta0_pairPairMem 1 0 8 2).imp (rnd_pureDelta0_pairPairMem 1 0 8 3)).and
        ((rnd_pureDelta0_pairPairMem 1 0 9 2).imp (rnd_pureDelta0_pairPairMem 1 0 9 3))))).and
      (.ball 4 (.ball 0 (.ball 7 ((delta0_d 1 9 3 9 10).imp ((delta0_d 2 9 3 9 10).imp
        ((rnd_pureDelta0_pairPairMem 1 0 10 4).imp ((delta0_d 1 0 3 9 10).not.imp
          (rnd_pureDelta0_pairPairMem 2 0 10 4)))))))))))
  have hc := conds_mem hκ
  have h₁ := h₀.toDefinable1 (M := M) [conds M κ hκ, κ, ZFSet.omega, zfNat 0, zfNat 1] (by
    simp [hc, hκ, omega_mem, numbers_mem])
  refine sep_mem_of_definable (h₁.of_iff fun ρ _ ↦ ?_) (prod_mem hc hc)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
    forall_mem_omega]
  exact exists_congr fun p ↦ and_congr_right fun _ ↦ exists_congr fun q ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ ⟨fun ⟨h₁, h₂⟩ ↦ ⟨h₁, h₂⟩, fun ⟨h₁, h₂⟩ ↦ ⟨h₁, h₂⟩⟩

variable (hκ : κ ∈ M)

theorem mem_conds : p ∈ conds M κ hκ ↔ p ∈ (Cells M κ hκ).P ∧ ∃ k, IsCond κ p k := ZFSet.mem_sep

variable {hκ}

theorem isFunction_of_mem (hp : p ∈ conds M κ hκ) : IsFunction p :=
  ((mem_cohenPoset_P _).mp ((mem_conds hκ).mp hp).1).2.2.1

/-- The conditions with given rows and values. -/
theorem exists_cond {F : Set ZFSet.{u}} (hF : F.Finite) (hFκ : ∀ α ∈ F, α ∈ κ) (k : ℕ)
    (f : ZFSet.{u} → ℕ → Prop) : ∃ p ∈ conds M κ hκ, IsCond κ p k ∧ ∀ α ∈ κ, ∀ m,
      (V p α m 1 ↔ α ∈ F ∧ m < k ∧ f α m) ∧ (V p α m 0 ↔ α ∈ F ∧ m < k ∧ ¬f α m) := by
  classical
  let g (x : ZFSet.{u} × ℕ) : ZFSet.{u} := ZFSet.pair (ZFSet.pair x.1 (zfNat x.2))
    (zfNat (if x.1 = κ then (if x.2 = k then 1 else 0) else if f x.1 x.2 then 1 else 0))
  let S : Set (ZFSet.{u} × ℕ) := F ×ˢ {m | m < k} ∪ {κ} ×ˢ {m | m ≤ k}
  have hS : S.Finite := (hF.prod (Set.finite_lt_nat k)).union
    ((Set.finite_singleton κ).prod (Set.finite_le_nat k))
  have hS₁ (x : ZFSet.{u} × ℕ) (hx : x ∈ S) : x.1 ∈ insert κ κ := by
    rcases hx with hx | hx
    · exact ZFSet.mem_insert_iff.mpr (.inr (hFκ _ hx.1))
    · exact ZFSet.mem_insert_iff.mpr (.inl hx.1)
  have hb (a : Prop) [Decidable a] : zfNat.{u} (if a then 1 else 0) ∈ zfNat.{u} 2 :=
    zfNat_mem_iff.mpr (by split_ifs <;> omega)
  have hb' (x : ZFSet.{u} × ℕ) : zfNat.{u} (if x.1 = κ then (if x.2 = k then 1 else 0) else
      if f x.1 x.2 then 1 else 0) ∈ zfNat.{u} 2 := by
    split_ifs <;> exact zfNat_mem_iff.mpr (by omega)
  have hcell (x : ZFSet.{u} × ℕ) (hx : x ∈ S) :
      g x ∈ ZFSet.prod (ZFSet.prod (insert κ κ) ZFSet.omega) (zfNat 2) :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hS₁ x hx, zfNat_mem_omega _⟩, hb' x⟩
  have hAll : ZFSet.prod (ZFSet.prod (insert κ κ) ZFSet.omega) (zfNat 2) ∈ M :=
    prod_mem (prod_mem (insert_mem hκ hκ) omega_mem) (trans omega_mem (zfNat_mem_omega 2))
  obtain ⟨p, hpM, -, hp⟩ := exists_isFiniteIn_of_finite (M := M) (hS.image g) (by
    rintro _ ⟨x, hx, rfl⟩
    exact trans hAll (hcell x hx))
  have hfin : Set.Finite {x | x ∈ p} := (hS.image g).subset fun x hx ↦ (hp x).mp hx
  have hv {α : ZFSet.{u}} {m b : ℕ} : V p α m b ↔ (α, m) ∈ S ∧
      b = if α = κ then (if m = k then 1 else 0) else if f α m then 1 else 0 := by
    rw [V, hp]
    constructor
    · rintro ⟨⟨a, n⟩, hx, he⟩
      obtain ⟨he, h₂⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h₁, h₃⟩ := ZFSet.pair_inj.mp he
      obtain rfl : a = α := h₁
      obtain rfl : n = m := zfNat_injective h₃
      exact ⟨hx, (zfNat_injective h₂).symm⟩
    · rintro ⟨hx, rfl⟩
      exact ⟨_, hx, rfl⟩
  have hv' {α : ZFSet.{u}} (hα : α ∈ κ) {m b : ℕ} : V p α m b ↔ (α ∈ F ∧ m < k) ∧
      b = if f α m then 1 else 0 := by
    have hne : α ≠ κ := fun h ↦ ZFSet.mem_irrefl _ (h ▸ hα)
    rw [hv]
    simp [S, hne]
  have hd {α : ZFSet.{u}} (hα : α ∈ κ) {m : ℕ} : D p α m ↔ α ∈ F ∧ m < k := by
    rw [D, hv' hα, hv' hα]
    by_cases h : f α m <;> simp [h]
  have hcond : IsCond κ p k := by
    refine ⟨fun m hm ↦ hv.mpr ⟨.inr ⟨rfl, hm.le⟩, by simp [hm.ne]⟩,
      hv.mpr ⟨.inr ⟨rfl, le_refl k⟩, by simp⟩, fun α hα m h ↦ ((hd hα).mp h).2,
      fun α hα m h j hj ↦ (hd hα).mpr ⟨((hd hα).mp h).1, hj⟩⟩
  refine ⟨p, (mem_conds hκ).mpr ⟨(mem_cohenPoset_P _).mpr ⟨hpM, fun z hz ↦ ?_, ⟨fun z hz ↦ ?_,
    fun a b c h₁ h₂ ↦ ?_⟩, isFiniteIn_of_finite (dom_mem hpM) (finite_dom hfin)⟩, k, hcond⟩, hcond,
    fun α hα m ↦ ⟨?_, ?_⟩⟩
  · obtain ⟨x, hx, rfl⟩ := (hp z).mp hz
    exact hcell x hx
  · obtain ⟨x, hx, rfl⟩ := (hp z).mp hz
    exact ⟨_, _, rfl⟩
  · obtain ⟨x, hx, he⟩ := (hp _).mp h₁
    obtain ⟨y, hy, he'⟩ := (hp _).mp h₂
    obtain ⟨h₃, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h₄, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨h₅, h₆⟩ := ZFSet.pair_inj.mp (h₃.trans h₄.symm)
    obtain rfl : x = y := Prod.ext h₅ (zfNat_injective h₆)
    rfl
  · rw [hv' hα]
    by_cases h : f α m <;> simp [h]
  · rw [hv' hα]
    by_cases h : f α m <;> simp [h]

end TopologyByExample.Forcing.LongChain
