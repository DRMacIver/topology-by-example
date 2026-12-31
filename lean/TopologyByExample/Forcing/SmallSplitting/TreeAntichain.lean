/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Combinatorics.DeltaSystem
public import TopologyByExample.Forcing.SmallSplitting.TreeDense
import TopologyByExample.Forcing.FiniteNorm.Decide
import TopologyByExample.Forcing.IndependentSplitting.Covering

/-!
# Uncountable sets of finite modifications

`pairs M` is the set of the pairs `(α, σ)` of a countable ordinal and a finite set which decides
some of the values at the elements of `α`. Given a condition and an uncountable set of pairs in the
ground model, some stronger condition forces for two of the pairs, with different first members,
that the functions for one of them extend the functions for the other one (`exists_same`).

For each pair collect the finitely many places `β` at which `σ` decides a value or `e α β` lies
below the length of the condition, together with these data. A `Δ`-system of these finite sets
contains two of them such that the second one has no element below the first ordinal outside the
root. So the data fit together, as `exists_same_of_parts` requires.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CohenTree

open TransitiveModel FilterMiller CccPrecaliber CohenReal

variable {M : Set ZFSet.{u}} [TransitiveModel M] {e : ZFSet.{u} → ZFSet.{u} → ℕ}
  {α σ η τ β w : ZFSet.{u}}

/-- The finite set `σ` decides only values at elements of `α`. -/
def IsPart (α σ : ZFSet.{u}) : Prop :=
  ∀ z ∈ σ, ∃ β ∈ α, ∃ i v, i < 2 ∧ v < 2 ∧ z = ZFSet.pair β (en (Nat.pair i v))

variable (M) in
/-- The pairs of a countable ordinal and a finite set which decides values at its elements. -/
noncomputable def pairs : ZFSet.{u} :=
  ZFSet.pairSep IsPart (aleph1In M) (finSubsetsIn M (ZFSet.prod (aleph1In M) ZFSet.omega))

theorem hen (a : (ℕ → ZFSet.{u}) → ℕ) (ha : FilterMiller.Term M a) : DefTerm M (fun ρ ↦ en (a ρ)) :=
  .en ha

theorem fin_mem : finSubsetsIn M (ZFSet.prod (aleph1In M) ZFSet.omega) ∈ M :=
  finSubsetsIn_mem (prod_mem aleph1In_mem omega_mem)

theorem definable_isPart : Definable2 M IsPart := by
  have h0 := empty_mem M
  unfold IsPart
  zfdef [hen]

theorem pairs_mem : pairs M ∈ M := pairSep_mem definable_isPart aleph1In_mem fin_mem

theorem mem_pairs : ZFSet.pair α σ ∈ pairs M ↔ α ∈ aleph1In M ∧
    σ ∈ finSubsetsIn M (ZFSet.prod (aleph1In M) ZFSet.omega) ∧ IsPart α σ := by
  refine ZFSet.mem_pairSep.trans ⟨fun ⟨α', h1, σ', h2, he, h⟩ ↦ ?_, fun ⟨h1, h2, h⟩ ↦
    ⟨α, h1, σ, h2, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨h1, h2, h⟩

theorem pred_dec {s b : (ℕ → ZFSet.{u}) → ZFSet.{u}} {i v : (ℕ → ZFSet.{u}) → ℕ}
    (hs : DefTerm M s) (hb : DefTerm M b) (hi : FilterMiller.Term M i)
    (hv : FilterMiller.Term M v) : DefinablePred M (fun ρ ↦ Dec (s ρ) (b ρ) (i ρ) (v ρ)) :=
  .mem' (.pair hb (hen _ (.natPair hi hv))) hs

/-- The number `k` is the code of the values which `σ` decides at `β` and of `e α β` if this number
is below `n`. -/
def IsDat (e : ZFSet.{u} → ZFSet.{u} → ℕ) (n : ℕ) (α σ β : ZFSet.{u}) (k : ℕ) : Prop :=
  ∀ m, m ∈ fs k ↔ (∃ i v, i < 2 ∧ v < 2 ∧ m = Nat.pair 1 (Nat.pair i v) ∧ Dec σ β i v) ∨
    (m = Nat.pair 0 (e α β) ∧ e α β < n)

theorem IsDat.unique {n k k' : ℕ} (h : IsDat e n α σ β k) (h' : IsDat e n α σ β k') : k = k' := by
  rw [← code_fs k, ← code_fs k']
  exact congrArg FilterMiller.code (Finset.ext fun m ↦ (h m).trans (h' m).symm)

theorem exists_isDat (e : ZFSet.{u} → ZFSet.{u} → ℕ) (n : ℕ) (α σ β : ZFSet.{u}) :
    ∃ k, IsDat e n α σ β k := by
  have hf : {m | (∃ i v, i < 2 ∧ v < 2 ∧ m = Nat.pair 1 (Nat.pair i v) ∧ Dec σ β i v) ∨
      (m = Nat.pair 0 (e α β) ∧ e α β < n)}.Finite := by
    refine (((Set.finite_lt_nat 2).prod (Set.finite_lt_nat 2)).image
      (fun x : ℕ × ℕ ↦ Nat.pair 1 (Nat.pair x.1 x.2)) |>.union
        (Set.finite_singleton (Nat.pair 0 (e α β)))).subset ?_
    rintro m (⟨i, v, hi, hv, rfl, -⟩ | ⟨rfl, -⟩)
    exacts [.inl ⟨(i, v), ⟨hi, hv⟩, rfl⟩, .inr rfl]
  exact ⟨FilterMiller.code hf.toFinset, fun m ↦ by rw [fs_code, hf.mem_toFinset]; rfl⟩

/-- Pairs with the same data at `β` fit together there. -/
theorem IsDat.fit {n k : ℕ} (h : IsDat e n α σ β k) (h' : IsDat e n η τ β k) :
    (∀ i < 2, ∀ v < 2, Dec σ β i v ↔ Dec τ β i v) ∧
      (e α β < n ∨ e η β < n → e α β = e η β) := by
  have h1 {α σ : ZFSet.{u}} (h : IsDat e n α σ β k) {i v : ℕ} (hi : i < 2) (hv : v < 2) :
      Dec σ β i v ↔ Nat.pair 1 (Nat.pair i v) ∈ fs k := by
    refine Iff.trans ⟨fun h ↦ .inl ⟨i, v, hi, hv, rfl, h⟩, fun h ↦ ?_⟩ (h _).symm
    rcases h with ⟨i', v', -, -, he, h⟩ | ⟨he, -⟩
    · obtain ⟨-, he⟩ := Nat.pair_eq_pair.mp he
      obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he
      exact h
    · exact absurd (Nat.pair_eq_pair.mp he).1 one_ne_zero
  have h2 {α σ η τ : ZFSet.{u}} (h : IsDat e n α σ β k) (h' : IsDat e n η τ β k)
      (hn : e α β < n) : e α β = e η β := by
    rcases (h' _).mp ((h _).mpr (.inr ⟨rfl, hn⟩)) with ⟨_, _, _, _, he, _⟩ | ⟨he, _⟩
    · exact absurd (Nat.pair_eq_pair.mp he).1 zero_ne_one
    · exact (Nat.pair_eq_pair.mp he).2
  exact ⟨fun i hi v hv ↦ (h1 h hi hv).trans (h1 h' hi hv).symm,
    fun hn ↦ hn.elim (h2 h h') fun hn ↦ (h2 h' h hn).symm⟩

/-- The finite set of the data of a pair, with a mark for its ordinal. -/
def IsData (M : Set ZFSet.{u}) [TransitiveModel M] (e : ZFSet.{u} → ZFSet.{u} → ℕ) (n : ℕ)
    (α σ w : ZFSet.{u}) : Prop :=
  ∀ β ∈ aleph1In M, ∀ k, ZFSet.pair β (en k) ∈ w ↔
    (β = α ∧ k = 0) ∨ (β ∈ α ∧ k ≠ 0 ∧ IsDat e n α σ β k)

theorem definable_isData (he : Definable3 M (fun n x y ↦ de ℕ n = e x y)) (n : ℕ) :
    Definable3 M (IsData M e n) := by
  have h0 := empty_mem M
  unfold IsData IsDat
  zfdef [hen, pred_dec, natFun₂ he]

theorem exists_isData
    (hinj : ∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ γ ∈ α, e α β = e α γ → β = γ) (n : ℕ)
    (h : ZFSet.pair α σ ∈ pairs M) :
    ∃ w ∈ finSubsetsIn M (ZFSet.prod (aleph1In M) ZFSet.omega), IsData M e n α σ w := by
  classical
  obtain ⟨hα, hσ, -⟩ := mem_pairs.mp h
  have hO := aleph1In_mem (M := M)
  have hP := prod_mem hO (omega_mem (M := M))
  have hσf := finite_of_mem_finSubsetsIn hP hσ
  choose κ hκ using exists_isDat e n α σ
  -- the places with data
  have hF : {β | β ∈ α ∧ κ β ≠ 0}.Finite := by
    refine ((Set.Finite.of_injOn (f := e α) (s := {β | β ∈ α ∧ e α β < n}) (t := Set.Iio n)
      (fun _ h ↦ h.2) (fun _ h _ h' he ↦ hinj α hα _ h.1 _ h'.1 he) (Set.finite_Iio n)).union
        (hσf.image fun z ↦ if h : ∃ β k, z = ZFSet.pair β k then h.choose else ∅)).subset
          fun β ⟨hβ, hk⟩ ↦ ?_
    obtain ⟨m, hm⟩ : ∃ m, m ∈ fs (κ β) := by
      by_contra! hn
      apply hk
      rw [← code_fs (κ β), Finset.eq_empty_of_forall_notMem hn]
      rfl
    rcases (hκ β m).mp hm with ⟨i, v, -, -, -, h⟩ | ⟨-, h⟩
    · refine .inr ⟨_, h, ?_⟩
      have hz : ∃ β' k, ZFSet.pair β (en (Nat.pair i v)) = ZFSet.pair β' k := ⟨_, _, rfl⟩
      dsimp only
      rw [dite_eq_left hz]
      exact (ZFSet.pair_inj.mp hz.choose_spec.choose_spec).1.symm
    · exact .inl ⟨hβ, h⟩
  let Q (z : ZFSet.{u}) : Prop := z = ZFSet.pair α (en 0) ∨
    ∃ β ∈ α, κ β ≠ 0 ∧ z = ZFSet.pair β (en (κ β))
  have hQ : {z | Q z}.Finite := ((Set.finite_singleton (ZFSet.pair α (en 0))).union
    (hF.image fun β ↦ ZFSet.pair β (en (κ β)))).subset fun z h ↦ h.elim .inl
      fun ⟨β, hβ, hk, h⟩ ↦ .inr ⟨β, ⟨hβ, hk⟩, h.symm⟩
  have hsub : ∀ z, Q z → z ∈ ZFSet.prod (aleph1In M) ZFSet.omega := by
    rintro z (rfl | ⟨β, hβ, -, rfl⟩)
    exacts [ZFSet.pair_mem_prod.mpr ⟨hα, en_mem_omega _⟩, ZFSet.pair_mem_prod.mpr
      ⟨isOrdinal_aleph1In.isTransitive _ hα hβ, en_mem_omega _⟩]
  have hw : ∀ z, z ∈ ZFSet.sep Q (ZFSet.prod (aleph1In M) ZFSet.omega) ↔ Q z := fun z ↦
    ZFSet.mem_sep.trans ⟨fun h ↦ h.2, fun h ↦ ⟨hsub z h, h⟩⟩
  refine ⟨_, mem_finSubsetsIn_of_finite hP (hQ.subset fun z hz ↦ (hw z).mp hz)
    ZFSet.sep_subset, fun β _ k ↦ (hw _).trans ⟨?_, ?_⟩⟩
  · rintro (h | ⟨β', hβ', hk, h⟩)
    · obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
      exact .inl ⟨h1, en_injective (α := ℕ) h2⟩
    · obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp h
      obtain rfl := en_injective (α := ℕ) h2
      exact .inr ⟨hβ', hk, hκ _⟩
  · rintro (⟨rfl, rfl⟩ | ⟨hβ, hk, h⟩)
    · exact .inl rfl
    · obtain rfl := h.unique (hκ β)
      exact .inr ⟨β, hβ, hk, rfl⟩

/-- The data of a pair determine the pair. -/
theorem IsData.unique {n : ℕ} (hσ : ZFSet.pair α σ ∈ pairs M) (hτ : ZFSet.pair η τ ∈ pairs M)
    (h : IsData M e n α σ w) (h' : IsData M e n η τ w) : α = η ∧ σ = τ := by
  obtain ⟨hα, -, hσ⟩ := mem_pairs.mp hσ
  obtain ⟨hη, -, hτ⟩ := mem_pairs.mp hτ
  obtain rfl : α = η := by
    rcases (h' α hα 0).mp ((h α hα 0).mpr (.inl ⟨rfl, rfl⟩)) with h | h
    exacts [h.1, (h.2.1 rfl).elim]
  have key {σ τ : ZFSet.{u}} (hσ : IsPart α σ) (h : IsData M e n α σ w)
      (h' : IsData M e n α τ w) : σ ⊆ τ := fun z hz ↦ by
    obtain ⟨β, hβ, i, v, hi, hv, rfl⟩ := hσ z hz
    have hβ1 := isOrdinal_aleph1In.isTransitive _ hα hβ
    obtain ⟨k, hk⟩ := exists_isDat e n α σ β
    have hm := (hk _).mpr (.inl ⟨i, v, hi, hv, rfl, hz⟩)
    have hk0 : k ≠ 0 := by
      rintro rfl
      simp at hm
    rcases (h' β hβ1 k).mp ((h β hβ1 k).mpr (.inr ⟨hβ, hk0, hk⟩)) with h1 | ⟨-, -, h1⟩
    · exact (hk0 h1.2).elim
    · exact ((hk.fit h1).1 i hi v hv).mp hz
  exact ⟨rfl, ZFSet.ext fun z ↦ ⟨fun hz ↦ key hσ h h' hz, fun hz ↦ key hτ h' h hz⟩⟩

/-- **An uncountable set of pairs contains two which some extension of a given condition forces to
be comparable.** -/
theorem exists_same (he : Definable3 M (fun n x y ↦ de ℕ n = e x y))
    (hinj : ∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ γ ∈ α, e α β = e α γ → β = γ)
    (hcoh : ∀ α ∈ aleph1In M, ∀ γ ∈ α, {β | β ∈ γ ∧ e α β ≠ e γ β}.Finite)
    {X : ZFSet.{u}} (hX : X ∈ M) (hXp : X ⊆ pairs M) (hXu : ¬ IsCountableIn M X) (p : ℕ) :
    ∃ q, Ext q p ∧ ∃ α σ η τ, ZFSet.pair α σ ∈ X ∧ ZFSet.pair η τ ∈ X ∧ α ∈ η ∧
      ∀ β ∈ α, ∀ i < 2, Same q e α σ η τ β i := by
  have hO := aleph1In_mem (M := M)
  have hOo := isOrdinal_aleph1In (M := M)
  have hP := prod_mem hO (omega_mem (M := M))
  have hFin := fin_mem (M := M)
  have hD := definable_isData he (len p)
  let R (w x : ZFSet.{u}) : Prop := ∃ α ∈ aleph1In M, ∃ σ ∈ finSubsetsIn M
    (ZFSet.prod (aleph1In M) ZFSet.omega), x = ZFSet.pair α σ ∧ IsData M e (len p) α σ w
  have hR : Definable2 M R := by
    unfold R
    zfdef [hD]
  have hRm {α σ w : ZFSet.{u}} (h : ZFSet.pair α σ ∈ X) :
      R w (ZFSet.pair α σ) ↔ IsData M e (len p) α σ w := by
    refine ⟨fun ⟨α', _, σ', _, he, h⟩ ↦ ?_, fun h' ↦ ?_⟩
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · obtain ⟨h1, h2, -⟩ := mem_pairs.mp (hXp h)
      exact ⟨α, h1, σ, h2, rfl, h'⟩
  have hpair {x : ZFSet.{u}} (hx : x ∈ X) : ∃ α σ, x = ZFSet.pair α σ := by
    obtain ⟨α, -, σ, -, rfl, -⟩ := ZFSet.mem_pairSep.mp (hXp hx)
    exact ⟨α, σ, rfl⟩
  let W := ZFSet.sep (fun w ↦ ∃ x ∈ X, R w x) (finSubsetsIn M
    (ZFSet.prod (aleph1In M) ZFSet.omega))
  have hW : W ∈ M := sep_mem_of_definable (by zfdef [hR]) hFin
  have hWu : ¬ IsCountableIn M W := fun hc ↦ by
    refine hXu (isCountableIn_of_injective hX hW hc hR (fun x hx ↦ ?_) fun w _ x hx y hy h h' ↦ ?_)
    · obtain ⟨α, σ, rfl⟩ := hpair hx
      obtain ⟨w, hw, h⟩ := exists_isData hinj (len p) (hXp hx)
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, _, hx, (hRm hx).mpr h⟩, (hRm hx).mpr h⟩
    · obtain ⟨α, σ, rfl⟩ := hpair hx
      obtain ⟨η, τ, rfl⟩ := hpair hy
      obtain ⟨rfl, rfl⟩ := ((hRm hx).mp h).unique (hXp hx) (hXp hy) ((hRm hy).mp h')
      rfl
  obtain ⟨B, hB, hBW, hBu, r, hr, hBr⟩ := delta_system_lemma hW hWu fun w hw ↦
    ((mem_finSubsetsIn hP).mp (ZFSet.mem_sep.mp hw).1).2.2
  have hBd {w : ZFSet.{u}} (hw : w ∈ B) : ∃ α σ, ZFSet.pair α σ ∈ X ∧
      IsData M e (len p) α σ w := by
    obtain ⟨-, x, hx, h⟩ := ZFSet.mem_sep.mp (hBW hw)
    obtain ⟨α, σ, rfl⟩ := hpair hx
    exact ⟨α, σ, hx, (hRm hx).mp h⟩
  obtain ⟨w, hw, -⟩ := exists_ne_of_uncountable hB hBu
  obtain ⟨α, σ, hασ, hwd⟩ := hBd hw
  obtain ⟨hα, hσF, hσ⟩ := mem_pairs.mp (hXp hασ)
  have hαM := trans hO hα
  have hs := (isLimitOrdinal_aleph1In (M := M)).2.2 α hα
  have hsM := trans hO hs
  have hZ := prod_mem hsM (omega_mem (M := M))
  -- all but countably many members have no element up to `α` outside the root
  have hB₀ : ZFSet.sep (fun y ↦ ∃ z ∈ ZFSet.prod (insert α α) ZFSet.omega, z ∈ y ∧ z ∉ r) B ∈ M :=
    sep_mem_of_definable (by zfdef) hB
  have hB₀c : IsCountableIn M
      (ZFSet.sep (fun y ↦ ∃ z ∈ ZFSet.prod (insert α α) ZFSet.omega, z ∈ y ∧ z ∉ r) B) := by
    refine isCountableIn_of_injective (R := fun z y ↦ z ∈ y ∧ z ∉ r) hB₀ hZ
      (isCountableIn_prod hsM omega_mem (isCountableIn_of_mem_aleph1In hs) isCountableIn_omega)
      (by zfdef) (fun y hy ↦ (ZFSet.mem_sep.mp hy).2) fun z _ y hy y' hy' h h' ↦ ?_
    by_contra hne
    refine h.2 (hBr y (ZFSet.mem_sep.mp hy).1 y' (ZFSet.mem_sep.mp hy').1 hne ▸ ?_)
    exact ZFSet.mem_inter.mpr ⟨h.1, h'.1⟩
  obtain ⟨y, hy, hyB₀, hyw, hyr⟩ : ∃ y ∈ B,
      y ∉ ZFSet.sep (fun y ↦ ∃ z ∈ ZFSet.prod (insert α α) ZFSet.omega, z ∈ y ∧ z ∉ r) B ∧
        y ≠ w ∧ y ≠ r := by
    by_contra! hn
    have hwM := trans hB hw
    refine hBu (isCountableIn_of_subset hB (insert_mem hwM (insert_mem hr hB₀)) (fun y hy ↦ ?_)
      (isCountableIn_insert hwM (insert_mem hr hB₀) (isCountableIn_insert hr hB₀ hB₀c)))
    rw [ZFSet.mem_insert_iff, ZFSet.mem_insert_iff]
    by_cases h1 : y = w
    · exact .inl h1
    by_cases h2 : y ∈ ZFSet.sep (fun y ↦ ∃ z ∈ ZFSet.prod (insert α α) ZFSet.omega,
        z ∈ y ∧ z ∉ r) B
    · exact .inr (.inr h2)
    · exact .inr (.inl (hn y hy h2 h1))
  have hyz {β : ZFSet.{u}} (hβ : β ∈ insert α α) {k : ℕ} (h : ZFSet.pair β (en k) ∈ y) :
      ZFSet.pair β (en k) ∈ w := by
    have hzr : ZFSet.pair β (en k) ∈ r := by_contra fun hn ↦ hyB₀ (ZFSet.mem_sep.mpr
      ⟨hy, _, ZFSet.pair_mem_prod.mpr ⟨hβ, en_mem_omega k⟩, h, hn⟩)
    rw [← hBr y hy w hw hyw] at hzr
    exact (ZFSet.mem_inter.mp hzr).2
  have hry : r ⊆ y := fun z hz ↦ by
    rw [← hBr y hy w hw hyw] at hz
    exact (ZFSet.mem_inter.mp hz).1
  obtain ⟨η, τ, hητ, hyd⟩ := hBd hy
  obtain ⟨hη, hτF, hτ⟩ := mem_pairs.mp (hXp hητ)
  have hηy : ZFSet.pair η (en 0) ∈ y := (hyd η hη 0).mpr (.inl ⟨rfl, rfl⟩)
  have hαη : α ∈ η := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hOo.mem hα) (hOo.mem hη) with h | h | h
    · exact h
    all_goals
      exfalso
      have hηα : η ∈ insert α α := by
        rw [ZFSet.mem_insert_iff]
        exact (show η = α ∨ η ∈ α by first | exact .inl h.symm | exact .inr h)
      refine hyr (ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ hry hz⟩)
      by_contra hzr
      obtain ⟨β, hβ, n, hn, rfl⟩ := ZFSet.mem_prod.mp
        (((mem_finSubsetsIn hP).mp (ZFSet.mem_sep.mp (hBW hy)).1).2.1 hz)
      refine hyB₀ (ZFSet.mem_sep.mpr ⟨hy, _, ZFSet.pair_mem_prod.mpr ⟨?_, hn⟩, hz, hzr⟩)
      rw [← en_de (α := ℕ) hn] at hz
      rcases (hyd β hβ _).mp hz with ⟨rfl, -⟩ | ⟨hβη, -⟩
      · exact hηα
      · exact (hOo.mem hs).isTransitive _ hηα hβη
  have hηo := hOo.mem hη
  obtain ⟨q, hq, h⟩ := exists_same_of_parts (e := e) (α := α) (η := η) (σ := σ) (τ := τ) p
    (fun β hβ γ hγ ↦ hinj η hη β (hηo.isTransitive _ hαη hβ) γ (hηo.isTransitive _ hαη hγ))
    ((hcoh η hη α hαη).subset fun β hβ ↦ ⟨hβ.1, hβ.2.symm⟩) (finite_of_mem_finSubsetsIn hP hσF)
    fun β hβ ↦ by
      have hβ1 := hOo.isTransitive _ hα hβ
      obtain ⟨k, hk⟩ := exists_isDat e (len p) η τ β
      by_cases hk0 : k = 0
      · subst hk0
        refine .inr ⟨fun i hi v hv h ↦ ?_, not_lt.mp fun h ↦ ?_⟩
        · simpa using (hk _).mpr (.inl ⟨i, v, hi, hv, rfl, h⟩)
        · simpa using (hk _).mpr (.inr ⟨rfl, h⟩)
      · left
        have hβy := (hyd β hβ1 k).mpr (.inr ⟨hηo.isTransitive _ hαη hβ, hk0, hk⟩)
        rcases (hwd β hβ1 k).mp (hyz (ZFSet.mem_insert_of_mem _ hβ) hβy) with h | ⟨-, -, h⟩
        · exact (hk0 h.2).elim
        · exact h.fit hk
  exact ⟨q, hq, α, σ, η, τ, hασ, hητ, hαη, h⟩

end TopologyByExample.Forcing.CohenTree
