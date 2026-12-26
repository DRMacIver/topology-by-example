/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.Internal.ElementarySeparation

/-!
# Programs in elementary submodels

Each countable elementary submodel which is not empty contains the graphs of the primitive
recursive functions, since a function given by a recursion is the only one which satisfies a
bounded formula. Hence it contains the set of all programs, and its sets of natural numbers are
closed under arithmetical definitions. So this set need not be given as a parameter.

* `arithModel`: the submodel contains the set of all programs.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PPointLimit Forcing.PartitionTight
open Forcing.CreatureQSet

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N : ZFSet.{u}}

/-- Substitution of variables. -/
private theorem reindex {P : (ℕ → ZFSet.{u}) → Prop} (h : BDef N P) (f : ℕ → ℕ) :
    BDef N fun ρ ↦ P fun i ↦ ρ (f i) := by
  obtain ⟨R, ν, hR, hν, e⟩ := h
  refine ⟨_, ν, hR.reindex fun n ↦ if n % 2 = 0 then 2 * f (n / 2) else n, hν, fun ρ ↦ ?_⟩
  change P (fun i ↦ ρ (f i)) ↔ _
  rw [e]
  apply iff_of_eq
  congr 1
  funext n
  obtain ⟨k, rfl | rfl⟩ := Nat.even_or_odd' n
  · simp [interleave_even]
  · have h1 : ¬ (2 * k + 1) % 2 = 0 := by omega
    simp only [Function.comp_apply, h1, ↓reduceIte, interleave_odd]

/-- The graph of the function is given by a bounded formula with parameters in the set. -/
private def Gr (N : ZFSet.{u}) (f : ℕ → ℕ) : Prop :=
  ∃ R : ZFSet.{u} → ZFSet.{u} → Prop, (∀ i j, BDef N fun ρ ↦ R (ρ i) (ρ j)) ∧
    ∀ a c : ℕ, R (zfNat a) (zfNat c) ↔ c = f a

/-- The same for functions of two variables. -/
private def Gr₂ (N : ZFSet.{u}) (f : ℕ → ℕ → ℕ) : Prop :=
  ∃ R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
    (∀ i j k, BDef N fun ρ ↦ R (ρ i) (ρ j) (ρ k)) ∧
      ∀ a b c : ℕ, R (zfNat a) (zfNat b) (zfNat c) ↔ c = f a b

/-- The second set is the successor of the first. -/
private def Suc (x y : ZFSet.{u}) : Prop := x ∈ y ∧ ∀ z ∈ y, z ∈ x ∨ z = x

private theorem suc_iff {a b : ℕ} : Suc (zfNat.{u} a) (zfNat b) ↔ b = a + 1 := by
  constructor
  · rintro ⟨h1, h2⟩
    have h1 := zfNat_mem_iff.mp h1
    by_contra h3
    rcases h2 (zfNat (a + 1)) (zfNat_mem_iff.mpr (by omega)) with h | h
    · have := zfNat_mem_iff.mp h
      omega
    · have := zfNat_injective h
      omega
  · rintro rfl
    refine ⟨zfNat_mem_iff.mpr (by omega), fun z hz ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp (show z ∈ insert (zfNat a) (zfNat a) from hz) with h | h
    exacts [.inr h, .inl h]

section

variable (hm : Model V θ N) (hne : ∃ a, a ∈ N)

include hm hne

private theorem omega_mem' : ZFSet.omega ∈ N :=
  elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 hne

private theorem nat_mem' (n : ℕ) : zfNat n ∈ N :=
  elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 hne (zfNat_mem_omega n)

private theorem pairs_mem' : ZFSet.prod ZFSet.omega ZFSet.omega ∈ N :=
  ProperIteration.prod_mem_submodel hm (omega_mem' hm hne) (omega_mem' hm hne)

private theorem triples_mem' :
    ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega) ∈ N :=
  ProperIteration.prod_mem_submodel hm (omega_mem' hm hne) (pairs_mem' hm hne)

/-- Functions given by a recursion. -/
private theorem gr_rec {f : ℕ → ℕ → ℕ} (hf : Primrec₂ f) {B : ZFSet.{u} → ZFSet.{u} → Prop}
    {S : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hB : ∀ i j, BDef N fun ρ ↦ B (ρ i) (ρ j))
    (hS : ∀ i j k l, BDef N fun ρ ↦ S (ρ i) (ρ j) (ρ k) (ρ l))
    (hB' : ∀ a y : ℕ, B (zfNat a) (zfNat y) ↔ y = f a 0)
    (hS' : ∀ a n y : ℕ, S (zfNat a) (zfNat n) (zfNat (f a n)) (zfNat y) ↔ y = f a (n + 1)) :
    Gr₂ N f := by
  have hω := omega_mem' hm hne
  have h0 := nat_mem' hm hne 0
  let T := ZFSet.prod ZFSet.omega.{u} (ZFSet.prod ZFSet.omega ZFSet.omega)
  let R (φ : ZFSet.{u}) : Prop :=
    (∀ a ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.omega.{u},
      ZFSet.pair a (ZFSet.pair n y) ∈ φ) ∧
    (∀ a ∈ ZFSet.omega.{u}, ∀ y ∈ ZFSet.omega.{u},
      ZFSet.pair a (ZFSet.pair (zfNat 0) y) ∈ φ → B a y) ∧
    ∀ a ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ∀ n' ∈ ZFSet.omega.{u}, ∀ y ∈ ZFSet.omega.{u},
      ∀ y' ∈ ZFSet.omega.{u}, Suc n n' → ZFSet.pair a (ZFSet.pair n y) ∈ φ →
        ZFSet.pair a (ZFSet.pair n' y') ∈ φ → S a n y y'
  have hR : BDef N fun ρ ↦ R (ρ 0) := by
    unfold R Suc
    bdef hne [hB _ _, hS _ _ _ _]
  obtain ⟨φ, hφ, hφi⟩ : ∃ φ ∈ N, R φ := by
    obtain ⟨φ, hφ, hφi⟩ := exists_graph_of_primrec (V := V) hf
    have hωV : ZFSet.omega.{u} ∈ V := omega_mem
    let ψ := ZFSet.sep (fun z ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ∃ c ∈ ZFSet.omega.{u}, z = ZFSet.pair a (ZFSet.pair b c) ∧
        ZFSet.pair (ZFSet.pair a b) c ∈ φ) T
    have hψ : ψ ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hωV (prod_mem hωV hωV))
    have hψi (a b c : ℕ) :
        ZFSet.pair (zfNat a) (ZFSet.pair (zfNat b) (zfNat c)) ∈ ψ ↔ c = f a b := by
      rw [ZFSet.mem_sep, ← hφi]
      constructor
      · rintro ⟨-, a', -, b', -, c', -, he, h⟩
        obtain ⟨h1, he⟩ := ZFSet.pair_inj.mp he
        obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp he
        rwa [h1, h2, h3]
      · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega a, ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_omega b, zfNat_mem_omega c⟩⟩, _, zfNat_mem_omega a, _, zfNat_mem_omega b, _,
            zfNat_mem_omega c, rfl, h⟩
    refine exists_mem_model hm (triples_mem' hm hne) hR hψ ZFSet.sep_subset ⟨?_, ?_, ?_⟩
    · intro a ha n hn
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨_, zfNat_mem_omega (f a n), (hψi _ _ _).mpr rfl⟩
    · intro a ha y hy h
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      obtain ⟨y, rfl⟩ := mem_omega_iff.mp hy
      exact (hB' a y).mpr ((hψi _ _ _).mp h)
    · intro a ha n hn n' hn' y hy y' hy' hs h h'
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨n', rfl⟩ := mem_omega_iff.mp hn'
      obtain ⟨y, rfl⟩ := mem_omega_iff.mp hy
      obtain ⟨y', rfl⟩ := mem_omega_iff.mp hy'
      obtain rfl := suc_iff.mp hs
      obtain rfl := (hψi _ _ _).mp h
      exact (hS' a n y').mpr ((hψi _ _ _).mp h')
  obtain ⟨h1, h2, h3⟩ := hφi
  refine ⟨fun a b c ↦ ZFSet.pair a (ZFSet.pair b c) ∈ φ, fun i j k ↦ by bdef hne, ?_⟩
  have h4 (a n : ℕ) : ∀ y : ℕ, ZFSet.pair (zfNat a) (ZFSet.pair (zfNat n) (zfNat y)) ∈ φ →
      y = f a n := by
    induction n with
    | zero => exact fun y hy ↦ (hB' a y).mp (h2 _ (zfNat_mem_omega a) _ (zfNat_mem_omega y) hy)
    | succ n ih =>
      intro y hy
      obtain ⟨z, hz, hz'⟩ := h1 _ (zfNat_mem_omega a) _ (zfNat_mem_omega n)
      obtain ⟨z, rfl⟩ := mem_omega_iff.mp hz
      obtain rfl := ih z hz'
      exact (hS' a n y).mp (h3 _ (zfNat_mem_omega a) _ (zfNat_mem_omega n) _
        (zfNat_mem_omega (n + 1)) _ hz _ (zfNat_mem_omega y) (suc_iff.mpr rfl) hz' hy)
  refine fun a b c ↦ ⟨h4 a b c, ?_⟩
  rintro rfl
  obtain ⟨z, hz, hz'⟩ := h1 _ (zfNat_mem_omega a) _ (zfNat_mem_omega b)
  obtain ⟨z, rfl⟩ := mem_omega_iff.mp hz
  exact h4 a b z hz' ▸ hz'

private theorem gr_pair : Gr₂ N Nat.pair := by
  have hω := omega_mem' hm hne
  have h0 := nat_mem' hm hne 0
  obtain ⟨A, hA, hA'⟩ : Gr₂ N (· + ·) := gr_rec hm hne Primrec.nat_add (B := fun a y ↦ y = a)
    (S := fun _ _ y y' ↦ Suc y y') (fun _ _ ↦ by bdef hne) (fun _ _ _ _ ↦ by unfold Suc; bdef hne)
      (fun a y ↦ zfNat_injective.eq_iff) fun a n y ↦ suc_iff
  obtain ⟨P, hP, hP'⟩ : Gr₂ N (· * ·) := gr_rec hm hne Primrec.nat_mul
    (B := fun _ y ↦ y = zfNat 0) (S := fun a _ y y' ↦ A y a y') (fun _ _ ↦ by bdef hne)
      (fun _ _ _ _ ↦ hA _ _ _) (fun a y ↦ zfNat_injective.eq_iff) fun a n y ↦ hA' _ _ _
  refine ⟨fun a b c ↦ (a ∈ b ∧ ∃ q ∈ ZFSet.omega.{u}, P b b q ∧ A q a c) ∨
    (¬ a ∈ b ∧ ∃ q ∈ ZFSet.omega.{u}, P a a q ∧ ∃ r ∈ ZFSet.omega.{u}, A q a r ∧ A r b c),
      fun i j k ↦ by bdef hne [hA _ _ _, hP _ _ _], fun a b c ↦ ?_⟩
  simp only [exists_nat, hA', hP', zfNat_mem_iff, exists_eq_left, Nat.pair]
  by_cases h : a < b <;> simp [h]

/-- Primitive recursive functions. -/
private theorem gr_primrec {f : ℕ → ℕ} (hf : Nat.Primrec f) : Gr N f := by
  have hω := omega_mem' hm hne
  have h0 := nat_mem' hm hne 0
  obtain ⟨P, hP, hP'⟩ := gr_pair hm hne
  induction hf with
  | zero => exact ⟨fun _ y ↦ y = zfNat 0, fun _ _ ↦ by bdef hne, fun a c ↦ zfNat_injective.eq_iff⟩
  | succ => exact ⟨Suc, fun _ _ ↦ by unfold Suc; bdef hne, fun a c ↦ suc_iff⟩
  | left =>
    refine ⟨fun z x ↦ ∃ y ∈ ZFSet.omega.{u}, P x y z, fun i j ↦ by bdef hne [hP _ _ _],
      fun a c ↦ ?_⟩
    simp only [exists_nat, hP']
    exact ⟨fun ⟨y, h⟩ ↦ by simp [h], fun h ↦ ⟨a.unpair.2, by simp [h]⟩⟩
  | right =>
    refine ⟨fun z x ↦ ∃ y ∈ ZFSet.omega.{u}, P y x z, fun i j ↦ by bdef hne [hP _ _ _],
      fun a c ↦ ?_⟩
    simp only [exists_nat, hP']
    exact ⟨fun ⟨y, h⟩ ↦ by simp [h], fun h ↦ ⟨a.unpair.1, by simp [h]⟩⟩
  | @pair f g _ _ ihf ihg =>
    obtain ⟨F, hF, hF'⟩ := ihf
    obtain ⟨G, hG, hG'⟩ := ihg
    refine ⟨fun z x ↦ ∃ y ∈ ZFSet.omega.{u}, F z y ∧ ∃ y' ∈ ZFSet.omega.{u}, G z y' ∧ P y y' x,
      fun i j ↦ by bdef hne [hP _ _ _, hF _ _, hG _ _], fun a c ↦ ?_⟩
    simp only [exists_nat, hP', hF', hG', exists_eq_left]
  | @comp f g _ _ ihf ihg =>
    obtain ⟨F, hF, hF'⟩ := ihf
    obtain ⟨G, hG, hG'⟩ := ihg
    refine ⟨fun z x ↦ ∃ y ∈ ZFSet.omega.{u}, G z y ∧ F y x,
      fun i j ↦ by bdef hne [hF _ _, hG _ _], fun a c ↦ ?_⟩
    simp only [exists_nat, hF', hG', exists_eq_left]
  | @prec f g hf hg ihf ihg =>
    obtain ⟨F, hF, hF'⟩ := ihf
    obtain ⟨G, hG, hG'⟩ := ihg
    let h (a n : ℕ) : ℕ := n.rec (f a) fun y IH ↦ g (Nat.pair a (Nat.pair y IH))
    have hh : Primrec₂ h := Primrec.nat_rec (Primrec.nat_iff.mpr hf)
      (Primrec.to₂ ((Primrec.nat_iff.mpr hg).comp (Primrec₂.natPair.comp .fst
        (Primrec₂.natPair.comp (Primrec.fst.comp .snd) (Primrec.snd.comp .snd)))))
    obtain ⟨H, hH, hH'⟩ : Gr₂ N h := gr_rec hm hne hh (B := F)
      (S := fun a n y y' ↦ ∃ q ∈ ZFSet.omega.{u}, P n y q ∧ ∃ r ∈ ZFSet.omega.{u}, P a q r ∧ G r y')
      hF (fun _ _ _ _ ↦ by bdef hne [hP _ _ _, hG _ _]) hF' fun a n y ↦ by
        simp only [exists_nat, hP', hG', exists_eq_left]
        exact Iff.rfl
    refine ⟨fun z x ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, P a n z ∧ H a n x,
      fun i j ↦ by bdef hne [hP _ _ _, hH _ _ _], fun a c ↦ ?_⟩
    simp only [exists_nat, hP', hH']
    constructor
    · rintro ⟨b, n, rfl, rfl⟩
      simp [h]
    · rintro rfl
      exact ⟨a.unpair.1, a.unpair.2, by simp, rfl⟩

/-- **Each countable elementary submodel contains the set of all programs.** -/
theorem arithModel : ArithModel V θ N := by
  refine ⟨hm, ?_⟩
  have hω := omega_mem' hm hne
  obtain ⟨P, hP, hP'⟩ := gr_pair hm hne
  obtain ⟨F, hF, hF'⟩ := gr_primrec hm hne (f := fun q ↦ Encodable.encode
    (Nat.Partrec.Code.evaln q.unpair.1 (Denumerable.ofNat Nat.Partrec.Code q.unpair.2.unpair.1)
      q.unpair.2.unpair.2)) (Primrec.nat_iff.mp (Primrec.encode.comp
        (Nat.Partrec.Code.primrec_evaln.comp (Primrec.pair (Primrec.pair
          (Primrec.fst.comp .unpair) ((Primrec.ofNat _).comp (Primrec.fst.comp
            (Primrec.unpair.comp (Primrec.snd.comp .unpair)))))
              (Primrec.snd.comp (Primrec.unpair.comp (Primrec.snd.comp .unpair)))))))
  have hW := pairs_mem' hm hne
  have h1 : ZFSet.sep (fun z ↦ ∃ c ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
      (∃ w ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega, w = ZFSet.pair n m ∧ z = ZFSet.pair c w) ∧
      ∃ k ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u}, P c n b ∧ ∃ q ∈ ZFSet.omega.{u}, P k b q ∧
        ∃ m' ∈ ZFSet.omega.{u}, F q m' ∧ Suc m m')
      (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega)) ∈ N := by
    refine sep_mem_model hm (triples_mem' hm hne) ?_
    unfold Suc
    bdef hne [hP _ _ _, hF _ _]
  convert h1 using 1
  unfold primSet
  congr 1
  funext z
  simp only [exists_nat, hP', hF', suc_iff, exists_eq_left, Nat.unpair_pair]
  refine propext (exists_congr fun c ↦ exists_congr fun n ↦ exists_congr fun m ↦ and_congr ?_ ?_)
  · exact ⟨fun h ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega m⟩, rfl, h⟩,
      fun ⟨_, _, h, h'⟩ ↦ h ▸ h'⟩
  · rw [Nat.Partrec.Code.evaln_complete]
    refine exists_congr fun k ↦ ?_
    rw [show m + 1 = Encodable.encode (some m) from rfl, Encodable.encode_inj]
    rfl

end

end TopologyByExample.MeasuredTrees
