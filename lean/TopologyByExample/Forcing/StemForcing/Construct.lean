/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.StemForcing.Labels
import TopologyByExample.Forcing.MeasuredQSet.Arith
import TopologyByExample.Forcing.FilterMiller.Coding
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomGuess.Submodel
import TopologyByExample.Forcing.Arithmetic.Choice
import TopologyByExample.Forcing.Arithmetic.Submodel

/-!
# The generic sequence of states

We construct a condition such that each generic set containing it yields an infinite sequence
of states. Along the sequence, the conditions of the states belong to the generic set and lie below
the given dense sets, and more and more rows and values are taken into account. It follows that no
decided test in the considered rows is bad.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomKept

open PartitionTight RandomGuess MeasuredQSet Encodable

/-- The second stage has one more row, whose threshold is not smaller than the number of the old
prescribed values, and at least `k` prescribed values. -/
structure Grows (k : ℕ) (x x' : Stage) : Prop where
  row : ∃ n, x'.2.1 = x.2.1 ++ [n + 1] ∧ x.2.2.length ≤ n
  values : x.2.2 <+: x'.2.2
  length : k ≤ x'.2.2.length

/-- Growth of stages is arithmetical. -/
theorem ar_grows {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦
    ∃ x x' : Stage, encode x = p.2.1 ∧ encode x' = p.2.2 ∧ Grows p.1 x x' := by
  have : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ ∃ x x' : Stage, encode x = p.2.1 ∧ encode x' = p.2.2 ∧
      (∃ n, x'.2.1 = x.2.1 ++ [n + 1] ∧ x.2.2.length ≤ n) ∧ x.2.2 <+: x'.2.2 ∧
        p.1 ≤ x'.2.2.length := by arith h𝒩
  exact this.of_iff fun p ↦ exists_congr fun x ↦ exists_congr fun x' ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ ⟨fun ⟨h1, h2, h3⟩ ↦ ⟨h1, h2, h3⟩, fun h ↦ ⟨h.row, h.values, h.length⟩⟩

/-- Growing stages have growing indices. -/
theorem Grows.ext {k : ℕ} {x x' : Stage} (h : Grows k x x') : Ext x.2 x'.2 := by
  obtain ⟨n, h1, h2⟩ := h.row
  refine ⟨h1 ▸ List.prefix_append _ _, h.values, fun e n' h3 h4 ↦ ?_⟩
  rw [h1, List.getElem?_append_right h3] at h4
  obtain ⟨_, h5⟩ := List.getElem?_eq_some_iff.mp h4
  simp only [List.getElem_singleton] at h5
  omega

end TopologyByExample.Forcing.RandomKept

namespace TopologyByExample.Forcing.RandomKept.Stem

open TransitiveModel PartitionTight PPointLimit RandomGuess MeasuredQSet Encodable CreatureQSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {ℙ : ForcingPoset M}
  {St : ZFSet.{u} → ZFSet.{u} → Prop} {θ N D F p f : ZFSet.{u}}
  {I : Info.{u}} {r : ℕ → ℕ} {a : ℕ → Bool} {S : ℕ → Set ℕ} {G : Set ZFSet.{u}}

/-- A sequence of states in a generic set. -/
structure Track (ℙ : ForcingPoset M) (St : ZFSet.{u} → ZFSet.{u} → Prop) (N D f : ZFSet.{u})
    (a : ℕ → Bool) (S : ℕ → Set ℕ) (G : Set ZFSet.{u}) (v C : ℕ → ZFSet.{u}) (x : ℕ → Stage)
    (d : ℕ → ℕ → Str → ℝ) : Prop where
  state : ∀ k, IsState ℙ St N D a S (v k) (C k) (x k) (d k)
  generic : ∀ k, C k ∈ G
  grows : ∀ k, Grows k (x k) (x (k + 1))
  captures : ∀ k, Captures ℙ N (apply f (zfNat k)) (C (k + 1))
  cofinal : ∀ k, ∀ p ∈ G, ∃ n ≥ k, ∃ p' ∈ G, St p' (v n) ∧ ℙ.Le p' p ∧
    ℙ.Le p' (C n)

/-- **The good successors.** The sets of a rich sequence of the submodel contain arbitrarily late
successors for which there is a good state with one more row and more prescribed values. -/
private theorem exists_late (h : StemModel ℙ St θ N I) (hR : Rows ℙ r D)
    (hnm : ∀ κ, nm ℙ D κ ∈ N) (hc : Caught (reals N) a S) {F v C E : ZFSet.{u}} (hF : F ∈ N)
    (hFd : ℙ.IsDense F) {x : Stage} {d : ℕ → Str → ℝ} (hs : IsState ℙ St N D a S v C x d)
    (hE : E ∈ N) (hEr : IsRich ℙ St C v E) (j k n : ℕ) :
    ∃ l > n, ZFSet.pair (zfNat j) (zfNat l) ∈ E ∧ ∃ C' x' d',
      IsState ℙ St N D a S (snoc v (zfNat l)) C' x' d' ∧ ℙ.Le C' C ∧ Captures ℙ N F C' ∧
        Grows k x x' := by
  classical
  have hA := h.arith.arithClosed
  have hne := h.arith.nonempty
  obtain ⟨ε, ν, σ⟩ := x
  obtain ⟨X, t, d', hX, hd'⟩ := h.exists_succ hs.mem hs.stem (hnm (ν.length + 2))
    (down_nm hR _) hF hFd
  have hex (i : ℕ) : ∃ l, i ≤ l ∧ ZFSet.pair (zfNat j) (zfNat l) ∈ E := by
    obtain ⟨l, hl, hil, hlE⟩ := hEr.large _ (zfNat_mem_omega j) _ (zfNat_mem_omega i)
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
    exact ⟨l, (zfNat_mem_iff.mp hil).le, hlE⟩
  let g (i : ℕ) : ℕ := Nat.find (hex i)
  have hg (i : ℕ) : i ≤ g i ∧ ZFSet.pair (zfNat j) (zfNat (g i)) ∈ E := Nat.find_spec (hex i)
  have hX' (i : ℕ) : t (g i) = snoc v (zfNat (g i)) :=
    (hX (g i)).2.2.2.2.2 (hEr.succ _ (zfNat_mem_omega j) _ (zfNat_mem_omega _) (hg i).2)
  have hj := h.arith.nat j
  have h1 : Ar (reals N) fun l : ℕ ↦ ZFSet.pair (zfNat j) (zfNat l) ∈ E :=
    (ar_of_bdef h.arith (R := fun l _ _ _ _ ↦ ZFSet.pair (zfNat j) l ∈ E) (by bdef hne)).comp hA
      (f := fun l : ℕ ↦ (l, 0, 0, 0, 0)) (.pair .id (.const _))
  obtain ⟨Q, hQ, hQi⟩ : ∃ Q : ℕ → Prop, Ar (reals N) Q ∧
      ∀ l, ZFSet.pair (zfNat j) (zfNat l) ∈ E ↔ Q l := ⟨_, h1, fun _ ↦ Iff.rfl⟩
  obtain ⟨T, hT, hTi⟩ : ∃ T : ℕ × ℕ → Prop, Ar (reals N) T ∧ ∀ i c, c ∈ tab (d' i) ↔ T (i, c) :=
    ⟨_, hd', fun _ _ ↦ Iff.rfl⟩
  have h2 : Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ tab (d' (g p.1)) := by
    have : Ar (reals N) fun p : ℕ × ℕ ↦ ∃ l : ℕ, (p.1 ≤ l ∧ Q l ∧ ∀ m : ℕ, m < l → p.1 ≤ m →
      ¬ Q m) ∧ T (l, p.2) := by arith hA [hQ, hT]
    refine this.of_iff fun p ↦ ?_
    simp only [hTi]
    constructor
    · rintro ⟨l, ⟨h3, h4, h5⟩, h6⟩
      obtain rfl : l = g p.1 := ((Nat.find_eq_iff (hex p.1)).mpr
        ⟨⟨h3, (hQi l).mpr h4⟩, fun m hm ⟨h7, h8⟩ ↦ h5 m hm h7 ((hQi m).mp h8)⟩).symm
      exact h6
    · exact fun h3 ↦ ⟨g p.1, ⟨(hg _).1, (hQi _).mp (hg _).2, fun m hm h4 h5 ↦
        Nat.find_min (hex p.1) hm ⟨h4, (hQi m).mpr h5⟩⟩, h3⟩
  obtain ⟨i, hi, ε', n', σ', h3, h4, h5, h6⟩ := exists_goodState (X := fun i ↦ X (g i)) hR hc
    hs.reads ⟨h.stemmed, hs.stem⟩ hs.tab hs.good (fun i ↦ (hg i).1) (fun i ↦ (hX (g i)).2.1)
      (fun i ↦ hX' i ▸ (hX (g i)).2.2.1) (fun i ↦ hX' i ▸ (hX (g i)).2.2.2.2.1) h2 (max (n + 1) k)
  obtain ⟨hXN, hXC, hXs, hXF, hXr, -⟩ := hX (g i)
  refine ⟨g i, ?_, (hg i).2, X (g i), (ε', ν ++ [n' + 1], σ'), d' (g i),
    ⟨hXN, hX' i ▸ hXs, ?_, ?_, h6⟩, hXC, hXF, ⟨n', rfl, h3.length_le.trans h5⟩, h3,
    (le_max_right _ _).trans h4⟩
  · have := (hg i).1
    have := le_max_left (n + 1) k
    omega
  · simpa using hX' i ▸ hXr
  · have : Ar (reals N) fun c : ℕ ↦ c ∈ tab (d' (g i)) :=
      hd'.comp hA (f := fun c ↦ (g i, c)) (.pair (.const _) .id)
    simp only [Ar, decode_nat, Option.some.injEq, exists_eq_left'] at this
    exact this

/-- **The construction.** -/
theorem StemModel.exists_track (h : StemModel ℙ St θ N I) (hDM : D ∈ M) (hR : Rows ℙ r D)
    (hnm : ∀ κ, nm ℙ D κ ∈ N) (hU : pointCode a S ∈ reals M) (hc : Caught (reals N) a S)
    (hf : f ∈ M) (hff : IsFunction f) (hfN : ∀ k : ℕ, apply f (zfNat k) ∈ N ∧
      ZFSet.pair (zfNat k) (apply f (zfNat k)) ∈ f ∧
        ℙ.IsDense (apply f (zfNat k))) {v₀ C₀ : ZFSet.{u}} {x₀ : Stage}
    {d₀ : ℕ → Str → ℝ} (h₀ : IsState ℙ St N D a S v₀ C₀ x₀ d₀) :
    ∃ q, ℙ.Le q C₀ ∧ ∀ G, IsGeneric ℙ G → q ∈ G →
      ∃ v C x d, x 0 = x₀ ∧ Track ℙ St N D f a S G v C x d := by
  have hm := h.arith.model
  have hNM := hm.elem.1
  have hω := omega_mem (M := M)
  have hP := ℙ.P_mem
  have hle := ℙ.le_mem
  have hFS := finSeqs_mem_of_mem (M := M) hω
  have hPω := powersetIn_mem hω
  obtain ⟨L, Z, hL, hLi⟩ := h.exists_labels hDM hR hnm hU
  obtain ⟨J, hJ, hJi⟩ := exists_rel (M := M) (R := fun k e e' ↦ ∃ x x' : Stage, encode x = e ∧
    encode x' = e' ∧ Grows k x x') (ar_grows (arithClosed_reals (V := M)))
  let R (k s s' : ZFSet.{u}) : Prop := ∃ v ∈ finSeqs ZFSet.omega, ∃ C ∈ ℙ.P,
    ∃ e ∈ ZFSet.omega, ∃ g ∈ powersetIn M ZFSet.omega, ∃ v' ∈ finSeqs ZFSet.omega,
    ∃ C' ∈ ℙ.P, ∃ e' ∈ ZFSet.omega, ∃ g' ∈ powersetIn M ZFSet.omega,
      s = ZFSet.pair v (ZFSet.pair C (ZFSet.pair e g)) ∧
      s' = ZFSet.pair v' (ZFSet.pair C' (ZFSet.pair e' g')) ∧
      ZFSet.pair k (ZFSet.pair e e') ∈ J ∧ ∃ K ∈ N, ZFSet.pair k K ∈ f ∧
        ∀ p ∈ ℙ.P, ZFSet.pair p C' ∈ ℙ.le → ∃ y ∈ N, y ∈ K ∧ ∃ p' ∈ ℙ.P,
          ZFSet.pair p' p ∈ ℙ.le ∧ ZFSet.pair p' y ∈ ℙ.le
  have hRd : Definable3 M R := by unfold R; zfdef
  have hS := h.stemmed
  have hdata {v C : ZFSet.{u}} {x : Stage} {d : ℕ → Str → ℝ} (hs : IsState ℙ St N D a S v C x d) :
      v ∈ finSeqs ZFSet.omega ∧ natSet (tab d) ∈ powersetIn M ZFSet.omega :=
    ⟨hS.seq hs.stem,
      (mem_powersetIn hω).mpr ⟨hm.trans hs.tab, natSet_subset _⟩⟩
  obtain ⟨q, hq, -, hqG⟩ := hS.run hL hRd (fun k hk v C z hz ↦ by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨x, d, hs, rfl⟩ := (hLi _ _ _).mp hz
    obtain ⟨hF, hFf, hFd⟩ := hfN k
    obtain ⟨E, hE, hEr⟩ := h.exists_rich hs.mem hs.stem
    have hvM := trans (M := M) hFS (hS.seq hs.stem)
    have hCM := hm.trans hs.mem
    have hkM := trans (M := M) hω (zfNat_mem_omega k)
    have hzM : lstate v C (stateData x d) ∈ M := trans hL.mem hz
    have hZ := hL.data
    have hsn : DefTerm M fun ρ ↦ snoc v (ρ 0) := .snoc (.const hvM) (.var 0)
    have hsn' {i : ℕ} : DefTerm M fun ρ ↦ snoc v (ρ i) := .snoc (.const hvM) (.var i)
    let B := ZFSet.sep (fun l ↦ ∃ C' ∈ ℙ.P, ∃ z' ∈ Z, ZFSet.pair (snoc v l) (ZFSet.pair C' z') ∈ L ∧
      ZFSet.pair C' C ∈ ℙ.le ∧ R (zfNat k) (lstate v C (stateData x d))
        (ZFSet.pair (snoc v l) (ZFSet.pair C' z'))) ZFSet.omega
    have hLM := hL.mem
    have hB' (y κ : ZFSet.{u}) (hy : y ∈ M) (hκ : κ ∈ M) : ZFSet.sep (fun l ↦ ∃ C' ∈ ℙ.P, ∃ z' ∈ Z,
        ZFSet.pair (snoc v l) (ZFSet.pair C' z') ∈ L ∧ ZFSet.pair C' C ∈ ℙ.le ∧
          R κ y (ZFSet.pair (snoc v l) (ZFSet.pair C' z'))) ZFSet.omega ∈ M := by
      clear_value R
      exact sep_mem_of_definable (by zfdef [hRd, hsn']) hω
    have hB : B ∈ M := hB' _ _ hzM hkM
    obtain ⟨W, hW, hWC, hWs, hWB⟩ := hEr.meets B ((mem_powersetIn hω).mpr ⟨hB, ZFSet.sep_subset⟩)
      fun j hj n hn ↦ by
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        obtain ⟨l, hl, hlE, C', x', d', hs', hC', hXF, hgr⟩ :=
          exists_late h hR hnm hc hF hFd hs hE hEr j k n
        have h1 := (hLi _ _ _).mpr ⟨x', d', hs', rfl⟩
        refine ⟨zfNat l, ZFSet.mem_sep.mpr ⟨zfNat_mem_omega l, C', hC'.mem_left, _,
          (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hL.sub h1)).2).2, h1, hC', ?_⟩,
            zfNat_mem_iff.mpr hl, hlE⟩
        refine ⟨v, (hdata hs).1, C, hS.mem hs.stem, _, zfNat_mem_omega _, _, (hdata hs).2, _,
          (hdata hs').1, _, hC'.mem_left, _, zfNat_mem_omega _, _, (hdata hs').2, rfl, rfl,
            (hJi _ _ _).mpr ⟨_, _, rfl, rfl, hgr⟩, _, hF, hFf, fun p _ hp ↦ ?_⟩
        obtain ⟨y, hy, hyF, p', h5, h6⟩ := hXF p hp
        exact ⟨y, hy, hyF, p', h5.mem_left, h5, h6⟩
    refine ⟨W, hWC, hWs, fun j hj ⟨Y, hY, hYs⟩ ↦ ?_⟩
    obtain ⟨-, C', -, z', -, h1, h2, h3⟩ := ZFSet.mem_sep.mp (hWB j hj Y hY.mem_left hY hYs)
    exact ⟨C', z', h1, h2, h3⟩) ((hLi _ _ _).mpr ⟨x₀, d₀, h₀, rfl⟩)
  refine ⟨q, hq, fun G hG hqGm ↦ ?_⟩
  obtain ⟨s, hs0, hs⟩ := hqG G hG hqGm
  have h1 (k : ℕ) : ∃ v C x d, IsState ℙ St N D a S v C x d ∧ s k = lstate v C (stateData x d) := by
    obtain ⟨h1, ⟨v, C, z, h2, -⟩, -⟩ := hs k
    obtain ⟨x, d, h3, rfl⟩ := (hLi v C z).mp (h2 ▸ h1)
    exact ⟨v, C, x, d, h3, h2⟩
  choose v C x d hst hsk using h1
  refine ⟨v, C, x, d, ?_, hst, fun k ↦ ?_, fun k ↦ ?_, fun k ↦ ?_, fun k p hp ↦ ?_⟩
  · obtain ⟨-, -, h2⟩ := lstate_inj ((hsk 0).symm.trans hs0)
    exact encode_injective (zfNat_injective (ZFSet.pair_inj.mp h2).1)
  · obtain ⟨-, ⟨v', C', z', h2, h3⟩, -⟩ := hs k
    obtain ⟨-, rfl, -⟩ := lstate_inj ((hsk k).symm.trans h2)
    exact h3
  · obtain ⟨-, -, ⟨v₁, -, C₁, -, e₁, he₁, g₁, -, v₂, -, C₂, -, e₂, he₂, g₂, -, h2, h3, h4, -⟩, -⟩ :=
      hs k
    obtain ⟨-, -, h5⟩ := lstate_inj ((hsk k).symm.trans h2)
    obtain ⟨-, -, h6⟩ := lstate_inj ((hsk (k + 1)).symm.trans h3)
    rw [← (ZFSet.pair_inj.mp h5).1, ← (ZFSet.pair_inj.mp h6).1] at h4
    obtain ⟨y, y', h7, h8, h9⟩ := (hJi _ _ _).mp h4
    exact encode_injective h7 ▸ encode_injective h8 ▸ h9
  · obtain ⟨-, -, ⟨v₁, -, C₁, -, e₁, he₁, g₁, -, v₂, -, C₂, -, e₂, he₂, g₂, -, h2, h3, h4, K, -, h5,
      h6⟩, -⟩ := hs k
    obtain ⟨-, rfl, -⟩ := lstate_inj ((hsk (k + 1)).symm.trans h3)
    obtain rfl := hff.2 _ _ _ h5 (hfN k).2.1
    intro p hp
    obtain ⟨y, hy, hyK, p', -, h7, h8⟩ := h6 p hp.mem_left hp
    exact ⟨y, hy, hyK, p', h7, h8⟩
  · obtain ⟨-, -, -, h2⟩ := hs k
    obtain ⟨n, hn, v', C', z', h3, p', h4, h5, h6, h7⟩ := h2 p hp
    obtain ⟨rfl, rfl, -⟩ := lstate_inj ((hsk n).symm.trans h3)
    exact ⟨n, hn, p', h4, h5, h6, h7⟩

/-! ### Properties of the sequence -/

namespace Track

variable {v C : ℕ → ZFSet.{u}} {x : ℕ → Stage} {d : ℕ → ℕ → Str → ℝ}
  (h : Track ℙ St N D f a S G v C x d)

include h

/-- The indices are extended. -/
theorem ext {k n : ℕ} (hkn : k ≤ n) : Ext (x k).2 (x n).2 := by
  induction n, hkn using Nat.le_induction with
  | base => exact .refl _
  | succ n _ ih => exact ih.trans (h.grows n).ext

/-- The number of rows. -/
theorem length_rows (k : ℕ) : (x k).2.1.length = (x 0).2.1.length + k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    obtain ⟨n, h1, -⟩ := (h.grows k).row
    rw [h1, List.length_append, ih, List.length_singleton, Nat.add_assoc]

/-- Later rows have a threshold. -/
theorem exists_row {e : ℕ} (he : (x 0).2.1.length ≤ e) : ∃ k n, (x k).2.1[e]? = some (n + 1) := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le he
  obtain ⟨n, h1, -⟩ := (h.grows j).row
  refine ⟨j + 1, n, ?_⟩
  rw [h1, ← h.length_rows j, List.getElem?_append_right le_rfl]
  simp

/-- Intervals of the point are not hit. -/
theorem not_hit (hS : Stemmed ℙ St) (hR : Rows ℙ r D) (k l : ℕ) (hp : p ∈ G) :
    ¬ Hit (Dec D p) (x k).2 (seg a l) := by
  intro hh
  obtain ⟨n, hn, p', hp', hs, h1, h2⟩ := h.cofinal k p hp
  have hst := h.state n
  have h3 : Hit (Dec D p') (x n).2 (seg a l) :=
    (hh.mono (hR.unique p') fun e m t ↦ hR.down _ _ e m t h1).ext (h.ext hn)
  have h4 := hst.reads.one_le (down_nm hR _) h2 ⟨hS, hs⟩
    (mem_dc.mpr ⟨h1.mem_left, Nat.le_succ _, h3⟩)
  exact not_below (hst.reads.isDensity ⟨hS, hst.stem⟩ (down_nm hR _) _) h4
    hst.good.2.1

omit h in
/-- Tests which are needed for a level are decided in the generic set. -/
theorem exists_long (hDM : D ∈ M) (hR : Rows ℙ r D) (hG : IsGeneric ℙ G)
    (ν : List ℕ) (q : ℕ) (hp : p ∈ G) : ∃ p' ∈ G, ℙ.Le p' p ∧
      ∃ l₀, ∀ l ≥ l₀, Long (Dec D p') ν q (seg a l) := by
  classical
  have hω := omega_mem (M := M)
  obtain ⟨ρ, hρ, hρ'⟩ := exists_rel (M := M) (R := fun e m n ↦ ∃ t : Test, encode (e, m, t) = n)
    (by have hA := arithClosed_reals (V := M); arith hA)
  have h1 (e m : ℕ) {p : ZFSet.{u}} (hp : p ∈ G) : ∃ p' ∈ G, ℙ.Le p' p ∧
      ∃ t, Dec D p' e m t := by
    have he : zfNat e ∈ M := trans hω (zfNat_mem_omega e)
    have hm : zfNat m ∈ M := trans hω (zfNat_mem_omega m)
    obtain ⟨p', hp', h2, h3⟩ := hG.meets_denseBelow hp (D := ZFSet.sep (fun w ↦ ∃ n ∈ ZFSet.omega,
      ZFSet.pair (zfNat e) (ZFSet.pair (zfNat m) n) ∈ ρ ∧ ZFSet.pair w n ∈ D) (ℙ.P))
      (sep_mem_of_definable (by zfdef) ℙ.P_mem) fun w hw _ ↦ by
        obtain ⟨w', hw', t, ht⟩ := hR.dense w hw e m
        exact ⟨w', ZFSet.mem_sep.mpr ⟨hw'.mem_left, _, zfNat_mem_omega _,
          (hρ' _ _ _).mpr ⟨t, rfl⟩, ht⟩, hw'⟩
    obtain ⟨-, n, hn, h4, h5⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨t, rfl⟩ := (hρ' _ _ _).mp h4
    exact ⟨p', hp', h3, t, h5⟩
  have h2 (F : Finset (ℕ × ℕ)) : ∃ p' ∈ G, ℙ.Le p' p ∧ ∃ l₀ : ℕ, ∀ x ∈ F,
      ∃ t, Dec D p' x.1 x.2 t ∧ ∀ q' s v, (q', s, v) ∈ t.2 → s.length ≤ l₀ := by
    induction F using Finset.induction_on with
    | empty => exact ⟨p, hp, .refl (hG.subset hp), 0, by simp⟩
    | insert y F _ ih =>
      obtain ⟨p', hp', h2, l₀, h3⟩ := ih
      obtain ⟨p₁, hp₁, h4, t, ht⟩ := h1 y.1 y.2 hp'
      obtain ⟨l₁, hl₁⟩ : ∃ l₁ : ℕ, ∀ z ∈ t.2, z.2.1.length ≤ l₁ :=
        ⟨(t.2.map fun z ↦ z.2.1.length).sum, fun z hz ↦
          List.single_le_sum (fun _ _ ↦ Nat.zero_le _) _ (List.mem_map_of_mem hz)⟩
      refine ⟨p₁, hp₁, h4.trans h2, max l₀ l₁, fun z hz ↦ ?_⟩
      rcases Finset.mem_insert.mp hz with rfl | hz
      · exact ⟨t, ht, fun q' s v hs ↦ (hl₁ _ hs).trans (le_max_right _ _)⟩
      · obtain ⟨t', ht', h5⟩ := h3 z hz
        exact ⟨t', hR.down _ _ _ _ _ h4 ht', fun q' s v hs ↦ (h5 q' s v hs).trans (le_max_left _ _)⟩
  obtain ⟨p', hp', h3, l₀, h4⟩ := h2 (Finset.range ν.length ×ˢ Finset.range (q + 1))
  refine ⟨p', hp', h3, l₀, fun l hl e n m h5 _ h6 ↦ ?_⟩
  obtain ⟨t, ht, h7⟩ := h4 (e, m) (by
    have := (List.getElem?_eq_some_iff.mp h5).1
    simp only [Finset.mem_product, Finset.mem_range]
    omega)
  exact ⟨t, ht, fun q' s v hs ↦ (h7 q' s v hs).trans (by simpa using hl)⟩

/-- **The decided tests in the considered rows are not bad.** -/
theorem not_bad (hS : Stemmed ℙ St) (hDM : D ∈ M) (hR : Rows ℙ r D) (hG : IsGeneric ℙ G)
    {k e n m : ℕ}
    (he : (x k).2.1[e]? = some (n + 1)) (hnm : n ≤ m) (hp : p ∈ G) {t : Test}
    (ht : Dec D p e m t) : ¬ Bad a S t := by
  rintro (⟨s, hs, hsa⟩ | ⟨q, s, w, hs, hsa, hw⟩)
  · exact h.not_hit hS hR k s.length hp (.inl ⟨e, n, m, t, s, he, hnm, ht, hs, by rw [← hsa]⟩)
  -- a later state prescribes the values at the level `q`
  let k' := max k (q + 1)
  have hq : q < (x (k' + 1)).2.2.length := by
    have := (h.grows k').length
    have := le_max_right k (q + 1)
    omega
  have hx := h.ext (show k ≤ k' + 1 by have := le_max_left k (q + 1); omega)
  have he' : (x (k' + 1)).2.1[e]? = some (n + 1) := by
    obtain ⟨h1, h2⟩ := List.getElem?_eq_some_iff.mp he
    rw [← h2]
    exact List.prefix_iff_getElem?.mp hx.rows e h1
  have hl := List.getElem?_eq_getElem hq
  have hv : w ∉ (x (k' + 1)).2.2[q] := fun h1 ↦
    hw ((h.state (k' + 1)).good.2.2 _ (.refl _) q _ hl w h1)
  have hmq := ((hR.small p _ _ _ ht).level _ _ _ hs).1
  obtain ⟨p', hp', h1, l₀, h2⟩ := exists_long hDM hR hG (x (k' + 1)).2.1 q hp
  refine h.not_hit hS hR (k' + 1) (max l₀ s.length) hp' (.inr ⟨q, _, hl, h2 _ (le_max_left _ _),
    fun h3 ↦ hv ((h3 w).mpr ⟨e, n, m, t, he', hnm, hmq, hR.down _ _ _ _ _ h1 ht, s, hs, ?_⟩)⟩)
  conv_lhs => rw [hsa]
  exact seg_prefix a (le_max_right _ _)

/-- The dense sets are met in the submodel. -/
theorem meets (hNM : N ∈ M) (hG : IsGeneric ℙ G) {k : ℕ}
    (hF : apply f (zfNat k) ∈ M) (hFP : apply f (zfNat k) ⊆ ℙ.P) :
    ∃ y ∈ G, y ∈ apply f (zfNat k) ∩ N := by
  have hle := ℙ.le_mem
  have hi := inter_mem hF hNM
  obtain ⟨p, hp, h1, -⟩ := hG.meets_denseBelow (h.generic (k + 1)) (D := ZFSet.sep (fun w ↦
    ∃ y ∈ apply f (zfNat k) ∩ N, ZFSet.pair w y ∈ ℙ.le) (ℙ.P))
    (sep_mem_of_definable (by zfdef) ℙ.P_mem) fun w _ hw ↦ by
      obtain ⟨y, hy, hyF, w', h1, h2⟩ := h.captures k w hw
      exact ⟨w', ZFSet.mem_sep.mpr ⟨h1.mem_left, y, ZFSet.mem_inter.mpr ⟨hyF, hy⟩, h2⟩, h1⟩
  obtain ⟨-, y, hy, h2⟩ := ZFSet.mem_sep.mp h1
  exact ⟨y, hG.upward hp (hFP (ZFSet.mem_inter.mp hy).1) h2, hy⟩

end Track

end TopologyByExample.Forcing.RandomKept.Stem
