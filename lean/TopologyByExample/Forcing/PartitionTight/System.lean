/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Ground
public import TopologyByExample.Forcing.PartitionTight.Stage
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Internal.Naturals
import TopologyByExample.Forcing.ShortIteration.Guess

/-!
# The recursion for the partition and the tower

Under the continuum hypothesis we construct, by recursion on the countable ordinals, a sequence of
stages. The data for the stage `α` consist of the closed sets given by the earlier stages and of the
sets of natural numbers whose numbers in a fixed enumeration are less than `α`. The marks on the
lines form a tower with large gaps. For a countable family of infinite sets the marks can be chosen
such that the difference of any two successive rows of the tower meets each member of the family
infinitely often.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PartitionForcing BoundedQSet Encodable

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The marks on the line coded by `U`. -/
@[expose] def marks (U : Set ℕ) : Set ℕ := {m | ∃ j v : ℕ, InRow U 0 (j + 1) v ∧ v.unpair.1 = m}

/-- A sequence of stages. The relation `E` enumerates the countable ordinals, `ι` numbers the sets
of natural numbers, `C` contains the closed sets of all stages and `B` contains the marks. -/
structure System (V : Set ZFSet.{u}) [TransitiveModel V] (E ι C B : ZFSet.{u})
    (G U : ZFSet.{u} → Set ℕ) : Prop where
  memE : E ∈ V
  memι : ι ∈ V
  memC : C ∈ V
  subC : C ⊆ ZFSet.prod (ZFSet.prod (aleph1In V) ZFSet.omega) ZFSet.omega
  enum : ∀ α ∈ aleph1In V, ∅ ∈ α → (∀ n : ℕ, ∃ β ∈ α, ZFSet.pair α (ZFSet.pair (zfNat n) β) ∈ E) ∧
    ∀ β ∈ α, ∃ n : ℕ, ZFSet.pair α (ZFSet.pair (zfNat n) β) ∈ E
  enum_unique : ∀ α β γ, ∀ n : ℕ, ZFSet.pair α (ZFSet.pair (zfNat n) β) ∈ E →
    ZFSet.pair α (ZFSet.pair (zfNat n) γ) ∈ E → β = γ
  inj : IsInjection (powersetIn V ZFSet.omega) (aleph1In V) ι
  stage : ∀ α ∈ aleph1In V, G α ∈ reals V ∧ U α ∈ reals V ∧ IsStage (G α) (U α)
  sets : ∀ α ∈ aleph1In V, ∀ i s : ℕ,
    ZFSet.pair (ZFSet.pair α (zfNat i)) (zfNat s) ∈ C ↔ InRow (U α) 1 i s
  left : ∀ α ∈ aleph1In V, ∀ j s : ℕ, InRow (G α) 0 j s ↔
    ∃ β ∈ α, ZFSet.pair α (ZFSet.pair (zfNat j.unpair.1) β) ∈ E ∧ InRow (U β) 1 j.unpair.2 s
  right : ∀ α ∈ aleph1In V, ∀ n w : ℕ, InRow (G α) 1 n w ↔
    ∃ ξ, ZFSet.pair α (ZFSet.pair (zfNat n) ξ) ∈ E ∧ ∃ T, ZFSet.pair T ξ ∈ ι ∧ zfNat w ∈ T
  tower : ∀ α ∈ aleph1In V, ∀ k : ℕ, ZFSet.pair α (zfNat k) ∈ B ↔ k ∈ marks (U α)

/-- The functions used to take codes apart. -/
@[expose] def part : ℕ → ℕ → ℕ
  | 0, n => n.unpair.1
  | 1, n => n.unpair.2.unpair.1.unpair.1
  | 2, n => Nat.pair 1 (Nat.pair n.unpair.2.unpair.1.unpair.2 n.unpair.2.unpair.2)
  | 3, n => n.unpair.2.unpair.1
  | 4, n => n.unpair.2.unpair.2
  | _, n => n.unpair.2.unpair.2.unpair.1

theorem primrec_part (i : ℕ) : Nat.Primrec (part i) := by
  have h₁ : Primrec fun n : ℕ ↦ n.unpair.1 := Primrec.fst.comp .unpair
  have h₂ : Primrec fun n : ℕ ↦ n.unpair.2 := Primrec.snd.comp .unpair
  apply Primrec.nat_iff.mp
  match i with
  | 0 => exact h₁
  | 1 => exact h₁.comp (h₁.comp h₂)
  | 2 =>
    exact Primrec₂.natPair.comp (.const 1)
      (Primrec₂.natPair.comp (h₂.comp (h₁.comp h₂)) (h₂.comp h₂))
  | 3 => exact h₁.comp h₂
  | 4 => exact h₂.comp h₂
  | _ + 5 => exact h₁.comp (h₂.comp h₂)

/-- The set `g` codes the data for the stage `α`. -/
@[expose] def CodesAt (P W E ι : ZFSet.{u}) (φ : ℕ → ZFSet.{u}) (α r g : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, n ∈ g ↔
    (ZFSet.pair n (zfNat 0) ∈ φ 0 ∧ ∃ x ∈ ZFSet.omega.{u}, ∃ n' ∈ ZFSet.omega.{u},
      ZFSet.pair n x ∈ φ 1 ∧ ZFSet.pair n n' ∈ φ 2 ∧ ∃ β ∈ α, ZFSet.pair α (ZFSet.pair x β) ∈ E ∧
        ∃ a ∈ P, ∃ u ∈ P, ZFSet.pair β (ZFSet.pair a u) ∈ r ∧ n' ∈ u) ∨
    (ZFSet.pair n (zfNat 1) ∈ φ 0 ∧ ∃ x ∈ ZFSet.omega.{u}, ∃ w ∈ ZFSet.omega.{u},
      ZFSet.pair n x ∈ φ 3 ∧ ZFSet.pair n w ∈ φ 4 ∧ ∃ ξ ∈ W, ZFSet.pair α (ZFSet.pair x ξ) ∈ E ∧
        ∃ T ∈ P, ZFSet.pair T ξ ∈ ι ∧ w ∈ T)

/-- The set `y` contains the marks on the line coded by `v`. -/
@[expose] def MarksAt (φ : ℕ → ZFSet.{u}) (v y : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, m ∈ y ↔ ∃ n ∈ ZFSet.omega.{u}, n ∈ v ∧ ZFSet.pair n (zfNat 0) ∈ φ 0 ∧
    ZFSet.pair n (zfNat 0) ∉ φ 3 ∧ ZFSet.pair n m ∈ φ 5

/-- The step of the recursion. -/
private def Joint (K P q W E ι : ZFSet.{u}) (φ : ℕ → ZFSet.{u}) (Φ : ZFSet.{u} → ZFSet.{u} → Prop)
    (α r v : ZFSet.{u}) : Prop :=
  ∃ y ∈ P, ∃ p ∈ P, v = ZFSet.pair y p ∧ (∃ g ∈ P, CodesAt P W E ι φ α r g ∧ Φ g p) ∧
    MarksAt φ p y ∧
    (∀ c ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u}, ∃ k ∈ y, m ⊆ k ∧ ZFSet.pair c k ∈ K) ∧
    (∀ x ∈ y, ∀ z ∈ y, x ∈ z → ∀ w ∈ ZFSet.omega.{u},
      ZFSet.pair α (ZFSet.pair x w) ∈ q → w ∈ z) ∧
    ∀ β ∈ α, ∀ a ∈ P, ∀ p' ∈ P, ZFSet.pair β (ZFSet.pair a p') ∈ r →
      (∃ m ∈ ZFSet.omega.{u}, ∀ k ∈ y, m ⊆ k → k ∈ a) ∧
      ∀ c ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u}, ∃ k ∈ a, m ⊆ k ∧ k ∉ y ∧ ZFSet.pair c k ∈ K

/-- The first components of the values of a function. -/
@[expose] def Fst (P α r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun β y ↦ ∃ p ∈ P, ZFSet.pair β (ZFSet.pair y p) ∈ r) α P

theorem mem_fst {P α r β y : ZFSet.{u}} : ZFSet.pair β y ∈ Fst P α r ↔
    β ∈ α ∧ y ∈ P ∧ ∃ p ∈ P, ZFSet.pair β (ZFSet.pair y p) ∈ r := by
  constructor
  · intro h
    obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h₁, h₂, h⟩
  · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩

/-- The first components form a function, and they satisfy the condition for the tower. -/
private theorem fst_step {φ : ℕ → ZFSet.{u}} {Φ : ZFSet.{u} → ZFSet.{u} → Prop}
    {K P q W E ι α r : ZFSet.{u}}
    (hrf : ZFSet.IsFunc α (ZFSet.prod P P) r)
    (h : ∀ β ∈ α, Joint K P q W E ι φ Φ β (restrict r β) (apply r β)) :
    ZFSet.IsFunc α P (Fst P α r) ∧
      ∀ β ∈ α, TowerStep K P q β (restrict (Fst P α r) β) (apply (Fst P α r) β) := by
  have hrn := isFunction_of_isFunc hrf
  have hra {β} (hβ : β ∈ α) : ZFSet.pair β (apply r β) ∈ r :=
    pair_apply_mem hrn ((dom_eq_of_isFunc hrf).symm ▸ hβ)
  have hf : ZFSet.IsFunc α P (Fst P α r) := by
    refine ⟨fun z hz ↦ ?_, fun β hβ ↦ ?_⟩
    · obtain ⟨β, hβ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hβ, hy⟩
    · obtain ⟨y, hy, p, hp, he, -⟩ := h β hβ
      refine ⟨y, mem_fst.mpr ⟨hβ, hy, p, hp, he ▸ hra hβ⟩, fun y' hy' ↦ ?_⟩
      obtain ⟨-, -, p', -, h'⟩ := mem_fst.mp hy'
      exact (ZFSet.pair_inj.mp ((apply_eq_of_mem hrn h').symm.trans he)).1
  refine ⟨hf, fun β hβ ↦ ?_⟩
  obtain ⟨y, hy, p, hp, he, -, -, h₁, h₂, h₃⟩ := h β hβ
  rw [apply_eq_of_mem (isFunction_of_isFunc hf) (mem_fst.mpr ⟨hβ, hy, p, hp, he ▸ hra hβ⟩)]
  refine ⟨h₁, h₂, fun γ hγ a ha hγa ↦ ?_⟩
  obtain ⟨-, -, p', hp', h'⟩ := mem_fst.mp (pair_mem_restrict.mp hγa).1
  exact h₃ γ hγ a ha p' hp' (pair_mem_restrict.mpr ⟨h', hγ⟩)

omit [TransitiveModel V] in
/-- The numbers of a code. -/
theorem part_iff {φ : ℕ → ZFSet.{u}} (hφ : ∀ i, Width V (part i) (φ i)) (i n m : ℕ) :
    ZFSet.pair (zfNat n) (zfNat m) ∈ φ i ↔ m = part i n := CreatureQSet.Width.pair_iff (hφ i)

omit [TransitiveModel V] in
/-- The marks in terms of natural numbers. -/
theorem marksAt_iff {φ : ℕ → ZFSet.{u}} (hφ : ∀ i, Width V (part i) (φ i)) {U : Set ℕ}
    {y : ZFSet.{u}} : MarksAt φ (natSet U) y ↔ ∀ m : ℕ, zfNat m ∈ y ↔ m ∈ marks U := by
  have key (m : ℕ) : (∃ n ∈ ZFSet.omega.{u}, n ∈ natSet U ∧ ZFSet.pair n (zfNat 0) ∈ φ 0 ∧
      ZFSet.pair n (zfNat 0) ∉ φ 3 ∧ ZFSet.pair n (zfNat m) ∈ φ 5) ↔ m ∈ marks U := by
    simp only [exists_mem_omega, part_iff hφ, zfNat_mem_natSet, part]
    constructor
    · rintro ⟨n, hn, h0, h1, rfl⟩
      refine ⟨n.unpair.2.unpair.1 - 1, n.unpair.2.unpair.2, ?_, rfl⟩
      rw [InRow, Nat.sub_add_cancel (by omega), Nat.pair_unpair, h0, Nat.pair_unpair]
      exact hn
    · rintro ⟨j, v, h, rfl⟩
      exact ⟨_, h, by simp⟩
  constructor
  · exact fun h m ↦ (h _ (zfNat_mem_omega m)).trans (key m)
  · intro h m hm
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact (h m).trans (key m).symm

/-- The marks on a line are unbounded. -/
theorem IsStage.exists_mark {G U : Set ℕ} (h : IsStage G U) (m : ℕ) : ∃ k ∈ marks U, m ≤ k := by
  obtain ⟨num, bd, hU, h0, hs⟩ := h.exists_line
  have hmono : StrictMono num := strictMono_nat_of_lt_succ fun j ↦ by
    refine lt_trans ?_ (hs j).lt_mark
    cases j with
    | zero => exact h0.choose_spec.lt_bound
    | succ j => exact (hs j).lt_bound
  exact ⟨num m, ⟨m, _, (hU m _).mpr rfl, by simp⟩, hmono.le_apply⟩

/-- The set of marks belongs to the model. -/
theorem marks_mem {U : Set ℕ} (hU : U ∈ reals V) : marks U ∈ reals V := by
  have hA := arithClosed_reals (V := V)
  have hUA : Ar (reals V) (fun n : ℕ ↦ n ∈ U) := by unfold Ar; simpa using hU
  have : Ar (reals V) (fun m : ℕ ↦ ∃ j v : ℕ, Nat.pair 0 (Nat.pair (j + 1) v) ∈ U ∧
      v.unpair.1 = m) := by arith hA [hUA, Primrec₂.natPair, Primrec.unpair]
  unfold Ar at this
  simpa [marks, InRow] using this

/-- The step of the recursion is possible. -/
private theorem exists_joint {K q E ι α r : ZFSet.{u}} {φ : ℕ → ZFSet.{u}}
    {Φ : ZFSet.{u} → ZFSet.{u} → Prop} (hφ : ∀ i, Width V (part i) (φ i))
    (hΦ : ∀ G U : Set ℕ, G ∈ reals V → U ∈ reals V → (Φ (natSet G) (natSet U) ↔ IsStage G U))
    (hK : K ∈ V) (hKi : InfiniteRows K) (hq : q ∈ V) (hE : E ∈ V) (hι : ι ∈ V)
    (hqf : ∀ x ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, ∀ w ∈ ZFSet.omega.{u},
      ZFSet.pair α (ZFSet.pair x w) ∈ q → w = v)
    (hα : α ∈ aleph1In V) (hr : r ∈ V)
    (hrf : ZFSet.IsFunc α (ZFSet.prod (powersetIn V ZFSet.omega) (powersetIn V ZFSet.omega)) r)
    (hprev : ∀ β ∈ α, Joint K (powersetIn V ZFSet.omega) q (aleph1In V) E ι φ Φ β (restrict r β)
      (apply r β)) :
    ∃ v ∈ ZFSet.prod (powersetIn V ZFSet.omega) (powersetIn V ZFSet.omega),
      Joint K (powersetIn V ZFSet.omega) q (aleph1In V) E ι φ Φ α r v := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hP := powersetIn_mem hω
  have hαV := trans h1 hα
  have hreal {S : Set ℕ} (hS : S ∈ reals V) : natSet.{u} S ∈ powersetIn V ZFSet.omega :=
    (mem_powersetIn hω).mpr ⟨hS, natSet_subset S⟩
  obtain ⟨hf, hs⟩ := fst_step hrf hprev
  obtain ⟨y, hy, hy₁, hy₂, hy₃⟩ := exists_towerStep hK hKi hq hqf (ho.mem hα) hαV
    (isCountableIn_of_mem_aleph1In hα) (pairSep_mem (by zfdef) hαV hP) hf hs
  obtain ⟨hyV, hyω⟩ := (mem_powersetIn hω).mp hy
  obtain ⟨Y, rfl⟩ := exists_natSet hyω
  -- At the step `j` the mark is taken from the row of `K` given by the first component of `j`.
  obtain ⟨Z, hZ, hZi⟩ : ∃ Z ∈ reals V, ∀ j k : ℕ, Nat.pair j k ∈ Z ↔
      k ∈ Y ∧ ZFSet.pair (zfNat j.unpair.1) (zfNat k) ∈ K := by
    obtain ⟨ψ₀, hψ₀⟩ := CreatureQSet.exists_width_of_primrec (V := V)
      (f := fun n ↦ n.unpair.1.unpair.1) (Primrec.nat_iff.mp
        ((Primrec.fst.comp .unpair).comp (Primrec.fst.comp .unpair)))
    obtain ⟨ψ₁, hψ₁⟩ := CreatureQSet.exists_width_of_primrec (V := V)
      (f := fun n ↦ n.unpair.2) (Primrec.nat_iff.mp (Primrec.snd.comp .unpair))
    have h₀ := hψ₀.mem
    have h₁ := hψ₁.mem
    refine ⟨{n | _}, mem_reals (P := fun n ↦ ∃ c ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      ZFSet.pair n c ∈ ψ₀ ∧ ZFSet.pair n k ∈ ψ₁ ∧ k ∈ natSet Y ∧ ZFSet.pair c k ∈ K) (by zfdef)
      fun n ↦ Iff.rfl, fun j k ↦ ?_⟩
    simp only [Set.mem_ofPred_eq, exists_mem_omega, CreatureQSet.Width.pair_iff hψ₀,
      CreatureQSet.Width.pair_iff hψ₁, zfNat_mem_natSet]
    simp
  have hY (j m : ℕ) : ∃ k ∈ {k | Nat.pair j k ∈ Z}, m ≤ k := by
    obtain ⟨k, hk, hmk, hkK⟩ := hy₁ _ (zfNat_mem_omega j.unpair.1) _ (zfNat_mem_omega m)
    obtain ⟨-, k, hkY, rfl⟩ := ZFSet.mem_sep.mp hk
    exact ⟨k, (hZi j k).mpr ⟨hkY, hkK⟩, zfNat_subset_iff.mp hmk⟩
  have hφm (i) := (hφ i).mem
  have h0 := hφm 0; have h1' := hφm 1; have h2 := hφm 2; have h3 := hφm 3; have h4 := hφm 4
  obtain ⟨G, hG, hGc⟩ : ∃ G ∈ reals V, CodesAt (powersetIn V ZFSet.omega) (aleph1In V) E ι φ α r
      (natSet G) := by
    refine ⟨{n | _}, mem_reals (P := fun n ↦
      (ZFSet.pair n (zfNat 0) ∈ φ 0 ∧ ∃ x ∈ ZFSet.omega.{u}, ∃ n' ∈ ZFSet.omega.{u},
        ZFSet.pair n x ∈ φ 1 ∧ ZFSet.pair n n' ∈ φ 2 ∧ ∃ β ∈ α,
          ZFSet.pair α (ZFSet.pair x β) ∈ E ∧ ∃ a ∈ powersetIn V ZFSet.omega,
            ∃ u ∈ powersetIn V ZFSet.omega, ZFSet.pair β (ZFSet.pair a u) ∈ r ∧ n' ∈ u) ∨
      (ZFSet.pair n (zfNat 1) ∈ φ 0 ∧ ∃ x ∈ ZFSet.omega.{u}, ∃ w ∈ ZFSet.omega.{u},
        ZFSet.pair n x ∈ φ 3 ∧ ZFSet.pair n w ∈ φ 4 ∧ ∃ ξ ∈ aleph1In V,
          ZFSet.pair α (ZFSet.pair x ξ) ∈ E ∧ ∃ T ∈ powersetIn V ZFSet.omega,
            ZFSet.pair T ξ ∈ ι ∧ w ∈ T)) (by
        have hn (n : ℕ) : zfNat.{u} n ∈ V := trans hω (zfNat_mem_omega n)
        have hn0 := hn 0
        have hn1 := hn 1
        zfdef) fun n ↦ Iff.rfl, fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact zfNat_mem_natSet
  obtain ⟨U, hU, hGU, hUY⟩ := exists_isStage hG hZ hY
  have hMY : natSet.{u} (marks U) ⊆ natSet Y := fun z hz ↦ by
    obtain ⟨-, m, ⟨j, v, hv, rfl⟩, rfl⟩ := ZFSet.mem_sep.mp hz
    exact zfNat_mem_natSet.mpr ((hZi _ _).mp (hUY j v hv)).1
  have hdense {c} (hc : c ∈ ZFSet.omega.{u}) (m : ℕ) :
      ∃ k ∈ marks U, m ≤ k ∧ ZFSet.pair c (zfNat k) ∈ K := by
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    obtain ⟨num, bd, hU, h0, hs⟩ := hGU.exists_line
    have hmono : StrictMono num := strictMono_nat_of_lt_succ fun j ↦ by
      refine lt_trans ?_ (hs j).lt_mark
      cases j with
      | zero => exact h0.choose_spec.lt_bound
      | succ j => exact (hs j).lt_bound
    have hrow := (hU (Nat.pair c m) _).mpr rfl
    have hK := ((hZi _ _).mp (hUY _ _ hrow)).2
    simp only [Nat.unpair_pair] at hK
    exact ⟨_, ⟨_, _, hrow, by simp⟩, (Nat.right_le_pair c m).trans hmono.le_apply, hK⟩
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hreal (marks_mem hU), hreal hU⟩, _, hreal (marks_mem hU), _,
    hreal hU, rfl, ⟨_, hreal hG, hGc, (hΦ G U hG hU).mpr hGU⟩,
    (marksAt_iff hφ).mpr fun m ↦ zfNat_mem_natSet, fun c hc m hm ↦ ?_,
    fun x hx w hw ↦ hy₂ x (hMY hx) w (hMY hw), fun β hβ a ha p' hp' h ↦ ?_⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨k, hk, hmk, hkK⟩ := hdense hc m
    exact ⟨_, zfNat_mem_natSet.mpr hk, zfNat_subset_iff.mpr hmk, hkK⟩
  · obtain ⟨⟨m, hm, h₁⟩, h₂⟩ := hy₃ β hβ a ha (mem_fst.mpr ⟨hβ, ha, p', hp', h⟩)
    refine ⟨⟨m, hm, fun k hk ↦ h₁ k (hMY hk)⟩, fun c hc m hm ↦ ?_⟩
    obtain ⟨k, hk, hmk, hky, hkK⟩ := h₂ c hc m hm
    exact ⟨k, hk, hmk, fun h ↦ hky (hMY h), hkK⟩

omit [TransitiveModel V] in
/-- The rows of the data in terms of natural numbers. -/
theorem codesAt_rows {P W E ι α r : ZFSet.{u}} {φ : ℕ → ZFSet.{u}}
    (hφ : ∀ i, Width V (part i) (φ i)) {G : Set ℕ} (h : CodesAt P W E ι φ α r (natSet G)) :
    (∀ j s : ℕ, InRow G 0 j s ↔ ∃ β ∈ α, ZFSet.pair α (ZFSet.pair (zfNat j.unpair.1) β) ∈ E ∧
      ∃ a ∈ P, ∃ u ∈ P, ZFSet.pair β (ZFSet.pair a u) ∈ r ∧
        zfNat (Nat.pair 1 (Nat.pair j.unpair.2 s)) ∈ u) ∧
    ∀ n w : ℕ, InRow G 1 n w ↔ ∃ ξ ∈ W, ZFSet.pair α (ZFSet.pair (zfNat n) ξ) ∈ E ∧
      ∃ T ∈ P, ZFSet.pair T ξ ∈ ι ∧ zfNat w ∈ T := by
  have h (n : ℕ) := h _ (zfNat_mem_omega n)
  simp only [exists_mem_omega, part_iff hφ, zfNat_mem_natSet, part] at h
  refine ⟨fun j s ↦ (h _).trans ?_, fun n w ↦ (h _).trans ?_⟩
  · simp
  · simp

/-- Pairs in a set of pairs given by a relation. -/
theorem pair_mem_pairSep_prod {P : ZFSet.{u} → ZFSet.{u} → Prop} {a b x y : ZFSet.{u}} :
    ZFSet.pair a b ∈ ZFSet.pairSep P x y ↔ ZFSet.pair a b ∈ ZFSet.prod x y ∧ P a b := by
  rw [ZFSet.mem_pairSep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, h₁, _, h₂, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨⟨h₁, h₂⟩, h⟩
  · exact fun ⟨⟨h₁, h₂⟩, h⟩ ↦ ⟨_, h₁, _, h₂, rfl, h⟩

/-- Enumerations of the countable ordinals as one relation. -/
theorem exists_enumeration : ∃ E ∈ V,
    (∀ α ∈ aleph1In V, ∅ ∈ α → (∀ n : ℕ, ∃ β ∈ α, ZFSet.pair α (ZFSet.pair (zfNat n) β) ∈ E) ∧
      ∀ β ∈ α, ∃ n : ℕ, ZFSet.pair α (ZFSet.pair (zfNat n) β) ∈ E) ∧
    ∀ α β γ, ∀ n : ℕ, ZFSet.pair α (ZFSet.pair (zfNat n) β) ∈ E →
      ZFSet.pair α (ZFSet.pair (zfNat n) γ) ∈ E → β = γ := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hX := prod_mem hω h1
  have hPX := powersetIn_mem hX
  obtain ⟨e, he, hef, hes⟩ := exists_enumerations (M := V)
  let E := ZFSet.pairSep (fun α z ↦ ∅ ∈ α ∧
    ∃ g ∈ powersetIn V (ZFSet.prod ZFSet.omega (aleph1In V)), ZFSet.pair α g ∈ e ∧ z ∈ g)
    (aleph1In V) (ZFSet.prod ZFSet.omega (aleph1In V))
  have hE {α x β} (hα : α ∈ aleph1In V) (h0 : ∅ ∈ α) :
      ZFSet.pair α (ZFSet.pair x β) ∈ E ↔ ZFSet.pair x β ∈ apply e α := by
    obtain ⟨hd, -, hP, -⟩ := hes α hα h0
    constructor
    · intro h
      obtain ⟨-, -, g, -, hg, h⟩ := pair_mem_pairSep_prod.mp h
      exact (apply_eq_of_mem hef hg).symm ▸ h
    · exact fun h ↦ pair_mem_pairSep_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hα, ((mem_powersetIn hX).mp hP).2 h⟩, h0, _, hP, pair_apply_mem hef hd, h⟩
  refine ⟨E, pairSep_mem (by zfdef) h1 hX, fun α hα h0 ↦ ⟨fun n ↦ ?_, fun β hβ ↦ ?_⟩,
    fun α β γ n h h' ↦ ?_⟩
  · obtain ⟨-, -, -, hs⟩ := hes α hα h0
    obtain ⟨β, hβ, -⟩ := hs.1.2 _ (zfNat_mem_omega n)
    exact ⟨β, (ZFSet.pair_mem_prod.mp (hs.1.1 hβ)).2, (hE hα h0).mpr hβ⟩
  · obtain ⟨-, -, -, hs⟩ := hes α hα h0
    obtain ⟨x, hx, h⟩ := hs.2 β hβ
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    exact ⟨n, (hE hα h0).mpr h⟩
  · obtain ⟨hp, h0, -⟩ := pair_mem_pairSep_prod.mp h
    have hα := (ZFSet.pair_mem_prod.mp hp).1
    obtain ⟨-, -, -, hs⟩ := hes α hα h0
    have hn := isFunction_of_isFunc hs.1
    exact (apply_eq_of_mem hn ((hE hα h0).mp h)).symm.trans
      (apply_eq_of_mem hn ((hE hα h0).mp h'))

/-- Under the continuum hypothesis there is a system whose marks form a tower such that the
differences meet each row of `K` infinitely often. -/
theorem exists_denseSystem (hCH : CHIn V) {K : ZFSet.{u}} (hK : K ∈ V) (hKi : InfiniteRows K) :
    ∃ E ι C B A e G U, System V E ι C B G U ∧ Setting V B A e ∅ ∧
      ∀ i ∈ aleph1In V, ∀ c ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
        ∃ k ∈ ZFSet.omega.{u}, m ⊆ k ∧ ZFSet.pair i k ∈ A ∧ ZFSet.pair c k ∈ K := by
  have hω := omega_mem (M := V)
  have hP := powersetIn_mem hω
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hωω₁ := prod_mem hω h1
  have hPX := powersetIn_mem hωω₁
  obtain ⟨q, hq, hqf, hqs⟩ := exists_function_sequence hCH
  obtain ⟨ι, hι, hιi⟩ := hCH
  obtain ⟨E, hE, hEe, hEu⟩ := exists_enumeration (V := V)
  choose φ hφ using fun i ↦ CreatureQSet.exists_width_of_primrec (V := V) (primrec_part i)
  obtain ⟨Φ, hΦd, hΦ⟩ := definable_isStage (V := V)
  have hφm (i) := (hφ i).mem
  have hp0 := hφm 0; have hp1 := hφm 1; have hp2 := hφm 2; have hp3 := hφm 3
  have hp4 := hφm 4; have hp5 := hφm 5
  have hn0 : zfNat.{u} 0 ∈ V := trans hω (zfNat_mem_omega 0)
  have hn1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  have h0P : ∅ ∈ powersetIn V ZFSet.omega.{u} :=
    (mem_powersetIn hω).mpr ⟨empty_mem V, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨R, hR, hstep⟩ := exists_ord_seq_of_step h1 ho (prod_mem hP hP)
    (ZFSet.pair_mem_prod.mpr ⟨h0P, h0P⟩)
    (Step := Joint K (powersetIn V ZFSet.omega) q (aleph1In V) E ι φ Φ)
    (by unfold Joint CodesAt MarksAt; zfdef [hΦd])
    fun α hα r hr hrf hprev ↦ exists_joint hφ hΦ hK hKi hq hE hι
      (hqf α hα) hα hr hrf hprev
  obtain ⟨hRV, hRf⟩ := (mem_funsIn h1 (prod_mem hP hP)).mp hR
  have hRn := isFunction_of_isFunc hRf
  obtain ⟨hTf, hT⟩ := fst_step hRf hstep
  have hRa {α} (hα : α ∈ aleph1In V) : ZFSet.pair α (apply R α) ∈ R :=
    pair_apply_mem hRn ((dom_eq_of_isFunc hRf).symm ▸ hα)
  obtain ⟨B, hB, A, hA, htower, hdense, hBT⟩ := exists_isTower_of_steps
    (pairSep_mem (by zfdef) h1 hP) hTf hqs hT
  have key : ∀ α ∈ aleph1In V, ∃ G U : Set ℕ, G ∈ reals V ∧ U ∈ reals V ∧ IsStage G U ∧
      CodesAt (powersetIn V ZFSet.omega) (aleph1In V) E ι φ α (restrict R α) (natSet G) ∧
      ∃ y ∈ powersetIn V ZFSet.omega, apply R α = ZFSet.pair y (natSet U) ∧
        ∀ m : ℕ, zfNat m ∈ y ↔ m ∈ marks U := fun α hα ↦ by
    obtain ⟨y, hy, p, hp, he, ⟨g, hg, hgc, hgp⟩, hm, -⟩ := hstep α hα
    obtain ⟨hpV, hpω⟩ := (mem_powersetIn hω).mp hp
    obtain ⟨hgV, hgω⟩ := (mem_powersetIn hω).mp hg
    obtain ⟨U, rfl⟩ := exists_natSet hpω
    obtain ⟨G, rfl⟩ := exists_natSet hgω
    exact ⟨G, U, hgV, hpV, (hΦ G U hgV hpV).mp hgp, hgc, y, hy, he, (marksAt_iff hφ).mp hm⟩
  choose! G U hG hU hGU hGc y hy hRy hym using key
  have hUP {α} (hα : α ∈ aleph1In V) : natSet (U α) ∈ powersetIn V ZFSet.omega :=
    (mem_powersetIn hω).mpr ⟨hU α hα, natSet_subset _⟩
  have hRU {α a u n} (hα : α ∈ aleph1In V) (h : ZFSet.pair α (ZFSet.pair a u) ∈ R) :
      zfNat n ∈ u ↔ n ∈ U α := by
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp ((apply_eq_of_mem hRn h).symm.trans (hRy α hα))
    exact zfNat_mem_natSet
  let C := ZFSet.pairSep (fun b s ↦ ∃ β ∈ aleph1In V, ∃ i ∈ ZFSet.omega.{u}, b = ZFSet.pair β i ∧
    ∃ a ∈ powersetIn V ZFSet.omega, ∃ u ∈ powersetIn V ZFSet.omega,
      ZFSet.pair β (ZFSet.pair a u) ∈ R ∧ ∃ n ∈ ZFSet.omega.{u}, n ∈ u ∧
        ZFSet.pair n (zfNat 1) ∈ φ 0 ∧ ZFSet.pair n i ∈ φ 3 ∧ ZFSet.pair n s ∈ φ 4)
    (ZFSet.prod (aleph1In V) ZFSet.omega) ZFSet.omega
  have hC : C ∈ V := pairSep_mem (by zfdef) (prod_mem h1 hω) hω
  obtain ⟨e, he, he'⟩ := exists_isCode (V := V)
  refine ⟨E, ι, C, B, A, e, G, U, ⟨hE, hι, hC, fun z hz ↦ ?_, hEe, hEu, hιi,
    fun α hα ↦ ⟨hG α hα, hU α hα, hGU α hα⟩, fun α hα i s ↦ ?_, fun α hα j s ↦ ?_,
    fun α hα n w ↦ ?_, fun α hα k ↦ ?_⟩, ⟨hB, hA, he, empty_mem V, he', htower⟩, hdense⟩
  · obtain ⟨b, hb, s, hs, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hb, hs⟩
  · refine pair_mem_pairSep_prod.trans ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨-, β, hβ, i', -, he, a, -, u, -, hu, n, hn, hnu, h0, h3, h4⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [part_iff hφ] at h0 h3 h4
      rw [hRU hα hu] at hnu
      simp only [part] at h0 h3 h4
      rw [InRow, h3, h4, h0, Nat.pair_unpair, Nat.pair_unpair]
      exact hnu
    · refine ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, zfNat_mem_omega i⟩,
        zfNat_mem_omega s⟩, α, hα, _, zfNat_mem_omega i, rfl, y α, hy α hα, _, hUP hα,
        hRy α hα ▸ hRa hα, _, zfNat_mem_omega _, zfNat_mem_natSet.mpr h, ?_, ?_, ?_⟩ <;>
      · rw [part_iff hφ]
        simp [part]
  · refine ((codesAt_rows hφ (hGc α hα)).1 j s).trans
      (exists_congr fun β ↦ and_congr_right fun hβ ↦ and_congr_right fun _ ↦ ?_)
    have hβ1 := ho.isTransitive _ hα hβ
    constructor
    · rintro ⟨a, -, u, -, h, hu⟩
      exact (hRU hβ1 (pair_mem_restrict.mp h).1).mp hu
    · exact fun h ↦ ⟨y β, hy β hβ1, _, hUP hβ1, pair_mem_restrict.mpr
        ⟨hRy β hβ1 ▸ hRa hβ1, hβ⟩, zfNat_mem_natSet.mpr h⟩
  · refine ((codesAt_rows hφ (hGc α hα)).2 n w).trans ⟨?_, ?_⟩
    · rintro ⟨ξ, -, hξ, T, -, h⟩
      exact ⟨ξ, hξ, T, h⟩
    · rintro ⟨ξ, hξ, T, hT, hw⟩
      obtain ⟨hTP, hξ1⟩ := ZFSet.pair_mem_prod.mp (hιi.1.1 hT)
      exact ⟨ξ, hξ1, hξ, T, hTP, hT, hw⟩
  · refine (hBT α hα _ (zfNat_mem_omega k)).trans (Iff.trans ?_ (hym α hα k))
    change zfNat k ∈ apply (Fst (powersetIn V ZFSet.omega) (aleph1In V) R) α ↔ _
    rw [apply_eq_of_mem (isFunction_of_isFunc hTf)
      (mem_fst.mpr ⟨hα, hy α hα, _, hUP hα, hRy α hα ▸ hRa hα⟩)]

/-- **Under the continuum hypothesis there is a system whose marks form a tower.** -/
theorem exists_system (hCH : CHIn V) :
    ∃ E ι C B A e G U, System V E ι C B G U ∧ Setting V B A e ∅ :=
  let ⟨E, ι, C, B, A, e, G, U, h, hs, _⟩ := exists_denseSystem hCH (prod_mem omega_mem omega_mem)
    infiniteRows_prod
  ⟨E, ι, C, B, A, e, G, U, h, hs⟩

end TopologyByExample.Forcing.PartitionTight
