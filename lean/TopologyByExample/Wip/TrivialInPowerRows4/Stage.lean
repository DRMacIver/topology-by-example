/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.TrivialInPowerRows4.Slim
public import TopologyByExample.Forcing.PartitionTight.Uniform
public import TopologyByExample.Forcing.RandomGuess.Recursion
import TopologyByExample.Forcing.RandomGuess.Nonmeagre
import TopologyByExample.Forcing.RandomGuess.Stage
import TopologyByExample.Forcing.TreePoset.Model

/-!
# Fast functions for all countable submodels

Under the continuum hypothesis we construct functions `y α` for `α < ω₁` such that every countable
elementary submodel which contains a certain parameter is good for the system of tests of `y δ`,
where `δ` is the height of the submodel. At each stage the function `y α` grows faster than all
functions of its initial segments which are given by the earlier stages.

* `IsStage`, `definable_isStage`, `exists_isStage`: one stage of the construction.
* `IsGround`, `exists_isGround`: the construction.
* `IsGround.good`: submodels are good.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarPoint

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open RandomGuess (row exists_recursion exists_rec exists_choice ar_mem TestSystem GoodR)

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-! ### One stage -/

/-- The value at `j` of the function whose graph is coded by the set. -/
@[expose] noncomputable def fn (U : Set ℕ) (j : ℕ) : ℕ := sInf {k | Nat.pair j k ∈ U}

/-- The sequence is an initial segment of the function coded by the set. -/
@[expose] def SegU (U : Set ℕ) (w : List ℕ) : Prop :=
  ∀ i < w.length, ∃ k, w[i]? = some k ∧ Nat.pair i k ∈ U

/-- The set `U` codes a function which grows faster than all functions of its initial segments
coded by the rows of `G`. -/
structure IsStage (G U : Set ℕ) : Prop where
  total : ∀ j, ∃ k, Nat.pair j k ∈ U
  unique : ∀ j k l, Nat.pair j k ∈ U → Nat.pair j l ∈ U → k = l
  fast : ∀ n : ℕ, (∀ u b c : ℕ, Nat.pair n (Nat.pair u b) ∈ G → Nat.pair n (Nat.pair u c) ∈ G →
    b = c) → ∃ J : ℕ, ∀ w : List ℕ, J ≤ w.length → SegU U w → ∀ b k : ℕ,
      Nat.pair n (Nat.pair (encode w) b) ∈ G → Nat.pair w.length k ∈ U → b < k

namespace IsStage

variable {G U : Set ℕ}

theorem mem_iff (h : IsStage G U) {j k : ℕ} : Nat.pair j k ∈ U ↔ fn U j = k := by
  have h1 : Nat.pair j (fn U j) ∈ U := Nat.sInf_mem (s := {k | Nat.pair j k ∈ U}) (h.total j)
  exact ⟨fun h2 ↦ h.unique j _ _ h1 h2, fun h2 ↦ h2 ▸ h1⟩

theorem segU_iff (h : IsStage G U) {w : List ℕ} : SegU U w ↔ Seg (fn U) w :=
  forall₂_congr fun i _ ↦ by simp [h.mem_iff]

end IsStage

theorem uar_segU : UAr V fun _ U (w : List ℕ) ↦ SegU U w := by
  have : UAr V fun _ U (w : List ℕ) ↦ ∀ i : ℕ, i < w.length → ∃ k : ℕ, w[i]? = some k ∧
      Nat.pair i k ∈ U := by uarith [Primrec₂.natPair]
  exact this.of_iff fun _ _ _ ↦ Iff.rfl

/-- **The relation is definable in the model.** -/
theorem definable_isStage : ∃ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V P ∧
    ∀ G U : Set ℕ, G ∈ reals V → U ∈ reals V → (P (natSet G) (natSet U) ↔ IsStage G U) := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → List ℕ → Prop, UAr V Q ∧
    ∀ G U w, SegU U w ↔ Q G U w := ⟨_, uar_segU, fun _ _ _ ↦ Iff.rfl⟩
  have h1 : UAr V fun _ U (_ : ℕ) ↦ ∀ j : ℕ, ∃ k : ℕ, Nat.pair j k ∈ U := by
    uarith [Primrec₂.natPair]
  have h2 : UAr V fun _ U (_ : ℕ) ↦ ∀ j k l : ℕ, Nat.pair j k ∈ U → Nat.pair j l ∈ U → k = l := by
    uarith [Primrec₂.natPair]
  have h3 : UAr V fun G _ (n : ℕ) ↦ ∀ u b c : ℕ, Nat.pair n (Nat.pair u b) ∈ G →
      Nat.pair n (Nat.pair u c) ∈ G → b = c := by uarith [Primrec₂.natPair]
  have h4 : UAr V fun G U (n : ℕ) ↦ ∃ J : ℕ, ∀ w : List ℕ, J ≤ w.length → Q G U w → ∀ b k : ℕ,
      Nat.pair n (Nat.pair (encode w) b) ∈ G → Nat.pair w.length k ∈ U → b < k := by
    uarith [Primrec₂.natPair, hQ]
  have h5 := UAr.all (α := ℕ) (P := fun G U _ n ↦ (∀ u b c : ℕ, Nat.pair n (Nat.pair u b) ∈ G →
      Nat.pair n (Nat.pair u c) ∈ G → b = c) → ∃ J : ℕ, ∀ w : List ℕ, J ≤ w.length → Q G U w →
        ∀ b k : ℕ, Nat.pair n (Nat.pair (encode w) b) ∈ G → Nat.pair w.length k ∈ U → b < k)
    ((UAr.imp h3 h4).comp (α := ℕ × ℕ) .snd)
  refine UAr.definable ((h1.and (h2.and h5)).of_iff fun G U _ ↦ ?_)
  simp only [← h]
  exact ⟨fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, h₂, h₃⟩, fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, h₂, h₃⟩⟩

private theorem real_of_ar {T : Set ℕ} {W : Set ZFSet.{u}} (h : Ar (reals W) fun n ↦ n ∈ T) :
    T ∈ reals W := by
  unfold Ar at h
  simpa using h

/-- **There is a stage for all data in the model.** -/
theorem exists_isStage {G : Set ℕ} (hG : G ∈ reals V) : ∃ U ∈ reals V, IsStage G U := by
  have hA := arithClosed_reals (V := V)
  have hGA := ar_mem hG
  let Fun (n : ℕ) : Prop := ∀ u b c : ℕ, Nat.pair n (Nat.pair u b) ∈ G →
    Nat.pair n (Nat.pair u c) ∈ G → b = c
  have hFun : Ar (reals V) Fun := by arith hA [hGA, Primrec₂.natPair]
  let R (j : ℕ) (w w' : List ℕ) : Prop := ∃ k : ℕ, w' = w ++ [k] ∧ ∀ n : ℕ, n ≤ j → Fun n →
    ∀ b : ℕ, Nat.pair n (Nat.pair (encode w) b) ∈ G → b < k
  have happ : Primrec fun p : List ℕ × ℕ ↦ p.1 ++ [p.2] := Primrec.list_concat
  have hR : Ar (reals V) fun p : ℕ × List ℕ × List ℕ ↦ R p.1 p.2.1 p.2.2 := by
    have h1 : Primrec₂ fun (w : List ℕ) (k : ℕ) ↦ w ++ [k] := happ
    arith hA [hGA, hFun, Primrec₂.natPair, h1]
  obtain ⟨f, hf0, hf, hfA⟩ := exists_rec hA hR (fun j w ↦ by
    have key (l : ℕ) : ∃ k : ℕ, ∀ n < l, Fun n → ∀ b : ℕ,
        Nat.pair n (Nat.pair (encode w) b) ∈ G → b < k := by
      induction l with
      | zero => exact ⟨0, fun n hn ↦ by omega⟩
      | succ l ih =>
        obtain ⟨k, hk⟩ := ih
        by_cases h : Fun l ∧ ∃ b, Nat.pair l (Nat.pair (encode w) b) ∈ G
        · obtain ⟨hl, b, hb⟩ := h
          refine ⟨max k (b + 1), fun n hn hF c hc ↦ ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hn with hn | rfl
          · exact (hk n hn hF c hc).trans_le (le_max_left _ _)
          · rw [hl _ _ _ hc hb]
            omega
        · refine ⟨k, fun n hn hF c hc ↦ ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hn with hn | rfl
          · exact hk n hn hF c hc
          · exact (h ⟨hF, c, hc⟩).elim
    obtain ⟨k, hk⟩ := key (j + 1)
    exact ⟨w ++ [k], k, rfl, fun n hn ↦ hk n (by omega)⟩) []
  choose y hy hyG using hf
  have hfy (j : ℕ) : f j = cut y j := by
    induction j with
    | zero => simp [hf0, cut]
    | succ j ih => rw [hy, ih, cut, cut, List.range_succ, List.map_append, List.map_singleton]
  let U : Set ℕ := {n | y n.unpair.1 = n.unpair.2}
  have hU (j k : ℕ) : Nat.pair j k ∈ U ↔ y j = k := by simp [U]
  refine ⟨U, real_of_ar ?_, fun j ↦ ⟨y j, (hU _ _).mpr rfl⟩, fun j k l h1 h2 ↦
    ((hU _ _).mp h1).symm.trans ((hU _ _).mp h2), fun n hn ↦ ⟨n, fun w hw hs b k hb hk ↦ ?_⟩⟩
  · obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × List ℕ → Prop, Ar (reals V) Q ∧ ∀ i v, f i = v ↔ Q (i, v) :=
      ⟨_, hfA, fun _ _ ↦ Iff.rfl⟩
    have : Ar (reals V) fun n : ℕ ↦ ∃ w : List ℕ, Q (n.unpair.1 + 1, w) ∧
        w[n.unpair.1]? = some n.unpair.2 := by arith hA [hQ, Primrec.unpair]
    refine this.of_iff fun n ↦ ?_
    simp only [← h, exists_eq_left', hfy]
    simp [U, cut]
  · have hw' : w = cut y w.length := seg_iff.mp fun i hi ↦ by
      obtain ⟨k, h1, h2⟩ := hs i hi
      rw [h1, (hU _ _).mp h2]
    rw [← (hU _ _).mp hk]
    refine hyG w.length n hw hn b ?_
    rwa [hfy, ← hw']

/-! ### The construction -/

/-- The sequence `r` of codes of functions, in which all earlier functions and all sets of natural
numbers with an earlier number are taken into account. -/
structure IsGround (V : Set ZFSet.{u}) [TransitiveModel V] (ι r : ZFSet.{u})
    (U : ZFSet.{u} → Set ℕ) : Prop where
  memι : ι ∈ V
  inj : IsInjection (powersetIn V ZFSet.omega) (aleph1In V) ι
  mem : r ∈ V
  func : ZFSet.IsFunc (aleph1In V) (powersetIn V ZFSet.omega) r
  real : ∀ α ∈ aleph1In V, U α ∈ reals V ∧ apply r α = natSet (U α)
  stage : ∀ α ∈ aleph1In V, ∃ G ∈ reals V, IsStage G (U α) ∧
    ∀ S ∈ reals V, ∀ ξ ∈ α, ZFSet.pair (natSet S) ξ ∈ ι → ∃ n, row G n = S

/-- **The construction under the continuum hypothesis.** -/
theorem exists_isGround (hCH : CHIn V) : ∃ ι r U, IsGround V ι r U := by
  obtain ⟨P, hP, hPi⟩ := definable_isStage (V := V)
  obtain ⟨ι, hι, hi, r, hr, hf, U, hU, hs⟩ := exists_recursion hCH hP hPi
    fun G hG ↦ exists_isStage hG
  exact ⟨ι, r, U, hι, hi, hr, hf, hU, fun α hα ↦
    let ⟨G, hG, h1, _, h3⟩ := hs α hα
    ⟨G, hG, h1, h3⟩⟩

/-- The systems of tests of the functions at all countable ordinals. -/
@[expose] def systems (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ) :
    Set TestSystem.{u} := {T | ∃ δ ∈ aleph1In V, T = far V (fn (U δ)) δ}

namespace IsGround

variable {θ N ι r α β δ : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}

/-- The graph of a function is arithmetical in the model. -/
theorem ar_fn (h : IsGround V ι r U) (hδ : δ ∈ aleph1In V) :
    Ar (reals V) fun p : ℕ × ℕ ↦ fn (U δ) p.1 = p.2 := by
  obtain ⟨G, -, hG, -⟩ := h.stage δ hδ
  have hA := arithClosed_reals (V := V)
  have h1 := ar_mem (h.real δ hδ).1
  have : Ar (reals V) fun p : ℕ × ℕ ↦ Nat.pair p.1 p.2 ∈ U δ := by
    arith hA [h1, Primrec₂.natPair]
  exact this.of_iff fun p ↦ hG.mem_iff

/-- The systems belong to the model. -/
theorem isIn (h : IsGround V ι r U) {T : TestSystem.{u}} (hT : T ∈ systems V U) : T.IsIn V := by
  obtain ⟨δ, hδ, rfl⟩ := hT
  exact isIn_far (h.ar_fn hδ) (trans aleph1In_mem hδ)

/-- The function at the height of a submodel grows faster than each function of its initial segments
in the submodel. -/
theorem fast (h : IsGround V ι r U) (hm : ArithModel V θ N) (hι : ι ∈ N) (h1 : aleph1In V ∈ N)
    {φ : ℕ → ℕ} (hφ : Ar (reals N) fun p : ℕ × ℕ ↦ φ p.1 = p.2) :
    ∃ J, ∀ j ≥ J, φ (encode (cut (fn (U (N ∩ aleph1In V))) j)) < fn (U (N ∩ aleph1In V)) j := by
  obtain ⟨G, -, hG, hGr⟩ := h.stage _ hm.model.height_mem
  have hA := hm.arithClosed
  let S : Set ℕ := {n | φ n.unpair.1 = n.unpair.2}
  have hS : S ∈ reals N := real_of_ar (by
    obtain ⟨Q, hQ, h'⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ i k, φ i = k ↔ Q (i, k) :=
      ⟨_, hφ, fun _ _ ↦ Iff.rfl⟩
    simp only [S, Set.mem_ofPred_eq, h']
    arith hA [hQ, Primrec.unpair])
  have hSN : natSet.{u} S ∈ N := hS
  have hSP : natSet.{u} S ∈ powersetIn V ZFSet.omega :=
    (mem_powersetIn omega_mem).mpr ⟨hm.model.trans hSN, natSet_subset _⟩
  obtain ⟨ξ', hξ', -⟩ := h.inj.1.2 _ hSP
  obtain ⟨ξ, hξN, hξ⟩ := hm.model.pick (hm.model.section_mem h1 hι hSN)
    ⟨ξ', ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (h.inj.1.1 hξ')).2, hξ'⟩⟩
  obtain ⟨hξ1, hξ⟩ := ZFSet.mem_sep.mp hξ
  obtain ⟨n, hn⟩ := hGr S (hm.model.trans hSN) ξ (ZFSet.mem_inter.mpr ⟨hξN, hξ1⟩) hξ
  have hrow (u b : ℕ) : Nat.pair n (Nat.pair u b) ∈ G ↔ φ u = b := by
    change Nat.pair u b ∈ row G n ↔ _
    rw [hn]
    simp [S]
  obtain ⟨J, hJ⟩ := hG.fast n fun u b c hb hc ↦ ((hrow _ _).mp hb).symm.trans ((hrow _ _).mp hc)
  exact ⟨J, fun j hj ↦ hJ (cut _ j) (by simpa using hj) (hG.segU_iff.mpr (seg_cut _ j)) _ _
    ((hrow _ _).mpr rfl) (hG.mem_iff.mpr (by simp))⟩

/-- **Submodels are good for the system at their height.** -/
theorem good (h : IsGround V ι r U) (hm : ArithModel V θ N) (hι : ι ∈ N)
    (h1 : aleph1In V ∈ N) :
    GoodR (far V (fn (U (N ∩ aleph1In V))) (N ∩ aleph1In V)) farRates N := by
  have hA := hm.arithClosed
  refine good_of hm (fun Y hY hs ↦ ?_) (fun φ hφ k ↦ ?_) fun x hx ↦
    ⟨fun h ↦ ZFSet.mem_inter.mpr ⟨h, hx⟩, fun h ↦ (ZFSet.mem_inter.mp h).1⟩
  · -- the function bounds the finite columns
    obtain ⟨c₀, J₀, hJ₀⟩ := hs
    have hb (u : ℕ) : ∃ b : ℕ, ∀ w : List ℕ, encode w = u → J₀ ≤ w.length →
        ∀ k : ℕ, (w.length, k) ∈ Y → k ≤ b := by
      by_cases hu : ∃ w : List ℕ, encode w = u ∧ J₀ ≤ w.length
      · obtain ⟨w, rfl, hw⟩ := hu
        obtain ⟨b, hb⟩ := ((hJ₀ w.length hw).finite one_pos).bddAbove
        refine ⟨b, fun w' hw' _ k hk ↦ hb ?_⟩
        obtain rfl := encode_injective hw'
        exact hk
      · exact ⟨0, fun w h1 h2 ↦ (hu ⟨w, h1, h2⟩).elim⟩
    obtain ⟨φ, hφ, hφA⟩ := exists_choice hA (R := fun u b ↦ ∀ w : List ℕ, encode w = u →
      J₀ ≤ w.length → ∀ k : ℕ, (w.length, k) ∈ Y → k ≤ b) (by arith hA [hY]) hb
    obtain ⟨J, hJ⟩ := h.fast hm hι h1 hφA
    refine ⟨max J J₀, fun j hj hjY ↦ ?_⟩
    have h2 := hJ j (by omega)
    have h3 := hφ _ (cut (fn (U (N ∩ aleph1In V))) j) rfl (by rw [length_cut]; omega)
      (fn (U (N ∩ aleph1In V)) j) (by rw [length_cut]; exact hjY)
    omega
  · -- the function bounds the values at all initial segments
    have hb (u : ℕ) : ∃ b : ℕ, ∀ w v : List ℕ, encode w = u → (∃ l : ℕ, l ≤ w.length ∧
        v = w.take l) → ∀ c : ℕ, φ (encode v) = c → c ≤ b := by
      by_cases hu : ∃ w : List ℕ, encode w = u
      · obtain ⟨w, rfl⟩ := hu
        refine ⟨(Finset.range (w.length + 1)).sup fun l ↦ φ (encode (w.take l)), ?_⟩
        rintro w' _ hw' ⟨l, hl, rfl⟩ _ rfl
        obtain rfl := encode_injective hw'
        exact Finset.le_sup (f := fun l ↦ φ (encode (w'.take l))) (Finset.mem_range.mpr (by omega))
      · exact ⟨0, fun w _ h1 ↦ (hu ⟨w, h1⟩).elim⟩
    obtain ⟨ψ, hψ, hψA⟩ := exists_choice hA (R := fun u b ↦ ∀ w v : List ℕ, encode w = u →
      (∃ l : ℕ, l ≤ w.length ∧ v = w.take l) → ∀ c : ℕ, φ (encode v) = c → c ≤ b) (by
        obtain ⟨Q, hQ, h'⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ i k, φ i = k ↔ Q (i, k) :=
          ⟨_, hφ, fun _ _ ↦ Iff.rfl⟩
        have h3 : Ar (reals N) fun p : List ℕ × List ℕ ↦ ∃ l : ℕ, l ≤ p.1.length ∧
            p.2 = p.1.take l := by
          have : Ar (reals N) fun p : List ℕ × List ℕ ↦ p.2.length ≤ p.1.length ∧
              ∀ i : ℕ, i < p.2.length → p.2[i]? = p.1[i]? := by arith hA
          refine this.of_iff ?_
          rintro ⟨w, v⟩
          dsimp only
          refine ⟨fun ⟨h1, h2⟩ ↦ ⟨v.length, h1, ?_⟩, ?_⟩
          · refine List.ext_getElem? fun i ↦ ?_
            by_cases hi : i < v.length
            · rw [h2 i hi, List.getElem?_take_of_lt hi]
            · rw [List.getElem?_eq_none (by omega), List.getElem?_take_eq_none (by omega)]
          · rintro ⟨l, hl, rfl⟩
            refine ⟨by simp, fun i hi ↦ ?_⟩
            simp only [List.length_take] at hi
            exact List.getElem?_take_of_lt (by omega)
        obtain ⟨Q', hQ', h''⟩ : ∃ Q : List ℕ × List ℕ → Prop, Ar (reals N) Q ∧
          ∀ w v, (∃ l : ℕ, l ≤ w.length ∧ v = w.take l) ↔ Q (w, v) := ⟨_, h3, fun _ _ ↦ Iff.rfl⟩
        simp only [h', h'']
        arith hA [hQ, hQ']) hb
    obtain ⟨J, hJ⟩ := h.fast hm hι h1 hψA
    refine ⟨max J k, le_max_right _ _, fun j h2 _ ↦ ?_⟩
    refine (hψ _ (cut _ j) (cut _ (max J k)) rfl ⟨max J k, by simpa using h2, ?_⟩ _ rfl).trans
      (hJ j (by omega)).le
    simp [cut, ← List.map_take, List.take_range, min_eq_left h2]

/-- **The ground model.** There is a parameter such that every countable elementary submodel which
contains it is good for some system of the class, and contains the parameters of this system. -/
theorem exists_param (h : IsGround V ι r U) : ∃ z ∈ V,
    ∀ θ N, Model V θ N → z ∈ N → ArithModel V θ N ∧ farRates ∈ N ∧
      (far V (fn (U (N ∩ aleph1In V))) (N ∩ aleph1In V)).Mem N ∧
      GoodR (far V (fn (U (N ∩ aleph1In V))) (N ∩ aleph1In V)) farRates N := by
  have h1 := aleph1In_mem (M := V)
  have h0 : ∅ ∈ aleph1In V := isOrdinal_aleph1In.isTransitive.mem_trans ZFSet.omega_zero
    omega_mem_aleph1In
  have hi := h.isIn ⟨∅, h0, rfl⟩
  let T := far V (fn (U ∅)) ∅
  refine ⟨ZFSet.pair (ZFSet.pair primSet ι) (ZFSet.pair (aleph1In V)
    (ZFSet.pair (ZFSet.pair T.A T.W) (ZFSet.pair T.B (ZFSet.pair T.U farRates)))),
    pair_mem (pair_mem primSet_mem h.memι) (pair_mem h1
      (pair_mem (pair_mem hi.A hi.W)
        (pair_mem hi.B (pair_mem hi.U (farRates_mem V))))), fun θ N hm hX ↦ ?_⟩
  have hp {x y} (h : ZFSet.pair x y ∈ N) := elemSubmodel_pair_proj_mem hm.mem hm.regular
    hm.elem.2.2 h
  obtain ⟨h₁, h₂⟩ := hp hX
  obtain ⟨hprim, hι⟩ := hp h₁
  obtain ⟨h1N, h₅⟩ := hp h₂
  obtain ⟨h₆, h₇⟩ := hp h₅
  have hm' : ArithModel V θ N := ⟨hm, hprim⟩
  exact ⟨hm', (hp (hp h₇).2).2,
    ⟨(hp h₆).1, (hp h₆).2, (hp h₇).1, (hp (hp h₇).2).1, h1N⟩, h.good hm' hι h1N⟩

end IsGround

end TopologyByExample.Forcing.FarPoint
