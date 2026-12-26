/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CHLine

/-!
# Two refinements of the real line with almost disjoint neighbourhoods

Under the continuum hypothesis there are two locally compact Hausdorff topologies on the real line,
finer than the usual one, such that all finite powers are hereditarily separable for both of them,
while every point `x` has a neighbourhood `U` for the first and a neighbourhood `V` for the second
topology with `U ∩ V = {x}`.

Both topologies come from the construction of Juhász, Kunen and Rudin, in the form used for the
refinement `Line`. The neighbourhoods of `x` for the two topologies are chosen at the same time:
they consist of `x` and a sequence of earlier neighbourhoods that converges to `x`, and as these are
closed in the real line and do not contain `x`, they can be chosen pairwise disjoint.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CHLine

/-- Recursion on a well-founded relation: if a good value exists whenever all earlier values are
good, and goodness depends only on earlier values, there is a function with good values. -/
theorem exists_wf_recursion {I X : Type*} [Nonempty X] {lt : I → I → Prop} (hwf : WellFounded lt)
    (P : I → (I → X) → X → Prop) (hP : ∀ i f g x, (∀ j, lt j i → f j = g j) → P i f x → P i g x)
    (h : ∀ i f, (∀ j, lt j i → P j f (f j)) → ∃ x, P i f x) : ∃ f : I → X, ∀ i, P i f (f i) := by
  classical
  let ext (i : I) (p : ∀ j, lt j i → X) : I → X := fun j ↦
    if hj : lt j i then p j hj else Classical.arbitrary X
  let Φ (i : I) (p : ∀ j, lt j i → X) : X :=
    if hx : ∃ x, P i (ext i p) x then hx.choose else Classical.arbitrary X
  let f : I → X := hwf.fix Φ
  have hf (i) : f i = Φ i fun j _ ↦ f j := hwf.fix_eq Φ i
  refine ⟨f, fun i ↦ ?_⟩
  induction i using hwf.induction with
  | h i ih =>
    have he (j) (hj : lt j i) : f j = ext i (fun j _ ↦ f j) j := by simp [ext, hj]
    have hx : ∃ x, P i (ext i fun j _ ↦ f j) x := by
      obtain ⟨x, hx⟩ := h i f ih
      exact ⟨x, hP i _ _ x he hx⟩
    have h1 : f i = hx.choose := by rw [hf]; exact dite_eq_left hx
    rw [h1]
    exact hP i _ _ _ (fun j hj ↦ (he j hj).symm) hx.choose_spec

/-- Every colour sees every colour. -/
def All (_ _ : ℕ) : Prop := True

/-- The properties of the two neighbourhood systems of a point, where `B` gives those of the smaller
points. -/
structure Twin (d : Data All) (B : ℝ → Bool → ℕ → Set ℝ) (x : ℝ) (b : Bool → ℕ → Set ℝ) :
    Prop where
  /-- the point is in its neighbourhoods -/
  self_mem : ∀ i n, x ∈ b i n
  /-- the neighbourhoods are small -/
  dist_lt : ∀ i n, ∀ y ∈ b i n, dist y x < 1 / ((n : ℝ) + 1)
  /-- the neighbourhoods decrease -/
  anti : ∀ i, Antitone (b i)
  /-- the neighbourhoods are closed in the real line -/
  closed : ∀ i n, IsClosed (b i n)
  /-- the neighbourhoods are open -/
  nbhd : ∀ i n, ∀ y ∈ b i n, y = x ∨ (d.lt y x ∧ ∃ m, B y i m ⊆ b i n)
  /-- the two systems are almost disjoint -/
  disj : ∀ y ∈ b false 0, y ∈ b true 0 → y = x
  /-- the neighbourhoods are compact -/
  cpt : ∀ i n m, ∃ F : Finset (ℝ × ℕ), (∀ p ∈ F, d.lt p.1 x) ∧
    b i n ⊆ b i m ∪ ⋃ p ∈ F, B p.1 i p.2
  /-- the neighbourhoods meet the given sets -/
  hit : ∀ i y, d.lt y x → ∀ (r₀ : Fin (d.en y).1) (W : Fin (d.en y).1 → Set ℝ),
    (∀ r, W r ∈ Used d.lt (fun z ↦ B z i) x) → (∀ v ∈ trace (d.en y).2 r₀ W, d.lt v x) →
    x ∈ closure (trace (d.en y).2 r₀ W) → ∀ n, ∃ v ∈ trace (d.en y).2 r₀ W, v ∈ b i n

theorem used_congr {lt : ℝ → ℝ → Prop} {B B' : ℝ → ℕ → Set ℝ} {x : ℝ}
    (h : ∀ z, lt z x → B z = B' z) : Used lt B x = Used lt B' x :=
  congrArg _ (iUnion₂_congr fun z hz ↦ by rw [h z hz])

theorem Twin.congr {d : Data All} {B B' : ℝ → Bool → ℕ → Set ℝ} {x : ℝ} {b : Bool → ℕ → Set ℝ}
    (h : ∀ y, d.lt y x → B y = B' y) (H : Twin d B x b) : Twin d B' x b where
  self_mem := H.self_mem
  dist_lt := H.dist_lt
  anti := H.anti
  closed := H.closed
  nbhd i n y hy := (H.nbhd i n y hy).imp_right fun ⟨h1, m, hm⟩ ↦ ⟨h1, m, by rwa [← h y h1]⟩
  disj := H.disj
  cpt i n m := by
    obtain ⟨F, hF, hs⟩ := H.cpt i n m
    refine ⟨F, hF, hs.trans (union_subset_union_right _ (iUnion₂_mono fun p hp ↦ ?_))⟩
    rw [h _ (hF p hp)]
  hit i y hy r₀ W hW := H.hit i y hy r₀ W fun r ↦ by
    rw [used_congr (B' := fun z ↦ B' z i) fun z hz ↦ congrFun (h z hz) i]
    exact hW r

/-- A sequence of closed sets that converges to a point, together with this point, is closed. -/
theorem isClosed_insert_iUnion {x : ℝ} {K : ℕ → Set ℝ} (hK : ∀ j, IsClosed (K j))
    (hs : ∀ j, ∀ y ∈ K j, dist y x < 1 / ((j : ℝ) + 1)) (J : Set ℕ) :
    IsClosed (insert x (⋃ j ∈ J, K j)) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro y hy
  have hd : 0 < dist y x := dist_pos.2 fun h ↦ hy (h ▸ mem_insert _ _)
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hd)
  have h1 : (⋃ j ∈ J ∩ Iio N, K j)ᶜ ∈ 𝓝 y := by
    refine (((finite_Iio N).inter_of_right J).isClosed_biUnion
      fun j _ ↦ hK j).isOpen_compl.mem_nhds fun h ↦ hy (Or.inr ?_)
    obtain ⟨j, hj, h2⟩ := mem_iUnion₂.1 h
    exact mem_iUnion₂.2 ⟨j, hj.1, h2⟩
  filter_upwards [h1, Metric.ball_mem_nhds y (half_pos hd)] with z hz1 hz2 hz
  rw [Metric.mem_ball, dist_comm] at hz2
  have h3 := dist_triangle y z x
  rcases hz with rfl | hz
  · rw [dist_self] at h3
    linarith
  · obtain ⟨j, hj, hz⟩ := mem_iUnion₂.1 hz
    rcases lt_or_ge j N with h | h
    · exact hz1 (mem_iUnion₂.2 ⟨j, ⟨hj, h⟩, hz⟩)
    · have := (hs j z hz).trans_le (Nat.one_div_le_one_div h)
      linarith

/-- Earlier neighbourhoods near `x` that are pairwise disjoint. -/
theorem exists_disjoint {d : Data All} {B : ℝ → Bool → ℕ → Set ℝ} {x : ℝ}
    (hB : ∀ y, d.lt y x → Twin d B y (B y)) (A : ℕ → Bool × Set ℝ)
    (hA : ∀ j, (∀ v ∈ (A j).2, d.lt v x) ∧ x ∈ closure (A j).2) :
    ∃ p : ℕ → ℝ × ℕ, (∀ j, (p j).1 ∈ (A j).2) ∧
      (∀ j, ∀ y ∈ B (p j).1 (A j).1 (p j).2, dist y x < 1 / ((j : ℝ) + 1)) ∧
      ∀ i j, i < j → Disjoint (B (p i).1 (A i).1 (p i).2) (B (p j).1 (A j).1 (p j).2) := by
  have := d.wo
  have irr : ¬ d.lt x x := irrefl x
  have htr {a b c : ℝ} (h1 : d.lt a b) (h2 : d.lt b c) : d.lt a c := _root_.trans h1 h2
  have step (j : ℕ) (C : {C : Set ℝ // IsClosed C ∧ x ∉ C}) : ∃ p : ℝ × ℕ, p.1 ∈ (A j).2 ∧
      (∀ y ∈ B p.1 (A j).1 p.2, dist y x < 1 / ((j : ℝ) + 1)) ∧
      Disjoint C.val (B p.1 (A j).1 p.2) ∧ IsClosed (B p.1 (A j).1 p.2) ∧
      x ∉ B p.1 (A j).1 p.2 := by
    obtain ⟨ε, hε, hεs⟩ := Metric.isOpen_iff.1 C.property.1.isOpen_compl x C.property.2
    have hδ : 0 < min ε (1 / ((j : ℝ) + 1)) := lt_min hε (by positivity)
    obtain ⟨e, he, hed⟩ := Metric.mem_closure_iff.1 (hA j).2 _ (half_pos hδ)
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (half_pos hδ)
    have hex := (hA j).1 e he
    have hT := hB e hex
    have h1 : ∀ y ∈ B e (A j).1 m, dist y x < min ε (1 / ((j : ℝ) + 1)) := fun y hy ↦ by
      have h2 := dist_triangle y e x
      have h3 := hT.dist_lt _ m y hy
      rw [dist_comm e x] at h2
      linarith
    refine ⟨(e, m), he, fun y hy ↦ (h1 y hy).trans_le (min_le_right _ _), ?_, hT.closed _ _, ?_⟩
    · exact disjoint_right.2 fun y hy ↦ hεs ((h1 y hy).trans_le (min_le_left _ _))
    · intro hx
      rcases hT.nbhd _ _ _ hx with h | ⟨h, -⟩
      · exact irr (h ▸ hex)
      · exact irr (htr h hex)
  choose P h1 h2 h3 h4 h5 using step
  let S : ℕ → {C : Set ℝ // IsClosed C ∧ x ∉ C} := fun j ↦ Nat.rec ⟨∅, isClosed_empty, id⟩
    (fun j C ↦ ⟨C.val ∪ B (P j C).1 (A j).1 (P j C).2, C.property.1.union (h4 j C),
      fun h ↦ h.elim C.property.2 (h5 j C)⟩) j
  have hS (j) : (S (j + 1)).val = (S j).val ∪ B (P j (S j)).1 (A j).1 (P j (S j)).2 := rfl
  have hm : Monotone fun j ↦ (S j).val :=
    monotone_nat_of_le_succ fun j ↦ (hS j).symm ▸ subset_union_left
  refine ⟨fun j ↦ P j (S j), fun j ↦ h1 _ _, fun j ↦ h2 _ _, fun i j hij ↦ ?_⟩
  refine (h3 j (S j)).mono_left (subset_trans ?_ (hm (Nat.succ_le_of_lt hij)))
  change _ ⊆ (S (i + 1)).val
  rw [hS]
  exact subset_union_right

theorem exists_twin_step {d : Data All} {B : ℝ → Bool → ℕ → Set ℝ} {x : ℝ}
    (hB : ∀ y, d.lt y x → Twin d B y (B y)) : ∃ b, Twin d B x b := by
  have := d.wo
  have htr {a b c : ℝ} (h1 : d.lt a b) (h2 : d.lt b c) : d.lt a c := _root_.trans h1 h2
  let 𝒯 : Set (Bool × Set ℝ) := {t | (∃ y, d.lt y x ∧ ∃ (r₀ : Fin (d.en y).1)
    (W : Fin (d.en y).1 → Set ℝ), (∀ r, W r ∈ Used d.lt (fun z ↦ B z t.1) x) ∧
      trace (d.en y).2 r₀ W = t.2) ∧ (∀ v ∈ t.2, d.lt v x) ∧ x ∈ closure t.2}
  have hU (i : Bool) : (Used d.lt (fun z ↦ B z i) x).Countable :=
    ((countable_singleton _).union (countable_range _)).union
      ((d.countable_lt x).biUnion fun _ _ ↦ countable_range _)
  have h𝒯 : 𝒯.Countable := by
    have h1 : (⋃ i : Bool, ⋃ y ∈ {y | d.lt y x}, ⋃ r₀ : Fin (d.en y).1,
        (fun W ↦ (i, trace (d.en y).2 r₀ W)) ''
          {W | ∀ r, W r ∈ Used d.lt (fun z ↦ B z i) x}).Countable :=
      countable_iUnion fun i ↦ (d.countable_lt x).biUnion fun y _ ↦ countable_iUnion fun r₀ ↦
        (countable_pi fun _ ↦ hU i).image _
    refine h1.mono ?_
    rintro ⟨i, D⟩ ⟨⟨y, hy, r₀, W, hW, hD⟩, -⟩
    exact mem_iUnion.2 ⟨i, mem_iUnion₂.2 ⟨y, hy, mem_iUnion.2 ⟨r₀, W, hW, Prod.ext rfl hD⟩⟩⟩
  rcases 𝒯.eq_empty_or_nonempty with h0 | h0
  · refine ⟨fun _ _ ↦ {x}, ⟨fun _ _ ↦ rfl, ?_, fun _ _ _ _ ↦ le_rfl, fun _ _ ↦ isClosed_singleton,
      fun _ _ _ hy ↦ Or.inl hy, fun _ h _ ↦ h, fun _ _ _ ↦ ⟨∅, by simp⟩, ?_⟩⟩
    · rintro i n _ rfl
      rw [dist_self]
      positivity
    · intro i y hy r₀ W hW h1 h2
      have : (i, trace (d.en y).2 r₀ W) ∈ 𝒯 := ⟨⟨y, hy, r₀, W, hW, rfl⟩, h1, h2⟩
      rw [h0] at this
      exact this.elim
  obtain ⟨A₀, hA₀⟩ := h𝒯.exists_eq_range h0
  let A (j : ℕ) : Bool × Set ℝ := A₀ j.unpair.1
  have hA (j) : A j ∈ 𝒯 := hA₀.ge (mem_range_self _)
  obtain ⟨p, hp, hps, hpd⟩ := exists_disjoint hB A fun j ↦ (hA j).2
  let K (j : ℕ) : Set ℝ := B (p j).1 (A j).1 (p j).2
  have hlt (j) : d.lt (p j).1 x := (hA j).2.1 _ (hp j)
  have hT (j) := hB _ (hlt j)
  let b (i : Bool) (n : ℕ) : Set ℝ := insert x (⋃ j ∈ {j | n ≤ j ∧ (A j).1 = i}, K j)
  have hbK {i : Bool} {n : ℕ} {y : ℝ} (hy : y ∈ b i n) :
      y = x ∨ ∃ j, n ≤ j ∧ (A j).1 = i ∧ y ∈ K j := by
    rcases hy with h | h
    · exact Or.inl h
    · obtain ⟨j, hj, h⟩ := mem_iUnion₂.1 h
      exact Or.inr ⟨j, hj.1, hj.2, h⟩
  have hKb {i : Bool} {n j : ℕ} (h : n ≤ j) (h' : (A j).1 = i) : K j ⊆ b i n :=
    fun y hy ↦ Or.inr (mem_iUnion₂.2 ⟨j, ⟨h, h'⟩, hy⟩)
  refine ⟨b, ⟨fun i n ↦ mem_insert _ _, fun i n y hy ↦ ?_, fun i m n hmn y hy ↦ ?_,
    fun i n ↦ isClosed_insert_iUnion (fun j ↦ (hT j).closed _ _) hps _, fun i n y hy ↦ ?_,
    fun y hy hy' ↦ ?_, fun i n m ↦ ?_, fun i y hy r₀ W hW h1 h2 n ↦ ?_⟩⟩
  · rcases hbK hy with rfl | ⟨j, hj, -, hy⟩
    · rw [dist_self]
      positivity
    · exact (hps j y hy).trans_le (Nat.one_div_le_one_div hj)
  · rcases hbK hy with rfl | ⟨j, hj, h, hy⟩
    · exact mem_insert _ _
    · exact hKb (hmn.trans hj) h hy
  · rcases hbK hy with rfl | ⟨j, hj, h, hy⟩
    · exact Or.inl rfl
    · refine Or.inr ?_
      rcases (hT j).nbhd _ _ y hy with rfl | ⟨h', m, hm⟩
      · exact ⟨hlt j, (p j).2, h ▸ hKb hj rfl⟩
      · exact ⟨htr h' (hlt j), m, h ▸ (hm.trans (hKb hj rfl))⟩
  · rcases hbK hy with h | ⟨j, -, h, hy⟩
    · exact h
    rcases hbK hy' with h' | ⟨k, -, h', hy'⟩
    · exact h'
    have hjk : j ≠ k := by
      rintro rfl
      exact Bool.false_ne_true (h.symm.trans h')
    rcases hjk.lt_or_gt with h3 | h3
    · exact (disjoint_left.1 (hpd _ _ h3) hy hy').elim
    · exact (disjoint_left.1 (hpd _ _ h3) hy' hy).elim
  · classical
    refine ⟨(Finset.range m).image p, fun q hq ↦ ?_, fun y hy ↦ ?_⟩
    · obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hq
      exact hlt j
    · rcases hbK hy with rfl | ⟨j, hj, h, hy⟩
      · exact Or.inl (mem_insert _ _)
      · rcases lt_or_ge j m with h3 | h3
        · exact Or.inr (mem_iUnion₂.2 ⟨p j, Finset.mem_image_of_mem _ (Finset.mem_range.2 h3),
            h ▸ hy⟩)
        · exact Or.inl (hKb h3 h hy)
  · have h3 : (i, trace (d.en y).2 r₀ W) ∈ range A₀ := hA₀ ▸ ⟨⟨y, hy, r₀, W, hW, rfl⟩, h1, h2⟩
    obtain ⟨k, hk⟩ := h3
    have h4 : A (Nat.pair k n) = (i, trace (d.en y).2 r₀ W) := by
      change A₀ (Nat.unpair (Nat.pair k n)).1 = _
      rw [Nat.unpair_pair, hk]
    refine ⟨(p (Nat.pair k n)).1, ?_, hKb (Nat.right_le_pair k n) (congrArg Prod.fst h4)
      ((hT _).self_mem _ _)⟩
    have := hp (Nat.pair k n)
    rwa [h4] at this

/-- The refined line of one of the two neighbourhood systems. -/
def Twin.data {d : Data All} {B : ℝ → Bool → ℕ → Set ℝ} (hB : ∀ x, Twin d B x (B x))
    (i : Bool) : Data All where
  lt := d.lt
  wo := d.wo
  countable_lt := d.countable_lt
  c := d.c
  colour := d.colour
  en := d.en
  en_surjective := d.en_surjective
  B x := B x i
  self_mem x := (hB x).self_mem i
  dist_lt x := (hB x).dist_lt i
  anti x := (hB x).anti i
  closed x := (hB x).closed i
  sees _ _ _ _ := trivial
  nbhd x n y hy := by
    rcases (hB x).nbhd i n y hy with rfl | ⟨-, h⟩
    · exact ⟨n, le_rfl⟩
    · exact h
  hit x y hy r₀ W hW h1 := (hB x).hit i y hy r₀ W hW fun v hv ↦ (h1 v hv).1

theorem Twin.isCompact {d : Data All} {B : ℝ → Bool → ℕ → Set ℝ} (hB : ∀ x, Twin d B x (B x))
    (i : Bool) (x : ℝ) : ∀ n, IsCompact (nbd (pt (Twin.data hB i) x) n) := by
  induction x using d.wo.wf.induction with
  | h x ih =>
    intro n
    refine isCompact_iff_ultrafilter_le_nhds.2 fun 𝒰 h𝒰 ↦ ?_
    rw [le_principal_iff] at h𝒰
    by_cases h : ∀ m, nbd (pt (Twin.data hB i) x) m ∈ 𝒰
    · refine ⟨pt _ x, self_mem_nbd _ _, fun U hU ↦ ?_⟩
      obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.1 hU
      obtain ⟨m, hm⟩ := isOpen_iff.1 hV _ hxV
      exact mem_of_superset (h m) (hm.trans hVU)
    · push Not at h
      obtain ⟨m, hm⟩ := h
      obtain ⟨F, hF, hs⟩ := (hB x).cpt i n m
      have h1 : (⋃ p ∈ F, nbd (pt (Twin.data hB i) p.1) p.2) ∈ 𝒰 :=
        (Ultrafilter.union_mem_iff.1 (mem_of_superset h𝒰 hs)).resolve_left hm
      obtain ⟨p, hp, h2⟩ := (Ultrafilter.finite_biUnion_mem_iff F.finite_toSet).1 h1
      obtain ⟨z, -, hz⟩ := (ih p.1 (hF p hp) p.2).ultrafilter_le_nhds 𝒰 (le_principal_iff.2 h2)
      exact ⟨z, isClosed_iff_ultrafilter.1 (isClopen_nbd _ n).isClosed z 𝒰 hz h𝒰, hz⟩

/-- Under the continuum hypothesis there are two refinements of the real line with hereditarily
separable finite powers, compact open neighbourhoods, and almost disjoint neighbourhoods. -/
theorem exists_twin_lines (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) : ∃ d : Bool → Data All,
    (∀ i x n, IsCompact (nbd (pt (d i) x) n)) ∧
      ∀ x, ∀ y ∈ (d false).B x 0, y ∈ (d true).B x 0 → y = x := by
  obtain ⟨d⟩ := exists_data (Sees := All) (fun _ ↦ trivial) (fun _ _ _ _ _ ↦ trivial) hCH
  obtain ⟨B, hB⟩ := exists_wf_recursion d.wo.wf (fun x B b ↦ Twin d B x b)
    (fun x B B' b h H ↦ H.congr h) fun x B h ↦ exists_twin_step h
  exact ⟨Twin.data hB, Twin.isCompact hB, fun x ↦ (hB x).disj⟩

end TopologyByExample.OpenProblems.Resolved.CHLine
