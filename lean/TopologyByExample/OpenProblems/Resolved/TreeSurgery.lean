/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SelFrames
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Separation.Regular

/-!
# Thinning rich trees around a frame

The branches of a tree are points of a product of countably many copies of the one-point
compactification of the natural numbers. We show how to replace a rich tree in which a frame lies
by a smaller one in which the frame still lies, such that the branches of the smaller tree belong
to countably many prescribed small sets, or their closure lies in a given open set, or, if thinning
at the good nodes is allowed, they lie in an open set that contains given branches.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter OnePoint Topology

namespace TopologyByExample.OpenProblems.Resolved.RichTrees

variable {κ : Bool} {T R : Set Word} {r s : Word} {V : Set Point}

/-! ### Topology -/

theorem continuous_cons : Continuous fun p : Letter × Point ↦ cons p.1 p.2 := by
  refine continuous_pi fun n ↦ ?_
  cases n with
  | zero => exact continuous_fst
  | succ n => exact (continuous_apply n).comp continuous_snd

theorem continuous_cons_right (v : Letter) : Continuous (cons v) :=
  continuous_cons.comp (continuous_const.prodMk continuous_id)

theorem continuous_tail : Continuous tail := continuous_pi fun n ↦ continuous_apply (n + 1)

theorem continuous_app (s : Word) : Continuous (app s) := by
  induction s with
  | nil => exact continuous_id
  | cons v s ih => exact (continuous_cons_right v).comp ih

theorem app_append (s t : Word) (y : Point) : app (s ++ t) y = app s (app t y) := by
  induction s with
  | nil => rfl
  | cons v s ih => exact congrArg (cons v) ih

theorem app_pre_apply (x y : Point) {i m : ℕ} (h : i < m) : app (pre x m) y i = x i := by
  induction m generalizing x i with
  | zero => lia
  | succ m ih =>
    cases i with
    | zero => rfl
    | succ i => exact ih (tail x) (by lia)

/-- An open set contains a cylinder around each of its points. -/
theorem exists_cylinder (hV : IsOpen V) {x : Point} (hx : x ∈ V) :
    ∃ m, ∀ y, app (pre x m) y ∈ V := by
  obtain ⟨J, u, hu, hJ⟩ := isOpen_pi_iff.mp hV x hx
  refine ⟨J.sup id + 1, fun y ↦ hJ fun i hi ↦ ?_⟩
  have h1 : i < J.sup id + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
  rw [app_pre_apply x y h1]
  exact (hu i hi).2

theorem tendsto_letter : Tendsto (fun a : ℕ ↦ (a : Letter)) atTop (𝓝 ∞) := by
  have h := OnePoint.tendsto_coe_infty (X := ℕ)
  rwa [Filter.coclosedCompact_eq_cocompact, Filter.cocompact_eq_cofinite, Nat.cofinite_eq_atTop]
    at h

/-- The tube lemma for the first letter. -/
theorem eventually_cons {K : Set Point} (hK : IsCompact K) (hV : IsOpen V)
    (h : ∀ y ∈ K, cons ∞ y ∈ V) : ∀ᶠ a : ℕ in atTop, ∀ y ∈ K, cons a y ∈ V :=
  tendsto_letter.eventually <| hK.eventually_forall_of_forall_eventually
    (P := fun v y ↦ cons v y ∈ V) fun y hy ↦
      (hV.preimage continuous_cons).eventually_mem (h y hy)

theorem isOpen_letter (a : ℕ) : IsOpen {(a : Letter)} := by
  have := OnePoint.isOpenEmbedding_coe.isOpenMap {a} (isOpen_discrete _)
  rwa [image_singleton] at this

/-! ### Assembling trees -/

theorem Big.of_tail {A B : Set ℕ} (h : Big κ A) (h1 : κ = true → A ⊆ B) {N : ℕ}
    (h2 : ∀ a ≥ N, a ∈ A → a ∈ B) : Big κ B := by
  cases κ
  · simp only [Big, Bool.false_eq_true, ite_false] at h ⊢
    refine (h.sdiff (finite_Iio N)).mono fun a (ha : a ∈ A \ Iio N) ↦ h2 a (not_lt.mp ha.2) ha.1
  · simp only [Big, ite_true] at h ⊢
    exact univ_subset_iff.mp (h ▸ h1 rfl)

/-- Given a tree above the letter at infinity, finitely many nodes can be chosen above each number,
so that every node above infinity has extensions among almost all of the finite sets, and the
cylinders of the chosen nodes lie in a given open set. -/
theorem exists_nodes_near (hT : Good κ T) (hR : Rich κ R) (hRT : R ⊆ quot T ∞) (hV : IsOpen V)
    (h : ∀ y ∈ body R, cons ∞ y ∈ V) :
    ∃ Ψ : ℕ → Set Word, (∀ a, (Ψ a).Finite) ∧ (∀ a : ℕ, [(a : Letter)] ∈ T → ∀ r ∈ Ψ a,
      r ∈ quot T a ∧ ∀ y, cons a (app r y) ∈ V) ∧ ∀ r ∈ R, ∀ᶠ a in atTop, ∃ r' ∈ Ψ a, r <+: r' := by
  have step (r : Word) (hr : r ∈ R) : ∃ r', r <+: r' ∧ ∃ N : ℕ, ∀ a : ℕ, N ≤ a →
      [(a : Letter)] ∈ T → r' ∈ quot T a ∧ ∀ y, cons a (app r' y) ∈ V := by
    obtain ⟨x, hx⟩ := (hR.res r).exists_mem_body (by rwa [mem_res, List.append_nil])
    have h1 := h _ (hR.app_mem_body.mpr hx)
    obtain ⟨m, hm⟩ := exists_cylinder (hV.preimage (continuous_cons_right ∞)) h1
    have h2 (y : Point) : app (r ++ pre x m) y ∈ cons ∞ ⁻¹' V := by
      rw [← pre_app, Nat.add_comm, pre_add, app_append]
      exact hm _
    have h3 : ∀ᶠ a : ℕ in atTop, ∀ y ∈ range (app (r ++ pre x m)), cons a y ∈ V :=
      eventually_cons (isCompact_range (continuous_app _)) hV <| by
        rintro _ ⟨y, rfl⟩
        exact h2 y
    have h4 := hT.conv (r ++ pre x m) (hRT (hx m))
    obtain ⟨N, hN⟩ := eventually_atTop.mp (h3.and h4)
    exact ⟨_, List.prefix_append _ _, N, fun a ha haT ↦
      ⟨(hN a ha).2 haT, fun y ↦ (hN a ha).1 _ (mem_range_self y)⟩⟩
  choose! f hf N hN using step
  have : Countable Letter := inferInstanceAs (Countable (Option ℕ))
  obtain ⟨e, he⟩ := exists_injective_nat Word
  refine ⟨fun a ↦ f '' {r | r ∈ R ∧ e r ≤ a ∧ N r ≤ a}, fun a ↦ ?_, ?_, fun r hr ↦ ?_⟩
  · have h1 : {r | r ∈ R ∧ e r ≤ a ∧ N r ≤ a} ⊆ e ⁻¹' Iic a := fun r hr ↦ hr.2.1
    exact (((finite_Iic a).preimage he.injOn).subset h1).image f
  · rintro a ha _ ⟨r, hr, rfl⟩
    exact hN r hr.1 a hr.2.2 ha
  · filter_upwards [eventually_ge_atTop (e r), eventually_ge_atTop (N r)] with a h1 h2
    exact ⟨f r, mem_image_of_mem f ⟨hr, h1, h2⟩, hf r hr⟩

/-- Trees above infinity and above the numbers, as a function of the letter. -/
def fam (R₀ : Set Word) (R : ℕ → Set Word) (v : Letter) : Set Word :=
  @OnePoint.rec ℕ (fun _ ↦ Set Word) R₀ R v

theorem fam_infty {R₀ : Set Word} {R : ℕ → Set Word} : fam R₀ R ∞ = R₀ := rfl

theorem fam_coe {R₀ : Set Word} {R : ℕ → Set Word} (a : ℕ) : fam R₀ R a = R a := rfl

open TopologyByExample.OpenProblems.Resolved.RichTrees.Frame

variable {F : Frame} {k : ℕ} {C : Fin k → Frame} {I : Frame}

/-- Replacing the trees above the successors of a node that is not marked. -/
theorem _root_.TopologyByExample.OpenProblems.Resolved.RichTrees.Frame.Fits.branch_step
    (h : Fits κ (branch k C I) T) {Q : Letter → Set Word → Prop} (hQ : ∀ v, Q v ∅)
    (hI : I ≠ absent → ∃ R ⊆ quot T ∞, Fits κ I R ∧ Q ∞ R)
    (hC : ∀ i : Fin k, C i ≠ absent →
      ∃ R ⊆ quot T ((i : ℕ) : Letter), Fits κ (C i) R ∧ Q ((i : ℕ) : Letter) R) :
    ∃ R : Letter → Set Word, mk R ⊆ T ∧ Fits κ (branch k C I) (mk R) ∧ (∀ v, Q v (R v)) ∧
      ∀ a : ℕ, k ≤ a → R a = ∅ := by
  classical
  have key (G : Frame) (v : Letter)
      (hG : G ≠ absent → ∃ R ⊆ quot T v, Fits κ G R ∧ Q v R) :
      ∃ R ⊆ quot T v, Rich κ R ∧ Fits κ G R ∧ Q v R ∧ (G ≠ absent → [] ∈ R) := by
    by_cases hGa : G = absent
    · subst hGa
      exact ⟨∅, empty_subset _, .empty, trivial, hQ v, fun h ↦ (h rfl).elim⟩
    · obtain ⟨R, hR, hF, hq⟩ := hG hGa
      exact ⟨R, hR, (hF.rich hGa).1, hF, hq, fun _ ↦ (hF.rich hGa).2⟩
  obtain ⟨R₀, hR₀, hr₀, hF₀, hq₀, hn₀⟩ := key I ∞ hI
  choose R₁ hR₁ hr₁ hF₁ hq₁ hn₁ using fun i ↦ key (C i) _ (hC i)
  let S : Letter → Set Word := fam R₀ fun a ↦ if h : a < k then R₁ ⟨a, h⟩ else ∅
  have hS {a : ℕ} (h : a < k) : S a = R₁ ⟨a, h⟩ := dite_eq_left h
  have hS' {a : ℕ} (h : k ≤ a) : S a = ∅ := dite_eq_right h.not_gt
  have hrich (v) : Rich κ (S v) := by
    induction v using OnePoint.rec with
    | infty => exact hr₀
    | coe a =>
      rcases lt_or_ge a k with h | h
      · exact hS h ▸ hr₁ _
      · exact hS' h ▸ .empty
  refine ⟨S, mk_subset h.1.2 fun v ↦ ?_, ⟨⟨?_, nil_mem_mk⟩, hF₀, fun i ↦ ?_, h.2.2.2⟩, fun v ↦ ?_,
    fun a ↦ hS'⟩
  · induction v using OnePoint.rec with
    | infty => exact hR₀
    | coe a =>
      rcases lt_or_ge a k with h | h
      · exact hS h ▸ hR₁ _
      · exact hS' h ▸ empty_subset _
  · rcases h.2.2.2 with h1 | ⟨i, h1⟩
    · exact rich_mk (v := ∞) hrich (hn₀ h1)
    · exact rich_mk (v := ((i : ℕ) : Letter)) hrich (hS i.isLt ▸ hn₁ i h1)
  · rw [quot_mk, hS i.isLt]
    exact hF₁ i
  · induction v using OnePoint.rec with
    | infty => exact hq₀
    | coe a =>
      rcases lt_or_ge a k with h | h
      · exact hS h ▸ hq₁ ⟨a, h⟩
      · exact hS' h ▸ hQ _

/-- Replacing the trees above the successors of a marked node. -/
theorem _root_.TopologyByExample.OpenProblems.Resolved.RichTrees.Frame.Fits.good_step
    (h : Fits κ (good k C I) T) {R₀ : Set Word} (hR₀ : R₀ ⊆ quot T ∞) (hI : Fits κ I R₀)
    (hV : IsOpen V) (hRV : ∀ y ∈ body R₀, cons ∞ y ∈ V) {Q P : ℕ → Set Word → Prop}
    (hQ : ∀ a, Q a ∅) (hP : ∀ a, P a ∅)
    (h1 : ∀ i : Fin k, C i ≠ absent →
      ∃ R ⊆ quot T ((i : ℕ) : Letter), Fits κ (C i) R ∧ Q i R)
    (h2 : ∀ a : ℕ, k ≤ a → [(a : Letter)] ∈ T →
      ∃ R ⊆ quot T a, Rich κ R ∧ (R = ∅ ∨ nodes I ⊆ R) ∧ (κ = true → [] ∈ R) ∧ Q a R)
    (h3 : ∀ᶠ a : ℕ in atTop, [(a : Letter)] ∈ T → ∀ Ψ : Set Word, Ψ.Finite → Ψ ⊆ quot T a →
      (∀ r ∈ Ψ, ∀ y, cons a (app r y) ∈ V) →
        ∃ R ⊆ quot T a, Rich κ R ∧ Ψ ⊆ R ∧ Q a R ∧ P a R) :
    ∃ R : ℕ → Set Word, mk (fam R₀ R) ⊆ T ∧ Fits κ (good k C I) (mk (fam R₀ R)) ∧
      (∀ a, Q a (R a)) ∧ ∀ᶠ a in atTop, P a (R a) := by
  classical
  obtain ⟨hT, -, -, hg, hIa, hCa, -⟩ := h
  have hr₀ := hI.rich hIa
  obtain ⟨Ψ, hΨf, hΨ, hΨR⟩ := exists_nodes_near hg hr₀.1 hR₀ hV hRV
  have h4 : ∀ᶠ a in atTop, ∀ r ∈ nodes I, ∃ r' ∈ Ψ a, r <+: r' :=
    (eventually_all_finite (nodes_finite I)).mpr fun r hr ↦ hΨR r (hI.nodes_subset hr)
  obtain ⟨N, hN⟩ := eventually_atTop.mp ((h3.and h4).and (eventually_ge_atTop k))
  have key (a : ℕ) : ∃ R ⊆ quot T a, Rich κ R ∧ Q a R ∧
      (∀ h : a < k, Fits κ (C ⟨a, h⟩) R ∧ ([] ∈ R → C ⟨a, h⟩ ≠ absent)) ∧
      (k ≤ a → [] ∈ R → nodes I ⊆ R) ∧ (κ = true → [(a : Letter)] ∈ T → [] ∈ R) ∧
      (N ≤ a → [(a : Letter)] ∈ T → [] ∈ R ∧ Ψ a ⊆ R) ∧ (N ≤ a → P a R) := by
    rcases lt_or_ge a k with hak | hak
    · have hNa : ¬N ≤ a := fun h ↦ (hN a h).2.not_gt hak
      by_cases hCi : C ⟨a, hak⟩ = absent
      · refine ⟨∅, empty_subset _, .empty, hQ a, fun _ ↦ ⟨hCi ▸ trivial, fun h ↦ h.elim⟩,
          fun h ↦ (h.not_gt hak).elim, fun _ h ↦ (hCa ⟨a, hak⟩ h hCi).elim, fun h ↦ (hNa h).elim,
          fun h ↦ (hNa h).elim⟩
      · obtain ⟨R, hR, hF, hq⟩ := h1 ⟨a, hak⟩ hCi
        exact ⟨R, hR, (hF.rich hCi).1, hq, fun _ ↦ ⟨hF, fun _ ↦ hCi⟩,
          fun h ↦ (h.not_gt hak).elim, fun _ _ ↦ (hF.rich hCi).2, fun h ↦ (hNa h).elim,
          fun h ↦ (hNa h).elim⟩
    · by_cases haT : [(a : Letter)] ∈ T
      · by_cases haN : N ≤ a
        · obtain ⟨R, hR, hr, hΨa, hq, hp⟩ := (hN a haN).1.1 haT (Ψ a) (hΨf a)
            (fun r hr ↦ (hΨ a haT r hr).1) fun r hr ↦ (hΨ a haT r hr).2
          have h5 : nodes I ⊆ R := fun r hr' ↦ by
            obtain ⟨r', h5, h6⟩ := (hN a haN).1.2 r hr'
            obtain ⟨u, rfl⟩ := h6
            exact hr.pre _ _ (hΨa h5)
          exact ⟨R, hR, hr, hq, fun h ↦ (hak.not_gt h).elim, fun _ _ ↦ h5, fun _ _ ↦ h5 hIa,
            fun _ _ ↦ ⟨h5 hIa, hΨa⟩, fun _ ↦ hp⟩
        · obtain ⟨R, hR, hr, h5, h6, hq⟩ := h2 a hak haT
          refine ⟨R, hR, hr, hq, fun h ↦ (hak.not_gt h).elim, fun _ h ↦ ?_, fun h _ ↦ h6 h,
            fun h ↦ (haN h).elim, fun h ↦ (haN h).elim⟩
          exact h5.resolve_left (nonempty_of_mem h).ne_empty
      · exact ⟨∅, empty_subset _, .empty, hQ a, fun h ↦ (hak.not_gt h).elim, fun _ h ↦ h.elim,
          fun _ h ↦ (haT h).elim, fun _ h ↦ (haT h).elim, fun _ ↦ hP a⟩
  choose R hR hr hq hC hnI hκ hΨa hPa using key
  have hrich (v) : Rich κ (fam R₀ R v) := by
    induction v using OnePoint.rec with
    | infty => exact hr₀.1
    | coe a => exact hr a
  have hsub : mk (fam R₀ R) ⊆ T := mk_subset hT.2 fun v ↦ by
    induction v using OnePoint.rec with
    | infty => exact hR₀
    | coe a => exact hR a
  refine ⟨R, hsub, ⟨⟨rich_mk (v := ∞) hrich hr₀.2, nil_mem_mk⟩, hI, fun i ↦ (hC i i.isLt).1,
    ⟨hr₀.2, hg.big.of_tail (fun h a ↦ hκ a h) fun a ha haT ↦ (hΨa a ha haT).1, fun r hr' ↦ ?_⟩,
    hIa, fun i ↦ (hC i i.isLt).2, fun a ↦ hnI a⟩, hq, eventually_atTop.mpr ⟨N, hPa⟩⟩
  filter_upwards [hΨR r hr', eventually_ge_atTop N] with a ⟨r', h5, h6⟩ haN haR
  obtain ⟨u, rfl⟩ := h6
  exact (hr a).pre _ _ ((hΨa a haN (hsub haR)).2 h5)

end TopologyByExample.OpenProblems.Resolved.RichTrees
