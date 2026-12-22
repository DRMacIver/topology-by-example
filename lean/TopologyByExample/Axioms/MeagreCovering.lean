/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
import Mathlib.Combinatorics.Hall.Basic

/-!
# Bartoszyński's characterization of the covering number of the meagre ideal

A family of functions from ℕ to ℕ of size at most κ always admits a function agreeing
somewhere with each of them exactly when κ is below the covering number. We prove the
hard direction by passing first to partial functions on infinite domains, then to
dense families on countable posets.

The argument follows D. H. Fremlin, *Measure Theory* 5, §522S(b).

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Function Order Topology

namespace TopologyByExample.CardinalCharacteristics

/-- For every family of at most κ functions, one function agrees with each of them
on at least one input. -/
@[expose] def HasCommonMatch (κ : Cardinal.{0}) : Prop :=
  ∀ (I : Type), #I ≤ κ → ∀ f : I → ℕ → ℕ, ∃ g : ℕ → ℕ, ∀ i, ∃ n, g n = f i n

namespace HasCommonMatch

variable {κ : Cardinal.{0}} {I : Type}

/-- Countable alphabets, with a possibly different alphabet in each column. -/
private theorem rows (h : HasCommonMatch κ) [Nonempty I] (hi : #I ≤ κ)
    {A : ℕ → Type} [∀ n, Countable (A n)] (f : I → ∀ n, A n) :
    ∃ a : ℕ → I, ∀ i, ∃ n, f (a n) n = f i n := by
  classical
  choose c hc using fun n ↦ exists_injective_nat (A n)
  let code (n : ℕ) (i : I) := c n (f i n)
  obtain ⟨g, hg⟩ := h I hi fun i n ↦ code n i
  refine ⟨fun n ↦ invFun (code n) (g n), fun i ↦ ?_⟩
  obtain ⟨n, hn⟩ := hg i
  exact ⟨n, hc n ((invFun_eq ⟨i, hn.symm⟩).trans hn)⟩

/-- From a list of sets with at least n + 1 choices at step n we can select
pairwise distinct representatives. -/
private theorem representatives (s : ℕ → Finset ℕ) (hs : ∀ n, (s n).card = n + 1) :
    ∃ e : ℕ → ℕ, Injective e ∧ ∀ n, e n ∈ s n := by
  apply (Finset.all_card_le_biUnion_card_iff_exists_injective s).mp
  intro t
  rcases t.eq_empty_or_nonempty with ht | ht
  · simp [ht]
  let n := t.max' ht
  have ht' : t ⊆ Finset.range (n + 1) :=
    fun _ hm ↦ Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_max' _ _ hm))
  have hs' : s n ⊆ t.biUnion s :=
    fun _ hm ↦ Finset.mem_biUnion.mpr ⟨n, Finset.max'_mem _ ht, hm⟩
  exact (Finset.card_le_card ht').trans (by
    rw [Finset.card_range, ← hs]
    exact Finset.card_le_card hs')

/-- The matching point can be required to be in any specified infinite domain, which
may depend on the row. -/
theorem partial_rows (h : HasCommonMatch κ) [Nonempty I] (hi : #I ≤ κ)
    {A : ℕ → Type} [∀ n, Countable (A n)] (f : I → ∀ n, A n)
    {D : I → Set ℕ} (hd : ∀ i, (D i).Infinite) :
    ∃ a : ℕ → I, ∀ i, ∃ n ∈ D i, f (a n) n = f i n := by
  classical
  choose t ht hc using fun i n ↦ (hd i).exists_subset_card_eq (n + 1)
  let graph (i : I) (n : ℕ) : Finset (Σ k, A k) := (t i n).image fun k ↦ ⟨k, f i k⟩
  obtain ⟨a, ha⟩ := h.rows hi (A := fun _ ↦ Finset (Σ k, A k)) graph
  obtain ⟨e, he, he'⟩ := representatives (fun n ↦ t (a n) n) fun n ↦ hc (a n) n
  refine ⟨fun k ↦ a (invFun e k), fun i ↦ ?_⟩
  obtain ⟨n, hn⟩ := ha i
  have hm : (⟨e n, f (a n) (e n)⟩ : Σ k, A k) ∈ graph i n := by
    rw [← hn]
    exact Finset.mem_image_of_mem _ (he' n)
  obtain ⟨k, hk, hk'⟩ := Finset.mem_image.mp hm
  obtain rfl : k = e n := congrArg Sigma.fst hk'
  refine ⟨e n, ht i n hk, ?_⟩
  simpa only [leftInverse_invFun he n] using (eq_of_heq (Sigma.mk.inj hk').2).symm

/-- A common sequence of cut points admits infinitely many sufficiently long blocks
for each prescribed monotone growth function. -/
private theorem cut_points (h : HasCommonMatch κ) (hk : ℵ₀ ≤ κ) [Nonempty I]
    (hi : #I ≤ κ) (v : I → ℕ → ℕ) (hv : ∀ i, Monotone (v i)) :
    ∃ g : ℕ → ℕ, 0 < g 0 ∧ StrictMono g ∧
      ∀ i, {n | v i (g n) ≤ g (n + 1)}.Infinite := by
  have hprod : #(I × ℕ) ≤ κ := by
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact (mul_le_mul' hi le_rfl).trans_eq (mul_eq_left hk hk aleph0_ne_zero)
  let F (p : I × ℕ) (n : ℕ) := (v p.1)^[n] n
  obtain ⟨a, ha⟩ := h.partial_rows hprod (A := fun _ ↦ ℕ) F
    (D := fun p ↦ Ici p.2) fun p ↦ Ici_infinite p.2
  let b (n) := F (a n) n
  let g (n : ℕ) := n + 1 + (Finset.range (n + 1)).sup b
  have hg : StrictMono g := fun m n hmn ↦
    Nat.add_lt_add_of_lt_of_le (Nat.succ_lt_succ hmn)
      (Finset.sup_mono (Finset.range_mono (Nat.succ_le_succ hmn.le)))
  have hb (n : ℕ) : b n < g n :=
    (Finset.le_sup (f := b) (Finset.mem_range.mpr (Nat.lt_succ_self n))).trans_lt
      (Nat.lt_add_of_pos_left (Nat.succ_pos _))
  refine ⟨g, Nat.zero_lt_of_lt (hb _), hg, fun i hfin ↦ ?_⟩
  obtain ⟨N, hN⟩ := hfin.bddAbove
  obtain ⟨k, hk', he⟩ := ha (i, g (N + 1))
  change g (N + 1) ≤ k at hk'
  have hle (j : ℕ) : g (N + 1 + j) ≤ (v i)^[j] k := by
    induction j with
    | zero => exact hk'
    | succ j ih =>
      rw [iterate_succ_apply']
      refine le_trans (le_of_not_gt fun hgt ↦ ?_) (hv i ih)
      exact (Nat.not_succ_le_self N) ((Nat.le_add_right (N + 1) j).trans (hN hgt.le))
  exact (hb k).not_ge ((hg.monotone (Nat.le_add_left _ _)).trans ((hle k).trans_eq he.symm))

/-- Matching gives a filter meeting each of the prescribed dense sets of a countable poset.
The construction only needs cofinality of each set. -/
theorem generic_filter (h : HasCommonMatch κ) (hk : ℵ₀ ≤ κ) (P : Type)
    [Preorder P] [Nonempty P] [Countable P] (D : Set (Set P))
    (hd : ∀ d ∈ D, IsCofinal d) (hc : #D ≤ κ) :
    ∃ G : Set P, SetTheory.IsGenericFilter D G := by
  classical
  obtain ⟨p, hp⟩ := exists_surjective_nat P
  rcases D.eq_empty_or_nonempty with rfl | hD
  · refine ⟨Iic (p 0), ⟨⟨_, le_rfl⟩, fun _ hx _ hy ↦ ⟨_, le_rfl, hx, hy⟩, IsLowerSet.Iic _⟩, ?_⟩
    simp
  have : Nonempty D := hD.to_subtype
  have hstep (d : D) (j : ℕ) : ∃ k, p j ≤ p k ∧ p k ∈ d.val := by
    obtain ⟨q, hq, he⟩ := hd _ d.property (p j)
    obtain ⟨k, rfl⟩ := hp q
    exact ⟨k, he, hq⟩
  choose u hu hd' using hstep
  let v (d : D) (m : ℕ) := (Finset.range m).sup (u d) + 1
  have hv (d) : Monotone (v d) := fun _ _ hm ↦ Nat.succ_le_succ
    (Finset.sup_mono (Finset.range_mono hm))
  obtain ⟨g, hzero, hg, hgood⟩ := h.cut_points hk hc v hv
  let row (d : D) (n : ℕ) (j : Fin (g n)) := u d j.val
  obtain ⟨a, ha⟩ := h.partial_rows hc (A := fun n ↦ Fin (g n) → ℕ) row hgood
  let step (n j : ℕ) := if u (a n) j < g (n + 1) then u (a n) j else j
  let x : ℕ → ℕ := Nat.rec 0 step
  have xn (n : ℕ) : x (n + 1) = step n (x n) := rfl
  have hx (n : ℕ) : x n < g n := by
    induction n with
    | zero => exact hzero
    | succ n ih =>
      rw [xn]
      unfold step
      split
      · assumption
      · exact ih.trans (hg (Nat.lt_succ_self n))
  have hchain : Monotone (fun n ↦ p (x n)) := by
    apply monotone_nat_of_le_succ
    intro n
    rw [xn]
    unfold step
    split
    · exact hu _ _
    · exact le_rfl
  let G := {q | ∃ n, q ≤ p (x n)}
  have hG : SetTheory.IsPosetFilter G := by
    refine ⟨⟨_, 0, le_rfl⟩, ?_, ?_⟩
    · rintro _ ⟨m, hm⟩ _ ⟨n, hn⟩
      exact ⟨p (x (max m n)), ⟨_, le_rfl⟩, hm.trans (hchain (le_max_left _ _)),
        hn.trans (hchain (le_max_right _ _))⟩
    · rintro _ _ hq ⟨n, hn⟩
      exact ⟨n, hq.trans hn⟩
  refine ⟨G, hG, fun d hmem ↦ ?_⟩
  let i : D := ⟨d, hmem⟩
  obtain ⟨n, hn, he⟩ := ha i
  have heq : u (a n) (x n) = u i (x n) := congrFun he ⟨x n, hx n⟩
  have hlt : u i (x n) < g (n + 1) :=
    (Nat.lt_succ_of_le (Finset.le_sup (f := u i) (Finset.mem_range.mpr (hx n)))).trans_le hn
  refine ⟨_, ⟨n + 1, le_rfl⟩, ?_⟩
  rw [xn]
  unfold step
  rw [heq, ite_eq_left hlt]
  exact hd' i _

/-- The hard direction of Bartoszyński's characterization. -/
theorem lt_meagreCoveringNumber (h : HasCommonMatch κ) : κ < meagreCoveringNumber := by
  rcases lt_or_ge κ ℵ₀ with hlt | hk
  · exact hlt.trans_le (aleph0_lt_aleph_one.le.trans aleph_one_le_meagreCoveringNumber)
  exact lt_meagreCoveringNumber_of_countable_forcing fun P _ _ _ D hd ↦
    h.generic_filter hk P D fun d hm ↦ (hd d hm).2

end HasCommonMatch

/-- Functions that omit prescribed values on an infinite set past a given threshold form
a nowhere dense subset of Baire space. -/
theorem isNowhereDense_omit_on_infinite {A : Set ℕ} (ha : A.Infinite) (b : ℕ → ℕ) (k : ℕ) :
    IsNowhereDense {f : ℕ → ℕ | ∀ n ∈ A, k ≤ n → f n ≠ b n} := by
  let S := {f : ℕ → ℕ | ∀ n ∈ A, k ≤ n → f n ≠ b n}
  have hc : IsClosed S := by
    have he : S = ⋂ n ∈ A, ⋂ (_ : k ≤ n), (fun f : ℕ → ℕ ↦ f n) ⁻¹' ({b n}ᶜ : Set ℕ) := by
      ext f
      simp [S]
    rw [he]
    exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
      (isClosed_discrete _).preimage (continuous_apply n)
  change interior (closure S) = ∅
  rw [hc.closure_eq]
  apply eq_empty_of_forall_notMem
  intro f hf
  have h : S ∈ 𝓝 f := mem_interior_iff_mem_nhds.mp hf
  rw [nhds_pi, Filter.mem_pi'] at h
  obtain ⟨I, t, ht, hs⟩ := h
  obtain ⟨n, hn, hn'⟩ := ha.exists_gt (max k (I.sup id))
  have hm : Function.update f n (b n) ∈ S := hs fun i hi ↦ by
    have hne : i ≠ n := ne_of_lt ((Finset.le_sup (f := id) hi).trans_lt
      ((le_max_right _ _).trans_lt hn'))
    rw [Function.update_of_ne hne]
    exact mem_of_mem_nhds (ht i)
  exact hm n hn ((le_max_left _ _).trans hn'.le) (Function.update_self _ _ _)

/-- Bartoszyński's characterization by functions agreeing somewhere. -/
theorem hasCommonMatch_iff {κ : Cardinal.{0}} :
    HasCommonMatch κ ↔ κ < meagreCoveringNumber := by
  refine ⟨HasCommonMatch.lt_meagreCoveringNumber, fun hk I hi f ↦ ?_⟩
  let avoid (i : I) := {g : ℕ → ℕ | ∀ n, g n ≠ f i n}
  have hm : ∀ U ∈ range avoid, IsMeagre U := by
    rintro _ ⟨i, rfl⟩
    simpa [avoid] using (isNowhereDense_omit_on_infinite infinite_univ (f i) 0).isMeagre
  have hn := sUnion_ne_univ_of_mk_lt_meagreCoveringNumber hm
    (mk_range_le.trans_lt (hi.trans_lt hk))
  by_contra! h
  exact hn (eq_univ_of_forall fun g ↦ by
    obtain ⟨i, hne⟩ := h g
    exact mem_sUnion.mpr ⟨_, mem_range_self (f := avoid) i, hne⟩)

end TopologyByExample.CardinalCharacteristics
