/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Glue
public import TopologyByExample.OpenProblems.Resolved.NormalUnion

/-!
# Walls over an arc with three families of isolated points

The space `Tower` is obtained from an arc `I` in two steps. First one adds isolated points of three
kinds, such that the points of each kind accumulate at all points of the arc. Then one attaches
bricks. A brick consists of a wall, which is the space `Arc` over a convergent sequence in `I`, and
of isolated points accumulating at all its points. A brick has one of three types `s`, and its
isolated points lie over isolated points of the two kinds different from `s`. The type `s`
restricts the position of the limit `c` of the sequence: `c` does not belong to the dense sets `D i`
with `i ≠ s`.

Here we construct the space and show that it has large inductive dimension at most two. For every
`t` the union of the arc and of the walls of the two types different from `t` has large inductive
dimension at most one, since the arc can be cut at points of `D t`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter unitInterval

namespace TopologyByExample.OpenProblems.Resolved.Walls

open Attach ClosedUnions NormalUnion

/-! ### Enumerations -/

/-- The enumerations used in the construction. -/
structure Pattern where
  /-- The values of the isolated points over the arc. -/
  u : ℕ → I
  /-- The kinds of the isolated points over the arc. -/
  fam : ℕ → Fin 3
  /-- The heights of the isolated points of the walls. -/
  v : ℕ → I
  /-- The isolated points of the bricks, as an enumeration of the isolated points of the walls. -/
  j : ℕ → ℕ
  /-- The preferred kinds of the isolated points of the bricks. -/
  r : ℕ → Fin 3
  hu : ∀ (f : Fin 3) (V : Set I), IsOpen V → V.Nonempty → ∃ᶠ n in atTop, fam n = f ∧ u n ∈ V
  hv : ∀ (k : ℕ) (V : Set I), IsOpen V → V.Nonempty → ∃ᶠ n in atTop, v (2 * n + k) ∈ V
  hj : ∀ (f : Fin 3) (k : ℕ), ∃ᶠ m in atTop, r m = f ∧ j m = k

theorem frequently_fst {α : Type} {e : ℕ → α × ℕ} (he : Function.Surjective e) (a : α) :
    ∃ᶠ n in atTop, (e n).1 = a := by
  choose c hc using fun m ↦ he (a, m)
  refine Nat.frequently_atTop_iff_infinite.2 (infinite_of_injective_forall_mem (f := c) ?_ ?_)
  · intro m m' h
    have := congrArg e h
    rw [hc, hc] at this
    exact congrArg Prod.snd this
  · intro m
    change (e (c m)).1 = a
    rw [hc]

theorem exists_pattern : Nonempty Pattern := by
  obtain ⟨e, he⟩ := exists_surjective_nat ((Fin 3 × ℚ) × ℕ)
  obtain ⟨e', he'⟩ := exists_surjective_nat ((Fin 3 × ℕ) × ℕ)
  obtain ⟨v, -, hv⟩ := exists_enumeration
  refine ⟨⟨fun n ↦ ratPt (e n).1.2, fun n ↦ (e n).1.1, v, fun m ↦ (e' m).1.2, fun m ↦ (e' m).1.1,
    fun f V hV hVn ↦ ?_, hv, fun f k ↦ ?_⟩⟩
  · obtain ⟨q, hq⟩ := denseRange_ratPt.exists_mem_open hV hVn
    refine (frequently_fst he (f, q)).mono fun n hn ↦ ?_
    rw [hn]
    exact ⟨rfl, hq⟩
  · refine (frequently_fst he' (f, k)).mono fun n hn ↦ ?_
    rw [hn]
    exact ⟨rfl, rfl⟩

/-! ### The space -/

variable (p : Pattern) (D : Fin 3 → Set ℝ)

/-- The index set of the bricks: convergent sequences with a type compatible with the limit. -/
abbrev Wall : Type := {w : Seqs I × Fin 3 // ∀ i, i ≠ w.2 → (w.1.1.val.2 : ℝ) ∉ D i}

/-- A brick: a wall with isolated points accumulating at all its points. -/
abbrev Brick : Type := Space (fun (m : ℕ) (_ : Unit) ↦ isolatedPt p.v (p.j m))

variable {D}

/-- The kinds of the isolated points of a brick. -/
def wfam (w : Wall D) (m : ℕ) : Fin 3 := if p.r m = w.val.2 then w.val.2 + 1 else p.r m

theorem wfam_ne (w : Wall D) (m : ℕ) : wfam p w m ≠ w.val.2 := by
  unfold wfam
  split_ifs with h
  · generalize w.val.2 = s
    revert s
    decide
  · exact h

theorem exists_target (w : Wall D) (m : ℕ) : ∃ n, m ≤ n ∧ p.fam n = wfam p w m ∧
    |(p.u n : ℝ) - w.val.1.1.val.1 (p.j m)| < 1 / ((m : ℝ) + 1) := by
  have hV : IsOpen {t : I | |(t : ℝ) - w.val.1.1.val.1 (p.j m)| < 1 / ((m : ℝ) + 1)} :=
    isOpen_lt ((continuous_subtypeVal.sub continuous_const).abs) continuous_const
  obtain ⟨n, hn, h⟩ := frequently_atTop.1 (p.hu (wfam p w m) _ hV
    ⟨w.val.1.1.val.1 (p.j m), by
      change |_| < _
      rw [sub_self, abs_zero]
      positivity⟩) m
  exact ⟨n, hn, h⟩

/-- The isolated point under an isolated point of a brick. -/
noncomputable def target (w : Wall D) (m : ℕ) : ℕ := (exists_target p w m).choose

theorem le_target (w : Wall D) (m : ℕ) : m ≤ target p w m := (exists_target p w m).choose_spec.1

theorem fam_target (w : Wall D) (m : ℕ) : p.fam (target p w m) = wfam p w m :=
  (exists_target p w m).choose_spec.2.1

theorem abs_target (w : Wall D) (m : ℕ) :
    |(p.u (target p w m) : ℝ) - w.val.1.1.val.1 (p.j m)| < 1 / ((m : ℝ) + 1) :=
  (exists_target p w m).choose_spec.2.2

/-- The map of a brick to the arc with isolated points. -/
noncomputable def wallMap (w : Wall D) (z : Brick p) : Arc p.u :=
  z.val.2.elim (limitPt p.u (arcMap p.v w.val.1 z.val.1)) fun q ↦ isolatedPt p.u (target p w q.1)

/-- The points of the wall of a brick. -/
def wallPt (k : Arc p.v) : Brick p := base _ k

/-- The isolated points of a brick. -/
def dustPt (m : ℕ) : Brick p := block (fun (m : ℕ) (_ : Unit) ↦ isolatedPt p.v (p.j m)) m ()

theorem wallMap_wallPt (w : Wall D) (k : Arc p.v) :
    wallMap p w (wallPt p k) = limitPt p.u (arcMap p.v w.val.1 k) := rfl

theorem wallMap_dustPt (w : Wall D) (m : ℕ) :
    wallMap p w (dustPt p m) = isolatedPt p.u (target p w m) := rfl

theorem arcMap_isolatedPt (i : Seqs I) (n : ℕ) : arcMap p.v i (isolatedPt p.v n) = i.1.val.1 n :=
  rfl

theorem arcMap_limitPt (i : Seqs I) (s : I) : arcMap p.v i (limitPt p.v s) = i.1.val.2 := rfl

theorem continuous_wallMap (w : Wall D) : Continuous (wallMap p w) := by
  refine continuous_of_blocks (fun _ ↦ continuous_const) (fun _ ↦ continuous_of_discreteTopology)
    fun k G hG hk ↦ ?_
  obtain ⟨O, E, hO, hkO, hOG, hE⟩ := exists_nhds hG hk
  obtain ⟨ε, hε, hεO⟩ := Metric.isOpen_iff.1 hO _ hkO
  obtain ⟨M, hM⟩ := exists_nat_one_div_lt (half_pos hε)
  let t := arcMap p.v w.val.1 k
  have hc := continuous_arcMap p.v w.val.1
  refine ⟨arcMap p.v w.val.1 ⁻¹' Metric.ball t (ε / 2), Finset.range (M + 1 + E.sup id + 1),
    Metric.isOpen_ball.preimage hc, Metric.mem_ball_self (half_pos hε), fun k' hk' ↦ ?_,
    fun m hm _ hk' ↦ ?_⟩
  · exact hOG _ (hεO (Metric.ball_subset_ball (half_le_self hε.le) hk'))
  · have hm : M + 1 + E.sup id + 1 ≤ m := not_lt.1 fun h ↦ hm (Finset.mem_range.2 h)
    have hmt := le_target p w m
    refine hE _ (fun h ↦ ?_) () (hεO ?_)
    · have := Finset.le_sup (f := id) h
      simp only [id] at this
      omega
    · have h1 := abs_target p w m
      have h2 : |((w.val.1.1.val.1 (p.j m) : I) : ℝ) - t| < ε / 2 := hk'
      have h3 : 1 / ((m : ℝ) + 1) < ε / 2 :=
        (Nat.one_div_le_one_div (by omega : M ≤ m)).trans_lt hM
      change |(p.u (target p w m) : ℝ) - t| < ε
      calc _ ≤ _ := abs_sub_le _ ((w.val.1.1.val.1 (p.j m) : I) : ℝ) _
        _ < ε / 2 + ε / 2 := add_lt_add (h1.trans h3) h2
        _ = ε := add_halves ε

variable (D) in
/-- The arc with isolated points and all bricks. -/
abbrev Tower : Type := Space (wallMap (D := D) p)

instance : CompactSpace (Brick p) := compactSpace fun _ ↦ continuous_const

instance : CompactSpace (Tower p D) := compactSpace (continuous_wallMap p)

theorem brick_cases (z : Brick p) : (∃ k, z = wallPt p k) ∨ ∃ m, z = dustPt p m :=
  (cases _ z).imp id fun ⟨m, _, h⟩ ↦ ⟨m, h⟩

/-! ### The large inductive dimension of the tower -/

theorem cut_unit : Cut 1 (univ : Set Unit) := cut_finite (toFinite _) 0

/-- Disjoint closed sets of an arc with isolated points are separated by finite sets. -/
theorem arc_partition (u : ℕ → I) (A C : Set (Arc u)) (hA : IsClosed A) (hC : IsClosed C)
    (hAC : Disjoint A C) : ∃ P₀ Q₀ : Set (Arc u), IsClosed P₀ ∧ IsClosed Q₀ ∧ P₀ ∪ Q₀ = univ ∧
      Disjoint P₀ C ∧ Disjoint Q₀ A ∧ (P₀ ∩ Q₀).Finite := by
  classical
  obtain ⟨P₀, Q₀, hP₀, hQ₀, hPQ, h₁, h₂, hfin⟩ := exists_finite_partition (base _ ⁻¹' A)
    (base _ ⁻¹' C) (hA.preimage (continuous_base _)) (hC.preimage (continuous_base _))
    (hAC.preimage _)
  have hu : ∀ b, b ∈ P₀ ∪ Q₀ := fun b ↦ hPQ ▸ mem_univ b
  obtain ⟨N, K, R, T, -, hK, hR, hT, hU, hRC, hTA, hI⟩ := exists_cut (k := 0) (S := univ)
    (fun _ : ℕ ↦ continuous_const) isClosed_univ (fun _ ↦ cut_unit) hA hC hAC hP₀ hQ₀
    (fun b _ ↦ hu b) (fun b hb ↦ disjoint_left.1 h₁ hb) (fun b hb ↦ disjoint_left.1 h₂ hb) ∅
    (fun n ↦ {_x | u n ∈ P₀}) (fun n ↦ {_x | u n ∉ P₀}) (fun _ ↦ isClosed_discrete _)
    (fun _ ↦ isClosed_discrete _) (fun n _ _ _ ↦ em _) (fun n _ _ h ↦ h)
    fun n _ _ h ↦ (hu _).resolve_left h
  refine ⟨R, T, hR, hT, univ_subset_iff.1 hU, hRC, hTA, (hfin.image (base _)).subset ?_⟩
  intro z hz
  rcases hI ⟨mem_univ z, hz⟩ with ⟨b, hb, rfl⟩ | ⟨n, q, hq, rfl⟩
  · exact ⟨b, hb, rfl⟩
  · dsimp only at hq
    split_ifs at hq
    · have h : K n = ∅ := hK n
      rw [h] at hq
      exact hq.elim
    · exact (hq.2 hq.1).elim

theorem cut_brick : Cut 2 (univ : Set (Brick p)) :=
  cut_space (fun _ ↦ continuous_const) (fun _ ↦ cut_unit) (arc_partition p.v)

theorem cut_tower : Cut 3 (univ : Set (Tower p D)) :=
  cut_space (continuous_wallMap p) (fun _ ↦ cut_brick p) (arc_partition p.u)

/-- Disjoint closed subsets of the interval are separated by finite subsets of a dense set. -/
theorem exists_partition_in {E : Set ℝ} (hE : Dense E) {A C : Set I} (hA : IsClosed A)
    (hC : IsClosed C) (hAC : Disjoint A C) : ∃ P₀ Q₀ : Set I, IsClosed P₀ ∧ IsClosed Q₀ ∧
      P₀ ∪ Q₀ = univ ∧ Disjoint P₀ C ∧ Disjoint Q₀ A ∧ (P₀ ∩ Q₀).Finite ∧
        ∀ x ∈ P₀ ∩ Q₀, (x : ℝ) ∈ E := by
  obtain ⟨J, hJ, hAJ, hJC, hfin, hJE⟩ : ∃ J : Set I, IsOpen J ∧ A ⊆ J ∧ Disjoint (closure J) C ∧
      (frontier J).Finite ∧ ∀ x ∈ frontier J, (x : ℝ) ∈ E := by
    refine hA.isCompact.induction_on (p := fun K ↦ ∃ J : Set I, IsOpen J ∧ K ⊆ J ∧
      Disjoint (closure J) C ∧ (frontier J).Finite ∧ ∀ x ∈ frontier J, (x : ℝ) ∈ E)
      ⟨∅, by simp⟩ ?_ ?_ ?_
    · rintro s t hst ⟨J, hJ, h, h'⟩
      exact ⟨J, hJ, hst.trans h, h'⟩
    · rintro s t ⟨J, hJ, hs, h, hf, hE⟩ ⟨J', hJ', ht, h', hf', hE'⟩
      have hsub : frontier (J ∪ J') ⊆ frontier J ∪ frontier J' := (frontier_union_subset _ _).trans
        (union_subset_union inter_subset_left inter_subset_right)
      refine ⟨J ∪ J', hJ.union hJ', union_subset_union hs ht, ?_, (hf.union hf').subset hsub,
        fun x hx ↦ (hsub hx).elim (hE x) (hE' x)⟩
      rw [closure_union]
      exact h.union_left h'
    · intro x hx
      obtain ⟨W, hW, hWC⟩ := isOpen_induced_iff.1 hC.isOpen_compl
      have hxW : (x : ℝ) ∈ W := by
        have : x ∈ ((↑) : I → ℝ) ⁻¹' W := hWC ▸ disjoint_left.1 hAC hx
        exact this
      obtain ⟨a, b, hab, hs⟩ := mem_nhds_iff_exists_Ioo_subset.1 (hW.mem_nhds hxW)
      obtain ⟨a', ha', haE⟩ := hE.exists_between hab.1
      obtain ⟨b', hb', hbE⟩ := hE.exists_between hab.2
      have hc : Continuous ((↑) : I → ℝ) := continuous_subtypeVal
      have hf : frontier (((↑) : I → ℝ) ⁻¹' Ioo a' b') ⊆ ((↑) : I → ℝ) ⁻¹' {a', b'} := by
        refine (hc.frontier_preimage_subset _).trans ?_
        rw [frontier_Ioo (haE.2.trans hbE.1)]
      refine ⟨((↑) : I → ℝ) ⁻¹' Ioo a' b', mem_nhdsWithin_of_mem_nhds
        ((isOpen_Ioo.preimage hc).mem_nhds ⟨haE.2, hbE.1⟩), _, isOpen_Ioo.preimage hc, Subset.rfl,
        ?_, ((toFinite ({a', b'} : Set ℝ)).preimage Subtype.val_injective.injOn).subset hf, ?_⟩
      · rw [disjoint_left]
        intro y hy hyC
        have h1 : (y : ℝ) ∈ Icc a' b' := closure_minimal Ioo_subset_Icc_self isClosed_Icc
          (hc.closure_preimage_subset _ hy)
        have h2 : y ∈ ((↑) : I → ℝ) ⁻¹' W :=
          hs ⟨haE.1.trans_le h1.1, h1.2.trans_lt hbE.2⟩
        rw [hWC] at h2
        exact h2 hyC
      · intro y hy
        rcases hf hy with h | h
        · exact (show (y : ℝ) = a' from h) ▸ ha'
        · exact (show (y : ℝ) = b' from h) ▸ hb'
  have hI : closure J ∩ Jᶜ = frontier J := by rw [hJ.frontier_eq]; rfl
  refine ⟨closure J, Jᶜ, isClosed_closure, hJ.isClosed_compl, ?_, hJC,
    disjoint_compl_left.mono_right hAJ, hI ▸ hfin, hI ▸ hJE⟩
  exact eq_univ_of_forall fun x ↦ (em (x ∈ J)).imp (fun h ↦ subset_closure h) id

variable (D) in
/-- The arc and the walls of all types different from `t`. -/
noncomputable def theta (t : Fin 3) : Set (Tower p D) :=
  glue _ (glue _ univ fun _ ↦ ∅) fun w ↦ {z | w.val.2 ≠ t ∧ z ∈ glue _ univ fun _ ↦ ∅}

theorem isClosed_arc (u : ℕ → I) {Z : Set I} (hZ : IsClosed Z) :
    IsClosed (glue (fun (n : ℕ) (_ : Unit) ↦ u n) Z fun _ ↦ ∅) :=
  isClosed_glue (fun _ ↦ continuous_const) hZ (fun _ ↦ isClosed_empty) ∅ fun _ _ _ h ↦ h.elim

theorem isClosed_wall {Z : Set (Arc p.v)} (hZ : IsClosed Z) :
    IsClosed (glue (fun (m : ℕ) (_ : Unit) ↦ isolatedPt p.v (p.j m)) Z fun _ ↦ ∅) :=
  isClosed_glue (fun _ ↦ continuous_const) hZ (fun _ ↦ isClosed_empty) ∅ fun _ _ _ h ↦ h.elim

theorem isClosed_theta (t : Fin 3) : IsClosed (theta p D t) := by
  refine isClosed_glue (continuous_wallMap p) (isClosed_arc p.u isClosed_univ) (fun w ↦ ?_) ∅
    fun w _ z hz ↦ ?_
  · by_cases h : w.val.2 = t
    · simp [h]
    · simpa [h] using isClosed_wall p isClosed_univ
  · rcases hz.2 with ⟨k, -, rfl⟩ | ⟨m, q, hq, -⟩
    · exact base_mem_glue.2 trivial
    · exact hq.elim

/-- The arc and the walls of two types have large inductive dimension at most one. -/
theorem cut_theta (hD : ∀ i, Dense (D i)) (t : Fin 3) : Cut 2 (theta p D t) := by
  classical
  intro A C hA hC hAC
  let b : I → Tower p D := fun s ↦ base _ (limitPt p.u s)
  have hb : Continuous b := (continuous_base _).comp (continuous_base _)
  obtain ⟨P₁, Q₁, hP₁, hQ₁, hPQ, h₁, h₂, hfin, hE⟩ := exists_partition_in (hD t)
    (hA.preimage hb) (hC.preimage hb) (hAC.preimage b)
  have hu : ∀ s, s ∈ P₁ ∪ Q₁ := fun s ↦ hPQ ▸ mem_univ s
  have hcl : ∀ w : Wall D, w.val.2 ≠ t → IsClopen {k | arcMap p.v w.val.1 k ∈ P₁} := by
    intro w hw
    have hc := continuous_arcMap p.v w.val.1
    refine ⟨hP₁.preimage hc, isOpen_iff_mem_nhds.2 fun k hk ↦ ?_⟩
    rcases arc_cases p.v k with ⟨s, rfl⟩ | ⟨n, rfl⟩
    · have hs : arcMap p.v w.val.1 (limitPt p.v s) ∉ Q₁ := fun h ↦
        w.property t hw.symm (hE _ ⟨hk, h⟩)
      filter_upwards [(hQ₁.isOpen_compl.preimage hc).mem_nhds hs] with k' hk'
      exact (hu _).resolve_right hk'
    · filter_upwards [(isOpen_isolated p.v n).mem_nhds rfl] with k' hk'
      rw [show k' = _ from hk']
      exact hk
  have hside : ∀ (Z : Set (Arc p.v)) (w : Wall D), (w.val.2 ≠ t → IsClosed Z) →
      IsClosed {z : Brick p | w.val.2 ≠ t ∧ z ∈ glue _ Z fun _ ↦ ∅} := by
    intro Z w hZ
    by_cases h : w.val.2 = t
    · simp [h]
    · simpa [h] using isClosed_wall p (hZ h)
  have hpart : ∀ {Z : Set I} {x : Arc p.u}, x ∈ glue _ Z (fun _ ↦ ∅) →
      ∃ s ∈ Z, x = limitPt p.u s := by
    rintro Z x (⟨s, hs, rfl⟩ | ⟨n, q, hq, -⟩)
    exacts [⟨s, hs, rfl⟩, hq.elim]
  have hwall : ∀ {Z : Set (Arc p.v)} {x : Brick p}, x ∈ glue _ Z (fun _ ↦ ∅) →
      ∃ k ∈ Z, x = wallPt p k := by
    rintro Z x (⟨s, hs, rfl⟩ | ⟨n, q, hq, -⟩)
    exacts [⟨s, hs, rfl⟩, hq.elim]
  obtain ⟨N, K, R, T, hK, hKc, hR, hT, hU, hRC, hTA, hI⟩ := exists_cut (k := 1)
    (S := theta p D t) (continuous_wallMap p) (isClosed_theta p t)
    (fun w ↦ (cut_brick p).mono (subset_univ _)) hA hC hAC
    (isClosed_arc p.u hP₁) (isClosed_arc p.u hQ₁) (fun x hx ↦ by
      obtain ⟨s, -, rfl⟩ := hpart (base_mem_glue.1 hx)
      exact (hu s).imp base_mem_glue.2 base_mem_glue.2)
    (fun x hx ↦ by
      obtain ⟨s, hs, rfl⟩ := hpart hx
      exact disjoint_left.1 h₁ hs)
    (fun x hx ↦ by
      obtain ⟨s, hs, rfl⟩ := hpart hx
      exact disjoint_left.1 h₂ hs) ∅
    (fun w ↦ {z | w.val.2 ≠ t ∧ z ∈ glue _ {k | arcMap p.v w.val.1 k ∈ P₁} fun _ ↦ ∅})
    (fun w ↦ {z | w.val.2 ≠ t ∧ z ∈ glue _ {k | arcMap p.v w.val.1 k ∉ P₁} fun _ ↦ ∅})
    (fun w ↦ hside _ w fun h ↦ (hcl w h).1) (fun w ↦ hside _ w fun h ↦ (hcl w h).compl.1)
    (fun w _ z hz ↦ by
      obtain ⟨hw, hz⟩ := block_mem_glue.1 hz
      obtain ⟨k, -, rfl⟩ := hwall hz
      exact (em (arcMap p.v w.val.1 k ∈ P₁)).imp (fun h ↦ ⟨hw, base_mem_glue.2 h⟩)
        fun h ↦ ⟨hw, base_mem_glue.2 h⟩)
    (fun w _ z hz ↦ by
      obtain ⟨k, hk, rfl⟩ := hwall hz.2
      exact base_mem_glue.2 hk)
    fun w _ z hz ↦ by
      obtain ⟨k, hk, rfl⟩ := hwall hz.2
      exact base_mem_glue.2 ((hu _).resolve_left hk)
  refine ⟨R, T, hR, hT, hU, hRC, hTA, (cut_glue_finite (continuous_wallMap p) (k := 0)
    ((hfin.image (limitPt p.u)).subset ?_) (fun w ↦ ?_) (fun w ↦ ?_) N fun w hw ↦ ?_).mono hI⟩
  · rintro x ⟨hx, hx'⟩
    obtain ⟨s, hs, rfl⟩ := hpart hx
    exact ⟨s, ⟨hs, base_mem_glue.1 hx'⟩, rfl⟩
  · split_ifs
    · exact hK w
    · exact (hside _ w fun h ↦ (hcl w h).1).inter (hside _ w fun h ↦ (hcl w h).compl.1)
  · split_ifs
    · exact hKc w
    · refine (cut_empty 1).mono ?_
      rintro z ⟨⟨-, hz⟩, -, hz'⟩
      obtain ⟨k, hk, rfl⟩ := hwall hz
      exact base_mem_glue.1 hz' hk
  · rw [ite_eq_right hw]
    refine eq_empty_of_forall_notMem ?_
    rintro z ⟨⟨-, hz⟩, -, hz'⟩
    obtain ⟨k, hk, rfl⟩ := hwall hz
    exact base_mem_glue.1 hz' hk

end TopologyByExample.OpenProblems.Resolved.Walls
