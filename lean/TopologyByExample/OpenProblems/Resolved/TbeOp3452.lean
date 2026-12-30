/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1

/-!
# Every compact Hausdorff space embeds in a uniquely homogeneous Tychonoff space

The space is a restricted wreath product `G` of a power `H` of the real line, which contains the
given compactum, with a large Boolean group. Its topology is induced by a family of functions
`x ↦ f i (x * g)`, where every `f i` is continuous on the right cosets of `H`. Right translations
are then homeomorphisms. The functions are chosen by transfinite recursion, so that `G` projects
onto every countable subcube (hence every continuous function on `G` depends on countably many
coordinates) and no injection other than a right translation can satisfy the two equations which
this dependence forces on a homeomorphism.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3452

/-! ### The unit interval is not a countable disjoint union of closed sets -/

private theorem segment_const {T : Type} (A : T → Set I) (S : Set T) (hS : S.Countable)
    (hc : ∀ g ∈ S, IsClosed (A g))
    (hd : ∀ g ∈ S, ∀ g' ∈ S, ∀ t, t ∈ A g → t ∈ A g' → g = g')
    (hcov : ∀ t, ∃ g ∈ S, t ∈ A g) (g : T) (hg : g ∈ S) (h0 : (0 : I) ∈ A g) :
    (1 : I) ∈ A g := by
  by_contra h1
  set D : Set I := (⋃ g' ∈ S, interior (A g'))ᶜ with hD
  have hDc : IsClosed D := (isOpen_biUnion fun _ _ ↦ isOpen_interior).isClosed_compl
  have hDn : D.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    intro he
    have hall : ∀ t : I, ∃ g' ∈ S, t ∈ interior (A g') := by
      intro t
      have : t ∉ D := by simp [he]
      simpa [hD] using this
    have hclopen : IsClopen (interior (A g)) := by
      refine ⟨⟨?_⟩, isOpen_interior⟩
      have : (interior (A g))ᶜ = ⋃ g' ∈ S \ {g}, interior (A g') := by
        ext t
        simp only [mem_compl_iff, mem_iUnion, Set.mem_sdiff, mem_singleton_iff, exists_prop]
        constructor
        · intro ht
          obtain ⟨g', hg', h⟩ := hall t
          exact ⟨g', ⟨hg', fun e ↦ ht (e ▸ h)⟩, h⟩
        · rintro ⟨g', ⟨hg', hne⟩, h⟩ ht
          exact hne (hd g' hg' g hg t (interior_subset h) (interior_subset ht))
      rw [this]
      exact isOpen_biUnion fun _ _ ↦ isOpen_interior
    obtain ⟨g', hg', h⟩ := hall 0
    obtain rfl := hd g' hg' g hg 0 (interior_subset h) h0
    have := hclopen.eq_univ ⟨0, h⟩
    exact h1 (interior_subset (this ▸ mem_univ (1 : I)))
  have : CompactSpace D := isCompact_iff_compactSpace.mp hDc.isCompact
  have : Nonempty D := hDn.to_subtype
  have : Countable S := hS.to_subtype
  obtain ⟨g0, p, hp⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun g' : S ↦ (Subtype.val : D → I) ⁻¹' A g'.val)
    (fun g' ↦ (hc g'.val g'.property).preimage continuous_subtypeVal) (by
      refine eq_univ_of_forall fun t ↦ ?_
      obtain ⟨g', hg', h⟩ := hcov t.val
      exact mem_iUnion.mpr ⟨⟨g', hg'⟩, h⟩)
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior p hp
  have hpA : p.val ∈ A g0.val := interior_subset (s := Subtype.val ⁻¹' A g0.val) hp
  have hpint : p.val ∉ interior (A g0.val) := fun h ↦
    p.property (mem_biUnion g0.property h)
  obtain ⟨q, hq, hqA⟩ : ∃ q : I, dist q p.val < ε ∧ q ∉ A g0.val := by
    by_contra h
    push Not at h
    exact hpint (interior_maximal (fun q hq ↦ h q hq) Metric.isOpen_ball
      (Metric.mem_ball_self hε))
  obtain ⟨g1, hg1, hqg1⟩ := hcov q
  have hne : g1 ≠ g0.val := fun e ↦ hqA (e ▸ hqg1)
  set E : Set I := A g1 ∩ {x : I | (x : ℝ) ∈ uIcc (p.val : ℝ) q}
  have hE : IsCompact E :=
    ((hc g1 hg1).inter (isClosed_Icc.preimage continuous_subtypeVal)).isCompact
  obtain ⟨r, hr, hmin⟩ := hE.exists_isMinOn ⟨q, hqg1, right_mem_uIcc⟩
    (continuous_id.dist (continuous_const (y := p.val))).continuousOn
  have hrp : r ≠ p.val := fun e ↦
    hne (hd g1 hg1 g0.val g0.property r hr.1 (e ▸ hpA))
  have hrD : r ∈ D := by
    rw [hD]
    simp only [mem_compl_iff, mem_iUnion, not_exists]
    intro g' hg' hri
    obtain rfl := hd g' hg' g1 hg1 r (interior_subset hri) hr.1
    obtain ⟨η, hη, hsub⟩ := Metric.isOpen_iff.mp isOpen_interior r hri
    have hd0 : 0 < dist r p.val := dist_pos.mpr hrp
    set c : ℝ := min (1 / 2) (η / 2 / dist r p.val) with hcdef
    have hc0 : 0 < c := lt_min (by norm_num) (div_pos (half_pos hη) hd0)
    have hc1 : c ≤ 1 := (min_le_left _ _).trans (by norm_num)
    have hx : (r : ℝ) + c * ((p.val : ℝ) - r) ∈ I :=
      (convex_Icc (0 : ℝ) 1).add_smul_sub_mem r.property p.val.property ⟨hc0.le, hc1⟩
    set x : I := ⟨_, hx⟩ with hxdef
    have hxr : dist x r = c * dist r p.val := by
      rw [Subtype.dist_eq, Subtype.dist_eq, Real.dist_eq, Real.dist_eq, hxdef]
      rw [add_sub_cancel_left, abs_mul, abs_of_pos hc0, abs_sub_comm]
    have hxp : dist x p.val = (1 - c) * dist r p.val := by
      rw [Subtype.dist_eq, Subtype.dist_eq, Real.dist_eq, Real.dist_eq, hxdef]
      have : (r : ℝ) + c * ((p.val : ℝ) - r) - p.val = (1 - c) * ((r : ℝ) - p.val) := by ring
      rw [this, abs_mul, abs_of_nonneg (sub_nonneg.mpr hc1)]
    have hxA : x ∈ A g' := by
      refine interior_subset (hsub (Metric.mem_ball.mpr ?_))
      rw [hxr]
      have := (le_div_iff₀ hd0).mp (min_le_right (1 / 2 : ℝ) (η / 2 / dist r p.val))
      rw [← hcdef] at this
      linarith
    have hxu : (x : ℝ) ∈ uIcc (p.val : ℝ) q := by
      have h2 : (r : ℝ) ∈ uIcc (p.val : ℝ) q := hr.2
      exact (convex_uIcc (p.val : ℝ) q).add_smul_sub_mem h2 left_mem_uIcc ⟨hc0.le, hc1⟩
    have h3 : dist r p.val ≤ dist x p.val := hmin ⟨hxA, hxu⟩
    rw [hxp] at h3
    nlinarith [mul_pos hc0 hd0]
  have hrq : dist r p.val ≤ dist q p.val := hmin ⟨hqg1, right_mem_uIcc⟩
  have hrA : (⟨r, hrD⟩ : D) ∈ Subtype.val ⁻¹' A g0.val :=
    interior_subset (hball (Metric.mem_ball.mpr (lt_of_le_of_lt hrq hq)))
  exact hne (hd g1 hg1 g0.val g0.property r hr.1 hrA)

/-! ### Two facts about cubes -/

private theorem exists_enum {J : Type} [Infinite J] {S : Set J} (hS : S.Countable) :
    ∃ s : ℕ → J, Injective s ∧ S ⊆ range s := by
  let f := Infinite.natEmbedding J
  set S' : Set J := S ∪ range f
  have h1 : Countable S' := (hS.union (countable_range f)).to_subtype
  have h2 : Infinite S' := ((infinite_range_of_injective f.injective).mono
    subset_union_right).to_subtype
  obtain ⟨e⟩ := nonempty_equiv_of_countable (α := ℕ) (β := S')
  refine ⟨fun n ↦ (e n).val, Subtype.val_injective.comp e.injective, fun x hx ↦ ?_⟩
  exact ⟨e.symm ⟨x, .inl hx⟩, by simp⟩

/-- A continuous function on a subspace of a cube which projects onto all countable subcubes
depends on countably many coordinates. -/
private theorem factor {X J : Type} [TopologicalSpace X] [Infinite J] (e : X → J → I)
    (he : IsInducing e)
    (hfull : ∀ S : Set J, S.Countable → ∀ q : J → I, ∃ x, EqOn (e x) q S)
    (u : X → I) (hu : Continuous u) :
    ∃ (s : ℕ → J) (w : C(ℕ → I, I)), Injective s ∧ ∀ x, u x = w (e x ∘ s) := by
  classical
  have box : ∀ (x : X) (O : Set X), IsOpen O → x ∈ O → ∃ (E : Finset J) (V : J → Set I),
      (∀ j ∈ E, IsOpen (V j) ∧ e x j ∈ V j) ∧ ∀ y, (∀ j ∈ E, e y j ∈ V j) → y ∈ O := by
    intro x O hO hx
    obtain ⟨W, hW, rfl⟩ := he.isOpen_iff.mp hO
    obtain ⟨E, V, h1, h2⟩ := isOpen_pi_iff.mp hW (e x) hx
    exact ⟨E, V, h1, fun y hy ↦ h2 fun j hj ↦ hy j hj⟩
  have dep : ∃ S : Set J, S.Countable ∧ ∀ x y, EqOn (e x) (e y) S → u x = u y := by
    by_contra h
    push Not at h
    obtain ⟨ε, hε, hbig⟩ : ∃ ε > 0, ∀ S : Set J, S.Countable →
        ∃ x y, EqOn (e x) (e y) S ∧ ε ≤ dist (u x) (u y) := by
      by_contra h'
      push Not at h'
      choose S hS hlt using fun n : ℕ ↦ h' (1 / (n + 1)) Nat.one_div_pos_of_nat
      obtain ⟨x, y, hxy, hne⟩ := h (⋃ n, S n) (countable_iUnion hS)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hne)
      exact lt_asymm hn (hlt n x y (hxy.mono (subset_iUnion S n)))
    have key : ∀ S : {S : Set J // S.Countable}, ∃ d : X × X × Finset J,
        EqOn (e d.1) (e d.2.1) S.val ∧ ε ≤ dist (u d.1) (u d.2.1) ∧
        (∀ a, EqOn (e a) (e d.1) d.2.2 → dist (u a) (u d.1) < ε / 4) ∧
        (∀ a, EqOn (e a) (e d.2.1) d.2.2 → dist (u a) (u d.2.1) < ε / 4) := by
      intro S
      obtain ⟨x, y, h1, h2⟩ := hbig S.val S.property
      have small : ∀ z, ∃ E : Finset J, ∀ a, EqOn (e a) (e z) E → dist (u a) (u z) < ε / 4 := by
        intro z
        obtain ⟨E, V, hV, hsub⟩ := box z (u ⁻¹' Metric.ball (u z) (ε / 4))
          (Metric.isOpen_ball.preimage hu) (Metric.mem_ball_self (by positivity))
        exact ⟨E, fun a ha ↦ hsub a fun j hj ↦ (ha hj).symm ▸ (hV j hj).2⟩
      obtain ⟨E₁, hE₁⟩ := small x
      obtain ⟨E₂, hE₂⟩ := small y
      refine ⟨(x, y, E₁ ∪ E₂), h1, h2, fun a ha ↦ hE₁ a (ha.mono ?_),
        fun a ha ↦ hE₂ a (ha.mono ?_)⟩
      · exact Finset.coe_subset.mpr Finset.subset_union_left
      · exact Finset.coe_subset.mpr Finset.subset_union_right
    choose d hd using key
    let Sn : ℕ → {S : Set J // S.Countable} := Nat.rec ⟨∅, countable_empty⟩
      fun _ S ↦ ⟨S.val ∪ (d S).2.2, S.property.union (Finset.countable_toSet _)⟩
    have hsucc (n) : (Sn (n + 1)).val = (Sn n).val ∪ (d (Sn n)).2.2 := rfl
    have hmono : Monotone fun n ↦ (Sn n).val :=
      monotone_nat_of_le_succ fun n ↦ by
        change (Sn n).val ⊆ (Sn (n + 1)).val
        rw [hsucc]
        exact subset_union_left
    set S : Set J := ⋃ n, (Sn n).val with hSdef
    have hS : S.Countable := countable_iUnion fun n ↦ (Sn n).property
    have : Countable S := hS.to_subtype
    obtain ⟨p, φ, hφ, hlim⟩ := CompactSpace.tendsto_subseq
      (fun n (j : S) ↦ e (d (Sn n)).1 j.val)
    obtain ⟨z, hz⟩ := hfull S hS fun j ↦ if h : j ∈ S then p ⟨j, h⟩ else 0
    obtain ⟨E, V, hV, hsub⟩ := box z (u ⁻¹' Metric.ball (u z) (ε / 4))
      (Metric.isOpen_ball.preimage hu) (Metric.mem_ball_self (by positivity))
    have hev : ∀ᶠ k in atTop, ∀ j ∈ E, j ∈ S →
        j ∈ (Sn (φ k)).val ∧ e (d (Sn (φ k))).1 j ∈ V j := by
      rw [Finset.eventually_all]
      intro j hj
      by_cases hjS : j ∈ S
      · obtain ⟨m, hm⟩ := mem_iUnion.mp hjS
        have h1 : ∀ᶠ k in atTop, j ∈ (Sn (φ k)).val :=
          (hφ.tendsto_atTop.eventually_ge_atTop m).mono fun k hk ↦ hmono hk hm
        have h2 := (tendsto_pi_nhds.mp hlim ⟨j, hjS⟩).eventually
          ((hV j hj).1.mem_nhds (show p ⟨j, hjS⟩ ∈ V j by
            have h3 := (hV j hj).2
            rw [hz hjS] at h3
            simpa [hjS] using h3))
        filter_upwards [h1, h2] with k hk1 hk2 _
        exact ⟨hk1, hk2⟩
      · exact .of_forall fun _ h ↦ (hjS h).elim
    obtain ⟨k, hk⟩ := hev.exists
    set n := φ k
    obtain ⟨h1, h2, h3, h4⟩ := hd (Sn n)
    have hEn : ((d (Sn n)).2.2 : Set J) ⊆ S := fun j hj ↦
      mem_iUnion.mpr ⟨n + 1, by rw [hsucc]; exact .inr hj⟩
    have near : ∀ c : X, (∀ j ∈ E, j ∈ S → e c j ∈ V j) →
        ∃ a, EqOn (e a) (e c) (d (Sn n)).2.2 ∧ dist (u a) (u z) < ε / 4 := by
      intro c hc
      obtain ⟨a, ha⟩ := hfull (E ∪ (d (Sn n)).2.2)
        (E.countable_toSet.union (Finset.countable_toSet _))
        (fun j ↦ if j ∈ S then e c j else e z j)
      refine ⟨a, fun j hj ↦ ?_, hsub a fun j hj ↦ ?_⟩
      · rw [ha (.inr hj)]
        exact ite_eq_left (hEn hj)
      · rw [ha (.inl hj)]
        by_cases hjS : j ∈ S
        · simpa only [hjS, ↓reduceIte] using hc j hj hjS
        · simpa only [hjS, ↓reduceIte] using (hV j hj).2
    obtain ⟨a, ha, haz⟩ := near (d (Sn n)).1 fun j hj hjS ↦ (hk j hj hjS).2
    obtain ⟨b, hb, hbz⟩ := near (d (Sn n)).2.1 fun j hj hjS ↦ by
      rw [← h1 (hk j hj hjS).1]
      exact (hk j hj hjS).2
    have ha' := h3 a ha
    have hb' := h4 b hb
    have t1 := dist_triangle4 (u (d (Sn n)).1) (u a) (u z) (u b)
    have t2 := dist_triangle (u (d (Sn n)).1) (u b) (u (d (Sn n)).2.1)
    rw [dist_comm (u (d (Sn n)).1) (u a), dist_comm (u z) (u b)] at t1
    linarith
  obtain ⟨S, hS, hdep⟩ := dep
  obtain ⟨s, hs, hSs⟩ := exists_enum hS
  have lift : ∀ p : ℕ → I, ∃ x, e x ∘ s = p := by
    intro p
    obtain ⟨x, hx⟩ := hfull (range s) (countable_range s) (extend s p 0)
    exact ⟨x, funext fun n ↦ (hx (mem_range_self n)).trans (hs.extend_apply _ _ _)⟩
  choose a ha using lift
  have hfac : ∀ x, u x = u (a (e x ∘ s)) := by
    intro x
    refine hdep _ _ fun j hj ↦ ?_
    obtain ⟨n, rfl⟩ := hSs hj
    exact (congrFun (ha (e x ∘ s)) n).symm
  have hcont : Continuous fun p ↦ u (a p) := by
    refine continuous_def.mpr fun O hO ↦ isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_
    obtain ⟨E, V, hV, hsub⟩ := box (a p) (u ⁻¹' O) (hO.preimage hu) hp
    refine ⟨⋂ n ∈ E.preimage s hs.injOn, (fun p' : ℕ → I ↦ p' n) ⁻¹' V (s n), ?_, ?_, ?_⟩
    · intro p' hp'
      simp only [mem_iInter, Finset.mem_preimage] at hp'
      obtain ⟨b, hb⟩ := hfull (range s ∪ E) ((countable_range s).union E.countable_toSet)
        (extend s p' (e (a p)))
      have hbO : b ∈ u ⁻¹' O := by
        refine hsub b fun j hj ↦ ?_
        rw [hb (.inr hj)]
        by_cases h : ∃ n, s n = j
        · obtain ⟨n, rfl⟩ := h
          rw [hs.extend_apply]
          exact hp' n hj
        · rw [extend_apply' _ _ _ h]
          exact (hV j hj).2
      have hbp : e b ∘ s = p' := funext fun n ↦
        (hb (.inl (mem_range_self n))).trans (hs.extend_apply _ _ _)
      change u (a p') ∈ O
      rw [← hbp, ← hfac b]
      exact hbO
    · exact isOpen_biInter_finset fun n hn ↦
        (hV _ (Finset.mem_preimage.mp hn)).1.preimage (continuous_apply n)
    · simp only [mem_iInter, Finset.mem_preimage, mem_preimage]
      intro n hn
      rw [← ha p]
      exact (hV _ hn).2
  exact ⟨s, ⟨fun p ↦ u (a p), hcont⟩, hs, hfac⟩

/-- A map into a block which agrees at every point with one of countably many block projections
is one of them. -/
private theorem block_const {J B G : Type} [Uncountable B] (ρ : B × G → J) (hρ : Injective ρ)
    (F : B → (J → I) → I) (hF : ∀ β, Continuous (F β)) (T : Set G) (hT : T.Countable)
    (h : ∀ z : J → I, ∃ g ∈ T, ∀ β, F β z = z (ρ (β, g))) :
    ∃ g ∈ T, ∀ (z : J → I) (β), F β z = z (ρ (β, g)) := by
  classical
  obtain ⟨num, hnum⟩ := countable_iff_exists_injOn.mp hT
  let c : G → I := fun g ↦ ⟨1 / (num g + 1), by positivity, by
    rw [div_le_one (by positivity)]
    exact le_add_of_nonneg_left (Nat.cast_nonneg _)⟩
  have hc : ∀ g ∈ T, ∀ g' ∈ T, g ≠ g' → c g ≠ c g' := by
    intro g hg g' hg' hne he
    refine hne (hnum hg hg' ?_)
    have : (1 : ℝ) / (num g + 1) = 1 / (num g' + 1) := congrArg Subtype.val he
    rw [one_div, one_div, inv_inj, add_left_inj] at this
    exact_mod_cast this
  let m : B → (J → I) → J → I := fun β z ↦
    extend (fun g : T ↦ ρ (β, g.val)) (fun g ↦ c g.val) z
  have hinj (β : B) : Injective fun g : T ↦ ρ (β, g.val) := fun g g' he ↦
    Subtype.ext (Prod.mk.inj (hρ he)).2
  have m_at (β z) (g : G) (hg : g ∈ T) : m β z (ρ (β, g)) = c g :=
    (hinj β).extend_apply _ _ ⟨g, hg⟩
  have m_off (β z) (β' : B) (g : G) (hne : β' ≠ β) : m β z (ρ (β', g)) = z (ρ (β', g)) := by
    refine extend_apply' _ _ _ ?_
    rintro ⟨g', he⟩
    exact hne (Prod.mk.inj (hρ he)).1.symm
  let W : Set (J → I) := {z | ∀ g ∈ T, ∀ g' ∈ T, g ≠ g' → ∃ β, z (ρ (β, g)) ≠ z (ρ (β, g'))}
  have hmW (β z) : m β z ∈ W := fun g hg g' hg' hne ↦
    ⟨β, by rw [m_at β z g hg, m_at β z g' hg']; exact hc g hg g' hg' hne⟩
  have seg : ∀ a b : J → I, (∀ g ∈ T, ∀ g' ∈ T, g ≠ g' → ∃ β,
      a (ρ (β, g)) = b (ρ (β, g)) ∧ a (ρ (β, g')) = b (ρ (β, g')) ∧
      a (ρ (β, g)) ≠ a (ρ (β, g'))) → ∀ g ∈ T, (∀ β, F β a = a (ρ (β, g))) →
      ∀ β, F β b = b (ρ (β, g)) := by
    intro a b hab g hg ha
    have hmem (t : I) (j : J) : (a j : ℝ) + (t : ℝ) * ((b j : ℝ) - a j) ∈ I :=
      (convex_Icc (0 : ℝ) 1).add_smul_sub_mem (a j).property (b j).property t.property
    let γ : I → J → I := fun t j ↦ ⟨_, hmem t j⟩
    have hγ : Continuous γ := continuous_pi fun j ↦ Continuous.subtype_mk
      (continuous_const.add (continuous_subtypeVal.mul continuous_const)) _
    have γ0 : γ 0 = a := funext fun j ↦ Subtype.ext (by simp [γ])
    have γ1 : γ 1 = b := funext fun j ↦ Subtype.ext (by simp [γ])
    have γc (t j) (he : a j = b j) : γ t j = a j := Subtype.ext (by simp [γ, he])
    have := segment_const (fun g ↦ {t | ∀ β, F β (γ t) = γ t (ρ (β, g))}) T hT
      (fun g _ ↦ by
        rw [ofPred_forall]
        exact isClosed_iInter fun β ↦ isClosed_eq ((hF β).comp hγ)
          ((continuous_apply _).comp hγ))
      (fun g hg g' hg' t h1 h2 ↦ by
        by_contra hne
        obtain ⟨β, e1, e2, e3⟩ := hab g hg g' hg' hne
        apply e3
        rw [← γc t _ e1, ← γc t _ e2, ← h1 β, ← h2 β])
      (fun t ↦ h (γ t)) g hg (by
        change ∀ β, F β (γ 0) = γ 0 (ρ (β, g))
        rw [γ0]
        exact ha)
    rw [← γ1]
    exact this
  obtain ⟨β0⟩ : Nonempty B := inferInstance
  set z0 := m β0 0 with hz0
  have hz0W : z0 ∈ W := hmW β0 0
  obtain ⟨g, hg, hgz⟩ := h z0
  refine ⟨g, hg, ?_⟩
  have onW : ∀ z1 ∈ W, ∀ β, F β z1 = z1 (ρ (β, g)) := by
    intro z1 hz1
    have wit : ∀ z ∈ W, ∀ p : T × T, p.1 ≠ p.2 →
        ∃ β, z (ρ (β, p.1.val)) ≠ z (ρ (β, p.2.val)) := fun z hz p hp ↦
      hz _ p.1.property _ p.2.property fun e ↦ hp (Subtype.ext e)
    have : Countable T := hT.to_subtype
    let w : (z : J → I) → z ∈ W → T × T → B := fun z hz p ↦
      if hp : p.1 ≠ p.2 then (wit z hz p hp).choose else β0
    have hw (z : J → I) (hz : z ∈ W) (g g' : G) (hg : g ∈ T) (hg' : g' ∈ T) (hne : g ≠ g') :
        z (ρ (w z hz (⟨g, hg⟩, ⟨g', hg'⟩), g)) ≠
          z (ρ (w z hz (⟨g, hg⟩, ⟨g', hg'⟩), g')) := by
      have hp : (⟨g, hg⟩ : T) ≠ ⟨g', hg'⟩ := fun e ↦ hne (Subtype.ext_iff.mp e)
      simp only [w, dite_eq_left hp]
      exact (wit z hz (⟨g, hg⟩, ⟨g', hg'⟩) hp).choose_spec
    obtain ⟨β, hβ⟩ : ∃ β, β ∉ range (w z0 hz0W) ∪ range (w z1 hz1) := by
      by_contra hn
      push Not at hn
      exact not_countable_univ (α := B)
        (((countable_range _).union (countable_range _)).mono fun x _ ↦ hn x)
    have h1 := seg z0 (m β z0) (fun g hg g' hg' hne ↦ by
      have hb : w z0 hz0W (⟨g, hg⟩, ⟨g', hg'⟩) ≠ β := fun e ↦ hβ (.inl ⟨_, e⟩)
      exact ⟨_, (m_off β z0 _ g hb).symm, (m_off β z0 _ g' hb).symm,
        hw z0 hz0W g g' hg hg' hne⟩) g hg hgz
    have h2 := seg (m β z0) (m β z1) (fun g hg g' hg' hne ↦
      ⟨β, by rw [m_at β z0 g hg, m_at β z1 g hg],
        by rw [m_at β z0 g' hg', m_at β z1 g' hg'],
        by rw [m_at β z0 g hg, m_at β z0 g' hg']; exact hc g hg g' hg' hne⟩) g hg h1
    refine seg (m β z1) z1 (fun g hg g' hg' hne ↦ ?_) g hg h2
    have hb : w z1 hz1 (⟨g, hg⟩, ⟨g', hg'⟩) ≠ β := fun e ↦ hβ (.inr ⟨_, e⟩)
    refine ⟨_, m_off β z1 _ g hb, m_off β z1 _ g' hb, ?_⟩
    rw [m_off β z1 _ g hb, m_off β z1 _ g' hb]
    exact hw z1 hz1 g g' hg hg' hne
  have hdense : Dense W := by
    refine dense_iff_inter_open.mpr fun O hO ⟨z, hz⟩ ↦ ?_
    obtain ⟨E, V, hV, hsub⟩ := isOpen_pi_iff.mp hO z hz
    obtain ⟨β, hβ⟩ : ∃ β, ∀ g, ρ (β, g) ∉ E := by
      by_contra hn
      push Not at hn
      choose f hf using hn
      have : Finite B := Finite.of_injective (β := E) (fun β ↦ ⟨ρ (β, f β), hf β⟩)
        fun β β' e ↦ (Prod.mk.inj (hρ (Subtype.ext_iff.mp e))).1
      exact not_countable (α := B) inferInstance
    refine ⟨m β z, hsub fun j hj ↦ ?_, hmW β z⟩
    have : m β z j = z j := by
      refine extend_apply' _ _ _ ?_
      rintro ⟨g, rfl⟩
      exact hβ g.val hj
    rw [this]
    exact (hV j hj).2
  intro z β
  exact congrFun ((hF β).ext_on hdense (continuous_apply _) fun z hz ↦ onW z hz β) z

/-! ### The group -/

/-- The restricted wreath product of `H` by `Γ`. -/
private structure Wr (Γ H : Type) [AddCommGroup Γ] [AddCommGroup H] where
  f : Γ →₀ H
  γ : Γ

section Wreath

variable {Γ H : Type} [AddCommGroup Γ] [AddCommGroup H]

private theorem Wr.ext' {a b : Wr Γ H} (h1 : ∀ x, a.f x = b.f x) (h2 : a.γ = b.γ) : a = b := by
  obtain ⟨af, ag⟩ := a
  obtain ⟨bf, bg⟩ := b
  obtain rfl : af = bf := Finsupp.ext h1
  subst h2
  rfl

private noncomputable def shift (c : Γ) (f : Γ →₀ H) : Γ →₀ H :=
  Finsupp.equivMapDomain (Equiv.addRight (-c)) f

private theorem shift_apply (c : Γ) (f : Γ →₀ H) (x : Γ) : shift c f x = f (x + c) := by
  simp [shift]

private noncomputable instance : Mul (Wr Γ H) := ⟨fun a b ↦ ⟨a.f + shift a.γ b.f, a.γ + b.γ⟩⟩
private noncomputable instance : One (Wr Γ H) := ⟨⟨0, 0⟩⟩
private noncomputable instance : Inv (Wr Γ H) := ⟨fun a ↦ ⟨-shift (-a.γ) a.f, -a.γ⟩⟩

private theorem mul_f (a b : Wr Γ H) (x : Γ) : (a * b).f x = a.f x + b.f (x + a.γ) := by
  change (a.f + shift a.γ b.f) x = _
  rw [Finsupp.add_apply, shift_apply]

private theorem mul_γ (a b : Wr Γ H) : (a * b).γ = a.γ + b.γ := rfl

private noncomputable instance : Group (Wr Γ H) where
  mul_assoc a b c := Wr.ext' (fun x ↦ by simp only [mul_f, mul_γ, add_assoc])
    (by simp only [mul_γ, add_assoc])
  one_mul a := Wr.ext' (fun x ↦ by
      rw [mul_f]
      change 0 + a.f (x + 0) = a.f x
      rw [zero_add, add_zero])
    (zero_add _)
  mul_one a := Wr.ext' (fun x ↦ by
      rw [mul_f]
      change a.f x + 0 = a.f x
      rw [add_zero])
    (add_zero _)
  inv_mul_cancel a := Wr.ext' (fun x ↦ by
      rw [mul_f]
      change (-shift (-a.γ) a.f) x + a.f (x + -a.γ) = 0
      rw [Finsupp.neg_apply, shift_apply, neg_add_cancel])
    (neg_add_cancel _)

private noncomputable def pos (x : Wr Γ H) : H := x.f 0

private noncomputable def cos (x : Wr Γ H) : (Γ →₀ H) × Γ := (x.f.erase 0, x.γ)

private theorem eq_of_cos_pos {x y : Wr Γ H} (h1 : cos x = cos y) (h2 : pos x = pos y) :
    x = y := by
  refine Wr.ext' (fun z ↦ ?_) (Prod.mk.inj h1).2
  by_cases hz : z = 0
  · rw [hz]
    exact h2
  · have := DFunLike.congr_fun (Prod.mk.inj h1).1 z
    rwa [Finsupp.erase_ne hz, Finsupp.erase_ne hz] at this

private noncomputable def δ (h : H) : Wr Γ H := ⟨Finsupp.single 0 h, 0⟩

private theorem δ_mul_f (h : H) (g : Wr Γ H) (x : Γ) :
    (δ h * g).f x = Finsupp.single 0 h x + g.f x := by
  rw [mul_f]
  change _ + g.f (x + 0) = _
  rw [add_zero]
  rfl

private theorem cos_δ_mul (h : H) (g : Wr Γ H) : cos (δ h * g) = cos g := by
  refine Prod.ext (Finsupp.ext fun x ↦ ?_) (zero_add _)
  change (δ h * g).f.erase 0 x = g.f.erase 0 x
  by_cases hx : x = 0
  · simp [hx]
  · rw [Finsupp.erase_ne hx, Finsupp.erase_ne hx, δ_mul_f, Finsupp.single_eq_of_ne hx, zero_add]

private theorem pos_δ_mul (h : H) (g : Wr Γ H) : pos (δ h * g) = h + pos g := by
  unfold pos
  rw [δ_mul_f, Finsupp.single_eq_same]

end Wreath

section Letters

variable {Λ H : Type} [AddCommGroup H]

private noncomputable def d (α : Λ) : Wr (Λ →₀ ZMod 2) H := ⟨0, Finsupp.single α 1⟩

private def used (g : Wr (Λ →₀ ZMod 2) H) : Set Λ :=
  ↑g.γ.support ∪ ⋃ x ∈ g.f.support, (↑x.support : Set Λ)

private theorem used_countable (g : Wr (Λ →₀ ZMod 2) H) : (used g).Countable :=
  (Finset.countable_toSet _).union <|
    g.f.support.countable_toSet.biUnion fun _ _ ↦ Finset.countable_toSet _

private theorem d_mul_f (α : Λ) (g : Wr (Λ →₀ ZMod 2) H) (x : Λ →₀ ZMod 2) :
    (d α * g).f x = g.f (x + Finsupp.single α 1) := by
  rw [mul_f]
  change 0 + _ = _
  rw [zero_add]
  rfl

private theorem f_single {α : Λ} {g : Wr (Λ →₀ ZMod 2) H} (h : α ∉ used g) :
    g.f (Finsupp.single α 1) = 0 := by
  by_contra hn
  refine h (.inr (mem_biUnion (Finsupp.mem_support_iff.mpr hn) ?_))
  simp

private theorem pos_d_mul {α : Λ} {g : Wr (Λ →₀ ZMod 2) H} (h : α ∉ used g) :
    pos (d α * g) = 0 := by
  unfold pos
  rw [d_mul_f, zero_add, f_single h]

private theorem γ_apply {α : Λ} {g : Wr (Λ →₀ ZMod 2) H} (h : α ∉ used g) : g.γ α = 0 := by
  by_contra hn
  exact h (.inl (Finsupp.mem_support_iff.mpr hn))

private theorem cos_d_inj {α α' : Λ} {g g' : Wr (Λ →₀ ZMod 2) H} (h : α ∉ used g)
    (h' : α ∉ used g') (he : cos (d α * g) = cos (d α' * g')) : α = α' ∧ g = g' := by
  classical
  have hγ : Finsupp.single α 1 + g.γ = Finsupp.single α' 1 + g'.γ := (Prod.mk.inj he).2
  have hα : α = α' := by
    have := DFunLike.congr_fun hγ α
    rw [Finsupp.add_apply, Finsupp.add_apply, γ_apply h, γ_apply h', add_zero, add_zero,
      Finsupp.single_eq_same] at this
    by_contra hn
    rw [Finsupp.single_eq_of_ne hn] at this
    exact one_ne_zero this
  subst hα
  refine ⟨rfl, Wr.ext' (fun y ↦ ?_) (add_left_cancel hγ)⟩
  by_cases hy : y = Finsupp.single α 1
  · rw [hy, f_single h, f_single h']
  · have hx : y - Finsupp.single α 1 ≠ 0 := sub_ne_zero.mpr hy
    have := DFunLike.congr_fun (Prod.mk.inj he).1 (y - Finsupp.single α 1)
    change (d α * g).f.erase 0 _ = (d α * g').f.erase 0 _ at this
    rwa [Finsupp.erase_ne hx, Finsupp.erase_ne hx, d_mul_f, d_mul_f, sub_add_cancel] at this

private theorem letter_eq {α : Λ} {g : Wr (Λ →₀ ZMod 2) H}
    {c : ((Λ →₀ ZMod 2) →₀ H) × (Λ →₀ ZMod 2)} (he : c = cos (d α * g)) :
    Finsupp.single α 1 = c.2 - g.γ := by
  rw [he]
  exact (add_sub_cancel_right _ _).symm

private theorem mk_letters_le (g : Wr (Λ →₀ ZMod 2) H)
    (c : ((Λ →₀ ZMod 2) →₀ H) × (Λ →₀ ZMod 2)) : {α : Λ | c = cos (d α * g)}.Subsingleton :=
  fun _ h _ h' ↦ Finsupp.single_left_injective (b := (1 : ZMod 2)) one_ne_zero
    ((letter_eq h).trans (letter_eq h').symm)

end Letters

/-! ### Transfinite choices -/

private theorem exists_order (R : Type) {μ : Cardinal.{0}} (hR : #R ≤ μ) :
    ∃ lt : R → R → Prop, IsWellOrder R lt ∧ ∀ r, #{r' | lt r' r} < μ := by
  obtain ⟨lt, hw, he⟩ := Cardinal.exists_ord_eq R
  exact ⟨lt, hw, fun r ↦ (card_typein_lt r he).trans_le hR⟩

private theorem mk_prior_lt {R Z : Type} {μ κ : Cardinal.{0}} (hμ : ℵ₀ ≤ μ) (hκ : κ < μ)
    (s : Set R) (hs : #s < μ) (D : R → Set Z) (hD : ∀ r, #(D r) ≤ κ) :
    #(⋃ r ∈ s, D r : Set Z) < μ :=
  (mk_biUnion_le D s).trans_lt <| mul_lt_of_lt hμ hs <|
    (ciSup_le' fun r : s ↦ hD r.val).trans_lt hκ

private theorem exists_recursion {R Z : Type} {μ κ : Cardinal.{0}} (hμ : ℵ₀ ≤ μ) (hκ : κ < μ)
    (hR : #R ≤ μ) (Spec : R → Set Z → Set Z → Prop)
    (hex : ∀ r (prior : Set Z), #prior < μ → ∃ new : Set Z, #new ≤ κ ∧ Spec r prior new) :
    ∃ (lt : R → R → Prop) (D : R → Set Z), IsWellOrder R lt ∧
      ∀ r, Spec r (⋃ r' ∈ {r' | lt r' r}, D r') (D r) := by
  classical
  obtain ⟨lt, hw, hlt⟩ := exists_order R hR
  let step : (r : R) → ((r' : R) → lt r' r → {s : Set Z // #s ≤ κ}) → {s : Set Z // #s ≤ κ} :=
    fun r ih ↦
      if h : ∃ new : Set Z, #new ≤ κ ∧
          Spec r (⋃ r', ⋃ h : lt r' r, (ih r' h).val) new then
        ⟨h.choose, h.choose_spec.1⟩
      else ⟨∅, by simp⟩
  let D' : R → {s : Set Z // #s ≤ κ} := hw.wf.fix step
  refine ⟨lt, fun r ↦ (D' r).val, hw, fun r ↦ ?_⟩
  have h := hex r (⋃ r' ∈ {r' | lt r' r}, (D' r').val)
    (mk_prior_lt hμ hκ _ (hlt r) _ fun r' ↦ (D' r').property)
  have he : D' r = step r fun r' _ ↦ D' r' := hw.wf.fix_eq step r
  have h' : ∃ new : Set Z, #new ≤ κ ∧ Spec r (⋃ r', ⋃ _ : lt r' r, (D' r').val) new := h
  change Spec r (⋃ r', ⋃ _ : lt r' r, (D' r').val) (D' r).val
  rw [he]
  simp only [step, dite_eq_left h']
  exact h'.choose_spec.2

private theorem exists_notMem {Λ : Type} {s : Set Λ} {t : Set Λ} (h : #s < #t) :
    ∃ α ∈ t, α ∉ s := by
  by_contra hn
  push Not at hn
  exact h.not_ge (mk_le_mk_of_subset hn)

private theorem exists_fresh {R Λ : Type} {κ : Cardinal.{0}} (hℵ : ℵ₀ ≤ κ) (hκ : κ < #Λ)
    (hR : #R ≤ #Λ) (N : R → Set Λ) (hN : ∀ r, #(N r) ≤ κ) :
    ∃ a : R → Λ, (∀ r, a r ∉ N r) ∧
      ∀ r r', r ≠ r' → a r ≠ a r' ∧ (a r ∉ N r' ∨ a r' ∉ N r) := by
  have hμ : ℵ₀ ≤ #Λ := hℵ.trans hκ.le
  obtain ⟨lt, D, hw, hD⟩ := exists_recursion (R := R) (Z := Λ) hμ hκ hR
    (fun r prior new ↦ ∃ α, α ∉ N r ∧ α ∉ prior ∧ new = insert α (N r))
    (fun r prior hp ↦ by
      have hu : #(N r ∪ prior : Set Λ) < #(univ : Set Λ) := by
        rw [mk_univ]
        exact (mk_union_le _ _).trans_lt (add_lt_of_lt hμ ((hN r).trans_lt hκ) hp)
      obtain ⟨α, -, hα⟩ := exists_notMem hu
      refine ⟨insert α (N r), ?_, α, fun h ↦ hα (.inl h), fun h ↦ hα (.inr h), rfl⟩
      exact mk_insert_le.trans (add_le_of_le hℵ (hN r) (one_le_aleph0.trans hℵ)))
  choose a h1 h2 h3 using hD
  have key : ∀ r r', lt r' r → a r ∉ N r' ∧ a r ≠ a r' := by
    intro r r' h
    have hsub : insert (a r') (N r') ⊆ ⋃ x ∈ {x | lt x r}, D x := by
      rw [← h3 r']
      exact subset_biUnion_of_mem (u := D) (show r' ∈ {x | lt x r} from h)
    exact ⟨fun hn ↦ h2 r (hsub (.inr hn)), fun he ↦ h2 r (hsub (.inl he))⟩
  refine ⟨a, h1, fun r r' hne ↦ ?_⟩
  rcases trichotomous_of lt r r' with h | h | h
  · exact ⟨(key r' r h).2.symm, .inr (key r' r h).1⟩
  · exact (hne h).elim
  · exact ⟨(key r r' h).2, .inl (key r r' h).1⟩

/-! ### The space -/

private abbrev Gp (Λ B : Type) := Wr (Λ →₀ ZMod 2) (B → ℝ)

private abbrev Cs (Λ B : Type) := ((Λ →₀ ZMod 2) →₀ (B → ℝ)) × (Λ →₀ ZMod 2)

private abbrev Bk (B T : Type) := (T ⊕ B) × T

private abbrev Co (Λ B T : Type) := (Bk B T ⊕ Λ) × Gp Λ B

private abbrev Req (Λ B T : Type) := {s : ℕ → Co Λ B T // Injective s} × (ℕ → I)

private abbrev Vf (B : Type) := C(B → ℝ, I)

private abbrev Fn (Λ B T : Type) := (ℕ → Co Λ B T) × C(ℕ → I, I)

private abbrev Zs (Λ B : Type) := ((Λ × Cs Λ B) × Vf B) ⊕ Λ

section Space

variable {Λ B T : Type}

private def ev (f : Fn Λ B T) (z : Co Λ B T → I) : I := f.2 (z ∘ f.1)

private theorem continuous_ev (f : Fn Λ B T) : Continuous (ev f) :=
  f.2.continuous.comp (continuous_pi fun n ↦ continuous_apply (f.1 n))

private noncomputable def jm (φ0 : Bk B T → Cs Λ B → Vf B) (x : Gp Λ B) (β : Bk B T) : I :=
  φ0 β (cos x) (pos x)

private noncomputable def Val (φ0 : Bk B T → Cs Λ B → Vf B) (φ1 : Λ → Cs Λ B → Vf B)
    (x : Gp Λ B) (p : Co Λ B T) : I :=
  Sum.elim φ0 φ1 p.1 (cos (x * p.2)) (pos (x * p.2))

private def Good (prior new : Set (Zs Λ B)) : Prop :=
  (∀ p q, .inl p ∈ new → .inl q ∈ new → p.1 = q.1 → p = q) ∧
    ∀ p, .inl p ∈ new → ∀ q, .inl q ∈ prior → p.1 ≠ q.1

/-- The step which realises the prescription `r` at a new letter. -/
private def Realises (a : Λ × Req Λ B T → Λ) (r : Req Λ B T) (prior new : Set (Zs Λ B)) : Prop :=
  Good prior new ∧ ∃ α, .inr α ∈ new ∧ .inr α ∉ prior ∧ (∃ τ, a (τ, r) = α) ∧
    ∀ n i g, r.1.val n = (.inr i, g) →
      .inl ((i, cos (d α * g)), ContinuousMap.const _ (r.2 n)) ∈ new

/-- The step which excludes an injection satisfying the equations given by `F` and `v`. -/
private def Excludes (φ0 : Bk B T → Cs Λ B → Vf B) (i : Λ) (F : Bk B T → Fn Λ B T)
    (v : Fn Λ B T) (prior new : Set (Zs Λ B)) : Prop :=
  Good prior new ∧ ∀ φ1 : Λ → Cs Λ B → Vf B, (∀ p, .inl p ∈ new → φ1 p.1.1 p.1.2 = p.2) →
    ∀ h : Gp Λ B → Gp Λ B, Injective h →
    (∀ x β, ev (F β) (Val φ0 φ1 x) = jm φ0 (h x) β) →
    (∀ x, ev v (Val φ0 φ1 x) = φ1 i (cos (h x)) (pos (h x))) →
    (∀ r : Req Λ B T, ∃ A : Set Λ, #A = #Λ ∧
      ∀ α ∈ A, ∀ n, Val φ0 φ1 (d α) (r.1.val n) = r.2 n) → False

private theorem mk_cells_lt {μ : Cardinal.{0}} (prior : Set (Zs Λ B)) (h : #prior < μ) :
    #{q : (Λ × Cs Λ B) × Vf B | .inl q ∈ prior} < μ :=
  (mk_preimage_of_injective Sum.inl prior Sum.inl_injective).trans_lt h

private theorem sizes (κ : Cardinal.{0}) (hℵ : ℵ₀ ≤ κ) (h𝔠 : 𝔠 ≤ 2 ^ κ) (hT : #T = κ)
    (hΛ : #Λ = 2 ^ κ) (hHκ : #(B → ℝ) ≤ κ) (hBκ : #B ≤ κ) :
    #(Cs Λ B) ≤ 2 ^ κ ∧ #(Bk B T) ≤ κ ∧ #(Req Λ B T) ≤ 2 ^ κ ∧ #(Fn Λ B T) ≤ 2 ^ κ ∧
      #(Bk B T → Fn Λ B T) ≤ 2 ^ κ := by
  set μ : Cardinal.{0} := 2 ^ κ with hμdef
  have hκμ : κ < μ := cantor κ
  have hμ : ℵ₀ ≤ μ := hℵ.trans hκμ.le
  have hμκ : μ ^ κ = μ := by rw [hμdef, ← power_mul, mul_eq_self hℵ]
  have hμℵ : μ ^ ℵ₀ = μ := by rw [hμdef, ← power_mul, mul_eq_left hℵ hℵ aleph0_ne_zero]
  have : Infinite Λ := infinite_iff.mpr (hΛ ▸ hμ)
  let Γ := Λ →₀ ZMod 2
  let G := Gp Λ B
  let Cos := Cs Λ B
  let B0 := Bk B T
  let J := Co Λ B T
  have hΓ : #Γ = μ := by
    change #(Λ →₀ ZMod 2) = μ
    rw [mk_finsupp_lift_of_infinite, lift_id, lift_id, hΛ]
    exact max_eq_left ((lt_aleph0_of_finite (ZMod 2)).le.trans hμ)
  have : Infinite Γ := infinite_iff.mpr (hΓ ▸ hμ)
  have hfs : #(Γ →₀ (B → ℝ)) ≤ μ := by
    have h1 : #(Γ →₀ (B → ℝ)) ≤ #(Finset (Γ × (B → ℝ))) :=
      mk_le_of_injective (Finsupp.graph_injective Γ (B → ℝ))
    rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id, hΓ] at h1
    exact h1.trans (mul_le_of_le hμ le_rfl (hHκ.trans hκμ.le))
  have hCos : #Cos ≤ μ := by
    change #((Γ →₀ (B → ℝ)) × Γ) ≤ μ
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le hμ hfs hΓ.le
  have hG : #G ≤ μ :=
    (mk_le_of_injective (f := fun g : G ↦ (g.f, g.γ)) fun a b h ↦
      Wr.ext' (fun x ↦ DFunLike.congr_fun (Prod.mk.inj h).1 x) (Prod.mk.inj h).2).trans hCos
  have hB0 : #B0 ≤ κ := by
    change #((T ⊕ B) × T) ≤ κ
    simp only [mk_prod, mk_sum, lift_id, hT]
    exact mul_le_of_le hℵ (add_le_of_le hℵ le_rfl hBκ) le_rfl
  have hJ : #J ≤ μ := by
    change #((B0 ⊕ Λ) × G) ≤ μ
    simp only [mk_prod, mk_sum, lift_id, hΛ]
    exact mul_le_of_le hμ (add_le_of_le hμ (hB0.trans hκμ.le) le_rfl) hG
  have hI : #I ≤ 𝔠 := (mk_subtype_le _).trans mk_real.le
  have hseq : #(ℕ → I) ≤ 𝔠 := by
    rw [mk_arrow, lift_id, lift_id, mk_nat]
    exact (power_le_power_right hI).trans continuum_power_aleph0.le
  have hsJ : #(ℕ → J) ≤ μ := by
    rw [mk_arrow, lift_id, lift_id, mk_nat]
    exact (power_le_power_right hJ).trans hμℵ.le
  have hReq : #(Req Λ B T) ≤ μ := by
    change #({s : ℕ → J // Injective s} × (ℕ → I)) ≤ μ
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le hμ ((mk_subtype_le _).trans hsJ) (hseq.trans h𝔠)
  have hFn : #(Fn Λ B T) ≤ μ := by
    change #((ℕ → J) × C(ℕ → I, I)) ≤ μ
    rw [mk_prod, lift_id, lift_id]
    refine mul_le_of_le hμ hsJ (le_trans ?_ h𝔠)
    obtain ⟨D, hD, hd⟩ := exists_countable_dense (ℕ → I)
    have : Countable D := hD.to_subtype
    have h1 : #C(ℕ → I, I) ≤ #(D → I) := by
      refine mk_le_of_injective (f := fun φ x ↦ φ x.val) fun φ ψ h ↦ ?_
      exact ContinuousMap.coe_injective (φ.continuous.ext_on hd ψ.continuous
        fun x hx ↦ congrFun h ⟨x, hx⟩)
    refine h1.trans ?_
    rw [mk_arrow, lift_id, lift_id]
    exact (power_le_power_right hI).trans ((power_le_power_left continuum_ne_zero
      mk_le_aleph0).trans_eq continuum_power_aleph0)
  refine ⟨hCos, hB0, hReq, hFn, ?_⟩
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right hFn).trans ((power_le_power_left
    (aleph0_pos.trans_le hμ).ne' hB0).trans_eq hμκ)

/-- The functions on the first block of coordinates. -/
private theorem exists_first_block [Uncountable T] (κ : Cardinal.{0}) (hℵ : ℵ₀ ≤ κ)
    (hκΛ : κ < #Λ) (hT : #T = κ) (hCos : #(Cs Λ B) ≤ 2 ^ κ) (hR : #(Λ × Req Λ B T) ≤ #Λ) :
    ∃ (a : Λ × Req Λ B T → Λ) (φ0 : Bk B T → Cs Λ B → Vf B),
      (∀ r, Injective fun τ ↦ a (τ, r)) ∧
      (∀ (r : Λ × Req Λ B T) (n : ℕ) (β : Bk B T) (g : Gp Λ B), r.2.1.val n = (.inl β, g) →
        φ0 β (cos (d (a r) * g)) = ContinuousMap.const _ (r.2.2 n)) ∧
      Injective (jm φ0) := by
  classical
  let G := Gp Λ B
  let Cos := Cs Λ B
  let B0 := Bk B T
  let N : Λ × Req Λ B T → Set Λ := fun r ↦ ⋃ n, used (r.2.1.val n).2
  obtain ⟨a, haN, hadis⟩ := exists_fresh hℵ hκΛ hR N fun r ↦
    ((countable_iUnion fun n ↦ used_countable _).le_aleph0).trans hℵ
  have haN' (r : Λ × Req Λ B T) (n : ℕ) : a r ∉ used (r.2.1.val n).2 := fun h ↦
    haN r (mem_iUnion.mpr ⟨n, h⟩)
  have uniq : ∀ (r r' : Λ × Req Λ B T) (n n' : ℕ),
      cos (d (a r) * (r.2.1.val n).2) = cos (d (a r') * (r'.2.1.val n').2) →
      r = r' ∧ (r.2.1.val n).2 = (r'.2.1.val n').2 := by
    intro r r' n n' he
    by_cases hr : r = r'
    · subst hr
      exact ⟨rfl, (cos_d_inj (haN' r n) (haN' r n') he).2⟩
    · obtain ⟨hne, h | h⟩ := hadis r r' hr
      · exact (hne (cos_d_inj (haN' r n) (fun h' ↦ h (mem_iUnion.mpr ⟨n', h'⟩)) he).1).elim
      · exact (hne (cos_d_inj (haN' r' n') (fun h' ↦ h (mem_iUnion.mpr ⟨n, h'⟩))
          he.symm).1.symm).elim
  -- the first block of functions
  obtain ⟨str⟩ : Nonempty (Cos ↪ Set T) := by
    refine (Cardinal.le_def _ _).mp ?_
    rw [mk_set, hT]
    exact hCos
  let sq : ℝ → I := fun x ↦ ⟨(1 + Real.exp x)⁻¹, by positivity,
    inv_le_one_of_one_le₀ (le_add_of_nonneg_right (Real.exp_pos x).le)⟩
  have hsq : Continuous sq := Continuous.subtype_mk
    ((continuous_const.add Real.continuous_exp).inv₀ fun x ↦
      (add_pos one_pos (Real.exp_pos x)).ne') _
  have hsqi : Injective sq := fun x y h ↦ by
    have : (1 + Real.exp x)⁻¹ = (1 + Real.exp y)⁻¹ := congrArg Subtype.val h
    exact Real.exp_injective (add_left_cancel (inv_injective this))
  let free : T ⊕ B → Cos → C(B → ℝ, I) := fun s c ↦
    Sum.elim (fun t ↦ ContinuousMap.const _ (if t ∈ str c then 1 else 0))
      (fun b ↦ ⟨fun h ↦ sq (h b), hsq.comp (continuous_apply b)⟩) s
  let Fixed : B0 → Cos → (Λ × Req Λ B T) × ℕ → Prop := fun β c p ↦
    (p.1.2.1.val p.2).1 = .inl β ∧ cos (d (a p.1) * (p.1.2.1.val p.2).2) = c
  let φ0 : B0 → Cos → C(B → ℝ, I) := fun β c ↦
    if h : ∃ p, Fixed β c p then ContinuousMap.const _ (h.choose.1.2.2 h.choose.2)
    else free β.1 c
  have P0 : ∀ (r : Λ × Req Λ B T) (n : ℕ) (β : B0) (g : G), r.2.1.val n = (.inl β, g) →
      φ0 β (cos (d (a r) * g)) = ContinuousMap.const _ (r.2.2 n) := by
    intro r n β g he
    have h : ∃ p, Fixed β (cos (d (a r) * g)) p :=
      ⟨(r, n), by simp [Fixed, he]⟩
    simp only [φ0, dite_eq_left h]
    obtain ⟨h1, h2⟩ := h.choose_spec
    have h2' : cos (d (a h.choose.1) * (h.choose.1.2.1.val h.choose.2).2) =
        cos (d (a r) * (r.2.1.val n).2) := by rw [h2, he]
    obtain ⟨hr, hg⟩ := uniq _ _ _ _ h2'
    have hs : h.choose.1.2.1.val h.choose.2 = r.2.1.val n :=
      Prod.ext (h1.trans (by rw [he])) hg
    rw [hr] at hs
    have hn := r.2.1.property hs
    rw [hr, hn]
  let j : G → B0 → I := fun x β ↦ φ0 β (cos x) (pos x)
  have hfix : ∀ c, {β | ∃ p, Fixed β c p}.Countable := by
    intro c
    by_cases h : ∃ β p, Fixed β c p
    · obtain ⟨β0, p0, h0⟩ := h
      have : {β | ∃ p, Fixed β c p} ⊆
          (Sum.inl : B0 → B0 ⊕ Λ) ⁻¹' range fun n ↦ (p0.1.2.1.val n).1 := by
        rintro β ⟨p, hp⟩
        obtain ⟨hr, -⟩ := uniq _ _ _ _ (hp.2.trans h0.2.symm)
        exact ⟨p.2, by rw [← hr]; exact hp.1⟩
      exact ((countable_range _).preimage Sum.inl_injective).mono this
    · refine countable_empty.mono fun β hβ ↦ h ⟨β, hβ⟩
  have hj : Injective j := by
    intro x y hxy
    by_contra hne
    obtain ⟨s, hs⟩ : ∃ s : T ⊕ B, free s (cos x) (pos x) ≠ free s (cos y) (pos y) := by
      by_cases hc : cos x = cos y
      · obtain ⟨b, hb⟩ := Function.ne_iff.mp fun h ↦ hne (eq_of_cos_pos hc h)
        exact ⟨.inr b, fun h ↦ hb (hsqi h)⟩
      · obtain ⟨t, ht⟩ : ∃ t, ¬(t ∈ str (cos x) ↔ t ∈ str (cos y)) := by
          by_contra h
          push Not at h
          exact hc (str.injective (Set.ext h))
        refine ⟨.inl t, fun h ↦ ht ?_⟩
        change (if t ∈ str (cos x) then (1 : I) else 0) = if t ∈ str (cos y) then 1 else 0 at h
        by_cases h1 : t ∈ str (cos x) <;> by_cases h2 : t ∈ str (cos y) <;>
          simp [h1, h2] at h ⊢
    obtain ⟨t, ht⟩ : ∃ t : T, (∀ p, ¬ Fixed (s, t) (cos x) p) ∧
        ∀ p, ¬ Fixed (s, t) (cos y) p := by
      by_contra h
      have hcov : (univ : Set T) ⊆ (fun t ↦ ((s, t) : B0)) ⁻¹'
          ({β | ∃ p, Fixed β (cos x) p} ∪ {β | ∃ p, Fixed β (cos y) p}) := by
        intro t _
        by_contra ht
        simp only [mem_preimage, mem_union, mem_ofPred_eq, not_or, not_exists] at ht
        exact h ⟨t, ht⟩
      exact not_countable_univ (α := T) ((((hfix _).union (hfix _)).preimage
        fun _ _ h ↦ (Prod.mk.inj h).2).mono hcov)
    have := congrFun hxy (s, t)
    change φ0 (s, t) (cos x) (pos x) = φ0 (s, t) (cos y) (pos y) at this
    simp only [φ0, dite_eq_right (not_exists.mpr ht.1), dite_eq_right (not_exists.mpr ht.2)]
      at this
    exact hs this
  refine ⟨a, φ0, fun r τ τ' h ↦ ?_, P0, hj⟩
  by_contra hn
  exact (hadis (τ, r) (τ', r) fun e ↦ hn (Prod.mk.inj e).1).1 h

private theorem exists_realises {κ : Cardinal.{0}} (hℵ : ℵ₀ ≤ κ) (hℵ' : ℵ₀ < κ) (hκΛ : κ < #Λ)
    (a : Λ × Req Λ B T → Λ) (hinj : ∀ r, Injective fun τ ↦ a (τ, r)) (r : Req Λ B T)
    (prior : Set (Zs Λ B)) (hprior : #prior < #Λ) :
    ∃ new : Set (Zs Λ B), #new ≤ κ ∧ Realises a r prior new := by
  classical
  have hμ : ℵ₀ ≤ #Λ := hℵ.trans hκΛ.le
  have : Infinite Λ := infinite_iff.mpr hμ
  let A : Set Λ := range fun τ ↦ a (τ, r)
  have hA : #A = #Λ := mk_range_eq _ (hinj r)
  let B1 : Set Λ := {α | .inr α ∈ prior}
  let B2 : Set Λ := ⋃ n, used (r.1.val n).2
  let B3 : Set Λ := ⋃ n, ⋃ q ∈ {q : (Λ × Cs Λ B) × Vf B | .inl q ∈ prior},
    {α | q.1.2 = cos (d α * (r.1.val n).2)}
  have h1 : #B1 < #Λ :=
    (mk_preimage_of_injective Sum.inr prior Sum.inr_injective).trans_lt hprior
  have h2 : #B2 < #Λ :=
    ((countable_iUnion fun n ↦ used_countable _).le_aleph0.trans hℵ).trans_lt hκΛ
  have h3 : #B3 < #Λ := by
    refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt hμ ?_ ?_)
    · rw [mk_nat]
      exact hℵ.trans_lt hκΛ
    · refine lt_of_le_of_lt (ciSup_le' fun n ↦ ?_) (max_lt (mk_cells_lt prior hprior)
        (hℵ'.trans hκΛ))
      refine (mk_biUnion_le _ _).trans ?_
      refine (mul_le_mul_right (ciSup_le' fun q ↦ (mk_letters_le _ _).countable.le_aleph0)
        _).trans ?_
      exact (mul_le_max _ _).trans (max_le (max_le (le_max_left _ _) (le_max_right _ _))
        (le_max_right _ _))
  obtain ⟨α, hαA, hαB⟩ := exists_notMem (s := B1 ∪ B2 ∪ B3) (t := A) (by
    rw [hA]
    exact (mk_union_le _ _).trans_lt (add_lt_of_lt hμ
      ((mk_union_le _ _).trans_lt (add_lt_of_lt hμ h1 h2)) h3))
  have hfr (n) : α ∉ used (r.1.val n).2 := fun h ↦
    hαB (.inl (.inr (mem_iUnion.mpr ⟨n, h⟩)))
  let C : Set ((Λ × Cs Λ B) × Vf B) := {p | ∃ n i g, r.1.val n = (.inr i, g) ∧
    p = ((i, cos (d α * g)), ContinuousMap.const _ (r.2 n))}
  have hC : C.Countable := by
    refine (countable_range fun n ↦ (((Sum.elim (fun _ ↦ Classical.arbitrary Λ) id
      (r.1.val n).1, cos (d α * (r.1.val n).2)), ContinuousMap.const _ (r.2 n)) :
      (Λ × Cs Λ B) × Vf B)).mono ?_
    rintro p ⟨n, i, g, hn, rfl⟩
    exact ⟨n, by simp [hn]⟩
  refine ⟨insert (.inr α) (Sum.inl '' C), ?_, ⟨?_, ?_⟩, α, mem_insert _ _,
    fun h ↦ hαB (.inl (.inl h)), hαA, fun n i g hn ↦
      mem_insert_of_mem _ ⟨_, ⟨n, i, g, hn, rfl⟩, rfl⟩⟩
  · exact (((hC.image _).insert _).le_aleph0).trans hℵ
  · have mem : ∀ p : (Λ × Cs Λ B) × Vf B, (.inl p : Zs Λ B) ∈ insert (.inr α) (Sum.inl '' C) →
        p ∈ C := by
      rintro p (h | ⟨p', hp', he⟩)
      · exact (Sum.inl_ne_inr h).elim
      · exact Sum.inl.inj he ▸ hp'
    intro p q hp hq he
    obtain ⟨n, i, g, hn, rfl⟩ := mem p hp
    obtain ⟨m, i', g', hm, rfl⟩ := mem q hq
    obtain ⟨hi, hc⟩ := Prod.mk.inj he
    have hg : g = g' := (cos_d_inj (by simpa [hn] using hfr n)
      (by simpa [hm] using hfr m) hc).2
    have : n = m := r.1.property (by rw [hn, hm, hg]; exact congrArg (·, g') (congrArg _ hi))
    subst this
    obtain rfl := hi
    obtain rfl := hg
    rfl
  · rintro p (h | ⟨p', ⟨n, i, g, hn, rfl⟩, he⟩) q hq hpq
    · exact Sum.inl_ne_inr h
    · obtain rfl := Sum.inl.inj he
      refine hαB (.inr (mem_iUnion.mpr ⟨n, mem_biUnion (show q ∈ {q | .inl q ∈ prior} from hq)
        ?_⟩))
      change q.1.2 = cos (d α * (r.1.val n).2)
      rw [← hpq, hn]

/-- If no choice of new values can violate the equations then no new values are needed. -/
private theorem excludes_of_forced {κ : Cardinal.{0}} (hℵ : ℵ₀ ≤ κ) (hκΛ : κ < #Λ)
    (hHκ : #(B → ℝ) ≤ κ) (φ0 : Bk B T → Cs Λ B → Vf B) (hj : Injective (jm φ0)) (i : Λ)
    (F : Bk B T → Fn Λ B T) (v : Fn Λ B T) (prior : Set (Zs Λ B)) (hprior : #prior < #Λ)
    (S : Set (Co Λ B T)) (z0 : Co Λ B T → I) (s : ℕ → Co Λ B T) (hs : Injective s)
    (hS0 : ∀ z : Co Λ B T → I, (∀ n, z (s n) = z0 (s n)) → EqOn z z0 S)
    (Fr : Λ → Prop) (hFr : #{α | ¬ Fr α} < #Λ)
    (tent : Λ → (Λ × Gp Λ B → I) → Co Λ B T → I)
    (htent : ∀ (φ1 : Λ → Cs Λ B → Vf B) (α : Λ),
      tent α (fun p ↦ Val φ0 φ1 (d α) (.inr p.1, p.2)) = Val φ0 φ1 (d α))
    (hcase : ¬ ∃ α w, Fr α ∧ EqOn (tent α w) z0 S ∧
      ¬ ∃ y ∈ {y : Gp Λ B | ∃ q : (Λ × Cs Λ B) × Vf B, .inl q ∈ prior ∧ q.1 = (i, cos y)},
        ∀ β, ev (F β) (tent α w) = jm φ0 y β) :
    ∃ new : Set (Zs Λ B), #new ≤ κ ∧ Excludes φ0 i F v prior new := by
  classical
  have hμ : ℵ₀ ≤ #Λ := hℵ.trans hκΛ.le
  let M : Set (Gp Λ B) :=
    {y | ∃ q : (Λ × Cs Λ B) × Vf B, .inl q ∈ prior ∧ q.1 = (i, cos y)}
  refine ⟨∅, by simp, ⟨fun p q hp ↦ (notMem_empty _ hp).elim,
    fun p hp ↦ (notMem_empty _ hp).elim⟩, fun φ1 _ h hh h1 _ hwit ↦ ?_⟩
  obtain ⟨A, hA, hAn⟩ := hwit (⟨s, hs⟩, z0 ∘ s)
  let A' : Set Λ := {α | α ∈ A ∧ Fr α}
  have hA' : #Λ ≤ #A' := by
    by_contra hn
    have hsub : A ⊆ A' ∪ {α | ¬ Fr α} := fun α hα ↦ by
      by_cases h : Fr α
      · exact .inl ⟨hα, h⟩
      · exact .inr h
    exact ((mk_le_mk_of_subset hsub).trans_lt ((mk_union_le _ _).trans_lt
      (add_lt_of_lt hμ (not_le.mp hn) hFr))).ne hA
  have hM : #M < #Λ := by
    have mem : ∀ y : M, ∃ q : {q : (Λ × Cs Λ B) × Vf B | .inl q ∈ prior},
        q.val.1 = (i, cos y.val) := fun ⟨_, q, hq, he⟩ ↦ ⟨⟨q, hq⟩, he⟩
    choose q hq using mem
    have h1 : #M ≤ #({q : (Λ × Cs Λ B) × Vf B | .inl q ∈ prior} × (B → ℝ)) := by
      refine mk_le_of_injective (f := fun y ↦ (q y, pos y.val)) fun y y' h ↦ ?_
      obtain ⟨h1, h2⟩ := Prod.mk.inj h
      refine Subtype.ext (eq_of_cos_pos ?_ h2)
      have := (hq y).symm.trans ((congrArg (fun q ↦ q.val.1) h1).trans (hq y'))
      exact (Prod.mk.inj this).2
    rw [mk_prod, lift_id, lift_id] at h1
    exact h1.trans_lt (mul_lt_of_lt hμ (mk_cells_lt prior hprior) (hHκ.trans_lt hκΛ))
  have hmaps : ∀ α : A', h (d α.val) ∈ M := by
    rintro ⟨α, hαA, hα⟩
    by_contra hn
    refine hcase ⟨α, fun p ↦ Val φ0 φ1 (d α) (.inr p.1, p.2), hα, ?_, ?_⟩
    · rw [htent φ1 α]
      exact hS0 _ fun n ↦ hAn α hαA n
    · rw [htent φ1 α]
      rintro ⟨y, hyM, hy⟩
      have : h (d α) = y := hj (funext fun β ↦ by rw [← h1, hy])
      exact hn (this ▸ hyM)
  have : #A' ≤ #M := by
    refine mk_le_of_injective (f := fun α ↦ (⟨_, hmaps α⟩ : M)) fun α α' e ↦ ?_
    have h2 := hh (Subtype.ext_iff.mp e)
    exact Subtype.ext (Finsupp.single_left_injective (b := (1 : ZMod 2)) one_ne_zero
      (congrArg Wr.γ h2))
  exact (hA'.trans this).not_gt hM

/-- New values which violate the equations. -/
private theorem excludes_of_choice {κ : Cardinal.{0}} (hℵ : ℵ₀ ≤ κ)
    (φ0 : Bk B T → Cs Λ B → Vf B) (hj : Injective (jm φ0)) (i : Λ)
    (F : Bk B T → Fn Λ B T) (hidx : ∀ β n g, (F β).1 n ≠ (.inr i, g)) (v : Fn Λ B T)
    (prior : Set (Zs Λ B)) (S : Set (Co Λ B T)) (z0 : Co Λ B T → I)
    (forced : ∀ z : Co Λ B T → I, EqOn z z0 S → ∀ g, (∃ n, v.1 n = (.inr i, g)) →
      ∃ β, ev (F β) z ≠ z (.inl β, g))
    (Pos : Set (Λ × Gp Λ B))
    (hPosdef : Pos = {p | (∃ β n, (F β).1 n = (.inr p.1, p.2)) ∨ ∃ n, v.1 n = (.inr p.1, p.2)})
    (hPos : #Pos ≤ κ) (α : Λ) (hα1 : ∀ p ∈ Pos, α ∉ used p.2)
    (hα2 : ∀ p ∈ Pos, ∀ q : (Λ × Cs Λ B) × Vf B, .inl q ∈ prior → q.1.2 ≠ cos (d α * p.2))
    (w : Λ × Gp Λ B → I) (zt : Co Λ B T → I)
    (hzl : ∀ β g, zt (.inl β, g) = φ0 β (cos (d α * g)) (pos (d α * g)))
    (hzr : ∀ i' g, zt (.inr i', g) = w (i', g)) (hw : EqOn zt z0 S)
    (hno : ¬ ∃ y ∈ {y : Gp Λ B | ∃ q : (Λ × Cs Λ B) × Vf B, .inl q ∈ prior ∧ q.1 = (i, cos y)},
      ∀ β, ev (F β) zt = jm φ0 y β) :
    ∃ new : Set (Zs Λ B), #new ≤ κ ∧ Excludes φ0 i F v prior new := by
  classical
  let G := Gp Λ B
  let M : Set (Gp Λ B) :=
    {y | ∃ q : (Λ × Cs Λ B) × Vf B, .inl q ∈ prior ∧ q.1 = (i, cos y)}
  let base : (Λ × G) → (Λ × Cs Λ B) × Vf B := fun p ↦
    ((p.1, cos (d α * p.2)), ContinuousMap.const _ (w p))
  have base_inj : ∀ p ∈ Pos, ∀ p' ∈ Pos, (base p).1 = (base p').1 → p = p' := by
    intro p hp p' hp' h
    obtain ⟨h1, h2⟩ := Prod.mk.inj h
    exact Prod.ext h1 (cos_d_inj (hα1 p hp) (hα1 p' hp') h2).2
  have base_new : ∀ p ∈ Pos, ∀ q : (Λ × Cs Λ B) × Vf B, .inl q ∈ prior → (base p).1 ≠ q.1 :=
    fun p hp q hq h ↦ hα2 p hp q hq (congrArg Prod.snd h).symm
  have agree : ∀ φ1 : Λ → Cs Λ B → Vf B, (∀ p ∈ Pos, φ1 p.1 (cos (d α * p.2)) 0 = w p) →
      (∀ β, ev (F β) (Val φ0 φ1 (d α)) = ev (F β) zt) ∧
      ev v (Val φ0 φ1 (d α)) = ev v zt := by
    intro φ1 h
    have key : ∀ p : Co Λ B T, (∀ i' g, p = (.inr i', g) → (i', g) ∈ Pos) →
        Val φ0 φ1 (d α) p = zt p := by
      rintro ⟨β | i', g⟩ hp
      · exact (hzl β g).symm
      · have hm := hp i' g rfl
        rw [hzr]
        change φ1 i' (cos (d α * g)) (pos (d α * g)) = w (i', g)
        rw [pos_d_mul (hα1 _ hm)]
        exact h _ hm
    rw [hPosdef] at key
    refine ⟨fun β ↦ congrArg (F β).2 (funext fun n ↦ key _ fun i' g e ↦ .inl ⟨β, n, e⟩),
      congrArg v.2 (funext fun n ↦ key _ fun i' g e ↦ .inr ⟨n, e⟩)⟩
  by_cases hy : ∃ y, ∀ β, ev (F β) zt = jm φ0 y β
  · obtain ⟨y, hy⟩ := hy
    have hyM : y ∉ M := fun h ↦ hno ⟨y, h, hy⟩
    set t : I := if ev v zt = 0 then 1 else 0 with ht
    have htv : t ≠ ev v zt := by
      by_cases h : ev v zt = 0
      · simp [ht, h]
      · simpa [ht, h] using Ne.symm h
    obtain ⟨ψ, hψy, hψ⟩ : ∃ ψ : (Vf B), ψ (pos y) = t ∧
        ∀ g, (i, g) ∈ Pos → cos (d α * g) = cos y → ψ 0 = w (i, g) := by
      by_cases hg : ∃ g, (i, g) ∈ Pos ∧ cos (d α * g) = cos y
      · obtain ⟨g, hg, hc⟩ := hg
        have hgf := hα1 _ hg
        have hpos : pos y ≠ 0 := by
          intro h0
          have hyg : d α * g = y :=
            eq_of_cos_pos hc (by rw [pos_d_mul hgf, h0])
          have hgT : ∃ n, v.1 n = (.inr i, g) := by
            rw [hPosdef] at hg
            rcases hg with ⟨β, n, h⟩ | h
            · exact (hidx β n g h).elim
            · exact h
          obtain ⟨β, hβ⟩ := forced _ hw g hgT
          apply hβ
          rw [hy β, ← hyg, hzl]
          rfl
        obtain ⟨b, hb⟩ := Function.ne_iff.mp hpos
        change pos y b ≠ 0 at hb
        let c : ℝ := w (i, g)
        let ψ : (Vf B) := ⟨fun h ↦ projIcc 0 1 zero_le_one (c + ((t : ℝ) - c) * (h b / pos y b)),
          continuous_projIcc.comp (continuous_const.add (continuous_const.mul
            ((continuous_apply b).div_const _)))⟩
        refine ⟨ψ, ?_, fun g' hg' hc' ↦ ?_⟩
        · change projIcc 0 1 zero_le_one (c + ((t : ℝ) - c) * (pos y b / pos y b)) = t
          rw [div_self hb, mul_one, add_sub_cancel]
          exact projIcc_val _ _
        · obtain rfl : g' = g :=
            (cos_d_inj (hα1 _ hg') hgf (hc'.trans hc.symm)).2
          change projIcc 0 1 zero_le_one (c + ((t : ℝ) - c) * (0 / pos y b)) = _
          rw [zero_div, mul_zero, add_zero]
          exact projIcc_val _ _
      · exact ⟨ContinuousMap.const _ t, rfl, fun g h1 h2 ↦ (hg ⟨g, h1, h2⟩).elim⟩
    let C : Set ((Λ × Cs Λ B) × Vf B) :=
      insert ((i, cos y), ψ) (base '' {p | p ∈ Pos ∧ (base p).1 ≠ (i, cos y)})
    have mem : ∀ p : (Λ × Cs Λ B) × Vf B,
        (.inl p : Zs Λ B) ∈ (Sum.inl '' C : Set (Zs Λ B)) → p ∈ C :=
      fun p h ↦ (Sum.inl_injective.mem_set_image).mp h
    refine ⟨Sum.inl '' C, ?_, ⟨?_, ?_⟩, ?_⟩
    · refine mk_image_le.trans (mk_insert_le.trans (add_le_of_le hℵ (mk_image_le.trans
        ((mk_le_mk_of_subset (show {p | p ∈ Pos ∧ (base p).1 ≠ (i, cos y)} ⊆ Pos from
          fun _ hp ↦ hp.1)).trans hPos)) (one_le_aleph0.trans hℵ)))
    · intro p q hp hq he
      rcases mem p hp with rfl | ⟨p', hp', rfl⟩ <;>
        rcases mem q hq with rfl | ⟨q', hq', rfl⟩
      · rfl
      · exact (hq'.2 he.symm).elim
      · exact (hp'.2 he).elim
      · rw [base_inj _ hp'.1 _ hq'.1 he]
    · intro p hp q hq
      rcases mem p hp with rfl | ⟨p', hp', rfl⟩
      · exact fun h ↦ hyM ⟨q, hq, h.symm⟩
      · exact base_new _ hp'.1 q hq
    · intro φ1 hφ h _ h1 h2 _
      have hcell : φ1 i (cos y) = ψ :=
        hφ ((i, cos y), ψ) ⟨_, mem_insert _ _, rfl⟩
      obtain ⟨e1, e2⟩ := agree φ1 fun p hp ↦ by
        by_cases hpc : (base p).1 = (i, cos y)
        · obtain ⟨hp1, hp2⟩ := Prod.mk.inj hpc
          have hm : (i, p.2) ∈ Pos := by
            rw [← hp1]
            exact hp
          rw [hp1, hp2, hcell, hψ _ hm hp2, ← hp1]
        · rw [hφ (base p) ⟨_, mem_insert_of_mem _ ⟨p, ⟨hp, hpc⟩, rfl⟩, rfl⟩]
          rfl
      have hyh : h (d α) = y := hj (funext fun β ↦ by rw [← h1, e1, hy])
      have := h2 (d α)
      rw [e2, hyh, hcell, hψy] at this
      exact htv this.symm
  · refine ⟨Sum.inl '' (base '' Pos), ?_, ⟨?_, ?_⟩, ?_⟩
    · exact mk_image_le.trans (mk_image_le.trans hPos)
    · intro p q hp hq he
      obtain ⟨p', hp', rfl⟩ := (Sum.inl_injective.mem_set_image).mp hp
      obtain ⟨q', hq', rfl⟩ := (Sum.inl_injective.mem_set_image).mp hq
      rw [base_inj _ hp' _ hq' he]
    · intro p hp q hq
      obtain ⟨p', hp', rfl⟩ := (Sum.inl_injective.mem_set_image).mp hp
      exact base_new _ hp' q hq
    · intro φ1 hφ h _ h1 _ _
      obtain ⟨e1, -⟩ := agree φ1 fun p hp ↦ by
        change φ1 (base p).1.1 (base p).1.2 0 = w p
        rw [hφ (base p) ⟨_, ⟨p, hp, rfl⟩, rfl⟩]
        rfl
      exact hy ⟨h (d α), fun β ↦ by rw [← e1, h1]⟩

private theorem exists_excludes [Uncountable (Bk B T)] {κ : Cardinal.{0}} (hℵ : ℵ₀ ≤ κ)
    (hℵ' : ℵ₀ < κ) (hκΛ : κ < #Λ) (hB0 : #(Bk B T) ≤ κ) (hHκ : #(B → ℝ) ≤ κ)
    (φ0 : Bk B T → Cs Λ B → Vf B) (hj : Injective (jm φ0)) (i : Λ) (F : Bk B T → Fn Λ B T)
    (hF : ∀ g : Gp Λ B, ∃ z β, ev (F β) z ≠ z (.inl β, g))
    (hidx : ∀ β n g, (F β).1 n ≠ (.inr i, g)) (v : Fn Λ B T)
    (prior : Set (Zs Λ B)) (hprior : #prior < #Λ) :
    ∃ new : Set (Zs Λ B), #new ≤ κ ∧ Excludes φ0 i F v prior new := by
  classical
  have hμ : ℵ₀ ≤ #Λ := hℵ.trans hκΛ.le
  have : Infinite Λ := infinite_iff.mpr hμ
  have : Infinite (Co Λ B T) := Infinite.of_injective
    (fun α : Λ ↦ ((Sum.inr α, 1) : Co Λ B T)) fun _ _ h ↦ Sum.inr.inj (Prod.mk.inj h).1
  let G := Gp Λ B
  let J := Co Λ B T
  let B0 := Bk B T
  let Ts : Set G := {g | ∃ n, v.1 n = (.inr i, g)}
  have hTs : Ts.Countable := by
    refine (countable_range fun n ↦ (v.1 n).2).mono ?_
    rintro g ⟨n, hn⟩
    exact ⟨n, by simp [hn]⟩
  obtain ⟨z0, hz0⟩ : ∃ z0 : J → I, ∀ g ∈ Ts, ∃ β, ev (F β) z0 ≠ z0 (.inl β, g) := by
    by_contra h
    push Not at h
    obtain ⟨g, -, hg⟩ := block_const (J := J) (fun p : B0 × G ↦ (.inl p.1, p.2))
      (fun p q h ↦ Prod.ext (Sum.inl.inj (Prod.mk.inj h).1) (Prod.mk.inj h).2)
      (fun β ↦ ev (F β)) (fun β ↦ continuous_ev _) Ts hTs h
    obtain ⟨z, β, hz⟩ := hF g
    exact hz (hg z β)
  have : Countable Ts := hTs.to_subtype
  choose βg hβg using fun g : Ts ↦ hz0 g.val g.property
  let S : Set J := ⋃ g : Ts, insert (.inl (βg g), g.val) (range (F (βg g)).1)
  have hS : S.Countable := countable_iUnion fun g ↦ (countable_range _).insert _
  have forced : ∀ z : J → I, EqOn z z0 S → ∀ g ∈ Ts, ∃ β, ev (F β) z ≠ z (.inl β, g) := by
    intro z hz g hg
    refine ⟨βg ⟨g, hg⟩, ?_⟩
    have h1 : ev (F (βg ⟨g, hg⟩)) z = ev (F (βg ⟨g, hg⟩)) z0 := by
      refine congrArg (F (βg ⟨g, hg⟩)).2 (funext fun n ↦ hz ?_)
      exact mem_iUnion.mpr ⟨⟨g, hg⟩, mem_insert_of_mem _ (mem_range_self n)⟩
    have h2 : z (.inl (βg ⟨g, hg⟩), g) = z0 (.inl (βg ⟨g, hg⟩), g) :=
      hz (mem_iUnion.mpr ⟨⟨g, hg⟩, mem_insert _ _⟩)
    rw [h1, h2]
    exact hβg ⟨g, hg⟩
  obtain ⟨s, hs, hSs⟩ := exists_enum hS
  let Pos : Set (Λ × G) := {p | (∃ β n, (F β).1 n = (.inr p.1, p.2)) ∨
    ∃ n, v.1 n = (.inr p.1, p.2)}
  let Sh : Set G := (range fun p : B0 × ℕ ↦ ((F p.1).1 p.2).2) ∪ range fun n ↦ (v.1 n).2
  have hSh : #Sh ≤ κ := by
    refine (mk_union_le _ _).trans (add_le_of_le hℵ (mk_range_le.trans ?_)
      (((countable_range _).le_aleph0).trans hℵ))
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact mul_le_of_le hℵ hB0 hℵ
  have hPSh : ∀ p ∈ Pos, p.2 ∈ Sh := by
    rintro p (⟨β, n, h⟩ | ⟨n, h⟩)
    · exact .inl ⟨(β, n), by simp [h]⟩
    · exact .inr ⟨n, by simp [h]⟩
  have hPos : #Pos ≤ κ := by
    let f : (B0 × ℕ) ⊕ ℕ → J :=
      Sum.elim (fun p ↦ (F p.1).1 p.2) v.1
    have h1 : #Pos ≤ #(range f) := by
      have mem : ∀ p : Pos, ((.inr p.val.1, p.val.2) : J) ∈ range f := by
        rintro ⟨p, ⟨β, n, h⟩ | ⟨n, h⟩⟩
        · exact ⟨.inl (β, n), h⟩
        · exact ⟨.inr n, h⟩
      refine mk_le_of_injective (f := fun p : Pos ↦ (⟨_, mem p⟩ : range f)) fun p q h ↦ ?_
      have := Subtype.ext_iff.mp h
      exact Subtype.ext (Prod.ext (Sum.inr.inj (Prod.mk.inj this).1) (Prod.mk.inj this).2)
    refine h1.trans (mk_range_le.trans ?_)
    rw [mk_sum, lift_id, lift_id, mk_prod, lift_id, lift_id, mk_nat]
    exact add_le_of_le hℵ (mul_le_of_le hℵ hB0 hℵ) hℵ
  let Fr : Λ → Prop := fun α ↦ (∀ g ∈ Sh, α ∉ used g) ∧
    ∀ g ∈ Sh, ∀ q : (Λ × Cs Λ B) × Vf B, .inl q ∈ prior → q.1.2 ≠ cos (d α * g)
  have hFr : #{α | ¬ Fr α} < #Λ := by
    let B2 : Set Λ := ⋃ g ∈ Sh, used g
    let B3 : Set Λ := ⋃ g ∈ Sh, ⋃ q ∈ {q : (Λ × Cs Λ B) × Vf B | .inl q ∈ prior},
      {α | q.1.2 = cos (d α * g)}
    have hsub : {α | ¬ Fr α} ⊆ B2 ∪ B3 := by
      intro α hα
      by_contra hn
      refine hα ⟨fun g hg h ↦ hn (.inl (mem_biUnion hg h)), fun g hg q hq h ↦
        hn (.inr (mem_biUnion hg (mem_biUnion
          (show q ∈ {q | .inl q ∈ prior} from hq) h)))⟩
    have h2 : #B2 < #Λ := mk_prior_lt hμ hκΛ Sh (hSh.trans_lt hκΛ) used
      fun g ↦ (used_countable g).le_aleph0.trans hℵ
    have h3 : #B3 < #Λ := by
      have h4 : ∀ g : G, #(⋃ q ∈ {q : (Λ × Cs Λ B) × Vf B | .inl q ∈ prior},
          {α : Λ | q.1.2 = cos (d α * g)} : Set Λ) ≤
          max #{q : (Λ × Cs Λ B) × Vf B | .inl q ∈ prior} ℵ₀ := by
        intro g
        refine (mk_biUnion_le _ _).trans ?_
        refine (mul_le_mul_right (ciSup_le' fun q ↦ (mk_letters_le _ _).countable.le_aleph0)
          _).trans ?_
        exact (mul_le_max _ _).trans (max_le (max_le (le_max_left _ _) (le_max_right _ _))
          (le_max_right _ _))
      refine (mk_biUnion_le _ _).trans_lt (mul_lt_of_lt hμ (hSh.trans_lt hκΛ) ?_)
      exact lt_of_le_of_lt (ciSup_le' fun g ↦ h4 g.val)
        (max_lt (mk_cells_lt prior hprior) (hℵ'.trans hκΛ))
    exact (mk_le_mk_of_subset hsub).trans_lt
      ((mk_union_le _ _).trans_lt (add_lt_of_lt hμ h2 h3))
  let tent : Λ → (Λ × G → I) → J → I := fun α w p ↦
    Sum.elim (fun β ↦ φ0 β (cos (d α * p.2)) (pos (d α * p.2))) (fun i' ↦ w (i', p.2)) p.1
  let M : Set G := {y | ∃ q : (Λ × Cs Λ B) × Vf B, .inl q ∈ prior ∧ q.1 = (i, cos y)}
  by_cases hcase : ∃ α w, Fr α ∧ EqOn (tent α w) z0 S ∧
      ¬ ∃ y ∈ {y : Gp Λ B | ∃ q : (Λ × Cs Λ B) × Vf B, .inl q ∈ prior ∧ q.1 = (i, cos y)},
        ∀ β, ev (F β) (tent α w) = jm φ0 y β
  · obtain ⟨α, w, hα, hw, hno⟩ := hcase
    exact excludes_of_choice hℵ φ0 hj i F hidx v prior S z0 forced Pos rfl hPos α
      (fun p hp ↦ hα.1 _ (hPSh p hp)) (fun p hp ↦ hα.2 _ (hPSh p hp)) w (tent α w)
      (fun _ _ ↦ rfl) (fun _ _ ↦ rfl) hw hno
  · refine excludes_of_forced hℵ hκΛ hHκ φ0 hj i F v prior hprior S z0 s hs
      (fun z hz p hp ↦ ?_) Fr hFr tent (fun φ1 α ↦ ?_) hcase
    · obtain ⟨n, rfl⟩ := hSs hp
      exact hz n
    · funext ⟨x, g⟩
      rcases x with β | i' <;> rfl

end Space

private theorem exists_functions (B : Type) (hB : #B ≤ #(B → ℝ)) :
    ∃ (G : Type) (_ : Group G) (ι : (B → ℝ) → G) (J : Type) (E : G → J → I),
      Injective ι ∧ Injective E ∧ (∀ g, Continuous fun h ↦ E (ι h * g)) ∧
      (∀ g : G, ∃ m : J → J, ∀ x, E (x * g) = E x ∘ m) ∧
      ∀ [TopologicalSpace G], IsInducing E → ∀ h : G ≃ₜ G, ∃ g, ∀ x, h x = x * g := by
  classical
  -- cardinals
  set κ : Cardinal.{0} := max 𝔠 #(B → ℝ) with hκdef
  set μ : Cardinal.{0} := 2 ^ κ with hμdef
  have hℵ : ℵ₀ ≤ κ := aleph0_le_continuum.trans (le_max_left _ _)
  have hℵ' : ℵ₀ < κ := aleph0_lt_continuum.trans_le (le_max_left _ _)
  have hHκ : #(B → ℝ) ≤ κ := le_max_right _ _
  have hBκ : #B ≤ κ := hB.trans hHκ
  have hκμ : κ < μ := cantor κ
  have hμ : ℵ₀ ≤ μ := hℵ.trans hκμ.le
  have h𝔠μ : 𝔠 ≤ μ := (le_max_left _ _).trans hκμ.le
  obtain ⟨T, hT⟩ : ∃ T : Type, #T = κ := ⟨κ.out, mk_out κ⟩
  obtain ⟨Λ, hΛ⟩ : ∃ Λ : Type, #Λ = μ := ⟨μ.out, mk_out μ⟩
  have : Uncountable T := aleph0_lt_mk_iff.mp (hT ▸ hℵ')
  have : Infinite Λ := infinite_iff.mpr (hΛ ▸ hμ)
  let G := Gp Λ B
  let J := Co Λ B T
  obtain ⟨hCos, hB0, hReq, hFn, hFF⟩ := sizes κ hℵ h𝔠μ hT hΛ hHκ hBκ
  have : Uncountable (Bk B T) := by
    obtain ⟨t⟩ : Nonempty T := inferInstance
    exact (show Injective (fun s : T ↦ ((Sum.inl t, s) : Bk B T)) from
      fun _ _ h ↦ (Prod.mk.inj h).2).uncountable
  have : Infinite J := Infinite.of_injective (fun α : Λ ↦ ((Sum.inr α, 1) : J))
    fun _ _ h ↦ Sum.inr.inj (Prod.mk.inj h).1
  have hR1 : #(Λ × Req Λ B T) ≤ #Λ := by
    rw [mk_prod, lift_id, lift_id, hΛ]
    exact mul_le_of_le hμ le_rfl hReq
  have hκΛ : κ < #Λ := hΛ ▸ hκμ
  obtain ⟨a, φ0, hainj, P0, hj⟩ := exists_first_block κ hℵ hκΛ hT hCos hR1
  have hidx : ∀ F : Bk B T → Fn Λ B T, ∃ i : Λ, ∀ β n g, (F β).1 n ≠ (.inr i, g) := by
    intro F
    let s : Set Λ := (Sum.inr : Λ → Bk B T ⊕ Λ) ⁻¹'
      range fun p : Bk B T × ℕ ↦ ((F p.1).1 p.2).1
    have hs : #s < #(univ : Set Λ) := by
      rw [mk_univ]
      refine lt_of_le_of_lt ((mk_preimage_of_injective _ _ Sum.inr_injective).trans
        (mk_range_le.trans ?_)) hκΛ
      rw [mk_prod, lift_id, lift_id, mk_nat]
      exact mul_le_of_le hℵ hB0 hℵ
    obtain ⟨i, -, hi⟩ := exists_notMem hs
    exact ⟨i, fun β n g h ↦ hi ⟨(β, n), congrArg Prod.fst h⟩⟩
  choose idx hidx using hidx
  let Bad : (Bk B T → Fn Λ B T) → Prop := fun F ↦
    ∀ g : G, ∃ z β, ev (F β) z ≠ z (.inl β, g)
  let Task := (Req Λ B T × Λ) ⊕ ({F : Bk B T → Fn Λ B T // Bad F} × Fn Λ B T)
  have hTask : #Task ≤ μ := by
    change #((Req Λ B T × Λ) ⊕ ({F : Bk B T → Fn Λ B T // Bad F} × Fn Λ B T)) ≤ μ
    simp only [mk_prod, mk_sum, lift_id, hΛ]
    exact add_le_of_le hμ (mul_le_of_le hμ hReq le_rfl)
      (mul_le_of_le hμ ((mk_subtype_le _).trans hFF) hFn)
  let Spec : Task → Set (Zs Λ B) → Set (Zs Λ B) → Prop := fun task prior new ↦
    Sum.elim (fun q ↦ Realises a q.1 prior new)
      (fun q ↦ Excludes φ0 (idx q.1.val) q.1.val q.2 prior new) task
  have hex : ∀ task (prior : Set (Zs Λ B)), #prior < μ →
      ∃ new : Set (Zs Λ B), #new ≤ κ ∧ Spec task prior new := by
    rintro (⟨r, τ0⟩ | ⟨⟨F, hF⟩, v⟩) prior hprior
    · exact exists_realises hℵ hℵ' hκΛ a hainj r prior (hΛ ▸ hprior)
    · exact exists_excludes hℵ hℵ' hκΛ hB0 hHκ φ0 hj (idx F) F hF (hidx F) v prior
        (hΛ ▸ hprior)
  obtain ⟨lt, D, hw, hD⟩ := exists_recursion hμ hκμ hTask Spec hex
  have earlier : ∀ t t', lt t' t → D t' ⊆ ⋃ r ∈ {r | lt r t}, D r := fun t t' h ↦
    subset_biUnion_of_mem (u := D) (show t' ∈ {r | lt r t} from h)
  have good : ∀ t, Good (⋃ r ∈ {r | lt r t}, D r) (D t) := by
    intro t
    have := hD t
    rcases t with q | q <;> exact this.1
  have func : ∀ t t' p q, .inl p ∈ D t → .inl q ∈ D t' → p.1 = q.1 → p = q := by
    intro t t' p q hp hq he
    rcases trichotomous_of lt t t' with h | h | h
    · exact ((good t').2 q hq p (earlier t' t h hp) he.symm).elim
    · subst h
      exact (good t).1 p q hp hq he
    · exact ((good t).2 p hp q (earlier t t' h hq) he).elim
  let Cell : Λ → Cs Λ B → Vf B → Prop := fun i c v ↦ ∃ t, .inl ((i, c), v) ∈ D t
  let φ1 : Λ → Cs Λ B → Vf B := fun i c ↦
    if h : ∃ v, Cell i c v then h.choose else ContinuousMap.const _ 0
  have hφ1 : ∀ t p, .inl p ∈ D t → φ1 p.1.1 p.1.2 = p.2 := by
    intro t p hp
    have h : ∃ v, Cell p.1.1 p.1.2 v := ⟨p.2, t, hp⟩
    simp only [φ1, dite_eq_left h]
    obtain ⟨t', ht'⟩ := h.choose_spec
    exact congrArg Prod.snd (func t' t _ p ht' hp rfl)
  -- every prescription is realised many times
  have wit : ∀ r : Req Λ B T, ∃ A : Set Λ, #A = #Λ ∧
      ∀ α ∈ A, ∀ n, Val φ0 φ1 (d α) (r.1.val n) = r.2 n := by
    intro r
    have h1 : ∀ τ : Λ, ∃ α, (.inr α : Zs Λ B) ∈ D (.inl (r, τ)) ∧
        (.inr α : Zs Λ B) ∉ (⋃ x ∈ {x | lt x (.inl (r, τ))}, D x) ∧ (∃ τ', a (τ', r) = α) ∧
        ∀ n i g, r.1.val n = (.inr i, g) →
          (.inl ((i, cos (d α * g)), ContinuousMap.const _ (r.2 n)) : Zs Λ B) ∈ D (.inl (r, τ)) :=
      fun τ ↦ (hD (.inl (r, τ))).2
    choose α hα1 hα2 hα3 hα4 using h1
    have hinj : Injective α := by
      intro τ τ' h
      rcases trichotomous_of lt (.inl (r, τ) : Task) (.inl (r, τ')) with hl | hl | hl
      · exact (hα2 τ' (h ▸ earlier _ _ hl (hα1 τ))).elim
      · exact (Prod.mk.inj (Sum.inl.inj hl)).2
      · exact (hα2 τ (h.symm ▸ earlier _ _ hl (hα1 τ'))).elim
    refine ⟨range α, mk_range_eq α hinj, ?_⟩
    rintro _ ⟨τ, rfl⟩ n
    rcases h : r.1.val n with ⟨β | i, g⟩
    · obtain ⟨τ', hτ'⟩ := hα3 τ
      change φ0 β (cos (d (α τ) * g)) (pos (d (α τ) * g)) = r.2 n
      rw [← hτ', P0 (τ', r) n β g h]
      rfl
    · change φ1 i (cos (d (α τ) * g)) (pos (d (α τ) * g)) = r.2 n
      rw [hφ1 _ _ (hα4 τ n i g h)]
      rfl
  let E : G → J → I := Val φ0 φ1
  have hshift : ∀ (x g : G) (p : J), E (x * g) p = E x (p.1, g * p.2) := by
    intro x g p
    change Sum.elim φ0 φ1 p.1 (cos (x * g * p.2)) (pos (x * g * p.2)) =
      Sum.elim φ0 φ1 p.1 (cos (x * (g * p.2))) (pos (x * (g * p.2)))
    rw [mul_assoc]
  have hone : ∀ (y : G) (β : Bk B T), E y (.inl β, 1) = jm φ0 y β := by
    intro y β
    change φ0 β (cos (y * 1)) (pos (y * 1)) = φ0 β (cos y) (pos y)
    rw [mul_one]
  have hEj : Injective E := fun x y h ↦ hj (funext fun β ↦ by rw [← hone, ← hone, h])
  refine ⟨G, inferInstance, δ, J, E, ?_, hEj, ?_, ?_, ?_⟩
  · intro h h' e
    have := congrArg pos e
    simpa [pos, δ] using this
  · intro g
    refine continuous_pi fun p ↦ ?_
    change Continuous fun h : B → ℝ ↦
      Sum.elim φ0 φ1 p.1 (cos (δ h * g * p.2)) (pos (δ h * g * p.2))
    have e1 (h : B → ℝ) : cos (δ h * g * p.2) = cos (g * p.2) := by
      rw [mul_assoc]
      exact cos_δ_mul h _
    have e2 (h : B → ℝ) : pos (δ h * g * p.2) = h + pos (g * p.2) := by
      rw [mul_assoc]
      exact pos_δ_mul h _
    simp only [e1, e2]
    exact (Sum.elim φ0 φ1 p.1 (cos (g * p.2))).continuous.comp
      (continuous_id.add continuous_const)
  · exact fun g ↦ ⟨fun p ↦ (p.1, g * p.2), fun x ↦ funext fun p ↦ hshift x g p⟩
  · intro _ hE h
    have hfull : ∀ S : Set J, S.Countable → ∀ q : J → I, ∃ x, EqOn (E x) q S := by
      intro S hS q
      obtain ⟨s, hs, hSs⟩ := exists_enum hS
      obtain ⟨A, hA, hAn⟩ := wit (⟨s, hs⟩, q ∘ s)
      obtain ⟨α, hα⟩ : A.Nonempty := by
        rw [← ne_empty_iff_nonempty]
        intro he
        rw [he, mk_eq_zero] at hA
        exact (aleph0_pos.trans_le (hμ.trans_eq hΛ.symm)).ne hA
      refine ⟨d α, fun p hp ↦ ?_⟩
      obtain ⟨n, rfl⟩ := hSs hp
      exact hAn α hα n
    have hfac : ∀ p : J, ∃ f : Fn Λ B T, ∀ x, E (h x) p = ev f (E x) := by
      intro p
      obtain ⟨s, w, -, hw⟩ := factor E hE hfull (fun x ↦ E (h x) p)
        ((continuous_apply p).comp (hE.continuous.comp h.continuous))
      exact ⟨(s, w), hw⟩
    choose F hF using fun β : Bk B T ↦ hfac (.inl β, 1)
    by_cases hbad : Bad F
    · obtain ⟨v, hv⟩ := hfac (.inr (idx F), 1)
      have h2 : Excludes φ0 (idx F) F v
          (⋃ x ∈ {x | lt x (.inr (⟨F, hbad⟩, v))}, D x) (D (.inr (⟨F, hbad⟩, v))) :=
        hD (.inr (⟨F, hbad⟩, v))
      refine (h2.2 φ1 (hφ1 _) h h.injective (fun x β ↦ ?_) (fun x ↦ ?_) wit).elim
      · rw [← hone]
        exact (hF β x).symm
      · refine (hv x).symm.trans ?_
        change φ1 (idx F) (cos (h x * 1)) (pos (h x * 1)) = _
        rw [mul_one]
    · simp only [Bad, not_forall, not_exists, not_not] at hbad
      obtain ⟨g, hg⟩ := hbad
      refine ⟨g, fun x ↦ hj (funext fun β ↦ ?_)⟩
      rw [← hone, ← hone, hF, hg, hshift, mul_one]

theorem proved :
    TopologyByExample.OpenProblems.RecentProgress3Part1.EveryCompactEmbedsInUniquelyHomogeneousSpace
    := by
  intro K _ hK hT
  let B := C(K, ℝ)
  have hB : #B ≤ #(B → ℝ) := by
    refine (cantor #B).le.trans ?_
    rw [mk_arrow, lift_id, lift_id]
    exact power_le_power_right ((natCast_lt_aleph0 (n := 2)).le.trans
      (aleph0_le_continuum.trans mk_real.ge))
  obtain ⟨G, _, ι, J, E, hι, hE, hcoset, hshift, hrigid⟩ := exists_functions B hB
  let : TopologicalSpace G := TopologicalSpace.induced E inferInstance
  have hemb : IsEmbedding E := .induced hE
  have htr : ∀ g : G, Continuous fun x ↦ x * g := by
    intro g
    obtain ⟨m, hm⟩ := hshift g
    refine hemb.isInducing.continuous_iff.mpr ?_
    have : E ∘ (fun x ↦ x * g) = fun x ↦ E x ∘ m := funext hm
    rw [this]
    exact continuous_pi fun p ↦ (continuous_apply (m p)).comp hemb.continuous
  let tr (g : G) : G ≃ₜ G :=
    { Equiv.mulRight g with
      continuous_toFun := htr g
      continuous_invFun := htr g⁻¹ }
  have htr_apply (g x : G) : tr g x = x * g := rfl
  have ht35 : T35Space G := hemb.t35Space
  let e : K → G := fun k ↦ ι fun f ↦ f k
  have he : Continuous e := by
    refine hemb.isInducing.continuous_iff.mpr ?_
    have h1 : Continuous fun h : B → ℝ ↦ E (ι h) := by simpa only [mul_one] using hcoset 1
    exact h1.comp (continuous_pi fun f ↦ f.continuous)
  have hinj : Injective e := by
    intro x y h
    by_contra hne
    obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := x)) (isClosed_singleton (x := y))
      (disjoint_singleton.mpr hne)
    have := congrFun (hι h) f
    rw [h0 rfl, h1 rfl] at this
    exact zero_ne_one this
  refine ⟨G, inferInstance, e, ht35, fun x y ↦ ⟨tr (x⁻¹ * y), ?_, fun h hh ↦ ?_⟩,
    (he.isClosedEmbedding hinj).isEmbedding⟩
  · change x * (x⁻¹ * y) = y
    exact mul_inv_cancel_left x y
  · obtain ⟨g, hg⟩ := hrigid hemb.isInducing h
    ext1 z
    rw [htr_apply, hg, ← hh, hg, inv_mul_cancel_left]

end TopologyByExample.OpenProblems.Resolved.TbeOp3452
