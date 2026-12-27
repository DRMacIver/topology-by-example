/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Walls
public import TopologyByExample.OpenProblems.Resolved.SquareCuts

/-!
# A compact space of large inductive dimension two over the square

Copies of the space `Tower` are attached to the unit square along sequences `x n` converging to a
point `d`: the arc and all the walls lie over `d`, and the `n`-th isolated point lies over `x n`.
Here all points `x n` whose index has the same kind lie in the same open quadrant with vertex `d`.

The resulting compact space has large inductive dimension at most two. Disjoint closed subsets are
separated over the square by a finite union `J` of boxes. Then the points `x n` of one kind lie
almost all in `J` or almost all outside `J`. Over `d` the partition contains at most the arc and the
walls of two types, a set of large inductive dimension at most one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter unitInterval

namespace TopologyByExample.OpenProblems.Resolved.Walls

open Attach ClosedUnions NormalUnion SquareCuts

variable (p : Pattern) {D : Fin 3 → Set ℝ}

/-! ### Closed subsets of the tower -/

/-- The closed subset of the tower determined by a set `a` of isolated points of the arc and the set
`s` of the kinds whose members belong almost all to `a`. -/
noncomputable def touch (a : ℕ → Prop) (s : Fin 3 → Prop) : Set (Tower p D) :=
  glue _ (glue _ {_t | ∃ f, s f} fun n ↦ {_x | a n}) fun w ↦
    glue _ {_k | ∃ f, f ≠ w.val.2 ∧ s f} fun m ↦ {_x | a (target p w m)}

/-- The points of the tower: the arc, its isolated points, the walls, and the points of the bricks
outside the walls. -/
theorem tower_cases (z : Tower p D) : (∃ t, z = base _ (limitPt p.u t)) ∨
    (∃ n, z = base _ (isolatedPt p.u n)) ∨ (∃ w k, z = block _ w (wallPt p k)) ∨
      ∃ w m, z = block _ w (dustPt p m) := by
  rcases cases _ z with ⟨x, rfl⟩ | ⟨w, y, rfl⟩
  · rcases arc_cases p.u x with ⟨t, rfl⟩ | ⟨n, rfl⟩
    exacts [Or.inl ⟨t, rfl⟩, Or.inr (Or.inl ⟨n, rfl⟩)]
  · rcases brick_cases p y with ⟨k, rfl⟩ | ⟨m, rfl⟩
    exacts [Or.inr (Or.inr (Or.inl ⟨w, k, rfl⟩)), Or.inr (Or.inr (Or.inr ⟨w, m, rfl⟩))]

variable {a : ℕ → Prop} {s : Fin 3 → Prop}

theorem limit_mem_touch {t : I} :
    base (wallMap (D := D) p) (limitPt p.u t) ∈ touch p a s ↔ ∃ f, s f :=
  base_mem_glue.trans base_mem_glue

theorem isolated_mem_touch {n : ℕ} :
    base (wallMap (D := D) p) (isolatedPt p.u n) ∈ touch p a s ↔ a n :=
  base_mem_glue.trans block_mem_glue

theorem wall_mem_touch {w : Wall D} {k : Arc p.v} :
    block (wallMap p) w (wallPt p k) ∈ touch p a s ↔ ∃ f, f ≠ w.val.2 ∧ s f :=
  block_mem_glue.trans base_mem_glue

theorem dust_mem_touch {w : Wall D} {m : ℕ} :
    block (wallMap p) w (dustPt p m) ∈ touch p a s ↔ a (target p w m) :=
  block_mem_glue.trans block_mem_glue

theorem dust_mem_glue {Z : Set (Arc p.v)} {L : ℕ → Set Unit} {m : ℕ} :
    dustPt p m ∈ glue _ Z L ↔ () ∈ L m := block_mem_glue

theorem isClosed_touch (h : ∀ᶠ n in atTop, (a n ↔ s (p.fam n))) :
    IsClosed (touch p (D := D) a s) := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 h
  have hN' : ∀ n, n ∉ Finset.range N → N ≤ n := fun n hn ↦
    not_lt.1 fun h ↦ hn (Finset.mem_range.2 h)
  refine isClosed_glue (continuous_wallMap p) ?_ (fun w ↦ ?_) ∅ fun w _ y hy ↦ ?_
  · exact isClosed_glue (fun _ ↦ continuous_const) isClosed_const (fun _ ↦ isClosed_discrete _)
      (Finset.range N) fun n hn _ hx ↦ ⟨_, (hN n (hN' n hn)).1 hx⟩
  · exact isClosed_glue (fun _ ↦ continuous_const) isClosed_const (fun _ ↦ isClosed_discrete _)
      (Finset.range N) fun m hm _ hx ↦ ⟨_, fam_target p w m ▸ wfam_ne p w m,
        (hN _ ((hN' m hm).trans (le_target p w m))).1 hx⟩
  · rcases brick_cases p y with ⟨k, rfl⟩ | ⟨m, rfl⟩
    · obtain ⟨f, -, hf⟩ := base_mem_glue.1 hy
      exact base_mem_glue.2 ⟨f, hf⟩
    · have h : a (target p w m) := (dust_mem_glue p).1 hy
      exact block_mem_glue.2 h

theorem touch_union (z : Tower p D) :
    z ∈ touch p a s ∪ touch p (fun n ↦ ¬ a n) fun f ↦ ¬ s f := by
  rcases tower_cases p z with ⟨t, rfl⟩ | ⟨n, rfl⟩ | ⟨w, k, rfl⟩ | ⟨w, m, rfl⟩
  · by_cases h : s 0
    exacts [Or.inl ((limit_mem_touch p).2 ⟨0, h⟩), Or.inr ((limit_mem_touch p).2 ⟨0, h⟩)]
  · exact (em (a n)).imp (isolated_mem_touch p).2 (isolated_mem_touch p).2
  · have hw : w.val.2 + 1 ≠ w.val.2 := by
      generalize w.val.2 = s
      revert s
      decide
    by_cases h : s (w.val.2 + 1)
    exacts [Or.inl ((wall_mem_touch p).2 ⟨_, hw, h⟩), Or.inr ((wall_mem_touch p).2 ⟨_, hw, h⟩)]
  · exact (em (a (target p w m))).imp (dust_mem_touch p).2 (dust_mem_touch p).2

/-- The isolated points do not belong to both of the closed sets. -/
theorem touch_inter {z : Tower p D} (hz : z ∈ touch p a s)
    (hz' : z ∈ touch p (fun n ↦ ¬ a n) fun f ↦ ¬ s f) : (∃ t, z = base _ (limitPt p.u t)) ∨
      ∃ w k, z = block _ w (wallPt p k) := by
  rcases tower_cases p z with ⟨t, rfl⟩ | ⟨n, rfl⟩ | ⟨w, k, rfl⟩ | ⟨w, m, rfl⟩
  · exact Or.inl ⟨t, rfl⟩
  · exact ((isolated_mem_touch p).1 hz' ((isolated_mem_touch p).1 hz)).elim
  · exact Or.inr ⟨w, k, rfl⟩
  · exact ((dust_mem_touch p).1 hz' ((dust_mem_touch p).1 hz)).elim

theorem exists_odd_kind (s : Fin 3 → Prop) :
    ∃ t, ∀ f f', f ≠ t → f' ≠ t → s f → s f' := by
  classical
  have h : ∀ b : Fin 3 → Bool, ∃ t, ∀ f f', f ≠ t → f' ≠ t → b f = true → b f' = true := by decide
  simpa using h fun f ↦ decide (s f)

theorem exists_inter_subset_theta (a : ℕ → Prop) (s : Fin 3 → Prop) : ∃ t,
    touch p a s ∩ touch p (fun n ↦ ¬ a n) (fun f ↦ ¬ s f) ⊆ theta p D t := by
  obtain ⟨t, ht⟩ := exists_odd_kind s
  refine ⟨t, ?_⟩
  rintro z ⟨hz, hz'⟩
  rcases touch_inter p hz hz' with ⟨r, rfl⟩ | ⟨w, k, rfl⟩
  · exact base_mem_glue.2 (base_mem_glue.2 trivial)
  · refine block_mem_glue.2 ⟨fun h ↦ ?_, base_mem_glue.2 trivial⟩
    obtain ⟨f, hf, hsf⟩ := (wall_mem_touch p).1 hz
    obtain ⟨f', hf', hsf'⟩ := (wall_mem_touch p).1 hz'
    exact hsf' (ht f f' (h ▸ hf) (h ▸ hf') hsf)

/-! ### The space over the square -/

/-- The sequences along which towers are attached to the square, each repeated uncountably
often. -/
abbrev Aim : Type :=
  {l : ((ℕ → Sq) × Sq) × (Fin 3 → Bool × Bool) // Tendsto l.1.1 atTop (𝓝 l.1.2) ∧
    ∀ n, l.1.1 n ∈ quad l.1.2 (l.2 (p.fam n))} × ℝ

variable {p} in
/-- The points of the sequence. -/
def Aim.pt (l : Aim p) : ℕ → Sq := l.1.val.1.1

variable {p} in
/-- The limit of the sequence. -/
def Aim.lim (l : Aim p) : Sq := l.1.val.1.2

/-- The attaching maps of the towers. -/
noncomputable def aimMap (l : Aim p) (z : Tower p D) : Sq :=
  (proj _ z).val.2.elim l.lim fun q ↦ l.pt q.1

theorem aimMap_limit (l : Aim p) (t : I) :
    aimMap (D := D) p l (base _ (limitPt p.u t)) = l.lim := rfl

theorem aimMap_isolated (l : Aim p) (n : ℕ) :
    aimMap (D := D) p l (base _ (isolatedPt p.u n)) = l.pt n := rfl

theorem aimMap_wall (l : Aim p) (w : Wall D) (k : Arc p.v) :
    aimMap p l (block _ w (wallPt p k)) = l.lim := rfl

theorem aimMap_dust (l : Aim p) (w : Wall D) (m : ℕ) :
    aimMap p l (block _ w (dustPt p m)) = l.pt (target p w m) := rfl

theorem continuous_aimMap (l : Aim p) : Continuous (aimMap (D := D) p l) := by
  have h : Continuous fun z : OnePoint (Σ _ : ℕ, Unit) ↦
      (z.elim l.lim fun q ↦ l.pt q.1 : Sq) := by
    rw [OnePoint.continuous_iff]
    refine ⟨?_, continuous_of_discreteTopology⟩
    rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite]
    have h : Tendsto l.pt atTop (𝓝 l.lim) := l.1.property.1
    rw [← Nat.cofinite_eq_atTop] at h
    refine h.comp (Function.Injective.tendsto_cofinite ?_)
    rintro ⟨m, _⟩ ⟨n, _⟩ h
    cases h
    rfl
  exact h.comp (continuous_subtypeVal.snd.comp (continuous_proj _))

/-- In a compact Hausdorff space, disjoint closed sets have disjoint neighbourhoods. -/
theorem normalSpace_of_compact_t2 (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X := inferInstance

variable (D) in
/-- The square with all towers. -/
abbrev Three : Type := Space (aimMap (D := D) p)

instance instCompactSpaceThree : CompactSpace (Three p D) := compactSpace (continuous_aimMap p)

instance instT2SpaceThree : T2Space (Three p D) := t2Space

instance instNormalSpaceThree : NormalSpace (Three p D) :=
  normalSpace_of_compact_t2 _

theorem touch_subset (l : Aim p) {J : Set Sq} (hJ : IsClosed J) (ha : ∀ n, a n → l.pt n ∈ J)
    (h : ∀ᶠ n in atTop, (a n ↔ s (p.fam n))) {z : Tower p D} (hz : z ∈ touch p a s) :
    aimMap p l z ∈ J := by
  have hs : ∀ f, s f → l.lim ∈ J := by
    intro f hf
    refine hJ.mem_of_frequently_of_tendsto ?_ l.1.property.1
    refine ((p.hu f univ isOpen_univ univ_nonempty).and_eventually h).mono fun n hn ↦ ?_
    exact ha n (hn.2.2 (hn.1.1.symm ▸ hf))
  rcases tower_cases p z with ⟨t, rfl⟩ | ⟨n, rfl⟩ | ⟨w, k, rfl⟩ | ⟨w, m, rfl⟩
  · obtain ⟨f, hf⟩ := (limit_mem_touch p).1 hz
    exact hs f hf
  · exact ha n ((isolated_mem_touch p).1 hz)
  · obtain ⟨f, -, hf⟩ := (wall_mem_touch p).1 hz
    exact hs f hf
  · exact ha _ ((dust_mem_touch p).1 hz)

/-- The points of a tower which belong to both parts lie over the limit. -/
theorem aimMap_of_inter (l : Aim p) {z : Tower p D} (hz : z ∈ touch p a s)
    (hz' : z ∈ touch p (fun n ↦ ¬ a n) fun f ↦ ¬ s f) : aimMap p l z = l.lim := by
  rcases touch_inter p hz hz' with ⟨r, rfl⟩ | ⟨w, k, rfl⟩ <;> rfl

theorem exists_kinds {J : Set Sq} (hJ : Tame J) (l : Aim p) :
    ∃ s : Fin 3 → Prop, ∀ᶠ n in atTop, (l.pt n ∈ J ↔ s (p.fam n)) := by
  choose s hs using fun f ↦ hJ l.lim (l.1.val.2 f)
  refine ⟨s, ?_⟩
  filter_upwards [l.1.property.1.eventually (eventually_all.2 hs)] with n hn
  exact hn _ (l.1.property.2 n)

/-- The square with all towers has large inductive dimension at most two. -/
theorem cut_three (hD : ∀ i, Dense (D i)) : Cut 3 (univ : Set (Three p D)) := by
  classical
  intro A C hA hC hAC
  have hbA := hA.preimage (continuous_base (aimMap (D := D) p))
  have hbC := hC.preimage (continuous_base (aimMap (D := D) p))
  obtain ⟨J, F, G, hJ, hAJ, hJC, htame, hF, hG, -, -, hfr⟩ :=
    exists_tame hbA hbC (hAC.preimage _) finite_empty finite_empty
  choose s hs using exists_kinds p htame
  let P' : Aim p → Set (Tower p D) := fun l ↦ touch p (fun n ↦ l.pt n ∈ J) (s l)
  let Q' : Aim p → Set (Tower p D) := fun l ↦
    touch p (fun n ↦ ¬ l.pt n ∈ J) fun f ↦ ¬ s l f
  have hs' : ∀ l, ∀ᶠ n in atTop, (¬ l.pt n ∈ J ↔ ¬ s l (p.fam n)) := fun l ↦
    (hs l).mono fun n hn ↦ not_congr hn
  have hP' : ∀ l, IsClosed (P' l) := fun l ↦ isClosed_touch p (hs l)
  have hQ' : ∀ l, IsClosed (Q' l) := fun l ↦ isClosed_touch p (hs' l)
  have hJi : IsClosed (interior J)ᶜ := isOpen_interior.isClosed_compl
  have hPg : ∀ l, ∀ z ∈ P' l, aimMap p l z ∈ J := fun l z hz ↦
    touch_subset p l hJ (fun _ ↦ id) (hs l) hz
  have hQg : ∀ l, ∀ z ∈ Q' l, aimMap p l z ∈ (interior J)ᶜ := fun l z hz ↦
    touch_subset p l hJi (fun _ h h' ↦ h (interior_subset h')) (hs' l) hz
  obtain ⟨N, K, R, T, hK, hKc, hR, hT, hU, hRC, hTA, hI⟩ := exists_cut (k := 2) (S := univ)
    (continuous_aimMap p) isClosed_univ (fun _ ↦ cut_tower p) hA hC hAC hJ hJi
    (fun b _ ↦ (em (b ∈ J)).imp id fun h h' ↦ h (interior_subset h'))
    (fun b hb ↦ disjoint_left.1 hJC hb) (fun b hb h ↦ hb (hAJ h)) ∅ P' Q' hP' hQ'
    (fun l _ z _ ↦ touch_union p z) (fun l _ ↦ hPg l) fun l _ ↦ hQg l
  refine ⟨R, T, hR, hT, hU, hRC, hTA, ?_⟩
  rw [univ_inter] at hI ⊢
  -- the second step
  intro A' C' hA' hC' hAC'
  obtain ⟨J', F', G', hJ', hAJ', hJC', -, hF', hG', hFF', hGG', hfr'⟩ :=
    exists_tame (hA'.preimage (continuous_base (aimMap (D := D) p)))
      (hC'.preimage (continuous_base (aimMap (D := D) p))) (hAC'.preimage _) hF hG
  let E := J ∩ (interior J)ᶜ
  have hE : IsClosed E := hJ.inter hJi
  have hEg : E ⊆ grid F G := fun x hx ↦ hfr ⟨subset_closure hx.1, hx.2⟩
  let P₀ := E ∩ J'
  let Q₀ := E ∩ (interior J')ᶜ
  have hPQ : (P₀ ∩ Q₀).Finite := (finite_grid_inter hF hG hF' hG' hFF' hGG').subset
    fun x hx ↦ ⟨hEg hx.1.1, hfr' ⟨subset_closure hx.1.2, hx.2.2⟩⟩
  have hblock : ∀ l ∉ N, ∀ z, block (aimMap (D := D) p) l z ∈ R ∩ T → z ∈ P' l ∩ Q' l := by
    intro l hl z hz
    have := block_mem_glue.1 (hI hz)
    rwa [ite_eq_right hl] at this
  have hlim : ∀ l, ∀ z ∈ P' l ∩ Q' l, aimMap p l z = l.lim ∧ l.lim ∈ E := by
    intro l z hz
    have h := aimMap_of_inter p l hz.1 hz.2
    exact ⟨h, h ▸ ⟨hPg l z hz.1, hQg l z hz.2⟩⟩
  have hsplit : ∀ (q : Prop) (Z : Set (Tower p D)), IsClosed Z → IsClosed {z | q ∧ z ∈ Z} := by
    intro q Z hZ
    by_cases h : q <;> simp [h, hZ]
  obtain ⟨N', K', R', T', hK', hKc', hR', hT', hU', hRC', hTA', hI'⟩ := exists_cut (k := 1)
    (S := R ∩ T) (continuous_aimMap p) (hR.inter hT) (fun l ↦ by
      by_cases hl : l ∈ N
      · refine (hKc l).mono fun z hz ↦ ?_
        have := block_mem_glue.1 (hI hz)
        rwa [ite_eq_left hl] at this
      · obtain ⟨t, ht⟩ := exists_inter_subset_theta p (D := D) (fun n ↦ l.pt n ∈ J) (s l)
        exact (cut_theta p hD t).mono fun z hz ↦ ht (hblock l hl z hz)) hA' hC' hAC'
    (hE.inter hJ') (hE.inter isOpen_interior.isClosed_compl) (fun b hb ↦ by
      have h : b ∈ E := base_mem_glue.1 (hI hb)
      exact (em (b ∈ J')).imp (fun h' ↦ ⟨h, h'⟩) fun h' ↦ ⟨h, fun h'' ↦ h' (interior_subset h'')⟩)
    (fun b hb ↦ disjoint_left.1 hJC' hb.2) (fun b hb h ↦ hb.2 (hAJ' h)) N
    (fun l ↦ {z | l.lim ∈ J' ∧ z ∈ P' l ∩ Q' l}) (fun l ↦ {z | l.lim ∉ J' ∧ z ∈ P' l ∩ Q' l})
    (fun l ↦ hsplit _ _ ((hP' l).inter (hQ' l))) (fun l ↦ hsplit _ _ ((hP' l).inter (hQ' l)))
    (fun l hl z hz ↦ (em (l.lim ∈ J')).imp (fun h ↦ ⟨h, hblock l hl z hz⟩)
      fun h ↦ ⟨h, hblock l hl z hz⟩)
    (fun l _ z hz ↦ by
      obtain ⟨h, h'⟩ := hlim l z hz.2
      rw [h]
      exact ⟨h', hz.1⟩)
    fun l _ z hz ↦ by
      obtain ⟨h, h'⟩ := hlim l z hz.2
      rw [h]
      exact ⟨h', fun h ↦ hz.1 (interior_subset h)⟩
  refine ⟨R', T', hR', hT', hU', hRC', hTA', (cut_glue_finite (continuous_aimMap p) (k := 0) hPQ
    (fun l ↦ ?_) (fun l ↦ ?_) N' fun l hl ↦ ?_).mono hI'⟩
  · split_ifs
    · exact hK' l
    · exact (hsplit _ _ ((hP' l).inter (hQ' l))).inter (hsplit _ _ ((hP' l).inter (hQ' l)))
  · split_ifs
    · exact hKc' l
    · exact (cut_empty 1).mono fun z hz ↦ hz.2.1 hz.1.1
  · rw [ite_eq_right hl]
    exact eq_empty_of_forall_notMem fun z hz ↦ hz.2.1 hz.1.1

end TopologyByExample.OpenProblems.Resolved.Walls
