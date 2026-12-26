/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.AllStages
public import TopologyByExample.Forcing.RandomGuess.Recursion
import Mathlib.Computability.PartrecCode
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Wip.EightModels.Ground.Borel

/-!
# Tasks which speak about numbers, reals and ground sets

The task of a stage of the iteration is given by a formula which speaks about names. Here we show
that every property of an ultrafilter which is built from primitive recursive relations, membership
in reals, membership of reals in the ultrafilter or in fixed ground sets, the logical connectives,
and quantifiers over natural numbers and over reals of the model is given by such a formula. The
formula does not depend on the model. Its parameters are the ground sets and the graphs of the
primitive recursive functions, which are countably many sets of the ground model.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel Encodable IndependentSplitting CreatureQSet

/-! ### Primitive recursive functions as parameters -/

theorem exists_primFun : ∃ F : ℕ → ℕ → ℕ, (∀ i, Nat.Primrec (F i)) ∧
    ∀ f, Nat.Primrec f → ∃ i, F i = f := by
  have h : {f : ℕ → ℕ | Nat.Primrec f}.Countable := by
    choose c hc using fun f : {f : ℕ → ℕ | Nat.Primrec f} ↦
      Nat.Partrec.Code.exists_code.mp (Nat.Partrec.of_primrec f.property)
    refine Set.countable_coe_iff.mp (Function.Injective.countable (f := c) fun f g h ↦ ?_)
    have := (hc f).symm.trans ((congrArg _ h).trans (hc g))
    exact Subtype.ext (funext fun n ↦ Part.some_injective (congrFun this n))
  obtain ⟨F, hF⟩ := h.exists_eq_range ⟨_, Nat.Primrec.zero⟩
  exact ⟨F, fun i ↦ (hF ▸ Set.mem_range_self i : F i ∈ {f : ℕ → ℕ | Nat.Primrec f}),
    fun f hf ↦ (hF ▸ hf : f ∈ Set.range F)⟩

/-- An enumeration of the primitive recursive functions. -/
noncomputable def primFun : ℕ → ℕ → ℕ := exists_primFun.choose

theorem primrec_primFun (i : ℕ) : Nat.Primrec (primFun i) := exists_primFun.choose_spec.1 i

theorem exists_primFun_eq {f : ℕ → ℕ} (hf : Nat.Primrec f) : ∃ i, primFun i = f :=
  exists_primFun.choose_spec.2 f hf

/-- The set `T` represents the function `f`. The value at `n` is read off with membership alone. -/
def IsTable (f : ℕ → ℕ) (T : ZFSet.{u}) : Prop := ∀ n k : ℕ,
  (∃ s ∈ T, zfNat n ∈ s ∧ ∃ x ∈ s, ZFSet.omega ∈ x ∧ zfNat k ∈ x) ↔ k = f n

/-- Primitive recursive functions are represented in every transitive model. -/
theorem exists_isTable {V : Set ZFSet.{u}} [TransitiveModel V] {f : ℕ → ℕ} (hf : Nat.Primrec f) :
    ∃ T ∈ V, IsTable f T := by
  obtain ⟨φ, hφ⟩ := exists_width_of_primrec (V := V) hf
  have hφm := hφ.mem
  have hω := omega_mem (M := V)
  have hωω : ZFSet.omega.{u} ∉ ZFSet.omega.{u} := ZFSet.mem_irrefl _
  have hs : insert ZFSet.omega.{u} ZFSet.omega ∈ V := insert_mem hω hω
  have hP := powersetIn_mem hs
  have hU := union_mem hω hP
  have hPU := powersetIn_mem hU
  refine ⟨ZFSet.sep (fun s ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair n m ∈ φ ∧
    (∀ x ∈ ZFSet.omega.{u}, x ∈ s ↔ x = n) ∧ ∀ u ∈ s, ZFSet.omega ∈ u → ∀ x ∈ ZFSet.omega.{u},
      x ∈ u ↔ x = m) (powersetIn V (ZFSet.omega ∪ powersetIn V (insert ZFSet.omega ZFSet.omega))),
    sep_mem_of_definable (by zfdef) hPU, fun n k ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨s, hs, hn, u, hu, hωu, hk⟩
    obtain ⟨-, n', hn', m, hm, h, h₁, h₂⟩ := ZFSet.mem_sep.mp hs
    obtain rfl := (h₁ _ (zfNat_mem_omega n)).mp hn
    obtain rfl := (h₂ u hu hωu _ (zfNat_mem_omega k)).mp hk
    exact (Width.pair_iff hφ).mp h
  · rintro rfl
    have h₁ : zfNat.{u} n ∈ V := trans hω (zfNat_mem_omega n)
    have h₂ : zfNat.{u} (f n) ∈ V := trans hω (zfNat_mem_omega _)
    have hu : ({ZFSet.omega, zfNat (f n)} : ZFSet.{u}) ∈ V := upair_mem hω h₂
    have hωu : ZFSet.omega.{u} ∈ ({ZFSet.omega, zfNat (f n)} : ZFSet.{u}) :=
      ZFSet.mem_pair.mpr (.inl rfl)
    have hsm : ({zfNat n, {ZFSet.omega, zfNat (f n)}} : ZFSet.{u}) ∈ V := upair_mem h₁ hu
    have hnω {x : ZFSet.{u}} (hx : x ∈ ZFSet.omega.{u}) : ZFSet.omega ∉ x := fun h ↦
      by
      exact ZFSet.mem_asymm hx h
    refine ⟨_, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hU).mpr ⟨hsm, fun x hx ↦ ?_⟩, _,
      zfNat_mem_omega n, _, zfNat_mem_omega (f n), (Width.pair_iff hφ).mpr rfl, fun x hx ↦ ?_,
      fun u hu' hωu' x hx ↦ ?_⟩, ZFSet.mem_pair.mpr (.inl rfl), _, ZFSet.mem_pair.mpr (.inr rfl),
      hωu, ZFSet.mem_pair.mpr (.inr rfl)⟩
    · rcases ZFSet.mem_pair.mp hx with rfl | rfl
      · exact ZFSet.mem_union.mpr (.inl (zfNat_mem_omega n))
      · refine ZFSet.mem_union.mpr (.inr ((mem_powersetIn hs).mpr ⟨hu, fun y hy ↦ ?_⟩))
        rcases ZFSet.mem_pair.mp hy with rfl | rfl
        · exact ZFSet.mem_insert _ _
        · exact ZFSet.mem_insert_of_mem _ (zfNat_mem_omega _)
    · rw [ZFSet.mem_pair]
      exact or_iff_left fun h ↦ hnω hx (h ▸ hωu)
    · rcases ZFSet.mem_pair.mp hu' with rfl | rfl
      · exact absurd hωu' (hnω (zfNat_mem_omega n))
      · rw [ZFSet.mem_pair]
        exact or_iff_right fun h ↦ hωω (h ▸ hx)

/-- The parameters of the formulas: tables of all primitive recursive functions, and the sets of
the sequence `Y`. -/
def IsParams (Y π : ℕ → ZFSet.{u}) : Prop :=
  ∀ i, IsTable (primFun i) (π (2 * i)) ∧ π (2 * i + 1) = Y i

theorem exists_isParams {V : Set ZFSet.{u}} [TransitiveModel V] {Y : ℕ → ZFSet.{u}}
    (hY : ∀ i, Y i ∈ V) : ∃ π : ℕ → ZFSet.{u}, (∀ i, π i ∈ V) ∧ IsParams Y π := by
  choose T hT hT' using fun i ↦ exists_isTable (V := V) (primrec_primFun i)
  refine ⟨fun i ↦ if i % 2 = 0 then T (i / 2) else Y (i / 2), fun i ↦ ?_, fun i ↦ ⟨?_, ?_⟩⟩
  · dsimp only
    split_ifs
    exacts [hT _, hY _]
  · simpa using hT' i
  · simp [Nat.add_mod, show (2 * i + 1) / 2 = i by omega]

/-! ### Interpretations and environments -/

/-- What the formulas speak about: the reals of the model, the distinguished set of reals, and the
parameter of the stage. -/
structure Interp where
  /-- The reals of the model. -/
  reals : Set (Set ℕ)
  /-- The distinguished set. -/
  dist : Set (Set ℕ)
  /-- The real given by the parameter of the stage. -/
  par : Set ℕ
  /-- The distinguished set consists of reals of the model. -/
  distSub : dist ⊆ reals

/-- The set of natural numbers which is given by the name `a`. -/
def valSet (G : Set ZFSet.{u}) (a : ZFSet.{u}) : Set ℕ := {n | ∃ r ∈ G, ZFSet.pair (zfNat n) r ∈ a}

/-- The environment `ρ` has the parameters of the stage from the place `s` on. -/
structure EnvAt (Y : ℕ → ZFSet.{u}) (I : Interp) (G : Set ZFSet.{u}) (K : ZFSet.{u})
    (ρ : ℕ → ZFSet.{u}) (s : ℕ) : Prop where
  sub : ∀ a ∈ ρ s, valSet G a ∈ I.reals
  sur : ∀ x ∈ I.reals, ∃ a ∈ ρ s, valSet G a = x
  dist : ∀ a ∈ ρ s, (∃ r ∈ G, ZFSet.pair a r ∈ K) ↔ valSet G a ∈ I.dist
  par : valSet G (ρ (1 + s)) = I.par
  omega : ρ (2 + s) = ZFSet.omega
  table : ∀ i, IsTable (primFun i) (ρ (2 * i + 3 + s))
  set : ∀ i, ρ (2 * i + 4 + s) = Y i

/-- Finite sequences of reals. -/
class RealCtx (Γ : Type) where
  /-- The length. -/
  len : ℕ
  /-- The reals of the sequence. -/
  get : ℕ → Γ → Set ℕ

instance : RealCtx Unit := ⟨0, fun _ _ ↦ ∅⟩

instance {Γ : Type} [RealCtx Γ] : RealCtx (Set ℕ × Γ) :=
  ⟨RealCtx.len Γ + 1, fun i γ ↦ i.casesOn γ.1 fun i ↦ RealCtx.get i γ.2⟩

variable {Y : ℕ → ZFSet.{u}} {I : Interp} {G : Set ZFSet.{u}} {K x : ZFSet.{u}}
  {ρ : ℕ → ZFSet.{u}} {s : ℕ} {Γ : Type} [RealCtx Γ] {γ : Γ} {pr : ℕ → ℕ}
  {α β : Type} [Primcodable α] [Primcodable β]

/-- The entries of the environment at the places `pr i` give the reals of the sequence. -/
def Reads (G : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (s : ℕ) (γ : Γ) (pr : ℕ → ℕ) : Prop :=
  ∀ i < RealCtx.len Γ, ρ (pr i) ∈ ρ s ∧ valSet G (ρ (pr i)) = RealCtx.get i γ

theorem EnvAt.cons (h : EnvAt Y I G K ρ s) (x : ZFSet.{u}) : EnvAt Y I G K (envCons x ρ) (s + 1) :=
  ⟨h.sub, h.sur, h.dist, h.par, h.omega, h.table, h.set⟩

theorem Reads.cons (h : Reads G ρ s γ pr) (x : ZFSet.{u}) :
    Reads G (envCons x ρ) (s + 1) γ (pr · + 1) := h

theorem Reads.real (h : Reads G ρ s γ pr) (hx : x ∈ ρ s) :
    Reads G (envCons x ρ) (s + 1) (valSet G x, γ) (fun i ↦ i.casesOn 0 (pr · + 1)) := by
  rintro (_ | i) hi
  · exact ⟨hx, rfl⟩
  · exact h i (Nat.lt_of_succ_lt_succ hi)

/-- The relation `R` is expressed by a formula. -/
def Expr (Y : ℕ → ZFSet.{u}) (R : Interp → Γ → α → Prop) : Prop :=
  ∃ Φ : (ℕ → ℕ) → ℕ → ℕ → Fm, ∀ (I : Interp) (G : Set ZFSet.{u}) (K : ZFSet.{u})
    (ρ : ℕ → ZFSet.{u}) (s : ℕ) (pr : ℕ → ℕ) (n : ℕ) (γ : Γ) (a : α), EnvAt Y I G K ρ s →
      Reads G ρ s γ pr → ρ n = zfNat (encode a) → (Fm.Holds G K (Φ pr n s) ρ ↔ R I γ a)

/-- The function `g` gives one of the reals of the sequence. -/
def IsReal (g : Γ → Set ℕ) : Prop := ∃ i < RealCtx.len Γ, RealCtx.get i = g

theorem IsReal.fst : IsReal fun γ : Set ℕ × Γ ↦ γ.1 := ⟨0, Nat.succ_pos _, rfl⟩

theorem IsReal.snd {g : Γ → Set ℕ} (h : IsReal g) : IsReal fun γ : Set ℕ × Γ ↦ g γ.2 := by
  obtain ⟨i, hi, rfl⟩ := h
  exact ⟨i + 1, Nat.succ_lt_succ hi, rfl⟩

/-- The formula which says that the entry `k` is the value of the `i`-th function at the
entry `n`. -/
def Fm.look (i n k s : ℕ) : Fm :=
  .ex (2 * i + 3 + s) (.and (.mem (n + 1) 0) (.ex 0 (.and (.mem (2 + s + 2) 0) (.mem (k + 2) 0))))

theorem EnvAt.holds_look (h : EnvAt Y I G K ρ s) {i n k a b : ℕ} (hn : ρ n = zfNat a)
    (hk : ρ k = zfNat b) : Fm.Holds G K (Fm.look i n k s) ρ ↔ b = primFun i a := by
  rw [← h.table i a b, ← hn, ← hk, ← h.omega]
  rfl

theorem EnvAt.exists_nat (h : EnvAt Y I G K ρ s) {P : ZFSet.{u} → Prop} :
    (∃ x ∈ ρ (2 + s), P x) ↔ ∃ n : ℕ, P (zfNat n) := by
  rw [h.omega]
  exact ⟨fun ⟨x, hx, h⟩ ↦ let ⟨n, hn⟩ := mem_omega_iff.mp hx; ⟨n, hn ▸ h⟩,
    fun ⟨n, h⟩ ↦ ⟨_, zfNat_mem_omega n, h⟩⟩

/-! ### Closure rules -/

namespace Expr

variable {R R' : Interp → Γ → α → Prop}

theorem not (h : Expr Y R) : Expr Y fun I γ a ↦ ¬ R I γ a := by
  obtain ⟨Φ, h⟩ := h
  exact ⟨fun pr n s ↦ .not (Φ pr n s), fun I G K ρ s pr n γ a h₁ h₂ h₃ ↦
    not_congr (h I G K ρ s pr n γ a h₁ h₂ h₃)⟩

theorem and (h : Expr Y R) (h' : Expr Y R') : Expr Y fun I γ a ↦ R I γ a ∧ R' I γ a := by
  obtain ⟨Φ, h⟩ := h
  obtain ⟨Φ', h'⟩ := h'
  exact ⟨fun pr n s ↦ .and (Φ pr n s) (Φ' pr n s), fun I G K ρ s pr n γ a h₁ h₂ h₃ ↦
    and_congr (h I G K ρ s pr n γ a h₁ h₂ h₃) (h' I G K ρ s pr n γ a h₁ h₂ h₃)⟩

theorem congr (h : Expr Y R) (e : ∀ I γ a, R I γ a ↔ R' I γ a) : Expr Y R' := by
  obtain rfl : R = R' := funext fun I ↦ funext fun γ ↦ funext fun a ↦ propext (e I γ a)
  exact h

theorem or (h : Expr Y R) (h' : Expr Y R') : Expr Y fun I γ a ↦ R I γ a ∨ R' I γ a :=
  (h.not.and h'.not).not.congr fun _ _ _ ↦ by tauto

theorem imp (h : Expr Y R) (h' : Expr Y R') : Expr Y fun I γ a ↦ R I γ a → R' I γ a :=
  (h.and h'.not).not.congr fun _ _ _ ↦ by tauto

theorem iff (h : Expr Y R) (h' : Expr Y R') : Expr Y fun I γ a ↦ (R I γ a ↔ R' I γ a) :=
  ((h.imp h').and (h'.imp h)).congr fun _ _ _ ↦ iff_iff_implies_and_implies.symm

/-- Substitution of a primitive recursive function. -/
theorem comp {R : Interp → Γ → β → Prop} (h : Expr Y R) {f : α → β} (hf : Primrec f) :
    Expr Y fun I γ a ↦ R I γ (f a) := by
  obtain ⟨Φ, h⟩ := h
  obtain ⟨i, hi⟩ := exists_primFun_eq (Nat.Primrec.pred.comp hf)
  have hi' (a : α) : primFun i (encode a) = encode (f a) := by rw [hi]; simp
  refine ⟨fun pr n s ↦ .ex (2 + s) (.and (Fm.look i (n + 1) 0 (s + 1)) (Φ (pr · + 1) 0 (s + 1))),
    fun I G K ρ s pr n γ a h₁ h₂ h₃ ↦ h₁.exists_nat.trans ?_⟩
  constructor
  · rintro ⟨k, h₄, h₅⟩
    obtain rfl := ((h₁.cons (zfNat k)).holds_look (n := n + 1) (k := 0) h₃ rfl).mp h₄
    exact (h I G K _ (s + 1) _ 0 γ (f a) (h₁.cons _) (h₂.cons _) (congrArg zfNat (hi' a))).mp h₅
  · intro h₄
    exact ⟨encode (f a), ((h₁.cons _).holds_look (n := n + 1) (k := 0) h₃ rfl).mpr (hi' a).symm,
      (h I G K _ (s + 1) _ 0 γ (f a) (h₁.cons _) (h₂.cons _) rfl).mpr h₄⟩

/-- Primitive recursive relations. -/
theorem prim {p : α → Prop} (hp : PrimrecPred p) : Expr Y fun (_ : Interp) (_ : Γ) a ↦ p a := by
  classical
  have h : Expr (Γ := Γ) Y fun (_ : Interp) _ (n : ℕ) ↦ n ≠ 0 := by
    refine ⟨fun _ n _ ↦ .ex n (.mem 0 (n + 1)), fun I G K ρ s pr n γ a h₁ h₂ h₃ ↦ ?_⟩
    change (∃ x ∈ ρ n, x ∈ ρ n) ↔ _
    rw [h₃]
    constructor
    · rintro ⟨x, hx, -⟩ rfl
      exact ZFSet.notMem_empty x hx
    · exact fun h ↦ ⟨zfNat 0, zfNat_mem_iff.mpr (Nat.pos_of_ne_zero h),
        zfNat_mem_iff.mpr (Nat.pos_of_ne_zero h)⟩
  refine (h.comp (f := fun a : α ↦ if p a then 1 else 0) (.ite hp (.const 1) (.const 0))).congr
    fun _ _ a ↦ ?_
  by_cases h : p a <;> simp [h]

/-- Quantification over natural numbers, and over countable types. -/
theorem ex {R : Interp → Γ → α → β → Prop} (h : Expr Y fun I γ (p : α × β) ↦ R I γ p.1 p.2) :
    Expr Y fun I γ a ↦ ∃ b, R I γ a b := by
  obtain ⟨Φ, h⟩ := h
  let g (m : ℕ) : ℕ := (decode (α := α × β) m).elim 0 fun p ↦
    if encode p = m then encode p.1 + 1 else 0
  have g0 {m : ℕ} (hd : decode (α := α × β) m = none) : g m = 0 := by
    change (decode (α := α × β) m).elim 0 _ = 0
    rw [hd, Option.elim_none]
  have g1 {m : ℕ} {p : α × β} (hd : decode m = some p) :
      g m = if encode p = m then encode p.1 + 1 else 0 := by
    change (decode (α := α × β) m).elim 0 _ = _
    rw [hd, Option.elim_some]
  have hg (m k : ℕ) : k + 1 = g m ↔ ∃ p : α × β, m = encode p ∧ k = encode p.1 := by
    constructor
    · intro h
      rcases hd : decode (α := α × β) m with _ | p
      · exact absurd (h.trans (g0 hd)) (Nat.succ_ne_zero _)
      · by_cases hp : encode p = m
        · exact ⟨p, hp.symm, Nat.succ_injective (h.trans ((g1 hd).trans (ite_eq_left hp)))⟩
        · exact absurd (h.trans ((g1 hd).trans (ite_eq_right hp))) (Nat.succ_ne_zero _)
    · rintro ⟨p, rfl, rfl⟩
      rw [g1 (encodek p), ite_eq_left rfl]
  have hf : Nat.Primrec g := by
    refine Primrec.nat_iff.mp ((Primrec.option_casesOn (o := fun m : ℕ ↦ decode (α := α × β) m)
      (f := fun _ ↦ 0) (g := fun m p ↦ if encode p = m then encode p.1 + 1 else 0) .decode
      (.const 0) (Primrec.ite (Primrec.eq.comp (Primrec.encode.comp .snd) .fst)
        (Primrec.succ.comp (Primrec.encode.comp (Primrec.fst.comp .snd))) (.const 0)).to₂).of_eq
        fun m ↦ ?_)
    rcases hd : decode (α := α × β) m with _ | p
    exacts [(g0 hd).symm, (g1 hd).symm]
  obtain ⟨i, hi⟩ := exists_primFun_eq hf
  obtain ⟨j, hj⟩ := exists_primFun_eq Nat.Primrec.succ
  refine ⟨fun pr n s ↦ .ex (2 + s) (.and (.ex (2 + (s + 1)) (.and (Fm.look i 1 0 (s + 2))
    (Fm.look j (n + 2) 0 (s + 2)))) (Φ (pr · + 1) 0 (s + 1))),
    fun I G K ρ s pr n γ a h₁ h₂ h₃ ↦ h₁.exists_nat.trans ?_⟩
  have key (m : ℕ) : Fm.Holds G K (.ex (2 + (s + 1)) (.and (Fm.look i 1 0 (s + 2))
      (Fm.look j (n + 2) 0 (s + 2)))) (envCons (zfNat m) ρ) ↔ ∃ b : β, m = encode (a, b) := by
    refine (h₁.cons _).exists_nat.trans ?_
    have h₅ (k : ℕ) : EnvAt Y I G K (envCons (zfNat k) (envCons (zfNat m) ρ)) (s + 2) :=
      (h₁.cons _).cons _
    have h₆ (k : ℕ) : Fm.Holds G K (.and (Fm.look i 1 0 (s + 2)) (Fm.look j (n + 2) 0 (s + 2)))
        (envCons (zfNat k) (envCons (zfNat m) ρ)) ↔
          k = g m ∧ k = encode a + 1 := by
      refine and_congr (((h₅ k).holds_look (n := 1) (k := 0) rfl rfl).trans (by rw [hi]))
        (((h₅ k).holds_look (n := n + 2) (k := 0) h₃ rfl).trans (by rw [hj]))
    simp only [h₆]
    constructor
    · rintro ⟨k, h₇, rfl⟩
      obtain ⟨⟨a', b⟩, rfl, h₈⟩ := (hg m _).mp h₇
      exact ⟨b, by rw [encode_injective h₈]⟩
    · rintro ⟨b, rfl⟩
      exact ⟨_, (hg _ _).mpr ⟨(a, b), rfl, rfl⟩, rfl⟩
  constructor
  · rintro ⟨m, h₄, h₅⟩
    obtain ⟨b, rfl⟩ := (key m).mp h₄
    exact ⟨b, (h I G K _ (s + 1) _ 0 γ (a, b) (h₁.cons _) (h₂.cons _) rfl).mp h₅⟩
  · rintro ⟨b, hb⟩
    exact ⟨_, (key _).mpr ⟨b, rfl⟩,
      (h I G K _ (s + 1) _ 0 γ (a, b) (h₁.cons _) (h₂.cons _) rfl).mpr hb⟩

theorem all {R : Interp → Γ → α → β → Prop} (h : Expr Y fun I γ (p : α × β) ↦ R I γ p.1 p.2) :
    Expr Y fun I γ a ↦ ∀ b, R I γ a b :=
  (ex (R := fun I γ a b ↦ ¬ R I γ a b) h.not).not.congr fun _ _ _ ↦ not_exists_not

/-- Membership of numbers in reals. -/
theorem mem {f : α → ℕ} (hf : Primrec f) {g : Γ → Set ℕ} (hg : IsReal g) :
    Expr Y fun _ γ a ↦ f a ∈ g γ := by
  obtain ⟨i, hi, rfl⟩ := hg
  have h : Expr (Γ := Γ) Y fun (_ : Interp) γ (n : ℕ) ↦ n ∈ RealCtx.get i γ := by
    refine ⟨fun pr n _ ↦ .val n (pr i), fun I G K ρ s pr n γ a h₁ h₂ h₃ ↦ ?_⟩
    beta_reduce
    rw [← (h₂ i hi).2]
    change (∃ r ∈ G, ZFSet.pair (ρ n) r ∈ _) ↔ _
    rw [h₃]
    rfl
  exact h.comp hf

/-- Membership of numbers in the parameter of the stage. -/
theorem memPar {f : α → ℕ} (hf : Primrec f) : Expr Y fun I (_ : Γ) a ↦ f a ∈ I.par := by
  have h : Expr (Γ := Γ) Y fun I _ (n : ℕ) ↦ n ∈ I.par := by
    refine ⟨fun pr n s ↦ .val n (1 + s), fun I G K ρ s pr n γ a h₁ h₂ h₃ ↦ ?_⟩
    beta_reduce
    rw [← h₁.par]
    change (∃ r ∈ G, ZFSet.pair (ρ n) r ∈ _) ↔ _
    rw [h₃]
    rfl
  exact h.comp hf

/-- Membership of reals in the distinguished set. -/
theorem dist {g : Γ → Set ℕ} (hg : IsReal g) : Expr Y fun I γ (_ : α) ↦ g γ ∈ I.dist := by
  obtain ⟨i, hi, rfl⟩ := hg
  refine ⟨fun pr _ _ ↦ .dist (pr i), fun I G K ρ s pr n γ a h₁ h₂ h₃ ↦ ?_⟩
  beta_reduce
  rw [← (h₂ i hi).2]
  exact h₁.dist _ (h₂ i hi).1

/-- Quantification over the reals of the model. -/
theorem exReal {R : Interp → Γ → α → Set ℕ → Prop}
    (h : Expr Y fun I (γ : Set ℕ × Γ) a ↦ R I γ.2 a γ.1) :
    Expr Y fun I γ a ↦ ∃ x ∈ I.reals, R I γ a x := by
  obtain ⟨Φ, h⟩ := h
  refine ⟨fun pr n s ↦ .ex s (Φ (fun i ↦ i.casesOn 0 (pr · + 1)) (n + 1) (s + 1)),
    fun I G K ρ s pr n γ a h₁ h₂ h₃ ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨x, hx, h₄⟩
    exact ⟨_, h₁.sub x hx, (h I G K _ (s + 1) _ (n + 1) _ a (h₁.cons x) (h₂.real hx) h₃).mp h₄⟩
  · rintro ⟨y, hy, h₄⟩
    obtain ⟨x, hx, rfl⟩ := h₁.sur y hy
    exact ⟨x, hx, (h I G K _ (s + 1) _ (n + 1) _ a (h₁.cons x) (h₂.real hx) h₃).mpr h₄⟩

theorem allReal {R : Interp → Γ → α → Set ℕ → Prop}
    (h : Expr Y fun I (γ : Set ℕ × Γ) a ↦ R I γ.2 a γ.1) :
    Expr Y fun I γ a ↦ ∀ x ∈ I.reals, R I γ a x :=
  (exReal (R := fun I γ a x ↦ ¬ R I γ a x) h.not).not.congr fun _ _ _ ↦ by simp

/-- Membership of definable sets of numbers in the distinguished set. -/
theorem setDist {R : Interp → Γ → α → ℕ → Prop}
    (h : Expr Y fun I γ (p : α × ℕ) ↦ R I γ p.1 p.2) :
    Expr Y fun I γ a ↦ {k | R I γ a k} ∈ I.dist := by
  obtain ⟨Φ, h⟩ := h
  have h' : Expr Y fun I (γ : Set ℕ × Γ) (p : α × ℕ) ↦ R I γ.2 p.1 p.2 :=
    ⟨fun pr n s ↦ Φ (fun i ↦ pr (i + 1)) n s, fun I G K ρ s pr n γ p h₁ h₂ h₃ ↦
      h I G K ρ s _ n γ.2 p h₁ (fun i hi ↦ h₂ (i + 1) (Nat.succ_lt_succ hi)) h₃⟩
  refine (exReal (R := fun I γ a x ↦ x ∈ I.dist ∧ ∀ k, k ∈ x ↔ R I γ a k)
    ((dist .fst).and (all ((mem .snd .fst).iff h')))).congr fun I γ a ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨x, -, hx, e⟩
    exact (Set.ext e : x = {k | R I γ a k}) ▸ hx
  · exact ⟨_, I.distSub h, h, fun _ ↦ Iff.rfl⟩

/-- Membership of reals in the fixed sets. -/
theorem ground (j : ℕ) {g : Γ → Set ℕ} (hg : IsReal g) (hY : ∀ z ∈ Y j, z ⊆ ZFSet.omega) :
    Expr Y fun _ γ (_ : α) ↦ PartitionTight.natSet (g γ) ∈ Y j := by
  obtain ⟨i, hi, rfl⟩ := hg
  refine ⟨fun pr _ s ↦ .ex (2 * j + 4 + s) (.all (2 + (s + 1)) (.and (.imp (.mem 0 1)
    (.val 0 (pr i + 2))) (.imp (.val 0 (pr i + 2)) (.mem 0 1)))),
    fun I G K ρ s pr n γ a h₁ h₂ h₃ ↦ ?_⟩
  beta_reduce
  rw [← (h₂ i hi).2]
  have key (z : ZFSet.{u}) : Fm.Holds G K (.all (2 + (s + 1)) (.and (.imp (.mem 0 1)
      (.val 0 (pr i + 2))) (.imp (.val 0 (pr i + 2)) (.mem 0 1)))) (envCons z ρ) ↔
        ∀ k : ℕ, zfNat k ∈ z ↔ k ∈ valSet G (ρ (pr i)) := by
    simp only [Fm.holds_all, Fm.holds_and, Fm.holds_imp, ← iff_iff_implies_and_implies]
    change (∀ x ∈ ρ (2 + s), x ∈ z ↔ ∃ r ∈ G, ZFSet.pair x r ∈ ρ (pr i)) ↔ _
    rw [h₁.omega]
    exact ⟨fun h k ↦ h _ (zfNat_mem_omega k), fun h x hx ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hx
      exact h k⟩
  change (∃ z ∈ ρ (2 * j + 4 + s), _) ↔ _
  simp only [key, h₁.set]
  constructor
  · rintro ⟨z, hz, h⟩
    obtain ⟨S, rfl⟩ := PartitionTight.exists_natSet (hY z hz)
    exact (Set.ext fun k ↦ PartitionTight.zfNat_mem_natSet.symm.trans (h k) :
      S = valSet G (ρ (pr i))) ▸ hz
  · exact fun h ↦ ⟨_, h, fun k ↦ PartitionTight.zfNat_mem_natSet⟩

/-! ### Sentences -/

/-- **A property which is expressed by a formula gives a formula for the stages.** -/
theorem exists_fm {S : Interp → Prop} (h : Expr Y fun I (_ : Unit) (_ : Unit) ↦ S I) :
    ∃ φ : Fm, ∀ (I : Interp) (G : Set ZFSet.{u}) (K X c : ZFSet.{u}) (π : ℕ → ZFSet.{u}),
      IsParams Y π → (∀ a ∈ X, valSet G a ∈ I.reals) → (∀ x ∈ I.reals, ∃ a ∈ X, valSet G a = x) →
        (∀ a ∈ X, (∃ r ∈ G, ZFSet.pair a r ∈ K) ↔ valSet G a ∈ I.dist) → valSet G c = I.par →
          (Fm.Holds G K φ (envCons X (envCons c (envCons ZFSet.omega π))) ↔ S I) := by
  obtain ⟨Φ, h⟩ := h
  refine ⟨.ex 2 (.and (.not (.ex 0 (.mem 0 1))) (Φ id 0 1)),
    fun I G K X c π hπ h₁ h₂ h₃ h₄ ↦ ?_⟩
  have hE : EnvAt Y I G K (envCons X (envCons c (envCons ZFSet.omega π))) 0 :=
    ⟨h₁, h₂, h₃, h₄, rfl, fun i ↦ (hπ i).1, fun i ↦ (hπ i).2⟩
  refine hE.exists_nat.trans ?_
  have h₅ (n : ℕ) : Fm.Holds G K (.not (.ex 0 (.mem 0 1)))
      (envCons (zfNat n) (envCons X (envCons c (envCons ZFSet.omega π)))) ↔ n = 0 := by
    change (¬ ∃ x ∈ zfNat n, x ∈ zfNat n) ↔ _
    constructor
    · exact fun h ↦ by_contra fun hn ↦ h ⟨zfNat 0, zfNat_mem_iff.mpr (Nat.pos_of_ne_zero hn),
        zfNat_mem_iff.mpr (Nat.pos_of_ne_zero hn)⟩
    · rintro rfl ⟨x, hx, -⟩
      exact ZFSet.notMem_empty x hx
  constructor
  · rintro ⟨n, h₆, h₇⟩
    obtain rfl := (h₅ n).mp h₆
    exact (h I G K _ 1 id 0 () () (hE.cons _) (fun _ hi ↦ (Nat.not_lt_zero _ hi).elim) rfl).mp h₇
  · exact fun h₆ ↦ ⟨0, (h₅ 0).mpr rfl,
      (h I G K _ 1 id 0 () () (hE.cons _) (fun _ hi ↦ (Nat.not_lt_zero _ hi).elim) rfl).mpr h₆⟩

end Expr

end TopologyByExample.Forcing.EightModels
