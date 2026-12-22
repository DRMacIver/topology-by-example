/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomKept.Labels
import TopologyByExample.Forcing.MeasuredQSet.Arith
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The generic sequence of states

We construct a Laver condition such that each generic set containing it yields an infinite sequence
of states. Along the sequence, the trees of the states belong to the generic set and lie below the
given dense sets, and more and more rows and values are taken into account. It follows that no
decided test in the considered rows is bad.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomKept

open TransitiveModel PartitionTight PPointLimit RandomGuess MeasuredQSet Encodable CreatureQSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {θ N D F p f : ZFSet.{u}}
  {I : Info.{u}} {r : ℕ → ℕ} {a : ℕ → Bool} {S : ℕ → Set ℕ} {G : Set ZFSet.{u}}

/-- The second stage has one more row, whose threshold is not smaller than the number of the old
prescribed values, and at least `k` prescribed values. -/
structure Grows (k : ℕ) (x x' : Stage) : Prop where
  row : ∃ n, x'.2.1 = x.2.1 ++ [n + 1] ∧ x.2.2.length ≤ n
  values : x.2.2 <+: x'.2.2
  length : k ≤ x'.2.2.length

private theorem ar_grows {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦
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

/-- A sequence of states in a generic set. -/
structure Track (M : Set ZFSet.{u}) [TransitiveModel M] (N D f : ZFSet.{u}) (a : ℕ → Bool)
    (S : ℕ → Set ℕ) (G : Set ZFSet.{u}) (v C : ℕ → ZFSet.{u}) (x : ℕ → Stage)
    (d : ℕ → ℕ → Str → ℝ) : Prop where
  state : ∀ k, IsState M N D a S (v k) (C k) (x k) (d k)
  generic : ∀ k, C k ∈ G
  grows : ∀ k, Grows k (x k) (x (k + 1))
  captures : ∀ k, Captures M N (apply f (zfNat k)) (C (k + 1))
  cofinal : ∀ k, ∀ p ∈ G, ∃ n ≥ k, ∃ p' ∈ G, IsLaverStem p' (v n) ∧ (laverPoset M).Le p' p ∧
    (laverPoset M).Le p' (C n)

/-- **The construction.** -/
theorem LaverModel.exists_track (h : LaverModel M θ N I) (hDM : D ∈ M) (hR : Rows M r D)
    (hnm : ∀ κ, nm M D κ ∈ N) (hU : pointCode a S ∈ reals M) (hc : Caught (reals N) a S)
    (hf : f ∈ M) (hff : IsFunction f) (hfN : ∀ k : ℕ, apply f (zfNat k) ∈ N ∧
      ZFSet.pair (zfNat k) (apply f (zfNat k)) ∈ f ∧
        (laverPoset M).IsDense (apply f (zfNat k))) {v₀ C₀ : ZFSet.{u}} {x₀ : Stage}
    {d₀ : ℕ → Str → ℝ} (h₀ : IsState M N D a S v₀ C₀ x₀ d₀) :
    ∃ q, (laverPoset M).Le q C₀ ∧ ∀ G, IsGeneric (laverPoset M) G → q ∈ G →
      ∃ v C x d, x 0 = x₀ ∧ Track M N D f a S G v C x d := by
  have hm := h.arith.model
  have hNM := hm.elem.1
  have hω := omega_mem (M := M)
  have hP := laverP_mem (M := M)
  have hle := (laverPoset M).le_mem
  have hFS := finSeqs_mem_of_mem (M := M) hω
  have hPω := powersetIn_mem hω
  obtain ⟨L, Z, hL, hLi⟩ := h.exists_labels hDM hR hnm hU
  obtain ⟨J, hJ, hJi⟩ := exists_rel (M := M) (R := fun k e e' ↦ ∃ x x' : Stage, encode x = e ∧
    encode x' = e' ∧ Grows k x x') (ar_grows (arithClosed_reals (V := M)))
  let R (k s s' : ZFSet.{u}) : Prop := ∃ v ∈ finSeqs ZFSet.omega, ∃ C ∈ laverP M,
    ∃ e ∈ ZFSet.omega, ∃ g ∈ powersetIn M ZFSet.omega, ∃ v' ∈ finSeqs ZFSet.omega,
    ∃ C' ∈ laverP M, ∃ e' ∈ ZFSet.omega, ∃ g' ∈ powersetIn M ZFSet.omega,
      s = ZFSet.pair v (ZFSet.pair C (ZFSet.pair e g)) ∧
      s' = ZFSet.pair v' (ZFSet.pair C' (ZFSet.pair e' g')) ∧
      ZFSet.pair k (ZFSet.pair e e') ∈ J ∧ ∃ K ∈ N, ZFSet.pair k K ∈ f ∧
        ∀ p ∈ laverP M, ZFSet.pair p C' ∈ (laverPoset M).le → ∃ y ∈ N, y ∈ K ∧ ∃ p' ∈ laverP M,
          ZFSet.pair p' p ∈ (laverPoset M).le ∧ ZFSet.pair p' y ∈ (laverPoset M).le
  have hRd : Definable3 M R := by unfold R; zfdef
  have hdata {v C : ZFSet.{u}} {x : Stage} {d : ℕ → Str → ℝ} (hs : IsState M N D a S v C x d) :
      v ∈ finSeqs ZFSet.omega ∧ natSet (tab d) ∈ powersetIn M ZFSet.omega :=
    ⟨(mem_laverP.mp hs.cond).2.1 hs.stem.1,
      (mem_powersetIn hω).mpr ⟨hm.trans hs.tab, natSet_subset _⟩⟩
  obtain ⟨q, hq, -, hqG⟩ := exists_run hL hRd (fun k hk v C z hz n hn ↦ by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨⟨ε, ν, σ⟩, d, hs, rfl⟩ := (hLi _ _ _).mp hz
    obtain ⟨hF, hFf, hFd⟩ := hfN k
    obtain ⟨X, g, d', hg, hX, hd'⟩ := h.exists_succ hs.mem hs.cond hs.stem (hnm (ν.length + 2))
      (down_nm hR _) hF hFd
    obtain ⟨i, hi, ε', n', σ', h1, h2, h3, h4⟩ := exists_goodState hR hc hs.reads
      (isNode_stem hs.cond hs.stem) hs.tab hs.good hg (fun i ↦ (hX i).2.1)
        (fun i ↦ (hX i).2.2.1) (fun i ↦ (hX i).2.2.2.2) hd' (max (n + 1) k)
    obtain ⟨hXN, hXC, hXs, hXF, hXr⟩ := hX i
    have hs' : IsState M N D a S (snoc v (zfNat (g i))) (X i) (ε', ν ++ [n' + 1], σ') (d' i) := by
      refine ⟨hXC.mem_left, hXN, hXs, ?_, ?_, h4⟩
      · simpa using hXr
      · have hA := h.arith.arithClosed
        have : Ar (reals N) fun c : ℕ ↦ c ∈ tab (d' i) :=
          hd'.comp hA (f := fun c ↦ (i, c)) (.pair (.const _) .id)
        simp only [Ar, decode_nat, Option.some.injEq, exists_eq_left'] at this
        exact this
    have hgn : n < g i := by
      have := hg i
      have := le_max_left (n + 1) k
      omega
    refine ⟨_, zfNat_mem_omega (g i), zfNat_mem_iff.mpr hgn, X i, _, (hLi _ _ _).mpr
      ⟨_, _, hs', rfl⟩, (laverPoset_le_iff.mp hXC).2.2, v, (hdata hs).1, C, hs.cond, _,
        zfNat_mem_omega _, _, (hdata hs).2, _, (hdata hs').1, _, hs'.cond, _, zfNat_mem_omega _, _,
        (hdata hs').2, rfl, rfl, (hJi _ _ _).mpr ⟨_, _, rfl, rfl, ⟨n', rfl, ?_⟩, h1, ?_⟩, _, hF,
        hFf, fun p _ hp ↦ ?_⟩
    · exact h1.length_le.trans h3
    · exact (le_max_right _ _).trans h2
    · obtain ⟨y, hy, hyF, p', h5, h6⟩ := hXF p hp
      exact ⟨y, hy, hyF, p', h5.mem_left, h5, h6⟩) ((hLi _ _ _).mpr ⟨x₀, d₀, h₀, rfl⟩)
  refine ⟨q, hq, fun G hG hqGm ↦ ?_⟩
  obtain ⟨s, hs0, hs⟩ := hqG G hG hqGm
  have h1 (k : ℕ) : ∃ v C x d, IsState M N D a S v C x d ∧ s k = lstate v C (stateData x d) := by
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
  (h : Track M N D f a S G v C x d)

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
theorem not_hit (hR : Rows M r D) (k l : ℕ) (hp : p ∈ G) :
    ¬ Hit (Dec D p) (x k).2 (seg a l) := by
  intro hh
  obtain ⟨n, hn, p', hp', hs, h1, h2⟩ := h.cofinal k p hp
  have hst := h.state n
  have h3 : Hit (Dec D p') (x n).2 (seg a l) :=
    (hh.mono (hR.unique p') fun e m t ↦ hR.down _ _ e m t h1).ext (h.ext hn)
  have h4 := hst.reads.one_le (down_nm hR _) h2 (isNode_stem h1.mem_left hs)
    (mem_dc.mpr ⟨h1.mem_left, Nat.le_succ _, h3⟩)
  exact not_below (hst.reads.isDensity (isNode_stem hst.cond hst.stem) (down_nm hR _) _) h4
    hst.good.2.1

omit h in
/-- Tests which are needed for a level are decided in the generic set. -/
theorem exists_long (hDM : D ∈ M) (hR : Rows M r D) (hG : IsGeneric (laverPoset M) G)
    (ν : List ℕ) (q : ℕ) (hp : p ∈ G) : ∃ p' ∈ G, (laverPoset M).Le p' p ∧
      ∃ l₀, ∀ l ≥ l₀, Long (Dec D p') ν q (seg a l) := by
  classical
  have hω := omega_mem (M := M)
  obtain ⟨ρ, hρ, hρ'⟩ := exists_rel (M := M) (R := fun e m n ↦ ∃ t : Test, encode (e, m, t) = n)
    (by have hA := arithClosed_reals (V := M); arith hA)
  have h1 (e m : ℕ) {p : ZFSet.{u}} (hp : p ∈ G) : ∃ p' ∈ G, (laverPoset M).Le p' p ∧
      ∃ t, Dec D p' e m t := by
    have he : zfNat e ∈ M := trans hω (zfNat_mem_omega e)
    have hm : zfNat m ∈ M := trans hω (zfNat_mem_omega m)
    obtain ⟨p', hp', h2, h3⟩ := hG.meets_denseBelow hp (D := ZFSet.sep (fun w ↦ ∃ n ∈ ZFSet.omega,
      ZFSet.pair (zfNat e) (ZFSet.pair (zfNat m) n) ∈ ρ ∧ ZFSet.pair w n ∈ D) (laverP M))
      (sep_mem_of_definable (by zfdef) laverP_mem) fun w hw _ ↦ by
        obtain ⟨w', hw', t, ht⟩ := hR.dense w hw e m
        exact ⟨w', ZFSet.mem_sep.mpr ⟨hw'.mem_left, _, zfNat_mem_omega _,
          (hρ' _ _ _).mpr ⟨t, rfl⟩, ht⟩, hw'⟩
    obtain ⟨-, n, hn, h4, h5⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨t, rfl⟩ := (hρ' _ _ _).mp h4
    exact ⟨p', hp', h3, t, h5⟩
  have h2 (F : Finset (ℕ × ℕ)) : ∃ p' ∈ G, (laverPoset M).Le p' p ∧ ∃ l₀ : ℕ, ∀ x ∈ F,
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
theorem not_bad (hDM : D ∈ M) (hR : Rows M r D) (hG : IsGeneric (laverPoset M) G) {k e n m : ℕ}
    (he : (x k).2.1[e]? = some (n + 1)) (hnm : n ≤ m) (hp : p ∈ G) {t : Test}
    (ht : Dec D p e m t) : ¬ Bad a S t := by
  rintro (⟨s, hs, hsa⟩ | ⟨q, s, w, hs, hsa, hw⟩)
  · exact h.not_hit hR k s.length hp (.inl ⟨e, n, m, t, s, he, hnm, ht, hs, by rw [← hsa]⟩)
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
  refine h.not_hit hR (k' + 1) (max l₀ s.length) hp' (.inr ⟨q, _, hl, h2 _ (le_max_left _ _),
    fun h3 ↦ hv ((h3 w).mpr ⟨e, n, m, t, he', hnm, hmq, hR.down _ _ _ _ _ h1 ht, s, hs, ?_⟩)⟩)
  conv_lhs => rw [hsa]
  exact seg_prefix a (le_max_right _ _)

/-- The dense sets are met in the submodel. -/
theorem meets (hNM : N ∈ M) (hG : IsGeneric (laverPoset M) G) {k : ℕ}
    (hF : apply f (zfNat k) ∈ M) (hFP : apply f (zfNat k) ⊆ laverP M) :
    ∃ y ∈ G, y ∈ apply f (zfNat k) ∩ N := by
  have hle := (laverPoset M).le_mem
  have hi := inter_mem hF hNM
  obtain ⟨p, hp, h1, -⟩ := hG.meets_denseBelow (h.generic (k + 1)) (D := ZFSet.sep (fun w ↦
    ∃ y ∈ apply f (zfNat k) ∩ N, ZFSet.pair w y ∈ (laverPoset M).le) (laverP M))
    (sep_mem_of_definable (by zfdef) laverP_mem) fun w _ hw ↦ by
      obtain ⟨y, hy, hyF, w', h1, h2⟩ := h.captures k w hw
      exact ⟨w', ZFSet.mem_sep.mpr ⟨h1.mem_left, y, ZFSet.mem_inter.mpr ⟨hyF, hy⟩, h2⟩, h1⟩
  obtain ⟨-, y, hy, h2⟩ := ZFSet.mem_sep.mp h1
  exact ⟨y, hG.upward hp (hFP (ZFSet.mem_inter.mp hy).1) h2, hy⟩

end Track

end TopologyByExample.Forcing.RandomKept
