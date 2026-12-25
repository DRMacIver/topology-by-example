/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.CoarseBaire
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# A finer metrizable topology whose open sets are `F_σ`, over a space that is not a `σ`-space

There is a set with a regular `T₁` topology `t₀` and a finer metrizable topology `t₁` such that all
`t₁`-open sets are `F_σ`-sets for `t₀`, and `t₀` has no `σ`-locally finite network. The set and the
topologies are those of `CoarseBaire`. If there is a `σ`-locally finite network, then a
countable set of indices is closed under the choices it determines. The code of some `α` describes
this set, and the Baire category theorem gives a sequence `p` such that the point `(α, p)` is in a
neighbourhood of a point `(γ, q)` with `γ < α`, which the network excludes.

This answers a question of H. Junnila (Contributed Problem B16 in *Problems from Topology
Proceedings*).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CoarseBaire

/-! ### Countable closure -/

/-- A countable set of indices that is closed under countably many choices. -/
private theorem exists_closure {I : Type} {C₀ : Set I} (hC₀ : C₀.Countable)
    (op : Finset (I × ℕ) → ℕ → Set I) (hop : ∀ L m, (op L m).Countable) :
    ∃ C ⊇ C₀, C.Countable ∧ ∀ L : Finset (I × ℕ), (∀ z ∈ L, z.1 ∈ C) → ∀ m, op L m ⊆ C := by
  let nxt (C : Set I) : Set I := C ∪ ⋃ L ∈ {L : Finset (I × ℕ) | ∀ z ∈ L, z.1 ∈ C}, ⋃ m, op L m
  have hnxt {C : Set I} (hC : C.Countable) : (nxt C).Countable := by
    refine hC.union (Set.Countable.biUnion ?_ fun L _ ↦ countable_iUnion fun m ↦ hop L m)
    have h1 : {t : Set (I × ℕ) | t.Finite ∧ t ⊆ C ×ˢ Set.univ}.Countable :=
      countable_ofPred_finite_subset (hC.prod countable_univ)
    refine (h1.preimage (f := fun L : Finset (I × ℕ) ↦ (L : Set (I × ℕ)))
      Finset.coe_injective).mono fun L hL ↦ ?_
    have hL : ∀ z ∈ L, z.1 ∈ C := hL
    exact And.intro L.finite_toSet fun z hz ↦ ⟨hL z hz, mem_univ _⟩
  obtain ⟨C, hC0, hC⟩ : ∃ C : ℕ → Set I, C 0 = C₀ ∧ ∀ n, C (n + 1) = nxt (C n) :=
    ⟨fun n ↦ Nat.rec C₀ (fun _ D ↦ nxt D) n, rfl, fun _ ↦ rfl⟩
  have hcount (n : ℕ) : (C n).Countable := by
    induction n with
    | zero => rwa [hC0]
    | succ n ih =>
      rw [hC]
      exact hnxt ih
  have hmono : Monotone C := monotone_nat_of_le_succ fun n ↦ by
    rw [hC]
    exact subset_union_left
  refine ⟨⋃ n, C n, hC0 ▸ subset_iUnion C 0, countable_iUnion hcount, fun L hL m ↦ ?_⟩
  have h1 : ∃ n, ∀ z ∈ L, z.1 ∈ C n := by
    choose! f hf using fun z (hz : z ∈ L) ↦ mem_iUnion.mp (hL z hz)
    exact ⟨L.sup f, fun z hz ↦ hmono (Finset.le_sup hz) (hf z hz)⟩
  obtain ⟨n, hn⟩ := h1
  refine Subset.trans ?_ (subset_iUnion C (n + 1))
  rw [hC]
  refine Subset.trans ?_ subset_union_right
  exact Subset.trans (subset_iUnion (fun m ↦ op L m) m)
    (subset_biUnion_of_mem (u := fun L ↦ ⋃ m, op L m) (show L ∈ {L | ∀ z ∈ L, z.1 ∈ C n} from hn))

/-! ### Codes -/

/-- Every sequence of ordinals below the continuum is bounded. -/
private theorem exists_bound (β : ℕ → K) : ∃ b, ∀ i, β i < b := by
  by_contra! hcon
  have h1 : (⋃ i, Iic (β i)) = Set.univ := eq_univ_of_forall fun b ↦ by
    obtain ⟨i, hi⟩ := hcon b
    exact mem_iUnion.mpr ⟨i, hi⟩
  have h2 (i : ℕ) : #(Iic (β i)) < 𝔠 := by
    rw [← insert_Iio]
    refine mk_insert_le.trans_lt (add_lt_of_lt aleph0_le_continuum ?_ ?_)
    · exact (mk_Iio_lt (β i) (by simp)).trans_eq (mk_ord_toType 𝔠)
    · exact one_lt_aleph0.trans aleph0_lt_continuum
  have h3 : 𝔠 ≤ sum fun i ↦ #(Iic (β i)) := by
    refine le_trans ?_ (mk_iUnion_le_sum_mk (f := fun i ↦ Iic (β i)))
    rw [h1, mk_univ, mk_ord_toType]
  have h4 := sum_lt_prod (fun i ↦ #(Iic (β i))) (fun _ ↦ 𝔠) h2
  rw [prod_const, lift_id, lift_id, mk_nat, continuum_power_aleph0] at h4
  exact absurd h3 (not_le.mpr h4)

/-- Codes can be assigned so that each code occurs above each ordinal. -/
private theorem exists_code : ∃ cd : K → Code, ∀ (c : Code) (b : K), ∃ α > b, cd α = c := by
  have h1 : #Code = 𝔠 := by simp [Code]
  have h2 : #K = #(K × Code) := by
    rw [mk_prod, lift_id, lift_id, h1, mk_ord_toType, continuum_mul_self]
  obtain ⟨f⟩ := Cardinal.eq.mp h2
  refine ⟨fun α ↦ (f α).2, fun c b ↦ ?_⟩
  by_contra! hcon
  have h3 : #(Iic b) < 𝔠 := by
    rw [← insert_Iio]
    refine mk_insert_le.trans_lt (add_lt_of_lt aleph0_le_continuum ?_ ?_)
    · exact (mk_Iio_lt b (by simp)).trans_eq (mk_ord_toType 𝔠)
    · exact one_lt_aleph0.trans aleph0_lt_continuum
  have h4 : Function.Injective fun a : K ↦ (⟨f.symm (a, c), by
      by_contra h
      exact hcon _ (not_le.mp h) (by simp)⟩ : Iic b) := fun a a' h ↦ by
    have := f.symm.injective (congrArg Subtype.val h)
    exact (Prod.mk.inj this).1
  exact absurd ((mk_ord_toType 𝔠).symm.trans_le (mk_le_of_injective h4)) (not_le.mpr h3)

/-! ### Networks -/

/-- The neighbourhoods given by a `σ`-locally finite network. -/
private theorem exists_nhds {Y : Type} [TopologicalSpace Y] (hY : IsSigmaSpace Y) (O : Y → Set Y)
    (hO : ∀ y, IsClopen (O y)) (hyO : ∀ y, y ∈ O y) : ∃ (n : Y → ℕ) (V : Y → Set Y),
      (∀ x, V x ∈ 𝓝 x) ∧ ∀ x y, y ∈ V x → n y = n x → x ∈ O y := by
  obtain ⟨-, -, N, hN, hnet⟩ := hY
  choose n A hA hyA hAO using fun y ↦ hnet (O y) (hO y).isOpen y (hyO y)
  let W (x : Y) : Set Y := ⋃ B : {B : N (n x) | x ∉ closure B.val}, closure B.val.val
  have hW (x) : IsClosed (W x) :=
    ((hN (n x)).closure.comp_injective Subtype.val_injective).isClosed_iUnion
      fun B ↦ isClosed_closure
  refine ⟨n, fun x ↦ (W x)ᶜ, fun x ↦ (hW x).isOpen_compl.mem_nhds fun hx ↦ ?_, fun x y hy hn ↦ ?_⟩
  · obtain ⟨B, hB⟩ := mem_iUnion.mp hx
    exact B.property hB
  · by_contra hx
    have hAn : A y ∈ N (n x) := hn ▸ hA y
    refine hy (mem_iUnion.mpr ⟨⟨⟨A y, hAn⟩, fun h ↦ hx ?_⟩, subset_closure (hyA y)⟩)
    exact (hO y).isClosed.closure_subset_iff.mpr (hAO y) h

/-! ### Sequences with prescribed conditions -/

/-- A sequence can be defined by recursion over its initial segments. -/
private theorem exists_rec (F : ℕ → (ℕ → ℕ) → ℕ)
    (hF : ∀ n p p', (∀ m < n, p m = p' m) → F n p = F n p') : ∃ p : ℕ → ℕ, ∀ n, p n = F n p := by
  let step (n : ℕ) (prev : ∀ m, m < n → ℕ) : ℕ := F n fun m ↦ if h : m < n then prev m h else 0
  refine ⟨WellFoundedLT.fix step, fun n ↦ ?_⟩
  rw [WellFoundedLT.fix_eq]
  exact hF _ _ _ fun m hm ↦ dite_eq_left hm

/-- A sequence can be changed from some place on so that conditions which depend on the previous
terms remain satisfied and the new terms are close to given numbers. -/
private theorem exists_change (al : ℕ → (ℕ → ℕ) → Set ℝ)
    (hal : ∀ n p p', (∀ m < n, p m = p' m) → al n p = al n p') (t : ℕ → ℝ) {ε : ℝ}
    (ht : ∀ n p, ∃ m, en m ∈ al n p ∧ |en m - t n| < ε) (p₀ : ℕ → ℕ)
    (l : ℕ)
    (hp₀ : ∀ n < l, en (p₀ n) ∈ al n p₀) : ∃ p : ℕ → ℕ, (∀ n, en (p n) ∈ al n p) ∧
      (∀ n < l, p n = p₀ n) ∧ ∀ n ≥ l, |en (p n) - t n| < ε := by
  classical
  let ch (S : Set ℕ) : ℕ := if h : S.Nonempty then h.some else 0
  have hch {S : Set ℕ} (hS : S.Nonempty) : ch S ∈ S := by
    simp only [ch, hS, dite_true]
    exact hS.some_mem
  obtain ⟨p, hp⟩ := exists_rec
    (fun n p ↦ if n < l then p₀ n else ch {m | en m ∈ al n p ∧ |en m - t n| < ε})
    fun n p p' h ↦ by rw [hal n p p' h]
  have h1 (n) (hn : n < l) : p n = p₀ n := (hp n).trans (ite_eq_left hn)
  have h2 (n) (hn : l ≤ n) : en (p n) ∈ al n p ∧ |en (p n) - t n| < ε := by
    have h3 : p n = _ := (hp n).trans (ite_eq_right (not_lt.mpr hn))
    have h4 := hch (S := {m | en m ∈ al n p ∧ |en m - t n| < ε}) (ht n p)
    rw [← h3] at h4
    exact h4
  refine ⟨p, fun n ↦ ?_, h1, fun n hn ↦ (h2 n hn).2⟩
  by_cases hn : n < l
  · rw [h1 n hn, hal n p p₀ fun m hm ↦ h1 m (hm.trans hn)]
    exact hp₀ n hn
  · exact (h2 n (not_lt.mp hn)).1

/-! ### The coarse topology has no `σ`-locally finite network -/

/-- The index whose function takes its value at a given place. -/
private def idx (A : ℕ → Set K) (β : ℕ → K) (n : ℕ) : J :=
  if n % 3 = 0 then Sum.inl (A (n / 3)) else
    if n % 3 = 1 then Sum.inr (Sum.inl (β (n / 3))) else Sum.inr (Sum.inr (n / 3))

private theorem idx_set (A : ℕ → Set K) (β : ℕ → K) (i : ℕ) : idx A β (3 * i) = Sum.inl (A i) := by
  have h1 : 3 * i % 3 = 0 := by omega
  have h2 : 3 * i / 3 = i := by omega
  simp only [idx, h1, h2, ite_true]

private theorem idx_elem (A : ℕ → Set K) (β : ℕ → K) (i : ℕ) :
    idx A β (3 * i + 1) = Sum.inr (Sum.inl (β i)) := by
  have h1 : (3 * i + 1) % 3 = 1 := by omega
  have h2 : (3 * i + 1) / 3 = i := by omega
  simp only [idx, h1, h2, ite_true, one_ne_zero, ite_false]

private theorem idx_nat (A : ℕ → Set K) (β : ℕ → K) (i : ℕ) :
    idx A β (3 * i + 2) = Sum.inr (Sum.inr i) := by
  have h1 : (3 * i + 2) % 3 = 2 := by omega
  have h2 : (3 * i + 2) / 3 = i := by omega
  simp [idx, h1, h2]

private theorem idx_cases (n : ℕ) : ∃ i, n = 3 * i ∨ n = 3 * i + 1 ∨ n = 3 * i + 2 :=
  ⟨n / 3, by omega⟩

/-- The conditions on a term depend only on the previous terms. -/
private theorem allowed_congr (A : ℕ → Set K) (β : ℕ → K) (α : K) (n : ℕ) (p p' : ℕ → ℕ)
    (h : ∀ m < n, p m = p' m) : allowed α p (idx A β n) = allowed α p' (idx A β n) := by
  obtain ⟨i, rfl | rfl | rfl⟩ := idx_cases n
  · rw [idx_set]
    rfl
  · rw [idx_elem]
    rfl
  · rw [idx_nat]
    have : p i.unpair.1 = p' i.unpair.1 := h _ (by
      have := Nat.unpair_left_le i
      omega)
    simp only [allowed, this]

/-- For every point there are allowed values close to the values of the functions at the point. -/
private theorem exists_close {cd : K → Code} (A : ℕ → Set K) (β : ℕ → K) (α : K) (x : X) {ε : ℝ}
    (hε : 0 < ε) (n : ℕ) (p : ℕ → ℕ) :
    ∃ m, en m ∈ allowed α p (idx A β n) ∧ |en m - φ cd (idx A β n) x| < ε := by
  obtain ⟨i, rfl | rfl | rfl⟩ := idx_cases n
  · rw [idx_set]
    exact exists_en _ _ hε
  · rw [idx_elem]
    have h1 : φ cd (Sum.inr (Sum.inl (β i))) x ∈ ({0, 1} : Set ℝ) :=
      φ_mem (cd := cd) (Sum.inr (Sum.inl (β i))) x
    obtain ⟨m, hm⟩ : ∃ m, en m = φ cd (Sum.inr (Sum.inl (β i))) x := by
      rcases h1 with h | h
      · rw [h]
        simpa using exists_en_rat 0
      · rw [mem_singleton_iff.mp h]
        simpa using exists_en_rat 1
    refine ⟨m, ?_, by simpa [hm] using hε⟩
    rw [hm]
    exact h1
  · rw [idx_nat]
    exact exists_en _ _ hε

/-- If the code of `α` describes sequences of sets and of elements, then the values of the functions
for these sets and elements are found at places of the sequence. -/
private theorem exists_place {cd : K → Code} {A : ℕ → Set K} {β : ℕ → K} {α : K}
    (hcd : cd α = (β, fun i ↦ {j | β j ∈ A i})) (hβ : ∀ i, β i < α)
    (hA : ∀ i i', {j | β j ∈ A i} = {j | β j ∈ A i'} → A i = A i') (n : ℕ) :
    ∃ n', idx A β n' = idx A β n ∧ n' ≤ n ∧ ∀ p : ℕ → ℕ,
      en (p n') ∈ allowed α p (idx A β n') → φ cd (idx A β n) (α, p) = en (p n') := by
  classical
  obtain ⟨i, rfl | rfl | rfl⟩ := idx_cases n
  · have h : ∃ i', {j | (cd α).1 j ∈ A i} = (cd α).2 i' := ⟨i, by rw [hcd]⟩
    have hs (i') (h' : {j | (cd α).1 j ∈ A i} = (cd α).2 i') : A i = A i' :=
      hA _ _ (by rwa [hcd] at h')
    have h1 : A i = A (Nat.find h) := hs _ (Nat.find_spec h)
    have h2 : Nat.find h ≤ i := Nat.find_min' h (by rw [hcd])
    refine ⟨3 * Nat.find h, ?_, by omega, fun p hp ↦ ?_⟩
    · rw [idx_set, idx_set, ← h1]
    · rw [idx_set] at hp ⊢
      rw [← h1] at hp
      exact φ_of_place (dite_eq_left h) hp
  · have h : β i < α ∧ ∃ i', (cd α).1 i' = β i := ⟨hβ i, i, by rw [hcd]⟩
    have hs (i') (h' : (cd α).1 i' = β i) : β i' = β i := by rwa [hcd] at h'
    have h1 : β (Nat.find h.2) = β i := hs _ (Nat.find_spec h.2)
    have h2 : Nat.find h.2 ≤ i := Nat.find_min' h.2 (by rw [hcd])
    refine ⟨3 * Nat.find h.2 + 1, ?_, by omega, fun p hp ↦ ?_⟩
    · rw [idx_elem, idx_elem, h1]
    · rw [idx_elem] at hp ⊢
      rw [h1] at hp
      exact φ_of_place (dite_eq_left h) hp
  · refine ⟨3 * i + 2, rfl, le_rfl, fun p hp ↦ ?_⟩
    rw [idx_nat] at hp ⊢
    exact φ_of_place rfl hp

/-- For the points of the coarse topology a neighbourhood is given by finitely many functions. -/
private theorem exists_basic {cd : K → Code} {x : X} {V : Set X} (hV : V ∈ @nhds X (coarse cd) x) :
    ∃ (s : Finset J) (ε : ℝ), 0 < ε ∧ ∀ w, (∀ j ∈ s, |φ cd j w - φ cd j x| < ε) → w ∈ V := by
  let _ := coarse cd
  rw [nhds_induced, mem_comap] at hV
  obtain ⟨W, hW, hWV⟩ := hV
  obtain ⟨O, hOW, hO, hxO⟩ := mem_nhds_iff.mp hW
  obtain ⟨I, v, hv, hIv⟩ := isOpen_pi_iff.mp hO _ hxO
  choose! ε hε hεv using fun j (hj : j ∈ I) ↦ Metric.isOpen_iff.mp (hv j hj).1 _ (hv j hj).2
  obtain ⟨δ, hδ, hδε⟩ : ∃ δ > 0, ∀ j ∈ I, δ ≤ ε j := by
    rcases I.eq_empty_or_nonempty with rfl | hne
    · exact ⟨1, one_pos, by simp⟩
    · refine ⟨I.inf' hne ε, (Finset.lt_inf'_iff hne).mpr hε, fun j hj ↦ Finset.inf'_le _ hj⟩
  refine ⟨I, δ, hδ, fun w hw ↦ hWV (hOW (hIv fun j hj ↦ hεv j hj ?_))⟩
  rw [Metric.mem_ball, Real.dist_eq]
  exact (hw j hj).trans_le (hδε j hj)

/-- The neighbourhoods given by a `σ`-locally finite network for the coarse topology. -/
private theorem exists_nhds_coarse {cd : K → Code} (hσ : @IsSigmaSpace X (coarse cd)) :
    ∃ (n : X → ℕ) (V : X → Set X), (∀ x, V x ∈ @nhds X (coarse cd) x) ∧
      ∀ x y, y ∈ V x → n y = n x → φ cd (Sum.inr (Sum.inl y.1)) x = 1 := by
  let _ := coarse cd
  refine exists_nhds hσ (fun y ↦ {x | φ cd (Sum.inr (Sum.inl y.1)) x = 1}) (fun y ↦ ?_)
    fun y ↦ φ_elem_self y.1 y.2
  have hc : Continuous (φ cd (Sum.inr (Sum.inl y.1))) := continuous_φ _
  refine ⟨isClosed_singleton.preimage hc, ?_⟩
  have h1 : {x | φ cd (Sum.inr (Sum.inl y.1)) x = 1} =
      φ cd (Sum.inr (Sum.inl y.1)) ⁻¹' Ioi (1 / 2) := by
    ext x
    have h2 : φ cd (Sum.inr (Sum.inl y.1)) x ∈ ({0, 1} : Set ℝ) :=
      φ_mem (cd := cd) (Sum.inr (Sum.inl y.1)) x
    simp only [mem_ofPred_eq, mem_preimage, mem_Ioi]
    rcases h2 with h | h
    · rw [h]
      norm_num
    · rw [mem_singleton_iff.mp h]
      norm_num
  rw [h1]
  exact isOpen_Ioi.preimage hc

/-- The coarse topology is not that of a `σ`-space. -/
private theorem not_isSigmaSpace {cd : K → Code}
    (hcd : ∀ (c : Code) (b : K), ∃ α > b, cd α = c) : ¬ @IsSigmaSpace X (coarse cd) := by
  classical
  intro hσ
  obtain ⟨n, V, hV, hnV⟩ := exists_nhds_coarse hσ
  choose s ε hε hsV using fun x ↦ exists_basic (hV x)
  -- the countable set of indices
  let E (L : Finset (J × ℕ)) : Set X := {x | ∀ z ∈ L, φ cd z.1 x = en z.2}
  let sep (B B' : Set K) : Set J := if h : ∃ b, ¬ (b ∈ B ↔ b ∈ B') then
    {Sum.inr (Sum.inl h.choose)} else ∅
  let op (L : Finset (J × ℕ)) (m : ℕ) : Set J :=
    (if h : ∃ x, n x = m ∧ x ∈ E L then ↑(s h.choose) ∪ {Sum.inr (Sum.inl h.choose.1)} else ∅) ∪
      ⋃ z ∈ L, ⋃ z' ∈ L, match z.1, z'.1 with
        | Sum.inl B, Sum.inl B' => sep B B'
        | _, _ => ∅
  have hsep (B B') : (sep B B').Countable := by
    by_cases h : ∃ b, ¬ (b ∈ B ↔ b ∈ B')
    · simp only [sep, h, dite_true]
      exact countable_singleton _
    · simp only [sep, h, dite_false]
      exact countable_empty
  have hop (L m) : (op L m).Countable := by
    refine Set.Countable.union ?_ (Set.Countable.biUnion (Finset.countable_toSet L) fun z _ ↦
      Set.Countable.biUnion (Finset.countable_toSet L) fun z' _ ↦ ?_)
    · split_ifs with h
      · exact (Finset.countable_toSet _).union (countable_singleton _)
      · exact countable_empty
    · split
      · exact hsep _ _
      · exact countable_empty
  have hK : Nonempty K := by
    rw [← mk_ne_zero_iff, mk_ord_toType]
    exact continuum_ne_zero
  obtain ⟨C, hC₀, hC, hCop⟩ := exists_closure (C₀ := {Sum.inl ∅, Sum.inr (Sum.inl hK.some)} ∪
      range fun i : ℕ ↦ (Sum.inr (Sum.inr i) : J))
    (((countable_singleton _).insert _).union (countable_range _)) op hop
  obtain ⟨A, hA⟩ : ∃ A : ℕ → Set K, range A = {B | Sum.inl B ∈ C} := by
    obtain ⟨A, hA⟩ := (hC.preimage (f := Sum.inl) Sum.inl_injective).exists_eq_range
      ⟨∅, hC₀ (Or.inl (Or.inl rfl))⟩
    exact ⟨A, hA.symm⟩
  obtain ⟨β, hβ⟩ : ∃ β : ℕ → K, range β = {b | Sum.inr (Sum.inl b) ∈ C} := by
    obtain ⟨β, hβ⟩ := (hC.preimage (f := fun b : K ↦ (Sum.inr (Sum.inl b) : J))
      (Sum.inr_injective.comp Sum.inl_injective)).exists_eq_range
      ⟨hK.some, hC₀ (Or.inl (Or.inr rfl))⟩
    exact ⟨β, hβ.symm⟩
  have hidx (k : ℕ) : idx A β k ∈ C := by
    obtain ⟨i, rfl | rfl | rfl⟩ := idx_cases k
    · rw [idx_set]
      exact hA.subset ⟨i, rfl⟩
    · rw [idx_elem]
      exact hβ.subset ⟨i, rfl⟩
    · rw [idx_nat]
      exact hC₀ (Or.inr ⟨i, rfl⟩)
  have hidx' (j : J) (hj : j ∈ C) : ∃ k, idx A β k = j := by
    rcases j with B | b | i
    · obtain ⟨i, rfl⟩ := hA.superset hj
      exact ⟨_, idx_set A β i⟩
    · obtain ⟨i, rfl⟩ := hβ.superset hj
      exact ⟨_, idx_elem A β i⟩
    · exact ⟨_, idx_nat A β i⟩
  have hAinj (i i' : ℕ) (h : {j | β j ∈ A i} = {j | β j ∈ A i'}) : A i = A i' := by
    by_contra hne
    have h1 : ∃ b, ¬ (b ∈ A i ↔ b ∈ A i') := by
      by_contra! hcon
      exact hne (Set.ext hcon)
    have h2 : (Sum.inr (Sum.inl h1.choose) : J) ∈ C := by
      refine hCop {(Sum.inl (A i), 0), (Sum.inl (A i'), 0)} (fun z hz ↦ ?_) 0 (Or.inr ?_)
      · rcases Finset.mem_insert.mp hz with rfl | hz
        · exact hA.subset ⟨i, rfl⟩
        · rw [Finset.mem_singleton.mp hz]
          exact hA.subset ⟨i', rfl⟩
      · refine mem_biUnion (x := (Sum.inl (A i), 0)) (by simp) (mem_biUnion
          (x := (Sum.inl (A i'), 0)) (by simp) ?_)
        simp only [sep, h1, dite_true]
        exact mem_singleton _
    obtain ⟨j, hj⟩ := hβ.superset h2
    have h3 : j ∈ {j | β j ∈ A i} ↔ j ∈ {j | β j ∈ A i'} := by rw [h]
    exact h1.choose_spec (hj ▸ h3)
  -- the ordinal with the code of the countable set
  obtain ⟨b, hb⟩ := exists_bound β
  obtain ⟨α, hα, hαcd⟩ := hcd (β, fun i ↦ {j | β j ∈ A i}) b
  have hβα (i) : β i < α := (hb i).trans hα
  -- the closed set of the sequences that satisfy all conditions
  let P : Set (ℕ → ℕ) := {p | ∀ k, en (p k) ∈ allowed α p (idx A β k)}
  have hloc := allowed_congr A β α
  have hcyl (p : ℕ → ℕ) (l : ℕ) : IsOpen {q : ℕ → ℕ | ∀ m < l, q m = p m} := by
    have h1 : {q : ℕ → ℕ | ∀ m < l, q m = p m} =
        ⋂ m ∈ Iio l, (fun q : ℕ → ℕ ↦ q m) ⁻¹' {p m} := by
      ext q
      simp
    rw [h1]
    exact (finite_Iio l).isOpen_biInter fun m _ ↦
      (isOpen_discrete {p m}).preimage (continuous_apply m)
  have hPc : IsClosed P := by
    refine isClosed_of_closure_subset fun p hp k ↦ ?_
    obtain ⟨p', hp', hP'⟩ := mem_closure_iff.mp hp _ (hcyl p (k + 1)) fun _ _ ↦ rfl
    have h1 := hP' k
    rw [hp' k (Nat.lt_succ_self k),
      hloc k p' p fun m hm ↦ hp' m (hm.trans (Nat.lt_succ_self k))] at h1
    exact h1
  have hφP (k : ℕ) : ∃ k', idx A β k' = idx A β k ∧ k' ≤ k ∧
      ∀ q ∈ P, φ cd (idx A β k) (α, q) = en (q k') := by
    obtain ⟨k', h1, h2, h3⟩ := exists_place hαcd hβα hAinj k
    exact ⟨k', h1, h2, fun q hq ↦ h3 q (hq k')⟩
  choose r hr hrk hrφ using hφP
  -- the Baire category theorem
  have hPne : Nonempty P := by
    obtain ⟨p, hp, -, -⟩ := exists_change (fun k p ↦ allowed α p (idx A β k)) hloc _
      (exists_close (cd := cd) A β α (α, fun _ ↦ 0) one_pos) (fun _ ↦ 0) 0 (by simp)
    exact ⟨⟨p, hp⟩⟩
  have : TopologicalSpace.IsCompletelyMetrizableSpace P :=
    hPc.isCompletelyMetrizableSpace
  obtain ⟨m, ⟨p₀, hp₀P⟩, hp₀⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun m ↦ closure {p : P | n (α, p.val) = m}) (fun m ↦ isClosed_closure)
    (eq_univ_of_forall fun p ↦ mem_iUnion.mpr ⟨n (α, p.val), subset_closure rfl⟩)
  obtain ⟨l, hl⟩ : ∃ l, ∀ p : P, (∀ i < l, p.val i = p₀ i) →
      p ∈ closure {p : P | n (α, p.val) = m} := by
    obtain ⟨O, hO, hOe⟩ := isOpen_induced_iff.mp
      (isOpen_interior (s := closure {p : P | n (α, p.val) = m}))
    have h1 : p₀ ∈ O := by
      have : (⟨p₀, hp₀P⟩ : P) ∈ Subtype.val ⁻¹' O := hOe ▸ hp₀
      exact this
    obtain ⟨I, v, hv, hIv⟩ := isOpen_pi_iff.mp hO p₀ h1
    refine ⟨I.sup id + 1, fun p hp ↦ interior_subset ?_⟩
    rw [← hOe]
    refine hIv fun i hi ↦ ?_
    have h2 : i ≤ I.sup id := Finset.le_sup (f := id) hi
    rw [hp i (by omega)]
    exact (hv i hi).2
  have happ (p : ℕ → ℕ) (hp : p ∈ P) (hpl : ∀ i < l, p i = p₀ i) (N : ℕ) : ∃ q ∈ P,
      n (α, q) = m ∧ ∀ i < N, q i = p i := by
    obtain ⟨q, hq, hq'⟩ := mem_closure_iff.mp (hl ⟨p, hp⟩ hpl) (Subtype.val ⁻¹' _)
      ((hcyl p N).preimage continuous_subtypeVal) fun _ _ ↦ rfl
    exact ⟨q.val, q.property, hq', hq⟩
  -- a point with an index in the countable set that agrees with the initial segment
  let L : Finset (J × ℕ) := (Finset.range l).image fun k ↦ (idx A β k, p₀ (r k))
  have hLx : ∃ x, n x = m ∧ x ∈ E L := by
    obtain ⟨q, hq, hqm, hql⟩ := happ p₀ hp₀P (fun _ _ ↦ rfl) l
    refine ⟨(α, q), hqm, fun z hz ↦ ?_⟩
    obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hz
    have hk : k < l := Finset.mem_range.mp hk
    dsimp only
    rw [hrφ k q hq, hql _ ((hrk k).trans_lt hk)]
  have hLC : op L m ⊆ C := hCop L (fun z hz ↦ by
    obtain ⟨k, -, rfl⟩ := Finset.mem_image.mp hz
    exact hidx k) m
  obtain ⟨x, hxm, hxE, hxs, hxC⟩ : ∃ x, n x = m ∧ x ∈ E L ∧ (∀ j ∈ s x, j ∈ C) ∧
      (Sum.inr (Sum.inl x.1) : J) ∈ C := by
    have h1 : (↑(s hLx.choose) ∪ {Sum.inr (Sum.inl hLx.choose.1)} : Set J) ⊆ op L m := by
      refine Subset.trans ?_ subset_union_left
      simp only [hLx, dite_true]
      exact Subset.rfl
    exact ⟨hLx.choose, hLx.choose_spec.1, hLx.choose_spec.2,
      fun j hj ↦ hLC (h1 (Or.inl hj)), hLC (h1 (Or.inr rfl))⟩
  -- a sequence whose terms are close to the values at this point
  obtain ⟨p, hpP, hpl, hpε⟩ := exists_change (fun k p ↦ allowed α p (idx A β k)) hloc _
    (exists_close (cd := cd) A β α x (hε x)) p₀ l fun k _ ↦ hp₀P k
  choose! κ hκ using fun j (hj : j ∈ s x) ↦ hidx' j (hxs j hj)
  obtain ⟨q, hq, hqm, hqp⟩ := happ p hpP hpl ((s x).sup κ + 1)
  have hqV : (α, q) ∈ V x := by
    refine hsV x _ fun j hj ↦ ?_
    have h1 : κ j ≤ (s x).sup κ := Finset.le_sup hj
    have h2 : φ cd j (α, q) = en (p (r (κ j))) := by
      rw [← hqp _ (((hrk _).trans h1).trans_lt (Nat.lt_succ_self _)), ← hrφ _ q hq, hκ j hj]
    have h3 : idx A β (r (κ j)) = j := (hr _).trans (hκ j hj)
    rw [h2]
    by_cases h4 : l ≤ r (κ j)
    · have h5 := hpε _ h4
      rwa [h3] at h5
    · have h4 := not_le.mp h4
      have h5 : φ cd j x = en (p₀ (r (r (κ j)))) := by
        have := hxE _ (Finset.mem_image_of_mem (fun k ↦ (idx A β k, p₀ (r k)))
          (Finset.mem_range.mpr h4))
        dsimp only at this
        rwa [h3] at this
      have h6 : φ cd j (α, p) = en (p (r (r (κ j)))) := by
        have := hrφ (r (κ j)) p hpP
        rwa [h3] at this
      have h7 : φ cd j (α, p) = en (p (r (κ j))) := by
        have := hrφ (κ j) p hpP
        rwa [hκ j hj] at this
      rw [← h7, h6, h5, hpl _ ((hrk _).trans_lt h4), sub_self, abs_zero]
      exact hε x
  have h1 := hnV x (α, q) hqV (hqm.trans hxm.symm)
  obtain ⟨i, hi⟩ := hβ.superset hxC
  have h2 : φ cd (Sum.inr (Sum.inl α)) (x.1, x.2) = 0 := φ_elem_lt (hi ▸ hβα i) _
  rw [show φ cd (Sum.inr (Sum.inl α)) (x.1, x.2) = 1 from h1] at h2
  exact one_ne_zero h2

/-- There is a set with a regular `T₁` topology that is not a `σ`-space and with a finer metrizable
topology whose open sets are `F_σ`-sets for the first topology. -/
public theorem op4327 :
    PearlTopologyProceedings1.PearlB16FinerMetrizableFsigmaNotSigmaSpaceZfc := by
  obtain ⟨cd, hcd⟩ := exists_code
  exact ⟨X, coarse cd, fine, fine_le, regularSpace, t1Space, metrizableSpace,
    fun U hU ↦ exists_closed hU, not_isSigmaSpace hcd⟩

end TopologyByExample.OpenProblems.Resolved.CoarseBaire
