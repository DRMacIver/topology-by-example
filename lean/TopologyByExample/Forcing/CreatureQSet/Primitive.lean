/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Width
public import Mathlib.Computability.Primrec.Basic
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Internal.Selector

/-!
# Primitive recursive functions in transitive models

Every primitive recursive function on the natural numbers belongs to every transitive model of set
theory.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Natural numbers belong to the model. -/
theorem nat_mem (n : ℕ) : zfNat.{u} n ∈ V := trans omega_mem (zfNat_mem_omega n)

/-- A natural number has as many elements as a finite set if there are injections both ways. -/
private theorem size_eq_iff {E : ZFSet.{u}} (hE : E ∈ V) {e : ℕ} (h : size E = e) (c : ℕ) :
    HasInjectionIn V E (zfNat c) ∧ HasInjectionIn V (zfNat c) E ↔ c = e := by
  rw [hasInjectionIn_iff_size hE (nat_mem c) (size_zfNat c ▸ ENat.natCast_ne_top c),
    hasInjectionIn_iff_size (nat_mem c) hE (h ▸ ENat.natCast_ne_top _), h, size_zfNat]
  norm_cast
  omega

/-- The size of a disjoint union of products. -/
private theorem size_sum {t : ℕ → ZFSet.{u}} (ht : ∀ i, t i = {zfNat i}) (a b c : ℕ) {E : ZFSet.{u}}
    (h : ∀ z, z ∈ E ↔ z ∈ ZFSet.prod (t 0) (ZFSet.prod (zfNat a) (zfNat a)) ∨
      z ∈ ZFSet.prod (t 1) (zfNat b) ∨ z ∈ ZFSet.prod (t 2) (zfNat c)) :
    size E = ((a * a + b + c : ℕ) : ℕ∞) := by
  have h1 (i : ℕ) : size (t i) = 1 := by
    rw [ht, size, ← Set.encard_singleton (zfNat.{u} i)]
    exact congrArg Set.encard (Set.ext fun y ↦ ZFSet.mem_singleton)
  have hdis {i j : ℕ} (hij : i ≠ j) {A B z : ZFSet.{u}} (hz : z ∈ ZFSet.prod (t i) A)
      (hz' : z ∈ ZFSet.prod (t j) B) : False := by
    obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨hx', -⟩ := ZFSet.pair_mem_prod.mp hz'
    rw [ht, ZFSet.mem_singleton] at hx hx'
    exact hij (zfNat_injective (hx.symm.trans hx'))
  have : {x | x ∈ E} = {x | x ∈ ZFSet.prod (t 0) (ZFSet.prod (zfNat a) (zfNat a))} ∪
      ({x | x ∈ ZFSet.prod (t 1) (zfNat.{u} b)} ∪ {x | x ∈ ZFSet.prod (t 2) (zfNat.{u} c)}) :=
    Set.ext h
  rw [size, this, Set.encard_union_eq, Set.encard_union_eq]
  · change size _ + (size _ + size _) = _
    simp only [size_prod, size_zfNat, h1, one_mul]
    norm_cast
    omega
  · exact Set.disjoint_left.mpr fun z hz hz' ↦ hdis (by decide) hz hz'
  · exact Set.disjoint_left.mpr fun z hz hz' ↦ hz'.elim (hdis (by decide) hz) (hdis (by decide) hz)

/-- The pairing function of the natural numbers belongs to the model. -/
private theorem exists_pairing : ∃ π ∈ V, ∀ a b c : ℕ,
    ZFSet.pair (ZFSet.pair (zfNat a) (zfNat b)) (zfNat c) ∈ π ↔ c = Nat.pair a b := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  let t (i : ℕ) : ZFSet.{u} := {zfNat i}
  have ht (i : ℕ) : t i ∈ V := by
    obtain ⟨A, hA, h⟩ := finite_mem (V := V) (Set.finite_singleton (zfNat.{u} i))
      (Set.singleton_subset_iff.mpr (nat_mem i))
    convert hA
    exact ZFSet.ext fun x ↦ ZFSet.mem_singleton.trans (h x).symm
  have ht0 := ht 0
  have ht1 := ht 1
  have ht2 := ht 2
  have h0 : zfNat.{u} 0 ∈ V := nat_mem 0
  have hi := definable_hasInjectionIn (V := V)
  let D (a q E : ZFSet.{u}) := ∃ b ∈ ZFSet.omega.{u}, ∃ c ∈ ZFSet.omega.{u}, q = ZFSet.pair b c ∧
    ∀ z ∈ V, z ∈ E ↔ z ∈ ZFSet.prod (t 0) (ZFSet.prod a a) ∨ z ∈ ZFSet.prod (t 1) b ∨
      z ∈ ZFSet.prod (t 2) c
  let S (a q e : ZFSet.{u}) := ∃ E ∈ V, D a q E ∧ HasInjectionIn V E e ∧ HasInjectionIn V e E
  have hD : Definable3 V D := by
    unfold D
    zfdef
    exacts [.prod (.const ht0) (.prod (.var _) (.var _)), .prod (.const ht1) (.var _),
      .prod (.const ht2) (.var _)]
  have hSd : Definable3 V S := by unfold S; zfdef [hD, hi]
  have hS (a b c e : ℕ) : S (zfNat a) (ZFSet.pair (zfNat b) (zfNat c)) (zfNat e) ↔
      e = a * a + b + c := by
    have hp1 := prod_mem ht0 (prod_mem (nat_mem (V := V) a) (nat_mem a))
    have hp2 := prod_mem ht1 (nat_mem (V := V) b)
    have hp3 := prod_mem ht2 (nat_mem (V := V) c)
    constructor
    · rintro ⟨E, hE, ⟨b', -, c', -, he, hD⟩, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      refine (size_eq_iff hE (size_sum (fun _ ↦ rfl) a b c fun z ↦
        ⟨fun hz ↦ (hD z (trans hE hz)).mp hz, fun hz ↦ (hD z ?_).mpr hz⟩) e).mp h
      rcases hz with hz | hz | hz
      exacts [trans hp1 hz, trans hp2 hz, trans hp3 hz]
    · intro h
      have hf {A : ZFSet.{u}} {n : ℕ} (h : size A = n) : {x | x ∈ A}.Finite :=
        Set.encard_ne_top_iff.mp (ne_of_eq_of_ne h (ENat.natCast_ne_top n))
      obtain ⟨E, hE, hEi⟩ := finite_mem (V := V)
        (K := {z | z ∈ ZFSet.prod (t 0) (ZFSet.prod (zfNat a) (zfNat a)) ∨
          z ∈ ZFSet.prod (t 1) (zfNat b) ∨ z ∈ ZFSet.prod (t 2) (zfNat c)}) (by
          have hs (i : ℕ) : size (t i) = 1 := by
            rw [size, ← Set.encard_singleton (zfNat.{u} i)]
            exact congrArg Set.encard (Set.ext fun y ↦ ZFSet.mem_singleton)
          refine .union (hf (n := a * a) ?_) (.union (hf (n := b) ?_) (hf (n := c) ?_)) <;>
            simp only [size_prod, size_zfNat, hs, one_mul]
          norm_cast)
        (by rintro z (hz | hz | hz); exacts [trans hp1 hz, trans hp2 hz, trans hp3 hz])
      exact ⟨E, hE, ⟨_, zfNat_mem_omega b, _, zfNat_mem_omega c, rfl, fun z _ ↦ hEi z⟩,
        (size_eq_iff hE (size_sum (fun _ ↦ rfl) a b c hEi) e).mpr h⟩
  refine ⟨_, pairSep_mem (P := fun q c ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
    q = ZFSet.pair a b ∧ ((a ∈ b ∧ S b (ZFSet.pair a (zfNat 0)) c) ∨ (b ⊆ a ∧ S a q c)))
      (by zfdef [hSd]) (prod_mem hω hω) hω, fun a b c ↦ ?_⟩
  rw [ZFSet.mem_pairSep]
  have key : ((zfNat.{u} a ∈ zfNat b ∧ S (zfNat b) (ZFSet.pair (zfNat a) (zfNat 0)) (zfNat c)) ∨
      (zfNat.{u} b ⊆ zfNat a ∧ S (zfNat a) (ZFSet.pair (zfNat a) (zfNat b)) (zfNat c))) ↔
      c = Nat.pair a b := by
    rw [hS, hS, zfNat_mem_iff, zfNat_subset_iff, Nat.pair]
    split_ifs <;> omega
  rw [← key]
  constructor
  · rintro ⟨q, -, c', -, he, a', -, b', -, h1, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    exact h
  · intro h
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega a, zfNat_mem_omega b⟩, _, zfNat_mem_omega c,
      rfl, _, zfNat_mem_omega a, _, zfNat_mem_omega b, rfl, h⟩

/-- Quantifying over the set of natural numbers. -/
theorem exists_nat {P : ZFSet.{u} → Prop} :
    (∃ x ∈ ZFSet.omega.{u}, P x) ↔ ∃ n : ℕ, P (zfNat n) :=
  ⟨fun ⟨x, hx, h⟩ ↦ by obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx; exact ⟨n, h⟩,
    fun ⟨n, h⟩ ↦ ⟨_, zfNat_mem_omega n, h⟩⟩

omit [TransitiveModel V] in
/-- The pairs in the set representing a function. -/
theorem Width.pair_iff {f : ℕ → ℕ} {φ : ZFSet.{u}} (h : Width V f φ) {n m : ℕ} :
    ZFSet.pair (zfNat n) (zfNat m) ∈ φ ↔ m = f n :=
  ⟨fun hm ↦ zfNat_injective (h.eq hm), fun hm ↦ hm ▸ h.val n⟩

/-- **Primitive recursive functions belong to all transitive models.** -/
theorem exists_width_of_primrec {f : ℕ → ℕ} (hf : Nat.Primrec f) :
    ∃ φ : ZFSet.{u}, Width V f φ := by
  obtain ⟨π, hπ, hpi⟩ := exists_pairing (V := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hnat (n : ℕ) : zfNat.{u} n ∈ V := nat_mem n
  have hn0 := hnat 0
  induction hf with
  | zero => exact exists_width (R := fun _ m ↦ m = zfNat 0) (by zfdef) fun n m ↦
      zfNat_injective.eq_iff
  | succ => exact exists_width (R := fun n m ↦ m = insert n n) (by zfdef) fun n m ↦
      (zfNat_injective.eq_iff (a := m) (b := n + 1))
  | left =>
    refine exists_width (R := fun n m ↦ ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair m b) n ∈ π)
      (by zfdef) fun n m ↦ ?_
    simp only [exists_nat, hpi]
    exact ⟨fun ⟨b, h⟩ ↦ by simp [h], fun h ↦ ⟨n.unpair.2, by simp [h]⟩⟩
  | right =>
    refine exists_width (R := fun n m ↦ ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair b m) n ∈ π)
      (by zfdef) fun n m ↦ ?_
    simp only [exists_nat, hpi]
    exact ⟨fun ⟨b, h⟩ ↦ by simp [h], fun h ↦ ⟨n.unpair.1, by simp [h]⟩⟩
  | pair _ _ hf hg =>
    obtain ⟨φ, hφ⟩ := hf
    obtain ⟨γ, hγ⟩ := hg
    have := hφ.mem
    have := hγ.mem
    refine exists_width (R := fun n m ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair n a ∈ φ ∧ ZFSet.pair n b ∈ γ ∧ ZFSet.pair (ZFSet.pair a b) m ∈ π)
      (by zfdef) fun n m ↦ ?_
    simp only [exists_nat, hpi, Width.pair_iff hφ, Width.pair_iff hγ]
    grind
  | comp _ _ hf hg =>
    obtain ⟨φ, hφ⟩ := hf
    obtain ⟨γ, hγ⟩ := hg
    have := hφ.mem
    have := hγ.mem
    refine exists_width (R := fun n m ↦ ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ γ ∧
      ZFSet.pair a m ∈ φ) (by zfdef) fun n m ↦ ?_
    simp only [exists_nat, Width.pair_iff hφ, Width.pair_iff hγ]
    grind
  | @prec f g _ _ hf hg =>
    obtain ⟨φ, hφ⟩ := hf
    obtain ⟨γ, hγ⟩ := hg
    have := hφ.mem
    have := hγ.mem
    let T (z y i j : ZFSet.{u}) := ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair y i) a ∈ π ∧ ZFSet.pair (ZFSet.pair z a) b ∈ π ∧ ZFSet.pair b j ∈ γ
    have hT (z y i j : ℕ) : T (zfNat z) (zfNat y) (zfNat i) (zfNat j) ↔
        j = g (Nat.pair z (Nat.pair y i)) := by
      simp only [T, exists_nat, hpi, Width.pair_iff hγ]
      grind
    let F (z s : ZFSet.{u}) := ZFSet.IsFunc ZFSet.omega ZFSet.omega s ∧
      (∃ v ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat 0) v ∈ s ∧ ZFSet.pair z v ∈ φ) ∧
      ∀ y ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair y i ∈ s ∧
        ZFSet.pair (insert y y) j ∈ s ∧ T z y i j
    let r (z k : ℕ) : ℕ := k.rec (f z) fun y i ↦ g (Nat.pair z (Nat.pair y i))
    have hF (z : ℕ) {s : ZFSet.{u}} (hs : F (zfNat z) s) (k : ℕ) :
        ZFSet.pair (zfNat k) (zfNat (r z k)) ∈ s := by
      have hfun := isFunction_of_isFunc hs.1
      induction k with
      | zero =>
        obtain ⟨v, hv, h1, h2⟩ := hs.2.1
        rwa [hφ.eq h2] at h1
      | succ k ih =>
        obtain ⟨i, hi, j, hj, h1, h2, h3⟩ := hs.2.2 _ (zfNat_mem_omega k)
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
        obtain rfl := hfun.2 _ _ _ h1 ih
        rw [hT] at h3
        subst h3
        exact h2
    have hex (z : ℕ) : ∃ s ∈ V, F (zfNat z) s := by
      obtain ⟨s, hs, hsf, hs0, hs1⟩ := exists_sequence_of_definable hω (zfNat_mem_omega (f z))
        (R := T (zfNat z)) (by have := hnat z; unfold T; zfdef) fun k hk x hx ↦ by
          obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
          obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
          exact ⟨_, zfNat_mem_omega _, (hT ..).mpr rfl⟩
      have hp {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) : ZFSet.pair k (apply s k) ∈ s :=
        pair_apply_mem (isFunction_of_isFunc hsf) ((dom_eq_of_isFunc hsf).symm ▸ hk)
      refine ⟨s, hs, hsf, ⟨_, zfNat_mem_omega (f z), hs0 ▸ hp (zfNat_mem_omega 0), hφ.val z⟩,
        fun y hy ↦ ⟨_, apply_mem_codomain hsf hy, _, apply_mem_codomain hsf (ZFSet.omega_succ hy),
          hp hy, hp (ZFSet.omega_succ hy), hs1 y hy⟩⟩
    have hFd : Definable2 V F := by unfold F T; zfdef
    refine exists_width (R := fun n m ↦ ∃ z ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair z k) n ∈ π ∧ ∃ s ∈ V, F z s ∧ ZFSet.pair k m ∈ s)
      (by zfdef [hFd]) fun n m ↦ ?_
    simp only [exists_nat, hpi]
    change _ ↔ m = r n.unpair.1 n.unpair.2
    constructor
    · rintro ⟨z, k, rfl, s, -, hs, hm⟩
      simpa using zfNat_injective ((isFunction_of_isFunc hs.1).2 _ _ _ hm (hF z hs k))
    · rintro rfl
      obtain ⟨s, hs, hsF⟩ := hex n.unpair.1
      exact ⟨_, _, (Nat.pair_unpair n).symm, s, hs, hsF, hF _ hsF _⟩

/-- Primitive recursive functions of two variables belong to all transitive models. -/
theorem exists_graph_of_primrec {f : ℕ → ℕ → ℕ} (hf : Primrec₂ f) :
    ∃ φ ∈ V, ∀ a b c : ℕ, ZFSet.pair (ZFSet.pair (zfNat a) (zfNat b)) (zfNat.{u} c) ∈ φ ↔
      c = f a b := by
  obtain ⟨π, hπ, hpi⟩ := exists_pairing (V := V)
  obtain ⟨γ, hγ⟩ := exists_width_of_primrec (V := V)
    (f := fun z ↦ f z.unpair.1 z.unpair.2) (Primrec.nat_iff.mp
      (hf.comp (Primrec.fst.comp .unpair) (Primrec.snd.comp .unpair)))
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have := hγ.mem
  refine ⟨_, pairSep_mem (P := fun q c ↦ ∃ z ∈ ZFSet.omega.{u}, ZFSet.pair q z ∈ π ∧
    ZFSet.pair z c ∈ γ) (by zfdef) (prod_mem hω hω) hω, fun a b c ↦ ?_⟩
  have key : (∃ z ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair (zfNat a) (zfNat b)) z ∈ π ∧
      ZFSet.pair z (zfNat c) ∈ γ) ↔ c = f a b := by
    simp only [exists_nat, hpi, Width.pair_iff hγ]
    simp
  rw [← key, ZFSet.mem_pairSep]
  exact ⟨fun ⟨q, _, c', _, he, h⟩ ↦ by obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact h,
    fun h ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega a, zfNat_mem_omega b⟩, _,
      zfNat_mem_omega c, rfl, h⟩⟩

end TopologyByExample.Forcing.CreatureQSet
