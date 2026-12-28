/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
import Mathlib.Combinatorics.HalesJewett

/-!
# Common ultrafilter recurrence under CH

Keep sets of times containing arbitrarily long lists of successive positive multiples
of arbitrarily large integers. For each pair of commuting continuous maps, thin such
a set to another along which some point returns under both maps. The multidimensional
van der Waerden theorem gives density of each finite return requirement on a minimal
subsystem. Diagonalization and CH give a common free ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.CommonRecurrence

open Set Filter Function Topology TopologicalSpace
open Cardinal hiding univ

private abbrev M := ℕ × ℕ
private abbrev X := ℕ → Bool

private def Large (A : Set ℕ) : Prop :=
  ∀ n : ℕ, ∃ b > n, ∀ i ∈ Icc 1 n, i * b ∈ A

private theorem grid_bound (S : Finset M) (κ : Type) [Finite κ] :
    ∃ L : ℕ, ∀ C : M → κ, ∃ a > 0, a ≤ L ∧ ∃ b c, ∀ s ∈ S, C (a • s + b) = c := by
  let : TopologicalSpace κ := ⊥
  have : DiscreteTopology κ := ⟨rfl⟩
  let U (a : ℕ) := {C : M → κ | 0 < a ∧ ∃ b c, ∀ s ∈ S, C (a • s + b) = c}
  have hu (a : ℕ) : IsOpen (U a) := by
    simp only [U, ofPred_and, ofPred_exists, ofPred_forall]
    refine isOpen_const.inter (isOpen_iUnion fun b ↦ isOpen_iUnion fun c ↦
      isOpen_biInter_finset fun s _ ↦ ?_)
    exact (isOpen_discrete ({c} : Set κ)).preimage
      (show Continuous (fun C : M → κ ↦ C (a • s + b)) from continuous_apply _)
  have hc : univ ⊆ ⋃ a, U a := by
    intro C _
    exact mem_iUnion.mpr (Combinatorics.exists_mono_homothetic_copy S C)
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover U hu hc
  refine ⟨F.sup id, fun C ↦ ?_⟩
  obtain ⟨a, ha, h, hb⟩ := mem_iUnion₂.mp (hF (mem_univ C))
  exact ⟨a, h, Finset.le_sup (f := id) ha, hb⟩

private theorem minimal_system (T : M → X → X) (ht : ∀ m, Continuous (T m))
    (hz : ∀ x, T 0 x = x) (ha : ∀ m n x, T (m + n) x = T m (T n x)) :
    ∃ D : Set X, IsClosed D ∧ D.Nonempty ∧ (∀ m, MapsTo (T m) D D) ∧
      ∀ U : Set X, IsOpen U → (D ∩ U).Nonempty →
        ∃ K : Finset M, ∀ x ∈ D, ∃ k ∈ K, T k x ∈ U := by
  let P := {D : Set X | IsClosed D ∧ D.Nonempty ∧ ∀ m, MapsTo (T m) D D}
  have H : ∀ C ⊆ P, IsChain (· ⊆ ·) C → C.Nonempty →
      ∃ D ∈ P, ∀ s ∈ C, D ⊆ s := by
    intro C hc ht hn
    have : Nonempty C := hn.to_subtype
    have hd : Directed (· ⊇ ·) (fun i : C ↦ i.val) := by
      intro i j
      rcases ht.total i.property j.property with h | h
      · exact ⟨i, Subset.rfl, h⟩
      exact ⟨j, h, Subset.rfl⟩
    refine ⟨⋂ i : C, i.val, ⟨isClosed_iInter fun i ↦ (hc i.property).1, ?_, ?_⟩,
      fun s hs ↦ iInter_subset (fun i : C ↦ i.val) ⟨s, hs⟩⟩
    · exact IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ hd
        (fun i ↦ (hc i.property).2.1) (fun i ↦ (hc i.property).1.isCompact)
        (fun i ↦ (hc i.property).1)
    intro m x hx
    exact mem_iInter.mpr fun i ↦ (hc i.property).2.2 m (mem_iInter.mp hx i)
  obtain ⟨D, _, ⟨hd, hn, hi⟩, hmin⟩ := zorn_superset_nonempty P H univ
    ⟨isClosed_univ, univ_nonempty, fun _ _ _ ↦ mem_univ _⟩
  refine ⟨D, hd, hn, hi, fun U hu hU ↦ ?_⟩
  let V (m : M) := T m ⁻¹' U
  have hv (m : M) : IsOpen (V m) := hu.preimage (ht m)
  have hc : D ⊆ ⋃ m, V m := by
    by_contra h
    have H : D \ ⋃ m, V m ∈ P := by
      refine ⟨hd.sdiff (isOpen_iUnion hv), not_subset.mp h, fun m x hx ↦ ⟨hi m hx.1, ?_⟩⟩
      intro hm
      obtain ⟨n, hn⟩ := mem_iUnion.mp hm
      exact hx.2 (mem_iUnion.mpr ⟨n + m, show T (n + m) x ∈ U from ha n m x ▸ hn⟩)
    obtain ⟨x, hx, hx'⟩ := hU
    have hx0 : T 0 x ∈ U := (hz x).symm ▸ hx'
    exact (hmin H sdiff_subset hx).2 (mem_iUnion.mpr ⟨0, hx0⟩)
  obtain ⟨K, hk⟩ := hd.isCompact.elim_finite_subcover V hv hc
  refine ⟨K, fun _ hx ↦ ?_⟩
  obtain ⟨k, h, h'⟩ := mem_iUnion₂.mp (hk hx)
  exact ⟨k, h, h'⟩

private theorem return_grid {T : M → X → X} (ha : ∀ m n x, T (m + n) x = T m (T n x))
    {D : Set X} (hd : D.Nonempty) (hi : ∀ m, MapsTo (T m) D D) {U : Set X}
    (hu : ∃ K : Finset M, ∀ x ∈ D, ∃ k ∈ K, T k x ∈ U)
    {A : Set ℕ} (hA : Large A) (n : ℕ) :
    ∃ x ∈ D ∩ U, ∃ b > n, ∀ i ∈ Icc 1 n, i * b ∈ A ∧
      T (i * b, 0) x ∈ U ∧ T (0, i * b) x ∈ U := by
  obtain ⟨x, hx⟩ := hd
  obtain ⟨K, hk⟩ := hu
  let S : Finset M := Finset.range (n + 1) ×ˢ Finset.range (n + 1)
  obtain ⟨L, hL⟩ := grid_bound S K
  obtain ⟨b, hb, hm⟩ := hA (max n (n * L))
  choose k hK hu using fun p : M ↦ hk _ (hi (b • p) hx)
  obtain ⟨a, ha0, haL, p, c, hc⟩ := hL fun m ↦ ⟨k m, hK m⟩
  let y := T c.val (T (b • p) x)
  have hs (s : M) (h : s ∈ S) : T (b • (a • s)) y ∈ U := by
    have he : k (a • s + p) = c.val := congrArg Subtype.val (hc s h)
    have ht := hu (a • s + p)
    rw [he, smul_add, ← ha] at ht
    dsimp only [y]
    rwa [← ha, ← ha, add_comm _ c.val, add_assoc]
  refine ⟨y, ⟨hi _ (hi _ hx), ?_⟩, a * b,
    lt_of_lt_of_le ((le_max_left _ _).trans_lt hb) (Nat.le_mul_of_pos_left _ ha0), ?_⟩
  · have he : k p = c.val := by
      have h := hc 0 (by simp [S])
      simpa using congrArg Subtype.val h
    dsimp only [y]
    rw [← he]
    exact hu p
  intro i hi
  refine ⟨?_, ?_, ?_⟩
  · rw [← Nat.mul_assoc]
    exact hm (i * a) ⟨Nat.mul_pos hi.1 ha0,
      (Nat.mul_le_mul hi.2 haL).trans (le_max_right _ _)⟩
  · simpa [Prod.smul_mk, smul_eq_mul, Nat.mul_comm, Nat.mul_assoc, Nat.mul_left_comm]
      using hs (i, 0) (by simp [S, hi.2])
  simpa [Prod.smul_mk, smul_eq_mul, Nat.mul_comm, Nat.mul_assoc, Nat.mul_left_comm]
    using hs (0, i) (by simp [S, hi.2])

private def Almost (A B : Set ℕ) : Prop := ∃ n : ℕ, ∀ i > n, i ∈ A → i ∈ B

private theorem Almost.trans {A B C : Set ℕ} (hab : Almost A B) (hbc : Almost B C) :
    Almost A C := by
  obtain ⟨m, hm⟩ := hab
  obtain ⟨n, hn⟩ := hbc
  exact ⟨max m n, fun i hi ha ↦ hn i (lt_of_le_of_lt (le_max_right _ _) hi)
    (hm i (lt_of_le_of_lt (le_max_left _ _) hi) ha)⟩

private theorem diagonal {P : ℕ → ℕ → Prop}
    (h : ∀ n : ℕ, ∃ b > n, ∀ i ∈ Icc 1 n, P n (i * b)) :
    ∃ B, Large B ∧ ∀ n, Almost B {t | ∃ m ≥ n, P m t} := by
  choose b hb hm using h
  let B := {t | ∃ m, P m t ∧ t ≤ m * b m}
  refine ⟨B, fun n ↦ ⟨b n, hb n, fun i hi ↦
    ⟨n, hm n i hi, Nat.mul_le_mul_right _ hi.2⟩⟩, fun n ↦ ?_⟩
  refine ⟨(Finset.range n).sup (fun m ↦ m * b m), fun t ht hB ↦ ?_⟩
  obtain ⟨m, hp, hu⟩ := hB
  refine ⟨m, le_of_not_gt (fun hmn ↦ ht.not_ge ?_), hp⟩
  exact hu.trans (Finset.le_sup (f := fun m ↦ m * b m) (Finset.mem_range.mpr hmn))

private theorem agree_open {f g : X → X} (hf : Continuous f) (hg : Continuous g) (j : ℕ) :
    IsOpen {x | f x j = g x j} := by
  have hv : Continuous (fun x ↦ (f x j, g x j)) :=
    ((continuous_apply j).comp hf).prodMk ((continuous_apply j).comp hg)
  exact (isOpen_discrete {p : Bool × Bool | p.1 = p.2}).preimage hv

private theorem refine_times (T : M → X → X) (ht : ∀ m, Continuous (T m))
    (hz : ∀ x, T 0 x = x) (ha : ∀ m n x, T (m + n) x = T m (T n x))
    {A : Set ℕ} (hA : Large A) :
    ∃ B, Large B ∧ Almost B A ∧ ∃ x, ∀ j : ℕ,
      Almost B {t | T (t, 0) x j = x j ∧ T (0, t) x j = x j} := by
  obtain ⟨D, hd, hn, hi, hu⟩ := minimal_system T ht hz ha
  have : CompactSpace D := isCompact_iff_compactSpace.mp hd.isCompact
  have : Nonempty D := hn.to_subtype
  let P (n t : ℕ) (x : X) := t ∈ A ∧
    ∀ j ∈ Finset.range n, T (t, 0) x j = x j ∧ T (0, t) x j = x j
  let R (n : ℕ) := {x : D | ∃ b > n, ∀ i ∈ Icc 1 n, P n (i * b) x}
  have ho (n : ℕ) : IsOpen (R n) := by
    apply IsOpen.preimage (continuous_subtypeVal (p := fun x ↦ x ∈ D))
      (t := {x : X | ∃ b > n, ∀ i ∈ Icc 1 n, P n (i * b) x})
    simp only [P, ofPred_exists, ofPred_and, ofPred_forall]
    exact isOpen_iUnion fun _ ↦ isOpen_const.inter
      ((finite_Icc 1 n).isOpen_biInter fun _ _ ↦ isOpen_const.inter
        (isOpen_biInter_finset fun j _ ↦ ((agree_open (ht _) continuous_id j).inter
          (agree_open (ht _) continuous_id j))))
  have hr (n : ℕ) : Dense (R n) := by
    apply dense_iff_inter_open.mpr
    intro U hU hne
    obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hU
    obtain ⟨x, hx⟩ := hne
    let V := W ∩ {y : X | ∀ j ∈ Finset.range n, y j = x.val j}
    have hv : IsOpen V := by
      refine hw.inter ?_
      simp only [ofPred_forall]
      exact isOpen_biInter_finset fun j _ ↦
        agree_open continuous_id (continuous_const (y := x.val)) j
    have hv' : (D ∩ V).Nonempty := ⟨x, x.property, hx, fun _ _ ↦ rfl⟩
    obtain ⟨y, ⟨hy, hy', hh⟩, b, hb, hm⟩ := return_grid ha hn hi (hu _ hv hv') hA n
    refine ⟨⟨y, hy⟩, hy', b, hb, fun i hi ↦ ?_⟩
    obtain ⟨ha, ⟨_, hf⟩, _, hg⟩ := hm i hi
    exact ⟨ha, fun j hj ↦ ⟨(hf j hj).trans (hh j hj).symm, (hg j hj).trans (hh j hj).symm⟩⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen_nat ho hr).nonempty
  obtain ⟨B, hb, hm⟩ := diagonal (P := fun n t ↦ P n t x) fun n ↦ mem_iInter.mp hx n
  refine ⟨B, hb, (hm 0).trans ⟨0, ?_⟩, x, fun j ↦ (hm (j + 1)).trans ⟨0, ?_⟩⟩
  · rintro t _ ⟨m, _, h, _⟩
    exact h
  rintro t _ ⟨m, hj, _, h⟩
  exact h j (Finset.mem_range.mpr hj)

private theorem large_univ : Large univ :=
  fun n ↦ ⟨n + 1, Nat.lt_succ_self _, fun _ _ ↦ mem_univ _⟩

private theorem lower_bound {W : Type} [LinearOrder W] [Countable W]
    (F : W → Set ℕ) (hl : ∀ i, Large (F i)) (hm : ∀ i j, i ≤ j → Almost (F j) (F i)) :
    ∃ B, Large B ∧ ∀ i, Almost B (F i) := by
  cases isEmpty_or_nonempty W with
  | inl h => exact ⟨univ, large_univ, fun i ↦ (h.false i).elim⟩
  | inr h =>
    obtain ⟨e, he⟩ := exists_surjective_nat W
    have hs (n : ℕ) : ∃ b > n, ∀ i ∈ Icc 1 n, ∀ j ≤ n, i * b ∈ F (e j) := by
      obtain ⟨w, hw⟩ := ((finite_Iic n).image e).bddAbove
      choose r hr using fun j : Iic n ↦ hm (e j.val) w (hw (mem_image_of_mem _ j.property))
      obtain ⟨k, hk⟩ := (finite_range r).bddAbove
      obtain ⟨b, hb, hx⟩ := hl w (max n k)
      refine ⟨b, (le_max_left _ _).trans_lt hb, fun i hi j hj ↦ ?_⟩
      apply hr ⟨j, hj⟩
      · exact ((hk (mem_range_self _)).trans (le_max_right n k)).trans_lt
          (hb.trans_le (Nat.le_mul_of_pos_left _ hi.1))
      exact hx i ⟨hi.1, hi.2.trans (le_max_left _ _)⟩
    obtain ⟨B, hb, hm⟩ := diagonal (P := fun n t ↦ ∀ j ≤ n, t ∈ F (e j)) hs
    refine ⟨B, hb, fun i ↦ ?_⟩
    obtain ⟨j, rfl⟩ := he i
    refine (hm j).trans ⟨0, ?_⟩
    rintro t _ ⟨k, hj, h⟩
    exact h j hj

private theorem chain {W : Type} [LinearOrder W] [WellFoundedLT W]
    (hc : ∀ i : W, Countable (Iio i)) {P : W → Set ℕ → Prop}
    (hp : ∀ i A, Large A → ∃ B, Large B ∧ Almost B A ∧ P i B) :
    ∃ F : W → Set ℕ, (∀ i, Large (F i)) ∧ (∀ i, P i (F i)) ∧
      ∀ i j, i ≤ j → Almost (F j) (F i) := by
  have H (i : W) (p : ∀ j : W, j < i → Set ℕ) :
      ∃ B, Large B ∧ P i B ∧
        ((∀ j (h : j < i), Large (p j h)) →
          (∀ j k (hj : j < i) (hk : k < i), j < k → Almost (p k hk) (p j hj)) →
          ∀ j (hj : j < i), Almost B (p j hj)) := by
    by_cases h : (∀ j (h : j < i), Large (p j h)) ∧
        (∀ j k (hj : j < i) (hk : k < i), j < k → Almost (p k hk) (p j hj))
    · have := hc i
      have hmono (j k : Iio i) (hjk : j ≤ k) :
          Almost (p k k.property) (p j j.property) := by
        rcases hjk.eq_or_lt with rfl | hlt
        · exact ⟨0, fun _ _ hx ↦ hx⟩
        exact h.2 _ _ _ _ hlt
      obtain ⟨A, ha, ht⟩ := lower_bound (fun j : Iio i ↦ p j j.property)
        (fun _ ↦ h.1 _ _) hmono
      obtain ⟨B, hb, hba, hpb⟩ := hp i A ha
      exact ⟨B, hb, hpb, fun _ _ j hj ↦ hba.trans (ht ⟨j, hj⟩)⟩
    obtain ⟨B, hb, _, hpb⟩ := hp i univ large_univ
    exact ⟨B, hb, hpb, fun hl hm ↦ (h ⟨hl, hm⟩).elim⟩
  choose u hu hv hw using H
  let F := wellFounded_lt.fix (C := fun _ : W ↦ Set ℕ) u
  have hf (i : W) : F i = u i (fun j _ ↦ F j) := WellFounded.fix_eq _ _ _
  have hl (i : W) : Large (F i) := (hf i).symm ▸ hu i _
  have hmono (i : W) : ∀ j < i, Almost (F i) (F j) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      rw [hf i]
      exact hw i (fun j _ ↦ F j) (fun j _ ↦ hl j) (fun j k _ hk ↦ ih k hk j)
  refine ⟨F, hl, fun i ↦ (hf i).symm ▸ hv i _, fun i j hij ↦ ?_⟩
  rcases hij.eq_or_lt with rfl | h
  · exact ⟨0, fun _ _ hx ↦ hx⟩
  exact hmono j i h

private theorem common_limit {W : Type} [LinearOrder W] [Nonempty W] {F : W → Set ℕ}
    (hl : ∀ i, Large (F i)) (hm : ∀ i j, i ≤ j → Almost (F j) (F i)) :
    ∃ p : BetaNatRemainder, ∀ i A, Almost (F i) A → A ∈ p.val := by
  let H (i : W) := (atTop : Filter ℕ) ⊓ principal (F i)
  have ha {i : W} {A : Set ℕ} (h : Almost (F i) A) : A ∈ H i := by
    obtain ⟨n, hn⟩ := h
    exact eventually_inf_principal.mpr ((eventually_gt_atTop n).mono hn)
  have hd : Directed (· ≥ ·) H := by
    intro i j
    exact ⟨max i j, le_inf inf_le_left (le_principal_iff.mpr (ha (hm _ _ (le_max_left _ _)))),
      le_inf inf_le_left (le_principal_iff.mpr (ha (hm _ _ (le_max_right _ _))))⟩
  have hn (i : W) : NeBot (H i) := by
    apply inf_principal_neBot_iff.mpr
    intro A hA
    obtain ⟨n, hn⟩ := mem_atTop_sets.mp hA
    obtain ⟨b, hb, hh⟩ := hl i (n + 1)
    exact ⟨b, hn b (by omega), by simpa using hh 1 ⟨le_rfl, Nat.succ_pos _⟩⟩
  obtain ⟨p, hp⟩ := exists_ultrafilter_iff.mpr (iInf_neBot_of_directed hd hn)
  have hf : SetTheory.IsFreeUltrafilter p := by
    rw [SetTheory.IsFreeUltrafilter, Nat.cofinite_eq_atTop]
    exact (hp.trans (iInf_le H (Classical.arbitrary W))).trans inf_le_left
  exact ⟨⟨p, hf⟩, fun i _ h ↦ (hp.trans (iInf_le H i)) (ha h)⟩

private abbrev Pair := C(X, X) × C(X, X)

private def Returns (p : Pair) (B : Set ℕ) : Prop :=
  Function.Commute (p.1 : X → X) (p.2 : X → X) → ∃ x, ∀ j : ℕ,
    Almost B {t | (p.1 : X → X)^[t] x j = x j ∧ (p.2 : X → X)^[t] x j = x j}

private theorem improve (p : Pair) (A : Set ℕ) (hA : Large A) :
    ∃ B, Large B ∧ Almost B A ∧ Returns p B := by
  by_cases h : Function.Commute (p.1 : X → X) (p.2 : X → X)
  · let T (m : M) (x : X) := (p.1 : X → X)^[m.1] ((p.2 : X → X)^[m.2] x)
    have ht (m : M) : Continuous (T m) :=
      (p.1.continuous.iterate m.1).comp (p.2.continuous.iterate m.2)
    have ha (m n : M) (x : X) : T (m + n) x = T m (T n x) := by
      simp only [T, Prod.fst_add, Prod.snd_add, iterate_add_apply]
      rw [(h.iterate_iterate n.1 m.2) _]
    obtain ⟨B, hb, hba, hx⟩ := refine_times T ht (fun _ ↦ rfl) ha hA
    exact ⟨B, hb, hba, fun _ ↦ hx⟩
  exact ⟨A, hA, ⟨0, fun _ _ h ↦ h⟩, fun h' ↦ (h h').elim⟩

private theorem pair_bound : #Pair ≤ 𝔠 := by
  have hh : #(ℕ → X) = 𝔠 := by
    simp only [X, mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0, continuum_power_aleph0]
  have he : Injective (fun f : C(X, X) ↦ f ∘ denseSeq X) := by
    intro f g h
    exact DFunLike.coe_injective ((denseRange_denseSeq X).equalizer f.continuous g.continuous h)
  have hc := (mk_le_of_injective he).trans hh.le
  rw [Pair, mk_prod, lift_id]
  exact Cardinal.mul_le_of_le aleph0_le_continuum hc hc

/-- The positive consistency direction of TBE-OP-1302. -/
public theorem of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BetaNatAndUltrafilters.CommonUltrafilterRecurrenceCommutingCantorMaps := by
  let W := (ℵ₁ : Cardinal.{0}).ord.ToType
  have hw : #W = ℵ₁ := mk_ord_toType _
  have hc (i : W) : Countable (Iio i) := by
    rw [← mk_le_aleph0_iff, ← lt_aleph_one_iff]
    exact (mk_Iio_lt i (by rw [hw]; exact (Ordinal.type_toType _).symm)).trans_eq hw
  obtain ⟨e⟩ := pair_bound.trans (hch.trans hw.symm).le
  have : Nonempty Pair := ⟨ContinuousMap.id X, ContinuousMap.id X⟩
  have : Nonempty W := Nonempty.map e inferInstance
  obtain ⟨F, hl, hp, hm⟩ := chain hc (P := fun i ↦ Returns (invFun e i))
    (fun _ ↦ improve _)
  obtain ⟨p, hp'⟩ := common_limit hl hm
  refine ⟨p, fun f g hf hg h ↦ ?_⟩
  let q : Pair := (⟨f, hf⟩, ⟨g, hg⟩)
  have hq := hp (e q)
  rw [leftInverse_invFun e.injective q] at hq
  obtain ⟨x, hx⟩ := hq h
  refine ⟨x, tendsto_pi_nhds.mpr fun j ↦ tendsto_nhds_of_eventually_eq ?_,
    tendsto_pi_nhds.mpr fun j ↦ tendsto_nhds_of_eventually_eq ?_⟩
  · exact mem_of_superset (hp' _ _ (hx j)) (fun _ ht ↦ ht.1)
  exact mem_of_superset (hp' _ _ (hx j)) (fun _ ht ↦ ht.2)

end TopologyByExample.OpenProblems.Resolved.CommonRecurrence
