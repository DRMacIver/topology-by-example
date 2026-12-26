/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.AvoidingFamily
public import TopologyByExample.Forcing.TrivialMiller.Systems
public import TopologyByExample.Wip.TrivialMillerQ.Blocks
import TopologyByExample.Forcing.MeasuredQSet.Arith
import TopologyByExample.Forcing.RandomGuess.RealChoice
import TopologyByExample.Forcing.RandomGuess.Submodel
import TopologyByExample.Wip.TrivialMillerQ.Tower
import all TopologyByExample.Forcing.CreatureQSet.Numbers
import all TopologyByExample.Forcing.RandomGuess.Recursion

/-!
# A family of functions in the zero blocks of random points

We consider a model of the continuum hypothesis with a point of the Cantor space at each countable
ordinal, such that the point at the height of a countable elementary submodel is random over the
submodel. We construct a sequence of length `ω₁` of eventually different functions, such that for
each such height `d` and each index `l ≥ d` the values of the function with index `l` have zero
blocks in the point at `d` at almost all places. If the points stay random in an extension, then
the sequence avoids all thin slaloms of the extension: a slalom in a submodel for which the point at
`d` is random has no values with zero blocks at almost all places. No localization of the functions
of the extension is needed.

* `InBlocks`: the values of late functions have zero blocks.
* `exists_family_inBlocks`: the construction.
* `InBlocks.avoiding`: the sequence avoids thin slaloms of an extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialMiller

open TransitiveModel PartitionForcing PartitionTight RandomGuess RandomGuess.IsGround Filter
open CreatureQSet PPointLimit

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r x : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ}

/-- For each ordinal `d` such that the point at `d` is random over a countable elementary submodel
of height `d` of some extension, and each index `l ≥ d`, the values of the function with index `l`
have zero blocks at almost all places. The submodel should contain the sequence `r` of points. -/
@[expose] def InBlocks (V : Set ZFSet.{u}) [TransitiveModel V] (r : ZFSet.{u})
    (U : ZFSet.{u} → Set ℕ) (x : ZFSet.{u}) : Prop :=
  ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (θ N : ZFSet.{u}), ArithModel W θ N → r ∈ N →
    ∀ d ∈ aleph1In V, (∀ β ∈ aleph1In V, β ∈ N ↔ β ∈ d) → Random (reals N) (ptY (U d)) →
      ∀ l ∈ aleph1In V, d ∈ insert l l → ∀ᶠ j : ℕ in atTop, ∀ a : ℕ,
        ZFSet.pair l (ZFSet.pair (zfNat j) (zfNat a)) ∈ x → Zero (ptY (U d)) j a

theorem ptY_eq_false {Y : Set ℕ} {n : ℕ} : ptY Y n = false ↔ Nat.pair 0 n ∉ Y := by
  rw [ptY, pt, decide_eq_false_iff_not, row, Set.mem_ofPred_eq]

/-! ### Ordinals with large intersections -/

/-- The numbers whose blocks are zero in the points of the first `n` rows. -/
private def Below (G : Set ℕ) (n j a : ℕ) : Prop := ∀ i < n, Zero (ptY (row G i)) j a

/-- If the zero blocks of finitely many points of `G` have a large intersection, then so do the
zero blocks of these points and of the point of `Y`. -/
private def Fits (G Y : Set ℕ) : Prop := ∀ n, (∀ᶠ j in atTop, Many (Below G n) n j) →
  ∀ᶠ j in atTop, Many (fun j a ↦ Below G n j a ∧ Zero (ptY Y) j a) (n + 1) j

private theorem uar_many {C : Set ℕ → Set ℕ → ℕ → ℕ → ℕ → Prop}
    (hC : UAr V fun G Y (p : (ℕ × ℕ) × ℕ) ↦ C G Y p.1.1 p.1.2 p.2) {c : ℕ → ℕ} (hc : Primrec c) :
    UAr V fun G Y (n : ℕ) ↦ ∀ᶠ j in atTop, Many (C G Y n) (c n) j := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → (ℕ × ℕ) × ℕ → Prop, UAr V Q ∧
      ∀ G Y n j a, C G Y n j a ↔ Q G Y ((n, j), a) := ⟨_, hC, fun _ _ _ _ _ ↦ Iff.rfl⟩
  have hn : UAr V fun _ _ (L : List ℕ) ↦ L.Nodup := by
    refine UAr.of_iff (R := fun _ _ (L : List ℕ) ↦ ∀ i j : ℕ, i < j → j < L.length →
      ¬ L[i]? = L[j]?) ?_ fun _ _ L ↦ List.nodup_iff_getElem?_ne_getElem?.symm
    uarith [Primrec.list_getElem?]
  obtain ⟨P, hP, h'⟩ : ∃ P : Set ℕ → Set ℕ → List ℕ → Prop, UAr V P ∧ ∀ G Y l, l.Nodup ↔ P G Y l :=
    ⟨_, hn, fun _ _ _ ↦ Iff.rfl⟩
  refine UAr.of_iff (R := fun G Y (n : ℕ) ↦ ∃ m : ℕ, ∀ j : ℕ, m ≤ j → ∃ L : List ℕ, P G Y L ∧
    (∀ a : ℕ, a ∈ L → a < Num.P j ∧ Q G Y ((n, j), a)) ∧
      Num.P j ≤ L.length * 2 ^ (c n * (len j + 1))) ?_ fun G Y n ↦ by
    simp only [eventually_atTop, Many, h, h' G Y]
  uarith [hQ, hP, primrec_P, primrec_len, primrec_two_pow, hc, Primrec.nat_mul]

private theorem definable_fits : ∃ Φ : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V Φ ∧
    ∀ G Y : Set ℕ, G ∈ reals V → Y ∈ reals V → (Φ (natSet G) (natSet Y) ↔ Fits G Y) := by
  have h1 : UAr V fun G _ (p : (ℕ × ℕ) × ℕ) ↦ Below G p.1.1 p.1.2 p.2 := by
    simp only [Below, Zero, ptY_eq_false, row, Set.mem_ofPred_eq, pos]
    uarith [Primrec₂.natPair, primrec_len]
  have h2 : UAr V fun _ Y (p : (ℕ × ℕ) × ℕ) ↦ Zero (ptY Y) p.1.2 p.2 := by
    simp only [Zero, ptY_eq_false, pos]
    uarith [Primrec₂.natPair, primrec_len]
  exact UAr.definable (UAr.all (α := ℕ) (P := fun G Y _ n ↦
    (∀ᶠ j in atTop, Many (Below G n) n j) →
      ∀ᶠ j in atTop, Many (fun j a ↦ Below G n j a ∧ Zero (ptY Y) j a) (n + 1) j)
        (((uar_many (C := fun G _ ↦ Below G) h1 .id).imp
          (uar_many (C := fun G Y n j a ↦ Below G n j a ∧ Zero (ptY Y) j a) (h1.and h2)
            .succ)).comp (α := ℕ × ℕ) .snd))

/-- Finitely many members of a closed family are the first rows of a member. -/
private theorem exists_rows_lt {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {F : ℕ → Set ℕ}
    (hF : ∀ i, F i ∈ 𝒩) (n : ℕ) : ∃ G ∈ 𝒩, ∀ i < n, row G i = F i := by
  have hmem {S : Set ℕ} (h : S ∈ 𝒩) : Ar 𝒩 fun n : ℕ ↦ n ∈ S := by simpa [Ar] using h
  have hmem' {S : Set ℕ} (h : Ar 𝒩 fun n : ℕ ↦ n ∈ S) : S ∈ 𝒩 := by simpa [Ar] using h
  induction n with
  | zero => exact ⟨_, hF 0, fun _ h ↦ by omega⟩
  | succ n ih =>
    obtain ⟨G, hG, h⟩ := ih
    have h1 := hmem hG
    have h2 := hmem (hF n)
    refine ⟨{m | (m.unpair.1 < n ∧ m ∈ G) ∨ (m.unpair.1 = n ∧ m.unpair.2 ∈ F n)}, hmem' ?_,
      fun i hi ↦ ?_⟩
    · simp only [Set.mem_ofPred_eq]
      have h3 : Primrec fun _ : ℕ ↦ n := .const n
      arith h𝒩 [h1, h2, h3, Primrec.unpair]
    · ext m
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
      · rw [← h i hi]
        simp [row, hi, hi.ne]
      · simp [row]

private theorem below_congr {G G' : Set ℕ} {n : ℕ} (h : ∀ i < n, row G i = row G' i) :
    Below G n = Below G' n := by
  funext j a
  exact propext (forall₂_congr fun i hi ↦ by rw [h i hi])

private theorem ar_zero {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {G : Set ℕ} (hG : G ∈ 𝒩) (n : ℕ) :
    Ar 𝒩 fun p : ℕ × ℕ ↦ Below G n p.1 p.2 := by
  have h1 : Ar 𝒩 fun n : ℕ ↦ n ∈ G := by simpa [Ar] using hG
  have h2 : Primrec fun _ : (ℕ × ℕ) × ℕ ↦ n := .const n
  simp only [Below, Zero, ptY_eq_false, row, Set.mem_ofPred_eq, pos]
  arith h𝒩 [h1, h2, Primrec₂.natPair, primrec_len]

/-- A random point fits to all points in the family. -/
private theorem fits_of_random {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {G Y : Set ℕ}
    (hG : ∀ i, row G i ∈ 𝒩) (hY : Random 𝒩 (ptY Y)) : Fits G Y := by
  intro n hn
  obtain ⟨G', hG', h⟩ := exists_rows_lt h𝒩 hG n
  rw [below_congr fun i hi ↦ (h i hi).symm] at hn ⊢
  exact hY.many_step h𝒩 (ar_zero h𝒩 hG' n) hn

/-- The model contains a set of ordinals such that finitely many of them have a large set of common
zero blocks, and such that all ordinals with random points belong to it. -/
private theorem exists_ordinals (h : IsGround V ι r U) : ∃ D ∈ V, D ⊆ aleph1In V ∧
    (∀ F : Finset ZFSet.{u}, (∀ d ∈ F, d ∈ D) → ∃ c, ∀ᶠ j in atTop,
      Many (fun j a ↦ ∀ d ∈ F, Zero (ptY (U d)) j a) c j) ∧
    ∀ (𝒩 : Set (Set ℕ)), ArithClosed 𝒩 → ∀ d ∈ aleph1In V, d ≠ ∅ → (∀ β ∈ d, U β ∈ 𝒩) →
      Random 𝒩 (ptY (U d)) → d ∈ D := by
  classical
  have hω := omega_mem (M := V)
  have hPω := powersetIn_mem hω
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hrV := h.mem
  obtain ⟨Φ, hΦ, hΦi⟩ := definable_fits (V := V)
  obtain ⟨π, hπ, hπi⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  let P := powersetIn V ZFSet.omega.{u}
  have hUP {β} (hβ : β ∈ aleph1In V) : natSet (U β) ∈ P :=
    (mem_powersetIn hω).mpr ⟨(h.real β hβ).1, natSet_subset _⟩
  have hrU {β u} (hβ : β ∈ aleph1In V) : ZFSet.pair β u ∈ r ↔ u = natSet (U β) := by
    have hf := isFunction_of_isFunc h.func
    have hp := pair_apply_mem hf ((dom_eq_of_isFunc h.func).symm ▸ hβ)
    rw [(h.real β hβ).2] at hp
    exact ⟨fun h' ↦ hf.2 _ _ _ h' hp, fun h' ↦ h' ▸ hp⟩
  let D := ZFSet.sep (fun d ↦ (∃ β, β ∈ d) ∧ ∀ g ∈ P, (∀ i ∈ ZFSet.omega.{u}, ∃ β ∈ d, ∃ v ∈ P,
    ZFSet.pair β v ∈ r ∧ RandomGuess.IsRowOf π g i v) →
      ∀ v ∈ P, ZFSet.pair d v ∈ r → Φ g v) (aleph1In V)
  have hD : D ∈ V := by
    have e : D = ZFSet.sep (fun d ↦ (∃ β ∈ d, β ∈ d) ∧ ∀ g ∈ P, (∀ i ∈ ZFSet.omega.{u}, ∃ β ∈ d,
        ∃ v ∈ P, ZFSet.pair β v ∈ r ∧ RandomGuess.IsRowOf π g i v) →
          ∀ v ∈ P, ZFSet.pair d v ∈ r → Φ g v) (aleph1In V) := by
      simp only [D, and_self]
    rw [e]
    exact sep_mem_of_definable (by unfold RandomGuess.IsRowOf; zfdef [hΦ]) h1
  have hDi {d} : d ∈ D ↔ d ∈ aleph1In V ∧ (∃ β, β ∈ d) ∧ ∀ G ∈ reals V,
      (∀ i, ∃ β ∈ d, row G i = U β) → Fits G (U d) := by
    refine ZFSet.mem_sep.trans (and_congr_right fun hd ↦ and_congr_right fun _ ↦
      ⟨fun H G hG hr ↦ ?_, fun H g hg hr v hv hdv ↦ ?_⟩)
    · refine (hΦi G _ hG (h.real d hd).1).mp (H _ ((mem_powersetIn hω).mpr ⟨hG, natSet_subset _⟩)
        (fun i hi ↦ ?_) _ (hUP hd) ((hrU hd).mpr rfl))
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨β, hβ, hβi⟩ := hr i
      have hβ1 := ho.isTransitive _ hd hβ
      exact ⟨β, hβ, _, hUP hβ1, (hrU hβ1).mpr rfl, (RandomGuess.isRowOf_iff hπi).mpr hβi⟩
    · obtain ⟨hgV, hgω⟩ := (mem_powersetIn hω).mp hg
      obtain ⟨G, rfl⟩ := exists_natSet hgω
      obtain rfl := (hrU hd).mp hdv
      refine (hΦi G _ hgV (h.real d hd).1).mpr (H G hgV fun i ↦ ?_)
      obtain ⟨β, hβ, v, -, hβv, hi⟩ := hr _ (zfNat_mem_omega i)
      obtain rfl := (hrU (ho.isTransitive _ hd hβ)).mp hβv
      exact ⟨β, hβ, (RandomGuess.isRowOf_iff hπi).mp hi⟩
  refine ⟨D, hD, ZFSet.sep_subset, fun F hF ↦ ⟨F.card, ?_⟩, fun 𝒩 h𝒩 d hd hd0 hU hr ↦
    hDi.mpr ⟨hd, by
      by_contra! h0
      exact hd0 ((ZFSet.eq_empty _).mpr h0), fun G _ hGr ↦ fits_of_random h𝒩 (fun i ↦ ?_) hr⟩⟩
  swap
  · obtain ⟨β, hβ, he⟩ := hGr i
    exact he ▸ hU β hβ
  induction F using Finset.induction_on_max_value ZFSet.rank with
  | empty =>
    refine .of_forall fun j ↦ ⟨List.range (Num.P j), List.nodup_range, fun a ha ↦
      ⟨List.mem_range.mp ha, by simp⟩, by simp⟩
  | insert d F hdF hmax ih =>
    obtain ⟨hd, ⟨β₀, hβ₀⟩, H⟩ := hDi.mp (hF d (Finset.mem_insert_self _ _))
    have hFd (β) (hβ : β ∈ F) : β ∈ d := by
      have hβ1 := (hDi.mp (hF β (Finset.mem_insert_of_mem hβ))).1
      rcases (ho.mem hβ1).mem_trichotomous (ho.mem hd) with h | rfl | h
      · exact h
      · exact (hdF hβ).elim
      · exact (not_lt.mpr (hmax β hβ) (ZFSet.rank_lt_of_mem h)).elim
    let q (i : ℕ) : ZFSet.{u} := F.toList.getD i β₀
    have hq (i : ℕ) : q i ∈ d := by
      by_cases hi : i < F.toList.length
      · have : q i = F.toList[i] := by simp [q, List.getElem?_eq_getElem hi]
        rw [this]
        exact hFd _ (Finset.mem_toList.mp (List.getElem_mem hi))
      · have : q i = β₀ := by simp [q, List.getElem?_eq_none (not_lt.mp hi)]
        rwa [this]
    have hV := arithClosed_reals (V := V)
    have hqV (i : ℕ) : U (q i) ∈ reals V := (h.real _ (ho.isTransitive _ hd (hq i))).1
    obtain ⟨G₀, hG₀, hr₀⟩ := exists_rows_lt hV hqV F.card
    -- the rows from `F.card` on are replaced by a fixed member
    have hm {S : Set ℕ} (hS : S ∈ reals V) : Ar (reals V) fun n : ℕ ↦ n ∈ S := ar_mem hS
    obtain ⟨G, hG, hGr⟩ : ∃ G ∈ reals V, ∀ i, row G i = U (q i) := by
      have h1 := hm hG₀
      have h2 := hm (hqV F.card)
      have h3 : Primrec fun _ : ℕ ↦ F.card := .const _
      refine ⟨{m | (m.unpair.1 < F.card ∧ m ∈ G₀) ∨
        (F.card ≤ m.unpair.1 ∧ m.unpair.2 ∈ U (q F.card))}, ?_, fun i ↦ ?_⟩
      · have : Ar (reals V) fun m : ℕ ↦ (m.unpair.1 < F.card ∧ m ∈ G₀) ∨
            (F.card ≤ m.unpair.1 ∧ m.unpair.2 ∈ U (q F.card)) := by
          arith hV [h1, h2, h3, Primrec.unpair]
        simpa [Ar] using this
      · ext m
        rcases lt_or_ge i F.card with hi | hi
        · rw [← hr₀ i hi]
          simp [row, hi, not_le.mpr hi]
        · have e (k : ℕ) (hk : F.card ≤ k) : q k = β₀ := by
            simp [q, List.getElem?_eq_none (l := F.toList) (by simpa using hk)]
          rw [e i hi, e _ le_rfl]
          simp [row, hi, not_lt.mpr hi]
    have hB (j a : ℕ) : Below G F.card j a ↔ ∀ β ∈ F, Zero (ptY (U β)) j a := by
      constructor
      · intro hB β hβ
        obtain ⟨i, hi, he⟩ := List.getElem_of_mem (Finset.mem_toList.mpr hβ)
        have h1 := hB i (by simpa using hi)
        rw [hGr] at h1
        have : q i = β := by simp [q, List.getElem?_eq_getElem hi, he]
        exact this ▸ h1
      · intro hB i hi
        have hi' : i < F.toList.length := by simpa using hi
        rw [hGr, show q i = F.toList[i] by simp [q, List.getElem?_eq_getElem hi']]
        exact hB _ (Finset.mem_toList.mp (List.getElem_mem hi'))
    have hB' : Below G F.card = fun j a ↦ ∀ β ∈ F, Zero (ptY (U β)) j a := by
      funext j a
      exact propext (hB j a)
    have h2 := H G hG (fun i ↦ ⟨_, hq i, hGr i⟩) F.card (by
      rw [hB']
      exact ih fun β hβ ↦ hF β (Finset.mem_insert_of_mem hβ))
    rw [Finset.card_insert_of_notMem hdF]
    rw [hB'] at h2
    have e : (fun j a ↦ ∀ β ∈ insert d F, Zero (ptY (U β)) j a) =
        fun j a ↦ (∀ β ∈ F, Zero (ptY (U β)) j a) ∧ Zero (ptY (U d)) j a := by
      funext j a
      rw [Finset.forall_mem_insert, and_comm]
    rw [e]
    exact h2

/-! ### The family -/

/-- **A family in the zero blocks of the points.** -/
theorem exists_family_inBlocks (hCH : CHIn V) (h : IsGround V ι r U) :
    ∃ x, IsFamily V Num.P x ∧ Avoiding V Num.s x ∧ InBlocks V r U x := by
  classical
  have hω := omega_mem (M := V)
  have hωω := prod_mem hω hω
  have h1 := aleph1In_mem (M := V)
  have hrV := h.mem
  obtain ⟨D, hD, hD1, hDl, hDr⟩ := exists_ordinals h
  have hA := arithClosed_reals (V := V)
  obtain ⟨ρ, hρ, hρi⟩ := MeasuredQSet.exists_rel (M := V)
    (R := fun j a n ↦ ∃ i : ℕ, i < len j ∧ n = Nat.pair 0 (pos j a i)) (by
      simp only [pos]
      arith hA [primrec_len, Primrec₂.natPair])
  let E := ZFSet.pairSep (fun d z ↦ d ∈ D ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
    z = ZFSet.pair j a ∧ ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair j (ZFSet.pair a n) ∈ ρ ∧
      ∃ v ∈ powersetIn V ZFSet.omega.{u}, ZFSet.pair d v ∈ r ∧ n ∈ v) (aleph1In V)
        (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hPω := powersetIn_mem hω
  have hE : E ∈ V := pairSep_mem (by zfdef) h1 hωω
  have hrU {β u} (hβ : β ∈ aleph1In V) : ZFSet.pair β u ∈ r ↔ u = natSet (U β) := by
    have hf := isFunction_of_isFunc h.func
    have hp := pair_apply_mem hf ((dom_eq_of_isFunc h.func).symm ▸ hβ)
    rw [(h.real β hβ).2] at hp
    exact ⟨fun h' ↦ hf.2 _ _ _ h' hp, fun h' ↦ h' ▸ hp⟩
  have hEi {d : ZFSet.{u}} (hd : d ∈ aleph1In V) (j a : ℕ) :
      ZFSet.pair d (ZFSet.pair (zfNat j) (zfNat a)) ∉ E ↔ (d ∈ D → Zero (ptY (U d)) j a) := by
    have : ZFSet.pair d (ZFSet.pair (zfNat j) (zfNat a)) ∈ E ↔
        d ∈ D ∧ ∃ i < len j, Nat.pair 0 (pos j a i) ∈ U d := by
      refine pair_mem_pairSep.trans ⟨?_, ?_⟩
      · rintro ⟨-, -, hdD, _, -, _, -, he, n, hn, hnρ, v, -, hv, hnv⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        obtain ⟨i, hi, rfl⟩ := (hρi _ _ _).mp hnρ
        obtain rfl := (hrU hd).mp hv
        exact ⟨hdD, i, hi, zfNat_mem_natSet.mp hnv⟩
      · rintro ⟨hdD, i, hi, hU⟩
        exact ⟨hd, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, hdD, _,
          zfNat_mem_omega j, _, zfNat_mem_omega a, rfl, _, zfNat_mem_omega _,
          (hρi _ _ _).mpr ⟨i, hi, rfl⟩, _,
          (mem_powersetIn hω).mpr ⟨(h.real d hd).1, natSet_subset _⟩, (hrU hd).mpr rfl,
          zfNat_mem_natSet.mpr hU⟩
    rw [this]
    simp only [Zero, ptY_eq_false]
    push Not
    rfl
  obtain ⟨σ, hσ⟩ := exists_width_of_primrec (V := V) Num.primrec_s
  obtain ⟨π, hπ⟩ := exists_width_of_primrec (V := V) Num.primrec_P
  obtain ⟨x, hx, hxs, hxE⟩ := exists_family hCH hσ hπ hE (fun j ↦ Nat.two_pow_pos _)
    fun F hF c ↦ by
      obtain ⟨c', hc'⟩ := hDl (F.filter (· ∈ D)) fun d hd ↦ (Finset.mem_filter.mp hd).2
      filter_upwards [hc', eventually_len c', eventually_ge_atTop c] with j ⟨L, hL, hLm, hl⟩ hk hj
      have hsub : (L.toFinset : Set ℕ) ⊆ {a : ℕ | a < Num.P j ∧
          ∀ β ∈ F, ZFSet.pair β (ZFSet.pair (zfNat j) (zfNat a)) ∉ E} := fun a ha ↦ by
        have ha := hLm a (by simpa using ha)
        exact ⟨ha.1, fun β hβ ↦ (hEi (hF β hβ) j a).mpr fun hD ↦
          ha.2 β (Finset.mem_filter.mpr ⟨hβ, hD⟩)⟩
      refine lt_of_lt_of_le ?_ (Set.encard_le_encard hsub)
      rw [Set.encard_coe_eq_coe_finsetCard, List.toFinset_card_of_nodup hL]
      have h2 : 2 ^ (Num.k j / 2 + 2 * j + 4) ≤ L.length := by
        refine Nat.le_of_mul_le_mul_right (c := 2 ^ (c' * (len j + 1))) ?_ (by positivity)
        refine le_trans ?_ hl
        rw [← pow_add]
        exact Nat.pow_le_pow_right two_pos (by omega)
      have h3 : c * (Num.s j + 1) < 2 ^ (Num.k j / 2 + 2 * j + 4) := by
        have e : 2 ^ (Num.k j / 2 + 2 * j + 4) = 2 ^ (2 * j + 4) * Num.s j := by
          rw [Num.s, ← pow_add]
          congr 1
          ring
        have h4 : 2 * j + 4 < 2 ^ (2 * j + 4) := Nat.lt_two_pow_self
        have h5 : 1 ≤ Num.s j := Nat.one_le_two_pow
        rw [e]
        nlinarith
      exact_mod_cast h3.trans_le h2
  refine ⟨x, hx, hxs, fun W _ θ N hm hr d hd hdN hR l hl hdl ↦ ?_⟩
  have hdD : d ∈ D := by
    refine hDr _ hm.arithClosed d hd ?_ (fun β hβ ↦ ?_) hR
    · rintro rfl
      exact ZFSet.notMem_empty _ ((hdN ∅ (isOrdinal_aleph1In.isTransitive.mem_trans
        ZFSet.omega_zero omega_mem_aleph1In)).mp (hm.nat 0))
    · have hβ1 := isOrdinal_aleph1In.isTransitive _ hd hβ
      have hβN := (hdN β hβ1).mpr hβ
      have hne := hm.nonempty
      have := hm.real (R := fun n ↦ ∃ v ∈ r, ∃ c ∈ v, ∃ w ∈ c, v = ZFSet.pair β w ∧ n ∈ w)
        (by bdef hne)
      convert this using 1
      ext n
      constructor
      · exact fun hn ↦ ⟨_, (hrU hβ1).mpr rfl, {β, natSet (U β)}, by simp [ZFSet.pair], _, by simp,
          rfl, zfNat_mem_natSet.mpr hn⟩
      · rintro ⟨_, hv, _, -, w, -, rfl, hn⟩
        exact zfNat_mem_natSet.mp ((hrU hβ1).mp hv ▸ hn)
  filter_upwards [hxE l hl d hdl] with j hj a ha
  exact (hEi hd j a).mp (hj _ ha) hdD

/-- **The family avoids thin slaloms of an extension in which the points stay random.** -/
theorem InBlocks.avoiding (hx : InBlocks V r U x) (hf : IsFamily V Num.P x)
    (h : IsGround V ι r U) (hVW : V ⊆ W) (h1 : aleph1In V = aleph1In W)
    (hs : Supplied W (pointSystems V U)) {v : ℕ → ℕ} (hv : Thin v) : Avoiding W v x := by
  intro S hS
  obtain ⟨θ, hθ, hθr, hθ1, N, hN, hxN, _, ⟨δ, hδ, rfl⟩, hTN, hG⟩ :=
    hs _ (pair_mem (pair_mem hS.mem (hVW h.mem)) primSet_mem)
  have hm : Model W θ N := ⟨hθ, hθr, hθ1, hN⟩
  obtain ⟨h2, h3⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hxN
  obtain ⟨hSN, hrN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h2
  have hma : ArithModel W θ N := ⟨hm, h3⟩
  have hA := hma.arithClosed
  have hne := hma.nonempty
  have hR : Random (reals N) (ptY (U δ)) := fun T hT hw ↦ passes_of_good hma hTN hG hT hw
  have hS1 := ar_of_bdef hma (R := fun j a _ _ _ ↦ ∃ z ∈ S, z = ZFSet.pair j a) (by bdef hne)
  have hS2 : Ar (reals N) fun p : ℕ × ℕ ↦ ZFSet.pair (zfNat p.1) (zfNat p.2) ∈ S :=
    (hS1.comp hA (f := fun p : ℕ × ℕ ↦ (p.1, p.2, 0, 0, 0)) (by arith hA)).of_iff fun p ↦ by simp
  have h4 := hR.eventually_not_zero hA (R := fun j a ↦ ZFSet.pair (zfNat j) (zfNat a) ∈ S) hS2 hv
    (.of_forall fun j ↦ by
      rw [← zfNat_injective.encard_image]
      refine le_trans (Set.encard_le_encard ?_) (hS.bound j)
      rintro _ ⟨a, ha, rfl⟩
      exact ha)
  refine ⟨δ, h1 ▸ hδ, fun l hl hδl ↦ ?_⟩
  rw [← h1] at hl
  have hdl : δ ∈ insert l l := by
    have ho := isOrdinal_aleph1In (M := V)
    rcases (ho.mem hδ).mem_trichotomous (ho.mem hl) with h | h | h
    · exact ZFSet.mem_insert_of_mem _ h
    · exact h ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (hδl h)).elim
  filter_upwards [h4, hx W θ N hma hrN δ hδ (hG.trace ·) hR l hl hdl] with j h4 h5 a ha haS
  obtain ⟨b, hb, hbi⟩ := hf.val l hl j
  obtain rfl := (hbi a).mp ha
  exact h4 b hb haS (h5 b ha)

end TopologyByExample.Forcing.TrivialMiller
