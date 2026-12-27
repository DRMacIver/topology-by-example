/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.FairModel
public import TopologyByExample.Forcing.HechlerIteration.Ground
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.StringMeasure.Guesses
import TopologyByExample.Forcing.Arithmetic.Choice

/-!
# Fair sequences under the continuum hypothesis

Under the continuum hypothesis there is a sequence of length `ω₁` which is fair, and such that
the sequence of the complements is also fair (`exists_fair`). Each member is chosen for the
countably many sets of finite measures with smaller index, so that it contains the support of some
measure in each of these sets and is disjoint from the support of another. If a sequence and its
complement are fair, then the sequence is eventually splitting.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open TransitiveModel PartitionTight Hechler RandomGuess Encodable CreatureQSet

/-- The set of codes has members on all final segments. -/
@[expose] def Met (T : Set ℕ) : Prop := ∀ m, ∃ f : Code, IsCode m f ∧ encode f ∈ T

/-- The set contains the support of a measure in `T` and is disjoint from the support of another. -/
@[expose] def Balances (T a : Set ℕ) : Prop :=
  (∃ f : Code, encode f ∈ T ∧ 0 < f.2 ∧ ∀ i : ℕ, i ∈ f.1 → i ∈ a) ∧
    ∃ f : Code, encode f ∈ T ∧ 0 < f.2 ∧ ∀ i : ℕ, i ∈ f.1 → ¬ i ∈ a

theorem net_nonneg {f : Code} {a : Set ℕ} (h : ∀ i ∈ f.1, i ∈ a) : 0 ≤ net f a := by
  refine div_nonneg (List.sum_nonneg fun x hx ↦ ?_) (Nat.cast_nonneg _)
  obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hx
  simp [side, h i hi]

/-- One set balances each of countably many sets of measures. -/
theorem exists_balances {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {T : ℕ → Set ℕ}
    (hT : Ar 𝒩 fun p : ℕ × ℕ ↦ p.2 ∈ T p.1) : ∃ a ∈ 𝒩, ∀ n, Met (T n) → Balances (T n) a := by
  obtain ⟨Q, hQ, hQi⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ n j, j ∈ T n ↔ Q (n, j) :=
    ⟨_, hT, fun _ _ ↦ Iff.rfl⟩
  have hM : Ar 𝒩 fun n : ℕ ↦ Met (T n) := by
    obtain ⟨Q', hQ', h⟩ : ∃ Q : ℕ × Code → Prop, Ar 𝒩 Q ∧ ∀ m f, IsCode m f ↔ Q (m, f) :=
      ⟨_, ar_isCode h𝒩, fun _ _ ↦ Iff.rfl⟩
    simp only [Met, h, hQi]
    arith h𝒩 [hQ, hQ']
  let R (j : ℕ) (b b' : ℕ × Code × Code) : Prop :=
    (Met (T j) → (Q (j, encode b'.2.1) ∧ 0 < b'.2.1.2) ∧ Q (j, encode b'.2.2) ∧ 0 < b'.2.2.2) ∧
      b.1 ≤ b'.1 ∧ (∀ i : ℕ, i ∈ b'.2.1.1 → b.1 ≤ i ∧ i < b'.1) ∧
        (∀ i : ℕ, i ∈ b'.2.2.1 → b.1 ≤ i ∧ i < b'.1 ∧ ¬ i ∈ b'.2.1.1)
  have hR : Ar 𝒩 fun p : ℕ × (ℕ × Code × Code) × ℕ × Code × Code ↦ R p.1 p.2.1 p.2.2 := by
    simp only [R]
    arith h𝒩 [hQ, hM]
  have hbd (l : List ℕ) : ∃ B, ∀ i ∈ l, i < B :=
    ⟨l.sum + 1, fun i hi ↦ Nat.lt_succ_of_le (List.le_sum_of_mem hi)⟩
  obtain ⟨F, -, hF, hFA⟩ := exists_rec h𝒩 hR (fun j b ↦ by
    by_cases hj : Met (T j)
    · obtain ⟨f, hf, hfT⟩ := hj b.1
      obtain ⟨B, hB⟩ := hbd f.1
      obtain ⟨g, hg, hgT⟩ := hj (max b.1 B)
      obtain ⟨B', hB'⟩ := hbd g.1
      refine ⟨(max b.1 (max B B'), f, g), fun _ ↦ ⟨⟨(hQi _ _).mp hfT, hf.1⟩, (hQi _ _).mp hgT,
        hg.1⟩, le_max_left _ _, fun i hi ↦ ⟨hf.2.2 i hi, ?_⟩, fun i hi ↦ ⟨?_, ?_, fun h ↦ ?_⟩⟩
      · exact (hB i hi).trans_le ((le_max_left _ _).trans (le_max_right _ _))
      · exact (le_max_left _ _).trans (hg.2.2 i hi)
      · exact (hB' i hi).trans_le ((le_max_right _ _).trans (le_max_right _ _))
      · exact absurd (hB i h) (((le_max_right _ _).trans (hg.2.2 i hi)).not_gt)
    · exact ⟨(b.1, zeroCode, zeroCode), fun h ↦ (hj h).elim, le_rfl, by simp [zeroCode],
        by simp [zeroCode]⟩) (0, zeroCode, zeroCode)
  have hmono : Monotone fun j ↦ (F j).1 := monotone_nat_of_le_succ fun j ↦ (hF j).2.1
  let a : Set ℕ := {i | ∃ j, i ∈ (F (j + 1)).2.1.1}
  have ha : a ∈ 𝒩 := by
    obtain ⟨Q', hQ', h⟩ : ∃ Q : ℕ × ℕ × Code × Code → Prop, Ar 𝒩 Q ∧ ∀ j b, F j = b ↔ Q (j, b) :=
      ⟨_, hFA, fun _ _ ↦ Iff.rfl⟩
    have : Ar 𝒩 fun i : ℕ ↦ ∃ (j : ℕ) (b : ℕ × Code × Code), Q' (j + 1, b) ∧ i ∈ b.2.1.1 := by
      arith h𝒩 [hQ']
    have h1 := this.of_iff (Q := fun i ↦ i ∈ a) fun i ↦ by
      simp only [← h, a, Set.mem_ofPred_eq, exists_eq_left']
    simpa [Ar] using h1
  refine ⟨a, ha, fun n hn ↦ ?_⟩
  obtain ⟨h1, -, h2, h3⟩ := hF n
  obtain ⟨⟨h4, h5⟩, h6, h7⟩ := h1 hn
  refine ⟨⟨_, (hQi _ _).mpr h4, h5, fun i hi ↦ ⟨n, hi⟩⟩, _, (hQi _ _).mpr h6, h7, ?_⟩
  rintro i hi ⟨k, hk⟩
  obtain ⟨h8, h9, h10⟩ := h3 i hi
  obtain ⟨h11, h12⟩ := (hF k).2.2.1 i hk
  rcases lt_trichotomy k n with h | rfl | h
  · exact absurd (h12.trans_le (hmono (show k + 1 ≤ n from h))) h8.not_gt
  · exact h10 hk
  · exact absurd (h9.trans_le (hmono (show n + 1 ≤ k from h))) h11.not_gt

private theorem par_balances : PAr.{u} fun G U (_ : ℕ) ↦ Met G → Balances G U := by
  have h1 : PAr.{u} fun G _ (_ : ℕ) ↦ Met G := by
    refine PAr.all (P := fun G _ (_ : ℕ) m ↦ ∃ f : Code, IsCode m f ∧ encode f ∈ G)
      (PAr.ex (P := fun G _ (p : ℕ × ℕ) f ↦ IsCode p.2 f ∧ encode f ∈ G) (PAr.and ?_ (by parith)))
    exact par_isCode.comp (f := fun p : (ℕ × ℕ) × Code ↦ (p.1.2, p.2)) (by parith)
  refine h1.imp ?_
  unfold Balances
  parith

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- Under the continuum hypothesis there is a sequence such that both the sequence and the sequence
of the complements are fair. -/
theorem exists_fair (hCH : CHIn N) : ∃ X ∈ N, ∃ Y ∈ N, Fair N X (aleph1In N) ∧
    Fair N Y (aleph1In N) ∧ ∀ η ∈ aleph1In N, row Y η = (row X η)ᶜ := by
  have h𝒩 : ArithClosed (reals N) := arithClosed_reals
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hQ := powersetIn_mem hw
  have hzero : (zfNat.{u} 0) ∈ N := TransitiveModel.trans hw (zfNat_mem_omega 0)
  have h0 : (∅ : ZFSet.{u}) ∈ powersetIn N ZFSet.omega :=
    (mem_powersetIn hw).mpr ⟨empty_mem N, ZFSet.empty_subset _⟩
  obtain ⟨g, hg, hgf, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hQ h1 h0 hCH
  obtain ⟨D, hD, hDm⟩ := exists_graph h1 hw hg hgf
  obtain ⟨B, hB, hBi⟩ := exists_definable par_balances.{u}
  have hB := hB N
  have hBi (G U : Set ℕ) : B (zfNat 0) (natSet G) (natSet U) ↔ (Met G → Balances G U) :=
    (hBi _ _ _).trans (by simp)
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := N) Primrec₂.natPair
  have hrow {i : ZFSet.{u}} {x : ZFSet.{u}} (hx : x ∈ powersetIn N ZFSet.omega.{u})
      (h : ∀ j ∈ ZFSet.omega.{u}, j ∈ x ↔ ZFSet.pair i j ∈ D) : x = natSet (row D i) := by
    ext j
    constructor
    · intro hj
      have hjw := ((mem_powersetIn hw).mp hx).2 hj
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hjw
      exact zfNat_mem_natSet.mpr ((h _ hjw).mp hj)
    · intro hj
      have hjw := natSet_subset _ hj
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hjw
      exact (h _ hjw).mpr (zfNat_mem_natSet.mp hj)
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N) (P := fun η a ↦ ∀ i ∈ η,
      ∃ x ∈ powersetIn N ZFSet.omega.{u}, (∀ j ∈ ZFSet.omega.{u}, j ∈ x ↔ ZFSet.pair i j ∈ D) ∧
        B (zfNat 0) x a) h1 hQ (by zfdef [hB]) fun η hη ↦ by
    obtain ⟨e, he, hei⟩ := isCountableIn_of_mem_aleph1In hη
    have hηN := TransitiveModel.trans h1 hη
    let S : Set ℕ := {c | ∃ n j, c = Nat.pair n j ∧ ∃ i ∈ η, ZFSet.pair i (zfNat n) ∈ e ∧
      ZFSet.pair i (zfNat j) ∈ D}
    have hS : S ∈ reals N := by
      refine mem_reals (P := fun c ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair n j) c ∈ π ∧ ∃ i ∈ η, ZFSet.pair i n ∈ e ∧ ZFSet.pair i j ∈ D)
        (by zfdef) fun c ↦ ?_
      constructor
      · rintro ⟨n, hn, j, hj, hp, h⟩
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
        exact ⟨n, j, (hpi _ _ _).mp hp, h⟩
      · rintro ⟨n, j, hc, h⟩
        exact ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega j, (hpi _ _ _).mpr hc, h⟩
    have hSa : Ar (reals N) fun n : ℕ ↦ n ∈ S := by simpa [Ar] using hS
    obtain ⟨a, ha, hab⟩ := exists_balances h𝒩 (T := fun n ↦ {j | Nat.pair n j ∈ S}) (by
      simp only [Set.mem_ofPred_eq]
      arith h𝒩 [hSa, Primrec₂.natPair])
    refine ⟨natSet a, (mem_powersetIn hw).mpr ⟨ha, natSet_subset a⟩, fun i hi ↦ ?_⟩
    have hiN := TransitiveModel.trans hηN hi
    refine ⟨_, (mem_powersetIn hw).mpr ⟨row_mem hD hiN, natSet_subset _⟩, fun j hj ↦ ?_,
      (hBi _ _).mpr ?_⟩
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact zfNat_mem_natSet
    · obtain ⟨n, hn, -⟩ := hei.1.2 i hi
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hei.1.1 hn)).2
      have : {j | Nat.pair n j ∈ S} = row D i := by
        ext j
        constructor
        · rintro ⟨n', j', he', i', hi', h2, h3⟩
          obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he'
          obtain rfl := hei.2 _ hi' _ hi _ (zfNat_mem_omega n) h2 hn
          exact h3
        · exact fun h ↦ ⟨n, j, rfl, i, hi, hn, h⟩
      exact this ▸ hab n
  obtain ⟨X, hX, hXm⟩ := exists_graph h1 hw hf hff
  let Y := ZFSet.prod (aleph1In N) ZFSet.omega \ X
  have hY : Y ∈ N := sdiff_mem (prod_mem h1 hw) hX
  have hc (η : ZFSet.{u}) (hη : η ∈ aleph1In N) : row Y η = (row X η)ᶜ := by
    ext n
    exact ZFSet.mem_sdiff.trans (and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hη, zfNat_mem_omega n⟩))
  have key (T : Set ℕ) (hT : T ∈ reals N) (hm : Met T) : ∃ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ξ ∈ η → Balances T (row X η) := by
    obtain ⟨ξ, hξ, hξT⟩ := hgs _ ((mem_powersetIn hw).mpr ⟨hT, natSet_subset T⟩)
    have hgT := apply_eq_of_mem (isFunction_of_isFunc hgf) hξT
    have hr : row D ξ = T := by
      ext n
      refine (hDm _ _).trans ?_
      rw [hgT, and_iff_right hξ, and_iff_right (zfNat_mem_omega n), zfNat_mem_natSet]
    refine ⟨ξ, hξ, fun η hη hlt ↦ ?_⟩
    obtain ⟨x, hx, hxr, hxB⟩ := hfs η hη ξ hlt
    obtain rfl := hrow hx hxr
    obtain ⟨a, ha⟩ := exists_natSet ((mem_powersetIn hw).mp (apply_mem_codomain hff hη)).2
    have hra : row X η = a := by
      ext n
      refine (hXm _ _).trans ?_
      rw [← ha, and_iff_right hη, and_iff_right (zfNat_mem_omega n), zfNat_mem_natSet]
    rw [← ha, hBi, hr] at hxB
    exact hra ▸ hxB hm
  have hl {f : Code} {a : Set ℕ} (b : ℕ) (h : 0 < f.2) (hn : 0 ≤ net f a) :
      Lin zeroCode zeroCode f (b + 1) a :=
    ⟨by simp [zeroCode], by simp [zeroCode], h, by omega, by
      simp only [net_zeroCode, add_zero]
      positivity⟩
  refine ⟨X, hX, Y, hY, fun b T hT hm ↦ ?_, fun b T hT hm ↦ ?_, hc⟩
  · obtain ⟨ξ, hξ, h⟩ := key T hT hm
    refine ⟨ξ, hξ, fun η hη hlt ↦ ?_⟩
    obtain ⟨⟨f, hfT, hf, hs⟩, -⟩ := h η hη hlt
    exact ⟨f, hfT, hl b hf (net_nonneg hs)⟩
  · obtain ⟨ξ, hξ, h⟩ := key T hT hm
    refine ⟨ξ, hξ, fun η hη hlt ↦ ?_⟩
    obtain ⟨-, f, hfT, hf, hs⟩ := h η hη hlt
    exact ⟨f, hfT, hl b hf (net_nonneg fun i hi ↦ hc η hη ▸ hs i hi)⟩

/-- The members of a fair sequence eventually meet a given infinite set in an infinite set. -/
private theorem Fair.often {X : ZFSet.{u}} (h : Fair N X (aleph1In N)) (hX : X ∈ N) {x : ZFSet.{u}}
    (hx : x ∈ N) (ho : Often (· ∈ x)) : ∃ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ξ ∈ η →
      Often fun j ↦ ZFSet.pair η j ∈ X ∧ j ∈ x := by
  have h𝒩 : ArithClosed (reals N) := arithClosed_reals
  let x' : Set ℕ := {n | zfNat n ∈ x}
  have hx' : x' ∈ reals N := mem_reals (P := fun n ↦ n ∈ x) (by zfdef) fun _ ↦ Iff.rfl
  have hxa : Ar (reals N) fun n : ℕ ↦ n ∈ x' := by simpa [Ar] using hx'
  have hS : Ar (reals N) fun p : ℕ × Code ↦ ∃ n : ℕ, p.2 = ([n], 1) ∧ p.1 < n ∧ n ∈ x' := by
    arith h𝒩 [hxa]
  obtain ⟨ξ, hξ, hs⟩ := h.sections hX 2 hS
  refine ⟨ξ, hξ, fun η hη hlt m hm ↦ ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨f, ⟨a, ha, n, hf, hmn, hn⟩, hl⟩ := hs m (fun k ↦ by
    obtain ⟨j, hj, hkj, hjx⟩ := ho _ (zfNat_mem_omega (max m k))
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
    have hkn := zfNat_mem_iff.mp hkj
    exact ⟨([n], 1), ⟨one_pos, le_rfl, by
      simp only [List.mem_singleton, forall_eq]; omega⟩, (m, ([n], 1)), encodek (m, ([n], 1)), n,
        rfl, (le_max_left _ _).trans_lt hkn, hjx⟩) η hη hlt
  obtain rfl := Option.some_injective _ ((encodek (m, f)).symm.trans ha)
  obtain rfl : f = ([n], 1) := hf
  refine ⟨_, zfNat_mem_omega n, zfNat_mem_iff.mpr hmn, ?_, hn⟩
  by_contra hno
  have h1 := hl.2.2.2.2
  have h2 : n ∉ row X η := hno
  rw [net_zeroCode, net] at h1
  simp only [side, h2, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, ite_false] at h1
  norm_num at h1

/-- If a sequence and the sequence of the complements are fair, then the sequence is eventually
splitting. -/
theorem Fair.eventuallySplits {X Y : ZFSet.{u}} (h : Fair N X (aleph1In N)) (hX : X ∈ N)
    (h' : Fair N Y (aleph1In N)) (hY : Y ∈ N)
    (hc : ∀ η ∈ aleph1In N, row Y η = (row X η)ᶜ) : EventuallySplits N X (aleph1In N) := by
  intro x hx ho
  obtain ⟨ξ₁, hξ₁, h1⟩ := h.often hX hx ho
  obtain ⟨ξ₂, hξ₂, h2⟩ := h'.often hY hx ho
  obtain ⟨ξ, hξ, habove⟩ := exists_above (isOrdinal_aleph1In (M := N)) hξ₁ hξ₂
  refine ⟨ξ, hξ, fun η hη hlt ↦ ⟨h1 η hη (habove η hη hlt).1,
    (h2 η hη (habove η hη hlt).2).mono fun j hj hjY ↦ ⟨?_, hjY.2⟩⟩⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
  have : n ∈ row Y η := hjY.1
  rw [hc η hη] at this
  exact this

end TopologyByExample.Forcing.SummableLaver
