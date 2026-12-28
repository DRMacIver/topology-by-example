/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# A Sokolov space which is not monolithic

There are `ℵ₂` functions from `ω₁` to `ω₁`, any two of which agree only on a countable set. Their
graphs form an almost disjoint family of uncountable subsets of the discrete set `ω₁ × ω₁`. Add a
limit point for every graph and one point at infinity; a neighbourhood of the limit point of a
graph contains all but countably many points of the graph, and a neighbourhood of infinity
contains everything except countably many graphs with their limit points and countably many
isolated points. The isolated points have cardinality `ℵ₁`, and their closure has no network of
cardinality `ℵ₁`. Given countably many closed sets in finite powers, a countable set of points
closed under a suitable choice of neighbourhoods is a continuous image of the space under a map
which preserves all these closed sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SokolovMonolithic

/-! ### An almost disjoint family of functions -/

/-- The first uncountable ordinal, as a type. -/
abbrev O : Type := (ℵ_ 1 : Cardinal.{0}).ord.ToType

/-- The initial ordinal of `ℵ₂`, as a type. -/
abbrev J : Type := (ℵ_ 2 : Cardinal.{0}).ord.ToType

private theorem mk_O : #O = ℵ_ 1 := mk_ord_toType _

private theorem mk_J : #J = ℵ_ 2 := mk_ord_toType _

private theorem countable_Iic (a : O) : (Iic a).Countable := by
  rw [← le_aleph0_iff_set_countable, ← Order.lt_succ_iff, ← aleph_zero, succ_aleph]
  have h : #(Iio a) < ℵ_ 1 := by
    have := (mk_Iio_lt a (by rw [mk_O, Ordinal.type_toType])).trans_eq mk_O
    exact this
  have h2 : (Iio a).Countable := by
    rw [← le_aleph0_iff_set_countable, ← Order.lt_succ_iff, succ_aleph0]
    exact h
  have h3 : (Iic a).Countable := by
    rw [← insert_Iio]
    exact h2.insert a
  have := (le_aleph0_iff_set_countable.mpr h3).trans_lt aleph0_lt_aleph_one
  simpa using this

private theorem mk_below (x : J) : #(Iio x) ≤ ℵ_ 1 := by
  have h : #(Iio x) < ℵ_ 2 := (mk_Iio_lt x (by rw [mk_J, Ordinal.type_toType])).trans_eq mk_J
  have h2 : (ℵ_ 2 : Cardinal.{0}) = Order.succ (ℵ_ 1) := by
    rw [succ_aleph]
    congr 1
    norm_num
  exact Order.lt_succ_iff.mp (h.trans_eq h2)

private theorem diagonal (S : Set (O → O)) (hS : #S ≤ ℵ_ 1) :
    ∃ g : O → O, ∀ h ∈ S, {a | g a = h a}.Countable := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact ⟨id, by simp⟩
  have : Nonempty S := hne.to_subtype
  rw [← mk_O] at hS
  obtain ⟨e⟩ := (le_def _ _).mp hS
  let s : O → S := Function.invFun e
  have hs : Function.Surjective s := Function.invFun_surjective e.injective
  have hg (a : O) : ∃ v : O, v ∉ (fun b ↦ (s b).val a) '' Iic a := by
    by_contra! h
    have h1 : (univ : Set O).Countable := ((countable_Iic a).image _).mono fun v _ ↦ h v
    have h2 := le_aleph0_iff_set_countable.mpr h1
    rw [mk_univ, mk_O] at h2
    exact absurd h2 (not_le.mpr aleph0_lt_aleph_one)
  choose g hg using hg
  refine ⟨g, fun h hh ↦ ?_⟩
  obtain ⟨b, hb⟩ := hs ⟨h, hh⟩
  refine (countable_Iic b).mono fun a ha ↦ ?_
  by_contra hab
  exact hg a ⟨b, mem_Iic.mpr (not_le.mp hab).le, by simp only [hb]; exact (mem_ofPred_eq ▸ ha).symm⟩

/-- `ℵ₂` functions from `ω₁` to `ω₁`, any two of which agree only on a countable set. -/
noncomputable def fam : J → O → O :=
  WellFounded.fix (r := ((· < ·) : J → J → Prop)) wellFounded_lt fun x ih ↦
    (diagonal (range fun y : Iio x ↦ ih y.val y.property) (mk_range_le.trans (mk_below x))).choose

private theorem fam_spec (x y : J) (h : y < x) : {a | fam x a = fam y a}.Countable := by
  have := (diagonal (range fun y : Iio x ↦ fam y.val)
    (mk_range_le.trans (mk_below x))).choose_spec (fam y) ⟨⟨y, h⟩, rfl⟩
  rw [fam, WellFounded.fix_eq]
  exact this

/-- The graphs of the functions. -/
noncomputable def A (j : J) : Set (O × O) := range fun a ↦ (a, fam j a)

private theorem inter_countable {i j : J} (h : i ≠ j) : (A i ∩ A j).Countable := by
  wlog hij : j < i generalizing i j
  · rw [inter_comm]
    exact this h.symm (h.lt_or_gt.resolve_right hij)
  refine ((fam_spec i j hij).image fun a ↦ (a, fam i a)).mono ?_
  rintro _ ⟨⟨a, rfl⟩, ⟨b, hb⟩⟩
  obtain ⟨rfl, h2⟩ := Prod.ext_iff.mp hb
  exact ⟨b, h2.symm, rfl⟩

private theorem not_countable_A (j : J) : ¬ (A j).Countable := by
  intro h
  have hi : Function.Injective fun a ↦ (a, fam j a) := fun a b h ↦ (Prod.ext_iff.mp h).1
  have h1 := le_aleph0_iff_set_countable.mpr h
  rw [A, mk_range_eq _ hi, mk_O] at h1
  exact absurd h1 (not_le.mpr aleph0_lt_aleph_one)

/-! ### The space -/

/-- The points of the space. -/
inductive X : Type
  | iso (d : O × O)
  | node (j : J)
  | top

open X

/-- The basic neighbourhood of a point given by a countable set of points. -/
noncomputable def N : X → Set X → Set X
  | iso d, _ => {iso d}
  | node j, E => {p | p = node j ∨ ∃ d ∈ A j, iso d ∉ E ∧ p = iso d}
  | top, E => {p | p = top ∨ (∃ j, node j ∉ E ∧ p = node j) ∨
      ∃ d, iso d ∉ E ∧ (∀ j, node j ∈ E → d ∉ A j) ∧ p = iso d}

private theorem mem_N (p : X) (E : Set X) : p ∈ N p E := by
  cases p <;> simp [N]

private theorem N_anti (p : X) {E F : Set X} (h : E ⊆ F) : N p F ⊆ N p E := by
  cases p with
  | iso d => exact Subset.rfl
  | node j =>
    rintro q (rfl | ⟨d, hd, hn, rfl⟩)
    · exact Or.inl rfl
    · exact Or.inr ⟨d, hd, fun hh ↦ hn (h hh), rfl⟩
  | top =>
    rintro q (rfl | ⟨j, hj, rfl⟩ | ⟨d, hd, hn, rfl⟩)
    · exact Or.inl rfl
    · exact Or.inr (Or.inl ⟨j, fun hh ↦ hj (h hh), rfl⟩)
    · exact Or.inr (Or.inr ⟨d, fun hh ↦ hd (h hh), fun j hj ↦ hn j (h hj), rfl⟩)

private theorem notMem_N {p q : X} {E : Set X} (h : p ≠ q) (hp : p ∈ E) : p ∉ N q E := by
  cases q with
  | iso d => exact h
  | node j =>
    rintro (rfl | ⟨d, hd, hn, rfl⟩)
    · exact h rfl
    · exact hn hp
  | top =>
    rintro (rfl | ⟨j, hj, rfl⟩ | ⟨d, hd, hn, rfl⟩)
    · exact h rfl
    · exact hj hp
    · exact hd hp

instance : TopologicalSpace X where
  IsOpen U := ∀ p ∈ U, ∃ E : Set X, E.Countable ∧ N p E ⊆ U
  isOpen_univ _ _ := ⟨∅, countable_empty, subset_univ _⟩
  isOpen_inter U V hU hV p hp := by
    obtain ⟨E, hE, h1⟩ := hU p hp.1
    obtain ⟨F, hF, h2⟩ := hV p hp.2
    exact ⟨E ∪ F, hE.union hF, subset_inter ((N_anti p subset_union_left).trans h1)
      ((N_anti p subset_union_right).trans h2)⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨U, hU, hpU⟩ := hp
    obtain ⟨E, hE, h⟩ := hS U hU p hpU
    exact ⟨E, hE, h.trans (subset_sUnion_of_mem hU)⟩

private theorem isOpen_def {U : Set X} :
    IsOpen U ↔ ∀ p ∈ U, ∃ E : Set X, E.Countable ∧ N p E ⊆ U := Iff.rfl

private theorem overlap (j : J) {E : Set X} (hE : E.Countable) (hj : node j ∉ E) :
    {p | ∃ i, node i ∈ E ∧ ∃ d ∈ A j ∩ A i, p = iso d}.Countable := by
  have hE' : {i | node i ∈ E}.Countable := hE.preimage fun i j h ↦ by injection h
  refine (hE'.biUnion fun i hi ↦ ((inter_countable (i := j) (j := i) ?_).image iso)).mono ?_
  · rintro rfl
    exact hj hi
  · rintro p ⟨i, hi, d, hd, rfl⟩
    exact mem_biUnion (show i ∈ {i | node i ∈ E} from hi) ⟨d, hd, rfl⟩

private theorem isOpen_N (q : X) {E : Set X} (hE : E.Countable) : IsOpen (N q E) := by
  intro p hp
  cases q with
  | iso d =>
    obtain rfl : p = iso d := hp
    exact ⟨∅, countable_empty, Subset.rfl⟩
  | node j =>
    rcases hp with rfl | ⟨d, hd, hn, rfl⟩
    · exact ⟨E, hE, Subset.rfl⟩
    · refine ⟨∅, countable_empty, ?_⟩
      rintro _ rfl
      exact Or.inr ⟨d, hd, hn, rfl⟩
  | top =>
    rcases hp with rfl | ⟨j, hj, rfl⟩ | ⟨d, hd, hn, rfl⟩
    · exact ⟨E, hE, Subset.rfl⟩
    · refine ⟨_, hE.union (overlap j hE hj), ?_⟩
      rintro p (rfl | ⟨d, hd, hn, rfl⟩)
      · exact Or.inr (Or.inl ⟨j, hj, rfl⟩)
      · refine Or.inr (Or.inr ⟨d, fun h ↦ hn (Or.inl h), fun i hi hdi ↦ hn (Or.inr ?_), rfl⟩)
        exact ⟨i, hi, d, ⟨hd, hdi⟩, rfl⟩
    · refine ⟨∅, countable_empty, ?_⟩
      rintro _ rfl
      exact Or.inr (Or.inr ⟨d, hd, hn, rfl⟩)

private theorem isClosed_N (q : X) (E : Set X) : IsClosed (N q E) := by
  rw [← isOpen_compl_iff]
  intro p hp
  cases p with
  | iso d => exact ⟨∅, countable_empty, by rintro _ rfl; exact hp⟩
  | node j =>
    cases q with
    | iso d =>
      refine ⟨{iso d}, countable_singleton _, ?_⟩
      rintro p (rfl | ⟨e, he, hn, rfl⟩) h
      · exact hp h
      · exact hn h
    | node i =>
      have hij : j ≠ i := by
        rintro rfl
        exact hp (Or.inl rfl)
      refine ⟨iso '' (A j ∩ A i), (inter_countable hij).image _, ?_⟩
      rintro p (rfl | ⟨e, he, hn, rfl⟩) h
      · exact hp h
      · rcases h with h | ⟨d, hd, -, h⟩
        · cases h
        · injection h with h
          exact hn ⟨e, ⟨he, h ▸ hd⟩, rfl⟩
    | top =>
      have hj : node j ∈ E := by
        by_contra h
        exact hp (Or.inr (Or.inl ⟨j, h, rfl⟩))
      refine ⟨∅, countable_empty, ?_⟩
      rintro p (rfl | ⟨e, he, hn, rfl⟩) h
      · exact hp h
      · rcases h with h | ⟨i, -, h⟩ | ⟨d, -, hd, h⟩
        · cases h
        · cases h
        · injection h with h
          exact hd j hj (h ▸ he)
  | top =>
    cases q with
    | iso d =>
      refine ⟨{iso d}, countable_singleton _, fun p hp' h ↦ ?_⟩
      obtain rfl : p = iso d := h
      exact notMem_N (by simp) rfl hp'
    | node j =>
      refine ⟨{node j}, countable_singleton _, ?_⟩
      rintro p (rfl | ⟨i, hi, rfl⟩ | ⟨d, hd, hn, rfl⟩) h
      · exact hp h
      · rcases h with h | ⟨e, -, -, h⟩
        · exact hi h
        · cases h
      · rcases h with h | ⟨e, he, -, h⟩
        · cases h
        · injection h with h
          exact hn j rfl (h ▸ he)
    | top => exact (hp (Or.inl rfl)).elim

private theorem t35 : T35Space X := by
  have hz : ZeroDimensionalSpace X := by
    rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
    refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs.isOpen)
      fun p U hp hU ↦ ?_
    obtain ⟨E, hE, h⟩ := isOpen_def.mp hU p hp
    exact ⟨N p E, ⟨isClosed_N p E, isOpen_N p hE⟩, mem_N p E, h⟩
  have h1 : T1Space X := t1Space_iff_exists_open.mpr fun p q h ↦
    ⟨N p {q}, isOpen_N p (countable_singleton q), mem_N p _, notMem_N h.symm rfl⟩
  exact { }

/-! ### The closure of the isolated points has no small network -/

private theorem lim_mem (j : J) : node j ∈ closure (range iso) := by
  rw [mem_closure_iff]
  intro U hU hj
  obtain ⟨E, hE, h⟩ := isOpen_def.mp hU _ hj
  by_contra! hn
  refine not_countable_A j ((hE.preimage (f := iso) fun a b h ↦ by injection h).mono
    fun d hd ↦ ?_)
  by_contra hdE
  exact (hn ▸ (show iso d ∈ U ∩ range iso from
    ⟨h (Or.inr ⟨d, hd, hdE, rfl⟩), mem_range_self d⟩) : iso d ∈ (∅ : Set X))

private theorem not_monolithic : ¬ IsMonolithicSpace X := by
  intro h
  obtain ⟨𝒩, hN, hc⟩ := h (range iso)
  have h1 : #(range iso) ≤ ℵ_ 1 := by
    refine mk_range_le.trans ?_
    simp only [mk_prod, lift_id, mk_O, mul_eq_self (aleph0_le_aleph 1), le_refl]
  have h2 : #𝒩 ≤ ℵ_ 1 := hc.trans (max_le (aleph0_le_aleph 1) h1)
  choose S hS hjS hSN using fun j : J ↦ hN (Subtype.val ⁻¹' N (node j) ∅)
    ((isOpen_N (node j) countable_empty).preimage continuous_subtypeVal) ⟨node j, lim_mem j⟩
    (mem_N (node j) ∅)
  have hinj : Function.Injective fun j ↦ (⟨S j, hS j⟩ : 𝒩) := by
    intro i j hij
    have h3 : S i = S j := congrArg Subtype.val hij
    rcases hSN j (h3 ▸ hjS i) with h | ⟨d, -, -, h⟩
    · injection h
    · cases h
  have h3 := (mk_le_of_injective hinj).trans h2
  rw [mk_J] at h3
  exact absurd h3 (not_le.mpr (aleph_lt_aleph.mpr (by norm_num)))

/-! ### The Sokolov property -/

section Sokolov

variable (E : Set X)

open Classical in
/-- The map onto a countable set of points closed under the choice of neighbourhoods. -/
noncomputable def retr (p : X) : X :=
  if p ∈ E then p else
    if h : ∃ j d, node j ∈ E ∧ d ∈ A j ∧ p = iso d then node h.choose else top

variable {E}

private theorem retr_of_mem {p : X} (h : p ∈ E) : retr E p = p := by simp [retr, h]

private theorem retr_mem (ht : top ∈ E) (p : X) : retr E p ∈ E := by
  unfold retr
  split_ifs with h h'
  · exact h
  · exact h'.choose_spec.choose_spec.1
  · exact ht

private theorem mem_N_retr (p : X) : p ∈ N (retr E p) E := by
  unfold retr
  split_ifs with h h'
  · exact mem_N p E
  · obtain ⟨d, h1, h2, h3⟩ := h'.choose_spec
    exact Or.inr ⟨d, h2, h3 ▸ h, h3⟩
  · cases p with
    | iso d => exact Or.inr (Or.inr ⟨d, h, fun j hj hd ↦ h' ⟨j, d, hj, hd, rfl⟩, rfl⟩)
    | node j => exact Or.inr (Or.inl ⟨j, h, rfl⟩)
    | top => exact Or.inl rfl

private theorem retr_iso (h2 : ∀ i j d, node i ∈ E → node j ∈ E → i ≠ j → d ∈ A i → d ∈ A j →
    iso d ∈ E) {j : J} {d : O × O} (hj : node j ∈ E) (hd : d ∈ A j) (hn : iso d ∉ E) :
    retr E (iso d) = node j := by
  have h : ∃ j d', node j ∈ E ∧ d' ∈ A j ∧ iso d = iso d' := ⟨j, d, hj, hd, rfl⟩
  rw [retr, ite_eq_right hn, dite_eq_left h]
  obtain ⟨d', h3, h4, h5⟩ := h.choose_spec
  injection h5 with h5
  subst h5
  by_contra hne
  exact hn (h2 _ _ d h3 hj (fun e ↦ hne (by rw [e])) h4 hd)

private theorem continuous_retr (hE : E.Countable) (ht : top ∈ E)
    (h2 : ∀ i j d, node i ∈ E → node j ∈ E → i ≠ j → d ∈ A i → d ∈ A j → iso d ∈ E) :
    Continuous (retr E) := by
  rw [continuous_iff_continuousAt]
  have const {p q : X} (hp : p ∈ N q E) (h : ∀ r ∈ N q E, retr E r = q) :
      ContinuousAt (retr E) p := by
    refine (continuousAt_const (y := q)).congr ?_
    filter_upwards [(isOpen_N q hE).mem_nhds hp] with r hr using (h r hr).symm
  have hlim {j : J} (hj : node j ∈ E) : ∀ r ∈ N (node j) E, retr E r = node j := by
    rintro r (rfl | ⟨d, hd, hn, rfl⟩)
    · exact retr_of_mem hj
    · exact retr_iso h2 hj hd hn
  have htop : ∀ r ∈ N top E, retr E r = top := by
    rintro r (rfl | ⟨j, hj, rfl⟩ | ⟨d, hd, hn, rfl⟩)
    · exact retr_of_mem ht
    · rw [retr, ite_eq_right hj, dite_eq_right]
      rintro ⟨_, _, _, _, h⟩
      cases h
    · rw [retr, ite_eq_right hd, dite_eq_right]
      rintro ⟨j, e, hj, he, h⟩
      injection h with h
      exact hn j hj (h ▸ he)
  intro p
  cases p with
  | iso d =>
    have hd : IsOpen ({iso d} : Set X) := isOpen_N (iso d) countable_empty
    rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).mp hd]
    exact tendsto_pure_nhds _ _
  | node j =>
    by_cases hj : node j ∈ E
    · exact const (mem_N _ _) (hlim hj)
    · exact const (p := node j) (q := top) (Or.inr (Or.inl ⟨j, hj, rfl⟩)) htop
  | top => exact const (mem_N _ _) htop

end Sokolov

/-- Iterating a countable enlargement of countable sets. -/
private theorem exists_closed (Φ : Set X → Set X) (hc : ∀ E, E.Countable → (Φ E).Countable) :
    ∃ E : ℕ → Set X, (∀ n, (E n).Countable) ∧ Monotone E ∧ ∀ n, Φ (E n) ⊆ E (n + 1) := by
  let E : ℕ → Set X := fun n ↦ Nat.rec ∅ (fun _ F ↦ F ∪ Φ F) n
  refine ⟨E, fun n ↦ ?_, monotone_nat_of_le_succ fun n ↦ subset_union_left,
    fun n ↦ subset_union_right⟩
  induction n with
  | zero => exact countable_empty
  | succ n ih => exact ih.union (hc _ ih)

private theorem sokolov : QagtPartQ2.IsSokolovSpace X := by
  refine ⟨t35, fun F hF ↦ ?_⟩
  have hC (n : ℕ) (q : Fin (n + 1) → X) : ∃ C : Set X, C.Countable ∧
      (q ∉ F n → ∀ p : Fin (n + 1) → X, (∀ i, p i ∈ N (q i) C) → p ∉ F n) := by
    by_cases hq : q ∈ F n
    · exact ⟨∅, countable_empty, fun h ↦ (h hq).elim⟩
    obtain ⟨u, hu, hs⟩ := isOpen_pi_iff'.mp (hF n).isOpen_compl q hq
    choose C hC hCu using fun i ↦ isOpen_def.mp (hu i).1 _ (hu i).2
    refine ⟨⋃ i, C i, countable_iUnion hC, fun _ p hp ↦ ?_⟩
    exact hs fun i _ ↦ hCu i (N_anti _ (subset_iUnion C i) (hp i))
  choose C hC hCF using hC
  let Φ : Set X → Set X := fun E ↦ {top} ∪
    (⋃ n : ℕ, ⋃ q ∈ {q : Fin (n + 1) → X | ∀ i, q i ∈ E}, C n q) ∪
    ⋃ e ∈ {e : J × J | node e.1 ∈ E ∧ node e.2 ∈ E ∧ e.1 ≠ e.2}, iso '' (A e.1 ∩ A e.2)
  have hΦ (E : Set X) (hE : E.Countable) : (Φ E).Countable := by
    have hE' : {i | node i ∈ E}.Countable := hE.preimage fun i j h ↦ by injection h
    refine ((countable_singleton _).union (countable_iUnion fun n ↦
      Countable.biUnion ?_ fun q _ ↦ hC n q)).union (Countable.biUnion ?_ fun e he ↦ ?_)
    · have := countable_univ_pi (α := Fin (n + 1)) (s := fun _ ↦ E) fun _ ↦ hE
      exact this.mono fun q hq ↦ mem_univ_pi.mpr hq
    · exact (hE'.prod hE').mono fun e he ↦ mem_prod.mpr ⟨he.1, he.2.1⟩
    · exact (inter_countable he.2.2).image _
  obtain ⟨E, hE, hm, hs⟩ := exists_closed Φ hΦ
  have hmem {n : ℕ} {p : X} (h : p ∈ Φ (E n)) : p ∈ ⋃ n, E n := mem_iUnion.mpr ⟨_, hs n h⟩
  have ht : top ∈ ⋃ n, E n := hmem (n := 0) (Or.inl (Or.inl rfl))
  have h2 : ∀ i j d, node i ∈ ⋃ n, E n → node j ∈ ⋃ n, E n → i ≠ j → d ∈ A i → d ∈ A j →
      iso d ∈ ⋃ n, E n := by
    intro i j d hi hj hij hdi hdj
    obtain ⟨m, hi⟩ := mem_iUnion.mp hi
    obtain ⟨n, hj⟩ := mem_iUnion.mp hj
    refine hmem (n := max m n) (Or.inr (mem_biUnion (x := (i, j)) ?_ ⟨d, ⟨hdi, hdj⟩, rfl⟩))
    exact ⟨hm (le_max_left _ _) hi, hm (le_max_right _ _) hj, hij⟩
  have hcE : (⋃ n, E n).Countable := countable_iUnion hE
  refine ⟨retr (⋃ n, E n), continuous_retr hcE ht h2, ?_, fun n p hp ↦ ?_⟩
  · have hr : (range (retr (⋃ n, E n))).Countable :=
      hcE.mono (range_subset_iff.mpr (retr_mem ht))
    have := hr.to_subtype
    refine ⟨range singleton, countable_range _, fun U hU x hx ↦
      ⟨{x}, mem_range_self x, rfl, singleton_subset_iff.mpr hx⟩⟩
  · by_contra hq
    refine hCF n _ hq p (fun i ↦ N_anti _ ?_ (mem_N_retr (p i))) hp
    choose m hm' using fun i ↦ mem_iUnion.mp (retr_mem ht (p i))
    have hsup (i : Fin (n + 1)) : retr (⋃ n, E n) (p i) ∈ E (Finset.univ.sup m) :=
      hm (Finset.le_sup (Finset.mem_univ i)) (hm' i)
    refine fun x hx ↦ hmem (n := Finset.univ.sup m) (Or.inl (Or.inr (mem_iUnion.mpr ⟨n, ?_⟩)))
    exact mem_biUnion (x := retr (⋃ n, E n) ∘ p) hsup hx

/-- TBE-OP-2739: there is a Sokolov space which is not monolithic. -/
public theorem op2739 : ¬ QagtPartQ2.TkachukSokolovIsMonolithic :=
  fun h ↦ not_monolithic (h X sokolov)

end TopologyByExample.OpenProblems.Resolved.SokolovMonolithic
