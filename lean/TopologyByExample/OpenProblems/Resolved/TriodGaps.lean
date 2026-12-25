/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GenericColourings
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.Sequences

/-!
# Gaps in spaces which are cleavable over the triod

A gap is a continuum with finitely many end-points and with arcs which leave it at the end-points.
We colour the gap, except for its end-points, with one colour, and the end-points and a set whose
closure contains a point of the gap with the other colour, and consider a map to the triod which
respects a generic extension of this colouring. The arcs and the set provide exits of the image of
the gap. Counting the exits we show that there are no two disjoint gaps with three exits, and no gap
with four exits.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TriodCleavable

variable {X : Type}

/-- A continuum with end-points and with continua which leave it at the end-points. -/
structure Gap (X : Type) [TopologicalSpace X] (n : ℕ) where
  /-- The continuum. -/
  Y : Set X
  /-- The end-points. -/
  y : Fin n → X
  /-- The continua which leave at the end-points. -/
  A : Fin n → Set X
  /-- An inner point. -/
  b : X
  /-- The continuum is compact. -/
  compact : IsCompact Y
  /-- The continuum is connected. -/
  conn : IsPreconnected Y
  /-- The leaving continua are connected. -/
  connA : ∀ j, IsPreconnected (A j)
  /-- The end-points belong to the continuum. -/
  memY : ∀ j, y j ∈ Y
  /-- The end-points belong to the leaving continua. -/
  memA : ∀ j, y j ∈ A j
  /-- There are no other common points. -/
  inter : ∀ j, ∀ x ∈ A j, x ∈ Y → x = y j
  /-- The leaving continua are disjoint. -/
  disj : ∀ j k, j ≠ k → Disjoint (A j) (A k)
  /-- The leaving continua are not trivial. -/
  nontriv : ∀ j, (A j).Nontrivial
  /-- The inner point belongs to the continuum. -/
  memb : b ∈ Y
  /-- The inner point is not an end-point. -/
  neb : ∀ j, b ≠ y j

/-- The union of all the sets which belong to a gap. -/
def Gap.support [TopologicalSpace X] {n : ℕ} (G : Gap X n) : Set X := G.Y ∪ ⋃ j, G.A j

/-- There are at least three ways to leave the gap. -/
def Gap.Branched [TopologicalSpace X] {n : ℕ} (G : Gap X n) (P : Set X) : Prop :=
  3 ≤ n ∨ 2 ≤ n ∧ G.b ∈ closure P

/-- The colouring `S` of `Z` is as required for the gap `G` and the set `P`. -/
structure Gap.Coloured [TopologicalSpace X] {n : ℕ} (G : Gap X n) (P S Z : Set X) : Prop where
  /-- The colours of the points of the continuum. -/
  gap : ∀ x ∈ G.Y, x ∈ S ↔ ∃ j, x = G.y j
  /-- The colouring is prescribed on the continuum. -/
  sub : G.Y ⊆ Z
  /-- The colouring is not prescribed on the leaving continua. -/
  free : ∀ j, ∀ x ∈ G.A j, x ≠ G.y j → x ∉ Z
  /-- The colours of the points of `P`. -/
  left : P ⊆ S
  /-- The set `P` is disjoint from the continuum. -/
  disj : Disjoint P G.Y

variable [MetricSpace X] {n : ℕ} {G : Gap X n} {f : X → Tri} {P S Z : Set X}

theorem small_disjoint (hf : Generic f S Z) {J J' : Set X} (hJ : ∀ x ∈ J, x ∉ Z)
    (hJ' : ∀ x ∈ J', x ∉ Z) (hd : Disjoint J J') : Small (f '' J ∩ f '' J') := by
  refine hf.doubled.mono ?_
  rintro _ ⟨⟨x, hx, rfl⟩, ⟨x', hx', h⟩⟩
  exact ⟨x, x', hJ x hx, hJ' x' hx', fun h1 ↦ hd.le_bot ⟨hx, h1 ▸ hx'⟩, rfl, h⟩

theorem small_gap (hf : Generic f S Z) (hG : G.Coloured P S Z) {J : Set X} (hJ : ∀ x ∈ J, x ∉ Z) :
    Small (f '' J ∩ f '' G.Y) := by
  obtain ⟨F, hF, hF0, hFU, -⟩ := (finite_range G.y).isClosed.isOpen_compl.exists_iUnion_isClosed
  have h1 : Small (⋃ m, (f ⁻¹' (f '' (G.Y ∩ F m)) \ Z)) := by
    refine Small.iUnion fun m ↦ hf.closed _
      (((G.compact.inter_right (hF m)).image hf.cont).isClosed.preimage hf.cont) (.inr ?_)
    rw [Set.disjoint_left]
    rintro x ⟨x', hx', h⟩ hxS
    obtain ⟨j, hj⟩ := (hG.gap x' hx'.1).1 (hf.cleave x x' h.symm hxS)
    exact hF0 m hx'.2 ⟨j, hj.symm⟩
  refine ((h1.image f).union (small_of_finite (finite_range fun j ↦ f (G.y j)))).mono ?_
  rintro _ ⟨⟨x, hx, rfl⟩, ⟨x', hx', h⟩⟩
  by_cases hj : ∃ j, G.y j = x'
  · obtain ⟨j, rfl⟩ := hj
    exact .inr ⟨j, h⟩
  · have h2 : x' ∈ ⋃ m, F m := hFU ▸ hj
    obtain ⟨m, hm⟩ := mem_iUnion.1 h2
    exact .inl ⟨x, mem_iUnion.2 ⟨m, ⟨x', ⟨hx', hm⟩, h⟩, hJ x hx⟩, rfl⟩

omit [MetricSpace X] in
theorem image_diff_subset (f : X → Tri) (A : Set X) (y : X) :
    f '' A \ {f y} ⊆ f '' (A \ {y}) := by
  rintro _ ⟨⟨x, hx, rfl⟩, h⟩
  exact ⟨x, ⟨hx, fun h' ↦ h (congrArg f h')⟩, rfl⟩

theorem exists_exit_arc (hf : Generic f S Z) (hG : G.Coloured P S Z) (j : Fin n) :
    ∃ e, Tri.Exit (f '' G.Y) e (f (G.y j)) ∧ Tri.Leaves (f '' G.A j) e (f (G.y j)) := by
  have hJ : ∀ x ∈ G.A j \ {G.y j}, x ∉ Z := fun x hx ↦ hG.free j x hx.1 hx.2
  have hA := (G.connA j).image f hf.cont.continuousOn
  have hN := G.conn.image f hf.cont.continuousOn
  have h1 : (f '' G.A j ∩ f '' G.Y).Subsingleton := by
    refine Tri.inter_subsingleton hA hN (((small_gap hf hG hJ).union
      (small_of_finite (finite_singleton (f (G.y j))))).mono ?_)
    rintro w ⟨hw, hw'⟩
    by_cases h : w = f (G.y j)
    · exact .inr h
    · exact .inl ⟨image_diff_subset f _ _ ⟨hw, h⟩, hw'⟩
  obtain ⟨a, ha, hay⟩ : ∃ a ∈ G.A j, f a ≠ f (G.y j) := by
    by_contra! hc
    have h2 : Small (G.A j) := by
      refine ((hf.closed (f ⁻¹' {f (G.y j)}) (isClosed_singleton.preimage hf.cont) ?_).union
        (small_of_finite (finite_singleton (G.y j)))).mono fun x hx ↦ ?_
      · by_cases h : G.y j ∈ S
        · exact .inl fun x hx ↦ hf.cleave _ _ (Eq.symm hx) h
        · exact .inr (Set.disjoint_left.2 fun x hx hxS ↦ h (hf.cleave _ _ hx hxS))
      · by_cases h : x = G.y j
        · exact .inr h
        · exact .inl ⟨hc x hx, hJ x ⟨hx, h⟩⟩
    exact (not_subsingleton_iff.2 (G.nontriv j)) (subsingleton_of_small (G.connA j) h2)
  have hy1 : f (G.y j) ∈ f '' G.A j := ⟨_, G.memA j, rfl⟩
  have hy2 : f (G.y j) ∈ f '' G.Y := ⟨_, G.memY j, rfl⟩
  exact Tri.exists_exit_of_inter hA hN hy1 hy2 ⟨a, ha, rfl⟩ hay
    fun w hw hw' ↦ h1 ⟨hw, hw'⟩ ⟨hy1, hy2⟩

theorem ne_image (hf : Generic f S Z) (hG : G.Coloured P S Z) (j : Fin n) :
    f G.b ≠ f (G.y j) := by
  intro h
  obtain ⟨k, hk⟩ := (hG.gap _ G.memb).1
    (hf.cleave _ _ h.symm ((hG.gap _ (G.memY j)).2 ⟨j, rfl⟩))
  exact G.neb k hk

theorem exists_exit_seq (hf : Generic f S Z) (hG : G.Coloured P S Z) (hb : G.b ∈ closure P) :
    ∃ e, Tri.Exit (f '' G.Y) e (f G.b) := by
  obtain ⟨p, hp, hpb⟩ := mem_closure_iff_seq_limit.1 hb
  have h1 : Tendsto (fun m ↦ f (p m)) atTop (𝓝 (f G.b)) := (hf.cont.tendsto _).comp hpb
  refine Tri.exists_exit_of_tendsto (G.conn.image f hf.cont.continuousOn) ⟨_, G.memb, rfl⟩ h1 ?_
  have h2 : (range fun j ↦ f (G.y j))ᶜ ∈ 𝓝 (f G.b) := by
    refine (finite_range _).isClosed.isOpen_compl.mem_nhds ?_
    rintro ⟨j, hj⟩
    exact ne_image hf hG j hj.symm
  filter_upwards [h1.eventually h2] with m hm
  rintro ⟨x, hx, hxp⟩
  obtain ⟨j, rfl⟩ := (hG.gap x hx).1 (hf.cleave _ _ hxp.symm (hG.left (hp m)))
  exact hm ⟨j, hxp⟩

/-- There is an exit in each leg, and arcs leave through all exits but one. -/
def ThreeExits (N : Set Tri) (A : Fin n → Set Tri) (v : Fin n → Tri) : Prop :=
  ∃ (w : Fin 3 → Tri) (k : Fin 3), (∀ i, w i ∈ N ∧ Tri.Exit N (true, i) (w i)) ∧
    ∀ i, i ≠ k → ∃ j, v j = w i ∧ Tri.Leaves (A j) (true, i) (w i)

theorem exits_injective (hf : Generic f S Z) (hG : G.Coloured P S Z) {e : Fin n → Bool × Fin 3}
    (he : ∀ j, Tri.Exit (f '' G.Y) (e j) (f (G.y j)) ∧
      Tri.Leaves (f '' G.A j) (e j) (f (G.y j))) : Function.Injective e := by
  intro j k hjk
  by_contra hne
  have h1 := (he k).1
  have h2 := (he k).2
  rw [← hjk] at h1 h2
  have h3 : f (G.y k) = f (G.y j) := h1.eq (he j).1 (mem_image_of_mem f (G.memY k))
    (mem_image_of_mem f (G.memY j))
  rw [h3] at h2
  refine (he j).2.not_small h2 ((small_disjoint hf (J := G.A j \ {G.y j})
    (J' := G.A k \ {G.y k}) (fun x hx ↦ hG.free j x hx.1 hx.2) (fun x hx ↦ hG.free k x hx.1 hx.2)
    ((G.disj j k hne).mono sdiff_subset sdiff_subset)).mono ?_)
  rintro w ⟨⟨hw, hw'⟩, hwv⟩
  exact ⟨image_diff_subset f _ _ ⟨hw, hwv⟩, image_diff_subset f _ _ ⟨hw', h3 ▸ hwv⟩⟩

theorem threeExits (hf : Generic f S Z) (hG : G.Coloured P S Z) (hP : G.Branched P) :
    ThreeExits (f '' G.Y) (fun j ↦ f '' G.A j) (fun j ↦ f (G.y j)) := by
  choose e he using exists_exit_arc hf hG
  have hinj := exits_injective hf hG he
  rcases hP with hn | ⟨hn, hb⟩
  · obtain ⟨h1, h2⟩ := Tri.all_out (κ := Fin n) (by rwa [Fintype.card_fin]) hinj
      (y := fun j ↦ f (G.y j)) (fun j ↦ mem_image_of_mem f (G.memY j)) fun j ↦ (he j).1
    choose c hc using h2.2
    have hc' : ∀ i, e (c i) = (true, i) := fun i ↦ Prod.ext (h1 _) (hc i)
    refine ⟨fun i ↦ f (G.y (c i)), 0, fun i ↦ ⟨⟨_, G.memY _, rfl⟩, ?_⟩, fun i _ ↦ ⟨c i, rfl, ?_⟩⟩
    · exact hc' i ▸ (he (c i)).1
    · exact hc' i ▸ (he (c i)).2
  · obtain ⟨e₀, he₀⟩ := exists_exit_seq hf hG hb
    let E : Option (Fin n) → Bool × Fin 3 := fun o ↦ o.elim e₀ e
    let v : Option (Fin n) → Tri := fun o ↦ o.elim (f G.b) fun j ↦ f (G.y j)
    have hv : ∀ o, v o ∈ f '' G.Y := by
      rintro (_ | j)
      · exact ⟨_, G.memb, rfl⟩
      · exact ⟨_, G.memY j, rfl⟩
    have hE : ∀ o, Tri.Exit (f '' G.Y) (E o) (v o) := by
      rintro (_ | j)
      · exact he₀
      · exact (he j).1
    have h0 : ∀ j, e₀ ≠ e j := by
      rintro j rfl
      exact ne_image hf hG j (he₀.eq (he j).1 (hv none) (hv (some j)))
    have hEinj : Function.Injective E := by
      rintro (_ | j) (_ | k) h
      · rfl
      · exact (h0 k h).elim
      · exact (h0 j h.symm).elim
      · exact congrArg some (hinj h)
    obtain ⟨h1, h2⟩ := Tri.all_out (κ := Option (Fin n))
      (by rw [Fintype.card_option, Fintype.card_fin]; omega) hEinj hv hE
    choose c hc using h2.2
    have hc' : ∀ i, E (c i) = (true, i) := fun i ↦ Prod.ext (h1 _) (hc i)
    refine ⟨fun i ↦ v (c i), e₀.2, fun i ↦ ⟨hv _, hc' i ▸ hE (c i)⟩, fun i hi ↦ ?_⟩
    change ∃ j, f (G.y j) = v (c i) ∧ Tri.Leaves (f '' G.A j) (true, i) (v (c i))
    rcases hci : c i with _ | j
    · have := hc i
      rw [hci] at this
      exact (hi this.symm).elim
    · have h3 := hc' i
      rw [hci] at h3
      refine ⟨j, rfl, ?_⟩
      rw [← h3]
      exact (he j).2

theorem card_eq_two (hf : Generic f S Z) (hG : G.Coloured P S Z) (hn : 2 ≤ n)
    (hb : G.b ∈ closure P) : n = 2 := by
  choose e he using exists_exit_arc hf hG
  have hinj := exits_injective hf hG he
  obtain ⟨e₀, he₀⟩ := exists_exit_seq hf hG hb
  let E : Option (Fin n) → Bool × Fin 3 := fun o ↦ o.elim e₀ e
  let v : Option (Fin n) → Tri := fun o ↦ o.elim (f G.b) fun j ↦ f (G.y j)
  have hv : ∀ o, v o ∈ f '' G.Y := by
    rintro (_ | j)
    · exact ⟨_, G.memb, rfl⟩
    · exact ⟨_, G.memY j, rfl⟩
  have hE : ∀ o, Tri.Exit (f '' G.Y) (E o) (v o) := by
    rintro (_ | j)
    · exact he₀
    · exact (he j).1
  have h0 : ∀ j, e₀ ≠ e j := by
    rintro j rfl
    exact ne_image hf hG j (he₀.eq (he j).1 (hv none) (hv (some j)))
  have hEinj : Function.Injective E := by
    rintro (_ | j) (_ | k) h
    · rfl
    · exact (h0 k h).elim
    · exact (h0 j h.symm).elim
    · exact congrArg some (hinj h)
  have h1 := (Tri.all_out (κ := Option (Fin n))
    (by rw [Fintype.card_option, Fintype.card_fin]; omega) hEinj hv hE).2
  have h2 := Fintype.card_of_bijective h1
  rw [Fintype.card_option, Fintype.card_fin, Fintype.card_fin] at h2
  omega

theorem false_of_threeExits {n' : ℕ} {G' : Gap X n'} (hf : Generic f S Z)
    (hG : G.Coloured P S Z) (hG' : G'.Coloured P S Z) (hd : Disjoint G.support G'.support)
    (h : ThreeExits (f '' G.Y) (fun j ↦ f '' G.A j) (fun j ↦ f (G.y j)))
    (h' : ThreeExits (f '' G'.Y) (fun j ↦ f '' G'.A j) (fun j ↦ f (G'.y j))) : False := by
  obtain ⟨w, k, hw, hA⟩ := h
  obtain ⟨w', k', hw', hA'⟩ := h'
  obtain ⟨i, hik, hik'⟩ : ∃ i : Fin 3, i ≠ k ∧ i ≠ k' := by
    exact (by decide : ∀ k k' : Fin 3, ∃ i : Fin 3, i ≠ k ∧ i ≠ k') k k'
  obtain ⟨j, hj, hjA⟩ := hA i hik
  obtain ⟨l, hl, hlA⟩ := hA' i hik'
  obtain ⟨i', hi'⟩ : ∃ i' : Fin 3, i ≠ i' := by
    exact (by decide : ∀ i : Fin 3, ∃ i' : Fin 3, i ≠ i') i
  have hN := G.conn.image f hf.cont.continuousOn
  have hN' := G'.conn.image f hf.cont.continuousOn
  have hJ : ∀ x ∈ G.A j \ {G.y j}, x ∉ Z := fun x hx ↦ hG.free j x hx.1 hx.2
  have hJ' : ∀ x ∈ G'.A l \ {G'.y l}, x ∉ Z := fun x hx ↦ hG'.free l x hx.1 hx.2
  replace hj : f (G.y j) = w i := hj
  replace hl : f (G'.y l) = w' i := hl
  rcases lt_trichotomy ((w i).val i) ((w' i).val i) with h1 | h1 | h1
  · refine hjA.not_small_inter hN' (hw' i').1 (hw' i).1
      (((hw' i').2.1 i hi').le.trans (Tri.nonneg _ _)) h1 ((small_gap hf hG' hJ).mono ?_)
    rintro u ⟨⟨hu, hu'⟩, huv⟩
    exact ⟨image_diff_subset f _ _ ⟨hu, hj.symm ▸ huv⟩, hu'⟩
  · have h2 : w i = w' i := by
      refine Subtype.ext (funext fun m ↦ ?_)
      by_cases hm : m = i
      · rw [hm, h1]
      · rw [(hw i).2.1 m hm, (hw' i).2.1 m hm]
    rw [← h2] at hlA hl
    refine hjA.not_small hlA ((small_disjoint hf hJ hJ' (hd.mono ?_ ?_)).mono ?_)
    · exact fun x hx ↦ .inr (mem_iUnion.2 ⟨j, hx.1⟩)
    · exact fun x hx ↦ .inr (mem_iUnion.2 ⟨l, hx.1⟩)
    · rintro u ⟨⟨hu, hu'⟩, huv⟩
      exact ⟨image_diff_subset f _ _ ⟨hu, hj.symm ▸ huv⟩,
        image_diff_subset f _ _ ⟨hu', hl.symm ▸ huv⟩⟩
  · refine hlA.not_small_inter hN (hw i').1 (hw i).1
      (((hw i').2.1 i hi').le.trans (Tri.nonneg _ _)) h1 ((small_gap hf hG hJ').mono ?_)
    rintro u ⟨⟨hu, hu'⟩, huv⟩
    exact ⟨image_diff_subset f _ _ ⟨hu, hl.symm ▸ huv⟩, hu'⟩

variable [CompactSpace X]

/-- There are no two disjoint gaps with three exits. -/
theorem no_two_gaps (h : IsCleavableOver X Tri) {n n' : ℕ} (G : Gap X n) (G' : Gap X n')
    (P : Set X) (hP : Disjoint P G.support) (hP' : Disjoint P G'.support)
    (hd : Disjoint G.support G'.support) (hb : G.Branched P) (hb' : G'.Branched P) : False := by
  have key : ∀ {m m' : ℕ} (H : Gap X m) (H' : Gap X m') (S : Set X), Disjoint P H.support →
      Disjoint H.support H'.support →
      S ∩ (H.Y ∪ H'.Y ∪ P) = range H.y ∪ range H'.y ∪ P →
      H.Coloured P S (H.Y ∪ H'.Y ∪ P) := by
    intro m m' H H' S h1 h2 h3
    refine ⟨fun x hx ↦ ⟨fun hxS ↦ ?_, ?_⟩, fun x hx ↦ .inl (.inl hx), fun j x hx hxy ↦ ?_,
      fun x hx ↦ ?_, h1.mono_right subset_union_left⟩
    · have h4 : x ∈ range H.y ∪ range H'.y ∪ P := h3 ▸ ⟨hxS, .inl (.inl hx)⟩
      rcases h4 with (⟨j, hj⟩ | ⟨j, hj⟩) | h4
      · exact ⟨j, hj.symm⟩
      · exact (h2.le_bot ⟨.inl hx, .inl (hj ▸ H'.memY j)⟩).elim
      · exact (h1.le_bot ⟨h4, .inl hx⟩).elim
    · rintro ⟨j, rfl⟩
      have h4 : H.y j ∈ S ∩ (H.Y ∪ H'.Y ∪ P) := h3 ▸ .inl (.inl ⟨j, rfl⟩)
      exact h4.1
    · have hxA : x ∈ H.support := .inr (mem_iUnion.2 ⟨j, hx⟩)
      rintro ((h4 | h4) | h4)
      · exact hxy (H.inter j x hx h4)
      · exact h2.le_bot ⟨hxA, .inl h4⟩
      · exact h1.le_bot ⟨h4, hxA⟩
    · have h4 : x ∈ S ∩ (H.Y ∪ H'.Y ∪ P) := h3 ▸ .inr hx
      exact h4.1
  obtain ⟨f, S, hS, hf⟩ := exists_generic h (Z := G.Y ∪ G'.Y ∪ P)
    (S₀ := range G.y ∪ range G'.y ∪ P) (union_subset_union_left _ (union_subset_union
      (range_subset_iff.2 G.memY) (range_subset_iff.2 G'.memY)))
  have hG := key G G' S hP hd hS
  have hG' := key G' G S hP' hd.symm (by
    rw [union_comm G'.Y, union_comm (range G'.y)]
    exact hS)
  rw [union_comm G'.Y] at hG'
  exact false_of_threeExits hf hG hG' hd (threeExits hf hG hb) (threeExits hf hG' hb')

/-- There is no gap with four exits. -/
theorem not_mem_closure (h : IsCleavableOver X Tri) (G : Gap X 3) (P : Set X)
    (hP : Disjoint P G.support) : G.b ∉ closure P := by
  intro hb
  obtain ⟨f, S, hS, hf⟩ := exists_generic h (Z := G.Y ∪ P)
    (S₀ := range G.y ∪ P) (union_subset_union_left _ (range_subset_iff.2 G.memY))
  have hG : G.Coloured P S (G.Y ∪ P) := by
    refine ⟨fun x hx ↦ ⟨fun hxS ↦ ?_, ?_⟩, fun x hx ↦ .inl hx, fun j x hx hxy ↦ ?_,
      fun x hx ↦ ?_, hP.mono_right subset_union_left⟩
    · have h4 : x ∈ range G.y ∪ P := hS ▸ ⟨hxS, .inl hx⟩
      rcases h4 with ⟨j, hj⟩ | h4
      · exact ⟨j, hj.symm⟩
      · exact (hP.le_bot ⟨h4, .inl hx⟩).elim
    · rintro ⟨j, rfl⟩
      have h4 : G.y j ∈ S ∩ (G.Y ∪ P) := hS ▸ .inl ⟨j, rfl⟩
      exact h4.1
    · rintro (h4 | h4)
      · exact hxy (G.inter j x hx h4)
      · exact hP.le_bot ⟨h4, .inr (mem_iUnion.2 ⟨j, hx⟩)⟩
    · have h4 : x ∈ S ∩ (G.Y ∪ P) := hS ▸ .inr hx
      exact h4.1
  have := card_eq_two hf hG (by norm_num) hb
  omega

end TopologyByExample.OpenProblems.Resolved.TriodCleavable
