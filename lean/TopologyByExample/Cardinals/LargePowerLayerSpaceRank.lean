/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CoreCoverage
public import TopologyByExample.Cardinals.LargePowerLayer

/-!
# `TopologyByExample.Cardinals.LargePowerLayerSpaceRank`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.LargePowerLayerSpace
section _Consolidated_001

/-!
# A first-countable Hausdorff topology on layers of labels

An ordinary label carries a finite list of earlier conditions. A special
label carries none. The layer records the intensities already used for
these conditions. At a point the last intensity is still variable, and
increasing it gives a decreasing countable base of open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.Layers

variable {κ μ : Cardinal.{0}}

/-- The layer stores the frozen intensities, one for each earlier position. -/
@[ext]
structure Point (s : Scheme κ μ) where
  /-- Earlier intensities. -/
  tag : List ℕ
  /-- An ordinary or a special label. -/
  label : s.A ⊕ s.S

namespace Point

variable {s : Scheme κ μ}

theorem can_record (s : Scheme κ μ) : ∃ f : s.A → List s.P, Surjective f := by
  have h : #(List s.P) ≤ #s.A := by
    rw [s.mk_A]
    exact (mk_list_le_max _).trans
      (max_le (s.countable_le.trans s.le) s.mk_P)
  obtain ⟨e⟩ := h
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

/-- The ordinary labels can encode arbitrary finite lists of earlier conditions. -/
def record (s : Scheme κ μ) : s.A → List s.P := (can_record s).choose

theorem record_surjective (s : Scheme κ μ) : Surjective (record s) := (can_record s).choose_spec

/-- The current position of a point. -/
def level (x : Point s) := x.tag.length

/-- Earlier intensities are fixed. At the current position the intensity is n. -/
def intensity (x : Point s) (n i : ℕ) := x.tag[i]?.getD n

/-- Earlier tests are stored in the label. The current test depends on n. -/
def condition (x : Point s) (n i : ℕ) : s.P :=
  if i < x.level then
    match x.label with
    | .inl a => (record s a)[i]?.getD s.bot
    | .inr _ => s.bot
  else s.test x.label n

@[simp] theorem intensity_self (x : Point s) (n : ℕ) : x.intensity n x.level = n := by
  simp [intensity, level]

@[simp] theorem condition_self (x : Point s) (n : ℕ) :
    x.condition n x.level = s.test x.label n := by simp [condition]

theorem intensity_lt {x : Point s} {i : ℕ} (hi : i < x.level) (n : ℕ) :
    x.intensity n i = x.tag[i]'hi := by
  simp [intensity, List.getElem?_eq_getElem hi]

/-- At a later point the earlier intensities are preserved, the current
intensity may increase and every condition must be extended. -/
structure Extends (x : Point s) (n : ℕ) (y : Point s) (m : ℕ) : Prop where
  /-- Positions advance weakly. -/
  depth : x.level ≤ y.level
  /-- Earlier intensities are retained exactly. -/
  fixed : ∀ i < x.level, x.intensity n i = y.intensity m i
  /-- The current intensity cannot decrease. -/
  last : n ≤ y.intensity m x.level
  /-- All tests become stronger. -/
  tests : ∀ i ≤ x.level, x.condition n i ≤ y.condition m i

theorem extends_self (x : Point s) {m n : ℕ} (h : n ≤ m) : Extends x n x m := by
  refine ⟨le_rfl, fun i hi ↦ (intensity_lt hi n).trans (intensity_lt hi m).symm,
    by simpa using h, ?_⟩
  intro i hi
  rcases hi.eq_or_lt with rfl | hl
  · simpa only [condition_self] using s.mono x.label h
  simp [condition, hl]

theorem Extends.trans {x y z : Point s} {n m k : ℕ}
    (h : Extends x n y m) (g : Extends y m z k) : Extends x n z k := by
  refine ⟨h.depth.trans g.depth, fun i hi ↦
    (h.fixed i hi).trans (g.fixed i (hi.trans_le h.depth)), h.last.trans ?_,
    fun i hi ↦ (h.tests i hi).trans (g.tests i (hi.trans h.depth))⟩
  rcases h.depth.eq_or_lt with he | hl
  · rw [he, intensity_self]
    exact g.last
  exact (g.fixed _ hl).le

/-- All points which extend the given conditions at some intensity. -/
def basic (x : Point s) (n : ℕ) : Set (Point s) :=
  {y | ∃ m, Extends x n y m}

theorem self_mem (x : Point s) (n : ℕ) : x ∈ x.basic n := ⟨n, extends_self _ le_rfl⟩

theorem basic_mono (x : Point s) {n m : ℕ} (h : n ≤ m) : x.basic m ⊆ x.basic n := by
  rintro y ⟨k, g⟩
  exact ⟨k, (extends_self x h).trans g⟩

instance : TopologicalSpace (Point s) where
  IsOpen U := ∀ p ∈ U, ∃ n, p.basic n ⊆ U
  isOpen_univ p _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hU hV p hp := by
    obtain ⟨n, hn⟩ := hU p hp.1
    obtain ⟨m, hm⟩ := hV p hp.2
    exact ⟨max n m, subset_inter ((basic_mono _ (le_max_left _ _)).trans hn)
      ((basic_mono _ (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨U, hu, hp⟩ := mem_sUnion.mp hp
    obtain ⟨n, hn⟩ := hS U hu p hp
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

theorem open_iff {U : Set (Point s)} :
    IsOpen U ↔ ∀ p ∈ U, ∃ n, p.basic n ⊆ U := Iff.rfl

theorem open_basic (x : Point s) (n : ℕ) : IsOpen (x.basic n) := by
  apply open_iff.mpr
  rintro y ⟨m, g⟩
  refine ⟨m, ?_⟩
  rintro z ⟨k, h⟩
  exact ⟨k, g.trans h⟩

private theorem deeper {x y : Point s} (h : x.level < y.level) :
    ∃ n, Disjoint (x.basic n) (y.basic n) := by
  let n := y.tag[x.level]'h + 1
  refine ⟨n, Set.disjoint_left.mpr ?_⟩
  rintro z ⟨k, hx⟩ ⟨l, hy⟩
  have he := (intensity_lt h n).symm.trans (hy.fixed _ h)
  have he' := (intensity_lt (h.trans_le hy.depth) l).trans
    (intensity_lt (h.trans_le hy.depth) k).symm
  exact (Nat.lt_succ_self _).not_ge (hx.last.trans_eq (he.trans he').symm)

private theorem unique {x y : Point s} (he : x.level = y.level)
    (h : ∀ n, ¬Disjoint (x.basic n) (y.basic n)) : x = y := by
  obtain ⟨z, ⟨k, hx⟩, ⟨l, hy⟩⟩ := Set.not_disjoint_iff.mp (h 0)
  refine Point.ext (List.ext_getElem he ?_) ?_
  · intro i hi hj
    exact ((intensity_lt hi 0).symm.trans (hx.fixed i hi)).trans
      (((intensity_lt (hi.trans_le hx.depth) k).trans
        (intensity_lt (hi.trans_le hx.depth) l).symm).trans
        ((hy.fixed i hj).symm.trans (intensity_lt hj 0)))
  · by_contra hne
    obtain ⟨n, hn⟩ := s.separate x.label y.label hne
    obtain ⟨w, ⟨a, ha⟩, ⟨b, hb⟩⟩ := Set.not_disjoint_iff.mp (h n)
    have hg := (extends_self w (le_max_left a b))
    have hi := (extends_self w (le_max_right a b))
    apply hn (w.condition (max a b) x.level)
    · rw [← condition_self]
      exact (ha.trans hg).tests _ le_rfl
    · rw [he, ← condition_self]
      exact (hb.trans hi).tests _ le_rfl

instance : T2Space (Point s) where
  t2 x y hne := by
    have hd : ∃ n, Disjoint (x.basic n) (y.basic n) := by
      rcases lt_trichotomy x.level y.level with h | h | h
      · exact deeper h
      · exact Classical.byContradiction fun h' ↦ hne (unique h (not_exists.mp h'))
      obtain ⟨n, hn⟩ := deeper h
      exact ⟨n, hn.symm⟩
    obtain ⟨n, hn⟩ := hd
    exact ⟨_, _, open_basic x n, open_basic y n, self_mem x n, self_mem y n, hn⟩

theorem character_eq (s : Scheme κ μ) : character (Point s) = ℵ₀ := by
  refine le_antisymm ((character_le_iff le_rfl).mpr ?_) (aleph0_le_character _)
  intro p
  refine ⟨range (basic p), ?_, ?_, mk_range_le.trans_eq mk_nat⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨open_basic _ _, self_mem _ _⟩
  intro U ho hp
  obtain ⟨n, hn⟩ := open_iff.mp ho p hp
  exact ⟨_, mem_range_self n, hn⟩

end Point

end TopologyByExample.Cardinals.Layers

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.LargePowerLayerSpaceBounds
section _Consolidated_002

/-!
# Chain conditions and covers of the layered space

Two compatible finite vectors of conditions give a point in both basic
open sets one layer later. For a cover, first choose one set at each
special label. At most κ points can remain in any one layer.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.Layers.Point

variable {κ μ : Cardinal.{0}}

variable {s : Scheme κ μ}

/-- A vector extending the tests in a given layer gives a point of every
basic open set of that intensity whose conditions it extends. -/
theorem next_layer (t : List ℕ) (n : ℕ) (f : Fin (t.length + 1) → s.P) :
    ∃ y : Point s, ∀ x : Point s, x.tag = t →
      (∀ i : Fin (t.length + 1), x.condition n i ≤ f i) → y ∈ x.basic n := by
  obtain ⟨a, ha⟩ := record_surjective s (List.ofFn f)
  let y : Point s := ⟨t ++ [n], .inl a⟩
  refine ⟨y, ?_⟩
  rintro ⟨u, b⟩ rfl h
  change ∀ i : Fin (u.length + 1), (Point.mk u b : Point s).condition n i ≤ f i at h
  refine ⟨0, by simp [level, y], ?_, ?_, ?_⟩
  · intro i hi
    change i < u.length at hi
    simp [intensity, y, List.getElem?_append_left hi, List.getElem?_eq_getElem hi]
  · simp [intensity, y, level]
  · intro i hi
    change i ≤ u.length at hi
    have hy : i < y.level := by simpa [level, y] using hi
    have he : y.condition 0 i = f ⟨i, Nat.lt_succ_of_le hi⟩ := by
      rw [condition, ite_eq_left hy]
      change (record s a)[i]?.getD s.bot = _
      rw [ha, List.getElem?_eq_getElem (by simpa using hi), List.getElem_ofFn]
      rfl
    rw [he]
    exact h ⟨i, Nat.lt_succ_of_le hi⟩

private theorem bound_cells {I : Type} (t : List ℕ) (n : ℕ) (x : I → Point s)
    (ht : ∀ i, (x i).tag = t)
    (hd : ∀ i j, (∃ y, y ∈ (x i).basic n ∧ y ∈ (x j).basic n) → i = j) : #I ≤ κ := by
  let F (i : I) (a : Fin (t.length + 1)) := (x i).condition n a
  have he (i j : I) (h : ∀ a, ∃ p, F i a ≤ p ∧ F j a ≤ p) : i = j := by
    choose f hf hg using h
    obtain ⟨y, hy⟩ := next_layer t n f
    exact hd i j ⟨y, hy _ (ht i) hf, hy _ (ht j) hg⟩
  have hi : Injective F := by
    intro i j hij
    exact he i j fun a ↦ ⟨F j a, (congrFun hij a).le, le_rfl⟩
  rw [← mk_range_eq F hi]
  by_contra! h
  obtain ⟨_, ⟨i, rfl⟩, _, ⟨j, rfl⟩, hne, hj⟩ := s.merge _ h
  exact hne (congrArg F (he i j hj))

theorem cellularity_le (s : Scheme κ μ) : cellularity (Point s) ≤ κ := by
  rw [cellularity_le_iff s.countable_le]
  intro U ho hd
  have hv (u : U) : ∃ x : Point s, ∃ n, x.basic n ⊆ u.val := by
    obtain ⟨x, hx⟩ := (ho _ u.property).2
    exact ⟨x, open_iff.mp (ho _ u.property).1 x hx⟩
  choose x n h using hv
  let f (u : U) := ((x u).tag, n u)
  refine (mk_le_mk_mul_of_mk_preimage_le (c := κ) f ?_).trans
    ((mul_le_mul' (mk_le_aleph0.trans s.countable_le) le_rfl).trans_eq
      (Cardinal.mul_eq_self s.countable_le))
  rintro ⟨t, k⟩
  let I := ↥(f ⁻¹' {(t, k)})
  have hf (u : I) : f u.val = (t, k) := u.property
  apply bound_cells t k (fun u : I ↦ x u.val) (fun u ↦ congrArg Prod.fst (hf u))
  rintro u v ⟨y, hy, hz⟩
  by_contra hne
  have hsub (w : I) : (x w.val).basic k ⊆ w.val.val := by
    have he : n w.val = k := congrArg Prod.snd (hf w)
    exact (basic_mono _ he.le).trans (h w.val)
  have hdisj := hd u.val.property v.val.property
    (fun he ↦ hne (Subtype.ext (Subtype.ext he)))
  exact Set.disjoint_left.mp hdisj (hsub u hy) (hsub v hz)

theorem captured {t : List ℕ} {b : s.S} {a : s.A} {n m : ℕ}
    (h : s.test (.inr b) n ≤ s.test (.inl a) m) :
    (⟨t, .inl a⟩ : Point s) ∈ basic (⟨t, .inr b⟩ : Point s) n := by
  let k := max n m
  refine ⟨k, le_rfl, fun i hi ↦ ?_, ?_, ?_⟩
  · simp [intensity, List.getElem?_eq_getElem (show i < t.length from hi)]
  · simp [intensity, level, k]
  · intro i hi
    change i ≤ t.length at hi
    rcases hi.eq_or_lt with rfl | hl
    · simpa [condition, level] using h.trans (s.mono _ (le_max_right n m))
    · simpa [condition, level, hl] using s.least ((record s a)[i]?.getD s.bot)

theorem lindelofDegree_le (s : Scheme κ μ) : lindelofDegree (Point s) ≤ κ := by
  rw [lindelofDegree_le_iff s.countable_le]
  intro U ho hcov
  have hp (p : Point s) : ∃ u ∈ U, p ∈ u := mem_sUnion.mp (hcov.symm ▸ mem_univ _)
  choose u hu hm using hp
  let v (p : List ℕ × s.S) := u ⟨p.1, .inr p.2⟩
  let R (t : List ℕ) : Set s.A :=
    {a | ∀ b : s.S, (⟨t, .inl a⟩ : Point s) ∉ v (t, b)}
  have hr (t : List ℕ) : #(R t) ≤ κ := by
    by_contra! hi
    obtain ⟨b, hb⟩ := s.capture _ hi
    obtain ⟨n, hn⟩ := open_iff.mp (ho _ (hu _)) _ (hm (⟨t, .inr b⟩ : Point s))
    obtain ⟨a, ha, m, he⟩ := hb n
    exact ha b (hn (captured he))
  let w (p : Σ t, R t) := u ⟨p.1, .inl p.2.val⟩
  refine ⟨range v ∪ range w, union_subset (range_subset_iff.mpr fun _ ↦ hu _)
    (range_subset_iff.mpr fun _ ↦ hu _), ?_, ?_⟩
  · have hv : #(List ℕ × s.S) ≤ κ := by
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' (mk_le_aleph0.trans s.countable_le) s.mk_S).trans_eq
        (Cardinal.mul_eq_self s.countable_le)
    have hw : #(Σ t, R t) ≤ κ := by
      rw [mk_sigma]
      exact (sum_le_mk_mul_iSup _).trans (Cardinal.mul_le_of_le s.countable_le
        (mk_le_aleph0.trans s.countable_le) (ciSup_le' hr))
    exact (mk_union_le _ _).trans ((add_le_add (mk_range_le.trans hv)
      (mk_range_le.trans hw)).trans_eq (Cardinal.add_eq_self s.countable_le))
  · refine eq_univ_of_forall ?_
    rintro ⟨t, a | b⟩
    · by_cases ha : a ∈ R t
      · exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self (⟨t, a, ha⟩ : Σ t, R t)), hm _⟩
      obtain ⟨b, hb⟩ := not_forall.mp ha
      exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self (t, b)), not_not.mp hb⟩
    exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self (t, b)), hm _⟩

end TopologyByExample.Cardinals.Layers.Point

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.LargePowerLayerSpaceRank
section _Consolidated_003

/-!
# The order of the layered first-countable space

The number of points forces the density by the bound on the cardinality
of first-countable Hausdorff spaces. A discrete summand fixes both
cellularity and Lindelöf degree without increasing density or character.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.Cardinals.Layers

variable {κ μ : Cardinal.{0}}

namespace Point

theorem mk_point (s : Scheme κ μ) : #(Point s) = μ := by
  have h := s.countable_le.trans s.le
  have e : Point s ≃ List ℕ × (s.A ⊕ s.S) :=
    ⟨fun x ↦ (x.tag, x.label), fun x ↦ ⟨x.1, x.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  apply le_antisymm
  · rw [mk_congr e, mk_prod, mk_sum, lift_id, lift_id, lift_id, lift_id, s.mk_A]
    exact Cardinal.mul_le_of_le h (mk_le_aleph0.trans h)
      ((add_le_add le_rfl (s.mk_S.trans s.le)).trans_eq (Cardinal.add_eq_self h))
  refine s.mk_A.ge.trans ?_
  exact mk_le_of_injective (f := fun a : s.A ↦ (⟨[], .inl a⟩ : Point s))
    fun _ _ he ↦ Sum.inl.inj (congrArg label he)

instance (s : Scheme κ μ) : Infinite (Point s) :=
  aleph0_le_mk_iff.mp (by rw [mk_point]; exact s.countable_le.trans s.le)

theorem card_eq (s : Scheme κ μ) : card (Point s) = μ :=
  (card_eq_mk _).trans (mk_point s)

theorem density_eq (s : Scheme 𝔠 (Order.succ 𝔠)) :
    density (Point s) = Order.succ 𝔠 := by
  refine le_antisymm ((density_le_card _).trans_eq (card_eq s)) (Order.succ_le_of_lt ?_)
  by_contra! h
  have hc := card_le_density_pow_character (Point s)
  rw [card_eq, character_eq] at hc
  exact (Order.lt_succ (𝔠 : Cardinal.{0})).not_ge
    (hc.trans ((power_le_power_right h).trans_eq continuum_power_aleph0))

theorem weight_eq (s : Scheme κ μ) (hd : density (Point s) = μ) : weight (Point s) = μ := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    (hd.ge.trans (density_le_weight _))
  rw [card_eq, character_eq, max_eq_left (s.countable_le.trans s.le)]

end Point

/-- The six values of the layered space with a discrete summand. -/
theorem vec (s : Scheme κ μ) (hd : density (Point s) = μ) :
    classicSixVec (Point s ⊕ DiscreteCard κ) =
      ![κ, μ, μ, κ, ℵ₀, μ] := by
  have := DiscreteCard.infinite s.countable_le
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, Point.cellularity_le, hd,
    Point.weight_eq s hd, Point.lindelofDegree_le, Point.character_eq, Point.card_eq,
    DiscreteCard.cellularity_eq s.countable_le, DiscreteCard.density_eq s.countable_le,
    DiscreteCard.weight_eq s.countable_le, DiscreteCard.lindelofDegree_eq s.countable_le,
    DiscreteCard.character_eq, DiscreteCard.card_eq s.countable_le, s.le]

end TopologyByExample.Cardinals.Layers

namespace TopologyByExample.Cardinals.BranchTests

open Layers

/-- A scheme suffices for a first-countable realisation of the last GCH order. -/
theorem rank_of_scheme (s : Scheme 𝔠 (Order.succ 𝔠)) : Coverage.Realised Coverage.smallDegree := by
  have := DiscreteCard.infinite (aleph0_le_continuum : ℵ₀ ≤ (𝔠 : Cardinal.{0}))
  refine ⟨Point s ⊕ DiscreteCard 𝔠, inferInstance, inferInstance, inferInstance, ?_⟩
  have he : classicEightVec (Point s ⊕ DiscreteCard 𝔠) = fun i ↦
      succChain ((![0, 1, 1, 2, 2, 1, 0, 2] : Fin 8 → ℕ) i) := by
    funext i
    fin_cases i
    · rfl
    · rfl
    · exact congrFun (vec s (Point.density_eq s)) 0
    · exact congrFun (vec s (Point.density_eq s)) 1
    · exact congrFun (vec s (Point.density_eq s)) 2
    · exact congrFun (vec s (Point.density_eq s)) 3
    · exact congrFun (vec s (Point.density_eq s)) 4
    · exact congrFun (vec s (Point.density_eq s)) 5
  rw [he, denseRank8_comp_strictMono succChain_strictMono]
  rfl

assert_standard_axioms rank_of_scheme

end TopologyByExample.Cardinals.BranchTests

end
end _Consolidated_003
