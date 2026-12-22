/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Supply
import TopologyByExample.Forcing.RandomGuess.Merge
import TopologyByExample.Forcing.RandomGuess.System
import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.CreatureQSet.Primitive
import all TopologyByExample.Forcing.Examples.PFADefs

/-!
# Enumerations of a submodel in a larger one

For the fusion we need a sequence of all sets of natural numbers in a countable submodel `N`, a
sequence of all tables in `N` of names of sequences of tests, and an increasing sequence of finite
sets with union `N ∩ ω₁`. These sequences belong to the model, and hence to a larger countable
submodel. We show that the relation of being a good step is arithmetical over the reals of a
submodel which contains such sequences.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MeasuredQSet

open TransitiveModel PartitionForcing PartitionForcing.Different PartitionTight Encodable
open ProperIteration CreatureQSet CreatureQSet.Params PointKept RandomKept
open RandomGuess hiding Table Le

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y H θ N B Ba Bk f fa fk δ : ZFSet.{u}} {l : ℕ → ℕ} {a K : ℕ → ZFSet.{u}}

/-- The sets of natural numbers in a sequence are arithmetical. -/
theorem Family.ar_nat (hN : ArithModel V θ N) {s : ℕ → ZFSet.{u}} (h : Family N B f s) :
    Ar (reals N) fun p : ℕ × ℕ ↦ zfNat p.2 ∈ s p.1 := by
  have hne := hN.nonempty
  have hω := hN.omega
  have h𝒩 := hN.arithClosed
  have hf := h.mem
  have hB := h.set
  obtain ⟨φ, hφ, hφi⟩ := exists_rel_model hN (R := fun n k i ↦ encode (k, i) = n) (by arith h𝒩)
  have h1 := ar_mem (hN.real (R := fun n ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
    ZFSet.pair n (ZFSet.pair k i) ∈ φ ∧ ∃ S ∈ B, ZFSet.pair k S ∈ f ∧ i ∈ S) (by bdef hne))
  refine (h1.comp h𝒩 Primrec.encode).of_iff fun ⟨k, i⟩ ↦ ?_
  constructor
  · rintro ⟨k', hk, i', hi, h2, h3⟩
    obtain ⟨k', rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective ((hφi _ _ _).mp h2))
    exact (h.exists_iff (R := fun S ↦ zfNat i' ∈ S)).mp h3
  · exact fun h2 ↦ ⟨_, zfNat_mem_omega k, _, zfNat_mem_omega i, (hφi _ _ _).mpr rfl,
      (h.exists_iff (R := fun S ↦ zfNat i ∈ S)).mpr h2⟩

/-- The formula for good steps. The numbers are given by a code. -/
def GoodB (E : Env.{u}) (φ ψ f fa fk Ba Bk q : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, ∃ x ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.omega.{u},
    ZFSet.pair q (ZFSet.pair n k) ∈ φ ∧ ZFSet.pair q (ZFSet.pair x y) ∈ ψ ∧
      ∃ S ∈ E.C, ∃ S' ∈ E.C, ∃ b ∈ Ba, ∃ G ∈ Bk, ZFSet.pair x S ∈ f ∧ ZFSet.pair y S' ∈ f ∧
        ZFSet.pair n b ∈ fa ∧ ZFSet.pair n G ∈ fk ∧ E.IsStep S b n k S' ∧ DecNat E S' G

/-- The formula for good steps can be used in submodels. -/
theorem bdef_good {E : Env.{u}} {φ ψ : ZFSet.{u}} (h : E.In {x | x ∈ N}) (hne : ∃ a, a ∈ N)
    (hφ : φ ∈ N) (hψ : ψ ∈ N) (hf : f ∈ N) (hfa : fa ∈ N) (hfk : fk ∈ N) (hBa : Ba ∈ N)
    (hBk : Bk ∈ N) : BDef N fun ρ ↦ GoodB E φ ψ f fa fk Ba Bk (ρ 0) := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16⟩ := h
  simp only [Set.mem_ofPred_eq] at *
  unfold GoodB Env.IsStep DecNat Env.IsCone Env.BigFrom Env.Snoc Env.Right
  bdef hne

/-- **Good steps are arithmetical.** -/
theorem ar_goodStep (h : Setting D V T Y H θ N l) (ha : Family N Ba fa a)
    (hB : powersetIn V Seqs.{u} ∈ N) (has : ∀ n, a n ⊆ aleph1In M) (hK : Family N Bk fk K)
    {X : ℕ → Set ℕ}
    (hX : Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ X p.1) :
    Ar (reals N) fun p : ℕ × ℕ × ℕ × ℕ ↦ GoodStep D V T Y a K p.1 p.2.1 (codeTree (X p.2.2.1))
      (codeTree (X p.2.2.2)) (codeNew (X p.2.2.2)) := by
  have hN := h.model
  have hne := hN.nonempty
  have hω := hN.omega
  have h𝒩 := hN.arithClosed
  have hF := seqs_mem hN
  have hFV : Seqs.{u} ∈ V := hN.model.trans hF
  have hXt : Ar (reals N) fun p : ℕ × List ℕ ↦ codeTree (X p.1) p.2 :=
    hX.comp h𝒩 (f := fun p : ℕ × List ℕ ↦ (p.1, Nat.pair 0 (encode p.2)))
      (by have := Primrec₂.natPair; arith h𝒩 [this])
  have hXV (i : ℕ) : tset (codeTree (X i)) ∈ V := hN.model.trans (tset_mem hN
    (hXt.comp h𝒩 (f := fun u : List ℕ ↦ (i, u)) (by arith h𝒩)))
  have hsub (i : ℕ) : tset (codeTree (X i)) ∈ powersetIn V Seqs.{u} :=
    (mem_powersetIn hFV).mpr ⟨hXV i, tset_sub _⟩
  obtain ⟨f, hf⟩ := exists_family hN hXt hB hsub
  have h1 := hf.ar_val hN hK hB fun i v hv ↦ (mem_powersetIn hFV).mpr
    ⟨cone_mem (hXV i) (trans (hXV i) hv), fun _ h ↦ tset_sub _ (cone_sub h)⟩
  obtain ⟨φ, hφ, hφi⟩ := exists_rel_model hN (R := fun p n k ↦ ∃ y : ℕ × ℕ,
    encode (n, k, y) = p) (by arith h𝒩)
  obtain ⟨ψ, hψ, hψi⟩ := exists_rel_model hN (R := fun p x y ↦ ∃ n k : ℕ,
    encode (n, k, x, y) = p) (by arith h𝒩)
  have h2 := (ar_mem (hN.real (R := GoodB _ φ ψ f fa fk Ba Bk) 
    (bdef_good h.env hne hφ hψ hf.mem ha.mem hK.mem ha.set hK.set))).comp
    h𝒩 (f := fun p : ℕ × ℕ × ℕ × ℕ ↦ encode p) Primrec.encode
  have h1' := h1.comp h𝒩 (f := fun p : (ℕ × ℕ) × List ℕ × ℕ × Test ↦
    (p.1, p.2.1, p.2.2.1, encode p.2.2.2)) (by
      arith h𝒩 [Primrec.encode])
  obtain ⟨A₁, hA₁, h1i⟩ : ∃ A : (ℕ × ℕ) × List ℕ × ℕ × Test → Prop, Ar (reals N) A ∧ ∀ n y u m t,
      Val (K n) (tset (codeTree (X y))) u m (encode t) ↔ A ((n, y), u, m, t) :=
    ⟨_, h1', fun _ _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨A₂, hA₂, h2i⟩ : ∃ A : ℕ × ℕ × ℕ × ℕ → Prop, Ar (reals N) A ∧ ∀ n k x y,
      (tset (codeTree (X x)) ∈ D.conds V T Y ∧ tset (codeTree (X y)) ∈ D.conds V T Y ∧
        D.Step T Y (tset (codeTree (X x))) (a n) n k (tset (codeTree (X y))) ∧
        ∀ m, ∃ e, DecidesVal (tset (codeTree (X y))) (K n) m e) ↔ A (n, k, x, y) := by
    refine ⟨_, h2, fun n k x y ↦ ?_⟩
    have hs {S S' : ZFSet.{u}} (hS : S ∈ D.conds V T Y) (hS' : S' ∈ D.conds V T Y) :
        ((env D V T Y H).IsStep S (a n) (zfNat n) (zfNat k) S' ∧
          DecNat (env D V T Y H) S' (K n)) ↔
          D.Step T Y S (a n) n k S' ∧ ∀ m, ∃ e, DecidesVal S' (K n) m e := by
      obtain ⟨h1, h2⟩ := (mem_conds_of_valid h.sub h.valid).mp hS'
      exact and_congr (isStep_iff ((mem_conds_of_valid h.sub h.valid).mp hS).2 h2 h1 (has n)
        h.nats_mem) (decNat_iff h.sub h.valid hS')
    constructor
    · rintro ⟨h3, h4, h5⟩
      exact ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega k, _, zfNat_mem_omega x, _,
        zfNat_mem_omega y, (hφi _ _ _).mpr ⟨_, rfl⟩, (hψi _ _ _).mpr ⟨_, _, rfl⟩, _, h3, _, h4,
        _, ha.val n, _, hK.val n, (hf.iff _ _).mpr rfl, (hf.iff _ _).mpr rfl, (ha.iff _ _).mpr rfl,
        (hK.iff _ _).mpr rfl, (hs h3 h4).mpr h5⟩
    · rintro ⟨n', hn, k', hk, x', hx, y', hy, h3, h4, S, hS, S', hS', b, -, G, -, h5, h6, h7, h8,
        h9⟩
      obtain ⟨n', rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨k', rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨x', rfl⟩ := mem_omega_iff.mp hx
      obtain ⟨y', rfl⟩ := mem_omega_iff.mp hy
      obtain ⟨_, h3⟩ := (hφi _ _ _).mp h3
      obtain ⟨_, _, h4⟩ := (hψi _ _ _).mp h4
      have h3 := encode_injective h3
      have h4 := encode_injective h4
      simp only [Prod.mk.injEq] at h3 h4
      obtain ⟨rfl, rfl, -⟩ := h3
      obtain ⟨-, -, rfl, rfl⟩ := h4
      obtain rfl := (hf.iff _ _).mp h5
      obtain rfl := (hf.iff _ _).mp h6
      obtain rfl := (ha.iff _ _).mp h7
      obtain rfl := (hK.iff _ _).mp h8
      exact ⟨hS, hS', (hs hS hS').mp h9⟩
  obtain ⟨A₃, hA₃, h3i⟩ : ∃ A : ℕ × List ℕ × ℕ × Test → Prop, Ar (reals N) A ∧ ∀ y u m t,
      codeNew (X y) u m t ↔ A (y, u, m, t) := ⟨_, ar_codeNew h𝒩 hX, fun _ _ _ _ ↦ Iff.rfl⟩
  have : Ar (reals N) fun p : ℕ × ℕ × ℕ × ℕ ↦ A₂ p ∧ ∀ (u : List ℕ) (m : ℕ) (t : Test),
      (A₃ (p.2.2.2, u, m, t) → A₁ ((p.1, p.2.2.2), u, m, t)) ∧
        (A₁ ((p.1, p.2.2.2), u, m, t) → A₃ (p.2.2.2, u, m, t)) := by
    arith h𝒩 [hA₁, hA₂, hA₃]
  refine this.of_iff fun ⟨n, k, x, y⟩ ↦ ?_
  constructor
  · rintro ⟨h3, h4⟩
    obtain ⟨h5, h6, h7, h8⟩ := (h2i n k x y).mpr h3
    exact ⟨h5, h6, h7, h8, fun u m t ↦ ((h3i y u m t).trans ⟨(h4 u m t).1, (h4 u m t).2⟩).trans
      (h1i n y u m _).symm⟩
  · intro h3
    refine ⟨(h2i n k x y).mp ⟨h3.cond₀, h3.cond, h3.step, h3.dec⟩, fun u m t ↦ ?_⟩
    have h4 := ((h3i y u m t).symm.trans (h3.iff u m t)).trans (h1i n y u m _)
    exact ⟨h4.mp, h4.mpr⟩

/-! ### Dense sets -/

/-- The table in which all values are the empty test. The conditions which decide the values are
those below members of `X`. -/
noncomputable def denseRow (P : ForcingPoset V) (X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p q ↦ (∃ d ∈ X, ZFSet.pair p d ∈ P.le) ∧
    ∃ m ∈ ZFSet.omega.{u}, q = ZFSet.pair m (zfNat (encode (([], []) : Test)))) P.P
      (ZFSet.prod ZFSet.omega ZFSet.omega)

/-- The members of the table. -/
theorem mem_denseRow {P : ForcingPoset V} {X p x b : ZFSet.{u}} :
    ZFSet.pair p (ZFSet.pair x b) ∈ denseRow P X ↔ (∃ d ∈ X, P.Le p d) ∧ x ∈ ZFSet.omega ∧
      b = zfNat (encode (([], []) : Test)) := by
  refine pair_mem_pairSep.trans ⟨?_, ?_⟩
  · rintro ⟨-, -, h, m, hm, he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h, hm, rfl⟩
  · rintro ⟨⟨d, hd, h⟩, hm, rfl⟩
    exact ⟨h.mem_left, ZFSet.pair_mem_prod.mpr ⟨hm, zfNat_mem_omega _⟩, ⟨d, hd, h⟩, _, hm, rfl⟩

/-- Dense sets give tables of names of tests. -/
theorem isRow_denseRow {P : ForcingPoset V} {X : ZFSet.{u}}
    (hX : ∀ p ∈ P.P, ∃ d ∈ X, P.Le d p) : IsRow P 0 (denseRow P X) := by
  have hc : zfNat.{u} (encode (([], []) : Test)) ∈ testCodes.{u} :=
    zfNat_mem_natSet.mpr ⟨_, rfl⟩
  refine ⟨fun z hz ↦ ?_, fun {p q x} hq hp ↦ ?_, fun h1 h2 ↦ ?_, fun {p x a} h ↦ ?_,
    fun p hp x hx ↦ ?_⟩
  · obtain ⟨p, hp, q, -, rfl, -, m, hm, rfl⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hm, hc⟩⟩
  · obtain ⟨-, hx, ⟨d, hd, hd'⟩, m, hm, rfl⟩ := pair_mem_pairSep.mp hp
    exact mem_denseRow.mpr ⟨⟨d, hd, hq.trans hd'⟩, hm, rfl⟩
  · exact (mem_denseRow.mp h1).2.2.trans (mem_denseRow.mp h2).2.2.symm
  · obtain ⟨-, hx, rfl⟩ := mem_denseRow.mp h
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hx
    exact mem_rate.mpr (small_empty 0 m)
  · obtain ⟨d, hd, h⟩ := hX p hp
    exact ⟨d, _, h, mem_denseRow.mpr ⟨⟨d, hd, .refl h.mem_left⟩, hx, rfl⟩⟩

/-- The table of a dense set in the submodel belongs to the submodel. -/
theorem denseRow_mem (hN : ArithModel V θ N) {P : ForcingPoset V} (hP : P.P ∈ N) (hle : P.le ∈ N)
    {X : ZFSet.{u}} (hX : X ∈ N) : denseRow P X ∈ N := by
  have hne := hN.nonempty
  have hω := hN.omega
  have hc := hN.nat (encode (([], []) : Test))
  have hωω := prod_mem_submodel hN.model hω hω
  refine Eq.mp (congrArg (· ∈ N) (ZFSet.ext fun z ↦ ?_)) (sep_mem_model hN.model
    (prod_mem_submodel hN.model hP hωω) (R := fun z ↦ ∃ p ∈ P.P,
      ∃ q ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega, z = ZFSet.pair p q ∧
        (∃ d ∈ X, ZFSet.pair p d ∈ P.le) ∧ ∃ m ∈ ZFSet.omega.{u},
          q = ZFSet.pair m (zfNat (encode (([], []) : Test)))) (by bdef hne))
  rw [ZFSet.mem_sep, denseRow, ZFSet.mem_pairSep]
  exact ⟨And.right, fun h ↦ ⟨by
    obtain ⟨p, hp, q, hq, rfl, -⟩ := h
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩, h⟩⟩

/-! ### Enumerations -/

/-- The set of all tables in `N` of names of sequences of tests. -/
theorem exists_rows {P : ForcingPoset V} (hN : N ∈ V) :
    ∃ 𝒯 ∈ V, ∀ G, G ∈ 𝒯 ↔ G ∈ N ∧ ∃ e, IsRow P e G := by
  have hC : testCodes.{u} ∈ V := testCodes_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := P.P_mem
  have hle := P.le_mem
  have hR := rates_mem V
  have hJ := prod_mem hP (prod_mem hω hC)
  refine ⟨_, sep_mem_of_definable (P := fun G ↦ ∃ ρ ∈ rates.{u}, TableB P.P P.le
    (ZFSet.prod P.P (ZFSet.prod ZFSet.omega testCodes)) ZFSet.omega testCodes ρ G)
      (by unfold TableB; zfdef) hN, fun G ↦ ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ?_)⟩
  constructor
  · rintro ⟨ρ, hρ, h⟩
    obtain ⟨e, rfl⟩ := mem_rates.mp hρ
    exact ⟨e, tableB_iff.mp h⟩
  · rintro ⟨e, h⟩
    exact ⟨_, mem_rates.mpr ⟨e, rfl⟩, tableB_iff.mpr h⟩

/-- The first members of a sequence. -/
noncomputable def firsts (E : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => ∅
  | n + 1 => insert (E n) (firsts E n)

/-- The members of the set of the first members of a sequence. -/
theorem mem_firsts {E : ℕ → ZFSet.{u}} {n : ℕ} {x : ZFSet.{u}} :
    x ∈ firsts E n ↔ ∃ i < n, x = E i := by
  induction n with
  | zero => simp [firsts]
  | succ n ih =>
    rw [firsts, ZFSet.mem_insert_iff, ih]
    constructor
    · rintro (rfl | ⟨i, hi, rfl⟩)
      exacts [⟨n, by omega, rfl⟩, ⟨i, by omega, rfl⟩]
    · rintro ⟨i, hi, rfl⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
      exacts [.inr ⟨i, hi, rfl⟩, .inl rfl]

/-- There are finitely many first members. -/
theorem finite_firsts (E : ℕ → ZFSet.{u}) (n : ℕ) : {x | x ∈ firsts E n}.Finite :=
  ((Set.finite_lt_nat n).image E).subset fun _ hx ↦ by
    obtain ⟨i, hi, rfl⟩ := mem_firsts.mp hx
    exact ⟨i, hi, rfl⟩

/-- The enumerations of the submodel `N` in the larger submodel `N'`. The sets `a n` are finite and
their union is `δ`, the sequence `K` contains all tables in `N` of names of sequences of tests, and
the sequence `X` contains all sets of natural numbers in `N`. -/
structure Enums (P : ForcingPoset V) (Ω N N' δ : ZFSet.{u}) (a K : ℕ → ZFSet.{u}) (e : ℕ → ℕ)
    (X : ℕ → Set ℕ) : Prop where
  data : RowData P Ω N a K e
  fam_a : ∃ B f, Family N' B f a
  fam_K : ∃ B f, Family N' B f K
  cover : ∀ α ∈ δ, ∃ n₀, ∀ n ≥ n₀, α ∈ a n
  sub_δ : ∀ n, a n ⊆ δ
  rows : ∀ G ∈ N, ∀ e, IsRow P e G → ∃ n, K n = G
  ar_X : Ar (reals N') fun p : ℕ × ℕ ↦ p.2 ∈ X p.1
  real : ∀ i, X i ∈ reals N
  all : ∀ Z ∈ reals N, ∃ i, X i = Z

/-- The order of the poset belongs to the submodel. -/
theorem le_mem_model (h : Setting D V T Y H θ N l) :
    (D.poset h.sub h.T_mem h.Y_mem).le ∈ N := by
  have hN := h.model
  have hne := hN.nonempty
  have hP : D.conds V T Y ∈ N := h.env.C
  refine Eq.mp (congrArg (· ∈ N) (ZFSet.ext fun z ↦ ?_)) (sep_mem_model hN.model
    (prod_mem_submodel hN.model hP hP) (R := fun z ↦ ∃ p ∈ D.conds V T Y, ∃ q ∈ D.conds V T Y,
      z = ZFSet.pair p q ∧ ∀ x ∈ p, x ∈ q) (by bdef hne))
  rw [ZFSet.mem_sep]
  refine Iff.trans ⟨And.right, fun h ↦ ⟨?_, h⟩⟩ ZFSet.mem_pairSep.symm
  obtain ⟨p, hp, q, hq, rfl, -⟩ := h
  exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩

/-- Sequences of finite subsets of a countable set in the submodel. -/
private theorem exists_firsts (h : Setting D V T Y H θ N l) (hδ : δ ∈ aleph1In V)
    (hδN : ∀ x ∈ aleph1In V, x ∈ N ↔ x ∈ δ) : ∃ f ∈ V, ∃ E : ℕ → ZFSet.{u},
      (∀ i, E i ∈ δ) ∧ (∀ α ∈ δ, ∃ i, E i = α) ∧ (∀ n, firsts E n ∈ N) ∧
        ∀ (n : ℕ) y, ZFSet.pair (zfNat n) y ∈ f ↔ y = firsts E n := by
  have hN := h.model
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hVt {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ V := hN.model.trans hx
  have hΩ := aleph1In_mem (M := V)
  have hδV : δ ∈ V := trans hΩ hδ
  have hδΩ : δ ⊆ aleph1In V := isOrdinal_aleph1In.isTransitive.subset_of_mem hδ
  have h0 : ∅ ∈ δ := (hδN _ (isOrdinal_aleph1In.isTransitive.mem_trans ZFSet.omega_zero
    omega_mem_aleph1In)).mp h.env.empty
  obtain ⟨e, he, E, hE, h1, h1s⟩ := exists_enum hδV (isCountableIn_of_mem_aleph1In hδ) h0
  have hsub (n : ℕ) : firsts E n ⊆ δ := fun x hx ↦ by
    obtain ⟨i, -, rfl⟩ := mem_firsts.mp hx
    exact hE i
  have haN (n : ℕ) : firsts E n ∈ N := by
    induction n with
    | zero => exact h.env.empty
    | succ n ih =>
      exact elemSubmodel_insert_mem hN.model.mem hN.model.regular hN.model.omega
        hN.model.elem.2.2 ((hδN _ (hδΩ (hE n))).mpr (hE n)) ih
  have hPδ := powersetIn_mem hδV
  refine ⟨ZFSet.pairSep (fun n y ↦ ∀ α ∈ δ, (α ∈ y → ∃ i ∈ n, ZFSet.pair i α ∈ e) ∧
    ((∃ i ∈ n, ZFSet.pair i α ∈ e) → α ∈ y)) ZFSet.omega (powersetIn V δ),
    pairSep_mem (by zfdef) hω hPδ, E, hE, fun α hα ↦ ?_, haN, fun n y ↦ ?_⟩
  · obtain ⟨i, -, hi⟩ := h1s α hα 0
    exact ⟨i, hi⟩
  have hk (α : ZFSet.{u}) : (∃ i ∈ zfNat.{u} n, ZFSet.pair i α ∈ e) ↔ α ∈ firsts E n := by
    rw [mem_firsts]
    constructor
    · rintro ⟨i, hi, hα⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hi
        (zfNat_mem_omega n))
      exact ⟨i, zfNat_mem_iff.mp hi, (h1 _ _).mp hα⟩
    · rintro ⟨i, hi, rfl⟩
      exact ⟨_, zfNat_mem_iff.mpr hi, (h1 _ _).mpr rfl⟩
  simp only [pair_mem_pairSep, hk, mem_powersetIn hδV]
  constructor
  · rintro ⟨-, ⟨-, h2⟩, h3⟩
    exact ZFSet.ext fun α ↦ ⟨fun hα ↦ (h3 α (h2 hα)).1 hα, fun hα ↦ (h3 α (hsub n hα)).2 hα⟩
  · rintro rfl
    exact ⟨zfNat_mem_omega n, ⟨hVt (haN n), hsub n⟩, fun _ _ ↦ ⟨id, id⟩⟩

/-- **Enumerations of the submodel exist in a larger submodel.** -/
theorem exists_enums (h : Setting D V T Y H θ N l) (hδ : δ ∈ aleph1In V)
    (hδN : ∀ x ∈ aleph1In V, x ∈ N ↔ x ∈ δ) {Z₀ : Set ℕ} (hZ : Z₀ ∈ reals N)
    {xs : List ZFSet.{u}} (hxs : ∀ x ∈ xs, x ∈ V) :
    ∃ θ' N', Setting D V T Y H θ' N' l ∧ (∀ x ∈ xs, x ∈ N') ∧ powersetIn V Seqs.{u} ∈ N' ∧
      ∃ a K e X, X 0 = Z₀ ∧
        Enums (D.poset h.sub h.T_mem h.Y_mem) (aleph1In M) N N' δ a K e X := by
  classical
  have hN := h.model
  have hNV : N ∈ V := hN.model.elem.1
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hVt {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ V := hN.model.trans hx
  have hδV : δ ∈ V := trans aleph1In_mem hδ
  have hδΩ : δ ⊆ aleph1In V := isOrdinal_aleph1In.isTransitive.subset_of_mem hδ
  obtain ⟨fa, hfa, E₁, hE₁, h1s, haN, hfai⟩ := exists_firsts h hδ hδN
  have hsub (n : ℕ) : firsts E₁ n ⊆ δ := fun x hx ↦ by
    obtain ⟨i, -, rfl⟩ := mem_firsts.mp hx
    exact hE₁ i
  have hPδ := powersetIn_mem hδV
  -- the tables
  obtain ⟨𝒯, h𝒯, h𝒯i⟩ := exists_rows (P := D.poset h.sub h.T_mem h.Y_mem) hNV
  have hP : (D.poset h.sub h.T_mem h.Y_mem).P ∈ N := h.env.C
  have hG₀ : denseRow (D.poset h.sub h.T_mem h.Y_mem) (D.poset h.sub h.T_mem h.Y_mem).P ∈ 𝒯 :=
    (h𝒯i _).mpr ⟨denseRow_mem hN hP (le_mem_model h) hP, 0,
      isRow_denseRow fun p hp ↦ ⟨p, hp, .refl hp⟩⟩
  obtain ⟨e₂, he₂, K, hK, h2i, h2s⟩ := exists_enum h𝒯 (isCountableIn_of_subset h𝒯 hNV
    (fun G hG ↦ ((h𝒯i G).mp hG).1) hN.model.elem.2.1) hG₀
  -- the sets of natural numbers
  have hPω := powersetIn_mem hω
  have hNω := sep_mem_of_definable (P := fun x ↦ x ∈ N) (by zfdef) hPω
  have hZ' : natSet.{u} Z₀ ∈ ZFSet.sep (fun x ↦ x ∈ N) (powersetIn V ZFSet.omega) :=
    ZFSet.mem_sep.mpr ⟨(mem_powersetIn hω).mpr ⟨hVt hZ, natSet_subset _⟩, hZ⟩
  obtain ⟨e₃, he₃, E₃, hE₃, h3i, h3s⟩ := exists_enum hNω (isCountableIn_of_subset hNω hNV
    (fun x hx ↦ (ZFSet.mem_sep.mp hx).2) hN.model.elem.2.1) hZ'
  have hPS : powersetIn V Seqs.{u} ∈ V := powersetIn_mem (hVt (seqs_mem hN))
  obtain ⟨θ', N', h', hN'⟩ := h.exists_larger (xs := [fa, powersetIn V δ, e₂, 𝒯, e₃,
    ZFSet.sep (fun x ↦ x ∈ N) (powersetIn V ZFSet.omega), powersetIn V Seqs.{u}, natSet Z₀] ++ xs)
    (by
      simp only [List.cons_append, List.nil_append, List.forall_mem_cons]
      exact ⟨hfa, hPδ, he₂, h𝒯, he₃, hNω, hPS, hVt hZ, hxs⟩)
  simp only [List.cons_append, List.nil_append, List.forall_mem_cons] at hN'
  obtain ⟨g1, g2, g3, g4, g5, g6, g7, g8, g9⟩ := hN'
  have hreal (i : ℕ) : natSet {n | zfNat n ∈ E₃ i} = E₃ i := by
    have hs := ((mem_powersetIn hω).mp (ZFSet.mem_sep.mp (hE₃ i)).1).2
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hz)
      exact zfNat_mem_natSet.mp hz
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hs hz)
      exact zfNat_mem_natSet.mpr hz
  have hmem (i : ℕ) : {n | zfNat n ∈ E₃ i} ∈ reals N := by
    change natSet _ ∈ N
    rw [hreal]
    exact (ZFSet.mem_sep.mp (hE₃ i)).2
  choose e hKe using fun n ↦ ((h𝒯i _).mp (hK n)).2
  refine ⟨θ', N', h', g9, g7, firsts E₁, K, e, fun i ↦ if i = 0 then Z₀ else
    {n | zfNat n ∈ E₃ (i - 1)}, by simp, ⟨⟨haN, fun n x hx ↦ h.valid.aleph1 ▸ hδΩ (hsub n hx),
      finite_firsts E₁, fun n ↦ ((h𝒯i _).mp (hK n)).1, hKe⟩, ⟨_, fa, g1, g2, fun n ↦
        (mem_powersetIn hδV).mpr ⟨hVt (haN n), hsub n⟩, hfai⟩, ⟨_, e₂, g3, g4, hK, h2i⟩,
        fun α hα ↦ ?_, hsub, fun G hG e he ↦ ?_, ?_, fun i ↦ ?_, fun Z hZ ↦ ?_⟩⟩
  · obtain ⟨i, rfl⟩ := h1s α hα
    exact ⟨i + 1, fun n hn ↦ mem_firsts.mpr ⟨i, by omega, rfl⟩⟩
  · obtain ⟨n, -, hn⟩ := h2s G ((h𝒯i G).mpr ⟨hG, e, he⟩) 0
    exact ⟨n, hn⟩
  · have h𝒩 := h'.model.arithClosed
    have hF : Family N' _ e₃ E₃ := ⟨g5, g6, hE₃, h3i⟩
    obtain ⟨A, hA, hAi⟩ : ∃ A : ℕ × ℕ → Prop, Ar (reals N') A ∧ ∀ i n,
        zfNat n ∈ E₃ i ↔ A (i, n) := ⟨_, hF.ar_nat h'.model, fun _ _ ↦ Iff.rfl⟩
    have hB := MeasuredQSet.ar_mem (𝒩 := reals N') g8
    have : Ar (reals N') fun p : ℕ × ℕ ↦ (p.1 = 0 ∧ p.2 ∈ Z₀) ∨ (¬ p.1 = 0 ∧ A (p.1 - 1, p.2)) := by
      obtain ⟨B, hB', hBi⟩ : ∃ B : ℕ → Prop, Ar (reals N') B ∧ ∀ n, n ∈ Z₀ ↔ B n :=
        ⟨_, hB, fun _ ↦ Iff.rfl⟩
      simp only [hBi]
      arith h𝒩 [hA, hB']
    refine this.of_iff fun ⟨i, n⟩ ↦ ?_
    by_cases hi : i = 0 <;> simp [hi, ← hAi]
  · by_cases hi : i = 0
    · simpa [hi] using hZ
    · simpa [hi] using hmem (i - 1)
  · obtain ⟨i, -, hi⟩ := h3s (natSet Z) (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hω).mpr
      ⟨hVt hZ, natSet_subset _⟩, hZ⟩) 0
    refine ⟨i + 1, Set.ext fun n ↦ ?_⟩
    simp [hi]

end TopologyByExample.Forcing.MeasuredQSet
