/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.OpenProblems.Resolved.MixedLines

/-!
# A k-Lindelöf space of large weight with a `G_δ`-diagonal

There is a set `A` of reals of cardinality continuum such that every closed set in a finite power of
the line, all of whose points have a coordinate in `A`, is covered by countably many hyperplanes on
which one coordinate is constant. Refine the topology of the line by removing arbitrary countable
sets from the neighbourhoods and by isolating the points of `A`. Map `A` onto the product of the
plane and the natural numbers, and add a point `top` whose basic neighbourhoods consist of the
points of `A` above the graph of a function from the plane to the natural numbers, again up to a
countable set.

All compact sets are finite. By induction on `n`, a family of open sets that contains every finite
set in a member has a countable subfamily that does so for all sets with at most `n` elements. The
powers of the difference of two reals and the levels of `A` show that the diagonal is a `G_δ`-set.
A diagonal argument shows that `top` has no base of neighbourhoods of cardinality at most continuum.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DiagonalPoint

/-- A set of reals mapped onto the product of the plane and the natural numbers. -/
structure Data : Type where
  /-- The set. -/
  A : Set ℝ
  /-- The component in the plane. -/
  col : ℝ → ℝ × ℝ
  /-- The level. -/
  lev : ℝ → ℕ
  /-- All values are taken on the set. -/
  surj : ∀ s n, ∃ a ∈ A, col a = s ∧ lev a = n
  /-- The set meets all points only of thin closed sets. -/
  good : MixedLines.Good A

private theorem exists_data : Nonempty Data := by
  obtain ⟨A, hA, hG⟩ := MixedLines.exists_good
  have h : #A = #((ℝ × ℝ) × ℕ) := by simp [hA, mk_real]
  obtain ⟨e⟩ := Cardinal.eq.mp h
  classical
  let f : ℝ → (ℝ × ℝ) × ℕ := fun x ↦ if hx : x ∈ A then e ⟨x, hx⟩ else ((0, 0), 0)
  refine ⟨⟨A, fun x ↦ (f x).1, fun x ↦ (f x).2, fun s n ↦ ?_, hG⟩⟩
  have hf : f (e.symm (s, n)) = (s, n) := by simp [f]
  exact ⟨e.symm (s, n), Subtype.prop _, by rw [hf], by rw [hf]⟩

/-- The real numbers and one more point. -/
inductive Pt (D : Data) : Type
  /-- The additional point. -/
  | top : Pt D
  /-- The real numbers. -/
  | real (x : ℝ) : Pt D

variable {D : Data}

open Pt

/-- Points outside `A` have usual neighbourhoods up to countable sets, and `top` has the sets above
graphs up to countable sets. -/
instance : TopologicalSpace (Pt D) where
  IsOpen U := (∀ x ∉ D.A, real x ∈ U → ∃ G : Set ℝ, IsOpen G ∧ x ∈ G ∧ ∃ C : Set ℝ, C.Countable ∧
      ∀ y ∈ G, y ∉ C → real y ∈ U) ∧
    (top ∈ U → ∃ g : ℝ × ℝ → ℕ, ∃ C : Set ℝ, C.Countable ∧
      ∀ a ∈ D.A, a ∉ C → g (D.col a) ≤ D.lev a → real a ∈ U)
  isOpen_univ := ⟨fun _ _ _ ↦ ⟨univ, isOpen_univ, trivial, ∅, countable_empty, fun _ _ _ ↦ trivial⟩,
    fun _ ↦ ⟨0, ∅, countable_empty, fun _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun x hx h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨G, hG, hxG, C, hC, h1⟩ := hU.1 x hx h.1
      obtain ⟨H, hH, hxH, E, hE, h2⟩ := hV.1 x hx h.2
      exact ⟨G ∩ H, hG.inter hH, ⟨hxG, hxH⟩, C ∪ E, hC.union hE, fun y hy hn ↦
        ⟨h1 y hy.1 fun h ↦ hn (Or.inl h), h2 y hy.2 fun h ↦ hn (Or.inr h)⟩⟩
    · obtain ⟨g, C, hC, h1⟩ := hU.2 h.1
      obtain ⟨g', E, hE, h2⟩ := hV.2 h.2
      exact ⟨fun s ↦ max (g s) (g' s), C ∪ E, hC.union hE, fun a ha hn hl ↦
        ⟨h1 a ha (fun h ↦ hn (Or.inl h)) ((le_max_left _ _).trans hl),
          h2 a ha (fun h ↦ hn (Or.inr h)) ((le_max_right _ _).trans hl)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun x hx ⟨U, hU, h⟩ ↦ ?_, fun ⟨U, hU, h⟩ ↦ ?_⟩
    · obtain ⟨G, hG, hxG, C, hC, h1⟩ := (hS U hU).1 x hx h
      exact ⟨G, hG, hxG, C, hC, fun y hy hn ↦ ⟨U, hU, h1 y hy hn⟩⟩
    · obtain ⟨g, C, hC, h1⟩ := (hS U hU).2 h
      exact ⟨g, C, hC, fun a ha hn hl ↦ ⟨U, hU, h1 a ha hn hl⟩⟩

private theorem isOpen_def {U : Set (Pt D)} : IsOpen U ↔
    (∀ x ∉ D.A, real x ∈ U → ∃ G : Set ℝ, IsOpen G ∧ x ∈ G ∧ ∃ C : Set ℝ, C.Countable ∧
      ∀ y ∈ G, y ∉ C → real y ∈ U) ∧
    (top ∈ U → ∃ g : ℝ × ℝ → ℕ, ∃ C : Set ℝ, C.Countable ∧
      ∀ a ∈ D.A, a ∉ C → g (D.col a) ≤ D.lev a → real a ∈ U) := Iff.rfl

/-! ### Compact sets -/

private theorem isOpen_removed {C : Set ℝ} (hC : C.Countable) (q : Pt D) :
    IsOpen {p : Pt D | ∀ y ∈ C, p = real y → p = q} := by
  refine isOpen_def.mpr ⟨fun x _ _ ↦ ⟨univ, isOpen_univ, trivial, C, hC, fun y _ hy z hz h ↦ ?_⟩,
    fun _ ↦ ⟨0, C, hC, fun a _ ha _ z hz h ↦ ?_⟩⟩
  · cases h
    exact absurd hz hy
  · cases h
    exact absurd hz ha

private theorem finite_of_isCompact {K : Set (Pt D)} (hK : IsCompact K) : K.Finite := by
  by_contra hn
  have h1 : (K \ {top}).Infinite := Set.Infinite.sdiff hn (finite_singleton _)
  obtain ⟨T, hT, hTc, hTi⟩ := h1.exists_subset_countable_infinite
  obtain ⟨q, -, hq⟩ := hTi.exists_accPt_of_subset_isCompact hK (hT.trans sdiff_subset)
  have hC : (real ⁻¹' T).Countable := hTc.preimage fun a b h ↦ by cases h; rfl
  obtain ⟨p, ⟨hp1, hp2⟩, hp⟩ := (accPt_iff_nhds.mp hq) _
    ((isOpen_removed hC q).mem_nhds fun _ _ _ ↦ rfl)
  cases p with
  | top => exact (hT hp2).2 rfl
  | real y => exact hp (hp1 y hp2 rfl)

/-! ### Countable subfamilies -/

private theorem exists_countable {W : Set (Set (Pt D))} (hW : ∀ u ∈ W, IsOpen u)
    (hc : ∀ s : Set (Pt D), s.Finite → ∃ u ∈ W, s ⊆ u) (n : ℕ) :
    ∀ s : Set (Pt D), s.Finite → ∃ V ⊆ W, V.Countable ∧
      ∀ t : Fin n → ℝ, ∃ u ∈ V, s ⊆ u ∧ ∀ i, real (t i) ∈ u := by
  induction n with
  | zero =>
    intro s hs
    obtain ⟨u, hu, hsu⟩ := hc s hs
    exact ⟨{u}, singleton_subset_iff.mpr hu, countable_singleton u, fun t ↦
      ⟨u, rfl, hsu, fun i ↦ i.elim0⟩⟩
  | succ n ih =>
    intro s hs
    have hb (x : {x : Fin (n + 1) → ℝ // ∀ i, x i ∉ D.A}) : ∃ u ∈ W, s ⊆ u ∧
        ∃ V : Set (Fin (n + 1) → ℝ), IsOpen V ∧ x.val ∈ V ∧ ∃ C : Set ℝ, C.Countable ∧
          ∀ z ∈ V, (∀ i, z i ∉ C) → ∀ i, real (z i) ∈ u := by
      obtain ⟨u, hu, hsu⟩ := hc (s ∪ range fun i ↦ real (x.val i)) (hs.union (finite_range _))
      choose G hG hxG C hC h using fun i ↦
        (isOpen_def.mp (hW u hu)).1 _ (x.property i) (hsu (Or.inr ⟨i, rfl⟩))
      exact ⟨u, hu, subset_union_left.trans hsu, univ.pi G,
        isOpen_set_pi finite_univ fun i _ ↦ hG i, fun i _ ↦ hxG i, ⋃ i, C i, countable_iUnion hC,
        fun z hz hn i ↦ h i _ (hz i trivial) fun h' ↦ hn i (mem_iUnion.mpr ⟨i, h'⟩)⟩
    choose u hu hsu V hV hxV C hC hVu using hb
    obtain ⟨T, hT, hTV⟩ := TopologicalSpace.isOpen_iUnion_countable V hV
    obtain ⟨S, hS, h⟩ := D.good n (⋃ x, V x)ᶜ (isOpen_iUnion hV).isClosed_compl fun y hy ↦ by
      by_contra! hn
      exact hy (mem_iUnion.mpr ⟨⟨y, hn⟩, hxV ⟨y, hn⟩⟩)
    let Z : Set ℝ := (⋃ x ∈ T, C x) ∪ ⋃ i, S i
    have hZ : Z.Countable := (hT.biUnion fun x _ ↦ hC x).union (countable_iUnion hS)
    choose Y hYW hYc hY using fun z : ℝ ↦ ih (insert (real z) s) (hs.insert _)
    refine ⟨u '' T ∪ ⋃ z ∈ Z, Y z, union_subset ?_ (iUnion₂_subset fun z _ ↦ hYW z),
      (hT.image u).union (hZ.biUnion fun z _ ↦ hYc z), fun t ↦ ?_⟩
    · rintro _ ⟨x, -, rfl⟩
      exact hu x
    · by_cases hz : ∃ i, t i ∈ Z
      · obtain ⟨i, hi⟩ := hz
        obtain ⟨v, hv, hsv, h⟩ := hY (t i) (i.removeNth t)
        refine ⟨v, Or.inr (mem_iUnion₂.mpr ⟨t i, hi, hv⟩), (subset_insert _ _).trans hsv,
          fun j ↦ ?_⟩
        rcases eq_or_ne j i with rfl | hj
        · exact hsv (mem_insert _ _)
        · obtain ⟨k, rfl⟩ := Fin.exists_succAbove_eq hj
          exact h k
      · push Not at hz
        by_cases ht : t ∈ ⋃ x, V x
        · rw [← hTV] at ht
          obtain ⟨x, hx, htx⟩ := mem_iUnion₂.mp ht
          exact ⟨u x, Or.inl (mem_image_of_mem u hx), hsu x, hVu x t htx fun i hi ↦
            hz i (Or.inl (mem_iUnion₂.mpr ⟨x, hx, hi⟩))⟩
        · obtain ⟨i, hi⟩ := h t ht
          exact absurd (Or.inr (mem_iUnion.mpr ⟨i, hi⟩)) (hz i)

private theorem countableSubcover : CoverGames.CountableSubcover .compact (Pt D) := by
  refine ⟨fun W hW ↦ ?_⟩
  obtain ⟨-, hWo, -, hWc⟩ := hW
  choose V hVW hVc hV using fun n ↦ exists_countable hWo
    (fun s hs ↦ hWc s hs.isCompact) n {top} (finite_singleton _)
  refine ⟨⋃ n, V n, iUnion_subset hVW, countable_iUnion hVc, fun s hs ↦ ?_⟩
  have hs : s.Finite := finite_of_isCompact hs
  have hf : (real ⁻¹' s).Finite := hs.preimage fun a _ b _ h ↦ by cases h; rfl
  obtain ⟨n, t, -, ht⟩ := hf.fin_param
  obtain ⟨u, hu, h1, h2⟩ := hV n t
  refine ⟨u, mem_iUnion.mpr ⟨n, hu⟩, fun p hp ↦ ?_⟩
  cases p with
  | top => exact h1 rfl
  | real x =>
    obtain ⟨i, rfl⟩ : x ∈ range t := ht ▸ hp
    exact h2 i

/-! ### The diagonal -/

private theorem isGδ_diagonal : IsGδ (diagonal (Pt D)) := by
  let B (m : ℕ) (x : ℝ) : Set (Pt D) := real '' Metric.ball x (1 / (m + 1))
  let E (m : ℕ) : Set (Pt D) := insert top (real '' {a | a ∈ D.A ∧ m ≤ D.lev a})
  have hreal (G : Set ℝ) (hG : IsOpen G) : IsOpen (real '' G : Set (Pt D)) := by
    refine isOpen_def.mpr ⟨?_, ?_⟩
    · rintro x - ⟨y, hy, h⟩
      cases h
      exact ⟨G, hG, hy, ∅, countable_empty, fun z hz _ ↦ mem_image_of_mem _ hz⟩
    · rintro ⟨y, -, h⟩
      cases h
  have hE (m : ℕ) : IsOpen (E m) := by
    refine isOpen_def.mpr ⟨?_, fun _ ↦ ⟨fun _ ↦ m, ∅, countable_empty, fun a ha _ hl ↦
      Or.inr (mem_image_of_mem _ ⟨ha, hl⟩)⟩⟩
    rintro x hx (h | ⟨y, hy, h⟩)
    · cases h
    · cases h
      exact absurd hy.1 hx
  have hO (m : ℕ) : IsOpen ((E m ×ˢ E m) ∪ ⋃ x, B m x ×ˢ B m x) :=
    ((hE m).prod (hE m)).union (isOpen_iUnion fun x ↦
      (hreal _ Metric.isOpen_ball).prod (hreal _ Metric.isOpen_ball))
  convert IsGδ.iInter_of_isOpen hO using 1
  refine subset_antisymm ?_ ?_
  · rintro ⟨p, q⟩ h
    obtain rfl : p = q := h
    refine mem_iInter.mpr fun m ↦ ?_
    cases p with
    | top => exact Or.inl ⟨mem_insert _ _, mem_insert _ _⟩
    | real x =>
      have hx : real x ∈ B m x := mem_image_of_mem _ (Metric.mem_ball_self (by positivity))
      exact Or.inr (mem_iUnion.mpr ⟨x, hx, hx⟩)
  · rintro ⟨p, q⟩ h
    have h := mem_iInter.mp h
    have htop : ∀ (x : ℝ) m, D.lev x + 1 ≤ m → real x ∉ E m := by
      rintro x m hm (h | ⟨y, hy, h⟩)
      · cases h
      · cases h
        have := hy.2
        omega
    have hB : ∀ m x, top ∉ B m x := by
      rintro m x ⟨y, -, h⟩
      cases h
    cases p with
    | top =>
      cases q with
      | top => rfl
      | real y =>
        rcases h (D.lev y + 1) with h | h
        · exact absurd h.2 (htop y _ le_rfl)
        · obtain ⟨x, hx, -⟩ := mem_iUnion.mp h
          exact absurd hx (hB _ _)
    | real x =>
      cases q with
      | top =>
        rcases h (D.lev x + 1) with h | h
        · exact absurd h.1 (htop x _ le_rfl)
        · obtain ⟨x, -, hx⟩ := mem_iUnion.mp h
          exact absurd hx (hB _ _)
      | real y =>
        suffices x = y from this ▸ rfl
        by_contra hxy
        obtain ⟨k, hk⟩ := exists_nat_one_div_lt (half_pos (dist_pos.mpr hxy))
        let m := max k (D.lev x + 1)
        rcases h m with h | h
        · exact htop x m (le_max_right _ _) h.1
        · obtain ⟨z, ⟨x', hx, hx'⟩, ⟨y', hy, hy'⟩⟩ := mem_iUnion.mp h
          cases hx'
          cases hy'
          have h1 : (1 : ℝ) / (m + 1) ≤ 1 / (k + 1) :=
            one_div_le_one_div_of_le (by positivity) (by
              have : (k : ℝ) ≤ m := by exact_mod_cast le_max_left k (D.lev x + 1)
              linarith)
          have := dist_triangle_right x y z
          have h2 := Metric.mem_ball.mp hx
          have h3 := Metric.mem_ball.mp hy
          linarith

/-! ### The weight -/

private theorem not_weight : ¬WeightAtMostContinuum (Pt D) := by
  rintro ⟨B, hB, hc⟩
  have hne : Nonempty B := by
    obtain ⟨b, hb, -⟩ := hB.exists_subset_of_mem_open (mem_univ (top : Pt D)) isOpen_univ
    exact ⟨⟨b, hb⟩⟩
  obtain ⟨f, hf⟩ : ∃ f : ℝ → B, Function.Surjective f := by
    obtain ⟨g⟩ := le_def _ _ |>.mp (hc.trans_eq mk_real.symm)
    exact ⟨_, Function.invFun_surjective g.injective⟩
  have h (α : ℝ) : ∃ g : ℝ × ℝ → ℕ, ∃ C : Set ℝ, C.Countable ∧ (top ∈ (f α).val →
      ∀ a ∈ D.A, a ∉ C → g (D.col a) ≤ D.lev a → real a ∈ (f α).val) := by
    by_cases ht : top ∈ (f α).val
    · obtain ⟨g, C, hC, h⟩ := (isOpen_def.mp (hB.isOpen (f α).property)).2 ht
      exact ⟨g, C, hC, fun _ ↦ h⟩
    · exact ⟨0, ∅, countable_empty, fun h ↦ absurd h ht⟩
  choose g C hC hg using h
  let U : Set (Pt D) := insert top (real '' {a | a ∈ D.A ∧ g (D.col a).1 (D.col a) + 1 ≤ D.lev a})
  have hU : IsOpen U := by
    refine isOpen_def.mpr ⟨?_, fun _ ↦ ⟨fun s ↦ g s.1 s + 1, ∅, countable_empty, fun a ha _ hl ↦
      Or.inr (mem_image_of_mem _ ⟨ha, hl⟩)⟩⟩
    rintro x hx (h | ⟨y, hy, h⟩)
    · cases h
    · cases h
      exact absurd hy.1 hx
  obtain ⟨b, hb, htb, hbU⟩ := hB.exists_subset_of_mem_open (mem_insert _ _ : top ∈ U) hU
  obtain ⟨α, hα⟩ := hf ⟨b, hb⟩
  have hα : (f α).val = b := congrArg Subtype.val hα
  obtain ⟨r, hr⟩ : ∃ r : ℝ, (α, r) ∉ D.col '' C α := by
    by_contra! h
    have h1 : (Prod.mk α ⁻¹' (D.col '' C α)).Countable :=
      ((hC α).image _).preimage (Prod.mk_right_injective α)
    rw [show Prod.mk α ⁻¹' (D.col '' C α) = Set.univ from eq_univ_of_forall h] at h1
    exact not_countable_univ h1
  obtain ⟨a, ha, h1, h2⟩ := D.surj (α, r) (g α (α, r))
  have h3 : real a ∈ b := hα ▸ hg α (hα ▸ htb) a ha (fun h ↦ hr ⟨a, h, h1⟩) (by rw [h1, h2])
  rcases hbU h3 with h | ⟨y, hy, h⟩
  · cases h
  · cases h
    have := hy.2
    rw [h1, h2] at this
    exact absurd this (by simp)

/-- TBE-OP-11327. -/
theorem op11327 : FrontierMined.RankedTriple0316 := by
  obtain ⟨D⟩ := exists_data
  exact ⟨Pt D, inferInstance, isGδ_diagonal, countableSubcover, not_weight⟩

end TopologyByExample.OpenProblems.Resolved.DiagonalPoint
