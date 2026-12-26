/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FanCriterion.Fan
public import TopologyByExample.Forcing.PartitionForcing.Width
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.PartitionForcing.Definability
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Set.Finite.Powerset
import Mathlib.Tactic.Linarith

/-!
# Widths given by a growth function

Let `c` be a function on the finite sequences in `A` with values in the natural numbers, which
increases along extensions and which has no bound on the extensions of a sequence. Let a finite pool
of elements of `D` be given at each finite sequence. We say that a subset `X` of the pool at `t` has
width `j` if it has at most `2 ^ (j * (c t + 1))` elements, and we mark the sequences `t` at which
`c` is larger than at all proper initial segments. Then `t` has at most `c t + 1` marked initial
segments, and so the axioms for widths hold. The same sets are widths in all larger models.

The function `c` may grow as slowly as we want. The length is an example.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing
open PartitionPromise (Widths dom_seq seq_isFunction)

variable {V V' : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel V']
  {A D X γ Λ a b j s t w : ZFSet.{u}}

/-- The relation `γ` is a growth function on the finite sequences in `A`, and the relation `Λ` gives
a finite pool of elements of `D` at each of them. -/
structure Growth (V : Set ZFSet.{u}) [TransitiveModel V] (A D γ Λ : ZFSet.{u}) : Prop where
  base : A ∈ V
  range : D ∈ V
  mem : γ ∈ V
  func : ZFSet.IsFunc (finSeqs A) ZFSet.omega γ
  mono : ∀ {s t a b}, s ⊆ t → ZFSet.pair s a ∈ γ → ZFSet.pair t b ∈ γ → a ⊆ b
  unbounded : ∀ s ∈ finSeqs A, ∀ n ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs A, s ⊆ t ∧
    ∃ a, ZFSet.pair t a ∈ γ ∧ n ∈ a
  pool_mem : Λ ∈ V
  pool : ∀ t, {x | ZFSet.pair t x ∈ Λ}.Finite

/-- A growth function in a model is a growth function in each larger model. -/
theorem Growth.up (h : Growth V A D γ Λ) (hV : V ⊆ V') : Growth V' A D γ Λ :=
  ⟨hV h.base, hV h.range, hV h.mem, h.func, h.mono, h.unbounded, hV h.pool_mem, h.pool⟩

/-- The function takes a natural number as its value. -/
theorem Growth.value (h : Growth V A D γ Λ) (ht : t ∈ finSeqs A) :
    ∃ c : ℕ, ZFSet.pair t (zfNat c) ∈ γ := by
  obtain ⟨a, ha, -⟩ := h.func.2 t ht
  obtain ⟨c, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (h.func.1 ha)).2
  exact ⟨c, ha⟩

theorem Growth.unique (h : Growth V A D γ Λ) (ha : ZFSet.pair t a ∈ γ) (hb : ZFSet.pair t b ∈ γ) :
    a = b :=
  (isFunction_of_isFunc h.func).2 _ _ _ ha hb

/-- The set `X` has the width `j` at `t`. -/
def HasWidth (V : Set ZFSet.{u}) [TransitiveModel V] (γ Λ j t X : ZFSet.{u}) : Prop :=
  (∀ x ∈ X, ZFSet.pair t x ∈ Λ) ∧ ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair t a ∈ γ ∧
    HasInjectionIn V X (powersetIn V (ZFSet.prod j (insert a a)))

/-- The set of all triples `(j, (t, X))` for which `X` has the width `j` at `t`. -/
noncomputable def widthSet (V : Set ZFSet.{u}) [TransitiveModel V] (A D γ Λ : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun w ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs A, ∃ X ∈ b3FinSubsetsIn V D,
    w = ZFSet.pair j (ZFSet.pair t X) ∧ HasWidth V γ Λ j t X)
    (ZFSet.prod ZFSet.omega (ZFSet.prod (finSeqs A) (b3FinSubsetsIn V D)))

/-- The marked sequences are those at which the function has a new value. -/
def markSet (A γ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∀ s ∈ finSeqs A, s ⊆ t → s ≠ t → ∃ a ∈ ZFSet.omega.{u},
    ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair s a ∈ γ ∧ ZFSet.pair t b ∈ γ ∧ a ∈ b) (finSeqs A)

/-! ### Counting -/

/-- The power set in the model of a finite set with `n` elements has `2 ^ n` elements. -/
theorem size_powersetIn_of_size {A : ZFSet.{u}} {n : ℕ} (hA : A ∈ V) (hn : size A = n) :
    size (powersetIn V A) = (2 ^ n : ℕ) := by
  have hfin : {x | x ∈ A}.Finite := Set.finite_of_encard_eq_coe hn
  have hi : Function.Injective fun y : ZFSet.{u} ↦ {x | x ∈ y} :=
    fun _ _ he ↦ ZFSet.ext (Set.ext_iff.mp he)
  have h : (fun y : ZFSet.{u} ↦ {x | x ∈ y}) '' {y | y ∈ powersetIn V A} = 𝒫 {x | x ∈ A} := by
    ext s
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ((mem_powersetIn hA).mp hy).2
    · intro hs
      obtain ⟨y, hy, h⟩ := finite_mem (V := V) (hfin.subset hs) fun x hx ↦ trans hA (hs hx)
      exact ⟨y, (mem_powersetIn hA).mpr ⟨hy, fun x hx ↦ hs ((h x).mp hx)⟩, Set.ext h⟩
  rw [size, ← hi.encard_image, h, ← hfin.powerset.cast_ncard_eq, Set.ncard_powerset _ hfin]
  rw [size, ← hfin.cast_ncard_eq] at hn
  rw [Nat.cast_inj.mp hn]

/-- A union of at most `n` sets with at most `m` elements has at most `n * m` elements. -/
theorem encard_biUnion_le {α β : Type*} {I : Set α} {f : α → Set β} {n m : ℕ}
    (hI : I.encard ≤ n) (hf : ∀ i ∈ I, (f i).encard ≤ m) :
    (⋃ i ∈ I, f i).encard ≤ (n * m : ℕ) := by
  classical
  have hfin : I.Finite := Set.finite_of_encard_le_coe hI
  have hg (i) : ∃ F : Finset β, i ∈ I → (F : Set β) = f i ∧ F.card ≤ m := by
    by_cases hi : i ∈ I
    · have h := Set.finite_of_encard_le_coe (hf i hi)
      refine ⟨h.toFinset, fun _ ↦ ⟨h.coe_toFinset, ?_⟩⟩
      have := hf i hi
      rwa [h.encard_eq_coe_toFinset_card, Nat.cast_le] at this
    · exact ⟨∅, fun h ↦ (hi h).elim⟩
  choose g hg using hg
  have he : (⋃ i ∈ I, f i) = ((hfin.toFinset.biUnion g : Finset β) : Set β) := by
    ext x
    simp only [Set.mem_iUnion, Finset.coe_biUnion, Set.Finite.coe_toFinset]
    exact exists_congr fun i ↦ exists_congr fun hi ↦ by rw [(hg i hi).1]
  rw [he, Set.encard_coe_eq_coe_finsetCard, Nat.cast_le]
  rw [hfin.encard_eq_coe_toFinset_card, Nat.cast_le] at hI
  exact (Finset.card_biUnion_le_card_mul _ _ _ fun i hi ↦
    (hg i (hfin.mem_toFinset.mp hi)).2).trans (Nat.mul_le_mul_right _ hI)

/-- Initial segments of one sequence are comparable. -/
theorem sub_of_dom {s' : ZFSet.{u}} (hs : s ∈ finSeqs A) (ht : t ∈ finSeqs A) (hst : s ⊆ t)
    (hst' : s' ⊆ t) (hd : dom s ⊆ dom s') : s ⊆ s' := by
  intro p hp
  obtain ⟨a, b, rfl⟩ := (seq_isFunction hs).1 p hp
  obtain ⟨b', hb'⟩ := mem_dom.mp (hd (mem_dom.mpr ⟨b, hp⟩))
  exact (seq_isFunction ht).2 _ _ _ (hst' hb') (hst hp) ▸ hb'

/-- Initial segments of one sequence are comparable. -/
theorem comparable {s' : ZFSet.{u}} (hs : s ∈ finSeqs A) (hs' : s' ∈ finSeqs A)
    (ht : t ∈ finSeqs A) (hst : s ⊆ t) (hst' : s' ⊆ t) : s ⊆ s' ∨ s' ⊆ s := by
  obtain ⟨m, hm⟩ := mem_omega_iff.mp (dom_seq hs)
  obtain ⟨n, hn⟩ := mem_omega_iff.mp (dom_seq hs')
  rcases le_total m n with h | h
  · exact .inl (sub_of_dom hs ht hst hst' (by rw [hm, hn]; exact zfNat_subset_iff.mpr h))
  · exact .inr (sub_of_dom hs' ht hst' hst (by rw [hm, hn]; exact zfNat_subset_iff.mpr h))

/-- A proper initial segment is shorter. -/
theorem dom_lt (hs : s ∈ finSeqs A) (ht : t ∈ finSeqs A) (hst : s ⊆ t) (hne : s ≠ t) :
    ∃ p q : ℕ, dom s = zfNat p ∧ dom t = zfNat q ∧ p < q := by
  obtain ⟨p, hp⟩ := mem_omega_iff.mp (dom_seq hs)
  obtain ⟨q, hq⟩ := mem_omega_iff.mp (dom_seq ht)
  refine ⟨p, q, hp, hq, lt_of_not_ge fun h ↦ hne (ZFSet.ext fun x ↦ ⟨fun h ↦ hst h, fun hx ↦ ?_⟩)⟩
  exact sub_of_dom ht ht (fun _ h ↦ h) hst (by rw [hp, hq]; exact zfNat_subset_iff.mpr h) hx

/-- There are long extensions if `A` is not empty. -/
theorem exists_seq_long (hne : ∃ a, a ∈ A) (hs : s ∈ finSeqs A) (n : ℕ) :
    ∃ t ∈ finSeqs A, s ⊆ t ∧ zfNat n ⊆ dom t := by
  obtain ⟨a, ha⟩ := hne
  induction n with
  | zero => exact ⟨s, hs, fun _ h ↦ h, fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩
  | succ n ih =>
    obtain ⟨t, ht, hst, hn⟩ := ih
    obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp ht
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    have hd := dom_eq_of_isFunc hf
    have hf' : ZFSet.IsFunc (zfNat (m + 1)) A (insert (ZFSet.pair (zfNat m) a) t) := by
      refine ⟨fun p hp ↦ ?_, fun i hi ↦ ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hp with rfl | hp
        · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ha⟩
        · obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hi, hy⟩
      · rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
        · refine ⟨a, ZFSet.mem_insert _ _, fun y hy ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy with hy | hy
          · exact (ZFSet.pair_inj.mp hy).2
          · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hf.1 hy)).1).elim
        · obtain ⟨y, hy, hu⟩ := hf.2 i hi
          refine ⟨y, ZFSet.mem_insert_of_mem _ hy, fun z hz ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hz with hz | hz
          · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hz).1 ▸ hi)).elim
          · exact hu z hz
    refine ⟨_, mem_finSeqs.mpr ⟨_, zfNat_mem_omega _, hf'⟩,
      fun _ h ↦ ZFSet.mem_insert_of_mem _ (hst h), ?_⟩
    rw [hd, zfNat_subset_iff] at hn
    rw [dom_eq_of_isFunc hf', zfNat_subset_iff]
    omega

/-- There are long extensions. -/
theorem Growth.exists_long (h : Growth V A D γ Λ) (hs : s ∈ finSeqs A) (n : ℕ) :
    ∃ t ∈ finSeqs A, s ⊆ t ∧ zfNat n ⊆ dom t := by
  induction n with
  | zero => exact ⟨s, hs, fun _ h ↦ h, fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩
  | succ n ih =>
    obtain ⟨t, ht, hst, hn⟩ := ih
    obtain ⟨c, hc⟩ := h.value ht
    obtain ⟨t', ht', htt, a, ha, hca⟩ := h.unbounded t ht _ (zfNat_mem_omega c)
    obtain ⟨p, q, hp, hq, hpq⟩ := dom_lt ht ht' htt fun he ↦ by
      subst he
      obtain rfl := h.unique ha hc
      exact ZFSet.mem_irrefl _ hca
    rw [hp, zfNat_subset_iff] at hn
    exact ⟨t', ht', fun _ hx ↦ htt (hst hx), by rw [hq, zfNat_subset_iff]; omega⟩

/-- There are long marked extensions. -/
theorem Growth.exists_mark (h : Growth V A D γ Λ) (hs : s ∈ finSeqs A) {n : ZFSet.{u}}
    (hn : n ∈ ZFSet.omega.{u}) : ∃ t ∈ markSet A γ, t ∈ finSeqs A ∧ s ⊆ t ∧ n ⊆ dom t := by
  classical
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨s', hs', hss, hns⟩ := h.exists_long hs n
  obtain ⟨c, hc⟩ := h.value hs'
  obtain ⟨t, ht, hst, a, ha, hca⟩ := h.unbounded s' hs' _ (zfNat_mem_omega c)
  have hex : ∃ q : ℕ, ∃ r ∈ finSeqs A, s' ⊆ r ∧ r ⊆ t ∧ dom r = zfNat q ∧
      ∃ a, ZFSet.pair r a ∈ γ ∧ zfNat c ∈ a := by
    obtain ⟨q, hq⟩ := mem_omega_iff.mp (dom_seq ht)
    exact ⟨q, t, ht, hst, fun _ h ↦ h, hq, a, ha, hca⟩
  obtain ⟨r, hr, hsr, hrt, hq, a, ha, hca⟩ := Nat.find_spec hex
  have hmin {q : ℕ} (h : q < Nat.find hex) := Nat.find_min hex h
  obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (h.func.1 ha)).2
  refine ⟨r, ZFSet.mem_sep.mpr ⟨hr, fun s₀ h0 h0r hne ↦ ?_⟩, hr, fun _ h ↦ hsr (hss h),
    fun x hx ↦ ?_⟩
  · obtain ⟨e, he⟩ := h.value h0
    refine ⟨_, zfNat_mem_omega e, _, zfNat_mem_omega d, he, ha, ?_⟩
    simp only [zfNat_mem_zfNat_iff] at hca ⊢
    refine lt_of_le_of_lt ?_ hca
    rcases comparable h0 hs' hr h0r hsr with h' | h'
    · exact zfNat_subset_iff.mp (h.mono h' he hc)
    · obtain ⟨p, q, hp, hq', hpq⟩ := dom_lt h0 hr h0r hne
      obtain rfl := zfNat_injective (hq'.symm.trans hq)
      by_contra hlt
      exact hmin hpq ⟨s₀, h0, h', fun _ h ↦ hrt (h0r h), hp, _, he,
        (zfNat_mem_zfNat_iff _ _).mpr (not_le.mp hlt)⟩
  · obtain ⟨y, hy⟩ := mem_dom.mp (hns hx)
    exact mem_dom.mpr ⟨y, hsr hy⟩

/-! ### The widths -/

/-- The width is a bound for the number of elements. -/
theorem Growth.mem_widthSet (h : Growth V A D γ Λ) {m c : ℕ} (hc : ZFSet.pair t (zfNat c) ∈ γ) :
    ZFSet.pair (zfNat m) (ZFSet.pair t X) ∈ widthSet V A D γ Λ ↔ X ⊆ D ∧
      (∀ x ∈ X, ZFSet.pair t x ∈ Λ) ∧ size X ≤ (2 ^ (m * (c + 1)) : ℕ) := by
  have hN (n : ℕ) : zfNat.{u} n ∈ V := trans omega_mem (zfNat_mem_omega n)
  have hP := prod_mem (hN m) (hN (c + 1))
  have hs := size_powersetIn_of_size (V := V) hP (n := m * (c + 1)) (by
    rw [size_prod, size_zfNat, size_zfNat, Nat.cast_mul])
  have key (hX : X ∈ V) : HasInjectionIn V X (powersetIn V (ZFSet.prod (zfNat m)
      (insert (zfNat c) (zfNat c)))) ↔ size X ≤ (2 ^ (m * (c + 1)) : ℕ) := by
    rw [← hs]
    exact hasInjectionIn_iff_size hX (powersetIn_mem hP) (hs ▸ ENat.natCast_ne_top _)
  have ht := (ZFSet.pair_mem_prod.mp (h.func.1 hc)).1
  constructor
  · intro hw
    obtain ⟨-, j, -, t', -, X', hX', he, hw⟩ := ZFSet.mem_sep.mp hw
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨h1, a, -, ha, hi⟩ := hw
    obtain rfl := h.unique ha hc
    exact ⟨((mem_finSubsetsIn_iff h.range).mp hX').1, h1,
      (key (trans (b3FinSubsetsIn_mem h.range) hX')).mp hi⟩
  · rintro ⟨h1, h2, h3⟩
    have hX : X ∈ b3FinSubsetsIn V D :=
      (mem_finSubsetsIn_iff h.range).mpr ⟨h1, Set.finite_of_encard_le_coe h3⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _,
      ZFSet.pair_mem_prod.mpr ⟨ht, hX⟩⟩, _, zfNat_mem_omega _, t, ht, X, hX, rfl, h2, _,
        zfNat_mem_omega c, hc, (key (trans (b3FinSubsetsIn_mem h.range) hX)).mpr h3⟩

/-- Members of the set of widths are triples. -/
theorem Growth.exists_of_mem (h : Growth V A D γ Λ) (hw : w ∈ widthSet V A D γ Λ) :
    ∃ m : ℕ, ∃ t ∈ finSeqs A, ∃ X ∈ b3FinSubsetsIn V D, w = ZFSet.pair (zfNat m) (ZFSet.pair t X) ∧
      ∃ c : ℕ, ZFSet.pair t (zfNat c) ∈ γ := by
  obtain ⟨-, j, hj, t, ht, X, hX, rfl, -⟩ := ZFSet.mem_sep.mp hw
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hj
  exact ⟨m, t, ht, X, hX, rfl, h.value ht⟩

/-- The finite sets are the same in all larger models. -/
theorem fins_eq (hV : V ⊆ V') (hD : D ∈ V) : b3FinSubsetsIn V' D = b3FinSubsetsIn V D :=
  ZFSet.ext fun _ ↦ (mem_finSubsetsIn_iff (hV hD)).trans (mem_finSubsetsIn_iff hD).symm

/-- The widths are the same in all larger models. -/
theorem Growth.widthSet_eq (h : Growth V A D γ Λ) (hV : V ⊆ V') :
    widthSet V' A D γ Λ = widthSet V A D γ Λ := by
  have h' := h.up hV
  ext w
  constructor
  · intro hw
    obtain ⟨m, t, -, X, -, rfl, c, hc⟩ := h'.exists_of_mem hw
    exact (h.mem_widthSet hc).mpr ((h'.mem_widthSet hc).mp hw)
  · intro hw
    obtain ⟨m, t, -, X, -, rfl, c, hc⟩ := h.exists_of_mem hw
    exact (h'.mem_widthSet hc).mpr ((h.mem_widthSet hc).mp hw)

/-- There are countably many values if `D` is countable. -/
theorem isCountableIn_fins (hD : D ∈ V) (hc : IsCountableIn V D) :
    IsCountableIn V (b3FinSubsetsIn V D) :=
  b3_hasInjectionIn_finSubsetsIn hD omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) hc

/-- The length is a growth function if `A` is not empty. -/
theorem growth_dom (hA : A ∈ V) (hne : ∃ a, a ∈ A) (hD : D ∈ V) (hΛ : Λ ∈ V)
    (hp : ∀ t, {x | ZFSet.pair t x ∈ Λ}.Finite) :
    Growth V A D (ZFSet.pairSep (fun t n ↦ n = dom t) (finSeqs A) ZFSet.omega) Λ := by
  have hmem {t n : ZFSet.{u}} : ZFSet.pair t n ∈ ZFSet.pairSep (fun t n ↦ n = dom t) (finSeqs A)
      ZFSet.omega ↔ t ∈ finSeqs A ∧ n = dom t := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨t', ht, n', hn, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ht, h⟩
    · rintro ⟨ht, rfl⟩
      exact ⟨t, ht, _, dom_seq ht, rfl, rfl⟩
  refine ⟨hA, hD, pairSep_mem (by zfdef) (finSeqs_mem_of_mem hA) omega_mem, ⟨fun z hz ↦ ?_,
    fun t ht ↦ ⟨_, hmem.mpr ⟨ht, rfl⟩, fun y hy ↦ (hmem.mp hy).2⟩⟩, fun hst ha hb ↦ ?_,
    fun s hs n hn ↦ ?_, hΛ, hp⟩
  · obtain ⟨t, ht, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ht, hn⟩
  · rw [(hmem.mp ha).2, (hmem.mp hb).2]
    intro x hx
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact mem_dom.mpr ⟨y, hst hy⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨t, ht, hst, hnt⟩ := exists_seq_long hne hs (n + 1)
    exact ⟨t, ht, hst, _, hmem.mpr ⟨ht, rfl⟩, hnt (ZFSet.mem_insert _ _)⟩

/-- The empty set has all widths. -/
theorem Growth.empty_width (h : Growth V A D γ Λ) (ht : t ∈ finSeqs A) (m : ℕ) :
    ZFSet.pair (zfNat m) (ZFSet.pair t ∅) ∈ widthSet V A D γ Λ := by
  obtain ⟨c, hc⟩ := h.value ht
  refine (h.mem_widthSet hc).mpr ⟨fun x hx ↦ (ZFSet.notMem_empty x hx).elim,
    fun x hx ↦ (ZFSet.notMem_empty x hx).elim, ?_⟩
  have : {x | x ∈ (∅ : ZFSet.{u})} = ∅ := Set.eq_empty_iff_forall_notMem.mpr ZFSet.notMem_empty
  rw [size, this, Set.encard_empty]
  exact bot_le

/-- There are few marked initial segments. -/
theorem Growth.marks_le (h : Growth V A D γ Λ) {c : ℕ} (ht : t ∈ finSeqs A)
    (hc : ZFSet.pair t (zfNat c) ∈ γ) : {s | s ∈ markSet A γ ∧ s ⊆ t}.encard ≤ (c + 1 : ℕ) := by
  have hg (s : ZFSet.{u}) : ∃ a : ℕ, s ∈ finSeqs A → ZFSet.pair s (zfNat a) ∈ γ := by
    by_cases hs : s ∈ finSeqs A
    · exact (h.value hs).imp fun _ h _ ↦ h
    · exact ⟨0, fun h ↦ (hs h).elim⟩
  choose g hg using hg
  have hlt {s s' : ZFSet.{u}} (hs : s ∈ finSeqs A) (hs' : s' ∈ markSet A γ) (hss : s ⊆ s')
      (hne : s ≠ s') : g s ≠ g s' := fun he ↦ by
    obtain ⟨hs'', h'⟩ := ZFSet.mem_sep.mp hs'
    obtain ⟨a, -, b, -, ha, hb, hab⟩ := h' s hs hss hne
    obtain rfl := h.unique ha (hg s hs)
    obtain rfl := h.unique hb (hg s' hs'')
    exact ZFSet.mem_irrefl _ (he ▸ hab)
  refine (Set.encard_le_encard_of_injOn (f := g) (t := (Finset.range (c + 1) : Set ℕ))
    (fun s hs ↦ ?_) fun s hs s' hs' he ↦ ?_).trans ?_
  · have hsA := (ZFSet.mem_sep.mp hs.1).1
    exact Finset.mem_coe.mpr (Finset.mem_range.mpr (Nat.lt_succ_of_le
      (zfNat_subset_iff.mp (h.mono hs.2 (hg s hsA) hc))))
  · have h1 := (ZFSet.mem_sep.mp hs.1).1
    have h2 := (ZFSet.mem_sep.mp hs'.1).1
    by_contra hne
    rcases comparable h1 h2 ht hs.2 hs'.2 with h' | h'
    · exact hlt h1 hs'.1 h' hne he
    · exact hlt h2 hs.1 h' (Ne.symm hne) he.symm
  · rw [Set.encard_coe_eq_coe_finsetCard, Finset.card_range]

private theorem two_mul_le {m c : ℕ} : 2 * 2 ^ (m * (c + 1)) ≤ 2 ^ ((m + 1) * (c + 1)) := by
  rw [← pow_succ']
  exact Nat.pow_le_pow_right (by norm_num) (by nlinarith)

theorem succ_mul_le {m c : ℕ} : (c + 1) * 2 ^ (m * (c + 1)) ≤ 2 ^ ((m + 1) * (c + 1)) := by
  rw [add_mul m, one_mul, pow_add, mul_comm]
  exact Nat.mul_le_mul_left _ Nat.lt_two_pow_self.le

/-- **A growth function gives widths.** -/
theorem Growth.widths (h : Growth V A D γ Λ) :
    Widths V A (b3FinSubsetsIn V D) (markSet A γ) (widthSet V A D γ Λ) := by
  have hS := finSeqs_mem_of_mem h.base
  have hB := b3FinSubsetsIn_mem h.range
  have hγ := h.mem
  have hΛ := h.pool_mem
  have hi := definable_hasInjectionIn (V := V)
  have hω := omega_mem (M := V)
  refine ⟨h.base, hB, sep_mem_of_definable (by zfdef) hS, ZFSet.sep_subset, ?_, fun w hw ↦ ?_,
    fun j t ↦ ?_, fun {j t X} hw ↦ ?_, fun {j t X X'} hw hw' ↦ ?_, fun j hj t ht U _ f hf hU ↦ ?_,
    fun s hs n hn ↦ ?_⟩
  · have hR : DefinablePred V fun ρ ↦ HasWidth V γ Λ (ρ 0) (ρ 1) (ρ 2) := by
      unfold HasWidth
      refine .and (by zfdef) (.bex' (.const hω) (.and (by zfdef) ?_))
      exact hi.app (.var 3) (.powersetIn (.prod (.var 1) (.succ (.var 0))))
    have hR' : Definable3 V (HasWidth V γ Λ) := hR
    refine sep_mem_of_definable ?_ (prod_mem hω (prod_mem hS hB))
    zfdef [hR']
  · obtain ⟨m, t, ht, X, hX, rfl, -⟩ := h.exists_of_mem hw
    exact ⟨_, zfNat_mem_omega m, t, ht, X, hX, rfl⟩
  · by_cases hne : ∃ X, ZFSet.pair j (ZFSet.pair t X) ∈ widthSet V A D γ Λ
    · obtain ⟨X₀, h0⟩ := hne
      obtain ⟨m, t', -, X', -, he, c, hc⟩ := h.exists_of_mem h0
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he'
      refine Set.Finite.of_finite_image (f := fun X : ZFSet.{u} ↦ {x | x ∈ X})
        ((h.pool t).finite_subsets.subset ?_) fun X _ X' _ he ↦ ZFSet.ext (Set.ext_iff.mp he)
      rintro _ ⟨X, hX, rfl⟩
      exact ((h.mem_widthSet hc).mp hX).2.1
    · exact Set.Finite.subset Set.finite_empty fun X hX ↦ hne ⟨X, hX⟩
  · obtain ⟨m, t', -, X', -, he, c, hc⟩ := h.exists_of_mem hw
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨h1, h2, h3⟩ := (h.mem_widthSet hc).mp hw
    refine (h.mem_widthSet (m := m + 1) hc).mpr ⟨h1, h2, h3.trans (Nat.cast_le.mpr ?_)⟩
    exact (Nat.le_mul_of_pos_left _ (by norm_num)).trans two_mul_le
  · obtain ⟨m, t', -, X₁, -, he, c, hc⟩ := h.exists_of_mem hw
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨h1, h2, h3⟩ := (h.mem_widthSet hc).mp hw
    obtain ⟨h1', h2', h3'⟩ := (h.mem_widthSet hc).mp hw'
    refine (h.mem_widthSet (m := m + 1) hc).mpr ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim
      (fun h ↦ h1 h) fun h ↦ h1' h, fun x hx ↦ (ZFSet.mem_union.mp hx).elim (h2 x) (h2' x), ?_⟩
    have he : {x | x ∈ X ∪ X'} = {x | x ∈ X} ∪ {x | x ∈ X'} := Set.ext fun _ ↦ ZFSet.mem_union
    rw [size, he]
    refine (Set.encard_union_le _ _).trans ((add_le_add h3 h3').trans ?_)
    rw [← Nat.cast_add, Nat.cast_le, ← two_mul]
    exact two_mul_le
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨c, hc⟩ := h.value ht
    have hf' (s) (hs : s ∈ markSet A γ ∧ s ⊆ t) := (h.mem_widthSet hc).mp (hf s hs.1 hs.2)
    refine (h.mem_widthSet (m := m + 1) hc).mpr ⟨fun x hx ↦ ?_, fun x hx ↦ ?_, ?_⟩
    · obtain ⟨s, h1, h2, h3⟩ := (hU x).mp hx
      exact (hf' s ⟨h1, h2⟩).1 h3
    · obtain ⟨s, h1, h2, h3⟩ := (hU x).mp hx
      exact (hf' s ⟨h1, h2⟩).2.1 x h3
    · refine le_trans (Set.encard_le_encard fun x hx ↦ ?_) ((encard_biUnion_le
        (h.marks_le ht hc) (f := fun s ↦ {x | x ∈ f s}) fun s hs ↦ (hf' s hs).2.2).trans
          (Nat.cast_le.mpr succ_mul_le))
      obtain ⟨s, h1, h2, h3⟩ := (hU x).mp hx
      exact Set.mem_biUnion (show s ∈ {s | s ∈ markSet A γ ∧ s ⊆ t} from ⟨h1, h2⟩) h3
  · exact h.exists_mark hs hn

end TopologyByExample.Forcing.FanIteration
