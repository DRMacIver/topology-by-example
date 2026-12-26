/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Bias
public import TopologyByExample.Forcing.Capture.Signs.Small.Dense
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import Mathlib.Data.Set.Card.Arithmetic

/-!
# A slalom of biased coins

For a name for an infinite subset of the natural numbers, consider the event that `n` is its
first element at or above `N`, restricted to one of the events of a countable dense family.
Whenever this event is sufficiently large, record all coins biased by it. At `n` we include
the lists for all `N ≤ n` and all events with code number at most `n`. The resulting slalom
belongs to the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel MeasureTheory Filter


open PartitionForcing CreatureQSet

/-- Within `U`, the first occurrence of `G` at or above `N` is at `n`. Only used for `N ≤ n`. -/
@[expose] def firstHit {α : Type*} (G : ℕ → Set α) (U : Set α) (N n : ℕ) : Set α :=
  {r | r ∈ U ∧ r ∈ G n ∧ ¬ ∃ j, N ≤ j ∧ j < n ∧ r ∈ G j}

/-- The first occurrence event is measurable. -/
theorem measurableSet_firstHit {α : Type*} [MeasurableSpace α] {G : ℕ → Set α}
    (hG : ∀ n, MeasurableSet (G n)) {U : Set α} (hU : MeasurableSet U) (N n : ℕ) :
    MeasurableSet (firstHit G U N n) := by
  have he : firstHit G U N n = U ∩ (G n ∩ (⋃ j ∈ Set.Ico N n, G j)ᶜ) := by
    ext r
    simp [firstHit, and_assoc]
    tauto
  rw [he]
  exact hU.inter ((hG n).inter
    (MeasurableSet.biUnion ((Set.finite_Ico N n).countable) (fun j _ ↦ hG j)).compl)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {m : MeasureRep.{u, v} M.carrier P}
  {G : ZFSet.{u} → Set m.X}

private def key (c N n a : ZFSet.{u}) := ZFSet.pair (ZFSet.pair c N) (ZFSet.pair n a)

private def query (X : ZFSet.{u}) (Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} →
    ZFSet.{u} → Prop) (z i : ZFSet.{u}) := ∃ c ∈ X, ∃ N ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u},
      ∃ a ∈ ZFSet.omega.{u}, z = key c N n a ∧ Q c N n a i

private theorem query_iff {X c i : ZFSet.{u}} (hc : c ∈ X) (N n a : ℕ)
    {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} :
    query X Q (key c (zfNat N) (zfNat n) (zfNat a)) i ↔ Q c (zfNat N) (zfNat n) (zfNat a) i := by
  refine ⟨?_, fun h ↦ ⟨c, hc, _, zfNat_mem_omega N, _, zfNat_mem_omega n, _,
    zfNat_mem_omega a, rfl, h⟩⟩
  rintro ⟨c', -, N', -, n', -, a', -, he, h⟩
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
  exact h

private theorem exists_first_events (D : DenseEvents m) (hG : IsEvent m G) :
    ∃ A, IsEvent m A ∧ ∀ c ∈ D.codes, ∀ N n a : ℕ,
      A (key c (zfNat N) (zfNat n) (zfNat a)) =
        firstHit (fun j ↦ G (zfNat j)) (D.sets c) N n := by
  have hD := D.mem
  let U := query D.codes fun c _ _ _ i ↦ c = i
  let H := query D.codes fun _ _ n _ i ↦ n = i
  let L := query D.codes fun _ N n _ i ↦ N ⊆ i ∧ i ∈ n
  have hu : Definable2 M.carrier U := by unfold U query key; zfdef
  have hh : Definable2 M.carrier H := by unfold H query key; zfdef
  have hl : Definable2 M.carrier L := by unfold L query key; zfdef
  refine ⟨_, (D.event.pull hu).inter ((hG.pull hh).inter (hG.pull hl).compl), ?_⟩
  intro c hc N n a
  ext r
  simp only [Set.mem_inter_iff, Set.mem_compl_iff, pull, Set.mem_ofPred_eq, U, H, L,
    query_iff hc, firstHit]
  constructor
  · rintro ⟨⟨_, _, rfl, h⟩, ⟨_, _, rfl, h'⟩, hne⟩
    refine ⟨h, h', fun ⟨j, hj, hj', hr⟩ ↦ hne ?_⟩
    exact ⟨_, nat_mem j, ⟨zfNat_subset_iff.mpr hj, zfNat_mem_iff.mpr hj'⟩, hr⟩
  · rintro ⟨h, h', hne⟩
    refine ⟨⟨c, trans hD hc, rfl, h⟩, ⟨_, nat_mem n, rfl, h'⟩, ?_⟩
    rintro ⟨i, _, ⟨hN, hi⟩, hr⟩
    obtain ⟨j, hj, rfl⟩ := mem_zfNat_nat_iff.mp hi
    exact hne ⟨j, zfNat_subset_iff.mp hN, hj, hr⟩

private theorem exists_coin_events (D : DenseEvents m) (C : Coins m) (d : Pairing M.carrier) :
    ∃ H, IsEvent m H ∧ ∀ c ∈ D.codes, ∀ N n a : ℕ,
      H (key c (zfNat N) (zfNat n) (zfNat a)) = C.heads (zfNat (d.num n a)) := by
  have hD := D.mem
  have hd := d.mem
  let R := query D.codes fun _ _ n a i ↦ i ∈ ZFSet.omega ∧ ZFSet.pair (ZFSet.pair n a) i ∈ d.graph
  have hr : Definable2 M.carrier R := by unfold R query key; zfdef
  refine ⟨_, C.event.pull hr, ?_⟩
  intro c hc N n a
  ext r
  simp only [pull, Set.mem_ofPred_eq, R, query_iff hc]
  refine ⟨?_, fun h ↦ ⟨_, nat_mem _, ⟨zfNat_mem_omega _, (d.val _ _ _).mpr rfl⟩, h⟩⟩
  rintro ⟨i, _, ⟨hi, h⟩, hr⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  rwa [(d.val _ _ _).mp h]

private theorem exists_bias_test (D : DenseEvents m) (C : Coins m) (d : Pairing M.carrier)
    (hG : IsEvent m G) :
    ∃ R, Definable2 M.carrier R ∧ ∀ c ∈ D.codes, ∀ N n a : ℕ,
      R (zfNat n) (key c (zfNat N) (zfNat n) (zfNat a)) ↔
      let A := firstHit (fun j ↦ G (zfNat j)) (D.sets c) N n
      1 < (2 : ℝ) ^ n * m.μ.real A ∧ Biased m A (C.heads (zfNat (d.num n a))) := by
  obtain ⟨A, hA, ha⟩ := exists_first_events D hG
  obtain ⟨H, hH, hh⟩ := exists_coin_events D C d
  obtain ⟨σ, hw⟩ := exists_two_pow M.carrier
  have hσ := hw.mem
  have h1 := nat_mem (V := M.carrier) 1
  have hp := hA.above 1
  have ht := hA.greater (hA.inter hH) 4
  have hf := hA.greater (hA.inter hH.compl) 4
  let R (n z : ZFSet.{u}) := (∃ k ∈ ZFSet.omega.{u}, ZFSet.pair n k ∈ σ ∧
    MeasureAbove m A 1 z k (zfNat 1)) ∧
    ((↑(4 : ℕ) : ℝ) * m.μ.real (A z ∩ H z) < m.μ.real (A z) ∨
     (↑(4 : ℕ) : ℝ) * m.μ.real (A z ∩ (H z)ᶜ) < m.μ.real (A z))
  refine ⟨R, by unfold R; zfdef [hp, ht, hf], ?_⟩
  intro c hc N n a
  have he (z : ZFSet.{u}) :
      (∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat n) k ∈ σ ∧ MeasureAbove m A 1 z k (zfNat 1)) ↔
      1 < (2 : ℝ) ^ n * m.μ.real (A z) := by
    constructor
    · rintro ⟨k, -, hk, h⟩
      obtain rfl := hw.eq hk
      simpa [above_iff] using h
    · intro h
      exact ⟨_, zfNat_mem_omega _, hw.val n, above_iff.mpr (by simpa using h)⟩
  simp only [R, he, ha _ hc, hh _ hc, Biased, Nat.cast_ofNat]

/-- A common width for the lists at each coordinate. -/
@[expose] def listWidth (n : ℕ) := ((n + 1) * (n + 1)) * (4 * 2 ^ n)

/-- The common width is represented in every transitive model. -/
theorem exists_listWidth (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ σ, Width V listWidth σ := by
  obtain ⟨_, hw⟩ := exists_two_pow V
  obtain ⟨_, hs⟩ := exists_width_of_primrec (V := V) .succ
  obtain ⟨_, hc⟩ := exists_width_of_primrec (V := V) (f := fun _ ↦ 4)
    (Primrec.nat_iff.mp (.const 4))
  obtain ⟨_, h₁⟩ := hs.mul hs
  obtain ⟨_, h₂⟩ := hc.mul hw
  exact h₁.mul h₂

/-- Collect all biased columns for one event of the dense family and one starting point. -/
private theorem bound_for_pair (D : DenseEvents m) (C : Coins m) (d : Pairing M.carrier)
    (hm : ∀ j, MeasurableSet (G j)) (c : ZFSet.{u}) (N n : ℕ) :
    let A := firstHit (fun j ↦ G (zfNat j)) (D.sets c) N n
    {a : ℕ | 1 < (2 : ℝ) ^ n * m.μ.real A ∧
      Biased m A (C.heads (zfNat (d.num n a)))}.encard ≤ ((4 * 2 ^ n : ℕ) : ℕ∞) := by
  intro A
  by_cases h : 1 < (2 : ℝ) ^ n * m.μ.real A
  · exact C.encard_biased (f := fun a ↦ zfNat (d.num n a))
      (measurableSet_firstHit (fun _ ↦ hm _) (D.meas c) N n)
      (by simpa using h) (fun _ _ ↦ zfNat_mem_omega _)
      (fun _ _ _ _ he ↦ (d.inj (zfNat_injective he)).2) (fun _ ha ↦ ha.2)
  · simp [h]

/-- A ground-model slalom eventually contains all coins biased on first-hit events of
non-negligible probability, simultaneously for all starting points up to the current index. -/
theorem exists_bias_slalom (D : DenseEvents m) (C : Coins m) (d : Pairing M.carrier)
    (hG : IsEvent m G) (hm : ∀ j, MeasurableSet (G j)) :
    ∃ S, Slim M.carrier ZFSet.omega listWidth S ∧ ∀ c ∈ D.codes, ∀ᶠ n : ℕ in atTop,
      ∀ N ≤ n, ∀ a : ℕ, let A := firstHit (fun j ↦ G (zfNat j)) (D.sets c) N n
      1 < (2 : ℝ) ^ n * m.μ.real A → Biased m A (C.heads (zfNat (d.num n a))) →
        ZFSet.pair (zfNat n) (zfNat a) ∈ S := by
  obtain ⟨R, hR, he⟩ := exists_bias_test D C d hG
  obtain ⟨e, heM, hei⟩ := D.count
  have hD := D.mem
  have hω := omega_mem (M := M.carrier)
  let Q (n a : ZFSet.{u}) := ∃ j ∈ ZFSet.omega.{u}, ∃ N ∈ ZFSet.omega.{u},
    j ⊆ n ∧ N ⊆ n ∧ ∃ c ∈ D.codes, ZFSet.pair c j ∈ e ∧ R n (key c N n a)
  have hQ : Definable2 M.carrier Q := by unfold Q key; zfdef [hR]
  let S := ZFSet.pairSep Q ZFSet.omega ZFSet.omega
  refine ⟨S, ⟨pairSep_mem hQ hω hω, fun z hz ↦ ?_, fun n ↦ ?_⟩, fun c hc ↦ ?_⟩
  · obtain ⟨n, hn, a, ha, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, ha⟩
  · let L (p : ℕ × ℕ) := {a : ZFSet.{u} | a ∈ ZFSet.omega ∧ ∃ c ∈ D.codes,
      ZFSet.pair c (zfNat p.1) ∈ e ∧ R (zfNat n) (key c (zfNat p.2) (zfNat n) a)}
    have hb (p : ℕ × ℕ) : (L p).encard ≤ ((4 * 2 ^ n : ℕ) : ℕ∞) := by
      by_cases h : ∃ c ∈ D.codes, ZFSet.pair c (zfNat p.1) ∈ e
      · obtain ⟨c, hc, hce⟩ := h
        refine (Set.encard_le_encard ?_).trans ((Set.encard_image_le zfNat _).trans
          (bound_for_pair D C d hm c p.2 n))
        rintro a ⟨ha, c', hc', hce', hr⟩
        obtain rfl := hei.2 c hc c' hc' _ (zfNat_mem_omega _) hce hce'
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
        exact ⟨a, (he c hc p.2 n a).mp hr, rfl⟩
      · refine le_of_eq_of_le (Set.encard_eq_zero.mpr ?_) zero_le
        exact Set.eq_empty_iff_forall_notMem.mpr fun _ ⟨_, c, hc, hce, _⟩ ↦ h ⟨c, hc, hce⟩
    let F := Finset.range (n + 1) ×ˢ Finset.range (n + 1)
    have hs : slice S n ⊆ ⋃ p ∈ F, L p := by
      intro a ha
      obtain ⟨-, ha, j, hj, N, hN, hjn, hNn, c, hc, hce, hr⟩ :=
        Filling.pair_mem_pairSep.mp ha
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
      have hp : (j, N) ∈ F := Finset.mem_product.mpr
        ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp hjn)),
          Finset.mem_range.mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp hNn))⟩
      exact Set.mem_iUnion₂.mpr ⟨(j, N), hp, ha, c, hc, hce, hr⟩
    refine (Set.encard_le_encard hs).trans ((Finset.set_encard_biUnion_le _ _).trans
      ((Finset.sum_le_sum fun p _ ↦ hb p).trans ?_))
    simp [F, listWidth, nsmul_eq_mul]
  · obtain ⟨j, hj, -⟩ := hei.1.2 _ hc
    have hjω := (ZFSet.pair_mem_prod.mp (hei.1.1 hj)).2
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hjω
    filter_upwards [eventually_ge_atTop j] with n hn N hN a _ hp hb
    exact Filling.pair_mem_pairSep.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega a,
      _, hjω, _, zfNat_mem_omega N, zfNat_subset_iff.mpr hn, zfNat_subset_iff.mpr hN,
      c, hc, hj, (he c hc N n a).mpr ⟨hp, hb⟩⟩

/-- Relative to any member of the dense family and all sufficiently late starting points,
the coin at the first occurrence of `G` has both outcomes with conditional probability at
least a quarter whenever the event has non-negligible probability. -/
@[expose] def Balanced (D : DenseEvents m) (G H : ZFSet.{u} → Set m.X) : Prop :=
  ∀ c ∈ D.codes, ∀ᶠ n : ℕ in atTop, ∀ N ≤ n,
    let A := firstHit (fun j ↦ G (zfNat j)) (D.sets c) N n
    1 < (2 : ℝ) ^ n * m.μ.real A → ¬ Biased m A (H (zfNat n))

/-- Select one coin per stage along row `l` of the family of columns. -/
@[expose] def along (C : Coins m) (d : Pairing M.carrier) (x l : ZFSet.{u}) :
    ZFSet.{u} → Set m.X :=
  pull M C.heads fun n i ↦ ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair l (ZFSet.pair n a) ∈ x ∧
    i ∈ ZFSet.omega ∧ ZFSet.pair (ZFSet.pair n a) i ∈ d.graph

/-- Selection along a row gives definable events. -/
theorem isEvent_along (C : Coins m) (d : Pairing M.carrier) {x l : ZFSet.{u}}
    (hx : RandomColumns M.carrier x) (hl : l ∈ aleph1In M.carrier) : IsEvent m (along C d x l) := by
  have hx' := hx.mem
  have hl' := trans aleph1In_mem hl
  have hd := d.mem
  exact C.event.pull (by zfdef)

/-- Selection along a row gives measurable events. -/
theorem measurableSet_along (C : Coins m) (d : Pairing M.carrier) (x l n : ZFSet.{u}) :
    MeasurableSet (along C d x l n) := measurableSet_pull C.meas n

/-- Some row of the ground-model family yields balanced coins for any given name. -/
theorem exists_balanced (D : DenseEvents m) (C : Coins m) (d : Pairing M.carrier)
    {x : ZFSet.{u}} (hx : RandomColumns M.carrier x) (h : Avoiding M.carrier listWidth x)
    (hG : IsEvent m G) (hm : ∀ j, MeasurableSet (G j)) :
    ∃ l ∈ aleph1In M.carrier, Balanced D G (along C d x l) := by
  obtain ⟨S, hS, hbad⟩ := exists_bias_slalom D C d hG hm
  obtain ⟨l, hl, hl'⟩ := h S hS
  refine ⟨l, hl, fun c hc ↦ ?_⟩
  filter_upwards [hl' l hl (fun _ h ↦ h), hbad c hc] with n hn hb N hN A hp
  obtain ⟨a, ha⟩ := hx.val l hl n
  have hxa := (ha _).mpr rfl
  have he : along C d x l (zfNat n) = C.heads (zfNat (d.num n a)) := by
    ext r
    refine ⟨?_, fun h ↦ ⟨_, nat_mem _, ⟨_, zfNat_mem_omega a, hxa, zfNat_mem_omega _,
      (d.val _ _ _).mpr rfl⟩, h⟩⟩
    rintro ⟨i, _, ⟨b, _, hxb, hi, hbi⟩, hr⟩
    obtain rfl := (ha b).mp hxb
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    rwa [(d.val _ _ _).mp hbi]
  rw [he]
  exact fun h ↦ hn _ hxa (hb N hN a hp h)

end TopologyByExample.Forcing.CaptureSmall
