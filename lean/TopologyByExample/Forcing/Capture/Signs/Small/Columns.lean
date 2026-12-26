/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Avoiding
public import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.Universe.AllLargePower
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Proper.Laver
import TopologyByExample.Forcing.CreatureQSet.AvoidingFamily
import TopologyByExample.Forcing.Internal.Naturals
import TopologyByExample.Forcing.PartitionForcing.Hereditary
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat

/-!
# Avoiding slaloms from a small meagre cover and a large bounding number

If `cov(ℳ) = ℵ₁ < 𝔟`, there is a family of at most `ℵ₁` functions for which no single function
predicts all members infinitely often along a certain fixed sequence. Pack countably many of
these functions into one, leaving several places per function for each argument. Then the
resulting family of length `ω₁` eventually avoids any slalom of a given width on every
sufficiently late row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel PartitionForcing CreatureQSet

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A pairing of natural numbers together with its internal graph. -/
structure Pairing (V : Set ZFSet.{u}) where
  /-- The graph of the pairing function. -/
  graph : ZFSet.{u}
  /-- The graph belongs to the model. -/
  mem : graph ∈ V
  /-- The pairing function. -/
  num : ℕ → ℕ → ℕ
  /-- The graph has the specified values. -/
  val : ∀ i j k : ℕ, ZFSet.pair (ZFSet.pair (zfNat i) (zfNat j)) (zfNat k) ∈ graph ↔
    num i j = k
  /-- Distinct pairs have distinct values. -/
  inj : ∀ {i j i' j'}, num i j = num i' j' → i = i' ∧ j = j'

/-- Every transitive model contains a pairing of its natural numbers. -/
theorem exists_pairing (V : Set ZFSet.{u}) [TransitiveModel V] : Nonempty (Pairing V) := by
  obtain ⟨d, hd, hi⟩ := hasInjectionIn_omega_prod_omega (M := V)
  obtain ⟨r, hr, hri⟩ := BorelIn.exists_index hi
  let p (i j : ℕ) := ZFSet.pair (zfNat.{u} i) (zfNat j)
  have hp (i j : ℕ) : p i j ∈ ZFSet.prod ZFSet.omega ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega j⟩
  refine ⟨d, hd, fun i j ↦ r (p i j), fun i j ↦ hr _ (hp i j), ?_⟩
  intro i j i' j' h
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp (hri _ (hp i j) _ (hp i' j') h)
  exact ⟨zfNat_injective h₁, zfNat_injective h₂⟩

omit [TransitiveModel V] in
/-- All sufficiently late rows of a pairing omit any given finite initial segment. -/
theorem Pairing.eventually_le (d : Pairing V) (k : ℕ) :
    ∀ᶠ n : ℕ in Filter.atTop, ∀ i, k ≤ d.num n i := by
  obtain ⟨m, hm⟩ := (((Set.finite_Iio k).preimage (f := fun p : ℕ × ℕ ↦ d.num p.1 p.2)
    (fun p _ q _ h ↦ Prod.ext (d.inj h).1 (d.inj h).2)).image Prod.fst).bddAbove
  refine Filter.eventually_atTop.mpr ⟨m + 1, fun n hn i ↦ ?_⟩
  by_contra! h
  exact Nat.not_lt_of_ge (hm ⟨(n, i), h, rfl⟩) hn

/-- Give distinct row numbers to the members of `X` whose index is at most `l`. -/
private theorem exists_rows {X : ZFSet.{u}} (h : HasInjectionIn V X (aleph1In V)) :
    ∃ R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 V R ∧
      (∀ l ∈ aleph1In V, ∀ i ∈ ZFSet.omega.{u}, ∀ a ∈ X, ∀ b ∈ X,
        R l i a → R l i b → a = b) ∧
      ∀ a ∈ X, ∃ ξ ∈ aleph1In V, ∀ l ∈ aleph1In V, ξ ⊆ l → ∃ i : ℕ, R l (zfNat i) a := by
  have h1 := aleph1In_mem (M := V)
  have hP := prod_mem h1 omega_mem
  have hQ := powersetIn_mem hP
  have hi := definable_isInjection (V := V)
  obtain ⟨e, he, heI⟩ := h
  obtain ⟨D, hD, hDf, hDs⟩ := exists_selector_of_definable
    (P := fun l d ↦ IsInjection (insert l l) ZFSet.omega d) h1 hQ (by zfdef [hi]) fun l hl ↦ by
      have hlV := trans h1 hl
      obtain ⟨d, hd, hdI⟩ := isCountableIn_insert hlV hlV (isCountableIn_of_mem_aleph1In hl)
      refine ⟨d, (mem_powersetIn hP).mpr ⟨hd, fun z hz ↦ ?_⟩, hdI⟩
      obtain ⟨a, ha, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hdI.1.1 hz)
      refine ZFSet.pair_mem_prod.mpr ⟨?_, hi⟩
      rcases ZFSet.mem_insert_iff.mp ha with rfl | ha
      · exact hl
      · exact isOrdinal_aleph1In.isTransitive _ hl ha
  let R (l i a : ZFSet.{u}) := ∃ d ∈ powersetIn V (ZFSet.prod (aleph1In V) ZFSet.omega),
    ZFSet.pair l d ∈ D ∧ ∃ ξ ∈ insert l l, ZFSet.pair a ξ ∈ e ∧ ZFSet.pair ξ i ∈ d
  refine ⟨R, by unfold R; zfdef, ?_, ?_⟩
  · rintro l hl i hi a ha b hb ⟨d, -, hd, ξ, hξ, haξ, hξi⟩ ⟨d', -, hd', η, hη, hbη, hηi⟩
    obtain rfl := (isFunction_of_isFunc hDf).2 _ _ _ hd hd'
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hDf) hd
    obtain rfl := (hDs l hl).2 _ hξ _ hη _ hi hξi hηi
    exact heI.2 _ ha _ hb _ (ZFSet.pair_mem_prod.mp (heI.1.1 haξ)).2 haξ hbη
  · intro a ha
    obtain ⟨ξ, haξ, -⟩ := heI.1.2 _ ha
    have hξ := (ZFSet.pair_mem_prod.mp (heI.1.1 haξ)).2
    refine ⟨ξ, hξ, fun l hl hξl ↦ ?_⟩
    have hξ' : ξ ∈ insert l l := by
      rcases (isOrdinal_aleph1In.mem hξ).mem_trichotomous (isOrdinal_aleph1In.mem hl) with h | h | h
      · exact ZFSet.mem_insert_of_mem _ h
      · exact ZFSet.mem_insert_iff.mpr (.inl h)
      · exact (ZFSet.mem_irrefl _ (hξl h)).elim
    obtain ⟨i, hi, -⟩ := (hDs l hl).1.2 _ hξ'
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp ((hDs l hl).1.1 hi)).2
    exact ⟨i, _, apply_mem_codomain hDf hl,
      pair_apply_mem (isFunction_of_isFunc hDf) ((dom_eq_of_isFunc hDf).symm ▸ hl),
      ξ, hξ', haξ, hi⟩

variable {s : ℕ → ℕ} {σ S : ZFSet.{u}}

/-- Give the entries of each section of a slalom distinct slots within the width. -/
private theorem exists_slots (hw : Width V s σ) (hS : Slim V ZFSet.omega s S) :
    ∃ U : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 V U ∧
      (∀ n t : ℕ, ∀ c c', U (zfNat n) c (zfNat t) → U (zfNat n) c' (zfNat t) → c = c') ∧
      ∀ n : ℕ, ∀ c, ZFSet.pair (zfNat n) c ∈ S → ∃ t < s n, U (zfNat n) c (zfNat t) := by
  have hω := omega_mem (M := V)
  have hP := prod_mem hω hω
  have hQ := powersetIn_mem hP
  have hB := powersetIn_mem hω
  have hσ := hw.mem
  have hSV := hS.mem
  have hi := definable_isInjection (V := V)
  let P (n r : ZFSet.{u}) := ∃ y ∈ powersetIn V ZFSet.omega, ∃ w ∈ ZFSet.omega.{u},
    (∀ c ∈ ZFSet.omega.{u}, c ∈ y ↔ ZFSet.pair n c ∈ S) ∧
      ZFSet.pair n w ∈ σ ∧ IsInjection y w r
  obtain ⟨D, hD, hDf, hDs⟩ := exists_selector_of_definable (P := P)
      hω hQ (by unfold P; zfdef [hi]) fun n hn ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    let y := ZFSet.sep (fun c ↦ ZFSet.pair (zfNat n) c ∈ S) ZFSet.omega
    have hnV := trans hω hn
    have hy : y ∈ V := sep_mem_of_definable (by zfdef) hω
    have he : {c | c ∈ y} = slice S n := Set.ext fun c ↦ ZFSet.mem_sep.trans
      (and_iff_right_of_imp fun h ↦ (ZFSet.pair_mem_prod.mp (hS.sub h)).2)
    have hc : size y ≤ size (zfNat (s n)) := by
      rw [size_zfNat, size, he]
      exact hS.bound n
    obtain ⟨r, hr, hrI⟩ := (hasInjectionIn_iff_size hy (trans hω (zfNat_mem_omega _))
      (size_zfNat _ ▸ ENat.natCast_ne_top _)).mpr hc
    refine ⟨r, (mem_powersetIn hP).mpr ⟨hr, fun z hz ↦ ?_⟩, y,
      (mem_powersetIn hω).mpr ⟨hy, ZFSet.sep_subset⟩, _, zfNat_mem_omega (s n),
      fun c h ↦ ZFSet.mem_sep.trans (and_iff_right h), hw.val n, hrI⟩
    obtain ⟨c, hc, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hrI.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hc).1,
      isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) ht⟩
  let U (n c t : ZFSet.{u}) := ∃ r ∈ powersetIn V (ZFSet.prod ZFSet.omega ZFSet.omega),
    ZFSet.pair n r ∈ D ∧ ZFSet.pair c t ∈ r
  refine ⟨U, by unfold U; zfdef, ?_, ?_⟩
  · rintro n t c c' ⟨r, -, hr, h⟩ ⟨r', -, hr', h'⟩
    obtain rfl := (isFunction_of_isFunc hDf).2 _ _ _ hr hr'
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hDf) hr
    obtain ⟨y, -, w, -, -, -, hi⟩ := hDs _ (zfNat_mem_omega n)
    obtain ⟨hc, ht⟩ := ZFSet.pair_mem_prod.mp (hi.1.1 h)
    exact hi.2 _ hc _ (ZFSet.pair_mem_prod.mp (hi.1.1 h')).1 _ ht h h'
  · intro n c hc
    have hn := zfNat_mem_omega.{u} n
    obtain ⟨y, -, w, -, hy, hw', hi⟩ := hDs _ hn
    obtain rfl := hw.eq hw'
    obtain ⟨t, ht, -⟩ := hi.1.2 _ ((hy c (ZFSet.pair_mem_prod.mp (hS.sub hc)).2).mpr hc)
    obtain ⟨t, ht', rfl⟩ := mem_zfNat_nat_iff.mp (ZFSet.pair_mem_prod.mp (hi.1.1 ht)).2
    exact ⟨t, ht', _, apply_mem_codomain hDf hn,
      pair_apply_mem (isFunction_of_isFunc hDf) ((dom_eq_of_isFunc hDf).symm ▸ hn), ht⟩

variable {C : ZFSet.{u}}

/-- Read at the coordinate reserved for row `i` and slot `t` from the `t`-th slalom entry. -/
private theorem exists_reader (hw : Width V s σ) (hS : Slim V ZFSet.omega s S)
    (d : Pairing V) (hC : C ∈ V) (hCI : IsInjection (finSeqs ZFSet.omega) ZFSet.omega C) :
    ∃ g : ℕ → ℕ, BorelIn.code.{u} g ∈ V ∧
      ∀ n : ℕ, ∀ T ∈ finSeqs ZFSet.omega.{u}, ∀ c ∈ ZFSet.omega.{u},
      ZFSet.pair T c ∈ C → ZFSet.pair (zfNat n) c ∈ S →
      ∃ t < s n, ∀ i v : ℕ, ZFSet.pair (zfNat (d.num i t)) (zfNat v) ∈ T →
        g (d.num n (d.num i t)) = v := by
  obtain ⟨U, hU, hUu, hUs⟩ := exists_slots hw hS
  have hd := d.mem
  have hF := finSeqs_mem_of_mem (omega_mem (M := V))
  let Read (k v : ZFSet.{u}) := ∃ n ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair n j) k ∈ d.graph ∧ ∃ i ∈ ZFSet.omega.{u}, ∃ t ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair i t) j ∈ d.graph ∧ ∃ c ∈ ZFSet.omega.{u}, U n c t ∧
        ∃ T ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair T c ∈ C ∧ ZFSet.pair j v ∈ T
  have hRead : Definable2 V Read := by unfold Read; zfdef [hU]
  have hu (k : ℕ) {v v'} (h : Read (zfNat k) v) (h' : Read (zfNat k) v') : v = v' := by
    simp only [Read, exists_mem_omega, d.val] at h h'
    obtain ⟨n, j, hj, i, t, ht, c, hc, T, hT, htc, hv⟩ := h
    obtain ⟨n', j', hj', i', t', ht', c', hc', T', hT', htc', hv'⟩ := h'
    obtain ⟨rfl, rfl⟩ := d.inj (hj.trans hj'.symm)
    obtain ⟨rfl, rfl⟩ := d.inj (ht.trans ht'.symm)
    obtain rfl := zfNat_injective (hUu _ _ _ _ hc hc')
    obtain rfl := hCI.2 _ hT _ hT' _ (zfNat_mem_omega c) htc htc'
    exact (finSeqs_isFunction hT).2 _ _ _ hv hv'
  obtain ⟨g, hg, hgs⟩ := BorelIn.choose_fun (M := V) (P := fun k y ↦
    ∀ v ∈ ZFSet.omega.{u}, Read k v → y = v) (by zfdef [hRead]) fun k ↦ by
      by_cases h : ∃ v : ℕ, Read (zfNat k) (zfNat v)
      · obtain ⟨v, hv⟩ := h
        exact ⟨v, fun _ _ hv' ↦ hu k hv hv'⟩
      · exact ⟨0, fun _ hv hv' ↦ (h (exists_mem_omega.mp ⟨_, hv, hv'⟩)).elim⟩
  refine ⟨g, hg, fun n T hT c hc htc hcs ↦ ?_⟩
  obtain ⟨t, ht, hu⟩ := hUs n c hcs
  refine ⟨t, ht, fun i v hv ↦ zfNat_injective.{u} (hgs _ _ (zfNat_mem_omega v) ?_)⟩
  exact ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega (d.num i t), (d.val _ _ _).mpr rfl,
    _, zfNat_mem_omega i, _, zfNat_mem_omega t, (d.val _ _ _).mpr rfl, c, hc, hu, T, hT, htc, hv⟩

variable {X : ZFSet.{u}} {f : ℕ → ℕ}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Specify the entries required in each finite table. -/
private def Table (X σ : ZFSet.{u}) (f : ℕ → ℕ) (d : Pairing V)
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (l n T : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega.{u}, i ⊆ n → ∀ a ∈ X, R l i a →
    ∀ w ∈ ZFSet.omega.{u}, ZFSet.pair n w ∈ σ → ∀ t ∈ w,
    ∀ j ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair i t) j ∈ d.graph →
    ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n j) k ∈ d.graph →
    ∀ p ∈ ZFSet.omega.{u}, ZFSet.pair k p ∈ BorelIn.code f →
    ∀ v ∈ ZFSet.omega.{u}, ZFSet.pair p v ∈ a → ZFSet.pair j v ∈ T

private theorem table_def (hX : X ∈ V) (hw : Width V s σ) (hf : BorelIn.code.{u} f ∈ V)
    (d : Pairing V) (hR : Definable3 V R) : Definable3 V (Table X σ f d R) := by
  have hd := d.mem
  have hσ := hw.mem
  unfold Table
  zfdef [hR]

private theorem exists_table (hsub : X ⊆ omegaFunsIn V) (hw : Width V s σ)
    (d : Pairing V) {l : ZFSet.{u}}
    (hR : ∀ i ∈ ZFSet.omega.{u}, ∀ a ∈ X, ∀ b ∈ X, R l i a → R l i b → a = b) (n : ℕ) :
    ∃ T ∈ finSeqs ZFSet.omega.{u}, Table X σ f d R l (zfNat n) T := by
  classical
  have h (j : ℕ) : ∃ v : ℕ, ∀ i t : ℕ, d.num i t = j →
      ∀ a : ℕ → ℕ, BorelIn.code.{u} a ∈ X → R l (zfNat i) (BorelIn.code a) →
        a (f (d.num n j)) = v := by
    by_cases he : ∃ i t : ℕ, d.num i t = j ∧
        ∃ a : ℕ → ℕ, BorelIn.code.{u} a ∈ X ∧ R l (zfNat i) (BorelIn.code a)
    · obtain ⟨i, t, rfl, a, ha, hra⟩ := he
      refine ⟨a (f (d.num n (d.num i t))), fun i' t' ht b hb hrb ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := d.inj ht
      obtain rfl := BorelIn.code_injective (hR _ (zfNat_mem_omega _) _ ha _ hb hra hrb)
      rfl
    · exact ⟨0, fun i t hj a ha hra ↦ (he ⟨i, t, hj, a, ha, hra⟩).elim⟩
  choose v hv using h
  obtain ⟨m, hm⟩ := (((Set.finite_Iic n).prod (Set.finite_Iio (s n))).image
    (fun p : ℕ × ℕ ↦ d.num p.1 p.2)).bddAbove
  refine ⟨_, BorelIn.seg_mem v (m + 1), ?_⟩
  intro i hi hin a ha hra w _ hw' t ht j hj hj' k hk hk' p hp hp' z hz hz'
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨a, rfl, -⟩ := BorelIn.exists_code_in (hsub ha)
  obtain rfl := hw.eq hw'
  obtain ⟨t, ht', rfl⟩ := mem_zfNat_nat_iff.mp ht
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨p, rfl⟩ := mem_omega_iff.mp hp
  obtain ⟨z, rfl⟩ := mem_omega_iff.mp hz
  obtain rfl := (d.val _ _ _).mp hj'
  obtain rfl := (d.val _ _ _).mp hk'
  obtain rfl := BorelIn.pair_code.mp hp'
  obtain rfl := BorelIn.pair_code.mp hz'
  exact BorelIn.pair_mem_seg.mpr ⟨(hv _ i t rfl _ ha hra).symm,
    Nat.lt_succ_of_le (hm ⟨(i, t), ⟨zfNat_subset_iff.mp hin, ht'⟩, rfl⟩)⟩

/-- A sequence of length `ω₁` of functions into `ω`. -/
structure RandomColumns (V : Set ZFSet.{u}) [TransitiveModel V] (x : ZFSet.{u}) : Prop where
  /-- The sequence is coded in the model. -/
  mem : x ∈ V
  /-- Each coordinate of each row has a unique value. -/
  val : ∀ l ∈ aleph1In V, ∀ n : ℕ, ∃ a : ℕ, ∀ b,
    ZFSet.pair l (ZFSet.pair (zfNat n) b) ∈ x ↔ b = zfNat a

/-- Choose tables in the model and code them as natural numbers. -/
private theorem exists_columns (hX : X ∈ V) (hsub : X ⊆ omegaFunsIn V)
    (hw : Width V s σ) (hf : BorelIn.code.{u} f ∈ V) (d : Pairing V)
    (hR : Definable3 V R)
    (hu : ∀ l ∈ aleph1In V, ∀ i ∈ ZFSet.omega.{u}, ∀ a ∈ X, ∀ b ∈ X,
      R l i a → R l i b → a = b)
    (hC : C ∈ V) (hCI : IsInjection (finSeqs ZFSet.omega) ZFSet.omega C) :
    ∃ x, RandomColumns V x ∧ ∀ l ∈ aleph1In V, ∀ n : ℕ, ∀ c,
      ZFSet.pair l (ZFSet.pair (zfNat n) c) ∈ x →
      ∃ T ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair T c ∈ C ∧ Table X σ f d R l (zfNat n) T := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hF := finSeqs_mem_of_mem hω
  have hT := table_def hX hw hf d hR
  let P (z T : ZFSet.{u}) := ∃ l ∈ aleph1In V, ∃ n ∈ ZFSet.omega.{u},
    z = ZFSet.pair l n ∧ Table X σ f d R l n T
  obtain ⟨D, hD, hDf, hDs⟩ := exists_selector_of_definable
      (P := P) (prod_mem h1 hω) hF (by unfold P; zfdef [hT]) fun z hz ↦ by
    obtain ⟨l, hl, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨T, hT, ht⟩ := exists_table (f := f) hsub hw d (hu _ hl) n
    exact ⟨T, hT, l, hl, _, hn, rfl, ht⟩
  let x := ZFSet.pairSep (fun l z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ c ∈ ZFSet.omega.{u},
    z = ZFSet.pair n c ∧ ∃ T ∈ finSeqs ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair l n) T ∈ D ∧ ZFSet.pair T c ∈ C)
    (aleph1In V) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hx : x ∈ V := pairSep_mem (by zfdef) h1 (prod_mem hω hω)
  have he {l n c} (h : ZFSet.pair l (ZFSet.pair n c) ∈ x) :
      ZFSet.pair (apply D (ZFSet.pair l n)) c ∈ C := by
    obtain ⟨-, -, n', -, c', -, h', T, -, hT, hC⟩ := pair_mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    rw [apply_eq_of_mem (isFunction_of_isFunc hDf) hT]
    exact hC
  refine ⟨x, ⟨hx, ?_⟩, ?_⟩
  · intro l hl n
    have hn := zfNat_mem_omega.{u} n
    have hz := ZFSet.pair_mem_prod.mpr ⟨hl, hn⟩
    have hT := apply_mem_codomain hDf hz
    obtain ⟨c, hc, -⟩ := hCI.1.2 _ hT
    have hcω := (ZFSet.pair_mem_prod.mp (hCI.1.1 hc)).2
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hcω
    refine ⟨c, fun b ↦ ⟨fun h ↦ (isFunction_of_isFunc hCI.1).2 _ _ _ (he h) hc, ?_⟩⟩
    rintro rfl
    exact pair_mem_pairSep.mpr ⟨hl, ZFSet.pair_mem_prod.mpr ⟨hn, hcω⟩, _, hn, _, hcω,
      rfl, _, hT, pair_apply_mem (isFunction_of_isFunc hDf) ((dom_eq_of_isFunc hDf).symm ▸ hz), hc⟩
  · intro l hl n c hc
    have hz := ZFSet.pair_mem_prod.mpr ⟨hl, zfNat_mem_omega n⟩
    obtain ⟨l', -, n', -, h, ht⟩ := hDs _ hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨_, apply_mem_codomain hDf hz, he hc, ht⟩

/-- A cover of size `ℵ₁` and `𝔟 > ℵ₁` supply `ω₁` columns eventually escaping any slalom
of the specified width, on all sufficiently late rows. -/
theorem columns_of_meagreCovering (hc : MeagreCoveringEqAleph1In V)
    (hb : ¬ BoundingNumberEqAleph1In V) (hw : Width V s σ) :
    ∃ x, RandomColumns V x ∧ Avoiding V s x := by
  by_contra h
  refine Covering.not_meagreCoveringEqAleph1In_of_exists_predicts hb ?_ hc
  intro X hX hsub hX1 f hf
  obtain ⟨R, hR, hu, hr⟩ := exists_rows hX1
  obtain ⟨d⟩ := exists_pairing V
  obtain ⟨C, hC, hCI⟩ := isCountableIn_finSeqs_omega (M := V)
  obtain ⟨x, hx, hxt⟩ := exists_columns hX hsub hw hf d hR hu hC hCI
  by_contra hno
  refine h ⟨x, hx, fun S hS ↦ ?_⟩
  obtain ⟨g, hg, hgs⟩ := exists_reader hw hS d hC hCI
  have hn : ¬ BorelIn.Predicts X f g := fun hp ↦ hno ⟨g, hg, hp⟩
  unfold BorelIn.Predicts at hn
  push Not at hn
  obtain ⟨a, ha, k, hk⟩ := hn
  obtain ⟨ξ, hξ, hl⟩ := hr _ ha
  refine ⟨ξ, hξ, fun l hl' hξl ↦ ?_⟩
  obtain ⟨i, hi⟩ := hl l hl' hξl
  filter_upwards [d.eventually_le k, Filter.eventually_ge_atTop i] with n hn hin
  intro c hxc hsc
  obtain ⟨T, hT, htc, ht⟩ := hxt l hl' n c hxc
  obtain ⟨t, ht', hgt⟩ := hgs n T hT c (ZFSet.pair_mem_prod.mp (hCI.1.1 htc)).2 htc hsc
  refine hk _ (hn (d.num i t)) (hgt i _ ?_).symm
  exact ht _ (zfNat_mem_omega i) (zfNat_subset_iff.mpr hin) _ ha hi _ (zfNat_mem_omega _)
    (hw.val n) _ (zfNat_mem_iff.mpr ht') _ (zfNat_mem_omega _) ((d.val _ _ _).mpr rfl)
    _ (zfNat_mem_omega _) ((d.val _ _ _).mpr rfl) _ (zfNat_mem_omega _)
    (BorelIn.pair_code.mpr rfl) _ (zfNat_mem_omega _) (BorelIn.pair_code.mpr rfl)

end TopologyByExample.Forcing.CaptureSmall
