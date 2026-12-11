/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0067.Splitting
public import TopologyByExample.Theorems.CountablyMetacompactDecreasing

/-!
# A layered space from a trace system

A point above the bottom level requires a tail of its trace in the preceding
level, with finitely many later traces removed. We follow the layered method
of Carvalho and Rodrigues (arXiv:2612.09821, §§3–4). Unbounded levels of a
closed set propagate upward, so two uncountable closed sets must meet.

In a countable initial segment we number the traces, making them disjoint by
deleting the earlier numbered traces from each one. This assigns each point
at most one parent. Propagating one prescribed color down the resulting edges
until the other closed set is reached gives a countable clopen separator.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.SeparableDowker.Trace

local notation "Ω" => OmegaOne

variable {s : System} {δ η : Ω} {P Q : Ω → Prop}

/-- A condition holds along a tail of the trace after deleting finitely many later traces. -/
def Near (s : System) (δ : Ω) (P : Ω → Prop) : Prop :=
  ⊥ < δ → ∃ θ < δ, ∃ F : Finset Ω, (∀ η ∈ F, δ < η) ∧
    ∀ ξ, θ < ξ → ξ ∈ s.A δ → (∀ η ∈ F, ξ ∉ s.A η) → P ξ

/-- A weaker condition also holds near the given ordinal. -/
theorem Near.mono (hp : Near s δ P) (h : ∀ ξ, P ξ → Q ξ) : Near s δ Q := by
  intro hd
  obtain ⟨θ, hθ, F, hf, hP⟩ := hp hd
  exact ⟨θ, hθ, F, hf, fun ξ hx ha hF ↦ h ξ (hP ξ hx ha hF)⟩

/-- Two tail conditions hold simultaneously after a common cutoff. -/
theorem Near.and (hp : Near s δ P) (hq : Near s δ Q) :
    Near s δ (fun ξ ↦ P ξ ∧ Q ξ) := by
  intro hd
  obtain ⟨θ, hθ, F, hf, hP⟩ := hp hd
  obtain ⟨θ', hθ', F', hf', hQ⟩ := hq hd
  refine ⟨max θ θ', max_lt hθ hθ', F ∪ F', fun η hη ↦ ?_, fun ξ hx ha hF ↦ ?_⟩
  · exact (Finset.mem_union.mp hη).elim (hf η) (hf' η)
  · exact ⟨hP ξ ((le_max_left _ _).trans_lt hx) ha fun η hη ↦ hF η (Finset.mem_union_left _ hη),
      hQ ξ ((le_max_right _ _).trans_lt hx) ha fun η hη ↦ hF η (Finset.mem_union_right _ hη)⟩

/-- A trace is large for its own tail conditions. -/
theorem near_mem (s : System) (δ : Ω) : Near s δ (fun ξ ↦ ξ ∈ s.A δ) :=
  fun hd ↦ ⟨⊥, hd, ∅, by simp, fun _ _ h _ ↦ h⟩

private theorem near_gt (s : System) (h : η < δ) : Near s δ (fun ξ ↦ η < ξ) :=
  fun _ ↦ ⟨η, h, ∅, by simp, fun _ h _ _ ↦ h⟩

private theorem near_avoid (s : System) (h : η ≠ δ) : Near s δ (fun ξ ↦ ξ ∉ s.A η) := by
  rcases lt_or_gt_of_ne h with h | h
  · exact (near_gt s h).mono fun _ hx ha ↦ hx.asymm (s.below η ha)
  · exact fun hd ↦ ⟨⊥, hd, {η}, by simpa using h,
      fun _ _ _ hF ↦ hF η (Finset.mem_singleton_self _)⟩

private theorem near_avoid_finite {T : Set Ω} (ht : T.Finite) (hd : δ ∉ T) (s : System) :
    Near s δ (fun ξ ↦ ∀ η ∈ T, ξ ∉ s.A η) := by
  induction T, ht using Set.Finite.induction_on with
  | empty => exact (near_mem s δ).mono fun _ _ _ h ↦ (notMem_empty _ h).elim
  | @insert η T _ _ ih =>
    have hne : η ≠ δ := fun h ↦ hd (h ▸ mem_insert η T)
    have hT : δ ∉ T := fun h ↦ hd (mem_insert_of_mem _ h)
    refine ((near_avoid s hne).and (ih hT)).mono ?_
    intro ξ hx i hi
    rcases Set.mem_insert_iff.mp hi with rfl | hi
    · exact hx.1
    · exact hx.2 i hi

/-- Points have a countable ordinal coordinate and a natural number level. -/
structure Point (_s : System) where
  /-- Ordinal coordinate. -/
  o : Ω
  /-- Level. -/
  n : ℕ

instance : TopologicalSpace (Point s) where
  IsOpen U := ∀ δ n, (⟨δ, n + 1⟩ : Point s) ∈ U → Near s δ fun ξ ↦ (⟨ξ, n⟩ : Point s) ∈ U
  isOpen_univ δ _ _ := (near_mem s δ).mono fun _ _ ↦ trivial
  isOpen_inter _ _ hU hV δ n h := (hU δ n h.1).and (hV δ n h.2)
  isOpen_sUnion S hS δ n h := by
    obtain ⟨U, hU, hu⟩ := mem_sUnion.mp h
    exact (hS U hU δ n hu).mono fun _ hx ↦ mem_sUnion.mpr ⟨U, hU, hx⟩

instance : T1Space (Point s) where
  t1 p := by
    apply isOpen_compl_iff.mp
    intro δ n _
    by_cases h : p.o < δ
    · exact (near_gt s h).mono fun ξ hx he ↦ hx.ne (congrArg Point.o (mem_singleton_iff.mp he)).symm
    · exact (near_mem s δ).mono fun ξ hx he ↦
        h ((congrArg Point.o (mem_singleton_iff.mp he)) ▸ s.below δ hx)

private def level (F : Set (Point s)) (n : ℕ) : Set Ω := {ξ | (⟨ξ, n⟩ : Point s) ∈ F}

variable {F G : Set (Point s)} {n : ℕ}

private theorem mem_of_hits (hF : IsClosed F) (hd : ⊥ < δ)
    (hh : Hits s.A δ (level F n)) : (⟨δ, n + 1⟩ : Point s) ∈ F := by
  by_contra hn
  obtain ⟨θ, hθ, T, ht, hp⟩ := hF.isOpen_compl δ n hn hd
  obtain ⟨ξ, hξ, h, ha, hT⟩ := hh θ hθ T ht
  exact hp ξ h ha hT hξ

private theorem higher (hF : IsClosed F) (hn : ¬BddAbove (level F n)) {m : ℕ} (h : n ≤ m) :
    ¬BddAbove (level F m) := by
  induction m, h using Nat.le_induction with
  | base => exact hn
  | succ m _ ih =>
    apply not_bddAbove_iff.mpr
    intro b
    obtain ⟨δ, hd, hh, _⟩ := s.hits _ _ ih ih b
    exact ⟨δ, mem_of_hits hF (bot_le.trans_lt hd) hh, hd⟩

private theorem unbounded_level (h : ¬ F.Countable) : ∃ n, ¬BddAbove (level F n) := by
  by_contra! hf
  apply h
  have hc (n : ℕ) : (level F n).Countable := by
    obtain ⟨β, hβ⟩ := hf n
    exact (OmegaOne.countable_Iic β).mono fun _ hx ↦ hβ hx
  refine (countable_iUnion fun n ↦ (hc n).image (fun ξ ↦ (⟨ξ, n⟩ : Point s))).mono ?_
  rintro ⟨ξ, n⟩ hξ
  exact mem_iUnion.mpr ⟨n, ξ, hξ, rfl⟩

/-- Two disjoint closed sets cannot both be uncountable. -/
theorem countable_or (hF : IsClosed F) (hG : IsClosed G) (hd : Disjoint F G) :
    F.Countable ∨ G.Countable := by
  by_contra! h
  obtain ⟨m, hm⟩ := unbounded_level h.1
  obtain ⟨n, hn⟩ := unbounded_level h.2
  obtain ⟨δ, hδ, hf, hg⟩ := s.hits _ _ (higher hF hm (le_max_left m n))
    (higher hG hn (le_max_right m n)) ⊥
  exact disjoint_left.mp hd (mem_of_hits hF hδ hf) (mem_of_hits hG hδ hg)

private theorem uncountable_tail (s : System) (n : ℕ) :
    ¬ {p : Point s | n < p.n}.Countable := by
  intro h
  have hc := h.image Point.o
  apply (not_countable_univ (α := Ω))
  apply hc.mono
  intro ξ _
  exact ⟨⟨ξ, n + 1⟩, Nat.lt_succ_self _, rfl⟩

/-- The tails of the levels give a decreasing sequence witnessing failure of
countable paracompactness. -/
theorem not_countablyParacompact (s : System) : ¬CountablyParacompactSpace (Point s) := by
  intro h
  have : CountablyMetacompactSpace (Point s) :=
    countablyMetacompactSpace_of_countablyParacompactSpace
  let T (n : ℕ) := {p : Point s | n < p.n}
  have ht (n) : IsClosed (T n) := by
    apply isOpen_compl_iff.mp
    intro δ m h
    exact (near_mem s δ).mono fun _ _ hm ↦ h (Nat.lt_succ_of_lt hm)
  have hm : Antitone T := fun _ _ h _ h' ↦ lt_of_le_of_lt h h'
  have he : ⋂ n, T n = ∅ := eq_empty_iff_forall_notMem.mpr fun p hp ↦
    (lt_irrefl p.n) (mem_iInter.mp hp p.n)
  obtain ⟨U, hu, hs, he'⟩ := exists_open_supersets_of_countablyMetacompactSpace T ht hm he
  have hc (n) : (U n)ᶜ.Countable :=
    (countable_or (ht n) (hu n).isClosed_compl (disjoint_compl_right.mono_left (hs n))).resolve_left
      (uncountable_tail s n)
  have hall := countable_iUnion hc
  rw [← compl_iInter, he', compl_empty] at hall
  exact uncountable_tail s 0 (hall.mono (subset_univ _))

/-- In a countable initial segment, thin each trace to a set of children
without changing its filter of tails. Each child has at most one parent. -/
private theorem children (s : System) (β : Ω) :
    ∃ R : Ω → Ω → Prop, (∀ δ ≤ β, Near s δ (R δ)) ∧
      (∀ {δ ξ}, R δ ξ → ξ < δ) ∧ (∀ {δ η ξ}, R δ ξ → R η ξ → δ = η) := by
  obtain ⟨r, hr⟩ := countable_iff_exists_injOn.mp (OmegaOne.countable_Iic β)
  let T (δ : Ω) := {η | η ≤ β ∧ r η < r δ}
  let R (δ ξ : Ω) := δ ≤ β ∧ ξ ∈ s.A δ ∧ ∀ η ∈ T δ, ξ ∉ s.A η
  refine ⟨R, fun δ hδ ↦ ?_, fun {_ _} h ↦ s.below _ h.2.1, ?_⟩
  · have ht : (T δ).Finite := by
      refine Set.Finite.of_finite_image (s := T δ) (f := r) ?_ (hr.mono (fun _ h ↦ h.1))
      exact (finite_Iio (r δ)).subset (image_subset_iff.mpr fun _ h ↦ h.2)
    have hd : δ ∉ T δ := fun h ↦ (lt_irrefl _) h.2
    exact ((near_mem s δ).and (near_avoid_finite ht hd s)).mono fun _ h ↦ ⟨hδ, h⟩
  · intro δ η ξ h k
    rcases lt_trichotomy (r δ) (r η) with hl | he | hg
    · exact (k.2.2 δ ⟨h.1, hl⟩ h.2.1).elim
    · exact hr h.1 k.1 he
    · exact (h.2.2 η ⟨k.1, hg⟩ k.2.1).elim

private inductive Paint (F G : Set (Point s)) (R : Ω → Ω → Prop) : Point s → Prop where
  | seed {p} : p ∈ F → Paint F G R p
  | descend {δ ξ n} : R δ ξ → Paint F G R ⟨δ, n + 1⟩ → (⟨ξ, n⟩ : Point s) ∉ G →
      Paint F G R ⟨ξ, n⟩

/-- The small side of a disjoint closed pair can be covered by a countable
clopen set missing the other side. -/
theorem countable_separator (hF : IsClosed F) (hG : IsClosed G) (hd : Disjoint F G)
    (hc : F.Countable) :
    ∃ C : Set (Point s), C.Countable ∧ IsClopen C ∧ F ⊆ C ∧ Disjoint C G := by
  obtain ⟨β, hb⟩ := OmegaOne.bddAbove_of_countable (hc.image Point.o)
  obtain ⟨R, hR, hlt, hu⟩ := children s β
  let C : Set (Point s) := {p | Paint F G R p}
  have hbound (p) (hp : Paint F G R p) : p.o ≤ β := by
    induction hp with
    | seed h => exact hb (mem_image_of_mem Point.o h)
    | descend h _ _ ih => exact (hlt h).le.trans ih
  have hCG : Disjoint C G := by
    refine disjoint_left.mpr fun p hp ↦ ?_
    cases hp with
    | seed h => exact disjoint_left.mp hd h
    | descend _ _ h => exact h
  refine ⟨C, ?_, ⟨isOpen_compl_iff.mp ?_, ?_⟩, fun _ h ↦ Paint.seed h, hCG⟩
  · have hprod := (OmegaOne.countable_Iic β).prod (countable_univ (α := ℕ))
    apply (hprod.image (fun p ↦ (⟨p.1, p.2⟩ : Point s))).mono
    intro p hp
    exact ⟨(p.o, p.n), ⟨hbound p hp, trivial⟩, rfl⟩
  · intro δ n hp
    rcases le_or_gt δ β with hδ | hδ
    · have hn : (⟨δ, n + 1⟩ : Point s) ∉ F := fun h ↦ hp (Paint.seed h)
      refine ((hR δ hδ).and (hF.isOpen_compl δ n hn)).mono ?_
      intro ξ hx h
      cases h with
      | seed h => exact hx.2 h
      | descend he h _ =>
        obtain rfl := hu hx.1 he
        exact hp h
    · exact (near_gt s hδ).mono fun _ hξ h ↦ hξ.not_ge (hbound _ h)
  · intro δ n hp
    have hn := disjoint_left.mp hCG hp
    exact ((hR δ (hbound _ hp)).and (hG.isOpen_compl δ n hn)).mono fun _ hx ↦
      Paint.descend hx.1 hp hx.2

private theorem mk_point_le (s : System) : #(Point s) ≤ 𝔠 := by
  calc
    _ ≤ #(Ω × ℕ) := mk_le_of_injective (f := fun p ↦ (p.o, p.n)) (by
      rintro ⟨_, _⟩ ⟨_, _⟩ h
      simpa using h)
    _ ≤ 𝔠 := by
      rw [mk_prod, lift_id, lift_id, mk_omega, mk_nat]
      exact (mul_le_mul' aleph_one_le_continuum aleph0_le_continuum).trans_eq continuum_mul_self

/-- A trace system yields a separable Dowker space by using its countable
clopen separators as coordinates. -/
theorem of_system (s : System) :
    OpenProblems.SetTheoreticFlagship.SeparableDowkerSpaceZfc := by
  apply of_separators (fun i : {C : Set (Point s) // C.Countable} ↦ i.val)
    (not_countablyParacompact s) (countableSubsets_le (mk_point_le s))
  intro F G hF hG hd
  rcases countable_or hF hG hd with h | h
  · obtain ⟨C, hc, ho, hs⟩ := countable_separator hF hG hd h
    exact ⟨⟨C, hc⟩, ho, Or.inl hs⟩
  · obtain ⟨C, hc, ho, hs⟩ := countable_separator hG hF hd.symm h
    exact ⟨⟨C, hc⟩, ho, Or.inr hs⟩

/-- Under CH the layered space has a separable Dowker extension. -/
theorem of_ch (h : continuum.{0} = ℵ₁) :
    OpenProblems.SetTheoreticFlagship.SeparableDowkerSpaceZfc :=
  of_system (exists_system h).some

end TopologyByExample.SeparableDowker.Trace
