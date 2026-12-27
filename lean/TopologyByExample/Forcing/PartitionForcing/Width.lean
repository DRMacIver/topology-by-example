/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Sequence.Finite
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Finite sets and widths in a transitive model

Finite sets of a transitive model have the same size inside the model as outside it. We use this
to see that some simple functions on the natural numbers, such as products and inverses of
increasing functions, belong to every transitive model containing the functions they are made
from.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B : ZFSet.{u}}

/-- The number of elements of a set, as an extended natural number. -/
noncomputable abbrev size (A : ZFSet.{u}) : ℕ∞ := Set.encard {x | x ∈ A}

/-- The size of a set is monotone. -/
theorem size_mono (h : A ⊆ B) : size A ≤ size B := Set.encard_le_encard fun _ hx ↦ h hx

/-- The natural number `n` has `n` elements. -/
theorem size_zfNat (n : ℕ) : size (zfNat.{u} n) = n := by
  induction n with
  | zero =>
    have : {x | x ∈ zfNat.{u} 0} = ∅ := Set.eq_empty_iff_forall_notMem.mpr ZFSet.notMem_empty
    rw [size, this, Set.encard_empty]; rfl
  | succ n ih =>
    have : {x | x ∈ zfNat.{u} (n+1)} = insert (zfNat n) {x | x ∈ zfNat.{u} n} := by
      ext x; exact ZFSet.mem_insert_iff
    rw [size, this, Set.encard_insert_of_notMem
      (show zfNat.{u} n ∉ {x | x ∈ zfNat.{u} n} from ZFSet.mem_irrefl _)]
    change size _ + 1 = _
    rw [ih]; norm_cast

/-- The size of a product is the product of the sizes. -/
theorem size_prod (A B : ZFSet.{u}) : size (ZFSet.prod A B) = size A * size B := by
  have h : {z | z ∈ ZFSet.prod A B} =
      (fun p : ZFSet.{u} × ZFSet.{u} ↦ ZFSet.pair p.1 p.2) '' ({x | x ∈ A} ×ˢ {x | x ∈ B}) := by
    ext z
    constructor
    · intro h
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp h
      exact ⟨(a, b), ⟨ha, hb⟩, rfl⟩
    · rintro ⟨⟨a, b⟩, ⟨ha, hb⟩, rfl⟩
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  rw [size, h, Function.Injective.encard_image (fun p q h ↦ ?_), Set.encard_prod]
  exact Prod.ext (ZFSet.pair_inj.mp h).1 (ZFSet.pair_inj.mp h).2

/-- A finite set of members of the model belongs to the model. -/
theorem finite_mem {K : Set ZFSet.{u}} (hK : K.Finite) (hs : K ⊆ V) :
    ∃ A ∈ V, ∀ x, x ∈ A ↔ x ∈ K := by
  induction K, hK using Set.Finite.induction_on with
  | empty => exact ⟨∅, empty_mem V, fun x ↦ iff_of_false (ZFSet.notMem_empty x) fun h ↦ h.elim⟩
  | @insert a K _ _ ih =>
    obtain ⟨A, hA, h⟩ := ih fun _ h ↦ hs (.inr h)
    exact ⟨insert a A, insert_mem (hs (.inl rfl)) hA, fun x ↦
      ZFSet.mem_insert_iff.trans (or_congr Iff.rfl (h x))⟩

omit [TransitiveModel V] in
/-- An injection in the model compares the sizes of two sets. -/
theorem size_le_of_injection (h : HasInjectionIn V A B) : size A ≤ size B := by
  obtain ⟨f, -, hf, hi⟩ := h
  refine Set.encard_le_encard_of_injOn (f := apply f) (fun x hx ↦ apply_mem_codomain hf hx)
    fun x hx y hy he ↦ ?_
  have hp {x} (hx : x ∈ A) : ZFSet.pair x (apply f x) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hx)
  exact hi x hx y hy _ (apply_mem_codomain hf hx) (hp hx) (he ▸ hp hy)

/-- Finite sets are compared correctly by the model. -/
theorem hasInjectionIn_iff_size (hA : A ∈ V) (hB : B ∈ V) (hfin : size B ≠ ⊤) :
    HasInjectionIn V A B ↔ size A ≤ size B := by
  refine ⟨size_le_of_injection, fun h ↦ ?_⟩
  have hBf : {x | x ∈ B}.Finite := Set.encard_ne_top_iff.mp hfin
  have hAf : {x | x ∈ A}.Finite :=
    Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top hfin h)
  obtain ⟨g, hg, hi⟩ := hAf.exists_injOn_of_encard_le h
  obtain ⟨f, hf, hmem⟩ := finite_mem (V := V) (hAf.image fun x ↦ ZFSet.pair x (g x))
    (by rintro _ ⟨x, hx, rfl⟩; exact pair_mem (trans hA hx) (trans hB (hg hx)))
  have hp {x y} : ZFSet.pair x y ∈ f ↔ x ∈ A ∧ y = g x := by
    rw [hmem]
    constructor
    · rintro ⟨a, ha, he⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, rfl⟩
    · rintro ⟨ha, rfl⟩
      exact ⟨x, ha, rfl⟩
  refine ⟨f, hf, ⟨fun z hz ↦ ?_, fun x hx ↦ ⟨g x, hp.mpr ⟨hx, rfl⟩, fun y hy ↦ (hp.mp hy).2⟩⟩,
    fun x hx y hy z _ h₁ h₂ ↦ hi hx hy ((hp.mp h₁).2.symm.trans (hp.mp h₂).2)⟩
  obtain ⟨x, hx, rfl⟩ := (hmem z).mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hx, hg hx⟩

/-- A set of size at most a natural number is finite. -/
theorem size_ne_top_of_le {n : ℕ} (h : size A ≤ n) : size A ≠ ⊤ :=
  ne_top_of_le_ne_top (ENat.natCast_ne_top n) h

/-- The existence of an injection in the model is definable. -/
theorem definable_hasInjectionIn : Definable2 V (HasInjectionIn V) := by
  unfold HasInjectionIn IsInjection
  zfdef

/-- The power set in the model of a definable term is a definable term. -/
theorem _root_.TopologyByExample.Forcing.DefTerm.powersetIn
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t) :
    DefTerm V (fun ρ ↦ powersetIn V (t ρ)) := by
  refine .app1 ?_ (fun _ ha ↦ powersetIn_mem ha) ht
  have h : Definable2 V fun y a ↦ ∀ z ∈ V, z ∈ y ↔ z ⊆ a := by zfdef
  refine h.of_iff fun ρ hρ ↦ ⟨fun h ↦ ZFSet.ext fun z ↦ ?_, fun h z hz ↦ ?_⟩
  · exact ⟨fun hz ↦ (mem_powersetIn (hρ 1)).mpr ⟨trans (hρ 0) hz, (h z (trans (hρ 0) hz)).mp hz⟩,
      fun hz ↦ (h z ((mem_powersetIn (hρ 1)).mp hz).1).mpr ((mem_powersetIn (hρ 1)).mp hz).2⟩
  · rw [h, mem_powersetIn (hρ 1)]
    exact and_iff_right hz

/-- The power set of the natural number `n` has `2 ^ n` elements. -/
theorem size_powersetIn (n : ℕ) : size (TransitiveModel.powersetIn V (zfNat.{u} n)) = 2 ^ n := by
  have hn : zfNat.{u} n ∈ V := trans omega_mem (zfNat_mem_omega n)
  have hinj : Function.Injective (zfNat.{u}) := fun _ _ h ↦
    le_antisymm (zfNat_subset_iff.mp (h ▸ fun _ h ↦ h)) (zfNat_subset_iff.mp (h ▸ fun _ h ↦ h))
  have key : ∀ K : Finset ℕ, ∃ A ∈ V, ∀ x, x ∈ A ↔ ∃ m ∈ K, x = zfNat.{u} m := fun K ↦ by
    obtain ⟨A, hA, h⟩ := finite_mem (V := V) (K.finite_toSet.image zfNat.{u}) (by
      rintro _ ⟨m, -, rfl⟩; exact trans omega_mem (zfNat_mem_omega m))
    exact ⟨A, hA, fun x ↦ (h x).trans ⟨fun ⟨m, hm, h⟩ ↦ ⟨m, hm, h.symm⟩,
      fun ⟨m, hm, h⟩ ↦ ⟨m, hm, h.symm⟩⟩⟩
  choose F hF hmem using key
  have h : {x | x ∈ TransitiveModel.powersetIn V (zfNat.{u} n)} =
      F '' ((Finset.range n).powerset : Set (Finset ℕ)) := by
    ext A
    constructor
    · intro hA
      obtain ⟨-, hA⟩ := (mem_powersetIn hn).mp hA
      classical
      refine ⟨(Finset.range n).filter fun m ↦ zfNat.{u} m ∈ A, ?_, ZFSet.ext fun x ↦ ?_⟩
      · exact Finset.mem_powerset.mpr (Finset.filter_subset _ _)
      · rw [hmem]
        constructor
        · rintro ⟨m, hm, rfl⟩
          exact (Finset.mem_filter.mp hm).2
        · intro hx
          obtain ⟨m, hm, rfl⟩ := mem_zfNat_nat_iff.mp (hA hx)
          exact ⟨m, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hm, hx⟩, rfl⟩
    · rintro ⟨K, hK, rfl⟩
      refine (mem_powersetIn hn).mpr ⟨hF K, fun x hx ↦ ?_⟩
      obtain ⟨m, hm, rfl⟩ := (hmem K x).mp hx
      exact mem_zfNat_nat_iff.mpr ⟨m, Finset.mem_range.mp (Finset.mem_powerset.mp hK hm), rfl⟩
  rw [size, h, Function.Injective.encard_image (fun K L h ↦ ?_), Set.encard_coe_eq_coe_finsetCard,
    Finset.card_powerset, Finset.card_range]
  · norm_cast
  · ext m
    have := hmem K (zfNat m)
    rw [h, hmem L] at this
    constructor
    · intro hm
      obtain ⟨m', hm', he⟩ := this.mpr ⟨m, hm, rfl⟩
      exact hinj he ▸ hm'
    · intro hm
      obtain ⟨m', hm', he⟩ := this.mp ⟨m, hm, rfl⟩
      exact hinj he ▸ hm'

/-- The function `c` is represented by the member `γ` of the model. -/
structure Width (V : Set ZFSet.{u}) (c : ℕ → ℕ) (γ : ZFSet.{u}) : Prop where
  mem : γ ∈ V
  func : ZFSet.IsFunc ZFSet.omega ZFSet.omega γ
  val : ∀ n, ZFSet.pair (zfNat n) (zfNat (c n)) ∈ γ

omit [TransitiveModel V] in
/-- The set representing a width has only the values of the function. -/
theorem Width.eq {c : ℕ → ℕ} {γ z : ZFSet.{u}} (h : Width V c γ) {n : ℕ}
    (hz : ZFSet.pair (zfNat n) z ∈ γ) : z = zfNat (c n) :=
  (isFunction_of_isFunc h.func).2 _ _ _ hz (h.val n)

/-- A definable relation which is the graph of a function represents that function. -/
theorem exists_width {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R) {c : ℕ → ℕ}
    (h : ∀ n m : ℕ, R (zfNat n) (zfNat m) ↔ m = c n) : ∃ γ, Width V c γ := by
  refine ⟨_, pairSep_mem hR omega_mem omega_mem, ⟨fun z hz ↦ ?_, fun a ha ↦ ?_⟩, fun n ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp ha
    refine ⟨zfNat (c n), ZFSet.mem_pairSep.mpr ⟨_, ha, _, zfNat_mem_omega _, rfl, (h _ _).mpr rfl⟩,
      fun y hy ↦ ?_⟩
    obtain ⟨_, -, b, hb, he, hr⟩ := ZFSet.mem_pairSep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hb
    rw [(h _ _).mp hr]
  · exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, rfl, (h _ _).mpr rfl⟩

/-- The product of two widths is a width. -/
theorem Width.mul {c d : ℕ → ℕ} {γ δ : ZFSet.{u}} (hc : Width V c γ) (hd : Width V d δ) :
    ∃ ε, Width V (fun n ↦ c n * d n) ε := by
  have hγ := hc.mem
  have hδ := hd.mem
  have hi := definable_hasInjectionIn (V := V)
  have hdef : Definable2 V fun n m ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair n a ∈ γ ∧ ZFSet.pair n b ∈ δ ∧
      ∃ x ∈ V, (∀ z ∈ x, ∃ s ∈ a, ∃ t ∈ b, z = ZFSet.pair s t) ∧
        (∀ s ∈ a, ∀ t ∈ b, ZFSet.pair s t ∈ x) ∧
      HasInjectionIn V x m ∧ HasInjectionIn V m x := by
    zfdef [hi]
  refine exists_width hdef fun n m ↦ ?_
  have hV (k : ℕ) : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
  have hs : size (ZFSet.prod (zfNat.{u} (c n)) (zfNat (d n))) = ((c n * d n : ℕ) : ℕ∞) := by
    rw [size_prod, size_zfNat, size_zfNat]; norm_cast
  have hp := prod_mem (hV (c n)) (hV (d n))
  have h₁ : HasInjectionIn V (ZFSet.prod (zfNat.{u} (c n)) (zfNat (d n))) (zfNat m) ↔
      c n * d n ≤ m := by
    rw [hasInjectionIn_iff_size hp (hV m) (size_zfNat m ▸ ENat.natCast_ne_top m), hs, size_zfNat]
    norm_cast
  have h₂ : HasInjectionIn V (zfNat m) (ZFSet.prod (zfNat.{u} (c n)) (zfNat (d n))) ↔
      m ≤ c n * d n := by
    rw [hasInjectionIn_iff_size (hV m) hp (hs ▸ ENat.natCast_ne_top _), hs, size_zfNat]
    norm_cast
  constructor
  · rintro ⟨a, -, b, -, ha, hb, x, -, hx, hx', h, h'⟩
    obtain rfl := hc.eq ha
    obtain rfl := hd.eq hb
    have he : x = ZFSet.prod (zfNat.{u} (c n)) (zfNat (d n)) := ZFSet.ext fun z ↦
      ⟨fun h ↦ ZFSet.mem_prod.mpr (hx z h), fun h ↦ by
        obtain ⟨s, hs, t, ht, rfl⟩ := ZFSet.mem_prod.mp h
        exact hx' s hs t ht⟩
    subst he
    exact le_antisymm (h₂.mp h') (h₁.mp h)
  · rintro rfl
    exact ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, hc.val n, hd.val n, _, hp,
      fun z hz ↦ ZFSet.mem_prod.mp hz, fun s hs t ht ↦ ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩,
      h₁.mpr le_rfl, h₂.mpr le_rfl⟩

/-- The function tends to infinity. -/
def Grows (c : ℕ → ℕ) : Prop := ∀ k, ∃ m, ∀ n, m ≤ n → k ≤ c n

/-- Inverting a strictly increasing function given by the sizes of definable finite sets. -/
theorem Width.exists_inverse {c b : ℕ → ℕ} {γ : ZFSet.{u}} (hc : Width V c γ)
    {F : ZFSet.{u} → ZFSet.{u}} (hF : Definable2 V fun y x ↦ y = F x) (hFV : ∀ x ∈ V, F x ∈ V)
    (hb : ∀ n, size (F (zfNat n)) = b n) (hmono : StrictMono b) (h0 : ∀ n, b 0 ≤ c n) :
    ∃ r ρ, Width V r ρ ∧ (∀ n, b (r n) ≤ c n) ∧ (∀ n k, b k ≤ c n → k ≤ r n) := by
  let r n := Nat.findGreatest (fun k ↦ b k ≤ c n) (c n)
  have hr n : b (r n) ≤ c n := Nat.findGreatest_spec (P := fun k ↦ b k ≤ c n) (Nat.zero_le _) (h0 n)
  have hr' n k (h : b k ≤ c n) : k ≤ r n := Nat.le_findGreatest ((hmono.id_le k).trans h) h
  have hγ := hc.mem
  have hi := definable_hasInjectionIn (V := V)
  have hdef : Definable2 V fun n m ↦ ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ γ ∧
      ∀ k ∈ ZFSet.omega.{u}, ∃ y ∈ V, y = F k ∧ (HasInjectionIn V y a ↔ k ⊆ m) := by
    zfdef [hi, hF]
  have hV (k : ℕ) : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
  have h₁ (n k : ℕ) : HasInjectionIn V (F (zfNat k)) (zfNat (c n)) ↔ k ≤ r n := by
    rw [hasInjectionIn_iff_size (hFV _ (hV k)) (hV _) (size_zfNat _ ▸ ENat.natCast_ne_top _), hb,
      size_zfNat, Nat.cast_le]
    exact ⟨hr' n k, fun h ↦ (hmono.monotone h).trans (hr n)⟩
  obtain ⟨ρ, hρ⟩ := exists_width hdef (c := r) fun n m ↦ by
    constructor
    · rintro ⟨a, -, ha, h⟩
      obtain rfl := hc.eq ha
      have key k : k ≤ r n ↔ k ≤ m := by
        obtain ⟨_, -, rfl, h⟩ := h _ (zfNat_mem_omega k)
        rw [← h₁, h, zfNat_subset_iff]
      exact le_antisymm ((key m).mpr le_rfl) ((key (r n)).mp le_rfl)
    · rintro rfl
      exact ⟨_, zfNat_mem_omega _, hc.val n, fun k hk ↦ by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        exact ⟨_, hFV _ (hV k), rfl, (h₁ n k).trans zfNat_subset_iff.symm⟩⟩
  exact ⟨r, ρ, hρ, hr, hr'⟩

/-- A slowly growing width whose fourth power is below a given one. -/
theorem Width.exists_root {c : ℕ → ℕ} {γ : ZFSet.{u}} (hc : Width V c γ) (hg : Grows c)
    (h1 : ∀ n, 1 ≤ c n) :
    ∃ r ρ, Width V r ρ ∧ Grows r ∧ (∀ n, 1 ≤ r n) ∧ ∀ n, r n ^ 4 ≤ c n := by
  obtain ⟨r, ρ, hr, h₁, h₂⟩ := hc.exists_inverse (b := fun n ↦ n ^ 4)
    (F := fun x ↦ ZFSet.prod (ZFSet.prod x x) (ZFSet.prod x x))
    ((DefinablePred.eq' (.var 0) (.prod (.prod (.var 1) (.var 1)) (.prod (.var 1) (.var 1)))))
    (fun x hx ↦ prod_mem (prod_mem hx hx) (prod_mem hx hx))
    (fun n ↦ by rw [size_prod, size_prod, size_zfNat]; norm_cast; ring)
    (fun a b h ↦ Nat.pow_lt_pow_left h (by norm_num)) (fun n ↦ by simp)
  refine ⟨r, ρ, hr, fun k ↦ ?_, fun n ↦ h₂ n 1 (by simpa using h1 n), h₁⟩
  obtain ⟨m, hm⟩ := hg (k ^ 4)
  exact ⟨m, fun n hn ↦ h₂ n k (hm n hn)⟩

/-- A slowly growing width whose exponential is below a given one. -/
theorem Width.exists_log {c : ℕ → ℕ} {γ : ZFSet.{u}} (hc : Width V c γ) (hg : Grows c)
    (h1 : ∀ n, 1 ≤ c n) : ∃ r ρ, Width V r ρ ∧ Grows r ∧ ∀ n, 2 ^ r n ≤ c n := by
  obtain ⟨r, ρ, hr, h₁, h₂⟩ := hc.exists_inverse (b := fun n ↦ 2 ^ n)
    (F := TransitiveModel.powersetIn V)
    ((DefinablePred.eq' (.var 0) (.powersetIn (.var 1))))
    (fun x hx ↦ powersetIn_mem hx)
    (fun n ↦ by rw [size_powersetIn]; norm_cast)
    (fun a b h ↦ Nat.pow_lt_pow_right (by norm_num) h) (fun n ↦ by simpa using h1 n)
  refine ⟨r, ρ, hr, fun k ↦ ?_, h₁⟩
  obtain ⟨m, hm⟩ := hg (2 ^ k)
  exact ⟨m, fun n hn ↦ h₂ n k (hm n hn)⟩

/-! ### Where a width is above a number -/

/-- From the index `n` on, the values of the width `ρ` are larger than `j`. -/
def Thr (ρ j n : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, n ⊆ m → ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair m a ∈ ρ → j ∈ a

section Threshold

variable {ρ : ZFSet.{u}} {c : ℕ → ℕ}

/-- The threshold relation of a width is definable. -/
theorem definable_thr (hρ : ρ ∈ V) : Definable2 V (Thr ρ) := by
  unfold Thr
  zfdef

omit [TransitiveModel V] in
/-- The threshold relation in terms of the function represented by the width. -/
theorem Width.thr_iff (hc : Width V c ρ) (j n : ℕ) :
    Thr ρ (zfNat j) (zfNat n) ↔ ∀ m, n ≤ m → j < c m := by
  constructor
  · intro h m hm
    obtain ⟨i, hi, he⟩ := mem_zfNat_nat_iff.mp
      (h _ (zfNat_mem_omega m) (zfNat_subset_iff.mpr hm) _ (zfNat_mem_omega _) (hc.val m))
    exact zfNat_injective he ▸ hi
  · intro h m hm hnm a _ hma
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain rfl := hc.eq hma
    exact mem_zfNat_nat_iff.mpr ⟨j, h m (zfNat_subset_iff.mp hnm), rfl⟩

end Threshold

/-- Two families of sets `Z₁` and `Z₂` indexed by `ω` have a mixture in the model which agrees with
`Z₁` where the width is above `j` and with `Z₂` elsewhere. -/
theorem exists_mixture_of_subset {V : Set ZFSet.{u}} [TransitiveModel V] {Y ρ j Z₁ Z₂ : ZFSet.{u}}
    (hY : Y ∈ V) (hρ : ρ ∈ V) (hj : j ∈ V) (hm₁ : Z₁ ∈ V) (hm₂ : Z₂ ∈ V)
    (h₁ : Z₁ ⊆ ZFSet.prod ZFSet.omega Y) (h₂ : Z₂ ⊆ ZFSet.prod ZFSet.omega Y) :
    ∃ Z ∈ V, Z ⊆ ZFSet.prod ZFSet.omega Y ∧ ∀ n ∈ ZFSet.omega.{u}, ∀ x,
      (Thr ρ j n → (ZFSet.pair n x ∈ Z ↔ ZFSet.pair n x ∈ Z₁)) ∧
      (¬ Thr ρ j n → (ZFSet.pair n x ∈ Z ↔ ZFSet.pair n x ∈ Z₂)) := by
  have ht := definable_thr hρ
  let R n x := (Thr ρ j n ∧ ZFSet.pair n x ∈ Z₁) ∨ (¬ Thr ρ j n ∧ ZFSet.pair n x ∈ Z₂)
  have hi {n x} : ZFSet.pair n x ∈ ZFSet.pairSep R ZFSet.omega Y ↔ R n x := by
    rw [pair_mem_pairSep]
    refine ⟨And.right ∘ And.right, fun h ↦ ?_⟩
    have := ZFSet.pair_mem_prod.mp (h.elim (fun h ↦ h₁ h.2) fun h ↦ h₂ h.2)
    exact ⟨this.1, this.2, h⟩
  refine ⟨_, pairSep_mem (by unfold R; zfdef [ht]) omega_mem hY, fun z hz ↦ ?_, fun n _ x ↦
    ⟨fun h ↦ hi.trans ⟨fun h' ↦ h'.elim (·.2) fun h' ↦ (h'.1 h).elim, fun h' ↦ .inl ⟨h, h'⟩⟩,
      fun h ↦ hi.trans ⟨fun h' ↦ h'.elim (fun h' ↦ (h h'.1).elim) (·.2), fun h' ↦ .inr ⟨h, h'⟩⟩⟩⟩
  obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩

/-- Each function of the model on the natural numbers has a width. -/
theorem exists_width_of_mem {γ : ZFSet.{u}} (h : γ ∈ omegaFunsIn V) : ∃ c, Width V c γ := by
  obtain ⟨hm, hf⟩ := mem_omegaFunsIn.mp h
  choose c hc using fun n ↦ mem_omega_iff.mp (apply_mem_codomain hf (zfNat_mem_omega n))
  exact ⟨c, hm, hf, fun n ↦ hc n ▸ pair_apply_mem (isFunction_of_isFunc hf)
    ((dom_eq_of_isFunc hf).symm ▸ zfNat_mem_omega n)⟩

omit [TransitiveModel V] in
/-- The values of the function given by a set. -/
theorem Width.apply_eq {c : ℕ → ℕ} {γ : ZFSet.{u}} (h : Width V c γ) (n : ℕ) :
    apply γ (zfNat n) = zfNat (c n) :=
  apply_eq_of_mem (isFunction_of_isFunc h.func) (h.val n)

end TopologyByExample.Forcing.PartitionForcing
