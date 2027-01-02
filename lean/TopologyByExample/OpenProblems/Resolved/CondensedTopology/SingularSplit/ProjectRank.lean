/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Branch
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Colors
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Capture.Frame.Traces.Compression
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Ranks of the points of a countable compact set

A countable closed set of reals in a transitive model has an enumeration and a function to the
countable ordinals of the model with the following property. In every cylinder, the point of least
index has a larger rank than all other points of the set. The least points of longer and longer
cylinders around a given real are therefore eventually constant. In particular a countable closed
set remains closed in every larger model.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project

open Forcing Forcing.TransitiveModel Forcing.FilterMiller SplitModel SplitModel.TraceFamily

/-- The first digits of two functions agree. -/
def Agree (n x y : ZFSet.{u}) : Prop := ∀ k ∈ n, apply x k = apply y k

theorem agree_iff {n : ℕ} {x y : ZFSet.{u}} :
    Agree (zfNat n) x y ↔ ∀ k < n, apply x (zfNat k) = apply y (zfNat k) := by
  constructor
  · exact fun h k hk ↦ h _ (zfNat_mem_iff.2 hk)
  intro h k hk
  obtain ⟨k, rfl⟩ := mem_omega_iff.1 (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hk)
  exact h k (zfNat_mem_iff.1 hk)

theorem Agree.symm {n x y : ZFSet.{u}} (h : Agree n x y) : Agree n y x := fun k hk ↦ (h k hk).symm

theorem Agree.trans {n x y z : ZFSet.{u}} (h : Agree n x y) (h' : Agree n y z) : Agree n x z :=
  fun k hk ↦ (h k hk).trans (h' k hk)

theorem Agree.mono {m n x y : ZFSet.{u}} (h : Agree n x y) (hm : m ⊆ n) : Agree m x y :=
  fun k hk ↦ h k (hm hk)

theorem Agree.of_le {m n : ℕ} {x y : ZFSet.{u}} (h : Agree (zfNat n) x y) (hm : m ≤ n) :
    Agree (zfNat m) x y := h.mono (zfNat_subset_iff.2 hm)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {K x y s : ZFSet.{u}}

theorem real_ext (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x)
    (hy : ZFSet.IsFunc ZFSet.omega (zfNat 2) y) (h : ∀ n : ℕ, Agree (zfNat n) x y) : x = y := by
  refine isFunc_ext hx hy fun k hk ↦ ?_
  obtain ⟨k, rfl⟩ := mem_omega_iff.1 hk
  exact agree_iff.1 (h (k + 1)) k (Nat.lt_succ_self k)

/-- The node of length `n` below a real is below another one if the first digits agree. -/
theorem restrict_subset_iff (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x)
    (hy : ZFSet.IsFunc ZFSet.omega (zfNat 2) y) {n : ℕ} :
    restrict x (zfNat n) ⊆ y ↔ Agree (zfNat n) x y := by
  constructor
  · intro h k hk
    have hk' := isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hk
    exact ((pair_mem_iff_apply_eq hy hk').1
      (h (pair_mem_restrict.2 ⟨pair_apply_mem_of_isFunc hx hk', hk⟩))).symm
  intro h z hz
  obtain ⟨hz, k, hk, b, rfl⟩ := mem_restrict.1 hz
  have hk' := isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hk
  exact (pair_mem_iff_apply_eq hy hk').2 ((h k hk).symm.trans ((pair_mem_iff_apply_eq hx hk').1 hz))

/-- A node below a real is decided by finitely many digits. -/
theorem node_below (hs : s ∈ rndBinSeqs) (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x)
    (hsx : s ⊆ x) : ∃ n : ℕ, ∀ y, ZFSet.IsFunc ZFSet.omega (zfNat 2) y →
      Agree (zfNat n) x y → s ⊆ y := by
  obtain ⟨n, hn⟩ := (extend_prefix hs hsx).exists
  exact ⟨n, fun y hy h ↦ fun _ hz ↦ (restrict_subset_iff hx hy).2 h (hn hz)⟩

theorem closed_iff (hK : K ⊆ cantorRealsIn V) :
    Closed V K ↔ ∀ x ∈ cantorRealsIn V, x ∉ K → ∃ n : ℕ, ∀ y ∈ K, ¬ Agree (zfNat n) x y := by
  refine forall₂_congr fun x hx ↦ imp_congr_right fun hxK ↦ ?_
  have hx' := (mem_cantorRealsIn.1 hx).2
  constructor
  · rintro ⟨s, hs, hsx, h⟩
    obtain ⟨n, hn⟩ := node_below hs hx' hsx
    exact ⟨n, fun y hy h' ↦ h y hy (hn y (mem_cantorRealsIn.1 (hK hy)).2 h')⟩
  rintro ⟨n, h⟩
  exact ⟨_, restrict_mem_rndBinSeqs_of_cantor hx' n, fun _ hz ↦ (mem_restrict.1 hz).1,
    fun y hy h' ↦ h y hy ((restrict_subset_iff hx' (mem_cantorRealsIn.1 (hK hy)).2).1 h')⟩

/-- Indices and ranks for a set of reals. In every cylinder the point of least index has a larger
rank than all other points. -/
structure Ranking (K : ZFSet.{u}) (idx : ZFSet.{u} → ℕ) (ρ : ZFSet.{u} → ZFSet.{u})
    (δ : ZFSet.{u}) : Prop where
  inj : ∀ x ∈ K, ∀ y ∈ K, idx x = idx y → x = y
  mem : ∀ x ∈ K, ρ x ∈ δ
  drop : ∀ n : ℕ, ∀ x ∈ K, ∀ y ∈ K, Agree (zfNat n) x y →
    (∀ z ∈ K, Agree (zfNat n) x z → idx x ≤ idx z) → y ≠ x → ρ y ∈ ρ x

/-- The first real is the point of least index in some cylinder around the second one. -/
def Below (K h x y : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, Agree n x y ∧ (∀ z ∈ K, Agree n x z → apply h x ⊆ apply h z) ∧ y ≠ x

theorem def_agree : Definable3 V Agree := by
  unfold Agree
  zfdef

theorem def_below {h : ZFSet.{u}} (hK : K ∈ V) (hh : h ∈ V) : Definable2 V (Below K h) := by
  unfold Below
  zfdef [def_agree]

/-- There is no infinite sequence of points in the model each of which lies below the previous
one. -/
theorem no_descent {h g : ZFSet.{u}} (hKs : K ⊆ cantorRealsIn V)
    (hcl : Closed V K) (hh : ZFSet.IsFunc K ZFSet.omega h)
    (hi : ∀ x ∈ K, ∀ y ∈ K, apply h x = apply h y → x = y) (hg : g ∈ V)
    (hgf : ZFSet.IsFunc ZFSet.omega K g)
    (hd : ∀ k ∈ ZFSet.omega, Below K h (apply g k) (apply g (insert k k))) : False := by
  let x (n : ℕ) := apply g (zfNat n)
  have hx (n : ℕ) : x n ∈ K := apply_mem_codomain hgf (zfNat_mem_omega n)
  have hr (n : ℕ) := (mem_cantorRealsIn.1 (hKs (hx n))).2
  have hv {z} (hz : z ∈ K) : ∃ m : ℕ, apply h z = zfNat m :=
    mem_omega_iff.1 (apply_mem_codomain hh hz)
  have hB (n : ℕ) : ∃ N : ℕ, Agree (zfNat N) (x n) (x (n + 1)) ∧
      (∀ z ∈ K, Agree (zfNat N) (x n) z → apply h (x n) ⊆ apply h z) ∧ x (n + 1) ≠ x n := by
    obtain ⟨N, hN, h'⟩ := hd _ (zfNat_mem_omega n)
    obtain ⟨N, rfl⟩ := mem_omega_iff.1 hN
    exact ⟨N, h'⟩
  choose N hN hleast hne using hB
  choose i hi' using fun n ↦ hv (hx n)
  have hstep (n : ℕ) : N n < N (n + 1) := by
    by_contra! hle
    have h1 := hleast (n + 1) _ (hx n) ((hN n).symm.of_le hle)
    have h2 := hleast n _ (hx (n + 1)) (hN n)
    exact hne n (hi _ (hx _) _ (hx _) (ZFSet.ext fun _ ↦ ⟨fun h ↦ h1 h, fun h ↦ h2 h⟩))
  have hNm : StrictMono N := strictMono_nat_of_lt_succ hstep
  have hagr (n k : ℕ) : Agree (zfNat (N n)) (x n) (x (n + k)) := by
    induction k with
    | zero => exact fun _ _ ↦ rfl
    | succ k ih => exact ih.trans ((hN (n + k)).of_le (hNm.monotone (Nat.le_add_right n k)))
  have himono : StrictMono i := by
    refine strictMono_nat_of_lt_succ fun n ↦ ?_
    have h2 := hleast n _ (hx (n + 1)) (hN n)
    rw [hi', hi', zfNat_subset_iff] at h2
    refine lt_of_le_of_ne h2 fun he ↦ hne n (hi _ (hx _) _ (hx _) ?_)
    rw [hi', hi', he]
  -- the limit
  let l := ZFSet.pairSep (fun k b ↦ apply (apply g (insert k k)) k = b) ZFSet.omega (zfNat 2)
  have h2 : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hlV : l ∈ V := pairSep_mem (by zfdef) omega_mem h2
  have hlf : ZFSet.IsFunc ZFSet.omega (zfNat 2) l := by
    refine ⟨fun z hz ↦ ?_, fun k hk ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl, _⟩ := ZFSet.mem_pairSep.1 hz
      exact ZFSet.pair_mem_prod.2 ⟨ha, hb⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.1 hk
    exact ⟨_, pair_mem_pairSep.2 ⟨hk, apply_mem_codomain (hr (k + 1)) hk, rfl⟩,
      fun b hb ↦ (pair_mem_pairSep.1 hb).2.2.symm⟩
  have hla (k : ℕ) : apply l (zfNat k) = apply (x (k + 1)) (zfNat k) :=
    apply_eq_of_mem (isFunction_of_isFunc hlf) (pair_mem_pairSep.2 ⟨zfNat_mem_omega k,
      apply_mem_codomain (hr (k + 1)) (zfNat_mem_omega k), rfl⟩)
  have hl (n : ℕ) : Agree (zfNat (N n)) (x n) l := by
    refine agree_iff.2 fun k hk ↦ ?_
    rw [hla]
    rcases le_total n (k + 1) with hle | hle
    · obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_le hle
      rw [hj]
      exact agree_iff.1 (hagr n j) k hk
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hle
    refine (agree_iff.1 (hagr (k + 1) j) k ?_).symm
    exact lt_of_lt_of_le (Nat.lt_succ_self k) (hNm.id_le (k + 1))
  have hlK : l ∈ K := by
    by_contra hn
    obtain ⟨n, hn⟩ := (closed_iff hKs).1 hcl l (mem_cantorRealsIn.2 ⟨hlV, hlf⟩) hn
    exact hn _ (hx n) ((hl n).symm.of_le (hNm.id_le n))
  obtain ⟨m, hm⟩ := hv hlK
  have h3 := hleast (m + 1) l hlK (hl (m + 1))
  rw [hi', hm, zfNat_subset_iff] at h3
  exact absurd (himono.id_le (m + 1)) (by simp only [id_eq]; omega)

/-- Every countable closed set of reals has countable ranks. -/
theorem exists_ranking (hK : K ∈ V) (hKs : K ⊆ cantorRealsIn V) (hc : IsCountableIn V K)
    (hcl : Closed V K) : ∃ idx ρ, Ranking K idx ρ (aleph1In V) := by
  classical
  obtain ⟨h, hh, hhf, hinj⟩ := hc
  have hi : ∀ x ∈ K, ∀ y ∈ K, apply h x = apply h y → x = y := fun x hx y hy he ↦
    hinj x hx y hy _ (apply_mem_codomain hhf hx) (pair_apply_mem_of_isFunc hhf hx)
      (he ▸ pair_apply_mem_of_isFunc hhf hy)
  have hb : Definable2 V (Below K h) := def_below hK hh
  have hω₁ : aleph1In V ∈ V := aleph1In_mem
  have ho : ZFSet.IsOrdinal (aleph1In V) := isOrdinal_aleph1In
  let Add (r α x : ZFSet.{u}) := ∃ β ∈ α, ∀ y ∈ K, Below K h x y → y ∈ apply r β
  have had : Definable3 V Add := by unfold Add; zfdef [hb]
  have hd : Definable3 V fun α r Y ↦ ∀ x ∈ K, x ∈ Y ↔ Add r α x := by zfdef [had]
  obtain ⟨f, hf, hff, hf'⟩ := exists_recursion_of_definable hω₁ ho
    (powersetIn_mem hK) ((mem_powersetIn hK).2 ⟨empty_mem V, ZFSet.empty_subset _⟩) hd
  have hrule (α) (hα : α ∈ aleph1In V) (x) (hx : x ∈ K) : x ∈ apply f α ↔ Add f α x := by
    have hv := TransitiveModel.trans hω₁ hα
    have hr' := restrict_mem hf hv
    have hA : Definable1 V (Add (restrict f α) α) := by zfdef [had]
    have he := hf' _ hα ⟨_, (mem_powersetIn hK).2 ⟨sep_mem_of_definable hA hK, ZFSet.sep_subset⟩,
      fun _ ha ↦ ZFSet.mem_sep.trans (and_iff_right ha)⟩ x hx
    refine he.trans (exists_congr fun β ↦ and_congr_right fun hβ ↦ ?_)
    rw [CaptureTraces.read_restrict hff (ho.isTransitive _ hα) hβ]
  have hmono {α β} (hβ : β ∈ aleph1In V) (hα : α ∈ β) {x} (hx : x ∈ K) (hm : x ∈ apply f α) :
      x ∈ apply f β := by
    have hα' := ho.isTransitive _ hβ hα
    obtain ⟨γ, hγ, hr⟩ := (hrule _ hα' _ hx).1 hm
    exact (hrule _ hβ _ hx).2 ⟨γ, (ho.mem hβ).isTransitive _ hα hγ, hr⟩
  -- every point receives a rank
  have hall : ∀ x ∈ K, ∃ α ∈ aleph1In V, x ∈ apply f α := by
    by_contra! hn
    obtain ⟨x₀, hx₀, hn₀⟩ := hn
    let A := ZFSet.sep (fun x ↦ ∀ α ∈ aleph1In V, x ∉ apply f α) K
    have hA : A ∈ V := sep_mem_of_definable (by zfdef) hK
    have hAm {x} : x ∈ A ↔ x ∈ K ∧ ∀ α ∈ aleph1In V, x ∉ apply f α := ZFSet.mem_sep
    obtain ⟨g, hg, hgf, -, hgs⟩ := exists_sequence_of_definable hA (hAm.2 ⟨hx₀, hn₀⟩)
      (R := fun _ x y ↦ Below K h x y) (by zfdef [hb]) (fun _ _ x hx ↦ by
        obtain ⟨hxK, hxn⟩ := hAm.1 hx
        by_contra! hno
        have hxV := TransitiveModel.trans hK hxK
        let I := ZFSet.sep (fun y ↦ Below K h x y) K
        have hI : I ∈ V := sep_mem_of_definable (by zfdef [hb]) hK
        have hIc : IsCountableIn V I := isCountableIn_of_subset hI hK ZFSet.sep_subset
          ⟨h, hh, hhf, hinj⟩
        obtain ⟨α, hα, h'⟩ := exists_countable_bound hI hIc (R := fun y γ ↦ y ∈ apply f γ)
          (by zfdef) fun y hy ↦ by
            obtain ⟨hyK, hy⟩ := ZFSet.mem_sep.1 hy
            by_contra! hyn
            exact hno y (hAm.2 ⟨hyK, hyn⟩) hy
        refine hxn _ (succ_mem_aleph1 hα) ((hrule _ (succ_mem_aleph1 hα) _ hxK).2
          ⟨α, ZFSet.mem_insert _ _, fun y hy hyb ↦ ?_⟩)
        obtain ⟨γ, hγ, hm⟩ := h' y (ZFSet.mem_sep.2 ⟨hy, hyb⟩)
        exact hmono hα hγ hy hm)
    exact no_descent hKs hcl hhf hi hg (isFunc_mono hgf fun _ hz ↦ (hAm.1 hz).1) hgs
  have hmin : ∀ x ∈ K, ∃ α ∈ aleph1In V, x ∈ apply f α ∧ ∀ β ∈ α, x ∉ apply f β := by
    intro x hx
    obtain ⟨α, hα, hm⟩ := hall x hx
    induction α using ZFSet.inductionOn with
    | h α ih =>
      by_cases hex : ∃ β ∈ α, x ∈ apply f β
      · obtain ⟨β, hβ, h'⟩ := hex
        exact ih β hβ (ho.isTransitive _ hα hβ) h'
      push Not at hex
      exact ⟨α, hα, hm, hex⟩
  choose! ρ hρ hρm hρl using hmin
  refine ⟨fun x ↦ nt (apply h x), ρ, fun x hx y hy he ↦ hi x hx y hy ?_, hρ,
    fun n x hx y hy hxy hl hne ↦ ?_⟩
  · obtain ⟨a, ha⟩ := mem_omega_iff.1 (apply_mem_codomain hhf hx)
    obtain ⟨b, hb⟩ := mem_omega_iff.1 (apply_mem_codomain hhf hy)
    simp only [ha, hb, nt_zfNat] at he ⊢
    rw [he]
  have hbel : Below K h x y := by
    refine ⟨_, zfNat_mem_omega n, hxy, fun z hz hxz ↦ ?_, hne⟩
    have h' := hl z hz hxz
    obtain ⟨a, ha⟩ := mem_omega_iff.1 (apply_mem_codomain hhf hx)
    obtain ⟨b, hb⟩ := mem_omega_iff.1 (apply_mem_codomain hhf hz)
    simp only [ha, hb, nt_zfNat] at h' ⊢
    exact zfNat_subset_iff.2 h'
  obtain ⟨β, hβ, h'⟩ := (hrule _ (hρ x hx) x hx).1 (hρm x hx)
  have hm := h' y hy hbel
  have hβ' := ho.isTransitive _ (hρ x hx) hβ
  rcases (ho.mem (hρ y hy)).mem_trichotomous (ho.mem hβ') with h1 | h1 | h1
  · exact (ho.mem (hρ x hx)).isTransitive _ hβ h1
  · exact h1 ▸ hβ
  exact (hρl y hy _ h1 hm).elim

/-- A sequence of points whose rank drops whenever the point changes is eventually constant. -/
theorem eventually_const {t : ℕ → ZFSet.{u}} {r : ℕ → ZFSet.{u}}
    (h : ∀ n, t (n + 1) = t n ∧ r (n + 1) = r n ∨ r (n + 1) ∈ r n) : ∃ m, ∀ n ≥ m, t n = t m := by
  obtain ⟨m, hm⟩ : ∃ m, ∀ n, r (m + n) ∉ r m := by
    by_contra! hn
    choose g hg using hn
    have : ∀ a : ZFSet.{u}, ∀ m, r m ≠ a := by
      intro a
      induction a using ZFSet.inductionOn with
      | h a ih => exact fun m he ↦ ih _ (he ▸ hg m) _ rfl
    exact this _ 0 rfl
  have key (n : ℕ) : t (m + n) = t m ∧ r (m + n) = r m := by
    induction n with
    | zero => exact ⟨rfl, rfl⟩
    | succ n ih =>
      rcases h (m + n) with h' | h'
      · exact ⟨h'.1.trans ih.1, h'.2.trans ih.2⟩
      exact (hm (n + 1) (ih.2 ▸ h')).elim
  refine ⟨m, fun n hn ↦ ?_⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  exact (key k).1

/-- Every cylinder around a real which meets the set contains a point of least index. -/
theorem exists_top (idx : ZFSet.{u} → ℕ) {n : ℕ} (h : ∃ y ∈ K, Agree (zfNat n) x y) :
    ∃ y ∈ K, Agree (zfNat n) x y ∧ ∀ z ∈ K, Agree (zfNat n) y z → idx y ≤ idx z := by
  classical
  obtain ⟨y, hy, hxy⟩ := h
  have hex : ∃ i, ∃ y ∈ K, Agree (zfNat n) x y ∧ idx y = i := ⟨_, y, hy, hxy, rfl⟩
  obtain ⟨y, hy, h1, h2⟩ := Nat.find_spec hex
  exact ⟨y, hy, h1, fun z hz h3 ↦ h2 ▸ Nat.find_min' hex ⟨z, hz, h1.trans h3, rfl⟩⟩

/-- A real all of whose cylinders meet a ranked set belongs to it, and it is the point of least
index in all small cylinders. The real may belong to a larger model. -/
theorem Ranking.limit {idx ρ δ} (h : Ranking K idx ρ δ)
    (hK : ∀ y ∈ K, ZFSet.IsFunc ZFSet.omega (zfNat 2) y)
    (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x) (hn : ∀ n : ℕ, ∃ y ∈ K, Agree (zfNat n) x y) :
    x ∈ K ∧ ∃ m : ℕ, ∀ n ≥ m, ∀ z ∈ K, Agree (zfNat n) x z → idx x ≤ idx z := by
  choose t ht hxt hl using fun n ↦ exists_top idx (hn n)
  obtain ⟨m, hm⟩ := eventually_const (t := t) (r := fun n ↦ ρ (t n)) fun n ↦ by
    by_cases he : t (n + 1) = t n
    · exact Or.inl ⟨he, congrArg ρ he⟩
    have h1 := (hxt (n + 1)).of_le (Nat.le_succ n)
    exact Or.inr (h.drop n _ (ht n) _ (ht (n + 1)) ((hxt n).symm.trans h1) (hl n) he)
  have he : x = t m := real_ext hx (hK _ (ht m)) fun n ↦ by
    have := hxt (max m n)
    rw [hm _ (le_max_left _ _)] at this
    exact this.of_le (le_max_right _ _)
  refine ⟨he ▸ ht m, m, fun n hn ↦ ?_⟩
  have := hl n
  rwa [hm n hn, ← he] at this

/-- A real outside a ranked set is separated from it by finitely many digits. The real may belong
to a larger model. -/
theorem Ranking.separates {idx ρ δ} (h : Ranking K idx ρ δ)
    (hK : ∀ y ∈ K, ZFSet.IsFunc ZFSet.omega (zfNat 2) y)
    (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x) (hxK : x ∉ K) :
    ∃ n : ℕ, ∀ y ∈ K, ¬ Agree (zfNat n) x y := by
  by_contra! hn
  exact hxK (h.limit hK hx hn).1

/-- A countable closed set of reals is closed in every larger model. -/
theorem closed_up (hVW : V ⊆ W) (hK : K ∈ V) (hKs : K ⊆ cantorRealsIn V) (hc : IsCountableIn V K)
    (hcl : Closed V K) : Closed W K := by
  obtain ⟨idx, ρ, h⟩ := exists_ranking hK hKs hc hcl
  have hf (y) (hy : y ∈ K) := (mem_cantorRealsIn.1 (hKs hy)).2
  refine (closed_iff fun y hy ↦ mem_cantorRealsIn.2
    ⟨hVW (TransitiveModel.trans hK hy), hf y hy⟩).2 fun x hx hxK ↦ ?_
  exact h.separates hf (mem_cantorRealsIn.1 hx).2 hxK

assert_standard_axioms closed_up

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project
